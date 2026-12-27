import Slow39.Arithmetic

namespace Slow39

theorem highSingle {u x : ℕ} (hu : 10 ≤ u) (hx : 3 ≤ x)
    (bound : x+2 ≤ 2*u) : singleOK u x :=
  have g := tri_succ (u-1)
  have h := tri_succ (u-2)
  have eu : u-1+1=u := by omega
  have ev : u-2+1=u-1 := by omega
  have first : tri u = tri (u-1) + (u-1) + 1 := eu ▸ g
  have second : tri (u-1) = tri (u-2) + (u-2) + 1 := ev ▸ h
  show 2*u+1 ≤ tau x + need (tri u-x) from
    if k : x < u then
      have tx : 2 ≤ tau x := le_tau.mpr hx
      have z := need_floor (r := tri u-x) (j := u-1) (by omega)
      by omega
    else
      have tx : 4 ≤ tau x := le_tau.mpr (show 10 ≤ x from by omega)
      have z := need_floor (r := tri u-x) (j := u-2) (by omega)
      by omega


theorem allPairs {u x y : ℕ} (hu : 4 ≤ u) (hx : 1 ≤ x) (hxy : x ≤ y)
    (hy : y+2 ≤ 2*u) (hfit : x+y+2 ≤ tri u+1) : covered u x y :=
  if h : u < 10 then
    smallPairs ⟨u,h⟩ ⟨x,by omega⟩ ⟨y,by omega⟩ hu hx hxy hy hfit
  else if k : 3 ≤ y then
    Or.inr (Or.inl (highSingle (by omega) k hy))
  else
    have gu : tri u = tri (u-1) + (u-1) + 1 :=
      (show u-1+1=u from by omega) ▸ tri_succ (u-1)
    have tx : 1 ≤ tau x := le_tau.mpr hx
    have ty : 1 ≤ tau y := le_tau.mpr (hx.trans hxy)
    have q := need_floor (r := tri u-x-y-1) (j := u-1) (by omega)
    Or.inr (Or.inr (Or.inl (show 2*u+1 ≤ tau x + tau y + need (tri u-x-y-1) from
      by omega)))

theorem critical {r : ℕ} (h : 11 ≤ r) :
    ∃ u, 4 ≤ u ∧ tri u+1 ≤ r ∧ need r = 2*u+1 :=
  let u := tau (r-1)
  have l : 4 ≤ u := le_tau.mpr (show 10 ≤ r-1 from by omega)
  have t := tri_tau (r-1)
  ⟨u,l, Nat.add_le_of_le_sub (by omega) t,
   (if_neg (show r ≠ 1 from by omega) : need r = 1+2*u).trans (Nat.add_comm ..)⟩

theorem peelBound {u x : ℕ} (hu : 4 ≤ u) (hx : x ≤ u) :
    2*u+1 ≤ 2+need (tri u+1-x) :=
  have gu : tri u = tri (u-1) + (u-1) + 1 :=
    (show u-1+1=u from by omega) ▸ tri_succ (u-1)
  have k := need_floor (r := tri u+1-x) (j := u-1) (by omega)
  by omega

theorem trianglePigeonhole {u : ℕ} (hu : 4 ≤ u) :
    1 + 3*(u-1) < tri u + 1 :=
  have h : 6*(u-1)+2 ≤ u*(u+1) := by nlinarith [show u-1+1 = u from by omega]
  show 1 + 3*(u-1) < u*(u+1)/2 + 1 from by omega

end Slow39
