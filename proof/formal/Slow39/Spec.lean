import Slow39.Attain

/-! # A separate check of equation (1) of Ireland for the total score
Without referring to the implementation of the maximum or minimum, specify both
choices with their original quantifier order. These choices determine a unique value.
-/
namespace Slow39
open Finset
universe u
variable {V : Type u} [DecidableEq V] {G : SimpleGraph V}
  {U M I : Finset V} {q q' : Finset V → ℕ}

structure GameValue (G : SimpleGraph V) (q : Finset V → ℕ) : Prop where
  empty : q ∅ = 0
  lister : ∀ S : Finset V, S.Nonempty →
    ∃ M ⊆ S, M.Nonempty ∧ ∀ I : Finset V, Legal G M I → q S ≤ M.card + q (S \ I)
  painter : ∀ S : Finset V, ∀ M ⊆ S, M.Nonempty →
    ∃ I : Finset V, Legal G M I ∧ M.card + q (S \ I) ≤ q S

theorem valueOK (G : SimpleGraph V) : GameValue G (score G) :=
  ⟨score_empty G,fun _ h ↦ opening G h,
   fun S M s e ↦
     have h : M ∈ marks S := mem_marks.mpr ⟨s,e⟩
     let m : ↥(marks S) := ⟨M,h⟩
     let g := fun i : ↥(replies G M) ↦ M.card + score G (S \ i.val)
     have b := exists_mem_eq_inf' (reply_set G h) g
     b.elim fun i l ↦
       ⟨i.val,mem_replies.mp i.property,by
         rw [score.eq_1 G S]
         exact le_sup_of_le (mem_attach _ m) l.2.ge⟩⟩

theorem GameValue.compare (f : GameValue G q) (g : GameValue G q') (U : Finset V) :
    q U ≤ q' U :=
  U.strongInductionOn (p := fun X : Finset V ↦ q X ≤ q' X) fun S ih ↦
    S.eq_empty_or_nonempty.elim
      (fun e ↦ by rw [e,f.empty,g.empty])
      (fun ne ↦ match f.lister _ ne with
        | ⟨M,s,h,low⟩ =>
          match g.painter S M s h with
          | ⟨I,legal,high⟩ =>
            have small : S \ I ⊂ S :=
              ssubset_iff_of_subset sdiff_subset |>.mpr
                (legal.1.elim fun i p ↦ ⟨i,s (legal.2.1 p),fun l ↦ (mem_sdiff.mp l).2 p⟩)
            (low I legal).trans ((Nat.add_le_add_left (ih _ small) _).trans high))

theorem GameValue.unique (f : GameValue G q) : q = score G :=
  funext fun X ↦ le_antisymm (f.compare (valueOK G) X) ((valueOK G).compare f X)

theorem tau_interval (r k : ℕ) :
    tau r = k ↔ k*(k+1)/2 ≤ r ∧ r < (k+1)*(k+2)/2 :=
  ⟨fun e ↦ by rw [← e]; exact ⟨tri_tau r,lt_tri r⟩,fun h ↦ tau_exact h.1 h.2⟩

/-- No fixed choice of implementation for the game value is needed. -/
theorem anyValue (G : SimpleGraph V) (X : Finset V) (n k : ℕ) (hn : 2 ≤ n)
    (size : X.card = n) (made : Two G X)
    (lo : k*(k+1)/2 < n-2) (hi : n-2 < (k+1)*(k+2)/2)
    (rules : GameValue G q) : n-2+3+2*k ≤ q X :=
  have off : ∀ j, n-2 ≠ tri j := fun j e ↦
    if p : j ≤ k then absurd (e.trans_le (tri_strict.monotone p)) (Nat.not_le.mpr lo)
    else absurd ((tri_strict.monotone (show k+1 ≤ j by omega)).trans_eq e.symm)
      (Nat.not_le.mpr hi)
  have eq := (tau_interval (n-2) k).mpr ⟨lo.le,hi⟩
  by rw [rules.unique,← eq]; exact (task39 n hn G X size made off).1

end Slow39
