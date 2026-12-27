import Slow39.Masks

/-! # A positive game certificate. The branch on an edge covers every independent
response, whether maximal or not. The original game definition is unchanged. -/
namespace Slow39.Local
open Finset
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V} {U S M I : Finset V}
  {n g i j a b m u k : ℕ} {f : ℕ → V} {x y : V}

def GoodReplies (G : SimpleGraph V) (S M : Finset V) (k : ℕ) : Prop :=
  ∀ I, Legal G M I → k ≤ M.card - I.card + extra G (S \ I)

theorem closeAnswers (h : k ≤ extra G (S \ M)) : GoodReplies G S M k :=
  fun _ l ↦ h.trans ((extra_mono G (sdiff_subset_sdiff (Subset.refl S) l.2.1)).trans
    (Nat.le_add_left _ _))

theorem oneLess (hx : x ∈ M) (n : x ∉ I) (l : Legal G M I)
    (p : GoodReplies G S (M.erase x) (k-1)) :
    k ≤ M.card - I.card + extra G (S \ I) :=
  have sm : I ⊆ M.erase x := fun _ t ↦
    mem_erase.mpr ⟨fun e ↦ n (e ▸ t),l.2.1 t⟩
  have q := p I ⟨l.1,sm,l.2.2⟩
  have q₁ := card_le_card sm
  have q₂ := card_erase_add_one hx
  by omega

theorem divideAnswers (hx : x ∈ M) (hy : y ∈ M) (e : G.Adj x y)
    (p : GoodReplies G S (M.erase x) (k-1))
    (q : GoodReplies G S (M.erase y) (k-1)) : GoodReplies G S M k :=
  fun I l ↦ if t : x ∈ I then
    oneLess hy (fun ty ↦ l.2.2 x t y ty e) l q
  else oneLess hx t l p

def incl (n w i : ℕ) : Bool := decide (i < n) && w.testBit i
def pair (n g w i j : ℕ) : Bool := incl n w i && incl n w j && arc g i j

theorem Labelled.included (h : Labelled G U n g f) (t : incl n u i = true) :
    i < n ∧ f i ∈ pick n f u :=
  have t₁ := Bool.and_eq_true_iff.mp t
  have lt := of_decide_eq_true t₁.1
  ⟨lt,(h.mem lt).mpr t₁.2⟩

theorem Labelled.paired (h : Labelled G U n g f) (t : pair n g u i j = true) :
    i < n ∧ j < n ∧ f i ∈ pick n f u ∧ f j ∈ pick n f u ∧ G.Adj (f i) (f j) :=
  have q := Bool.and_eq_true_iff.mp t
  have r := Bool.and_eq_true_iff.mp q.1
  have a := h.included r.1
  have b := h.included r.2
  ⟨a.1,b.1,a.2,b.2,(h.edge _ a.1 _ b.1).mpr q.2⟩

theorem twoCredit (hx : x ∈ S) (hy : y ∈ S) (e : G.Adj x y) : 1 ≤ extra G S :=
  have p := (pairFan (L := ∅) e (by simp) (by simp)).lower
  have c : ({x,y} : Finset V).card = 2 := card_pair e.ne
  have r : bonus 2 0 = 1 := by decide
  have q : 1 ≤ extra G {x,y} := by simpa [c,r] using p
  q.trans (extra_mono _ (by grind))

theorem threeCredit {z : V} (hx : x ∈ S) (hy : y ∈ S) (hz : z ∈ S)
    (e : G.Adj x y) (a : G.Adj x z) (b : G.Adj y z) : 3 ≤ extra G S :=
  have p := (pairFan (L := {z}) e (by simpa using a) (by simpa using b)).lower
  have c : ({x,y} : Finset V).card = 2 := card_pair e.ne
  have r : bonus 2 1 = 3 := by decide
  have q : 3 ≤ extra G ({x,y} ∪ {z}) := by rw [c, card_singleton,r] at p; exact p
  q.trans (extra_mono _ (by grind))

/-- The Boolean index is true between a mark and the selection of a reply. -/
inductive Cert : Bool → Type where
 | z {b : Bool} : Cert b
 | e (i j : ℕ) : Cert false
 | t (i j l : ℕ) : Cert false
 | p (w a : ℕ) (c d : Cert false) : Cert false
 | h (w i : ℕ) (c : Cert true) : Cert false
 | b (i j : ℕ) (c d : Cert true) : Cert true
 | r (c : Cert false) : Cert true

def Cert.chk (n g : ℕ) : {mode : Bool} → Cert mode → ℕ → ℕ → ℕ → Bool
  | _, .z, _, _, k => decide (k = 0)
  | _, .e i j, u, _, k => decide (k ≤ 1) && pair n g u i j
  | _, .t i j l, u, _, k =>
    decide (k ≤ 3) && pair n g u i j && incl n u l && arc g i l && arc g j l
  | _, .p w a c d, u, _, k => c.chk n g (w &&& u) 0 a && d.chk n g (minus u w) 0 (k-a)
  | _, .h w i c, u, _, k => incl n (w &&& u) i && c.chk n g u (w &&& u) k
  | _, .b i j c d, u, m, k =>
    pair n g m i j && c.chk n g u (minus m (2^i)) (k-1) && d.chk n g u (minus m (2^j)) (k-1)
  | _, .r c, u, m, k => c.chk n g (minus u m) 0 k

def Meaning (G : SimpleGraph V) (S M : Finset V) (k : ℕ) : Bool → Prop
  | false => k ≤ extra G S
  | true => GoodReplies G S M k

theorem Cert.sound (h : Labelled G U n g f) {mode : Bool} (c : Cert mode)
    (u m k : ℕ) (ok : c.chk n g u m k = true) :
    Meaning G (pick n f u) (pick n f m) k mode := by
  induction c generalizing u m k with
  | @z b =>
    have sk : k = 0 := of_decide_eq_true ok
    subst k
    cases b
    · exact Nat.zero_le _
    · exact fun _ _ ↦ Nat.zero_le _
  | e i j =>
    obtain ⟨l,t⟩ := Bool.and_eq_true_iff.mp ok
    obtain ⟨_,_,a,b,e⟩ := h.paired t
    exact (of_decide_eq_true l : k ≤ 1).trans (twoCredit a b e)
  | t i j l =>
    simp only [chk,Bool.and_eq_true_iff,decide_eq_true_eq] at ok
    obtain ⟨⟨⟨⟨sz,t⟩,q⟩,e₁⟩,e₂⟩ := ok
    obtain ⟨p,r,a,b,e⟩ := h.paired t
    obtain ⟨s,z⟩ := h.included q
    exact sz.trans (threeCredit a b z e ((h.edge _ p _ s).mpr e₁) ((h.edge _ r _ s).mpr e₂))
  | p w a c d ih jh =>
    obtain ⟨l,r⟩ := Bool.and_eq_true_iff.mp ok
    have le : a ≤ extra G (pick n f (w &&& u)) := ih _ _ _ l
    have ri : k-a ≤ extra G (pick n f (minus u w)) := jh _ _ _ r
    rw [h.inter] at le
    rw [h.sdiff] at ri
    have bound := pack G (inter_subset_right (s₁ := pick n f w) (s₂ := pick n f u))
      (sdiff_subset (t := pick n f w)) (disjoint_left.mpr fun _ p q ↦
        (mem_sdiff.mp q).2 (mem_inter.mp p).1)
    change k ≤ extra G (pick n f u)
    omega
  | h w i c ih =>
    obtain ⟨l,r⟩ := Bool.and_eq_true_iff.mp ok
    exact push pick_subset ⟨_,(h.included l).2⟩ (ih _ _ _ r)
  | b i j c d ih jh =>
    obtain ⟨⟨p,q⟩,r⟩ := (Bool.and_eq_true_iff.trans (and_congr_left' Bool.and_eq_true_iff)).mp ok
    obtain ⟨hi,hj,x,y,e⟩ := h.paired p
    have l : GoodReplies G (pick n f u) (pick n f (minus m (2^i))) (k-1) := ih _ _ _ q
    have s : GoodReplies G (pick n f u) (pick n f (minus m (2^j))) (k-1) := jh _ _ _ r
    rw [h.drop hi] at l
    rw [h.drop hj] at s
    exact divideAnswers x y e l s
  | r c ih =>
    have l : k ≤ extra G (pick n f (minus u m)) := ih _ _ _ ok
    rw [h.sdiff] at l
    exact closeAnswers l

theorem verify (h : Fits G U n g) (c : Cert false) (ok : c.chk n g (2^n-1) 0 k = true) :
    k ≤ extra G U :=
  h.elim fun _ d ↦
    have p : k ≤ extra G (pick n _ (2^n-1)) := c.sound d _ _ _ ok
    d.all ▸ p

end Slow39.Local
