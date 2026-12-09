$a = Get-Content -Raw -Encoding UTF8 "rounds/R10/audit.json" | ConvertFrom-Json
Write-Host "Dead end properties:"
$a.dead_ends[0] | ConvertTo-Json -Depth 5
Write-Host "Candidate sizes:"
foreach ($c in $a.lemma_candidates) {
    $j = $c | ConvertTo-Json -Depth 5
    Write-Host ("  " + $c.provisional_id + ": " + $j.Length + " chars")
}
