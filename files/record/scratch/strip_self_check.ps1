$ErrorActionPreference = 'Stop'
$utf8 = [System.Text.Encoding]::UTF8
$encNoBom = New-Object System.Text.UTF8Encoding($false)
$outDir = 'record/scratch/drafts_stripped_R10'
if (-not (Test-Path -LiteralPath $outDir)) { New-Item -ItemType Directory -Force -Path $outDir | Out-Null }

foreach ($slot in @('P1','P2','P3','P4')) {
  $inPath = "rounds/R10/drafts/$slot.md"
  $outPath = "$outDir/$slot.md"
  $lines = [System.IO.File]::ReadAllLines($inPath, $utf8)
  $outLines = New-Object System.Collections.Generic.List[string]
  $skip = $false
  $removed = 0
  foreach ($line in $lines) {
    if ($line -match '^##\s+.*自己点検') {
      $skip = $true
      $removed++
      continue
    }
    if ($skip -and $line -match '^##\s+') {
      $skip = $false
    }
    if ($skip) {
      $removed++
    } else {
      $outLines.Add($line)
    }
  }
  if ($removed -eq 0) {
    Write-Warning "$slot had no self-check section removed!"
  }
  [System.IO.File]::WriteAllLines($outPath, $outLines, $encNoBom)
  Write-Host "$slot : in=$($lines.Count) out=$($outLines.Count) removed=$removed"
}
