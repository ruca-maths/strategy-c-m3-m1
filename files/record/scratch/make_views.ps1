$utf8 = [System.Text.Encoding]::UTF8
$encNoBom = New-Object System.Text.UTF8Encoding($false)

$ledgerLines = [System.IO.File]::ReadAllLines('ledger/ledger.jsonl', $utf8)
$sb = New-Object System.Text.StringBuilder
foreach ($line in $ledgerLines) {
  if ([string]::IsNullOrWhiteSpace($line)) { continue }
  $o = $line | ConvertFrom-Json
  $deps = if ($o.depends_on -and $o.depends_on.Count -gt 0) { ($o.depends_on -join ',') } else { '-' }
  $stmt = ($o.statement -replace '\s+', ' ').Trim()
  if ($stmt.Length -gt 140) { $stmt = $stmt.Substring(0, 140) + '...' }
  [void]$sb.AppendLine("$($o.id) [$($o.status)/$($o.formal_status)] deps=[$deps]: $stmt")
}
[System.IO.File]::WriteAllText('record/scratch/ledger_view_R10.txt', $sb.ToString(), $encNoBom)
Write-Host ('Ledger lines: ' + $ledgerLines.Count)

$deLines = [System.IO.File]::ReadAllLines('ledger/dead_ends.jsonl', $utf8)
$sb2 = New-Object System.Text.StringBuilder
foreach ($line in $deLines) {
  if ([string]::IsNullOrWhiteSpace($line)) { continue }
  $o = $line | ConvertFrom-Json
  $desc = if ($o.description) { $o.description } elseif ($o.approach) { $o.approach } else { $line }
  $why = if ($o.reason) { $o.reason } elseif ($o.why_failed) { $o.why_failed } else { '' }
  $desc = ($desc -replace '\s+', ' ').Trim()
  $why = ($why -replace '\s+', ' ').Trim()
  if ($desc.Length -gt 120) { $desc = $desc.Substring(0, 120) + '...' }
  if ($why.Length -gt 120) { $why = $why.Substring(0, 120) + '...' }
  [void]$sb2.AppendLine("$($o.id) ($($o.round)): $desc | 理由: $why")
}
[System.IO.File]::WriteAllText('record/scratch/dead_ends_view_R10.txt', $sb2.ToString(), $encNoBom)
Write-Host ('Dead ends: ' + $deLines.Count)
