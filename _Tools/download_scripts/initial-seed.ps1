Param(
    [string]$ManifestPath = "$PSScriptRoot\..\..\_META\RESOURCE_MANIFEST.json"
)

function Get-LibraryRoot {
    param([string]$ScriptRoot)
    return (Resolve-Path (Join-Path $ScriptRoot "..\..")).Path
}

function Ensure-Directory {
    param([string]$Path)
    $dir = Split-Path -Parent $Path
    if (-not [string]::IsNullOrWhiteSpace($dir)) {
        if (-not (Test-Path $dir)) {
            New-Item -ItemType Directory -Path $dir -Force | Out-Null
        }
    }
}

function Download-Resource {
    param(
        $Resource,
        [string]$Destination
    )
    Write-Host "Downloading $($Resource.id) → $Destination" -ForegroundColor Cyan
    Invoke-WebRequest -Uri $Resource.url -OutFile $Destination
}

if (-not (Test-Path $ManifestPath)) {
    throw "Manifest not found at $ManifestPath"
}

$manifestJson = Get-Content -Raw -Path $ManifestPath | ConvertFrom-Json
$libraryRoot = Get-LibraryRoot -ScriptRoot $PSScriptRoot

foreach ($resource in $manifestJson.resources) {
    $destination = Join-Path $libraryRoot $resource.destination
    Ensure-Directory -Path $destination

    if (Test-Path $destination) {
        Write-Host "Skipping $($resource.id); already exists" -ForegroundColor Yellow
        if (-not $resource.last_verified) {
            $resource | Add-Member -NotePropertyName last_verified -NotePropertyValue (Get-Date).ToString("o") -Force
        }
        continue
    }

    Download-Resource -Resource $resource -Destination $destination
    $resource | Add-Member -NotePropertyName last_verified -NotePropertyValue (Get-Date).ToString("o") -Force
}

$manifestJson | ConvertTo-Json -Depth 10 | Set-Content -Path $ManifestPath -Encoding UTF8
Write-Host "Initial seed complete" -ForegroundColor Green