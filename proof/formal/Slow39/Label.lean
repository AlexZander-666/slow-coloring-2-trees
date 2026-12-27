import Slow39.Branches

/-! # Finite named patterns. Only the strict lower triangle is stored. -/
namespace Slow39
namespace Local
open Finset
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V}
  {U : Finset V} {n g i j a b x y : ℕ} {f : ℕ → V} {v : V}

def pos (i j : ℕ) := 20*i+j
def arc (g i j : ℕ) : Bool :=
  if i = j then false else g.testBit (pos (max i j) (min i j))

def extend (n g a b : ℕ) :=
  g % 2^(20*n) ||| 2^pos n a ||| 2^pos n b

theorem arc_swap : arc g i j = arc g j i := by
  simp only [arc,eq_comm (a := i) (b := j), max_comm i j, min_comm i j]

theorem arc_small (h : j < i) : arc g i j = g.testBit (pos i j) := by
  simp [arc, ne_of_gt h,max_eq_left h.le,min_eq_right h.le]

theorem extend_old (size : n ≤ 20) (hi : i < n) (hj : j < n) :
    arc (extend n g a b) i j = arc g i j := by
  have k : pos (max i j) (min i j) < 20*n := by unfold pos; omega
  have e : pos n a ≠ pos (max i j) (min i j) := by unfold pos at *; omega
  have l : pos n b ≠ pos (max i j) (min i j) := by unfold pos at *; omega
  simp only [arc,extend,Nat.testBit_or,Nat.testBit_mod_two_pow,Nat.testBit_two_pow]
  simp [k,e,l]

theorem extend_new (hi : i < n) :
    arc (extend n g a b) n i = true ↔ i = a ∨ i = b := by
  simp only [arc_small hi,extend,Nat.testBit_or,Nat.testBit_mod_two_pow,Nat.testBit_two_pow]
  simp [pos, Nat.not_lt.mpr (show 20*n ≤ 20*n+i by omega)]
  omega

structure Labelled (G : SimpleGraph V) (U : Finset V) (n g : ℕ) (f : ℕ → V) : Prop where
  inside : ∀ i, i < n → f i ∈ U
  onto : ∀ v ∈ U, ∃ i < n, f i = v
  inj : ∀ i, i < n → ∀ j, j < n → f i = f j → i = j
  edge : ∀ i, i < n → ∀ j, j < n → (G.Adj (f i) (f j) ↔ arc g i j = true)

def Fits (G : SimpleGraph V) (U : Finset V) (n g : ℕ) :=
  ∃ f, Labelled G U n g f

theorem Labelled.size (h : Labelled G U n g f) : U.card = n :=
  have t : (range n).image f = U :=
    Finset.ext fun _ ↦ mem_image.trans ⟨fun ⟨i,hi,eq⟩ ↦ eq ▸ h.inside i (mem_range.mp hi),
      fun k ↦ (h.onto _ k).elim fun i m ↦ ⟨i,mem_range.mpr m.1,m.2⟩⟩
  have inj : Set.InjOn f (↑(range n) : Set ℕ) :=
    fun i hi j hj ↦ h.inj i (mem_range.mp hi) j (mem_range.mp hj)
  t ▸ (card_image_of_injOn inj).trans (card_range n)

theorem labelBase {c d : V} (e : G.Adj c d) : Fits G {c,d} 2 (2^20) :=
  let f := fun i : ℕ ↦ if i = 0 then c else d
  have ind : ∀ i : ℕ, i < 2 → i = 0 ∨ i = 1 := by omega
  ⟨f,fun i hi ↦ by by_cases p : i = 0 <;> simp [f,p],
     fun u hu ↦ (mem_insert.mp hu).elim
       (fun eq ↦ ⟨0,by decide,eq.symm⟩)
       (fun mem ↦ ⟨1,by decide,(mem_singleton.mp mem).symm⟩),
     fun i hi j hj ↦ by
       rcases ind i hi with rfl|rfl <;> rcases ind j hj with rfl|rfl <;>
         simp [f,e.ne,e.ne.symm],
     fun i hi j hj ↦ by
       rcases ind i hi with rfl|rfl <;> rcases ind j hj with rfl|rfl <;>
         simp [f,e,e.symm,arc,pos] <;> decide⟩

def splice (n : ℕ) (f : ℕ → V) (v : V) (i : ℕ) : V := if i = n then v else f i

theorem Labelled.add (h : Labelled G U n g f) (size : n ≤ 20)
    (ha : a < n) (hb : b < n) (nv : v ∉ U)
    (nb : ∀ w ∈ U, G.Adj v w ↔ w = f a ∨ w = f b) :
    Labelled G (insert v U) (n+1) (extend n g a b) (splice n f v) :=
  have sm : ∀ i, i < n → splice n f v i = f i :=
    fun _ k ↦ if_neg (ne_of_lt k)
  have here : splice n f v n = v := if_pos rfl
  have typ : ∀ i, i < n+1 → i = n ∨ i < n := by omega
  have diff : ∀ i, i < n → f i ≠ v := fun i k eq ↦ nv (eq ▸ h.inside i k)
  have left : ∀ i, i < n → (G.Adj v (f i) ↔ arc (extend n g a b) n i = true) :=
    fun i hi ↦ (nb _ (h.inside i hi)).trans
      ((or_congr ⟨h.inj i hi a ha,congrArg f⟩
        ⟨h.inj i hi b hb,congrArg f⟩).trans (extend_new hi).symm)
  ⟨fun i hi ↦ (typ i hi).elim
      (fun eq ↦ by rw [eq,here]; exact mem_insert_self ..)
      (fun k ↦ by rw [sm i k]; exact mem_insert_of_mem (h.inside i k)),
   fun w hw ↦ (mem_insert.mp hw).elim
      (fun e ↦ ⟨n,Nat.lt_succ_self n,here.trans e.symm⟩)
      (fun k ↦ (h.onto _ k).elim fun i l ↦
        ⟨i,Nat.lt_succ_of_lt l.1,(sm i l.1).trans l.2⟩),
   fun i hi j hj eq ↦ by
     rcases typ i hi with rfl|p <;> rcases typ j hj with rfl|q
     · rfl
     · exact (diff j q (by rw [here,sm _ q] at eq; exact eq.symm)).elim
     · exact (diff i p (by rw [here,sm _ p] at eq; exact eq)).elim
     · rw [sm _ p,sm _ q] at eq
       exact h.inj i p j q eq,
   fun i hi j hj ↦ by
     rcases typ i hi with rfl|p <;> rcases typ j hj with rfl|q
     · simp [arc]
     · rw [here,sm _ q]
       exact left j q
     · rw [here,sm _ p,arc_swap,SimpleGraph.adj_comm]
       exact left i p
     · rw [sm _ p,sm _ q,extend_old size p q]
       exact h.edge _ p _ q⟩

end Local
end Slow39
