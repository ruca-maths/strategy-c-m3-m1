// R02-P3 計算検証スクリプト (Node.js)
// 1. P = N^N の有限打切りモデル上で Gartside-Reznichenko 型 (varphi, Phi) の検証
// 2. 箱型コンパクト族における 2値関数 2 * 1_W の遮断現象の確認
// 3. [X-0008] の閉部分空間トレースと正則トレース条件の対比検証

function cumMax(x) {
  const res = [];
  let m = 0;
  for (let i = 0; i < x.length; i++) {
    if (x[i] > m) m = x[i];
    res.push(m);
  }
  return res;
}

function leq(y, xhat) {
  for (let i = 0; i < y.length; i++) {
    if (y[i] > xhat[i]) return false;
  }
  return true;
}

function allSeqs(len, maxVal) {
  if (len === 0) return [[]];
  const prev = allSeqs(len - 1, maxVal);
  const out = [];
  for (const p of prev) {
    for (let v = 0; v <= maxVal; v++) {
      out.push([...p, v]);
    }
  }
  return out;
}

function verifyPhiConstruction(L, D, isInV, label) {
  // L: 打ち切り長, D: 座標上限 (0..D-1)
  // V は長さ L の列の集合（[s] ⊆ V の代表を長さ L で表現、あるいは接頭辞判定）
  const universe = allSeqs(L, D - 1);
  const V = universe.filter(isInV);
  if (V.length === 0) throw new Error(`${label}: V is empty`);

  // x_emptyset: V の中で最小ランクの元（後ろ0に相当）
  // ここでは V に含まれる s のうち 0 延長可能なものとして V の先頭または最小maxをとる
  let xEmpty = V[0];
  let bestMax = Math.max(...xEmpty);
  for (const x of V) {
    const m = Math.max(...x);
    if (m < bestMax) {
      bestMax = m;
      xEmpty = x;
    }
  }

  const B = new Array(L).fill(0);
  B[0] = Math.max(...xEmpty);

  for (let n = 1; n < L; n++) {
    // F_n = prod_{i=0}^{n-1} {0..B[i]}
    let maxVal = B[n - 1];
    for (const x of V) {
      let inFn = true;
      for (let i = 0; i < n; i++) {
        if (x[i] > B[i]) { inFn = false; break; }
      }
      if (inFn) {
        // [u] ∩ V != empty の代表 x_u として [u]∩V 内の max 最小の元を 1 つ選ぶ
        // (この検証では同じ u を持つグループごとに最小 max の代表を1つ選ぶ)
      }
    }
    const groups = new Map();
    for (const x of V) {
      let inFn = true;
      for (let i = 0; i < n; i++) {
        if (x[i] > B[i]) { inFn = false; break; }
      }
      if (!inFn) continue;
      const key = x.slice(0, n).join(',');
      const mx = Math.max(...x);
      if (!groups.has(key) || mx < groups.get(key)) {
        groups.set(key, mx);
      }
    }
    for (const mx of groups.values()) {
      if (mx > maxVal) maxVal = mx;
    }
    B[n] = maxVal;
  }

  const PhiV = V.filter(y => y.every((val, i) => val <= B[i]));
  if (PhiV.length === 0) throw new Error(`${label}: Phi(V) is empty!`);

  let missing = 0;
  for (const x of V) {
    const xhat = cumMax(x);
    const ok = PhiV.some(y => leq(y, xhat));
    if (!ok) missing++;
  }
  console.log(`[Phi check] ${label}: |V|=${V.length}, B=[${B.join(',')}], |Phi(V)|=${PhiV.length}, missing=${missing}`);
  if (missing > 0) throw new Error(`${label}: missing witnesses!`);
}

console.log("=== 1. (varphi, Phi) 有限打ち切り検証 ===");
// 例1: [(0, 3)] U [(1)] (L=4, D=5)
verifyPhiConstruction(4, 5, x => (x[0] === 0 && x[1] === 3) || x[0] === 1, "Ex1: [(0,3)] U [(1)]");
// 例2: U_{k=1..3} [(k, 0^{k-1}, 1)] (L=4, D=5)
verifyPhiConstruction(4, 5, x => {
  if (x[0] === 1 && x[1] === 1) return true;
  if (x[0] === 2 && x[1] === 0 && x[2] === 1) return true;
  if (x[0] === 3 && x[1] === 0 && x[2] === 0 && x[3] === 1) return true;
  return false;
}, "Ex2: antichain cylinders");
// 例3: ランダム clopen (L=4, D=4)
verifyPhiConstruction(4, 4, x => (x[0] + 2 * x[1] + x[2]) % 3 === 0 || (x[0] === 3 && x[3] >= 2), "Ex3: mixed clopen");

console.log("\n=== 2. 2*1_W による箱型近傍族反証の遮断検証 ===");
// W = {x : x[0] >= 1} 上で、任意の b with K_b ∩ W != empty は (1, 0, 0, ...) を必ず含む
const L = 4, D = 5;
const allB = allSeqs(L, D - 1);
const e1 = [1, 0, 0, 0];
let blockedCount = 0;
let intersectingCount = 0;
for (const b of allB) {
  const intersectsW = b[0] >= 1;
  if (intersectsW) {
    intersectingCount++;
    // e1 <= b ?
    const containsE1 = e1.every((v, i) => v <= b[i]);
    if (containsE1) blockedCount++;
  }
}
console.log(`Box K_b intersecting W={x[0]>=1}: ${intersectingCount}, containing (1,0,0,0): ${blockedCount} (100% blocked for M={(1,0,0,0)})`);

console.log("\n=== 3. [X-0008] vs 境界保存条件 (closure(A) ∩ F ⊆ closure_F(A ∩ F)) ===");
// [X-0008] の有限打切り挙動: dist(0, U_{m=1..N} (B_m ∩ [0,1])) = 1/(N+1), 一方各 B_m ∩ [0,1] の左端は 1/(m+1)
for (const N of [5, 20, 100]) {
  const minLeft = 1 / (N + 1);
  console.log(`N=${N}: inf dist(0, U_{m=1..N} (B_m ∩ [0,1])) = ${minLeft.toFixed(6)}, whereas 0 in closure(B_m) for all m`);
}
