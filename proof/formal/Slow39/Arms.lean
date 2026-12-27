import Slow39.Prune

namespace Slow39
open Finset
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V}
  {U H S X L : Finset V} {v w a b c d x y : V} {u : ℕ}

omit [DecidableEq V] in
theorem OnEdge.swap (e : OnEdge G U x a b) : OnEdge G U x b a :=
  fun z hz ↦ (e z hz).trans or_comm

open Classical in
noncomputable def group (G : SimpleGraph V) (U H : Finset V) (a b : V) :=
  (U \ H).filter fun x ↦ a ∈ H ∧ b ∈ H ∧ G.Adj a b ∧ OnEdge G U x a b

open Classical in
theorem mem_group : x ∈ group G U H a b ↔
    x ∈ U \ H ∧ a ∈ H ∧ b ∈ H ∧ G.Adj a b ∧ OnEdge G U x a b :=
  mem_filter

theorem group_small (hu : 0 < u) (h : Canopy G U H) (no : ¬ Wide G U u)
    (a b : V) : (group G U H a b).card ≤ u-1 :=
  if k : u ≤ (group G U H a b).card then
    False.elim ((card_pos.mp (hu.trans_le k)).elim fun _ m ↦
      have d := (mem_group.mp m).2
      no (wide_of (fun _ p ↦ (mem_sdiff.mp (mem_group.mp p).1).1)
        (h.inc d.1) (h.inc d.2.1) d.2.2.1 k (fun _ p ↦ (mem_group.mp p).2.2.2.2)))
  else by omega

theorem threeCover (h : Canopy G U H) (t : H ⊆ {a,b,c}) :
    U \ H ⊆ (group G U H a b ∪ group G U H a c) ∪ group G U H b c :=
  fun x k ↦
    have hx := mem_sdiff.mp k
    match h.hung _ hx.1 hx.2 with
    | ⟨y,hy,z,hz,e,nb⟩ =>
      have rev := nb.swap
      have p := t hy
      have q := t hz
      have f := e.symm
      have n := e.ne
      by grind [mem_group]


theorem frameSize (h : Canopy G U H) (hu : 4 ≤ u) (n : U.card = tri u+3)
    (no : ¬ Wide G U u) : 4 ≤ H.card :=
  have ex : ∀ a b c : V, H ⊆ {a,b,c} → 4 ≤ H.card := fun a b c hc ↦
    have k := card_le_card (threeCover h hc)
    have f := group_small (show 0 < u from by omega) h no
    have k₁ := card_union_le (group G U H a b) (group G U H a c)
    have k₂ := card_union_le (group G U H a b ∪ group G U H a c) (group G U H b c)
    have g := card_sdiff_add_card_eq_card h.inc
    have z := trianglePigeonhole hu
    have s := f a b
    have t := f a c
    have w := f b c
    by omega
  have sz := h.core.size
  if g : H.card = 2 then
    match card_eq_two.mp g with
    | ⟨a,b,_,e⟩ => ex a b b (by grind)
  else if w : H.card = 3 then
    match card_eq_three.mp w with
    | ⟨a,b,c,_,_,_,e⟩ => ex a b c e.subset
  else by omega

theorem splitTips (h : Canopy G U H) (t : Tip G H v a b) :
    tipsAt G U H v ⊆ group G U H v a ∪ group G U H v b :=
  fun _ k ↦
    have l := mem_sdiff.mpr (mem_tips.mp k).1
    mem_union.mpr ((h.endpoints t k).imp
      (fun p ↦ mem_group.mpr ⟨l,t.vin,t.left,t.va,p⟩)
      (fun p ↦ mem_group.mpr ⟨l,t.vin,t.right,t.vb,p⟩))

theorem chooseSide (h : Canopy G U H) (t : Tip G H v a b) :
    ∃ z, (z = a ∨ z = b) ∧
      ((tipsAt G U H v).card+1)/2 ≤ (group G U H v z).card :=
  have r := card_le_card (splitTips h t)
  have c := card_union_le (group G U H v a) (group G U H v b)
  if l : (group G U H v a).card ≤ (group G U H v b).card then
    ⟨b,.inr rfl,by omega⟩
  else ⟨a,.inl rfl,by omega⟩

theorem tipUpper (hu : 0 < u) (h : Canopy G U H) (no : ¬ Wide G U u)
    (t : Tip G H v a b) : (tipsAt G U H v).card + 2 ≤ 2*u :=
  (chooseSide h t).elim fun z k ↦
    have q := group_small hu h no v z
    by omega


structure Ends (G : SimpleGraph V) (U H : Finset V) (v w a b c d : V) : Prop where
  frame : Canopy G U H
  first : Tip G H v a b
  last : Tip G H w c d
  sep : v ≠ w
  apart : ¬G.Adj v w
  both : Two G ((H.erase v).erase w)
  live : (tipsAt G U H v).Nonempty
  other : (tipsAt G U H w).Nonempty

theorem Ends.flip (e : Ends G U H v w a b c d) : Ends G U H w v c d a b :=
  have sw : (H.erase v).erase w = (H.erase w).erase v := Finset.ext fun _ ↦ by grind
  ⟨e.frame,e.last,e.first,e.sep.symm,fun f ↦ e.apart f.symm,
    sw ▸ e.both,e.other,e.live⟩

theorem Ends.vin (e : Ends G U H v w a b c d) : v ∈ U := e.frame.inc e.first.vin

theorem Ends.sub (e : Ends G U H v w a b c d) : tuft G U H v ⊆ U :=
  e.frame.tuftSub e.first.vin

theorem Ends.dis (e : Ends G U H v w a b c d) :
    Disjoint (tuft G U H v) (tuft G U H w) :=
  e.frame.indep e.first.vin e.last.vin e.sep e.apart

theorem Ends.rest (e : Ends G U H v w a b c d) :
    Two G (U \ tuft G U H v) :=
  (e.frame.cut e.first).fill (e.frame.cut e.first).inc (Subset.refl _)

theorem Ends.remain (e : Ends G U H v w a b c d) :
    Two G ((U \ tuft G U H v) \ tuft G U H w) :=
  (e.frame.cut₂ e.both).fill (e.frame.cut₂ e.both).inc (Subset.refl _)

theorem Ends.secondSub (e : Ends G U H v w a b c d) :
    tuft G U H w ⊆ U \ tuft G U H v :=
  fun _ z ↦ mem_sdiff.mpr ⟨e.flip.sub z,disjoint_left.mp e.dis.symm z⟩

theorem Ends.minus (e : Ends G U H v w a b c d) :
    (U \ tuft G U H v).card + (tipsAt G U H v).card + 1 = U.card :=
  have p := card_sdiff_add_card_eq_card e.sub
  have q := tuftSize G U e.first.vin
  by omega

theorem Ends.subBoth (e : Ends G U H v w a b c d) :
    ((U \ tuft G U H v) \ tuft G U H w).card + (tipsAt G U H v).card +
        (tipsAt G U H w).card + 2 = U.card :=
  have l := card_sdiff_add_card_eq_card e.secondSub
  have m := tuftSize G U e.last.vin
  have n := e.minus
  by omega

theorem makeEnds (h : Two G U) (hu : 4 ≤ u) (n : U.card = tri u+3)
    (no : ¬Wide G U u) :
    ∃ H v w a b c d, Ends G U H v w a b c d ∧
      (tipsAt G U H v).card ≤ (tipsAt G U H w).card :=
  match h.frame with
  | ⟨H,base,full⟩ =>
    match base.core.pair (frameSize base hu n no) with
    | ⟨v,a,b,w,c,d,t,z,f,l,k⟩ =>
      have e : Ends G U H v w a b c d :=
        ⟨base,t,z,f,l,k,full _ _ _ t,full _ _ _ z⟩
      (le_total (tipsAt G U H v).card (tipsAt G U H w).card).elim
        (fun p ↦ ⟨H,v,w,a,b,c,d,e,p⟩) (fun p ↦ ⟨H,w,v,c,d,a,b,e.flip,p⟩)

end Slow39

