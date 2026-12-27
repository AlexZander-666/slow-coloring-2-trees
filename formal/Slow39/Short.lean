import Slow39.Layer02_00

/-! # The unconditional small graphs theorem, including all the required special cases -/
namespace Slow39
open Local
universe u
variable {V : Type u} [DecidableEq V] {G : SimpleGraph V} {U : Finset V}

theorem smallTarget (s : Two G U) (size : U.card ≤ 13) : Target G U :=
  universal w2_0 _ _ s size

theorem smallDone (G : SimpleGraph V) : Small G :=
  fun _ h l ↦ (smallTarget h (l.trans (by decide))).req

theorem thirteen (s : Two G U) (sz : U.card = 13) : 9 ≤ extra G U :=
  have q := (smallTarget s sz.le).req
  by rw [sz] at q; exact q

theorem tenCase (s : Two G U) (sz : U.card = 10) :
    8 ≤ extra G U ∨ Fits G U 10 book10 := (smallTarget s (by omega)).ten sz

theorem twelveCase (s : Two G U) (sz : U.card = 12) :
    9 ≤ extra G U ∨ LowTwelve G U := (smallTarget s (by omega)).twelve sz

#print axioms smallDone
#print axioms thirteen
#print axioms tenCase
#print axioms twelveCase
end Slow39
