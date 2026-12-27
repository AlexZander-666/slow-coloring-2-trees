import Slow39.Connected

/-! # Removable tips, proved directly from the construction order -/

namespace Slow39
open Finset
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V}
  {U S X H : Finset V} {v w x y a b c d : V}

def OnEdge (G : SimpleGraph V) (U : Finset V) (v a b : V) : Prop :=
  ∀ z ∈ U, G.Adj v z ↔ z = a ∨ z = b

structure Tip (G : SimpleGraph V) (S : Finset V) (v a b : V) : Prop where
  vin : v ∈ S
  left : a ∈ S
  right : b ∈ S
  edge : G.Adj a b
  nb : OnEdge G S v a b
  drop : Two G (S.erase v)

theorem Tip.va (h : Tip G S v a b) : G.Adj v a := (h.nb _ h.left).mpr (.inl rfl)
theorem Tip.vb (h : Tip G S v a b) : G.Adj v b := (h.nb _ h.right).mpr (.inr rfl)

theorem newTip (h : Two G S) (ha : a ∈ S) (hb : b ∈ S) (e : G.Adj a b)
    (nv : v ∉ S) (nb : OnEdge G S v a b) : Tip G (insert v S) v a b :=
  have va : v ≠ a := fun k ↦ nv (k.symm ▸ ha)
  have vb : v ≠ b := fun k ↦ nv (k.symm ▸ hb)
  have up : OnEdge G (insert v S) v a b := fun z hz ↦
    (mem_insert.mp hz).elim
      (fun eq ↦ by simp [eq,va,vb]) (nb z)
  ⟨mem_insert_self ..,mem_insert_of_mem ha,mem_insert_of_mem hb,e,up,
    (erase_insert nv).symm ▸ h⟩

theorem Two.size (h : Two G U) : 2 ≤ U.card :=
  Two.rec (motive := fun X _ ↦ 2 ≤ X.card)
    (fun e ↦ (card_pair e.ne).ge)
    (fun _ _ _ _ hv _ hi ↦ hi.trans ((Nat.le_succ _).trans_eq
      (card_insert_of_notMem hv).symm)) h

theorem triangleTip (ab : G.Adj a b) (av : G.Adj a v) (bv : G.Adj b v) :
    Tip G {a,b,v} a b v :=
  have na : a ∉ ({b,v} : Finset V) := by simp [ab.ne,av.ne]
  newTip (.base bv) (mem_insert_self ..) (by simp) bv na
    (fun z hz ↦ by grind)


theorem Tip.still (h : Tip G S w c d) (ha : a ∈ S) (hb : b ∈ S)
    (e : G.Adj a b) (nv : v ∉ S) (nb : OnEdge G S v a b)
    (no : ¬G.Adj v w) : Tip G (insert v S) w c d :=
  have na := fun k : w = a ↦ no ((nb w h.vin).mpr (.inl k))
  have nb' := fun k : w = b ↦ no ((nb w h.vin).mpr (.inr k))
  have nvw : v ≠ w := fun z ↦ nv (z.symm ▸ h.vin)
  have ec : v ≠ c := fun z ↦ nv (z.symm ▸ h.left)
  have ed : v ≠ d := fun z ↦ nv (z.symm ▸ h.right)
  have swap : (insert v S).erase w = insert v (S.erase w) :=
    Finset.ext fun _ ↦ by grind
  have r : OnEdge G (insert v S) w c d := fun z hz ↦
    (mem_insert.mp hz).elim
      (fun t ↦ by simp [t,ec,ed,show ¬G.Adj w v from fun l ↦ no l.symm]) (h.nb z)
  ⟨mem_insert_of_mem h.vin,mem_insert_of_mem h.left,mem_insert_of_mem h.right,
    h.edge,r,swap.symm ▸ h.drop.grow (mem_erase.mpr ⟨Ne.symm na,ha⟩)
      (mem_erase.mpr ⟨Ne.symm nb',hb⟩) e (fun k ↦ nv (mem_erase.mp k).2)
      (fun z hz ↦ nb z (mem_erase.mp hz).2)⟩

def Pair (G : SimpleGraph V) (S : Finset V) : Prop :=
  ∃ v a b w c d, Tip G S v a b ∧ Tip G S w c d ∧ v ≠ w ∧
    ¬ G.Adj v w ∧ Two G ((S.erase v).erase w)

theorem Pair.away (h : Pair G S) (e : G.Adj x y) :
    ∃ v a b, Tip G S v a b ∧ v ≠ x ∧ v ≠ y :=
  match h with
  | ⟨v,a,b,w,c,d,t,q,n,no,_⟩ =>
    if ok : v ≠ x ∧ v ≠ y then ⟨v,a,b,t,ok⟩
    else ⟨w,c,d,q,by grind [e.symm]⟩

theorem triangleAway (av : G.Adj a v) (bv : G.Adj b v) (ab : G.Adj a b)
    (_e : G.Adj x y) : ∃ w c d, Tip G {v,a,b} w c d ∧ w ≠ x ∧ w ≠ y :=
  if ok : v ≠ x ∧ v ≠ y then
    ⟨v,a,b,triangleTip av.symm bv.symm ab,ok⟩
  else if ok' : a ≠ x ∧ a ≠ y then
    have s : ({v,a,b} : Finset V) = {a,v,b} := Finset.ext fun _ ↦ by grind
    ⟨a,v,b,s.symm ▸ triangleTip av ab bv.symm,ok'⟩
  else
    have s : ({v,a,b} : Finset V) = {b,v,a} := Finset.ext fun _ ↦ by grind
    ⟨b,v,a,s.symm ▸ triangleTip bv ab.symm av.symm,by grind [ab.ne,av.ne,bv.ne]⟩


theorem makePair (h : Two G S) (ha : a ∈ S) (hb : b ∈ S) (e : G.Adj a b)
    (nv : v ∉ S) (nb : OnEdge G S v a b)
    (k : ∃ w c d, Tip G S w c d ∧ w ≠ a ∧ w ≠ b) :
    Pair G (insert v S) :=
  match k with
  | ⟨w,c,d,q,n₁,n₂⟩ =>
    have no : ¬G.Adj v w := fun l ↦ ((nb _ q.vin).mp l).elim n₁ n₂
    have neq : v ≠ w := fun t ↦ nv (t.symm ▸ q.vin)
    ⟨v,a,b,w,c,d,newTip h ha hb e nv nb,q.still ha hb e nv nb no,neq,no,
      by simpa only [erase_insert nv] using q.drop⟩

theorem Two.away (h : Two G S) (nn : 3 ≤ S.card) (e : G.Adj x y) :
    ∃ w c d, Tip G S w c d ∧ w ≠ x ∧ w ≠ y :=
  Two.rec (motive := fun U _ ↦ 3 ≤ U.card → ∀ a b, G.Adj a b →
    ∃ w c d, Tip G U w c d ∧ w ≠ a ∧ w ≠ b)
    (fun ab k ↦ (Nat.not_succ_le_self 2 (k.trans_eq (card_pair ab.ne))).elim)
    (fun {U a b v} old ha hb ab nv nb ih _ _ _ edge ↦
      if small : U.card ≤ 2 then
        have sub : ({a,b} : Finset V) ⊆ U := by grind
        have eq : U = {a,b} := (eq_of_subset_of_card_le sub
          (small.trans_eq (card_pair ab.ne).symm)).symm
        have av := ((nb _ ha).mpr (.inl rfl)).symm
        have bv := ((nb _ hb).mpr (.inr rfl)).symm
        eq.symm ▸ triangleAway av bv ab edge
      else
        (makePair old ha hb ab nv nb (ih (by omega) a b ab)).away edge) h nn x y e

theorem Two.pair (h : Two G S) (nn : 4 ≤ S.card) : Pair G S :=
  match h with
  | .base ab =>
    have k := card_pair ab.ne
    False.elim (by omega)
  | .grow old ha hb ab nv nb =>
    have sz := card_insert_of_notMem nv
    makePair old ha hb ab nv nb (old.away (by omega) ab)

