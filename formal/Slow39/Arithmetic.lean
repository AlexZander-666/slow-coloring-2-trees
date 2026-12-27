import Slow39.Rules
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace Slow39

@[simp] theorem tri_zero : tri 0 = 0 := rfl

theorem tri_succ (j : ℕ) : tri (j+1) = tri j + j + 1 :=
  have step : (j+1) * (j+1+1) = j * (j+1) + 2*j + 2 := by ring
  show (j+1) * (j+1+1) / 2 = j * (j+1) / 2 + j + 1 from by omega

theorem tri_ge (j : ℕ) : j ≤ tri j :=
  match j with
  | 0 => le_rfl
  | k+1 => have e := tri_succ k
           by omega

theorem tri_strict : StrictMono tri :=
  strictMono_nat_of_lt_succ fun k ↦ have w := tri_succ k; by omega

theorem tri_tau (r : ℕ) : tri (tau r) ≤ r :=
  Nat.findGreatest_spec (P := fun j ↦ tri j ≤ r) (Nat.zero_le r) (show tri 0 ≤ r from Nat.zero_le _)

theorem le_tau {k r : ℕ} : k ≤ tau r ↔ tri k ≤ r :=
  ⟨fun h ↦ (tri_strict.monotone h).trans (tri_tau r),
   fun h ↦ Nat.le_findGreatest ((tri_ge k).trans h) h⟩

theorem lt_tri (r : ℕ) : r < tri (tau r + 1) :=
  lt_of_not_ge (fun h ↦ (Nat.not_succ_le_self _) (le_tau.mpr h))

theorem tau_mono : Monotone tau :=
  fun x _ h ↦ le_tau.mpr ((tri_tau x).trans h)

theorem tau_exact {r j : ℕ} (lo : tri j ≤ r) (hi : r < tri (j+1)) : tau r = j :=
  le_antisymm (Nat.le_of_not_lt fun h ↦ hi.not_ge (le_tau.mp h)) (le_tau.mpr lo)

def need (r : ℕ) : ℕ := if r = 1 then 3 else 1 + 2*tau (r-1)

theorem need_step (j : ℕ) (h : 0 < j) : need (tri j + 1) = 2*j + 1 :=
  have nz := (tri_ge j).trans' h
  have et : tau (tri j) = j := tau_exact le_rfl (tri_strict (Nat.lt_succ_self _))
  by simp [need,show tri j ≠ 0 from Nat.ne_of_gt nz,et,Nat.add_comm]


theorem need_floor {j r : ℕ} (h : tri j + 1 ≤ r) : 2*j+1 ≤ need r :=
  have h₁ : tri j ≤ r-1 := by omega
  have h₂ := le_tau.mpr h₁
  have h₃ := tri_ge j
  if e : r = 1 then
    have k : j = 0 := by omega
    show 2*j+1 ≤ need r from e.symm ▸ (show 2*j+1 ≤ need 1 from
      have h₄ : need 1 = 3 := rfl
      by omega)
  else
    have w : need r = 1 + 2*tau (r-1) := if_neg e
    by omega

theorem off_triangle {r : ℕ} (off : ∀ j, r ≠ tri j) : need r = 1 + 2*tau r :=
  have q := tri_tau r
  have nq := off (tau r)
  have ne : r ≠ 1 := off 1
  have eq : tau (r-1) = tau r :=
    le_antisymm (tau_mono (Nat.sub_le _ _)) (le_tau.mpr (by omega))
  by simp [need,ne,eq]

theorem need_mono : Monotone need :=
  fun s t h ↦
    have eq₀ : tau 0 = 0 := rfl
    have z := tau_mono (Nat.sub_le_sub_right h 1)
    have p₁ : 1 < t → 1 ≤ tau (t-1) :=
      fun u ↦ le_tau.mpr (show 1 ≤ t-1 from by omega)
    have p₂ : s = 0 → tau (s-1) = 0 := fun u ↦ by simp [u,eq₀]
    by grind [need]


/-- Marking p leaves off a fixed edge. The worst leaf-only response among all sizes
is bounded by deleting p, since both gain and the residual promise decrease. -/
def singleOK (u x : ℕ) : Prop :=
  2*u+1 ≤ tau x + need (tri u - x)

def doubleOK (u x y : ℕ) : Prop :=
  2*u+1 ≤ tau x + tau y + need (tri u - x - y - 1)

def endpoint (u x y : ℕ) : ℕ :=
  max (tau (tri u+1)) (max (tau x + tau (tri u-x))
    (tau x + tau y + tau (tri u-x-y-1)))

def markOK (u x y : ℕ) : Prop :=
  let p := (x+1)/2
  2*u+1 ≤ 2 + need (tri u+1-p) ∧
  2*u+1 ≤ 1 + p + need (tri u-x) ∧
  2*u+1 ≤ 1 + p + endpoint u x y

def exceptional (u x y : ℕ) : Prop :=
  (u = 4 ∧ (x ≤ 2 ∨ (x = 4 ∧ (y = 4 ∨ y = 5)))) ∨
  (u = 5 ∧ ((x = 5 ∨ y = 5) ∨ (x = 2 ∧ y = 2)))

def covered (u x y : ℕ) : Prop :=
  singleOK u x ∨ singleOK u y ∨ doubleOK u x y ∨
  markOK u x y ∨ markOK u y x ∨ exceptional u x y

instance decCovered (u x y : ℕ) : Decidable (covered u x y) := by
  unfold covered singleOK doubleOK markOK exceptional
  infer_instance


set_option maxHeartbeats 2000000 in
theorem smallPairs : ∀ u : Fin 10, ∀ x y : Fin 17,
    4 ≤ u.val → 1 ≤ x.val → x.val ≤ y.val → y.val + 2 ≤ 2*u.val →
    x.val+y.val+2 ≤ tri u.val + 1 → covered u.val x.val y.val := by decide +kernel

