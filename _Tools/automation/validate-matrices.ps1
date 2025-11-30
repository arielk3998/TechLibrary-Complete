Param(
    [string]$FeatureIndexPath = "$PSScriptRoot\..\..\_MATRIX\FEATURE_INDEX.json",
    [string]$RootFolder = "$PSScriptRoot\..\..",
    [string]$OutputJson = "$PSScriptRoot\..\..\_META\validation\matrix-report.json",
    [string]$OutputMarkdown = "$PSScriptRoot\..\..\_META\validation\matrix-report.md"
)

function Ensure-Directory {
    param([string]$Path)
    $dir = Split-Path -Parent $Path
    if (-not [string]::IsNullOrWhiteSpace($dir)) {
        if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
    }
}

if (-not (Test-Path $FeatureIndexPath)) { throw "FEATURE_INDEX.json not found at $FeatureIndexPath" }

$fx = Get-Content -Raw -Path $FeatureIndexPath | ConvertFrom-Json
$missing = @()
$present = 0
$totalRefs = 0

foreach ($domain in $fx.domains) {
    foreach ($cap in $domain.capabilities) {
        foreach ($fn in $cap.functions) {
            if ($fn.resources) {
                foreach ($res in $fn.resources) {
                    $totalRefs += 1
                    $p = Join-Path $RootFolder $res
                    if (Test-Path $p) {
                        $present += 1
                    } else {
                        $missing += [PSCustomObject]@{
                            domain = $domain.id
                            capability = $cap.id
                            function = $fn.name
                            resource = $res
                        }
                    }
                }
            }
        }
    }
}

$report = [PSCustomObject]@{
    timestamp = (Get-Date).ToString("o")
    total_references = $totalRefs
    present = $present
    missing = $missing.Count
    missing_items = $missing
}

Ensure-Directory -Path $OutputJson
$report | ConvertTo-Json -Depth 6 | Set-Content -Path $OutputJson -Encoding UTF8

$md = @()
$md += "# Matrix Validation Report"
$md += ""
$md += "- Total references: $totalRefs"
$md += "- Present: $present"
$md += "- Missing: $($missing.Count)"
$md += ""
$md += "| Domain | Capability | Function | Missing Resource Path |"
$md += "| --- | --- | --- | --- |"
foreach ($m in $missing) {
    $md += "| $($m.domain) | $($m.capability) | $($m.function) | $($m.resource) |"
}

Ensure-Directory -Path $OutputMarkdown
$md -join "`n" | Set-Content -Path $OutputMarkdown -Encoding UTF8

Write-Host "Wrote matrix validation to" -NoNewline; Write-Host " $OutputJson, $OutputMarkdown" -ForegroundColor Green

$coverageScript = Join-Path $PSScriptRoot 'update-coverage.ps1'
if (Test-Path $coverageScript) {
    try {
        Write-Host "Updating coverage telemetry..." -ForegroundColor Cyan
        & $coverageScript | Out-Host
    }
    catch {
        Write-Warning "Coverage update failed: $($_.Exception.Message)"
    }
} else {
    Write-Warning "Coverage script not found at $coverageScript"
}
