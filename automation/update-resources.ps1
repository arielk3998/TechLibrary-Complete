using namespace System.Security.Cryptography
using namespace System.Text

Param(
    [string]$ManifestPath = "$PSScriptRoot\..\_META\RESOURCE_MANIFEST.json",
    [string[]]$Ids = @(),
    [switch]$Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-Sha256 {
    Param([string]$FilePath)
    $sha = [SHA256]::Create()
    $stream = [System.IO.File]::OpenRead($FilePath)
    try {
        $hash = $sha.ComputeHash($stream)
    } finally { $stream.Dispose(); $sha.Dispose() }
    -join ($hash | ForEach-Object { $_.ToString('x2') })
}

function Invoke-Download {
    Param(
        [string]$Url,
        [string[]]$MirrorUrls,
        [string]$OutFile
    )
    $urls = @($Url) + ($MirrorUrls ?? @()) | Where-Object { $_ -and $_ -ne '' }
    foreach ($u in $urls) {
        try {
            Write-Host "Downloading $u -> $OutFile" -ForegroundColor Cyan
            Invoke-WebRequest -Uri $u -OutFile $OutFile -UseBasicParsing -TimeoutSec 60
            if (Test-Path $OutFile) { return $true }
        } catch {
            Write-Warning "Failed: $u ($($_.Exception.Message))"
        }
    }
    return $false
}

if (!(Test-Path $ManifestPath)) { throw "Manifest not found: $ManifestPath" }
$json = Get-Content -Path $ManifestPath -Raw | ConvertFrom-Json
if (-not $json.resources) { throw "Invalid manifest: missing resources array" }

$targetResources = if ($Ids.Count -gt 0) { $json.resources | Where-Object { $Ids -contains $_.id } } else { $json.resources }
if (-not $targetResources -or $targetResources.Count -eq 0) { throw "No matching resources for provided Ids" }

# Library root is parent of manifest's folder (e.g., TechLibrary)
$root = Split-Path -Parent (Split-Path -Parent $ManifestPath)

$updated = 0
foreach ($res in $targetResources) {
    $destRel = $res.destination
    if (-not $destRel) { Write-Warning "Skipping ${res.id}: missing destination"; continue }
    $destPath = Join-Path $root $destRel
    $destDir = Split-Path -Parent $destPath
    if (!(Test-Path $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }

    # Ensure expected mutable properties exist before assignment
    foreach ($prop in @('reachable','last_attempt','failure_reason','last_checksum','last_verified','expected_checksum')) {
        if (-not ($res.PSObject.Properties.Name -contains $prop)) {
            $res | Add-Member -NotePropertyName $prop -NotePropertyValue $null
        }
    }

    $shouldDownload = $Force -or (-not (Test-Path $destPath))
    if ($shouldDownload) {
        $mirror = if ($res.PSObject.Properties.Name -contains 'mirror_urls') { $res.mirror_urls } else { @() }
        $ok = Invoke-Download -Url $res.url -MirrorUrls $mirror -OutFile $destPath
        if (-not $ok) { 
            $res.reachable = $false
            $res.last_attempt = (Get-Date).ToString('s')
            $res.failure_reason = "Download failed from all sources"
            Write-Warning ("{0}: download failed" -f $res.id)
            continue 
        }
    }

    $checksum = Get-Sha256 -FilePath $destPath
    $res.expected_checksum = $checksum
    $res.last_checksum = $checksum
    $res.last_verified = (Get-Date).ToString('s')
    $res.reachable = $true
    $res.last_attempt = (Get-Date).ToString('s')
    $res.failure_reason = $null
    $updated++
}

# Write back manifest preserving formatting reasonably
$json | ConvertTo-Json -Depth 8 | Set-Content -Path $ManifestPath -Encoding UTF8
Write-Host "Updated resources: $updated" -ForegroundColor Green
