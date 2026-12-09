import Proj.Statements.L0042
import Proj.Lemmas.L0039

/-!
# Proof of `L0042`

Formalizes ledger lemma `L-0042`.
-/

namespace Proj

namespace L0042Proof

open scoped Topology

private lemma singleton_mem_I_ctbl (τ : TopologicalSpace ℕ) (x : ℕ → ℕ) :
    ({x} : Set (ℕ → ℕ)) ∈ @Aux.L0042.I_ctbl τ := by
  let _ := τ
  exact ⟨isCompact_singleton, Set.countable_singleton x⟩

private lemma sUnion_mem_I_ctbl (τ : TopologicalSpace ℕ)
    (S : Set (Set (ℕ → ℕ))) (hS : S.Finite)
    (hsub : S ⊆ @Aux.L0042.I_ctbl τ) :
    ⋃₀ S ∈ @Aux.L0042.I_ctbl τ := by
  let _ := τ
  exact ⟨hS.isCompact_sUnion fun K hK => (hsub hK).1,
    hS.countable.sUnion fun K hK => (hsub hK).2⟩

private lemma inter_closed_mem_I_ctbl (τ : TopologicalSpace ℕ)
    (K : Set (ℕ → ℕ)) (hK : K ∈ @Aux.L0042.I_ctbl τ)
    (F : Set (ℕ → ℕ))
    (hF : @IsClosed (ℕ → ℕ) (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) F) :
    K ∩ F ∈ @Aux.L0042.I_ctbl τ := by
  let _ := τ
  exact ⟨hK.1.inter_right hF, hK.2.mono Set.inter_subset_left⟩

private lemma empty_mem_I_ctbl (τ : TopologicalSpace ℕ) :
    (∅ : Set (ℕ → ℕ)) ∈ @Aux.L0042.I_ctbl τ := by
  let _ := τ
  exact ⟨isCompact_empty, Set.countable_empty⟩

private def isOpenCtbl (τ : TopologicalSpace ℕ)
    (U : Set (@ContinuousMap (ℕ → ℕ) ℝ
      (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) _)) : Prop :=
  ∀ f ∈ U, ∃ K ∈ @Aux.L0042.I_ctbl τ, ∃ ε : ℝ, 0 < ε ∧
    @Aux.L0042.ballOn τ f K ε ⊆ U

@[instance_reducible]
private def tauCtbl (τ : TopologicalSpace ℕ) :
    TopologicalSpace (@ContinuousMap (ℕ → ℕ) ℝ
      (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) _) where
  IsOpen := isOpenCtbl τ
  isOpen_univ := fun f _ => ⟨∅, empty_mem_I_ctbl τ, 1, one_pos, fun _ _ => trivial⟩
  isOpen_inter := fun U V hU hV f ⟨hfU, hfV⟩ => by
    let _ := τ
    obtain ⟨K₁, hK₁, ε₁, hε₁, hsub₁⟩ := hU f hfU
    obtain ⟨K₂, hK₂, ε₂, hε₂, hsub₂⟩ := hV f hfV
    refine ⟨K₁ ∪ K₂, ⟨hK₁.1.union hK₂.1, hK₁.2.union hK₂.2⟩,
      min ε₁ ε₂, lt_min hε₁ hε₂, fun g hg => ⟨?_, ?_⟩⟩
    · exact hsub₁ fun x hx => lt_of_lt_of_le (hg x (Or.inl hx)) (min_le_left _ _)
    · exact hsub₂ fun x hx => lt_of_lt_of_le (hg x (Or.inr hx)) (min_le_right _ _)
  isOpen_sUnion := fun S hS f ⟨U, hUS, hfU⟩ => by
    obtain ⟨K, hK, ε, hε, hsub⟩ := hS U hUS f hfU
    exact ⟨K, hK, ε, hε, hsub.trans (Set.subset_sUnion_of_mem hUS)⟩

private lemma isOpen_ballOn (τ : TopologicalSpace ℕ)
    (f : @ContinuousMap (ℕ → ℕ) ℝ (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) _)
    (K : Set (ℕ → ℕ)) (hK : K ∈ @Aux.L0042.I_ctbl τ) (ε : ℝ) (hε : 0 < ε) :
    IsOpen[tauCtbl τ] (@Aux.L0042.ballOn τ f K ε) := by
  let _ := τ
  intro g hg
  by_cases hne : K.Nonempty
  · have hcont : ContinuousOn (fun x : ℕ → ℕ => |g x - f x|) K :=
      (g.continuous.sub f.continuous).abs.continuousOn
    obtain ⟨x₀, hx₀, hmax⟩ := hK.1.exists_isMaxOn hne hcont
    let δ : ℝ := ε - |g x₀ - f x₀|
    have hδ : 0 < δ := sub_pos.mpr (hg x₀ hx₀)
    refine ⟨K, hK, δ, hδ, fun h hh x hx => ?_⟩
    calc
      |h x - f x| = |(h x - g x) + (g x - f x)| := by ring_nf
      _ ≤ |h x - g x| + |g x - f x| := abs_add_le _ _
      _ < δ + |g x₀ - f x₀| := add_lt_add_of_lt_of_le (hh x hx) (hmax hx)
      _ = ε := sub_add_cancel ε _
  · rw [Set.not_nonempty_iff_eq_empty] at hne
    subst hne
    refine ⟨∅, empty_mem_I_ctbl τ, ε, hε, fun _ _ x hx => False.elim hx⟩

private lemma t1_tauCtbl (τ : TopologicalSpace ℕ) :
    @T1Space (@ContinuousMap (ℕ → ℕ) ℝ (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) _)
      (tauCtbl τ) := by
  let _ := τ
  let _ := tauCtbl τ
  refine ⟨fun f => isOpen_compl_iff.mp ?_⟩
  intro g hg
  have hne : g ≠ f := hg
  have hex : ∃ x : ℕ → ℕ, g x ≠ f x := by
    by_contra h
    apply hne
    ext x
    by_contra hgx
    exact h ⟨x, hgx⟩
  obtain ⟨x, hx⟩ := hex
  let ε : ℝ := |g x - f x| / 2
  have hpos : 0 < |g x - f x| := abs_pos.mpr (sub_ne_zero.mpr hx)
  have hε : 0 < ε := half_pos hpos
  refine ⟨{x}, singleton_mem_I_ctbl τ x, ε, hε, fun h hh => ?_⟩
  intro heq
  have h1 : |h x - g x| < ε := hh x rfl
  rw [heq, abs_sub_comm] at h1
  dsimp [ε] at h1
  linarith

private lemma regular_tauCtbl (τ : TopologicalSpace ℕ) :
    @RegularSpace (@ContinuousMap (ℕ → ℕ) ℝ (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) _)
      (tauCtbl τ) := by
  let _ := τ
  let _ := tauCtbl τ
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun f s hs => ?_
  obtain ⟨U, hU_sub, hU_open, hfU⟩ := mem_nhds_iff.mp hs
  obtain ⟨K, hK, ε, hε, hball_sub⟩ := hU_open f hfU
  let B := @Aux.L0042.ballOn τ f K (ε / 2)
  refine ⟨closure B, ?_, isClosed_closure, ?_⟩
  · refine Filter.mem_of_superset
      ((isOpen_ballOn τ f K hK (ε / 2) (half_pos hε)).mem_nhds ?_) subset_closure
    intro x _
    simpa using half_pos hε
  · refine subset_trans ?_ (hball_sub.trans hU_sub)
    intro h hh x hx
    by_contra hle
    push Not at hle
    have hmem : h ∈ closure B := hh
    have hopen_nbhd : IsOpen (@Aux.L0042.ballOn τ h {x} (ε / 2)) :=
      isOpen_ballOn τ h {x} (singleton_mem_I_ctbl τ x) (ε / 2) (half_pos hε)
    have hh_nbhd : h ∈ @Aux.L0042.ballOn τ h {x} (ε / 2) := fun y _ => by
      simpa using half_pos hε
    obtain ⟨g, hg1, hg2⟩ := (mem_closure_iff.mp hmem) _ hopen_nbhd hh_nbhd
    have h1 : |g x - h x| < ε / 2 := hg1 x rfl
    have h2 : |g x - f x| < ε / 2 := hg2 x hx
    have h3 : |h x - f x| ≤ |h x - g x| + |g x - f x| := by
      calc
        |h x - f x| = |(h x - g x) + (g x - f x)| := by ring_nf
        _ ≤ |h x - g x| + |g x - f x| := abs_add_le _ _
    rw [abs_sub_comm (h x) (g x)] at h3
    linarith

private lemma pointwise_le_tauCtbl (τ : TopologicalSpace ℕ) :
    ∀ U : Set (@ContinuousMap (ℕ → ℕ) ℝ
      (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) _),
      IsOpen[@Aux.L0042.tauPointwise τ] U → IsOpen[tauCtbl τ] U := by
  let _ := τ
  intro U hU f hfU
  rw [Aux.L0042.tauPointwise, isOpen_induced_iff] at hU
  obtain ⟨V, hV, rfl⟩ := hU
  rw [isOpen_pi_iff] at hV
  obtain ⟨I, u, hu, hIU⟩ := hV f hfU
  classical
  by_cases hI : I.Nonempty
  · have hr_ex : ∀ x : ℕ → ℕ, ∃ ε : ℝ, 0 < ε ∧ (x ∈ I → Metric.ball (f x) ε ⊆ u x) := by
      intro x
      by_cases hx : x ∈ I
      · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hu x hx).1 (f x) (hu x hx).2
        exact ⟨ε, hε, fun _ => hball⟩
      · exact ⟨1, one_pos, fun h => False.elim (hx h)⟩
    let r : (ℕ → ℕ) → ℝ := fun x => Classical.choose (hr_ex x)
    let ε : ℝ := I.inf' hI r
    have hε : 0 < ε := (Finset.lt_inf'_iff hI).mpr fun x _ => (Classical.choose_spec (hr_ex x)).1
    refine ⟨(I : Set (ℕ → ℕ)), ⟨I.finite_toSet.isCompact, I.finite_toSet.countable⟩, ε, hε, ?_⟩
    intro g hg
    apply hIU
    intro x hx
    have hgx : |g x - f x| < r x := lt_of_lt_of_le (hg x hx) (Finset.inf'_le r hx)
    have hball : g x ∈ Metric.ball (f x) (r x) := by
      simpa [Metric.mem_ball, Real.dist_eq] using hgx
    exact (Classical.choose_spec (hr_ex x)).2 hx hball
  · rw [Finset.not_nonempty_iff_eq_empty] at hI
    subst hI
    refine ⟨∅, empty_mem_I_ctbl τ, 1, one_pos, fun g _ => ?_⟩
    apply hIU
    intro x hx
    simp at hx

open Classical in
private lemma continuous_ite_clopen (τ : TopologicalSpace ℕ)
    (C : Set (ℕ → ℕ))
    (hC : @IsClopen (ℕ → ℕ) (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) C)
    (a b : ℝ) :
    @Continuous (ℕ → ℕ) ℝ (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) _
      (fun x => if x ∈ C then a else b) := by
  let _ := τ
  rw [continuous_def]
  intro V _
  by_cases ha : a ∈ V <;> by_cases hb : b ∈ V
  · have : (fun x => if x ∈ C then a else b) ⁻¹' V = Set.univ := by
      ext x; simp only [Set.mem_preimage, Set.mem_univ, iff_true]; split_ifs <;> assumption
    rw [this]; exact isOpen_univ
  · have : (fun x => if x ∈ C then a else b) ⁻¹' V = C := by
      ext x; simp only [Set.mem_preimage]; split_ifs with hx <;> simp [hx, ha, hb]
    rw [this]; exact hC.isOpen
  · have : (fun x => if x ∈ C then a else b) ⁻¹' V = Cᶜ := by
      ext x
      simp only [Set.mem_preimage, Set.mem_compl_iff]
      split_ifs with hx <;> simp [hx, ha, hb]
    rw [this]; exact hC.isClosed.isOpen_compl
  · have : (fun x => if x ∈ C then a else b) ⁻¹' V = ∅ := by
      ext x; simp only [Set.mem_preimage, Set.mem_empty_iff_false, iff_false]
      split_ifs <;> assumption
    rw [this]; exact isOpen_empty

private lemma exists_tauCtbl_not_pointwise (τ : TopologicalSpace ℕ)
    (hdisc : @DiscreteTopology ℕ τ) :
    ∃ U : Set (@ContinuousMap (ℕ → ℕ) ℝ
      (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) _),
      IsOpen[tauCtbl τ] U ∧ ¬ IsOpen[@Aux.L0042.tauPointwise τ] U := by
  let _ := τ
  let _ := hdisc
  let one : ℕ → ℕ := fun _ => 1
  let e' : ℕ → ℕ → ℕ := fun m i => if i = m then 2 else 1
  let K₀ : Set (ℕ → ℕ) := insert one (Set.range e')
  have he'_inj : Function.Injective e' := by
    intro m n h
    have hm : e' m m = e' n m := congrFun h m
    dsimp [e'] at hm
    simp only [↓reduceIte] at hm
    split_ifs at hm with hmn
    · exact hmn
    · norm_num at hm
  have hK₀_closed : IsClosed K₀ := by
    rw [← isOpen_compl_iff]
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    by_cases hall : ∀ i : ℕ, x i = 1 ∨ x i = 2
    · have hx1 : x ≠ one := fun h => hx (h ▸ Set.mem_insert one _)
      have hex_m : ∃ m, x m ≠ 1 := by
        by_contra h
        apply hx1
        ext i
        by_contra hi
        exact h ⟨i, hi⟩
      obtain ⟨m, hm⟩ := hex_m
      have hxm : x m = 2 := (hall m).resolve_left hm
      have hxe : x ≠ e' m := fun h => hx (Set.mem_insert_of_mem one ⟨m, h.symm⟩)
      have hex_k : ∃ k, x k ≠ e' m k := by
        by_contra h
        apply hxe
        ext i
        by_contra hi
        exact h ⟨i, hi⟩
      obtain ⟨k, hk⟩ := hex_k
      have hkm : k ≠ m := by
        intro h
        subst h
        apply hk
        simp [e', hxm]
      have hxk : x k = 2 := by
        rcases hall k with hk1 | hk2
        · exfalso; apply hk; simp [e', hkm, hk1]
        · exact hk2
      let W : Set (ℕ → ℕ) :=
        ((fun y : ℕ → ℕ => y m) ⁻¹' {2}) ∩ ((fun y : ℕ → ℕ => y k) ⁻¹' {2})
      refine ⟨W, ?_, ?_, hxm, hxk⟩
      · intro y ⟨hym, hyk⟩ hyK₀
        rcases hyK₀ with rfl | ⟨n, rfl⟩
        · simp [one] at hym
        · have hnm : m = n := by
            by_contra h
            have h1 : e' n m = 1 := ite_eq_right_iff.mpr fun hm => absurd hm h
            change e' n m = 2 at hym
            rw [h1] at hym
            norm_num at hym
          have hnk : k = n := by
            by_contra h
            have h1 : e' n k = 1 := ite_eq_right_iff.mpr fun hk => absurd hk h
            change e' n k = 2 at hyk
            rw [h1] at hyk
            norm_num at hyk
          exact hkm (hnk.trans hnm.symm)
      · exact ((isOpen_discrete {2}).preimage (continuous_apply m)).inter
          ((isOpen_discrete {2}).preimage (continuous_apply k))
    · push Not at hall
      obtain ⟨i, hi1, hi2⟩ := hall
      refine ⟨(fun y : ℕ → ℕ => y i) ⁻¹' {x i}, ?_,
        (isOpen_discrete {x i}).preimage (continuous_apply i), rfl⟩
      intro y hy hyK₀
      have hyi : y i = x i := hy
      rcases hyK₀ with rfl | ⟨n, rfl⟩
      · exact hi1 hyi.symm
      · dsimp [e'] at hyi
        split_ifs at hyi
        · exact hi2 hyi.symm
        · exact hi1 hyi.symm
  have hK₀_bdd : K₀ ⊆ Set.univ.pi (fun _ => Set.Iic 2) := by
    intro x hx i _
    rcases hx with rfl | ⟨n, rfl⟩
    · simp [one]
    · dsimp [e']; split_ifs <;> simp
  have hK₀_compact : IsCompact K₀ :=
    ((@L0039 τ hdisc).2.2.2.2 K₀).mpr ⟨hK₀_closed, fun _ => 2, hK₀_bdd⟩
  have hK₀_mem : K₀ ∈ @Aux.L0042.I_ctbl τ :=
    ⟨hK₀_compact, (Set.countable_range e').insert one⟩
  let zeroMap : C((ℕ → ℕ), ℝ) := ContinuousMap.const (ℕ → ℕ) (0 : ℝ)
  let U := @Aux.L0042.ballOn τ zeroMap K₀ 1
  refine ⟨U, isOpen_ballOn τ zeroMap K₀ hK₀_mem 1 one_pos, ?_⟩
  intro hU
  have h0U : zeroMap ∈ U := fun x _ => by simp [zeroMap]
  rw [Aux.L0042.tauPointwise, isOpen_induced_iff] at hU
  obtain ⟨V, hV, hVU⟩ := hU
  rw [isOpen_pi_iff] at hV
  have h0V : (zeroMap : (ℕ → ℕ) → ℝ) ∈ V := by
    rw [← Set.mem_preimage, hVU]
    exact h0U
  obtain ⟨I, u, hu, hIU⟩ := hV _ h0V
  classical
  let J : Finset ℕ := I.preimage e' (fun a _ b _ h => he'_inj h)
  let m : ℕ := J.sup id + 1
  have hmJ : m ∉ J := by
    intro hm
    have := Finset.le_sup (f := id) hm
    dsimp [m, id] at this
    omega
  have hmI : e' m ∉ I := fun h => hmJ (Finset.mem_preimage.mpr h)
  have hIc_open : IsOpen ((I : Set (ℕ → ℕ))ᶜ) := I.finite_toSet.isClosed.isOpen_compl
  obtain ⟨_, ⟨s, rfl⟩, hms, hsI⟩ :=
    (@L0039 τ hdisc).2.1.1.2 (e' m) (I : Set (ℕ → ℕ))ᶜ hIc_open hmI
  have hs_clopen : IsClopen (Aux.L0039.cylinder s) := (@L0039 τ hdisc).1 s
  let g : C((ℕ → ℕ), ℝ) :=
    ⟨fun x => if x ∈ Aux.L0039.cylinder s then (2 : ℝ) else 0,
      continuous_ite_clopen τ (Aux.L0039.cylinder s) hs_clopen 2 0⟩
  have hgI : ∀ y ∈ I, g y ∈ u y := by
    intro y hy
    have hyC : y ∉ Aux.L0039.cylinder s := fun hyC => hsI hyC hy
    have hgy : g y = 0 := by simp [g, hyC]
    rw [hgy]
    exact (hu y hy).2
  have hgV : (g : (ℕ → ℕ) → ℝ) ∈ V := hIU hgI
  have hgU : g ∈ U := by
    rw [← Set.mem_preimage, hVU] at hgV
    exact hgV
  have hgem := hgU (e' m) (Set.mem_insert_of_mem one ⟨m, rfl⟩)
  have hge : g (e' m) = 2 := by simp [g, hms]
  have hze : zeroMap (e' m) = 0 := rfl
  rw [hge, hze] at hgem
  norm_num at hgem

private lemma tauCtbl_le_compactOpen (τ : TopologicalSpace ℕ) (hdisc : @DiscreteTopology ℕ τ) :
    ∀ U : Set (@ContinuousMap (ℕ → ℕ) ℝ
      (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) _),
      IsOpen[tauCtbl τ] U → IsOpen[ContinuousMap.compactOpen] U := by
  let _ := τ
  let _ := hdisc
  let _ := (@ContinuousMap.compactOpen (ℕ → ℕ) ℝ
    (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) _)
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  intro g hgU
  obtain ⟨K, hK, ε, hε, hball⟩ := hU g hgU
  have hcov_ex : ∀ x : ℕ → ℕ, ∃ s : List ℕ,
      x ∈ Aux.L0039.cylinder s ∧
      Aux.L0039.cylinder s ⊆ {y : ℕ → ℕ | |g y - g x| < ε / 2} := by
    intro x
    have hpre_open : IsOpen {y : ℕ → ℕ | |g y - g x| < ε / 2} := by
      have : {y : ℕ → ℕ | |g y - g x| < ε / 2} = g ⁻¹' Metric.ball (g x) (ε / 2) := by
        ext y; simp [Metric.mem_ball, Real.dist_eq]
      rw [this]
      exact Metric.isOpen_ball.preimage g.continuous
    have hx_mem : x ∈ {y : ℕ → ℕ | |g y - g x| < ε / 2} := by
      simpa using half_pos hε
    obtain ⟨_, ⟨s, rfl⟩, hxs, hs_sub⟩ :=
      (@L0039 τ hdisc).2.1.1.2 x _ hpre_open hx_mem
    exact ⟨s, hxs, hs_sub⟩
  classical
  let s_of : (ℕ → ℕ) → List ℕ := fun x => Classical.choose (hcov_ex x)
  have hs_mem : ∀ x, x ∈ Aux.L0039.cylinder (s_of x) := fun x =>
    (Classical.choose_spec (hcov_ex x)).1
  have hs_sub : ∀ x y, y ∈ Aux.L0039.cylinder (s_of x) → |g y - g x| < ε / 2 := fun x y hy =>
    (Classical.choose_spec (hcov_ex x)).2 hy
  have hK_cov : K ⊆ ⋃ x ∈ K, Aux.L0039.cylinder (s_of x) := fun x hx =>
    Set.mem_biUnion hx (hs_mem x)
  obtain ⟨t, _, ht_fin, ht_cov⟩ := hK.1.elim_finite_subcover_image
    (fun x _ => ((@L0039 τ hdisc).1 (s_of x)).isOpen) hK_cov
  let tFin : Finset (ℕ → ℕ) := ht_fin.toFinset
  let V : Set C((ℕ → ℕ), ℝ) :=
    ⋂ x ∈ tFin, {h : C((ℕ → ℕ), ℝ) |
      Set.MapsTo h (K ∩ Aux.L0039.cylinder (s_of x)) (Metric.ball (g x) (ε / 2))}
  refine ⟨V, ?_, ?_, ?_⟩
  · intro h hh
    apply hball
    intro y hyK
    have hy_cov := ht_cov hyK
    simp only [Set.mem_iUnion, exists_prop] at hy_cov
    obtain ⟨x, hxt, hyx⟩ := hy_cov
    have hxtFin : x ∈ tFin := ht_fin.mem_toFinset.mpr hxt
    have hhx := (Set.mem_iInter₂.mp hh x hxtFin) ⟨hyK, hyx⟩
    have h1 : |h y - g x| < ε / 2 := by
      simpa [Metric.mem_ball, Real.dist_eq] using hhx
    have h2 : |g x - g y| < ε / 2 := by
      rw [abs_sub_comm]
      exact hs_sub x y hyx
    calc
      |h y - g y| = |(h y - g x) + (g x - g y)| := by ring_nf
      _ ≤ |h y - g x| + |g x - g y| := abs_add_le _ _
      _ < ε / 2 + ε / 2 := add_lt_add h1 h2
      _ = ε := add_halves ε
  · exact isOpen_biInter_finset fun x _ =>
      ContinuousMap.isOpen_setOfPred_mapsTo
        (hK.1.inter_right ((@L0039 τ hdisc).1 (s_of x)).isClosed)
        Metric.isOpen_ball
  · refine Set.mem_iInter₂.mpr fun x _ y ⟨_, hyx⟩ => ?_
    simpa [Metric.mem_ball, Real.dist_eq] using hs_sub x y hyx

private lemma not_countable_zeroOnePi :
    ¬ (Set.univ.pi (fun _ : ℕ => ({0, 1} : Set ℕ))).Countable := by
  intro hctbl
  let C₀ : Set (ℕ → ℕ) := Set.univ.pi (fun _ : ℕ => ({0, 1} : Set ℕ))
  have hne : C₀.Nonempty := ⟨fun _ => 0, fun _ _ => Or.inl rfl⟩
  obtain ⟨e, he⟩ := hctbl.exists_eq_range hne
  let d : ℕ → ℕ := fun n => if e n n = 0 then 1 else 0
  have hdC : d ∈ C₀ := fun n _ => by
    dsimp [d]
    split_ifs <;> simp
  dsimp [C₀] at hdC
  rw [he] at hdC
  obtain ⟨n, hn⟩ := hdC
  have hnn : e n n = d n := congrFun hn n
  dsimp [d] at hnn
  split_ifs at hnn with h0
  · rw [h0] at hnn; norm_num at hnn
  · exact h0 hnn

private lemma exists_compactOpen_not_tauCtbl (τ : TopologicalSpace ℕ)
    (hdisc : @DiscreteTopology ℕ τ) :
    ∃ U : Set (@ContinuousMap (ℕ → ℕ) ℝ
      (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) _),
      IsOpen[ContinuousMap.compactOpen] U ∧ ¬ IsOpen[tauCtbl τ] U := by
  let _ := τ
  let _ := hdisc
  let C₀ : Set (ℕ → ℕ) := Set.univ.pi (fun _ : ℕ => ({0, 1} : Set ℕ))
  have hC₀_closed : IsClosed C₀ :=
    isClosed_set_pi fun _ _ => isClosed_discrete _
  have hC₀_bdd : C₀ ⊆ Set.univ.pi (fun _ => Set.Iic 1) := by
    intro x hx i _
    have hi : x i = 0 ∨ x i = 1 := by simpa using hx i trivial
    rcases hi with h0 | h1
    · simp [h0]
    · simp [h1]
  have hC₀_compact : IsCompact C₀ :=
    ((@L0039 τ hdisc).2.2.2.2 C₀).mpr ⟨hC₀_closed, fun _ => 1, hC₀_bdd⟩
  let U : Set C((ℕ → ℕ), ℝ) := {g : C((ℕ → ℕ), ℝ) | Set.MapsTo g C₀ (Metric.ball (0 : ℝ) 1)}
  refine ⟨U, @ContinuousMap.isOpen_setOfPred_mapsTo _ _ _ _ C₀ (Metric.ball (0 : ℝ) 1)
    hC₀_compact Metric.isOpen_ball, ?_⟩
  intro hU
  let zeroMap : C((ℕ → ℕ), ℝ) := ContinuousMap.const (ℕ → ℕ) (0 : ℝ)
  have h0U : zeroMap ∈ U := fun _ _ => by simp [zeroMap]
  obtain ⟨K, hK, ε, hε, hball⟩ := hU zeroMap h0U
  have hex : ∃ xstar ∈ C₀, xstar ∉ K := by
    by_contra h
    apply not_countable_zeroOnePi
    refine hK.2.mono fun x hx => ?_
    by_contra hnx
    exact h ⟨x, hx, hnx⟩
  obtain ⟨xstar, hxstar_C₀, hxstar_nK⟩ := hex
  have hK_closed : IsClosed K := ((@L0039 τ hdisc).2.2.2.2 K).mp hK.1 |>.1
  obtain ⟨_, ⟨s, rfl⟩, hxs, hsK⟩ :=
    (@L0039 τ hdisc).2.1.1.2 xstar Kᶜ hK_closed.isOpen_compl hxstar_nK
  have hs_clopen : IsClopen (Aux.L0039.cylinder s) := (@L0039 τ hdisc).1 s
  classical
  let g : C((ℕ → ℕ), ℝ) :=
    ⟨fun x => if x ∈ Aux.L0039.cylinder s then (2 : ℝ) else 0,
      continuous_ite_clopen τ (Aux.L0039.cylinder s) hs_clopen 2 0⟩
  have hg_ball : g ∈ @Aux.L0042.ballOn τ zeroMap K ε := by
    intro x hxK
    have hxC : x ∉ Aux.L0039.cylinder s := fun hxC => hsK hxC hxK
    have hgx : g x = 0 := by simp [g, hxC]
    have hzx : zeroMap x = 0 := rfl
    simpa [hgx, hzx] using hε
  have hgU : g ∈ U := hball hg_ball
  have hgxstar := hgU hxstar_C₀
  have hgs : g xstar = 2 := by simp [g, hxs]
  rw [hgs, Metric.mem_ball, Real.dist_eq] at hgxstar
  norm_num at hgxstar

private lemma coordSup_and_cumMax (τ : TopologicalSpace ℕ) (hdisc : @DiscreteTopology ℕ τ)
    (K : Set (ℕ → ℕ))
    (hK : @IsCompact (ℕ → ℕ) (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ)) K)
    (hne : K.Nonempty) :
    (∀ j : ℕ, Aux.L0042.coordSup K j ∈ (fun x : ℕ → ℕ => x j) '' K ∧
      ∀ x ∈ K, x j ≤ Aux.L0042.coordSup K j) ∧
    (∀ i : ℕ, (∃ j ≤ i, Aux.L0042.coordSup K j = Aux.L0042.cumMax K i) ∧
      ∀ j ≤ i, ∀ x ∈ K, x j ≤ Aux.L0042.cumMax K i) ∧
    @IsCompact (ℕ → ℕ) (@Pi.topologicalSpace ℕ (fun _ => ℕ) (fun _ => τ))
      (Aux.L0042.cumMaxBox K) ∧
    (Aux.L0042.cumMaxBox K).Nonempty := by
  let _ := τ
  let _ := hdisc
  have hcoord : ∀ j : ℕ, Aux.L0042.coordSup K j ∈ (fun x : ℕ → ℕ => x j) '' K ∧
      ∀ x ∈ K, x j ≤ Aux.L0042.coordSup K j := by
    intro j
    let S := (fun x : ℕ → ℕ => x j) '' K
    have hS_fin : S.Finite := (hK.image (continuous_apply j)).finite_of_discrete
    have hS_ne : S.Nonempty := hne.image _
    have hS_bdd : BddAbove S := hS_fin.bddAbove
    refine ⟨Nat.sSup_mem hS_ne hS_bdd, fun x hx => le_csSup hS_bdd ⟨x, hx, rfl⟩⟩
  refine ⟨hcoord, ?_, ?_, ?_⟩
  · intro i
    let T := (fun j : ℕ => Aux.L0042.coordSup K j) '' Set.Iic i
    have hT_fin : T.Finite := (Set.finite_Iic i).image _
    have hT_ne : T.Nonempty := ⟨Aux.L0042.coordSup K 0, 0, Nat.zero_le i, rfl⟩
    have hT_bdd : BddAbove T := hT_fin.bddAbove
    have hmem := Nat.sSup_mem hT_ne hT_bdd
    obtain ⟨j₀, hj₀, heq⟩ := hmem
    refine ⟨⟨j₀, hj₀, heq⟩, fun j hj x hx => ?_⟩
    exact le_trans ((hcoord j).2 x hx) (le_csSup hT_bdd ⟨j, hj, rfl⟩)
  · exact isCompact_univ_pi fun i => (Set.finite_Iic (Aux.L0042.cumMax K i)).isCompact
  · exact ⟨fun _ => 0, fun i _ => Nat.zero_le _⟩

private lemma one_example (τ : TopologicalSpace ℕ) (hdisc : @DiscreteTopology ℕ τ) :
    let one : ℕ → ℕ := fun _ => 1
    ({one} : Set (ℕ → ℕ)) ∈ @Aux.L0042.I_ctbl τ ∧
    ({one} : Set (ℕ → ℕ)).Nonempty ∧
    Aux.L0042.cumMaxBox {one} = Set.univ.pi (fun _ : ℕ => ({0, 1} : Set ℕ)) ∧
    Aux.L0042.cumMaxBox {one} ∉ @Aux.L0042.I_ctbl τ := by
  let _ := τ
  let _ := hdisc
  intro one
  have hcoord : ∀ j : ℕ, Aux.L0042.coordSup {one} j = 1 := by
    intro j
    have himg : (fun x : ℕ → ℕ => x j) '' {one} = {1} := by
      ext n; simp [one]
    simp [Aux.L0042.coordSup, himg]
  have hcum : ∀ i : ℕ, Aux.L0042.cumMax {one} i = 1 := by
    intro i
    have himg : (fun j : ℕ => Aux.L0042.coordSup {one} j) '' Set.Iic i = {1} := by
      ext n
      constructor
      · rintro ⟨j, _, rfl⟩
        exact hcoord j
      · rintro rfl
        exact ⟨0, Nat.zero_le i, hcoord 0⟩
    simp [Aux.L0042.cumMax, himg]
  have hbox : Aux.L0042.cumMaxBox {one} = Set.univ.pi (fun _ : ℕ => ({0, 1} : Set ℕ)) := by
    ext x
    simp only [Aux.L0042.cumMaxBox, Set.mem_pi, Set.mem_univ, true_implies, Set.mem_Iic,
      Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · intro h i
      have hi := h i
      rw [hcum i] at hi
      omega
    · intro h i
      rw [hcum i]
      rcases h i with h0 | h1 <;> omega
  refine ⟨singleton_mem_I_ctbl τ one, Set.singleton_nonempty one, hbox, ?_⟩
  rw [hbox]
  intro hmem
  exact not_countable_zeroOnePi hmem.2

end L0042Proof

/-- Proof of `Proj.L0042`. -/
theorem L0042 : L0042.Stmt := by
  intro τ hdisc
  refine ⟨L0042Proof.singleton_mem_I_ctbl τ, L0042Proof.sUnion_mem_I_ctbl τ,
    L0042Proof.inter_closed_mem_I_ctbl τ, L0042Proof.empty_mem_I_ctbl τ, ?_,
    L0042Proof.coordSup_and_cumMax τ hdisc, ?_, L0042Proof.one_example τ hdisc⟩
  · refine ⟨L0042Proof.tauCtbl τ, ⟨fun _ => Iff.rfl, L0042Proof.isOpen_ballOn τ,
      L0042Proof.t1_tauCtbl τ, L0042Proof.regular_tauCtbl τ,
      ⟨L0042Proof.pointwise_le_tauCtbl τ, L0042Proof.exists_tauCtbl_not_pointwise τ hdisc⟩,
      ⟨L0042Proof.tauCtbl_le_compactOpen τ hdisc,
        L0042Proof.exists_compactOpen_not_tauCtbl τ hdisc⟩⟩, ?_⟩
    intro τ' hτ'
    exact TopologicalSpace.ext_iff.mpr hτ'.1
  · obtain ⟨h1, h2, _, h4⟩ := L0042Proof.one_example τ hdisc
    exact ⟨{fun _ => 1}, h1, h2, h4⟩

end Proj
