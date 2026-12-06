import Proj.Statements.L0039

/-!
# Proof of Lemma `L-0039`

Formalizes ledger lemma `L-0039`.
-/

namespace Proj

namespace L0039Proof

private lemma cylinder_eq_iInter (s : List ℕ) :
    Aux.L0039.cylinder s = ⋂ i : Fin s.length, (fun x : ℕ → ℕ => x i.val) ⁻¹' {s[i.val]} := by
  ext x
  simp only [Aux.L0039.cylinder, Set.mem_ofPred_eq, Set.mem_iInter, Set.mem_preimage,
    Set.mem_singleton_iff]
  exact ⟨fun h i => h i.val i.isLt, fun h i hi => h ⟨i, hi⟩⟩

private lemma isClopen_cylinder (τ : TopologicalSpace ℕ) (hdisc : @DiscreteTopology ℕ τ)
    (s : List ℕ) : @IsClopen (ℕ → ℕ) (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ))
      (Aux.L0039.cylinder s) := by
  let _ := τ
  let _ := hdisc
  rw [cylinder_eq_iInter]
  exact isClopen_iInter_of_finite fun i =>
    (isClopen_discrete {s[i.val]}).preimage (continuous_apply i.val)

private lemma isOpenBase_cylinder (τ : TopologicalSpace ℕ) (hdisc : @DiscreteTopology ℕ τ) :
    @IsOpenBase (ℕ → ℕ) (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ))
      (Set.range Aux.L0039.cylinder) := by
  let _ := τ
  let _ := hdisc
  refine ⟨?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact (isClopen_cylinder τ hdisc s).isOpen
  · intro x U hU hx
    rw [isOpen_pi_iff] at hU
    obtain ⟨I, u, hu, hIU⟩ := hU x hx
    let m : ℕ := I.sup (· + 1)
    refine ⟨Aux.L0039.cylinder (Aux.L0039.restrict x m), ⟨_, rfl⟩, ?_, ?_⟩
    · intro i hi
      simp only [Aux.L0039.restrict, List.getElem_ofFn]
    · intro y hy
      apply hIU
      intro i hi
      have him : i < m := Nat.lt_of_lt_of_le (Nat.lt_succ_self i)
        (Finset.le_sup (f := (· + 1)) hi)
      have hlen : i < (Aux.L0039.restrict x m).length := by
        simpa [Aux.L0039.restrict] using him
      have hyi := hy i hlen
      simp only [Aux.L0039.restrict, List.getElem_ofFn] at hyi
      rw [hyi]
      exact (hu i hi).2

private lemma cylinder_inter_nonempty (s t : List ℕ)
    (hne : (Aux.L0039.cylinder s ∩ Aux.L0039.cylinder t).Nonempty) :
    (s.length ≤ t.length → Aux.L0039.cylinder t ⊆ Aux.L0039.cylinder s) ∧
      (t.length ≤ s.length → Aux.L0039.cylinder s ⊆ Aux.L0039.cylinder t) := by
  obtain ⟨x, hxs, hxt⟩ := hne
  constructor
  · intro hlen y hy i hi
    have hit : i < t.length := lt_of_lt_of_le hi hlen
    calc
      y i = t[i] := hy i hit
      _ = x i := (hxt i hit).symm
      _ = s[i] := hxs i hi
  · intro hlen y hy i hi
    have his : i < s.length := lt_of_lt_of_le hi hlen
    calc
      y i = s[i] := hy i his
      _ = x i := (hxs i his).symm
      _ = t[i] := hxt i hi

private lemma clopen_separation (τ : TopologicalSpace ℕ) (hdisc : @DiscreteTopology ℕ τ)
    (F W : Set (ℕ → ℕ))
    (hF : @IsClosed (ℕ → ℕ) (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) F)
    (hW : @IsOpen (ℕ → ℕ) (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) W)
    (hFW : F ⊆ W) :
    ∃ V : Set (ℕ → ℕ),
      @IsClopen (ℕ → ℕ) (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) V ∧ F ⊆ V ∧ V ⊆ W := by
  let _ := τ
  let _ := hdisc
  classical
  let e : ℕ → List ℕ := fun n => (Encodable.decode n).getD []
  have he_surj : Function.Surjective e := fun s =>
    ⟨Encodable.encode s, by simp [e]⟩
  let C : ℕ → Set (ℕ → ℕ) :=
    fun n => if Aux.L0039.cylinder (e n) ⊆ W then Aux.L0039.cylinder (e n) else ∅
  let D : ℕ → Set (ℕ → ℕ) :=
    fun n => if Aux.L0039.cylinder (e n) ⊆ Fᶜ then Aux.L0039.cylinder (e n) else ∅
  have hC_clopen : ∀ n, IsClopen (C n) := fun n => by
    dsimp [C]; split_ifs
    · exact isClopen_cylinder τ hdisc (e n)
    · exact isClopen_empty
  have hD_clopen : ∀ n, IsClopen (D n) := fun n => by
    dsimp [D]; split_ifs
    · exact isClopen_cylinder τ hdisc (e n)
    · exact isClopen_empty
  have hC_sub : ∀ n, C n ⊆ W := fun n => by
    dsimp [C]; split_ifs with h
    · exact h
    · exact Set.empty_subset W
  have hD_sub : ∀ n, D n ⊆ Fᶜ := fun n => by
    dsimp [D]; split_ifs with h
    · exact h
    · exact Set.empty_subset Fᶜ
  have hbase := (isOpenBase_cylinder τ hdisc).2
  have hW_cov : W = ⋃ n, C n := by
    apply Set.Subset.antisymm
    · intro x hxW
      obtain ⟨_, ⟨s, rfl⟩, hxs, hsW⟩ := hbase x W hW hxW
      obtain ⟨n, rfl⟩ := he_surj s
      exact Set.mem_iUnion.2 ⟨n, by simp [C, hsW, hxs]⟩
    · exact Set.iUnion_subset hC_sub
  have hFc_cov : Fᶜ = ⋃ n, D n := by
    apply Set.Subset.antisymm
    · intro x hxFc
      obtain ⟨_, ⟨t, rfl⟩, hxt, htFc⟩ := hbase x Fᶜ hF.isOpen_compl hxFc
      obtain ⟨n, rfl⟩ := he_surj t
      exact Set.mem_iUnion.2 ⟨n, by simp [D, htFc, hxt]⟩
    · exact Set.iUnion_subset hD_sub
  let C' : ℕ → Set (ℕ → ℕ) := fun n => C n \ ⋃ k : Fin n, D k.val
  let D' : ℕ → Set (ℕ → ℕ) := fun n => D n \ ⋃ k : Fin (n + 1), C k.val
  have hC'_open : ∀ n, IsOpen (C' n) := fun n =>
    (hC_clopen n).isOpen.sdiff (isClopen_iUnion_of_finite fun k : Fin n => hD_clopen k.val).isClosed
  have hD'_open : ∀ n, IsOpen (D' n) := fun n =>
    (hD_clopen n).isOpen.sdiff
      (isClopen_iUnion_of_finite fun k : Fin (n + 1) => hC_clopen k.val).isClosed
  let V : Set (ℕ → ℕ) := ⋃ n, C' n
  let V' : Set (ℕ → ℕ) := ⋃ n, D' n
  have hV_open : IsOpen V := isOpen_iUnion hC'_open
  have hV'_open : IsOpen V' := isOpen_iUnion hD'_open
  have hdisj : Disjoint V V' := by
    rw [Set.disjoint_left]
    intro x hxV hxV'
    obtain ⟨n, hxn⟩ := Set.mem_iUnion.1 hxV
    obtain ⟨m, hxm⟩ := Set.mem_iUnion.1 hxV'
    rcases lt_or_ge m n with hmn | hnm
    · exact hxn.2 (Set.mem_iUnion.2 ⟨⟨m, hmn⟩, hxm.1⟩)
    · exact hxm.2 (Set.mem_iUnion.2 ⟨⟨n, Nat.lt_succ_of_le hnm⟩, hxn.1⟩)
  have hcov : V ∪ V' = Set.univ := by
    ext x
    simp only [Set.mem_union, Set.mem_univ, iff_true]
    have hex : ∃ n, x ∈ C n ∨ x ∈ D n := by
      by_cases hxF : x ∈ F
      · have hxW : x ∈ W := hFW hxF
        rw [hW_cov] at hxW
        obtain ⟨n, hn⟩ := Set.mem_iUnion.1 hxW
        exact ⟨n, Or.inl hn⟩
      · have hxFc : x ∈ Fᶜ := hxF
        rw [hFc_cov] at hxFc
        obtain ⟨n, hn⟩ := Set.mem_iUnion.1 hxFc
        exact ⟨n, Or.inr hn⟩
    let n₀ := Nat.find hex
    have hn₀ : x ∈ C n₀ ∨ x ∈ D n₀ := Nat.find_spec hex
    have hmin : ∀ k < n₀, ¬ (x ∈ C k ∨ x ∈ D k) := fun k hk => Nat.find_min hex hk
    by_cases hxC : x ∈ C n₀
    · left
      refine Set.mem_iUnion.2 ⟨n₀, hxC, ?_⟩
      intro hmem
      obtain ⟨⟨k, hk⟩, hxk⟩ := Set.mem_iUnion.1 hmem
      exact (hmin k hk) (Or.inr hxk)
    · right
      have hxD : x ∈ D n₀ := hn₀.resolve_left hxC
      refine Set.mem_iUnion.2 ⟨n₀, hxD, ?_⟩
      intro hmem
      obtain ⟨⟨k, hk⟩, hxk⟩ := Set.mem_iUnion.1 hmem
      rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hlt | rfl
      · exact (hmin k hlt) (Or.inl hxk)
      · exact hxC hxk
  have hV_eq_compl : V = V'ᶜ := by
    ext x
    constructor
    · intro hxV hxV'
      exact Set.disjoint_left.1 hdisj hxV hxV'
    · intro hxV'
      have hmem : x ∈ V ∪ V' := by rw [hcov]; trivial
      exact hmem.resolve_right hxV'
  have hV_clopen : IsClopen V := ⟨hV_eq_compl ▸ hV'_open.isClosed_compl, hV_open⟩
  refine ⟨V, hV_clopen, ?_, ?_⟩
  · intro x hxF
    have hxV' : x ∉ V' := by
      intro hxV'
      obtain ⟨n, hxn⟩ := Set.mem_iUnion.1 hxV'
      exact hD_sub n hxn.1 hxF
    rw [hV_eq_compl]
    exact hxV'
  · intro x hxV
    obtain ⟨n, hxn⟩ := Set.mem_iUnion.1 hxV
    exact hC_sub n hxn.1

private lemma isCompact_iff_isClosed_and_bdd (τ : TopologicalSpace ℕ)
    (hdisc : @DiscreteTopology ℕ τ) (K : Set (ℕ → ℕ)) :
    @IsCompact (ℕ → ℕ) (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) K ↔
      @IsClosed (ℕ → ℕ) (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) K ∧
        ∃ b : ℕ → ℕ, K ⊆ Set.univ.pi (fun i => Set.Iic (b i)) := by
  let _ := τ
  let _ := hdisc
  constructor
  · intro hK
    refine ⟨hK.isClosed, ?_⟩
    have hfin : ∀ i : ℕ, ((fun x : ℕ → ℕ => x i) '' K).Finite := fun i =>
      (hK.image (continuous_apply i)).finite_of_discrete
    refine ⟨fun i => (hfin i).toFinset.sup id, fun x hx i _ => ?_⟩
    exact Finset.le_sup (f := id) ((hfin i).mem_toFinset.mpr ⟨x, hx, rfl⟩)
  · rintro ⟨hKclosed, b, hKb⟩
    have hcompact_pi : IsCompact (Set.univ.pi (fun i => Set.Iic (b i))) :=
      isCompact_univ_pi fun i => (Set.finite_Iic (b i)).isCompact
    exact hcompact_pi.of_isClosed_subset hKclosed hKb

end L0039Proof

theorem L0039 : L0039.Stmt := by
  intro τ hdisc
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact L0039Proof.isClopen_cylinder τ hdisc
  · exact ⟨L0039Proof.isOpenBase_cylinder τ hdisc, Set.countable_range Aux.L0039.cylinder⟩
  · exact L0039Proof.cylinder_inter_nonempty
  · exact L0039Proof.clopen_separation τ hdisc
  · exact L0039Proof.isCompact_iff_isClosed_and_bdd τ hdisc

end Proj
