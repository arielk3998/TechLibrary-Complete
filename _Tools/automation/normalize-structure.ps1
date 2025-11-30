param([string]$Root=(Split-Path -Parent $PSCommandPath),[switch]$DryRun)
$canonical = [ordered]@{
  1='01_Languages';2='02_Algorithms';3='03_OperatingSystems';4='04_Standards';5='05_Tools';6='06_SystemDesign';7='07_Databases';8='08_DevOps';9='09_Security';10='10_AI-ML';11='11_Desktop';12='12_Networking';13='13_Cloud';14='14_Mobile';15='15_Web';16='16_Testing';17='17_Performance';18='18_Graphics';19='19_DataEngineering';20='20_DistributedSystems';21='21_Cryptography';22='22_Hardware';23='23_Mathematics'
}
$dirs = Get-ChildItem -LiteralPath $Root -Directory
foreach($d in $dirs){ $m=[regex]::Match($d.Name,'^(\d{1,3})[_\- ](.*)$'); if($m.Success){ $num=[int]$m.Groups[1].Value; if($canonical.ContainsKey($num)){ $target=$canonical[$num]; if($d.Name -ne $target){ if($DryRun){ Write-Host "Would rename $($d.Name) -> $target" } else { if(-not (Test-Path -LiteralPath (Join-Path $Root $target))){ Rename-Item -LiteralPath $d.FullName -NewName $target; Write-Host "Renamed $($d.Name) -> $target" } else { Write-Host "Skip rename (target exists): $target" } } } } } }
# Create missing canonical folders
foreach($kv in $canonical.GetEnumerator()){ $path=Join-Path $Root $kv.Value; if(-not (Test-Path -LiteralPath $path)){ if($DryRun){ Write-Host "Would create missing $($kv.Value)" } else { New-Item -ItemType Directory -Path $path | Out-Null; Write-Host "Created missing $($kv.Value)" } } }
