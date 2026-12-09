param(
    [Parameter(Mandatory=$true)][string]$LemmaId,
    [Parameter(Mandatory=$true)][string]$FormalStatus,
    [Parameter(Mandatory=$true)][string]$QueueStatus
)
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

# Update ledger/ledger.jsonl
$ledgerPath = (Resolve-Path "ledger/ledger.jsonl").Path
$ledgerOut = New-Object System.Collections.Generic.List[string]
foreach ($ln in [System.IO.File]::ReadAllLines($ledgerPath, [System.Text.Encoding]::UTF8)) {
    if ([string]::IsNullOrWhiteSpace($ln)) { continue }
    $obj = $ln | ConvertFrom-Json
    if ($obj.id -eq $LemmaId) { $obj.formal_status = $FormalStatus }
    $ledgerOut.Add(($obj | ConvertTo-Json -Depth 10 -Compress))
}
[System.IO.File]::WriteAllText($ledgerPath, ($ledgerOut -join "`n") + "`n", $utf8NoBom)

# Update formal/queue.jsonl
$queuePath = (Resolve-Path "formal/queue.jsonl").Path
$queueOut = New-Object System.Collections.Generic.List[string]
foreach ($ln in [System.IO.File]::ReadAllLines($queuePath, [System.Text.Encoding]::UTF8)) {
    if ([string]::IsNullOrWhiteSpace($ln)) { continue }
    $obj = $ln | ConvertFrom-Json
    if ($obj.id -eq $LemmaId) { $obj.status = $QueueStatus }
    $queueOut.Add(($obj | ConvertTo-Json -Depth 10 -Compress))
}
[System.IO.File]::WriteAllText($queuePath, ($queueOut -join "`n") + "`n", $utf8NoBom)

Write-Host "Synced $LemmaId -> ledger:$FormalStatus queue:$QueueStatus"
