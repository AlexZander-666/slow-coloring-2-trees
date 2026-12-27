import Slow39.Perm

/-! # Only extensions of graphs not yet certified to have excess 9 are needed.
Each listed branch is justified by a relabelling or a direct proof of excess. -/
namespace Slow39.Local
open Finset
universe u
variable {V : Type u} [DecidableEq V] {G : SimpleGraph V}
  {U W Y : Finset V} {n g t p i j k b : ℕ}

def book10 := 4597491007106759961496207974654638731198635272962048000
def eight12 := 5054994820909475229477998714663953982769429202418176553116744286208
def seven12 := 8424991368182458715796664524439923309686313708521507300542566629376
def twin12 := 15164984462728425682587984019476633730854611139703100508478544805888

inductive Chain (G : SimpleGraph V) : Finset V → Finset V → Prop
  | refl {X} : Chain G X X
  | step {X Y a b v} (ha : a ∈ X) (hb : b ∈ X) (adj : G.Adj a b) (nv : v ∉ X)
      (nb : ∀ w ∈ X, G.Adj v w ↔ w = a ∨ w = b)
      (tail : Chain G (insert v X) Y) : Chain G X Y

theorem Chain.sub (s : Chain G U W) : U ⊆ W :=
  Chain.rec (motive := fun X Y _ ↦ X ⊆ Y) (fun {_} ↦ Subset.refl _) (fun _ _ _ _ _ _ ih ↦
    (subset_insert ..).trans ih) s

theorem Chain.join (s : Chain G U W) (t : Chain G W Y) : Chain G U Y :=
  Chain.rec (motive := fun X Z _ ↦ Chain G Z Y → Chain G X Y) (fun l ↦ l)
    (fun a b e v f _ ih l ↦ Chain.step a b e v f (ih l)) s t

theorem chainOfTwo (h : Two G U) : ∃ a b, G.Adj a b ∧ Chain G {a,b} U :=
  Two.rec (motive := fun X _ ↦ ∃ a b, G.Adj a b ∧ Chain G {a,b} X)
    (fun e ↦ ⟨_,_,e,.refl⟩)
    (fun _ a b e v f ih ↦ match ih with
      | ⟨x,y,l,j⟩ => ⟨x,y,l,j.join (.step a b e v f .refl)⟩) h

def LowTwelve (G : SimpleGraph V) (X : Finset V) : Prop :=
  Fits G X 12 eight12 ∨ Fits G X 12 seven12 ∨ Fits G X 12 twin12

structure Target (G : SimpleGraph V) (X : Finset V) : Prop where
  req : need (X.card-2) ≤ extra G X
  ten : X.card = 10 → 8 ≤ extra G X ∨ Fits G X 10 book10
  twelve : X.card = 12 → 9 ≤ extra G X ∨ LowTwelve G X

def Works (n g : ℕ) : Prop :=
  ∀ {A : Type u} [DecidableEq A] {F : SimpleGraph A} {X Z : Finset A},
    Fits F X n g → Chain F X Z → Z.card ≤ 13 → Target F Z

def Criteria (n g k : ℕ) : Prop :=
  need (n-2) ≤ k ∧ (n = 10 → 8 ≤ k ∨ g = book10) ∧
    (n = 12 → 9 ≤ k ∨ g = eight12 ∨ g = seven12 ∨ g = twin12)

instance decCriteria (n g k : ℕ) : Decidable (Criteria n g k) := by
  unfold Criteria
  infer_instance

theorem here (s : Fits G U n g) (q : k ≤ extra G U) (l : Criteria n g k) :
    Target G U :=
  have eq : U.card = n := s.elim fun _ h ↦ h.size
  ⟨by rw [eq]; exact l.1.trans q,
   fun t ↦ (l.2.1 (eq.symm.trans t)).imp (fun w ↦ w.trans q) fun h ↦
    by rw [← h,← eq.symm.trans t]; exact s,
   fun t ↦ (l.2.2 (eq.symm.trans t)).imp (fun w ↦ w.trans q) fun h ↦ by
     have b : n = 12 := eq.symm.trans t
     rw [b] at s
     unfold LowTwelve
     rcases h with a|a|a
     · exact .inl (a ▸ s)
     · exact .inr (.inl (a ▸ s))
     · exact .inr (.inr (a ▸ s))⟩

theorem high (c : Cert false) (ok : c.chk n g (2^n-1) 0 9 = true) : Works.{u} n g :=
  fun s path card ↦
    have l := (verify s c ok).trans (extra_mono _ path.sub)
    have small := need_mono (show _ - 2 ≤ 11 from Nat.sub_le_iff_le_add.mpr card)
    have top : need 11 = 9 := by decide
    ⟨small.trans (top.le.trans l),fun _ ↦ .inl (by omega),fun _ ↦ .inl l⟩

def Covered (n g bits : ℕ) : Prop :=
  ∀ i, i < n → ∀ j, j < i → bits.testBit (pos i j) = true →
    Works.{u} (n+1) (extend n g i j)

theorem emptyRow (n g : ℕ) : Covered.{u} n g 0 :=
  fun _ _ _ _ m ↦ by simp at m

theorem link (i j p t : ℕ) (next : Works.{u} (n+1) t)
    (size : n ≤ 20 ∧ j < 20) (eq : same (n+1) (extend n g i j) t p = true)
    (tail : Covered.{u} n g b) :
    Covered.{u} n g (2^pos i j ||| b) :=
  fun x hx y hy m ↦
    have two : pos i j = pos x y ∨ b.testBit (pos x y) = true := by
      simpa only [Nat.testBit_or,Nat.testBit_two_pow,Bool.or_eq_true,decide_eq_true_eq] using m
    fun f path card ↦ two.elim (fun e ↦ by
      unfold pos at e
      have a : i = x := by omega
      have b' : j = y := by omega
      subst x y
      exact next (relabel f eq) path card) (fun d ↦ tail x hx y hy d f path card)


theorem useRow (cov : Covered.{u} n g g) (fit : Fits G U n g)
    (sz : n ≤ 20) {a b v : V} (ha : a ∈ U) (hb : b ∈ U)
    (e : G.Adj a b) (nv : v ∉ U) (nb : ∀ w ∈ U, G.Adj v w ↔ w = a ∨ w = b)
    (path : Chain G (insert v U) W) (card : W.card ≤ 13) : Target G W :=
  fit.elim fun f h ↦
    match h.onto a ha,h.onto b hb with
    | ⟨i,hi,eq⟩,⟨j,hj,eq'⟩ =>
      have a' : G.Adj (f i) (f j) := by rw [eq,eq']; exact e
      have ne : i ≠ j := fun l ↦ a'.ne (congrArg f l)
      if p : j < i then
        have bits := (arc_small p) ▸ (h.edge _ hi _ hj).mp a'
        cov _ hi _ p bits ⟨_,h.add sz hi hj nv (by rw [eq,eq'];exact nb)⟩ path card
      else
        have r : i < j := by omega
        have bits := (arc_small r) ▸ (h.edge _ hj _ hi).mp a'.symm
        cov _ hj _ r bits ⟨_,h.add sz hj hi nv (by rw [eq,eq'];exact fun w t ↦ (nb w t).trans or_comm)⟩ path card

theorem row (k : ℕ) (c : Cert false)
    (ok : c.chk n g (2^n-1) 0 k = true)
    (size : n ≤ 20) (crit : Criteria n g k)
    (cov : Covered.{u} n g g) : Works.{u} n g :=
  fun fit path card ↦ by
    cases path with
    | refl => exact here fit (verify fit c ok) crit
    | step ha hb e nv nb tail => exact useRow cov fit size ha hb e nv nb tail card

theorem universal (h : Works.{u} 2 (2^20)) (G : SimpleGraph V) (X : Finset V)
    (s : Two G X) (sz : X.card ≤ 13) : Target G X :=
  match chainOfTwo s with
  | ⟨_,_,e,path⟩ => h (labelBase e) path sz

end Slow39.Local
