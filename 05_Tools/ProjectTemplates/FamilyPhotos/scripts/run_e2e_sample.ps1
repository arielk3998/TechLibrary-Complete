Param(
  [string]$Root = "$PSScriptRoot\..",
  [string]$Corpus = "$PSScriptRoot\..\sample_corpus",
  [string]$Report = "$PSScriptRoot\..\sample_corpus\report.json",
  [switch]$CopyToUI
)

function New-Dir($p) { if (-not (Test-Path $p)) { New-Item -ItemType Directory -Path $p -Force | Out-Null } }

# 1) Generate a tiny synthetic corpus (requires Python + Pillow)
New-Dir $Corpus

$pyGen = @'
from PIL import Image, ImageChops, ImageFilter
from pathlib import Path
root = Path(r"__CORPUS__")
root.mkdir(parents=True, exist_ok=True)

img1 = Image.new("RGB", (128, 128), color=(200, 100, 50))
img1.save(root / "base.png")

img2 = img1.copy().filter(ImageFilter.BLUR)
img2.save(root / "base_blur.png")

img3 = Image.new("RGB", (128, 128), color=(10, 200, 10))
img3.save(root / "different.png")
'@

$pyGen = $pyGen -replace "__CORPUS__", ($Corpus -replace "\\","/")

try {
  $genFile = Join-Path $env:TEMP ("gen_images_" + [guid]::NewGuid().ToString() + ".py")
  Set-Content -Path $genFile -Value $pyGen -Encoding UTF8
  python "$genFile"
}
catch {
  Write-Error "Python + Pillow required to generate sample images. Install Pillow or create images manually."
  exit 2
}
finally {
  if ($genFile -and (Test-Path $genFile)) { Remove-Item $genFile -Force }
}

# 2) Run FamilyPhotos CLI (using local package)
$projDir = Resolve-Path (Join-Path $Root "")
Push-Location $projDir
try {
  $env:PYTHONPATH = $projDir
  python -m family_photos.cli init-db "$Corpus"
  python -m family_photos.cli scan-fast "$Corpus" --threshold 5 --json --out "$Report"
}
finally {
  Pop-Location
}

Write-Host "Wrote report to $Report" -ForegroundColor Green

# 3) Optionally copy report next to the Tauri UI for easy loading
if ($CopyToUI) {
  $uiDir = Join-Path (Resolve-Path "$PSScriptRoot\..\..\..\11_Desktop\Tauri\family_photos_ui") ""
  if (Test-Path $uiDir) {
    Copy-Item -Path $Report -Destination (Join-Path $uiDir "report.json") -Force
    Write-Host "Copied report.json to $uiDir" -ForegroundColor Green
  } else {
    Write-Warning "UI directory not found: $uiDir"
  }
}