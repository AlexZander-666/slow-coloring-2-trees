import Slow39.Short
import Slow39.Shapes

/-! # The order-18 calculation and the unconditioned theorem -/
namespace Slow39
open Finset Local
universe u
variable {V : Type u} [DecidableEq V] {G : SimpleGraph V}
  {U H C D T : Finset V} {v w a b c d : V}

theorem Attached.recoverScore (h : Attached G C D T v a b) :
    extra G C + tau T.card ≤ extra G D :=
  have p := spokes (G := G) (L := T) (a := v) (fun _ m ↦ h.strong m)
  have sp := peelPack G h.inc
  by rw [h.dif] at sp; omega

theorem Attached.qScore (h : Attached G C D T v a b) (q : Fits G C 12 twin12)
    (k : T.card = 2 ∨ T.card = 5) : 9 + tau T.card ≤ extra G D :=
  have nc : C.card = 12 := q.elim fun _ l ↦ l.size
  match untouchedArm q h.edge with
  | ⟨A,f,na,nb⟩ =>
    have g := h.avoid f.sub na nb
    have y := g.built f.other
    have s := g.sizes
    have m := card_sdiff_add_card_eq_card f.sub
    have r := f.size
    have arm := f.cost
    have pe := peelPack G (f.sub.trans h.inc)
    k.elim (fun two ↦
      have cannot := g.nonPlain (by omega) (card_pos.mp (by omega))
      have e := (tenCase y (by omega)).resolve_right (fun b ↦ cannot (bookPlain b))
      have t : tau T.card = 1 := by rw [two];decide
      by omega) (fun five ↦
      have e := thirteen y (by omega)
      have t : tau T.card = 2 := by rw [five];decide
      by omega)

theorem Attached.score12 (h : Attached G C D T v a b) (old : Two G C) (s : C.card = 12)
    (k : T.card = 2 ∨ T.card = 5) :
    Wide G D 6 ∨ 9 + tau T.card ≤ extra G D :=
  (twelveCase old s).elim
    (fun p ↦ .inr ((Nat.add_le_add_right p _).trans h.recoverScore))
    (fun low ↦ low.elim (fun e ↦ .inl (h.retains (eightWide e) le_rfl))
      fun x ↦ x.elim (fun e ↦ .inl (h.retains (sevenWide e) le_rfl))
        (fun q ↦ .inr (h.qScore q k)))

theorem Ends.five (e : Ends G U H v w a b c d) (n : U.card = 18)
    (no : ¬Wide G U 5) (x : (tipsAt G U H v).card = 5) : 11 ≤ extra G U :=
  have m := e.minus
  have r := e.restore.score12 e.rest (by omega) (.inr x)
  r.elim (fun wide ↦
    have less : Wide G U 5 :=
      match wide with
      | ⟨s,hs,t,ht,edge,L,sub,k,on⟩ =>
        wide_of sub hs ht edge (by omega) on
    (no less).elim)
    fun paid ↦ by rw [x] at paid;exact paid

theorem Ends.twoTwo (e : Ends G U H v w a b c d) (n : U.card = 18)
    (no : ¬Wide G U 5) (x : (tipsAt G U H v).card = 2)
    (y : (tipsAt G U H w).card = 2) : 11 ≤ extra G U :=
  have m := e.subBoth
  have l := e.restoreOther.score12 e.remain (by omega) (.inl y)
  l.elim (fun w ↦ (no (e.restore.retains w le_rfl)).elim) fun paid ↦
    have one : tau (tipsAt G U H v).card = 1 := by rw [x];decide
    have one' : tau (tipsAt G U H w).card = 1 := by rw [y];decide
    have z := e.peel
    by omega

theorem remnantDone (G : SimpleGraph V) : Remnant G :=
  fun U _ _ _ _ _ _ _ u h _ n _ no e _ ex ↦
    ex.elim
      (fun s ↦ by rw [s.1] at n ⊢; exact thirteen h n)
      fun s ↦ by
        rw [s.1] at n no ⊢
        exact s.2.elim (fun p ↦ p.elim (e.five n no) (e.flip.five n no))
          (fun p ↦ e.twoTwo n no p.1 p.2)

/-- The full inequality, for every finite 2-tree, including a conservative
lower bound at triangular parameters. -/
theorem all_orders (h : Two G U) : need (U.card-2) ≤ extra G U :=
  lowerAll (smallDone G) (remnantDone G) h

/-- Precise second question of Ireland 7.2. -/
theorem ireland_second : Question.{u} :=
  fun G _ _ size h off ↦ fromSmall (smallDone G) (remnantDone G) h size off

/-- The lower bound is realized by the star-like 2-tree. -/
theorem result : Question.{u} ∧ Baseline.{u} := ⟨ireland_second,star_baseline⟩

#print axioms all_orders
#print axioms ireland_second
#print axioms result
end Slow39
