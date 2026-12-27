import Slow39.Rules

/-! # Bounds for the recursive game -/
namespace Slow39
open Finset
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V}
  {U M I X Y : Finset V} {a b : ℕ}

theorem force (s : M ⊆ U) (m : M.Nonempty)
    (h : ∀ I, Legal G M I → a ≤ M.card + score G (U \ I)) :
    a ≤ score G U :=
  have k : M ∈ marks U := mem_marks.mpr ⟨s,m⟩
  (score.eq_1 G U).symm ▸
    (show a ≤ (marks U).attach.sup (fun n ↦
      (replies G n.val).attach.inf' (reply_set G n.property) fun i ↦
        n.val.card + score G (U \ i.val)) from
      le_sup_of_le (mem_attach _ ⟨M,k⟩)
        (le_inf' _ _ fun i _ ↦ h i.val (mem_replies.mp i.property)))


theorem defend (h : ∀ M, M ⊆ U → M.Nonempty →
    ∃ I, Legal G M I ∧ M.card + score G (U \ I) ≤ a) : score G U ≤ a :=
  (score.eq_1 G U).le.trans (Finset.sup_le fun m _ ↦
    let k := mem_marks.mp m.property
    (h m.val k.1 k.2).elim fun i hi ↦
      (inf'_le _ (mem_attach _ ⟨i,mem_replies.mpr hi.1⟩)).trans hi.2)


@[simp] theorem score_empty (G : SimpleGraph V) : score G ∅ = 0 :=
  Nat.eq_zero_of_le_zero (defend fun _ s h ↦
    (not_nonempty_empty (h.mono s)).elim)

theorem score_card (G : SimpleGraph V) (U : Finset V) : U.card ≤ score G U :=
  U.eq_empty_or_nonempty.elim (fun e ↦ e.symm ▸ Nat.zero_le _) fun h ↦
    force (Subset.refl U) h fun _ _ ↦ Nat.le_add_right _ _

theorem opening (G : SimpleGraph V) (hne : U.Nonempty) :
    ∃ M, M ⊆ U ∧ M.Nonempty ∧
      ∀ I, Legal G M I → score G U ≤ M.card + score G (U \ I) :=
  have a : (marks U).attach.Nonempty :=
    attach_nonempty_iff.mpr ⟨U, mem_marks.mpr ⟨Subset.refl _,hne⟩⟩
  let f := fun m : ↥(marks U) ↦
    (replies G m.val).attach.inf' (reply_set G m.property)
      fun i ↦ m.val.card + score G (U \ i.val)
  (exists_mem_eq_sup _ a f).elim fun m hm ↦
    let k := mem_marks.mp m.property
    ⟨m.val,k.1,k.2,fun I h ↦
      ((score.eq_1 G U).trans hm.2).le.trans
        (inf'_le _ (mem_attach _ ⟨I,mem_replies.mpr h⟩))⟩


theorem mono_score (G : SimpleGraph V) (hx : X ⊆ U) : score G X ≤ score G U :=
  X.strongInductionOn (p := fun Z ↦ ∀ Z' : Finset V, Z ⊆ Z' → score G Z ≤ score G Z')
    (fun Z ih Z' sub ↦ Z.eq_empty_or_nonempty.elim
      (fun he ↦ by simp [he])
      (fun h ↦ (opening G h).elim fun M hm ↦
        force (hm.1.trans sub) hm.2.1 fun I hi ↦
          have loss : Z \ I ⊂ Z := ssubset_iff_of_subset sdiff_subset |>.mpr
            (hi.1.elim fun i u ↦ ⟨i, hi.2.1.trans hm.1 u,fun v ↦ (mem_sdiff.mp v).2 u⟩)
          (hm.2.2 I hi).trans (Nat.add_le_add_left
            (ih _ loss _ (sdiff_subset_sdiff sub (Subset.refl I))) _))) U hx

theorem sub_score (G : SimpleGraph V) (hx : X ⊆ U) (hy : Y ⊆ U) (hd : Disjoint X Y) :
    score G X + score G Y ≤ score G U :=
  X.strongInductionOn (p := fun Z ↦ ∀ Z' : Finset V, Z ⊆ Z' → Y ⊆ Z' →
    Disjoint Z Y → score G Z + score G Y ≤ score G Z') (fun Z ih Z' h₁ h₂ d ↦
      Z.eq_empty_or_nonempty.elim
        (fun he ↦ by simpa [he] using mono_score G h₂)
        (fun h ↦ (opening G h).elim fun M hm ↦
          force (hm.1.trans h₁) hm.2.1 fun I hi ↦
            have loss : Z \ I ⊂ Z := ssubset_iff_of_subset (sdiff_subset) |>.mpr
              (hi.1.elim fun i u ↦ ⟨i, hi.2.1.trans hm.1 u,fun v ↦ (mem_sdiff.mp v).2 u⟩)
            have remain : Y ⊆ Z' \ I := fun j hj ↦ mem_sdiff.mpr
              ⟨h₂ hj, fun ij ↦ disjoint_left.mp d (hi.2.1.trans hm.1 ij) hj⟩
            have child := ih _ loss (Z' \ I) (sdiff_subset_sdiff h₁ (Subset.refl I))
              remain (Disjoint.mono_left sdiff_subset d)
            have starts := hm.2.2 _ hi
            by omega)) U hx hy hd


noncomputable def extra (G : SimpleGraph V) (X : Finset V) := score G X - X.card

theorem score_eq (G : SimpleGraph V) (X : Finset V) :
    score G X = X.card + extra G X := (Nat.add_sub_of_le (score_card G X)).symm

theorem extra_empty (G : SimpleGraph V) : extra G ∅ = 0 := by simp [extra]

theorem push (s : M ⊆ U) (m : M.Nonempty)
    (h : ∀ I, Legal G M I → a ≤ M.card - I.card + extra G (U \ I)) :
    a ≤ extra G U :=
  have k : U.card + a ≤ score G U :=
    force s m fun I hi ↦
      have l := h I hi
      have c := card_sdiff_add_card_eq_card (hi.2.1.trans s)
      have sm := card_le_card hi.2.1
      have e := score_eq G (U \ I)
      by omega
  have e := score_eq G U
  by omega

theorem extra_mono (G : SimpleGraph V) (h : X ⊆ U) : extra G X ≤ extra G U :=
  have sp := sub_score G (Y := U \ X) h sdiff_subset
    (disjoint_left.mpr fun _ hx hy ↦ (mem_sdiff.mp hy).2 hx)
  have e := score_eq G X
  have r := score_eq G U
  have t := score_card G (U \ X)
  have l := card_sdiff_add_card_eq_card h
  by omega

theorem pack (G : SimpleGraph V) (hx : X ⊆ U) (hy : Y ⊆ U) (hd : Disjoint X Y) :
    extra G X + extra G Y ≤ extra G U :=
  have sp := sub_score G (subset_union_left (s₁ := X) (s₂ := Y)) subset_union_right hd
  have c := card_union_of_disjoint hd
  have e := score_eq G X
  have f := score_eq G Y
  have z := score_eq G (X ∪ Y)
  have w := extra_mono G (union_subset hx hy)
  by omega

end Slow39
