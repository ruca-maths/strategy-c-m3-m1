param(
  [Parameter(Mandatory=$true)][string]$ConvId,
  [Parameter(Mandatory=$true)][string]$OutPaths
)
$ErrorActionPreference = 'Stop'
$utf8 = [System.Text.Encoding]::UTF8
$encNoBom = New-Object System.Text.UTF8Encoding($false)

$fullPath = "C:\Users\nakan\.gemini\antigravity\brain\$ConvId\.system_generated\logs\transcript_full.jsonl"
$compactPath = "C:\Users\nakan\.gemini\antigravity\brain\$ConvId\.system_generated\logs\transcript.jsonl"
$logPath = if (Test-Path -LiteralPath $fullPath) { $fullPath } else { $compactPath }
if (-not (Test-Path -LiteralPath $logPath)) { throw "Log not found: $logPath" }

$lines = [System.IO.File]::ReadAllLines($logPath, $utf8)
$extracted = $null
for ($i = $lines.Count - 1; $i -ge 0; $i--) {
  if ([string]::IsNullOrWhiteSpace($lines[$i])) { continue }
  $obj = $lines[$i] | ConvertFrom-Json
  if ($obj.tool_calls) {
    foreach ($tc in $obj.tool_calls) {
      if ($tc.name -eq 'send_message' -and $tc.args.Message) {
        $raw = [string]$tc.args.Message
        if ($raw.StartsWith('"')) {
          $extracted = $raw | ConvertFrom-Json
        } else {
          $extracted = $raw
        }
        break
      }
    }
  }
  if ($null -ne $extracted) { break }
  if ($obj.source -eq 'MODEL' -and $obj.type -eq 'PLANNER_RESPONSE' -and $obj.status -eq 'DONE' -and $obj.content) {
    $extracted = [string]$obj.content
    break
  }
}
if ($null -eq $extracted) { throw "No output found in $logPath" }

foreach ($out in ($OutPaths -split ',')) {
  $outTrim = $out.Trim()
  if (-not $outTrim) { continue }
  $dir = Split-Path -Parent $outTrim
  if ($dir -and -not (Test-Path -LiteralPath $dir)) {
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
  }
  [System.IO.File]::WriteAllText($outTrim, $extracted, $encNoBom)
  Write-Host "Wrote $outTrim (chars=$($extracted.Length))"
}
