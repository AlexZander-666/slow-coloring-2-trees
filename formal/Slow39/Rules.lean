import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Nat.Find

/-! # The actual finite slow-coloring game and the 2-tree question -/

namespace Slow39
open Finset
universe u
variable {V : Type u} [DecidableEq V] (G : SimpleGraph V)

/-- A certificate spelling out each addition, including nonedges to all other old vertices. -/
inductive Two : Finset V → Prop where
  | base {a b : V} (e : G.Adj a b) : Two {a,b}
  | grow {S : Finset V} {a b v : V} (h : Two S) (ha : a ∈ S) (hb : b ∈ S)
      (e : G.Adj a b) (hv : v ∉ S)
      (nb : ∀ w ∈ S, G.Adj v w ↔ w = a ∨ w = b) : Two (insert v S)

section
omit [DecidableEq V]

/-- No edge among the specified vertices. -/
def Free (I : Finset V) : Prop := ∀ x ∈ I, ∀ y ∈ I, ¬G.Adj x y

def Legal (M I : Finset V) : Prop := I.Nonempty ∧ I ⊆ M ∧ Free G I

open Classical in
noncomputable def replies (M : Finset V) :=
  M.powerset.filter fun I ↦ I.Nonempty ∧ Free G I

variable {G} {U M I : Finset V}

open Classical in
theorem mem_replies : I ∈ replies G M ↔ Legal G M I :=
  (mem_filter.trans (and_congr_left' mem_powerset)).trans
    ⟨fun h ↦ ⟨h.2.1, h.1, h.2.2⟩, fun h ↦ ⟨h.2.1, h.1, h.2.2⟩⟩

theorem free_one (G : SimpleGraph V) (v : V) : Free G {v} :=
  fun _ hx _ hy e ↦ e.ne ((mem_singleton.mp hx).trans (mem_singleton.mp hy).symm)

theorem exists_reply (G : SimpleGraph V) (h : M.Nonempty) : (replies G M).Nonempty :=
  h.elim fun v hv ↦ ⟨{v}, mem_replies.mpr
    ⟨singleton_nonempty _, singleton_subset_iff.mpr hv, free_one G v⟩⟩

end

variable {G} {U M I : Finset V}

theorem Legal.lt (h : Legal G M I) (m : M ⊆ U) : (U \ I).card < U.card :=
  have add := card_sdiff_add_card_eq_card (h.2.1.trans m)
  have pos := card_pos.mpr h.1
  by omega

open Classical in
noncomputable def marks (U : Finset V) :=
  U.powerset.filter Finset.Nonempty

omit [DecidableEq V] in
theorem mem_marks : M ∈ marks U ↔ M ⊆ U ∧ M.Nonempty :=
  mem_filter.trans (and_congr_left' mem_powerset)

omit [DecidableEq V] in
theorem reply_set (G : SimpleGraph V) (h : M ∈ marks U) :
    (replies G M).attach.Nonempty :=
  attach_nonempty_iff.mpr (exists_reply G (mem_marks.mp h).2)

/-- Equation (1) of Ireland for the total score. The article subtracts the current order. The outer maximum is zero for the empty game. -/
noncomputable def score (G : SimpleGraph V) (U : Finset V) : ℕ :=
  (marks U).attach.sup fun m ↦
    (replies G m.val).attach.inf' (reply_set G m.property) fun i ↦
      m.val.card + score G (U \ i.val)
termination_by U.card
decreasing_by exact (mem_replies.mp i.property).lt (mem_marks.mp m.property).1


def tri (k : ℕ) := k * (k+1) / 2

def tau (r : ℕ) := Nat.findGreatest (fun j ↦ tri j ≤ r) r

def bound (r : ℕ) := r + 3 + 2*tau r

/-- Exact star-like 2-tree on a specified finite vertex set. -/
def Book (G : SimpleGraph V) (U : Finset V) : Prop :=
  ∃ a ∈ U, ∃ b ∈ U, G.Adj a b ∧ (∀ v ∈ U, v ≠ a → G.Adj a v) ∧
    (∀ v ∈ U, v ≠ b → G.Adj b v) ∧ Free G ((U.erase a).erase b)

/-- The second part of Ireland's Question 7.2. -/
def Question : Prop :=
  ∀ {W : Type u} [DecidableEq W] (F : SimpleGraph W) (X : Finset W) (r : ℕ),
    X.card = r+2 → Two F X → (∀ j : ℕ, r ≠ tri j) → bound r ≤ score F X

/-- The baseline holds even on the excluded orders. -/
def Baseline : Prop :=
  ∀ {W : Type u} [DecidableEq W] (F : SimpleGraph W) (X : Finset W) (r : ℕ),
    X.card = r+2 → Book F X → Two F X ∧ score F X = bound r

end Slow39

