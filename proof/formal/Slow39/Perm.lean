import Slow39.Cert

/-! # Certification of the relabelling of an occurrence. -/
namespace Slow39.Local
open Finset
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V}
  {U : Finset V} {n g t p i j : ℕ} {f : ℕ → V}

def allLt (q : ℕ → Bool) : ℕ → Bool
  | 0 => true
  | m+1 => q m && allLt q m

theorem extractLt {n : ℕ} {q : ℕ → Bool} (h : allLt q n = true) (l : i < n) : q i = true :=
  match n with
  | 0 => False.elim (Nat.not_lt_zero _ l)
  | m+1 =>
    have s := Bool.and_eq_true_iff.mp h
    if eq : i = m then eq.symm ▸ s.1 else extractLt s.2 (by omega : i < m)

def atIdx (p i : ℕ) := (p >>> (5*i)) &&& 31

def same (n g t p : ℕ) : Bool :=
  allLt (fun i ↦
    decide (atIdx p i < n) && allLt (fun j ↦
      decide (atIdx p i ≠ atIdx p j) &&
      (t.testBit (pos i j) == arc g (atIdx p i) (atIdx p j))) i) n

theorem shared (good : same n g t p = true) (hi : i < n) (hj : j < i) :
    atIdx p i ≠ atIdx p j ∧
    arc g (atIdx p i) (atIdx p j) = arc t i j :=
  have outer := Bool.and_eq_true_iff.mp (extractLt good hi)
  have test := Bool.and_eq_true_iff.mp (extractLt outer.2 hj)
  ⟨of_decide_eq_true test.1, (beq_iff_eq.mp test.2).symm.trans (arc_small hj).symm⟩

theorem relabel (fit : Fits G U n g) (good : same n g t p = true) : Fits G U n t :=
  fit.elim fun f h ↦
    let F := fun i ↦ f (atIdx p i)
    have ran : ∀ i, i < n → atIdx p i < n := fun i hi ↦
      of_decide_eq_true (Bool.and_eq_true_iff.mp (extractLt good hi)).1
    have inj : ∀ i, i < n → ∀ j, j < n → F i = F j → i = j :=
      fun i hi j hj e ↦
        have eq := h.inj _ (ran i hi) _ (ran j hj) e
        (lt_trichotomy i j).elim
          (fun k ↦ ((shared good hj k).1 eq.symm).elim)
          fun q ↦ q.resolve_right fun k ↦ (shared good hi k).1 eq
    have card := card_image_of_injOn (f := F) (s := range n)
      (fun i hi j hj ↦ inj i (mem_range.mp hi) j (mem_range.mp hj))
    have near : ∀ i, i < n → F i ∈ U := fun i hi ↦ h.inside _ (ran i hi)
    have onto : (range n).image F = U :=
      eq_of_subset_of_card_le (image_subset_iff.mpr fun i hi ↦ near i (mem_range.mp hi))
        (by rw [card,card_range,h.size])
    have edge : ∀ i, i < n → ∀ j, j < n → arc g (atIdx p i) (atIdx p j) = arc t i j :=
      fun i hi j hj ↦
        (lt_trichotomy i j).elim
          (fun k ↦ arc_swap.trans ((shared good hj k).2.trans arc_swap))
          fun q ↦ q.elim (fun e ↦ by simp [e,arc]) (fun k ↦ (shared good hi k).2)
    ⟨F,near,fun v hv ↦
      (mem_image.mp (onto.symm ▸ hv : v ∈ (range n).image F)).elim
        fun i q ↦ ⟨i,mem_range.mp q.1,q.2⟩,
      inj,fun i hi j hj ↦ (h.edge _ (ran i hi) _ (ran j hj)).trans
        (by rw [edge i hi j hj])⟩

end Slow39.Local
