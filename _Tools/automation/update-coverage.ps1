Param(
    [string]$CoveragePath = "$PSScriptRoot\..\..\_MATRIX\COVERAGE_STATUS.json",
    [string]$RootFolder = "$PSScriptRoot\..\..",
    [string]$ResourceManifest = "$PSScriptRoot\..\..\_META\RESOURCE_MANIFEST.json"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if (-not (Test-Path $CoveragePath)) {
    throw "Coverage file not found at $CoveragePath"
}

$coverage = Get-Content -Raw -Path $CoveragePath | ConvertFrom-Json
$manifest = $null
if (Test-Path $ResourceManifest) {
    $manifest = Get-Content -Raw -Path $ResourceManifest | ConvertFrom-Json
}
$manifestResources = @()
if ($manifest -and $manifest.resources) {
    $manifestResources = $manifest.resources
}

$domainMetadata = @{
    languages          = @{ paths = @("01_Languages"); manifestCategories = @("Languages"); resourceTarget = 15 }
    algorithms         = @{ paths = @("02_Algorithms"); manifestCategories = @("Algorithms"); resourceTarget = 15 }
    architecture       = @{ paths = @("06_SystemDesign/Architecture", "06_SystemDesign/Patterns"); manifestCategories = @("Architecture"); resourceTarget = 12 }
    "coding-standards" = @{ paths = @("04_Standards"); manifestCategories = @("Standards"); resourceTarget = 10 }
    testing            = @{ paths = @("16_Testing"); manifestCategories = @("Testing"); resourceTarget = 12 }
    devops             = @{ paths = @("08_DevOps"); manifestCategories = @("DevOps", "Operations"); resourceTarget = 15 }
    documentation      = @{ paths = @("06_SystemDesign/Documentation", "22_SoftwareEngineering/Documentation"); manifestCategories = @("Documentation"); resourceTarget = 8 }
    data               = @{ paths = @("07_Databases", "19_DataEngineering", "20_Data"); manifestCategories = @("Databases", "Data"); resourceTarget = 15 }
    security           = @{ paths = @("09_Security", "19_Security"); manifestCategories = @("Security"); resourceTarget = 15 }
    "ai-ml"           = @{ paths = @("10_AI-ML"); manifestCategories = @("AI"); resourceTarget = 15 }
    desktop            = @{ paths = @("11_Desktop"); manifestCategories = @("Desktop"); resourceTarget = 12 }
    mathematics        = @{ paths = @("23_Mathematics"); manifestCategories = @("Mathematics"); resourceTarget = 12 }
    mobile             = @{ paths = @("14_Mobile"); manifestCategories = @("Mobile"); resourceTarget = 12 }
    networking         = @{ paths = @("12_Networking"); manifestCategories = @("Networking"); resourceTarget = 15 }
    concurrency        = @{ paths = @("06_SystemDesign/Concurrency", "21_SRE-DevOps/Concurrency"); manifestCategories = @("Concurrency"); resourceTarget = 10 }
    "file-formats"    = @{ paths = @("18_Graphics/FileFormats", "20_Data/Formats"); manifestCategories = @("FileFormats", "Media"); resourceTarget = 12 }
    "build-systems"   = @{ paths = @("05_Tools/Build", "05_Tools/BuildSystems", "03_Tools/Build"); manifestCategories = @("Build"); resourceTarget = 12 }
    "error-db"        = @{ paths = @("22_SoftwareEngineering/ErrorCatalog"); manifestCategories = @("ErrorDB"); resourceTarget = 8 }
    "patterns-library"= @{ paths = @("22_SoftwareEngineering/Patterns"); manifestCategories = @("Patterns"); resourceTarget = 10 }
    "project-templates" = @{ paths = @("20_ProjectTemplates"); manifestCategories = @("Templates"); resourceTarget = 8 }
    workflow           = @{ paths = @("21_SRE-DevOps", "22_SoftwareEngineering/Workflow"); manifestCategories = @("Workflow"); resourceTarget = 10 }
    "environment-setup" = @{ paths = @("automation/Environment", "automation"); manifestCategories = @("Environment"); resourceTarget = 8 }
    "ai-assistance"   = @{ paths = @("23_AI_Assistance", "10_AI-ML/AI_Assistance"); manifestCategories = @("AI Assistance"); resourceTarget = 10 }
}

function Set-OrAddProperty {
    param(
        [Parameter(Mandatory = $true)] [psobject]$Object,
        [Parameter(Mandatory = $true)] [string]$Name,
        $Value
    )
    if ($Object.PSObject.Properties.Name -contains $Name) {
        $Object.$Name = $Value
    } else {
        $Object | Add-Member -NotePropertyName $Name -NotePropertyValue $Value
    }
}

function Resolve-DomainPaths {
    param(
        [string]$Root,
        [string[]]$RelativePaths
    )
    $results = @()
    if ($RelativePaths) {
        foreach ($rel in $RelativePaths) {
            if ([string]::IsNullOrWhiteSpace($rel)) { continue }
            $results += (Join-Path $Root $rel)
        }
    }
    return $results
}

function Test-DomainFile {
    param(
        [string[]]$Paths,
        [string]$FileName
    )
    foreach ($path in $Paths) {
        $candidate = Join-Path $path $FileName
        if (Test-Path $candidate) { return $true }
    }
    return $false
}

function Test-AINotes {
    param(
        [string[]]$Paths,
        [string[]]$FileNames
    )
    foreach ($name in $FileNames) {
        if (Test-DomainFile -Paths $Paths -FileName $name) { return $true }
    }
    return $false
}

function Get-ResourceCount {
    param(
        [string[]]$Categories,
        $Resources,
        [string]$Root
    )
    if (-not $Categories -or -not $Resources) { return 0 }
    $normalized = @($Categories | Where-Object { $_ } | ForEach-Object { $_.ToLowerInvariant() })
    if ($normalized.Count -eq 0) { return 0 }
    $count = 0
    foreach ($res in $Resources) {
        $resProps = $res.PSObject.Properties.Name
        if (-not ($resProps -contains 'category')) { continue }
        $categoryValue = $res.category
        if ([string]::IsNullOrWhiteSpace($categoryValue)) { continue }
        $cat = $categoryValue.ToLowerInvariant()
        if ($normalized -contains $cat) {
            $destPath = $null
            if ($resProps -contains 'destination') { $destPath = $res.destination }
            if ($destPath) {
                $dest = Join-Path $Root $destPath
                if (Test-Path $dest) { $count += 1 }
            }
        }
    }
    return $count
}

$aiFiles = @("AI_NOTES.md", "AI.md", "AI_USAGE.md", "AI_INSTRUCTIONS.md", "AI_GUIDE.md", "AI_PLAYBOOK.md")
$defaults = $null
if ($coverage.meta -and ($coverage.meta.PSObject.Properties.Name -contains 'defaults')) {
    $defaults = $coverage.meta.defaults
}
$now = Get-Date
$totalDomains = 0
$summary = @()

foreach ($domain in $coverage.domains) {
    $totalDomains += 1
    $meta = $null
    if ($domainMetadata.ContainsKey($domain.id)) {
        $meta = $domainMetadata[$domain.id]
    }

    $pathsRel = @()
    if ($meta -and $meta.paths) { $pathsRel = $meta.paths }
    elseif ($domain.paths) { $pathsRel = $domain.paths }

    $manifestCategories = @()
    if ($meta -and $meta.manifestCategories) { $manifestCategories = $meta.manifestCategories }
    elseif ($domain.manifest_categories) { $manifestCategories = $domain.manifest_categories }

    $target = $null
    if ($meta -and $meta.resourceTarget) { $target = $meta.resourceTarget }
    elseif ($domain.resource_target) { $target = $domain.resource_target }
    elseif ($defaults -and $defaults.resource_target) { $target = $defaults.resource_target }
    else { $target = 5 }

    Set-OrAddProperty -Object $domain -Name 'paths' -Value $pathsRel
    Set-OrAddProperty -Object $domain -Name 'manifest_categories' -Value $manifestCategories
    Set-OrAddProperty -Object $domain -Name 'resource_target' -Value $target

    $absPaths = Resolve-DomainPaths -Root $RootFolder -RelativePaths $pathsRel

    if (-not $domain.deliverables) {
        $domain.deliverables = [ordered]@{
            readme = $false
            golden_rules = $false
            archive_index = $false
            resource_index = $false
            resource_quota = $false
            ai_notes = $false
        }
    }

    $domain.deliverables.readme = Test-DomainFile -Paths $absPaths -FileName "README.md"
    $domain.deliverables.golden_rules = Test-DomainFile -Paths $absPaths -FileName "GOLDEN_RULES.md"
    $domain.deliverables.archive_index = Test-DomainFile -Paths $absPaths -FileName "ArchiveIndex.md"
    $domain.deliverables.resource_index = Test-DomainFile -Paths $absPaths -FileName "ResourceIndex.md"
    $domain.deliverables.ai_notes = Test-AINotes -Paths $absPaths -FileNames $aiFiles

    $resourceCount = Get-ResourceCount -Categories $manifestCategories -Resources $manifestResources -Root $RootFolder
    Set-OrAddProperty -Object $domain -Name 'resource_count' -Value $resourceCount
    Set-OrAddProperty -Object $domain -Name 'resources_seeded' -Value ($resourceCount -gt 0)
    $domain.deliverables.resource_quota = $resourceCount -ge $target

    $deliverableKeys = @($domain.deliverables.PSObject.Properties | Select-Object -ExpandProperty Name)
    $completed = (@($deliverableKeys | Where-Object { $domain.deliverables.$_ })).Count
    $total = [double]($deliverableKeys.Count)
    $percent = if ($total -eq 0) { 0 } else { [math]::Round(($completed / $total) * 100) }
    Set-OrAddProperty -Object $domain -Name 'completion_percent' -Value $percent
    Set-OrAddProperty -Object $domain -Name 'last_scanned' -Value ($now.ToString("o"))

    $summary += [PSCustomObject]@{
        domain = $domain.id
        percent = $percent
        resources = $resourceCount
    }
}

$coverage.meta.version = "0.2.0"
$coverage.meta.generated = $now.ToString("o")

$coverage | ConvertTo-Json -Depth 10 | Set-Content -Path $CoveragePath -Encoding UTF8

$summary = $summary | Sort-Object -Property percent
Write-Host "Updated coverage for $totalDomains domains." -ForegroundColor Green
foreach ($item in $summary) {
    Write-Host (" - {0}: {1}% ({2} resources)" -f $item.domain, $item.percent, $item.resources)
}
