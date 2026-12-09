$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

$audit = [System.IO.File]::ReadAllText((Resolve-Path "rounds/R11/audit.json"), [System.Text.Encoding]::UTF8) | ConvertFrom-Json
$plan = [System.IO.File]::ReadAllText((Resolve-Path "rounds/R11/plan.json"), [System.Text.Encoding]::UTF8) | ConvertFrom-Json

# 1. Load blind lemma verdicts and filter accepted candidates
$verdictMap = @{}
foreach ($c in $audit.lemma_candidates) {
    $vPath = "rounds/R11/verdicts/$($c.provisional_id).json"
    $v = [System.IO.File]::ReadAllText((Resolve-Path $vPath), [System.Text.Encoding]::UTF8) | ConvertFrom-Json
    $verdictMap[$c.provisional_id] = $v
}

$acceptedSet = @{}
foreach ($c in $audit.lemma_candidates) {
    $v = $verdictMap[$c.provisional_id]
    $okVerdict = ($v.verdict -eq "合格" -or $v.verdict -eq "前提つき合格")
    if ($okVerdict -and ($v.confidence -ge 0.7)) {
        $acceptedSet[$c.provisional_id] = $true
    }
}

# Collect all intra-round C-R11-yy dependencies from depends_on, candidate unverified_premises, and verdict unverified_premises
function Get-IntraDeps($c, $v) {
    $refs = New-Object System.Collections.Generic.HashSet[string]
    foreach ($dep in $c.depends_on) {
        if ($dep -match '^(C-R11-\d{2})') { [void]$refs.Add($Matches[1]) }
    }
    foreach ($u in $c.unverified_premises) {
        foreach ($m in [regex]::Matches($u, 'C-R11-\d{2}')) {
            if ($m.Value -ne $c.provisional_id) { [void]$refs.Add($m.Value) }
        }
    }
    if ($v.unverified_premises) {
        foreach ($u in $v.unverified_premises) {
            foreach ($m in [regex]::Matches($u, 'C-R11-\d{2}')) {
                if ($m.Value -ne $c.provisional_id) { [void]$refs.Add($m.Value) }
            }
        }
    }
    return $refs
}

# Transitive closure over intra-round dependencies
$changed = $true
while ($changed) {
    $changed = $false
    foreach ($c in $audit.lemma_candidates) {
        if (-not $acceptedSet.ContainsKey($c.provisional_id)) { continue }
        $refs = Get-IntraDeps $c $verdictMap[$c.provisional_id]
        foreach ($dep in $refs) {
            if (-not $acceptedSet.ContainsKey($dep)) {
                $acceptedSet.Remove($c.provisional_id)
                $changed = $true
                break
            }
        }
    }
}

# Assign L-0147..
$nextNum = 147
$idMap = @{}
$acceptedList = @()
foreach ($c in $audit.lemma_candidates) {
    if ($acceptedSet.ContainsKey($c.provisional_id)) {
        $newId = ("L-{0:D4}" -f $nextNum)
        $idMap[$c.provisional_id] = $newId
        $acceptedList += [PSCustomObject]@{ Cand = $c; NewId = $newId; Verdict = $verdictMap[$c.provisional_id] }
        $nextNum++
    }
}

Write-Host "Accepted mapping ($($acceptedList.Count) lemmas):"
foreach ($item in $acceptedList) {
    Write-Host "  $($item.Cand.provisional_id) -> $($item.NewId) ($($item.Verdict.verdict), conf=$($item.Verdict.confidence))"
}

Write-Host "Rejected / Excluded candidates:"
foreach ($c in $audit.lemma_candidates) {
    if (-not $acceptedSet.ContainsKey($c.provisional_id)) {
        $v = $verdictMap[$c.provisional_id]
        Write-Host "  $($c.provisional_id): $($v.verdict) (conf=$($v.confidence))"
    }
}

# Helper to rewrite intra-round IDs in text/arrays
function Rewrite-Ids([string]$text, [hashtable]$map) {
    $res = $text
    foreach ($k in ($map.Keys | Sort-Object -Descending)) {
        $res = $res.Replace($k, $map[$k])
    }
    return $res
}

# 2. Write ledger/proofs/L-0147..md and prepare ledger/queue JSON lines
$ledgerLines = New-Object System.Collections.Generic.List[string]
$queueLines = New-Object System.Collections.Generic.List[string]

foreach ($item in $acceptedList) {
    $c = $item.Cand
    $lid = $item.NewId
    $v = $item.Verdict
    $priority = [int]($lid.Substring(2))

    $deps = @()
    foreach ($d in $c.depends_on) {
        if ($idMap.ContainsKey($d)) { $deps += $idMap[$d] } else { $deps += $d }
    }

    $stmt = Rewrite-Ids $c.statement $idMap
    $hyps = @()
    foreach ($h in $c.hypotheses) { $hyps += (Rewrite-Ids $h $idMap) }
    $proofText = Rewrite-Ids $c.proof $idMap
    $unv = @()
    foreach ($u in $c.unverified_premises) { $unv += (Rewrite-Ids $u $idMap) }

    foreach ($checkStr in (@($stmt, $proofText) + $hyps + $deps + $unv)) {
        if ($checkStr -match 'C-R11-') {
            throw "Unresolved C-R11- reference found in $lid ($($c.provisional_id)): $checkStr"
        }
    }

    # Write ledger/proofs/L-01xx.md
    $md = New-Object System.Text.StringBuilder
    [void]$md.AppendLine("# $lid")
    [void]$md.AppendLine("")
    [void]$md.AppendLine("- **仮ID**: $($c.provisional_id)")
    [void]$md.AppendLine("- **出典**: $($c.source)（ラウンド R11）")
    [void]$md.AppendLine("- **状態**: 非形式検証済み（形式状態: 未着手）")
    [void]$md.AppendLine("- **検証判定**: $($v.verdict)（confidence: $($v.confidence)）")
    [void]$md.AppendLine("- **難易度見積もり**: $($c.formalization.difficulty)")
    [void]$md.AppendLine("")
    [void]$md.AppendLine("## 主張")
    [void]$md.AppendLine($stmt)
    [void]$md.AppendLine("")
    [void]$md.AppendLine("## 仮定")
    foreach ($h in $hyps) { [void]$md.AppendLine("- $h") }
    [void]$md.AppendLine("")
    [void]$md.AppendLine("## 依存補題")
    if ($deps.Count -gt 0) {
        foreach ($d in $deps) { [void]$md.AppendLine("- ``$d``") }
    } else {
        [void]$md.AppendLine("- なし")
    }
    [void]$md.AppendLine("")
    [void]$md.AppendLine("## 未検証の前提")
    if ($unv.Count -gt 0) {
        foreach ($u in $unv) { [void]$md.AppendLine("- $u") }
    } else {
        [void]$md.AppendLine("- なし")
    }
    [void]$md.AppendLine("")
    [void]$md.AppendLine("## 証明")
    [void]$md.AppendLine($proofText)

    [System.IO.File]::WriteAllText((Join-Path (Resolve-Path "ledger/proofs") "$lid.md"), $md.ToString(), $utf8NoBom)

    $noteParts = @()
    if ($c.overlap -and $c.overlap.with) {
        $noteParts += "重なり($($c.overlap.with), $($c.overlap.relation)): $($c.overlap.proposal)"
    }
    if ($c.formalization.split) {
        $noteParts += "分割メモ: $($c.formalization.split)"
    }
    $notesStr = Rewrite-Ids ($noteParts -join " / ") $idMap

    $ledgerObj = [ordered]@{
        id = $lid
        provisional_id = $c.provisional_id
        statement = $stmt
        hypotheses = $hyps
        depends_on = $deps
        unverified_premises = $unv
        status = "非形式検証済み"
        formal_status = "未着手"
        source = $c.source
        round = "R11"
        confidence = $v.confidence
        difficulty = $c.formalization.difficulty
        proof_file = "ledger/proofs/$lid.md"
        notes = $notesStr
    }
    $ledgerLines.Add(($ledgerObj | ConvertTo-Json -Depth 10 -Compress))

    $queueObj = [ordered]@{
        id = $lid
        provisional_id = $c.provisional_id
        priority = $priority
        difficulty = $c.formalization.difficulty
        source = $c.source
        round = "R11"
        status = "queued"
        split_note = $c.formalization.split
        statement = $stmt
    }
    $queueLines.Add(($queueObj | ConvertTo-Json -Depth 10 -Compress))
}

# 3. Prepare dead_ends X-0065..
$deadLines = New-Object System.Collections.Generic.List[string]
$nextX = 65
foreach ($de in $audit.dead_ends) {
    $xid = ("X-{0:D4}" -f $nextX)
    $deObj = [ordered]@{
        id = $xid
        round = "R11"
        statement = $de.statement
        counterexample = $de.counterexample
        how_verified = $de.how_verified
        source = $de.source
    }
    $deadLines.Add(($deObj | ConvertTo-Json -Depth 10 -Compress))
    $nextX++
}

# 4. Prepare attempts P1..P4
$attemptLines = New-Object System.Collections.Generic.List[string]
foreach ($slotName in @("P1", "P2", "P3", "P4")) {
    $vPath = "rounds/R11/verdicts/$slotName.json"
    $pv = [System.IO.File]::ReadAllText((Resolve-Path $vPath), [System.Text.Encoding]::UTF8) | ConvertFrom-Json
    $slotPlan = $plan.slots | Where-Object { $_.slot -eq $slotName -or $_.id -eq $slotName }
    $dirVal = if ($slotPlan.direction) { $slotPlan.direction } elseif ($slotPlan.type) { $slotPlan.type } else { $null }
    $goalVal = if ($slotPlan.goal) { $slotPlan.goal } elseif ($slotPlan.target) { $slotPlan.target } else { $null }
    $attObj = [ordered]@{
        round = "R11"
        slot = $slotName
        direction = $dirVal
        goal = $goalVal
        verdict = $pv.verdict
        confidence = $pv.confidence
        lemma_count = $pv.lemma_verdicts.Count
        unverified_premises = $pv.unverified_premises
        draft_file = "rounds/R11/drafts/$slotName.md"
        verdict_file = $vPath
    }
    $attemptLines.Add(($attObj | ConvertTo-Json -Depth 10 -Compress))
}

function Append-Jsonl([string]$relPath, [System.Collections.Generic.List[string]]$linesToAdd) {
    if ($linesToAdd.Count -eq 0) {
        Write-Host "No lines to append to $relPath"
        return
    }
    $full = (Resolve-Path $relPath).Path
    $existing = [System.IO.File]::ReadAllText($full, [System.Text.Encoding]::UTF8)
    $prefix = if ($existing.Length -gt 0 -and (-not $existing.EndsWith("`n"))) { "`n" } else { "" }
    $payload = $prefix + ($linesToAdd -join "`n") + "`n"
    [System.IO.File]::AppendAllText($full, $payload, $utf8NoBom)
    Write-Host "Appended $($linesToAdd.Count) lines to $relPath"
}

Append-Jsonl "ledger/ledger.jsonl" $ledgerLines
Append-Jsonl "formal/queue.jsonl" $queueLines
Append-Jsonl "ledger/dead_ends.jsonl" $deadLines
Append-Jsonl "record/attempts.jsonl" $attemptLines

# 5. Validate all lines of all 4 JSONL files and check UTF-8 without BOM
foreach ($p in @("ledger/ledger.jsonl", "formal/queue.jsonl", "ledger/dead_ends.jsonl", "record/attempts.jsonl")) {
    $full = (Resolve-Path $p).Path
    $bytes = [System.IO.File]::ReadAllBytes($full)
    if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
        throw "BOM detected in $p"
    }
    $cnt = 0
    foreach ($ln in [System.IO.File]::ReadAllLines($full, [System.Text.Encoding]::UTF8)) {
        if ([string]::IsNullOrWhiteSpace($ln)) { continue }
        $null = $ln | ConvertFrom-Json
        $cnt++
    }
    Write-Host "JSONL OK (no BOM): $p ($cnt records)"
}
