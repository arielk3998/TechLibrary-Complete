Param(
    [string]$ManifestPath = "$PSScriptRoot\..\..\_META\RESOURCE_MANIFEST.json",
    [string]$LogPath = "$PSScriptRoot\..\..\_META\UPDATE_LOG.md"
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

function Write-UpdateLog {
    param(
        [string]$LogPath,
        [string]$Message
    )
    $timestamp = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
    if (-not (Test-Path $LogPath)) {
        "# Update Log`n`n| Timestamp | Message |`n| --- | --- |" | Set-Content -Path $LogPath -Encoding UTF8
    }
    Add-Content -Path $LogPath -Value ("| {0} | {1} |" -f $timestamp, $Message)
}

function Compute-Hash {
    param([string]$Path)
    if (-not (Test-Path $Path)) { return $null }
    return (Get-FileHash -Path $Path -Algorithm SHA256).Hash
}

function Move-ToArchive {
    param(
        [string]$Destination,
        [string]$ArchiveName
    )
    $parent = Split-Path -Parent $Destination
    $archiveDir = Join-Path $parent "Archive"
    if (-not (Test-Path $archiveDir)) {
        New-Item -ItemType Directory -Path $archiveDir -Force | Out-Null
    }
    $archivePath = Join-Path $archiveDir $ArchiveName
    Move-Item -Path $Destination -Destination $archivePath -Force
    return $archivePath
}

function Update-ArchiveIndex {
    param(
        [string]$ParentDir,
        $Resource,
        [string]$ArchivePath,
        [string]$Reason
    )
    $indexPath = Join-Path $ParentDir "ArchiveIndex.md"
    if (-not (Test-Path $indexPath)) {
        "# Archive Index`n`nEntries are added automatically when resources are superseded." | Set-Content -Path $indexPath -Encoding UTF8
    }
    $relativeArchive = (Resolve-Path $ArchivePath -Relative).TrimStart('.','\')
    $entry = "- {0}: `{1}` moved to `{2}` (reason: {3})" -f ((Get-Date).ToString("yyyy-MM-dd")), $Resource.id, $relativeArchive, $Reason
    Add-Content -Path $indexPath -Value $entry
}

function Download-ToTemp {
    param($Resource)
    $tempFile = New-TemporaryFile
    Invoke-WebRequest -Uri $Resource.url -OutFile $tempFile.FullName
    return $tempFile.FullName
}

if (-not (Test-Path $ManifestPath)) {
    throw "Manifest not found at $ManifestPath"
}

$manifest = Get-Content -Raw -Path $ManifestPath | ConvertFrom-Json
$libraryRoot = Get-LibraryRoot -ScriptRoot $PSScriptRoot
$manifestChanged = $false

foreach ($resource in $manifest.resources) {
    $destination = Join-Path $libraryRoot $resource.destination
    Ensure-Directory -Path $destination
    $localExists = Test-Path $destination
    $resourceHash = if ($localExists) { Compute-Hash -Path $destination } else { $null }

    $needsUpdate = -not $localExists
    $dueDate = if ($resource.last_verified) { [DateTime]::Parse($resource.last_verified).AddDays($resource.check_frequency_days) } else { [DateTime]::MinValue }
    if (-not $needsUpdate -and (Get-Date) -lt $dueDate) {
        Write-Host "Skipping $($resource.id); still fresh" -ForegroundColor DarkGray
        continue
    }

    Write-Host "Checking $($resource.id)" -ForegroundColor Cyan
    $temp = Download-ToTemp -Resource $resource
    try {
        $tempHash = Compute-Hash -Path $temp
        if ($localExists -and $tempHash -eq $resourceHash) {
            Write-Host "No change for $($resource.id)" -ForegroundColor Green
            Remove-Item $temp -Force
            $resource.last_verified = (Get-Date).ToString("o")
            $resource.last_checksum = $tempHash
            $manifestChanged = $true
            Write-UpdateLog -LogPath $LogPath -Message "$($resource.id) verified (no change)"
            continue
        }

        if ($localExists) {
            $archiveName = "{0}-{1}{2}" -f ([IO.Path]::GetFileNameWithoutExtension($destination)), (Get-Date).ToString("yyyyMMddHHmmss"), [IO.Path]::GetExtension($destination)
            $archivePath = Move-ToArchive -Destination $destination -ArchiveName $archiveName
            Update-ArchiveIndex -ParentDir (Split-Path -Parent $destination) -Resource $resource -ArchivePath $archivePath -Reason "superseded"
            Write-UpdateLog -LogPath $LogPath -Message "$($resource.id) archived to $archivePath"
        }

        Move-Item -Path $temp -Destination $destination -Force
        $resource.last_verified = (Get-Date).ToString("o")
        $resource.last_checksum = $tempHash
        $manifestChanged = $true
        Write-UpdateLog -LogPath $LogPath -Message "$($resource.id) downloaded"
        Write-Host "Updated $($resource.id)" -ForegroundColor Yellow
    }
    catch {
        Write-Warning "Failed to update $($resource.id): $_"
    }
    finally {
        if (Test-Path $temp) { Remove-Item $temp -Force }
    }
}

if ($manifestChanged) {
    $manifest | ConvertTo-Json -Depth 10 | Set-Content -Path $ManifestPath -Encoding UTF8
    Write-Host "Manifest updated" -ForegroundColor Green
} else {
    Write-Host "No manifest changes needed" -ForegroundColor Green
}
