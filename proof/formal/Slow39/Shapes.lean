import Slow39.Attach

/-! # Read the necessary shape properties from the named representatives -/
namespace Slow39.Local
open Finset
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} {C D A : Finset V}
  {n g i j m x y a b k : ℕ} {f : ℕ → V}

def mass (n m : ℕ) := ((range n).filter fun i ↦ m.testBit i).card

theorem Labelled.massEq (h : Labelled G C n g f) (m : ℕ) :
    (pick n f m).card = mass n m :=
  card_image_of_injOn fun i hi j hj ↦ h.inj i (mem_range.mp (mem_filter.mp hi).1)
    j (mem_range.mp (mem_filter.mp hj).1)

theorem Labelled.sub (h : Labelled G C n g f) (m : ℕ) : pick n f m ⊆ C :=
  fun _ t ↦ match picked.mp t with
  | ⟨i,k,_,e⟩ => e ▸ h.inside i k

def ears (n g m a b k : ℕ) : Prop :=
  a < n ∧ b < n ∧ arc g a b = true ∧ k ≤ mass n m ∧
  ∀ i j : Fin n, m.testBit i = true → (arc g i j = true ↔ j.val = a ∨ j.val = b)

instance decEars : Decidable (ears n g m a b k) := by unfold ears; infer_instance

theorem toWide (h : Fits G C n g) (r : ears n g m a b k) : Wide G C k :=
  h.elim fun f h ↦
    have le : k ≤ (pick n f m).card := r.2.2.2.1.trans_eq (h.massEq _).symm
    wide_of (h.sub m) (h.inside a r.1) (h.inside b r.2.1)
      ((h.edge _ r.1 _ r.2.1).mpr r.2.2.1) le
      (fun x hx z hz ↦
        match picked.mp hx,h.onto z hz with
        | ⟨i,hi,t,eq⟩,⟨j,hj,q⟩ =>
          have iff := r.2.2.2.2 ⟨i,hi⟩ ⟨j,hj⟩ t
          by rw [← eq,← q]; exact (h.edge _ hi _ hj).trans
               (iff.trans (or_congr ⟨congrArg f,h.inj _ hj _ r.1⟩
                 ⟨congrArg f,h.inj _ hj _ r.2.1⟩)))

theorem eightWide (h : Fits G C 12 eight12) : Wide G C 7 :=
  toWide (m := 4064) (a := 0) (b := 1) h (by decide +kernel)

theorem sevenWide (h : Fits G C 12 seven12) : Wide G C 7 :=
  toWide (m := 4048) (a := 0) (b := 2) h (by decide +kernel)

omit [DecidableEq V] in
theorem bookPlain (fit : Fits G C 10 book10) : Plain G C :=
  have simple : ∀ i : Fin 10, (∀ j : Fin 10, i.val ≠ j.val → arc book10 i j = true) ∨
      (∀ j : Fin 10, arc book10 i j = true → j.val = 0 ∨ j.val = 1) := by decide +kernel
  fit.elim fun f h v hv ↦
    match h.onto v hv with
    | ⟨i,hi,e⟩ =>
      have r := simple ⟨i,hi⟩
      r.imp (fun full z m ne ↦
          match h.onto z m with
          | ⟨j,hj,q⟩ =>
            have l : i ≠ j := fun t ↦ ne (e.symm.trans ((congrArg f t).trans q))
            by rw [← e,← q]; exact (h.edge _ hi _ hj).mpr (full ⟨j,hj⟩ l))
        (fun low ↦ ⟨f 0,f 1,fun z m adj ↦
          match h.onto z m with
          | ⟨j,hj,q⟩ =>
            have t := low ⟨j,hj⟩ ((h.edge _ hi _ hj).mp (by rw [e,q];exact adj))
            by rw [← q]; exact t.imp (congrArg f) (congrArg f)⟩)


theorem hubBase {a b : V} (pa : a ∈ D) (pb : b ∈ D) (ab : G.Adj a b)
    (others : ∀ z ∈ D, z ≠ a → z ≠ b → OnEdge G D z a b) :
    Two G D :=
  have s : ({a,b} : Finset V) ⊆ D := by grind
  have h : Canopy G D {a,b} :=
    ⟨.base ab,s,fun z m no ↦
      ⟨a,mem_insert_self ..,b,by simp,ab,others z m (by grind) (by grind)⟩⟩
  h.fill s (Subset.refl _)

structure Arm (G : SimpleGraph V) (C A : Finset V) : Prop where
  sub : A ⊆ C
  size : A.card = 5
  cost : 2 ≤ extra G A
  other : Two G (C \ A)

def part (n g m i a b : ℕ) : Prop :=
  i < n ∧ m.testBit i = true ∧ mass n m = 5 ∧
  (∀ j : Fin n, m.testBit j = true → j.val ≠ i → arc g i j = true) ∧
  a < n ∧ b < n ∧ m.testBit a = false ∧ m.testBit b = false ∧ arc g a b = true ∧
  ∀ x y : Fin n, m.testBit x = false → m.testBit y = false →
    x.val ≠ a → x.val ≠ b → (arc g x y = true ↔ y.val = a ∨ y.val = b)

set_option synthInstance.maxSize 512 in
instance decPart : Decidable (part n g m i a b) := by unfold part; infer_instance

theorem Labelled.arm (h : Labelled G C n g f) (ok : part n g m i a b) :
    Arm G C (pick n f m) := by
  let A := pick n f m
  obtain ⟨hi,bi,c,s,ha,hb,ba,bb,ab,rest⟩ := ok
  have p : f i ∈ A := (h.mem hi).mpr bi
  have sz : A.card = 5 := (h.massEq m).trans c
  have val : 2 ≤ extra G A :=
    have z : ∀ x ∈ A.erase (f i), G.Adj (f i) x := fun x hx ↦
      have q := mem_erase.mp hx
      match picked.mp q.2 with
      | ⟨j,hj,bj,eq⟩ =>
        have ne := fun e : j = i ↦ q.1 (eq.symm.trans (congrArg f e))
        eq ▸ (h.edge i hi _ hj).mpr (s ⟨j,hj⟩ bj ne)
    have e := spokes z
    have ne := card_erase_add_one p
    have card : (A.erase (f i)).card = 4 := by omega
    by rw [insert_erase p,card] at e; exact e
  have pa : f a ∈ C \ A := mem_sdiff.mpr ⟨h.inside a ha,
    fun t ↦ Bool.false_ne_true (ba.symm.trans ((h.mem ha).mp t))⟩
  have pb : f b ∈ C \ A := mem_sdiff.mpr ⟨h.inside b hb,
    fun t ↦ Bool.false_ne_true (bb.symm.trans ((h.mem hb).mp t))⟩
  refine ⟨h.sub m,sz,val,hubBase pa pb ((h.edge _ ha _ hb).mpr ab) ?_⟩
  intro x px na nb y py
  obtain ⟨i',hi',rfl⟩ := h.onto x (mem_sdiff.mp px).1
  obtain ⟨j',hj',rfl⟩ := h.onto y (mem_sdiff.mp py).1
  have out : ∀ k, k < n → f k ∈ C \ A → m.testBit k = false := fun k hk pk ↦
    Bool.eq_false_iff.mpr (fun e ↦ (mem_sdiff.mp pk).2 ((h.mem hk).mpr e))
  have ord := rest ⟨_,hi'⟩ ⟨_,hj'⟩ (out _ hi' px) (out _ hj' py)
      (fun e ↦ na (congrArg f e)) (fun e ↦ nb (congrArg f e))
  exact (h.edge _ hi' _ hj').trans (ord.trans (or_congr
    ⟨congrArg f,h.inj _ hj' _ ha⟩ ⟨congrArg f,h.inj _ hj' _ hb⟩))

theorem twoArms (caseQ : Fits G C 12 twin12) :
    ∃ A B, Arm G C A ∧ Arm G C B ∧ ∀ x ∈ A, ∀ y ∈ B, x ≠ y ∧ ¬G.Adj x y :=
  caseQ.elim fun f h ↦
    have p₁ : part 12 twin12 468 2 0 3 := by decide +kernel
    have p₂ : part 12 twin12 3624 3 0 2 := by decide +kernel
    have e : ∀ i j : Fin 12, Nat.testBit 468 i → Nat.testBit 3624 j →
        i.val ≠ j.val ∧ ¬arc twin12 i j = true := by decide +kernel
    ⟨_,_,h.arm p₁,h.arm p₂,fun x hx y hy ↦
      match picked.mp hx,picked.mp hy with
      | ⟨i,hi,t,eq⟩,⟨j,hj,z,q⟩ =>
        have p := e ⟨_,hi⟩ ⟨_,hj⟩ t z
        ⟨fun a ↦ p.1 (h.inj _ hi _ hj (eq.trans (a.trans q.symm))),
          fun a ↦ p.2 ((h.edge _ hi _ hj).mp (by rw [eq,q];exact a))⟩⟩

theorem untouchedArm (caseQ : Fits G C 12 twin12) {x y : V} (adj : G.Adj x y) :
    ∃ A, Arm G C A ∧ x ∉ A ∧ y ∉ A :=
  match twoArms caseQ with
  | ⟨A,B,hA,hB,apart⟩ =>
    have neither : ∀ z ∈ A, z ∉ B := fun z p q ↦ (apart z p z q).1 rfl
    if p : x ∈ A then ⟨B,hB,neither x p,fun q ↦ (apart x p y q).2 adj⟩
    else if q : y ∈ A then ⟨B,hB,fun s ↦ (apart y q x s).2 adj.symm,neither y q⟩
    else ⟨A,hA,p,q⟩

end Slow39.Local
