import Slow39.Label

namespace Slow39.Local
open Finset
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V}
  {U : Finset V} {n g i j m u : ℕ} {f : ℕ → V} {v : V}

def pick (n : ℕ) (f : ℕ → V) (m : ℕ) :=
  ((range n).filter fun i ↦ m.testBit i).image f

theorem picked : v ∈ pick n f m ↔ ∃ i < n, m.testBit i = true ∧ f i = v := by
  simp only [pick,mem_image,mem_filter,mem_range]
  exact ⟨fun ⟨k,⟨a,b⟩,c⟩ ↦ ⟨k,a,b,c⟩,fun ⟨k,a,b,c⟩ ↦ ⟨k,⟨a,b⟩,c⟩⟩

theorem Labelled.mem (h : Labelled G U n g f) (p : i < n) :
    f i ∈ pick n f m ↔ m.testBit i = true :=
  ⟨fun t ↦ match picked.mp t with
     | ⟨j,q,r,s⟩ => (h.inj j q i p s) ▸ r,
   fun k ↦ picked.mpr ⟨i,p,k,rfl⟩⟩

theorem Labelled.all (h : Labelled G U n g f) :
    pick n f (2^n-1) = U := Finset.ext fun v ↦
  ⟨fun s ↦ match picked.mp s with
      | ⟨i,k,_,eq⟩ => eq ▸ h.inside i k,
   fun s ↦ (h.onto v s).elim fun i e ↦
     picked.mpr ⟨i,e.1,by simp [Nat.testBit_two_pow_sub_one,e.1],e.2⟩⟩

theorem pick_subset : pick n f (m &&& u) ⊆ pick n f u :=
  fun _ t ↦ match picked.mp t with
  | ⟨i,k,b,e⟩ => picked.mpr ⟨i,k,(Bool.and_eq_true_iff.mp ((Nat.testBit_and ..) ▸ b)).2,e⟩

def minus (u m : ℕ) := u ^^^ (u &&& m)

theorem Labelled.sdiff (h : Labelled G U n g f) :
    pick n f (minus u m) = pick n f u \ pick n f m :=
  have logic : ∀ i, (minus u m).testBit i = true ↔
      u.testBit i = true ∧ ¬m.testBit i = true := fun i ↦ by
    simp only [minus,Nat.testBit_xor,Nat.testBit_and]
    cases u.testBit i <;> cases m.testBit i <;> decide
  Finset.ext fun _ ↦
    ⟨fun t ↦ match picked.mp t with
      | ⟨i,k,b,e⟩ =>
        have q := (logic i).mp b
        e ▸ mem_sdiff.mpr ⟨(h.mem k).mpr q.1,fun m ↦ q.2 ((h.mem k).mp m)⟩,
     fun t ↦
       have q := mem_sdiff.mp t
       match picked.mp q.1 with
       | ⟨i,k,b,e⟩ => picked.mpr ⟨i,k,
          (logic i).mpr ⟨b,fun p ↦ q.2 (e ▸ (h.mem k).mpr p)⟩,e⟩⟩

theorem Labelled.inter (h : Labelled G U n g f) :
    pick n f (m &&& u) = pick n f m ∩ pick n f u :=
  Finset.ext fun _ ↦
    ⟨fun t ↦ match picked.mp t with
      | ⟨i,k,b,e⟩ =>
        have q := Bool.and_eq_true_iff.mp ((Nat.testBit_and ..) ▸ b : (m.testBit i && u.testBit i) = true)
        e ▸ mem_inter.mpr ⟨(h.mem k).mpr q.1,(h.mem k).mpr q.2⟩,
     fun t ↦
       have q := mem_inter.mp t
       match picked.mp q.1 with
       | ⟨i,k,b,e⟩ =>
         have c : u.testBit i = true := (h.mem k).mp (e.symm ▸ q.2)
         picked.mpr ⟨i,k,by simp [Nat.testBit_and,b,c],e⟩⟩

theorem pick_one (hi : i < n) : pick n f (2^i) = {f i} :=
  Finset.ext fun _ ↦ picked.trans <| by
    simp [Nat.testBit_two_pow,hi,eq_comm (a := f i)]

theorem Labelled.drop (h : Labelled G U n g f) (hi : i < n) :
    pick n f (minus m (2^i)) = (pick n f m).erase (f i) := by
  rw [h.sdiff,pick_one hi,sdiff_singleton_eq_erase]

end Slow39.Local
