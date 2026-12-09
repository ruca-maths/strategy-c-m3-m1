$ErrorActionPreference = 'Stop'
$utf8 = [System.Text.Encoding]::UTF8
$encNoBom = New-Object System.Text.UTF8Encoding($false)

$ledgerLines = [System.IO.File]::ReadAllLines('ledger/ledger.jsonl', $utf8)
$sb = New-Object System.Text.StringBuilder
foreach ($line in $ledgerLines) {
  if ([string]::IsNullOrWhiteSpace($line)) { continue }
  $o = $line | ConvertFrom-Json
  $deps = if ($o.depends_on -and $o.depends_on.Count -gt 0) { ($o.depends_on -join ',') } else { '-' }
  $stmt = ($o.statement -replace '\s+', ' ').Trim()
  if ($stmt.Length -gt 200) { $stmt = $stmt.Substring(0, 200) + '...' }
  [void]$sb.AppendLine("$($o.id) [$($o.status)/$($o.formal_status)] deps=[$deps]: $stmt")
}
[System.IO.File]::WriteAllText('record/scratch/ledger_view_R13.txt', $sb.ToString(), $encNoBom)

$deLines = [System.IO.File]::ReadAllLines('ledger/dead_ends.jsonl', $utf8)
$sb2 = New-Object System.Text.StringBuilder
foreach ($line in $deLines) {
  if ([string]::IsNullOrWhiteSpace($line)) { continue }
  $o = $line | ConvertFrom-Json
  $desc = if ($o.statement) { $o.statement } elseif ($o.description) { $o.description } elseif ($o.approach) { $o.approach } else { $line }
  $why = if ($o.counterexample) { $o.counterexample } elseif ($o.reason) { $o.reason } elseif ($o.why_failed) { $o.why_failed } else { '' }
  $desc = ($desc -replace '\s+', ' ').Trim()
  $why = ($why -replace '\s+', ' ').Trim()
  if ($desc.Length -gt 140) { $desc = $desc.Substring(0, 140) + '...' }
  if ($why.Length -gt 140) { $why = $why.Substring(0, 140) + '...' }
  [void]$sb2.AppendLine("$($o.id) ($($o.round)): $desc | 反例/理由: $why")
}
[System.IO.File]::WriteAllText('record/scratch/dead_ends_view_R13.txt', $sb2.ToString(), $encNoBom)

$attLines = [System.IO.File]::ReadAllLines('record/attempts.jsonl', $utf8)
$sb3 = New-Object System.Text.StringBuilder
$start = [Math]::Max(0, $attLines.Count - 16)
for ($i = $start; $i -lt $attLines.Count; $i++) {
  if (-not [string]::IsNullOrWhiteSpace($attLines[$i])) {
    [void]$sb3.AppendLine($attLines[$i])
  }
}
[System.IO.File]::WriteAllText('record/scratch/attempts_recent_R13.txt', $sb3.ToString(), $encNoBom)

$aud = [System.IO.File]::ReadAllText('rounds/R12/audit.json', $utf8) | ConvertFrom-Json
$rejIds = @('C-R12-07','C-R12-09','C-R12-10','C-R12-11','C-R12-13','C-R12-14','C-R12-18','C-R12-19')
$sb4 = New-Object System.Text.StringBuilder
foreach ($c in $aud.lemma_candidates) {
  if ($rejIds -contains $c.provisional_id) {
    $vPath = "rounds/R12/verdicts/$($c.provisional_id).json"
    $v = [System.IO.File]::ReadAllText($vPath, $utf8) | ConvertFrom-Json
    $stmt = ($c.statement -replace '\s+', ' ').Trim()
    if ($stmt.Length -gt 240) { $stmt = $stmt.Substring(0, 240) + '...' }
    [void]$sb4.AppendLine("=== $($c.provisional_id) ($($c.source)) | verdict=$($v.verdict) | deps=[$(($c.depends_on -join ','))] ===")
    [void]$sb4.AppendLine("statement: $stmt")
    foreach ($iss in $v.issues) {
      [void]$sb4.AppendLine("  issue [$($iss.severity)/$($iss.kind)] @ $($iss.location): $($iss.description) | fix: $($iss.suggested_fix)")
    }
  }
}
[System.IO.File]::WriteAllText('record/scratch/r12_rejected_R13.txt', $sb4.ToString(), $encNoBom)
Write-Host "Views built: ledger=$($ledgerLines.Count), dead_ends=$($deLines.Count)"
