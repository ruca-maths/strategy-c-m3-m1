$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$audit = [System.IO.File]::ReadAllText((Resolve-Path "rounds/R11/audit.json"), [System.Text.Encoding]::UTF8) | ConvertFrom-Json

$ledgerMap = @{}
foreach ($line in [System.IO.File]::ReadAllLines((Resolve-Path "ledger/ledger.jsonl"), [System.Text.Encoding]::UTF8)) {
    if ([string]::IsNullOrWhiteSpace($line)) { continue }
    $obj = $line | ConvertFrom-Json
    $ledgerMap[$obj.id] = $obj
}

$candMap = @{}
foreach ($c in $audit.lemma_candidates) {
    $candMap[$c.provisional_id] = $c
}

foreach ($c in $audit.lemma_candidates) {
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.AppendLine("# Lemma Verification Input (mode: lemma)")
    [void]$sb.AppendLine("")
    [void]$sb.AppendLine("- provisional_id: $($c.provisional_id)")
    [void]$sb.AppendLine("- mode: lemma")
    [void]$sb.AppendLine("")
    [void]$sb.AppendLine("## Statement")
    [void]$sb.AppendLine($c.statement)
    [void]$sb.AppendLine("")
    [void]$sb.AppendLine("## Hypotheses")
    if ($c.hypotheses -and $c.hypotheses.Count -gt 0) {
        foreach ($h in $c.hypotheses) { [void]$sb.AppendLine("- $h") }
    } else {
        [void]$sb.AppendLine("- (none)")
    }
    [void]$sb.AppendLine("")
    [void]$sb.AppendLine("## Unverified Premises Declared by Candidate")
    if ($c.unverified_premises -and $c.unverified_premises.Count -gt 0) {
        foreach ($u in $c.unverified_premises) { [void]$sb.AppendLine("- $u") }
    } else {
        [void]$sb.AppendLine("- (none)")
    }
    [void]$sb.AppendLine("")
    [void]$sb.AppendLine("## Depends On (Public Statements Only)")
    if ($c.depends_on -and $c.depends_on.Count -gt 0) {
        foreach ($depId in $c.depends_on) {
            if ($ledgerMap.ContainsKey($depId)) {
                $d = $ledgerMap[$depId]
                [void]$sb.AppendLine("### $depId (formal_status: $($d.formal_status))")
                [void]$sb.AppendLine("**Statement**: $($d.statement)")
                if ($d.hypotheses -and $d.hypotheses.Count -gt 0) {
                    [void]$sb.AppendLine("**Hypotheses**:")
                    foreach ($h in $d.hypotheses) { [void]$sb.AppendLine("- $h") }
                }
                if ($d.unverified_premises -and $d.unverified_premises.Count -gt 0) {
                    [void]$sb.AppendLine("**Unverified Premises**: " + ($d.unverified_premises -join "; "))
                }
                [void]$sb.AppendLine("")
            } elseif ($candMap.ContainsKey($depId)) {
                $d = $candMap[$depId]
                [void]$sb.AppendLine("### $depId (intra-round candidate; provisional)")
                [void]$sb.AppendLine("**Statement**: $($d.statement)")
                if ($d.hypotheses -and $d.hypotheses.Count -gt 0) {
                    [void]$sb.AppendLine("**Hypotheses**:")
                    foreach ($h in $d.hypotheses) { [void]$sb.AppendLine("- $h") }
                }
                if ($d.unverified_premises -and $d.unverified_premises.Count -gt 0) {
                    [void]$sb.AppendLine("**Unverified Premises**: " + ($d.unverified_premises -join "; "))
                }
                [void]$sb.AppendLine("")
            } else {
                throw "Missing dependency $depId for $($c.provisional_id)"
            }
        }
    } else {
        [void]$sb.AppendLine("- (none)")
        [void]$sb.AppendLine("")
    }
    [void]$sb.AppendLine("## Proof")
    [void]$sb.AppendLine($c.proof)

    $outPath = Join-Path (Resolve-Path "record/scratch") "verify_$($c.provisional_id).md"
    [System.IO.File]::WriteAllText($outPath, $sb.ToString(), $utf8NoBom)
    Write-Host "Wrote $outPath ($($sb.Length) chars)"
}
