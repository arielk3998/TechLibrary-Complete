param(
  [string]$Root = (Split-Path -Parent $PSCommandPath),
  [switch]$Quiet
)
$ErrorActionPreference='Stop'
$report = [ordered]@{ timestamp=(Get-Date).ToString('o'); issues=@(); summary=@{} }
$canonicalMap = [ordered]@{
  1='01_Languages';2='02_Algorithms';3='03_OperatingSystems';4='04_Standards';5='05_Tools';6='06_SystemDesign';7='07_Databases';8='08_DevOps';9='09_Security';10='10_AI-ML';11='11_Desktop';12='12_Networking';13='13_Cloud';14='14_Mobile';15='15_Web';16='16_Testing';17='17_Performance';18='18_Graphics';19='19_DataEngineering';20='20_DistributedSystems';21='21_Cryptography';22='22_Hardware';23='23_Mathematics'
}
$dirs = Get-ChildItem -LiteralPath $Root -Directory -ErrorAction SilentlyContinue
$numbered = @()
foreach($d in $dirs){ $m=[regex]::Match($d.Name,'^(\d{2})_(.+)$'); if($m.Success){ $numbered += [pscustomobject]@{Raw=$d.Name;Num=[int]$m.Groups[1].Value;Slug=$m.Groups[2].Value} } }
# Duplicate numeric prefixes
$dupNums = $numbered | Group-Object Num | Where-Object Count -gt 1
foreach($g in $dupNums){ $report.issues += "Duplicate number prefix $($g.Name): " + ($g.Group.Raw -join ', ') }
# Unexpected numbers (outside canonical)
$unexpected = $numbered | Where-Object { -not $canonicalMap.ContainsKey($_.Num) }
foreach($u in $unexpected){ $report.issues += "Unexpected numbered folder $_.Raw (no canonical mapping)" }
# Missing expected folders
$existingNames = $numbered.Raw
foreach($kv in $canonicalMap.GetEnumerator()){
  if(-not ($existingNames -contains $kv.Value)){ $report.issues += "Missing canonical folder: $($kv.Value)" }
}
# Variant names for same concept (normalized slug collisions ignoring hyphen/space case)
$slugGroups = $numbered | Group-Object { ($_.Slug -replace '[^a-zA-Z0-9]','').ToLower() }
foreach($sg in $slugGroups){ if($sg.Count -gt 1){ $report.issues += "Variant slug collision: " + ($sg.Group.Raw -join ', ') } }
# Manifest destination validation
$manifest = Join-Path $Root '_META/RESOURCE_MANIFEST.json'
if(Test-Path $manifest){
  try{ $raw=Get-Content -Raw -LiteralPath $manifest; $json=$raw|ConvertFrom-Json }catch{ $report.issues += "Manifest JSON parse error: $($_.Exception.Message)"; $json=$null }
  if($json){
    if($json.PSObject.Properties.Name -contains 'resources'){ $entries=$json.resources } elseif($json -is [System.Collections.IEnumerable]){ $entries=$json } else { $entries=@() }
    foreach($e in $entries){
      if($e.destination){
        $top = ($e.destination -split '/')[0]
        if(-not ($existingNames -contains $top)){ $report.issues += "Manifest destination top-level folder '$top' not present on disk (resource id: $($e.id))" }
      }
    }
  }
} else { $report.issues += 'Manifest file missing.' }
$report.summary.totalNumbered = $numbered.Count
$report.summary.duplicatePrefixes = $dupNums.Count
$report.summary.missingCanonical = ($canonicalMap.Count - ($numbered | Where-Object { $canonicalMap.ContainsKey($_.Num) } | Select-Object -ExpandProperty Num -Unique).Count)
$report.summary.issueCount = $report.issues.Count
$reportJson = ($report | ConvertTo-Json -Depth 5)
$outDir = Join-Path $Root '_META/validation'
if(-not (Test-Path $outDir)){ New-Item -ItemType Directory -Path $outDir | Out-Null }
$reportFile = Join-Path $outDir 'structure-report.json'
$reportJson | Out-File -LiteralPath $reportFile -Encoding UTF8
if(-not $Quiet){ Write-Host "Structure validation issues: $($report.issues.Count)"; $report.issues | ForEach-Object { Write-Host " - $_" } }
if($report.issues.Count -gt 0){ Write-Error "Structure validation failed." }
