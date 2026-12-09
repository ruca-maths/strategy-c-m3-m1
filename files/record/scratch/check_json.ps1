param([Parameter(Mandatory=$true)][string]$Paths)
$ErrorActionPreference = 'Stop'
$utf8 = [System.Text.Encoding]::UTF8
foreach ($p in ($Paths -split ',')) {
  $pt = $p.Trim()
  if (-not $pt) { continue }
  $txt = [System.IO.File]::ReadAllText($pt, $utf8)
  $null = $txt | ConvertFrom-Json
  Write-Host "JSON OK: $pt"
}
