import Proj.Problem
import Mathlib.Topology.Instances.Discrete
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# DefsTest: 定義の健全性テスト・同値性検査・非空虚性

`SPEC.md` §6（健全性チェック）および §2 の各定義の意図通りの振る舞いを検証する。
-/

namespace Proj

open Set

/-! ## 1. 閉包保存族・開基の基本性質と同値性 -/

/-- 有限族は閉包保存である（空族・単元集合族を含む）。 -/
theorem isClosurePreserving_of_finite {X : Type*} [TopologicalSpace X]
    {𝒜 : Set (Set X)} (h𝒜 : 𝒜.Finite) : IsClosurePreserving 𝒜 := by
  intro 𝒜' h𝒜'
  exact (h𝒜.subset h𝒜').closure_sUnion

example {X : Type*} [TopologicalSpace X] : IsClosurePreserving (∅ : Set (Set X)) :=
  isClosurePreserving_of_finite finite_empty

example {X : Type*} [TopologicalSpace X] (A : Set X) : IsClosurePreserving ({A} : Set (Set X)) :=
  isClosurePreserving_of_finite (finite_singleton A)

/-- SPEC §2.4 の `IsOpenBase` は Mathlib の `TopologicalSpace.IsTopologicalBasis` と同値である。 -/
theorem isOpenBase_iff_isTopologicalBasis {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) :
    IsOpenBase ℬ ↔ TopologicalSpace.IsTopologicalBasis ℬ := by
  constructor
  · rintro ⟨h_open, h_nhds⟩
    exact TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds h_open
      fun a u ha hu => h_nhds a u hu ha
  · intro hB
    refine ⟨fun B hB' => hB.isOpen hB', fun x U hU hx => ?_⟩
    exact hB.exists_subset_of_mem_open hx hU

/-- SPEC §2.1 の正則空間の表現（開集合分離形）と Mathlib の `RegularSpace` の同値性。 -/
theorem regularSpace_iff_open_separation (X : Type*) [TopologicalSpace X] :
    RegularSpace X ↔
      ∀ F : Set X, ∀ x : X, IsClosed F → x ∉ F →
        ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ F ⊆ V ∧ Disjoint U V := by
  constructor
  · intro hReg F x hF hx
    have hdisj := hReg.regular hF hx
    rw [Filter.disjoint_iff] at hdisj
    rcases hdisj with ⟨V', hV', U', hU', hUV⟩
    rcases mem_nhdsSet_iff_exists.mp hV' with ⟨V, hVo, hFV, hVV'⟩
    rcases mem_nhds_iff.mp hU' with ⟨U, hUU', hUo, hxU⟩
    exact ⟨U, V, hUo, hVo, hxU, hFV, hUV.symm.mono hUU' hVV'⟩
  · intro h
    refine ⟨fun {F x} hF hx => ?_⟩
    rcases h F x hF hx with ⟨U, V, hUo, hVo, hxU, hFV, hUV⟩
    exact Filter.disjoint_iff.mpr ⟨V, hVo.mem_nhdsSet.mpr hFV, U, hUo.mem_nhds hxU, hUV.symm⟩

/-- SPEC §2.1 の T₃ 空間 (`T1Space ∧ RegularSpace`) と Mathlib の `T3Space` の同値性。 -/
theorem t3Space_iff_t1_and_regular (X : Type*) [TopologicalSpace X] :
    T3Space X ↔ T1Space X ∧ RegularSpace X := by
  constructor
  · intro _
    exact ⟨inferInstance, inferInstance⟩
  · rintro ⟨_, hReg⟩
    exact @instT3Space X _ inferInstance hReg

/-! ## 2. 離散空間（空空間・有限 T₁ 空間・無限離散空間）に対する健全性チェック -/

/-- 任意の離散空間は M₃ 空間である。 -/
theorem isM3_of_discrete (X : Type*) [TopologicalSpace X] [DiscreteTopology X] : IsM3 X := by
  refine ⟨inferInstance, fun U _ => U, ?_, ?_, ?_⟩
  · intro U _ _
    exact isOpen_discrete U
  · intro U _
    refine ⟨(iUnion_const U).symm, ?_⟩
    simp_rw [(isClosed_discrete U).closure_eq]
    exact (iUnion_const U).symm
  · intro U V _ _ hUV _
    exact hUV

/-- 任意の離散空間は M₁ 空間である。 -/
theorem isM1_of_discrete (X : Type*) [TopologicalSpace X] [DiscreteTopology X] : IsM1 X := by
  refine ⟨inferInstance, inferInstance, range singleton, ?_, ?_⟩
  · refine ⟨fun B _ => isOpen_discrete B, fun x U _ hx => ?_⟩
    exact ⟨{x}, mem_range_self x, mem_singleton x, singleton_subset_iff.mpr hx⟩
  · refine ⟨fun _ => range singleton, (iUnion_const _).symm, fun _ => ?_⟩
    intro 𝒜' _
    rw [(isClosed_discrete (⋃₀ 𝒜')).closure_eq]
    ext x
    simp only [mem_sUnion, mem_iUnion, exists_prop]
    constructor
    · rintro ⟨A, hA, hxA⟩
      exact ⟨A, hA, subset_closure hxA⟩
    · rintro ⟨A, hA, hxA⟩
      rw [(isClosed_discrete A).closure_eq] at hxA
      exact ⟨A, hA, hxA⟩

-- 空空間 X = ∅
example : IsM3 Empty := isM3_of_discrete Empty
example : IsM1 Empty := isM1_of_discrete Empty

-- 空空間に対する SPEC §6 の明示的構成（ℬ = ∅, ℬₙ = ∅）
example : IsOpenBase (∅ : Set (Set Empty)) ∧ IsSigmaClosurePreserving (∅ : Set (Set Empty)) := by
  refine ⟨⟨fun _ h => h.elim, fun x => x.elim⟩, fun _ => ∅, (iUnion_const ∅).symm, ?_⟩
  intro _
  exact isClosurePreserving_of_finite finite_empty

-- 有限 T₁ 空間（一点空間・二点空間）
example : IsM3 Unit := isM3_of_discrete Unit
example : IsM1 Unit := isM1_of_discrete Unit
example : IsM3 Bool := isM3_of_discrete Bool
example : IsM1 Bool := isM1_of_discrete Bool

-- 無限離散空間（ℕ の離散位相）
example : IsM3 ℕ := isM3_of_discrete ℕ
example : IsM1 ℕ := isM1_of_discrete ℕ

/-! ## 3. 距離空間・ℝ に対する健全性チェック -/

open scoped Classical in
/-- 任意の距離空間は M₃ 空間である（SPEC §6 距離空間ケース）。 -/
theorem isM3_of_metric (X : Type*) [MetricSpace X] : IsM3 X := by
  refine ⟨inferInstance,
    fun U n => if U = univ then univ else {x : X | 1 / ((n : ℝ) + 1) < Metric.infDist x Uᶜ},
    ?_, ?_, ?_⟩
  · intro U _ n
    by_cases hU : U = univ
    · simp [hU]
    · simp only [hU, ↓reduceIte]
      exact isOpen_lt continuous_const (Metric.continuous_infDist_pt Uᶜ)
  · intro U hU
    by_cases hUuniv : U = univ
    · subst hUuniv
      simp [iUnion_const]
    · have hne : Uᶜ.Nonempty := by
        rw [nonempty_compl]
        exact hUuniv
      have hsub : ∀ n : ℕ, {x : X | 1 / ((n : ℝ) + 1) < Metric.infDist x Uᶜ} ⊆ U := by
        intro n x hx
        by_contra hxU
        have hmem : x ∈ Uᶜ := hxU
        have hzero : Metric.infDist x Uᶜ = 0 := Metric.infDist_zero_of_mem hmem
        change 1 / ((n : ℝ) + 1) < Metric.infDist x Uᶜ at hx
        rw [hzero] at hx
        linarith [show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity]
      have hcl_sub : ∀ n : ℕ,
          closure {x : X | 1 / ((n : ℝ) + 1) < Metric.infDist x Uᶜ} ⊆ U := by
        intro n x hx
        have hcl_le :
            closure {y : X | 1 / ((n : ℝ) + 1) < Metric.infDist y Uᶜ} ⊆
              {y : X | 1 / ((n : ℝ) + 1) ≤ Metric.infDist y Uᶜ} := by
          refine closure_minimal (fun y (hy : 1 / ((n : ℝ) + 1) < Metric.infDist y Uᶜ) =>
            le_of_lt hy) ?_
          exact isClosed_le continuous_const (Metric.continuous_infDist_pt Uᶜ)
        have hx' : 1 / ((n : ℝ) + 1) ≤ Metric.infDist x Uᶜ := hcl_le hx
        by_contra hxU
        have hzero : Metric.infDist x Uᶜ = 0 := Metric.infDist_zero_of_mem hxU
        rw [hzero] at hx'
        linarith [show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity]
      simp only [hUuniv, ↓reduceIte]
      constructor
      · refine Subset.antisymm (fun x hxU => ?_) (iUnion_subset hsub)
        have hpos : 0 < Metric.infDist x Uᶜ :=
          (hU.isClosed_compl.notMem_iff_infDist_pos hne).mp (notMem_compl_iff.mpr hxU)
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
        exact mem_iUnion.mpr ⟨n, hn⟩
      · refine Subset.antisymm (fun x hxU => ?_) (iUnion_subset hcl_sub)
        have hpos : 0 < Metric.infDist x Uᶜ :=
          (hU.isClosed_compl.notMem_iff_infDist_pos hne).mp (notMem_compl_iff.mpr hxU)
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
        exact mem_iUnion.mpr ⟨n, subset_closure hn⟩
  · intro U V _ _ hUV n
    by_cases hV : V = univ
    · simp [hV]
    · have hU : U ≠ univ := fun h => hV (univ_subset_iff.mp (h ▸ hUV))
      simp only [hU, ↓reduceIte, hV]
      have hVne : Vᶜ.Nonempty := nonempty_compl.mpr hV
      intro x hx
      have hle : Metric.infDist x Uᶜ ≤ Metric.infDist x Vᶜ :=
        Metric.infDist_le_infDist_of_subset (compl_subset_compl.mpr hUV) hVne
      exact lt_of_lt_of_le (show 1 / ((n : ℝ) + 1) < Metric.infDist x Uᶜ from hx) hle

/-- 第二可算 T₃ 空間（したがって ℝ）は M₁ 空間である。 -/
theorem isM1_of_secondCountable_t3 (X : Type*) [TopologicalSpace X]
    [T1Space X] [RegularSpace X] [SecondCountableTopology X] : IsM1 X := by
  obtain ⟨b, hb⟩ := TopologicalSpace.exists_seq_basis X
  refine ⟨inferInstance, inferInstance, range b, (isOpenBase_iff_isTopologicalBasis _).mpr hb, ?_⟩
  refine ⟨fun n => {b n}, ?_, fun n => isClosurePreserving_of_finite (finite_singleton (b n))⟩
  ext A
  simp [mem_range]

example : IsM3 ℝ := isM3_of_metric ℝ
example : IsM1 ℝ := isM1_of_secondCountable_t3 ℝ

/-! ## 4. M₃ 条件からの正則性・T₃ 性の導出（SPEC §6 最終行） -/

/-- SPEC §6: M₃ 空間は自動的に正則空間（したがって T₃ 空間）である。 -/
theorem regularSpace_of_isM3 (X : Type*) [TopologicalSpace X] (h : IsM3 X) : RegularSpace X := by
  obtain ⟨_, S, hopen, hcov, _⟩ := h
  rw [regularSpace_iff_open_separation]
  intro F x hF hx
  have hxF : x ∈ Fᶜ := hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp ((hcov Fᶜ hF.isOpen_compl).1 ▸ hxF)
  have hcl_sub : closure (S Fᶜ n) ⊆ Fᶜ :=
    (subset_iUnion (fun k => closure (S Fᶜ k)) n).trans (hcov Fᶜ hF.isOpen_compl).2.symm.subset
  refine ⟨S Fᶜ n, (closure (S Fᶜ n))ᶜ, hopen Fᶜ hF.isOpen_compl n, isClosed_closure.isOpen_compl,
    hn, subset_compl_comm.mp hcl_sub, ?_⟩
  exact disjoint_compl_right.mono_left subset_closure

example (X : Type*) [TopologicalSpace X] (h : IsM3 X) : T3Space X := by
  have : T1Space X := h.1
  have : RegularSpace X := regularSpace_of_isM3 X h
  exact inferInstance

/-! ## 5. 非 T₁ 空間（Sierpiński 空間）に対する健全性チェック（SPEC §6） -/

/-- Sierpiński 空間の位相（台集合 `Bool` 上で `∅, {true}, univ` のみを開集合とする）。 -/
@[instance_reducible]
def sierpinskiTop : TopologicalSpace Bool where
  IsOpen s := s = ∅ ∨ s = {true} ∨ s = univ
  isOpen_univ := Or.inr (Or.inr rfl)
  isOpen_inter s t hs ht := by
    rcases hs with rfl | rfl | rfl <;> rcases ht with rfl | rfl | rfl <;> simp
  isOpen_sUnion S hS := by
    by_cases hU : univ ∈ S
    · exact Or.inr (Or.inr (eq_univ_iff_forall.mpr fun x => mem_sUnion.mpr ⟨univ, hU, mem_univ x⟩))
    · by_cases hT : ({true} : Set Bool) ∈ S
      · refine Or.inr (Or.inl (Subset.antisymm ?_ (subset_sUnion_of_mem hT)))
        intro x hx
        rcases mem_sUnion.mp hx with ⟨A, hAS, hxA⟩
        rcases hS A hAS with rfl | rfl | rfl
        · exact hxA.elim
        · exact hxA
        · exact (hU hAS).elim
      · refine Or.inl (eq_empty_iff_forall_notMem.mpr fun x hx => ?_)
        rcases mem_sUnion.mp hx with ⟨A, hAS, hxA⟩
        rcases hS A hAS with rfl | rfl | rfl
        · exact hxA.elim
        · exact hT hAS
        · exact hU hAS

/-- Sierpiński 空間は T₁ 空間ではなく、したがって M₃ 空間でも M₁ 空間でもない。 -/
theorem sierpinski_not_t1 : @T1Space Bool sierpinskiTop → False := by
  intro hT1
  have hcl : @IsClosed Bool sierpinskiTop {true} := @isClosed_singleton Bool sierpinskiTop hT1 true
  have hop : @IsOpen Bool sierpinskiTop ({true}ᶜ) := hcl.isOpen_compl
  have hcompl : ({true}ᶜ : Set Bool) = {false} := by
    ext b
    cases b <;> simp
  rw [hcompl] at hop
  rcases hop with h1 | h2 | h3
  · have : (false : Bool) ∈ (∅ : Set Bool) := h1 ▸ mem_singleton false
    exact this
  · have : (false : Bool) ∈ ({true} : Set Bool) := h2 ▸ mem_singleton false
    simp at this
  · have : (true : Bool) ∈ ({false} : Set Bool) := h3.symm ▸ mem_univ true
    simp at this

example : ¬ @IsM3 Bool sierpinskiTop := fun h => sierpinski_not_t1 h.1
example : ¬ @IsM1 Bool sierpinskiTop := fun h => sierpinski_not_t1 h.1

/-- Sierpiński 空間では T₁ 条件を外しても層化条件 (i) が成り立たない（SPEC §6）。 -/
example : ¬ ∃ S : Set Bool → ℕ → Set Bool,
    (∀ U : Set Bool, @IsOpen Bool sierpinskiTop U → ∀ n : ℕ, @IsOpen Bool sierpinskiTop (S U n)) ∧
    (∀ U : Set Bool, @IsOpen Bool sierpinskiTop U →
      U = (⋃ n, S U n) ∧ U = (⋃ n, @closure Bool sierpinskiTop (S U n))) := by
  rintro ⟨S, hopen, hcov⟩
  have hUopen : @IsOpen Bool sierpinskiTop {true} := Or.inr (Or.inl rfl)
  obtain ⟨hcov1, hcov2⟩ := hcov {true} hUopen
  have htrue : (true : Bool) ∈ (⋃ n, S {true} n) := hcov1 ▸ mem_singleton true
  obtain ⟨n, hn⟩ := mem_iUnion.mp htrue
  have hSn_sub : S {true} n ⊆ {true} :=
    (subset_iUnion (fun k => S {true} k) n).trans hcov1.symm.subset
  have hSn_eq : S {true} n = {true} := by
    rcases hopen {true} hUopen n with h0 | h1 | h2
    · rw [h0] at hn
      exact hn.elim
    · exact h1
    · have : (false : Bool) ∈ ({true} : Set Bool) := hSn_sub (h2.symm ▸ mem_univ false)
      simp at this
  have hcl_sub : @closure Bool sierpinskiTop (S {true} n) ⊆ {true} :=
    (subset_iUnion (fun k => @closure Bool sierpinskiTop (S {true} k)) n).trans hcov2.symm.subset
  have hfalse_cl : (false : Bool) ∈ @closure Bool sierpinskiTop {true} := by
    let : TopologicalSpace Bool := sierpinskiTop
    rw [mem_closure_iff]
    intro o ho hfo
    rcases ho with rfl | rfl | rfl
    · exact hfo.elim
    · simp at hfo
    · exact ⟨true, mem_univ true, mem_singleton true⟩
  rw [hSn_eq] at hcl_sub
  have : (false : Bool) ∈ ({true} : Set Bool) := hcl_sub hfalse_cl
  simp at this

/-! ## 6. 空虚性の否定（仮定を満たす空間の存在） -/

/-- `MainStatement` の仮定（`IsM3 X`）を満たす `(X : Type)` が存在する。 -/
theorem nonvacuity_witness : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=
  ⟨Unit, inferInstance, isM3_of_discrete Unit⟩

example : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X ∧ IsM1 X :=
  ⟨ℝ, inferInstance, isM3_of_metric ℝ, isM1_of_secondCountable_t3 ℝ⟩

end Proj