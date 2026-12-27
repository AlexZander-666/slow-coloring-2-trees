import Slow39.Finish

/-! # A concrete extremizer at every order -/
namespace Slow39
open Finset
universe u

def star (r : ℕ) : SimpleGraph (Fin (r+2)) where
  Adj i j := i ≠ j ∧ (i.val < 2 ∨ j.val < 2)
  symm := ⟨fun _ _ e ↦ ⟨e.1.symm,e.2.symm⟩⟩
  loopless := ⟨fun _ e ↦ e.1 rfl⟩

theorem star_is_book (r : ℕ) : Book (star r) univ :=
  let a : Fin (r+2) := ⟨0,by omega⟩
  let b : Fin (r+2) := ⟨1,by omega⟩
  have za : a.val < 2 := Nat.zero_lt_succ _
  have zb : b.val < 2 := Nat.lt_succ_self _
  have higher : ∀ x ∈ (univ.erase a).erase b, 2 ≤ x.val :=
    fun x m ↦
      have e := mem_erase.mp m
      have na := (mem_erase.mp e.2).1
      have nx : x.val ≠ 0 := fun t ↦ na (Fin.ext t)
      have ny : x.val ≠ 1 := fun t ↦ e.1 (Fin.ext t)
      by omega
  ⟨a,mem_univ a,b,mem_univ b,⟨fun e ↦ Nat.zero_ne_one (congrArg Fin.val e),.inl za⟩,
    fun _ _ n ↦ ⟨n.symm,.inl za⟩,fun _ _ n ↦ ⟨n.symm,.inl zb⟩,
    fun _ p _ q e ↦ e.2.elim (Nat.not_lt.mpr (higher _ p)) (Nat.not_lt.mpr (higher _ q))⟩

theorem attained (r : ℕ) :
    Two (star r) univ ∧ score (star r) univ = r+3+2*tau r :=
  book_eq (star_is_book r) (by simp)

/-- The minimum is attained. No condition is imposed on ties. -/
theorem minimum (r : ℕ) (off : ∀ j : ℕ, r ≠ j*(j+1)/2) :
    Book (star r) univ ∧ Two (star r) univ ∧ score (star r) univ = r+3+2*tau r ∧
    ∀ {V : Type u} [DecidableEq V] (G : SimpleGraph V) (S : Finset V),
      S.card = r+2 → Two G S → score (star r) univ ≤ score G S :=
  ⟨star_is_book r,(attained r).1,(attained r).2,
    fun G S sz h ↦ ((attained r).2.le).trans (ireland_second G S r sz h off)⟩

/-- Public statement in the original variable n. -/
theorem task39 {V : Type u} [DecidableEq V] (n : ℕ) (hn : 2 ≤ n)
    (G : SimpleGraph V) (U : Finset V) (size : U.card = n) (made : Two G U)
    (off : ∀ j : ℕ, n-2 ≠ j*(j+1)/2) :
    n-2+3+2*tau (n-2) ≤ score G U ∧
    Book (star (n-2)) univ ∧ Two (star (n-2)) univ ∧
    score (star (n-2)) univ = n-2+3+2*tau (n-2) :=
  ⟨ireland_second G U (n-2) (by omega) made off,star_is_book _,attained _⟩

#print axioms star_is_book
#print axioms minimum
#print axioms task39
end Slow39
