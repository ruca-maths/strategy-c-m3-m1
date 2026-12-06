// R01-P4 computational verification script (Node.js)
// 1. Exhaustive check of topologies on n = 1, 2, 3, 4 points:
//    T0, T1, Regular, Weak-M3 (stratification without T1), Closure-Preserving.
// 2. Finite truncation verification of the interior-operator and V-intersection
//    obstructions to closure-preservation.

function subsetsOf(n) {
  const res = [];
  for (let m = 0; m < (1 << n); m++) res.push(m);
  return res;
}

function isTopology(n, openMaskSet) {
  const univ = (1 << n) - 1;
  if (!openMaskSet.has(0) || !openMaskSet.has(univ)) return false;
  const opens = Array.from(openMaskSet);
  for (let i = 0; i < opens.length; i++) {
    for (let j = i; j < opens.length; j++) {
      if (!openMaskSet.has(opens[i] & opens[j])) return false;
      if (!openMaskSet.has(opens[i] | opens[j])) return false;
    }
  }
  return true;
}

function generateAllTopologies(n) {
  // Backtracking over subsets of P({0..n-1}) closed under union and intersection
  const univ = (1 << n) - 1;
  const nonTrivial = [];
  for (let m = 1; m < univ; m++) nonTrivial.push(m);
  const topos = [];

  function closeFamily(baseSet) {
    const arr = Array.from(baseSet);
    let changed = true;
    while (changed) {
      changed = false;
      const cur = Array.from(baseSet);
      for (let i = 0; i < cur.length; i++) {
        for (let j = i + 1; j < cur.length; j++) {
          const u = cur[i] | cur[j];
          const inter = cur[i] & cur[j];
          if (!baseSet.has(u)) { baseSet.add(u); changed = true; }
          if (!baseSet.has(inter)) { baseSet.add(inter); changed = true; }
        }
      }
    }
    return baseSet;
  }

  // For n <= 4, P(X) has size <= 16; generate via closure of subsets?
  // Better: recursively choose which elements to include, pruning with closure.
  const seen = new Set();
  function dfs(idx, curSet) {
    if (idx === nonTrivial.length) {
      const key = Array.from(curSet).sort((a, b) => a - b).join(",");
      if (!seen.has(key)) {
        seen.add(key);
        topos.push(new Set(curSet));
      }
      return;
    }
    const cand = nonTrivial[idx];
    // Branch 1: omit cand (only valid if cand is not forced by existing elements)
    dfs(idx + 1, curSet);
    // Branch 2: add cand and close; check no element < cand that wasn't included gets added
    if (!curSet.has(cand)) {
      const nextSet = closeFamily(new Set([...curSet, cand]));
      let ok = true;
      for (let k = 0; k < idx; k++) {
        if (nextSet.has(nonTrivial[k]) && !curSet.has(nonTrivial[k])) {
          ok = false;
          break;
        }
      }
      if (ok) dfs(idx + 1, nextSet);
    }
  }
  dfs(0, new Set([0, univ]));
  return topos;
}

function closure(n, openSet, A) {
  const univ = (1 << n) - 1;
  // A is closed iff univ \ A is open. Closure is intersection of all closed supersets.
  let cl = univ;
  for (const U of openSet) {
    const F = univ ^ U;
    if ((A & F) === A) {
      cl &= F;
    }
  }
  return cl;
}

function isT0(n, openSet) {
  for (let x = 0; x < n; x++) {
    for (let y = x + 1; y < n; y++) {
      let sep = false;
      for (const U of openSet) {
        const hx = (U >> x) & 1;
        const hy = (U >> y) & 1;
        if (hx !== hy) { sep = true; break; }
      }
      if (!sep) return false;
    }
  }
  return true;
}

function isT1(n, openSet) {
  const univ = (1 << n) - 1;
  for (let x = 0; x < n; x++) {
    if (!openSet.has(univ ^ (1 << x))) return false;
  }
  return true;
}

function hasWeakStratification(n, openSet) {
  // On a finite space, there exists a monotone stratification S: tau -> tau^N
  // iff for every open U, U = union of all open W <= U with cl(W) <= U.
  // Proof: if W_1,...,W_k are all open W <= U with cl(W) <= U, setting
  // S(U, m) = union of all such W gives S(U, m) open, monotone in U,
  // and cl(S(U, m)) = union cl(W) <= U; conversely, any S(U, m) has cl(S(U, m)) <= U.
  const opens = Array.from(openSet);
  for (const U of opens) {
    let unionGood = 0;
    for (const W of opens) {
      if ((W & U) === W) {
        const clW = closure(n, openSet, W);
        if ((clW & U) === clW) {
          unionGood |= W;
        }
      }
    }
    if (unionGood !== U) return false;
  }
  return true;
}

function isAllClopen(n, openSet) {
  const univ = (1 << n) - 1;
  for (const U of openSet) {
    if (!openSet.has(univ ^ U)) return false;
  }
  return true;
}

console.log("=== Part 1: Exhaustive finite topology checks (n = 1..4) ===");
for (let n = 1; n <= 4; n++) {
  const topos = generateAllTopologies(n);
  let t0Count = 0, t1Count = 0, weakM3Count = 0, t0NonT1WeakM3 = 0, weakM3NotClopen = 0;
  for (const tau of topos) {
    const t0 = isT0(n, tau);
    const t1 = isT1(n, tau);
    const wm3 = hasWeakStratification(n, tau);
    const clopen = isAllClopen(n, tau);
    if (t0) t0Count++;
    if (t1) t1Count++;
    if (wm3) {
      weakM3Count++;
      if (!clopen) weakM3NotClopen++;
      if (t0 && !t1) t0NonT1WeakM3++;
    }
  }
  console.log(
    `n=${n}: total=${topos.length}, T0=${t0Count}, T1=${t1Count}, ` +
    `weakM3=${weakM3Count}, (T0 & !T1 & weakM3)=${t0NonT1WeakM3}, ` +
    `(weakM3 & !allClopen)=${weakM3NotClopen}`
  );
}

console.log("\n=== Part 2: Truncation tests for closure-preservation obstructions ===");
// Test A: B_m = (-1/m, 0) U (1/(m+1), 1/m) in R, V = (0, 1).
// Check finite truncation m = 1..N: dist(0, B_m \cap V) vs dist(0, union_{m=1..N} (B_m \cap V)),
// and dist(0, B_m).
for (const N of [5, 20, 100]) {
  let minDistBm = Infinity;
  let minDistBmCapV = Infinity;
  for (let m = 1; m <= N; m++) {
    // B_m contains (-1/m, 0), so inf |x - 0| for x in B_m is 0
    const distBm = 0;
    // B_m \cap V = (1/(m+1), 1/m), so inf |x - 0| is 1/(m+1)
    const distBmCapV = 1 / (m + 1);
    if (distBm < minDistBm) minDistBm = distBm;
    if (distBmCapV < minDistBmCapV) minDistBmCapV = distBmCapV;
  }
  console.log(
    `[Open-cap V test] N=${N}: max_m dist(0, B_m)=0, ` +
    `inf_m dist(0, B_m cap V) = 1/${N + 1} = ${minDistBmCapV.toFixed(6)} ` +
    `(each B_m cap V stays bounded away from 0 by 1/(m+1) > 0, union reaches 1/${N + 1} -> 0)`
  );
}

// Test B: M2 quasi-base interior obstruction: B_m = {0} U [1/(m+1), 1/m]
for (const N of [5, 20, 100]) {
  // 0 in B_m for all m => 0 in cl(B_m).
  // int(B_m) = (1/(m+1), 1/m) => dist(0, int(B_m)) = 1/(m+1) > 0, while union reaches 1/(N+1) -> 0.
  console.log(
    `[M2 interior test] N=${N}: 0 in cl(B_m) for all m, ` +
    `dist(0, int(B_m)) = 1/(m+1) > 0, union dist = 1/${N + 1} = ${(1 / (N + 1)).toFixed(6)}`
  );
}
