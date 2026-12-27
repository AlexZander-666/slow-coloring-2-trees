import Slow39.Reach

/-! # Undoing the removal of one group. -/
namespace Slow39
open Finset
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V}
  {U H C D T A X L : Finset V} {a b c d v w x y z : V} {k : ℕ}

/-- Exactly a new vertex on ab, and a set T of current leaves on va or vb. -/
structure Attached (G : SimpleGraph V) (C D T : Finset V) (v a b : V) : Prop where
  inc : C ⊆ D
  left : a ∈ C
  right : b ∈ C
  edge : G.Adj a b
  nv : v ∉ C
  vt : v ∉ T
  dif : D \ C = insert v T
  head : OnEdge G C v a b
  leaf : ∀ t ∈ T, OnEdge G D t v a ∨ OnEdge G D t v b

theorem Canopy.recover (h : Canopy G U H) (r : Tip G H v a b)
    (s : D ⊆ U) (keep : tuft G U H v ⊆ D) (ha : a ∈ D) (hb : b ∈ D) :
    Attached G (D \ tuft G U H v) D (tipsAt G U H v) v a b :=
  have p : v ∈ H := r.vin
  have na := r.va.ne.symm
  have nb := r.vb.ne.symm
  have q := r.left
  have f := r.right
  have t : v ∈ tuft G U H v := mem_insert_self ..
  ⟨sdiff_subset,by grind [mem_tuft],by grind [mem_tuft],r.edge,
   fun m ↦ (mem_sdiff.mp m).2 t,fun m ↦ (mem_tips.mp m).1.2 p,
   show D \ (D \ tuft G U H v) = tuft G U H v from Finset.ext fun _ ↦ by grind,
   fun x hx ↦
     if i : x ∈ H then r.nb x i
     else
       have g := mem_sdiff.mp hx
       ⟨fun z ↦ (g.2 (mem_tuft.mpr (.inr ⟨⟨s g.1,i⟩,z⟩))).elim,
        fun z ↦ (i (z.elim (fun e ↦ e.symm ▸ q) (fun e ↦ e.symm ▸ f))).elim⟩,
   fun x hx ↦ (h.endpoints r hx).imp
     (fun m _ k ↦ m _ (s k)) (fun m _ k ↦ m _ (s k))⟩

theorem Ends.restore (e : Ends G U H v w a b c d) :
    Attached G (U \ tuft G U H v) U (tipsAt G U H v) v a b :=
  e.frame.recover e.first (Subset.refl _) e.sub (e.frame.inc e.first.left)
    (e.frame.inc e.first.right)

theorem Ends.restoreOther (e : Ends G U H v w a b c d) :
    Attached G ((U \ tuft G U H v) \ tuft G U H w)
      (U \ tuft G U H v) (tipsAt G U H w) w c d :=
  have p := e.apart
  have q₁ := e.last.vb.symm
  have q₂ := e.last.va.symm
  have m := e.last.left
  have l := e.last.right
  have s := e.frame.inc
  e.frame.recover e.last sdiff_subset e.secondSub
    (by grind [mem_tuft]) (by grind [mem_tuft])

theorem Attached.pieces (h : Attached G C D T v a b) :
    insert v T ⊆ D := h.dif ▸ sdiff_subset

theorem Attached.vin (h : Attached G C D T v a b) : v ∈ D :=
  h.pieces (mem_insert_self ..)

theorem Attached.aux (h : Attached G C D T v a b) (m : z ∈ T) : z ∈ D ∧ z ∉ C :=
  mem_sdiff.mp (h.dif.symm ▸ (mem_insert_of_mem m : z ∈ insert v T))

theorem Attached.sizes (h : Attached G C D T v a b) :
    D.card = C.card + T.card + 1 := by
  have m := card_sdiff_add_card_eq_card h.inc
  rw [h.dif,card_insert_of_notMem h.vt] at m
  omega

theorem Attached.va (h : Attached G C D T v a b) : G.Adj v a :=
  (h.head _ h.left).mpr (.inl rfl)
theorem Attached.vb (h : Attached G C D T v a b) : G.Adj v b :=
  (h.head _ h.right).mpr (.inr rfl)

theorem Attached.strong (h : Attached G C D T v a b) (m : z ∈ T) : G.Adj v z :=
  (h.leaf z m).elim (fun e ↦ ((e v h.vin).mpr (.inl rfl)).symm)
    (fun e ↦ ((e v h.vin).mpr (.inl rfl)).symm)

theorem Attached.built (h : Attached G C D T v a b) (two : Two G C) : Two G D :=
  have grow := two.grow h.left h.right h.edge h.nv h.head
  have inc : insert v C ⊆ D := insert_subset h.vin h.inc
  have ha : a ∈ insert v C := mem_insert_of_mem h.left
  have hb : b ∈ insert v C := mem_insert_of_mem h.right
  have co : Canopy G D (insert v C) :=
    ⟨grow,inc,fun x hx n ↦
      have t : x ∈ insert v T := h.dif ▸ mem_sdiff.mpr
        ⟨hx,fun g ↦ n (mem_insert_of_mem g)⟩
      have p := (mem_insert.mp t).resolve_left (fun e ↦ n (e.symm ▸ mem_insert_self ..))
      (h.leaf _ p).elim (fun l ↦ ⟨v,mem_insert_self ..,a,ha,h.va,l⟩)
        (fun l ↦ ⟨v,mem_insert_self ..,b,hb,h.vb,l⟩)⟩
  co.fill inc (Subset.refl D)

theorem Attached.avoid (h : Attached G C D T v a b) (s : A ⊆ C)
    (ha : a ∉ A) (hb : b ∉ A) : Attached G (C \ A) (D \ A) T v a b :=
  ⟨sdiff_subset_sdiff h.inc (Subset.refl _),mem_sdiff.mpr ⟨h.left,ha⟩,
   mem_sdiff.mpr ⟨h.right,hb⟩,h.edge,fun m ↦ h.nv (mem_sdiff.mp m).1,h.vt,
   (show (D \ A) \ (C \ A) = D \ C from Finset.ext fun _ ↦ by grind).trans h.dif,
   fun _ p ↦ h.head _ (mem_sdiff.mp p).1,
   fun x hx ↦ (h.leaf x hx).imp (fun k _ l ↦ k _ (mem_sdiff.mp l).1)
     (fun k _ l ↦ k _ (mem_sdiff.mp l).1)⟩


theorem Attached.fixed (h : Attached G C D T v a b) (xc : x ∈ C)
    (xa : x ≠ a) (xb : x ≠ b) (on : OnEdge G C x c d) (mc : c ∈ C) (md : d ∈ C) :
    OnEdge G D x c d :=
  fun z p ↦
    if t : z ∈ C then on z t
    else
      have m : z ∈ insert v T := h.dif ▸ mem_sdiff.mpr ⟨p,t⟩
      have xv := fun e : x = v ↦ h.nv (e ▸ xc)
      ⟨fun e ↦ False.elim <|
        (mem_insert.mp m).elim
          (fun q ↦ ((h.head _ xc).mp (q ▸ e.symm)).elim xa xb)
          (fun l ↦ (h.leaf z l).elim
            (fun r ↦ ((r _ (h.inc xc)).mp e.symm).elim xv xa)
            (fun r ↦ ((r _ (h.inc xc)).mp e.symm).elim xv xb)),
       fun l ↦ (t (l.elim (fun q ↦ q.symm ▸ mc) (fun q ↦ q.symm ▸ md))).elim⟩

theorem eraseOne (h : ¬(a ∈ L ∧ b ∈ L)) :
    ∃ A ⊆ L, a ∉ A ∧ b ∉ A ∧ L.card ≤ A.card + 1 :=
  if p : a ∈ L then
    ⟨L.erase a,erase_subset ..,notMem_erase _ _,
     fun t ↦ h ⟨p,(mem_erase.mp t).2⟩,(card_erase_add_one p).ge⟩
  else if q : b ∈ L then
    ⟨L.erase b,erase_subset ..,fun t ↦ p (mem_erase.mp t).2,
      notMem_erase _ _,(card_erase_add_one q).ge⟩
  else ⟨L,Subset.refl _,p,q,Nat.le_succ _⟩

theorem Attached.retains (h : Attached G C D T v a b) (w : Wide G C k)
    {l : ℕ} (enough : l+1 ≤ k) : Wide G D l :=
  match w with
  | ⟨c,hc,d,hd,e,L,sub,big,leaf⟩ =>
    have notBoth : ¬(a ∈ L ∧ b ∈ L) := fun z ↦
      have p := (leaf a z.1 b h.right).mp h.edge
      have bad := (leaf b z.2 b h.right).mpr p
      bad.ne rfl
    match eraseOne notBoth with
    | ⟨A,s,na,nb,lb⟩ =>
      wide_of (s.trans (sub.trans h.inc)) (h.inc hc) (h.inc hd) e (by omega)
        (fun x m ↦ h.fixed (sub (s m)) (fun r ↦ na (r ▸ m))
          (fun r ↦ nb (r ▸ m)) (leaf _ (s m)) hc hd)

/-- A book has only universal vertices and vertices of degree at most two. -/
def Plain (G : SimpleGraph V) (S : Finset V) : Prop :=
  ∀ v ∈ S, (∀ y ∈ S, v ≠ y → G.Adj v y) ∨
    ∃ c d, ∀ y ∈ S, G.Adj v y → y = c ∨ y = d

theorem Attached.nonPlain (h : Attached G C D T v a b) (sz : 3 ≤ C.card)
    (tips : T.Nonempty) : ¬Plain G D :=
  fun p ↦ (p v h.vin).elim
    (fun full ↦
      have sub : C ⊆ {a,b} := fun x hx ↦
        mem_insert.mpr (((h.head _ hx).mp (full _ (h.inc hx)
          (fun t ↦ h.nv (t.symm ▸ hx)))).imp_right mem_singleton.mpr)
      have q := (card_le_card sub).trans_eq (card_pair h.edge.ne)
      by omega)
    (fun ⟨c,d,m⟩ ↦ tips.elim fun t ht ↦
      have ns := h.aux ht
      have na : t ≠ a := fun e ↦ ns.2 (e.symm ▸ h.left)
      have nb : t ≠ b := fun e ↦ ns.2 (e.symm ▸ h.right)
      have ab := h.edge.ne
      have eq₁ := m a (h.inc h.left) h.va
      have eq₂ := m b (h.inc h.right) h.vb
      have eq₃ := m t ns.1 (h.strong ht)
      by grind)

end Slow39
