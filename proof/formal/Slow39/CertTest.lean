import Slow39.Cert
namespace Slow39.Local
/- Label order c, x, y. In the path x-c-y, x and y are not adjacent. -/
def line3 := 2^20 + 2^40
def filled := line3 + 2^41
def bothAsEdge : Cert false := .h 6 1 (.b 1 2 .z .z)
def oneEdge : Cert false := .h 3 0 (.b 0 1 .z .z)
def abc : Cert false := .t 0 1 2
theorem positive_line : oneEdge.chk 3 line3 7 0 1 = true := by decide +kernel
theorem joint_reject : bothAsEdge.chk 3 line3 7 0 1 = false := by decide +kernel
theorem hub_change : bothAsEdge.chk 3 filled 7 0 1 = true := by decide +kernel
theorem valid_triangle : abc.chk 3 filled 7 0 3 = true := by decide +kernel
theorem invalid_triangle : abc.chk 3 line3 7 0 3 = false := by decide +kernel
theorem excessive : abc.chk 3 filled 7 0 4 = false := by decide +kernel
theorem low_replay {V : Type*} [DecidableEq V] {G : SimpleGraph V} {U : Finset V}
    (s : Fits G U 3 filled) : 3 ≤ extra G U := verify s abc valid_triangle
#print axioms verify
#print axioms low_replay
#print axioms Labelled.add
end Slow39.Local
