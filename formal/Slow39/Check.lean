import Slow39.Join
namespace Slow39
open Finset

/-- In an induced path on a,b,c the nonadjacent endpoints may be removed together. -/
theorem path_test {V : Type*} [DecidableEq V] {G : SimpleGraph V} {a b c : V}
    (ab : G.Adj a b) (bc : G.Adj b c) (ac : a ≠ c) (none : ¬ G.Adj a c) :
    Legal G {a,c} {a,c} ∧ ({a,c} : Finset V).card ≠ 1 ∧ score G {a,b,c} = 4 :=
  have f : Free G {a,c} :=
    fun x px y py edge ↦
      have n := edge.ne
      have other := edge.symm
      by grind
  have h : ∀ x ∈ ({a,c} : Finset V), G.Adj b x :=
    fun x px ↦ by grind [ab.symm]
  have c₂ : ({a,c} : Finset V).card = 2 := by simp [ac]
  have e := le_antisymm ((oneFan h).upper f) (oneFan h).lower
  have eq : ({b} : Finset V) ∪ {a,c} = {a,b,c} := Finset.ext fun _ ↦ by grind
  have k : ({a,b,c} : Finset V).card = 3 := by simp [ab.ne,ac,bc.ne]
  have z : extra G {a,b,c} = 1 :=
    have ge : bonus 1 2 = 1 := by decide
    by simpa only [eq,card_singleton,c₂,ge] using e
  have sc := score_eq G {a,b,c}
  ⟨⟨insert_nonempty ..,Subset.refl _,f⟩,by omega,by omega⟩

#check Question
#print Question
#print Baseline
#print axioms star_baseline
#print axioms allPairs
#print axioms pack
#print axioms path_test
#print axioms critical
#print axioms off_triangle
#print axioms trianglePigeonhole
#print axioms peelBound
end Slow39

