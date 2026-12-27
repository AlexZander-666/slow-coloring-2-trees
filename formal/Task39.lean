import Slow39.Spec

/-! # Ireland 7.2, second question. Test the public result by direct assignment. -/
universe u
open Finset Slow39

example : ∀ {V : Type u} [DecidableEq V] (n : ℕ), 2 ≤ n →
    ∀ (G : SimpleGraph V) (U : Finset V), U.card = n → Two G U →
      (∀ j : ℕ, n-2 ≠ j*(j+1)/2) →
      n-2+3+2*Nat.findGreatest (fun i ↦ i*(i+1)/2 ≤ n-2) (n-2) ≤ score G U ∧
      Book (star (n-2)) univ ∧ Two (star (n-2)) univ ∧
      score (star (n-2)) univ = n-2+3+2*Nat.findGreatest (fun i ↦ i*(i+1)/2 ≤ n-2) (n-2) :=
  @task39.{u}

example : ∀ (r : ℕ), (∀ j : ℕ, r ≠ j*(j+1)/2) →
    Book (star r) univ ∧ Two (star r) univ ∧ score (star r) univ = r+3+2*tau r ∧
    ∀ {V : Type u} [DecidableEq V] (G : SimpleGraph V) (X : Finset V),
      X.card = r+2 → Two G X → score (star r) univ ≤ score G X :=
  @minimum.{u}

example : ∀ {V : Type u} [DecidableEq V] (G : SimpleGraph V),
    GameValue G (score G) := @valueOK.{u}

example : ∀ {V : Type u} [DecidableEq V] {G : SimpleGraph V} {q : Finset V → ℕ},
    GameValue G q → q = score G := @GameValue.unique.{u}

example : ∀ {V : Type u} [DecidableEq V] (G : SimpleGraph V) (U : Finset V) (r : ℕ),
    U.card = r+2 → Book G U → Two G U ∧ score G U = r+3+2*tau r :=
  @star_baseline.{u}
