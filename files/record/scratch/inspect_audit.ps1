$a = Get-Content -Raw -Encoding UTF8 "rounds/R10/audit.json" | ConvertFrom-Json
Write-Host ("Candidates (" + $a.lemma_candidates.Count + "):")
foreach ($c in $a.lemma_candidates) {
    $ov = if ($c.overlap) { "$($c.overlap.relation) vs $($c.overlap.with)" } else { "none" }
    Write-Host ("  " + $c.provisional_id + " <- " + $c.source + " | deps=[" + ($c.depends_on -join ",") + "] | diff=" + $c.formalization.difficulty + " | overlap=" + $ov)
}
Write-Host ("Dead ends (" + $a.dead_ends.Count + "):")
foreach ($d in $a.dead_ends) {
    Write-Host ("  " + $d.direction + " (" + $d.outcome + "): " + $d.summary.Substring(0, [Math]::Min(120, $d.summary.Length)))
}
Write-Host ("Discarded (" + $a.discarded.Count + "):")
foreach ($x in $a.discarded) {
    Write-Host ("  " + $x.source + " : " + $x.reason.Substring(0, [Math]::Min(100, $x.reason.Length)))
}
Write-Host ("Problem candidates (" + $a.problem_candidates.Count + ")")
if ($a.recommended_actions) {
    Write-Host ("Recommended actions: " + ($a.recommended_actions -join " ; "))
}
