import Slow39.Arms

/-! # The three lower-bound transitions, with unchanged endpoints -/
namespace Slow39
open Finset
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V}
  {U H S X L : Finset V} {v w a b c d z : V} {u : ℕ}

theorem peelPack (G : SimpleGraph V) (s : X ⊆ U) :
    extra G X + extra G (U \ X) ≤ extra G U :=
  pack G s sdiff_subset (disjoint_left.mpr fun _ hx hy ↦ (mem_sdiff.mp hy).2 hx)

theorem Ends.peel (e : Ends G U H v w a b c d) :
    tau (tipsAt G U H v).card + extra G (U \ tuft G U H v) ≤ extra G U :=
  (Nat.add_le_add_right (tuftValue G U H v) _).trans (peelPack G e.sub)

theorem Ends.peelBoth (e : Ends G U H v w a b c d) :
    tau (tipsAt G U H v).card + tau (tipsAt G U H w).card +
      extra G ((U \ tuft G U H v) \ tuft G U H w) ≤ extra G U :=
  have k := e.peel
  have l := peelPack G e.secondSub
  have m := tuftValue G U H w
  by omega

theorem Ends.firstInd (e : Ends G U H v w a b c d)
    (n : U.card = tri u+3) (ih : Before G U.card) :
    need (tri u - (tipsAt G U H v).card) ≤ extra G (U \ tuft G U H v) :=
  have k := e.minus
  have eq : (U \ tuft G U H v).card-2 = tri u-(tipsAt G U H v).card := by omega
  by simpa only [eq] using ih _ e.rest (by omega)

theorem Ends.single (e : Ends G U H v w a b c d)
    (n : U.card = tri u+3) (ih : Before G U.card)
    (ok : singleOK u (tipsAt G U H v).card) : 2*u+1 ≤ extra G U :=
  ok.trans ((Nat.add_le_add_left (e.firstInd n ih) _).trans e.peel)

theorem Ends.doubled (e : Ends G U H v w a b c d)
    (n : U.card = tri u+3) (ih : Before G U.card)
    (ok : doubleOK u (tipsAt G U H v).card (tipsAt G U H w).card) :
    2*u+1 ≤ extra G U :=
  have k := e.subBoth
  have h := ih _ e.remain (by omega)
  have eq : ((U \ tuft G U H v) \ tuft G U H w).card-2 =
      tri u-(tipsAt G U H v).card-(tipsAt G U H w).card-1 := by omega
  ok.trans ((Nat.add_le_add_left (eq ▸ h) _).trans e.peelBoth)


theorem erasePack (G : SimpleGraph V) (s : X ⊆ U) (nz : z ∉ X) :
    extra G X + extra G ((U \ X).erase z) ≤ extra G (U.erase z) :=
  have m : X ⊆ U.erase z := fun _ h ↦ mem_erase.mpr
    ⟨fun t ↦ nz (t ▸ h),s h⟩
  have q : (U.erase z) \ X = (U \ X).erase z := Finset.ext fun _ ↦ by grind
  by simpa only [q] using peelPack G m

theorem Ends.afterSide (e : Ends G U H v w a b c d) (h : Two G U)
    (n : U.card = tri u+3) (hint : z = a ∨ z = b) :
    endpoint u (tipsAt G U H v).card (tipsAt G U H w).card ≤ extra G (U.erase z) :=
  have p : z ∈ H := hint.elim (fun j ↦ j.symm ▸ e.first.left)
    (fun j ↦ j.symm ▸ e.first.right)
  have f : G.Adj v z := (e.first.nb z p).mpr hint
  have nv : z ∉ tuft G U H v := fun m ↦ (mem_tuft.mp m).elim
    f.ne.symm (fun l ↦ l.1.2 p)
  have nw : z ∉ tuft G U H w := fun m ↦ (mem_tuft.mp m).elim
    (fun k ↦ e.apart (k ▸ f)) (fun l ↦ l.1.2 p)
  have p₁ := mem_sdiff.mpr ⟨e.frame.inc p,nv⟩
  have p₂ := mem_sdiff.mpr ⟨p₁,nw⟩
  have first := h.endGain (e.frame.inc p)
  have second := e.rest.endGain p₁
  have third := e.remain.endGain p₂
  have x := erasePack G e.sub nv
  have y := erasePack G e.secondSub nw
  have m := tuftValue G U H v
  have l := tuftValue G U H w
  have r := e.minus
  have s := e.subBoth
  have eq₁ : U.card-2 = tri u+1 := by omega
  have eq₂ : (U \ tuft G U H v).card-2 = tri u-(tipsAt G U H v).card := by omega
  have eq₃ : ((U \ tuft G U H v) \ tuft G U H w).card-2 =
      tri u-(tipsAt G U H v).card-(tipsAt G U H w).card-1 := by omega
  have r₁ := congrArg tau eq₁
  have r₂ := congrArg tau eq₂
  have r₃ := congrArg tau eq₃
  max_le (by omega) (max_le (by omega) (by omega))


theorem Ends.marked (e : Ends G U H v w a b c d) (h : Two G U)
    (n : U.card = tri u+3) (ih : Before G U.card)
    (ok : markOK u (tipsAt G U H v).card (tipsAt G U H w).card) :
    2*u+1 ≤ extra G U :=
  match chooseSide e.frame e.first with
  | ⟨z,side,le⟩ =>
    have p : z ∈ H := side.elim (fun t ↦ t.symm ▸ e.first.left)
      (fun t ↦ t.symm ▸ e.first.right)
    have s : group G U H v z ⊆ U := fun _ m ↦ (mem_sdiff.mp (mem_group.mp m).1).1
    have l := e.firstInd n ih
    have q := extra_mono G (show U \ tuft G U H v ⊆ U.erase v from
      fun _ hx ↦ mem_erase.mpr ⟨fun k ↦ (mem_sdiff.mp hx).2
        (mem_tuft.mpr (.inl k)),(mem_sdiff.mp hx).1⟩)
    edgePush h s e.vin (e.frame.inc p) ((e.first.nb _ p).mpr side)
      (fun _ m ↦ (mem_group.mp m).2.2.2.2) le (leafBound n ih s ok.1)
      (ok.2.1.trans (Nat.add_le_add_left (l.trans q) _))
      (ok.2.2.trans (Nat.add_le_add_left (e.afterSide h n side) _))

def Remnant (G : SimpleGraph V) : Prop :=
  ∀ U H v w a b c d u, Two G U → 4 ≤ u → U.card = tri u+3 → Before G U.card →
    ¬Wide G U u → Ends G U H v w a b c d →
    (tipsAt G U H v).card ≤ (tipsAt G U H w).card →
    exceptional u (tipsAt G U H v).card (tipsAt G U H w).card → 2*u+1 ≤ extra G U

theorem mainStep (rem : Remnant G) (h : Two G U) (hu : 4 ≤ u) (n : U.card = tri u+3)
    (ih : Before G U.card) : 2*u+1 ≤ extra G U :=
  Classical.byCases (wideGain hu n h ih) fun no ↦
    match makeEnds h hu n no with
    | ⟨H,v,w,a,b,c,d,e,le⟩ =>
      have m := card_pos.mpr e.live
      have y := tipUpper (by omega : 0 < u) e.frame no e.last
      have t := e.subBoth
      have l := e.remain.size
      have all := allPairs hu m le y (by omega)
      all.elim (e.single n ih) fun k₁ ↦
        k₁.elim (e.flip.single n ih) fun k₂ ↦
          k₂.elim (e.doubled n ih) fun k₃ ↦
            k₃.elim (e.marked h n ih) fun k₄ ↦
              k₄.elim (e.flip.marked h n ih) (rem U H v w a b c d u h hu n ih no e le)


theorem Two.previous (h : Two G U) (n : 3 ≤ U.card) :
    ∃ S ⊆ U, S.card+1 = U.card ∧ Two G S :=
  match h with
  | .base e => (Nat.not_succ_le_self 2 (n.trans_eq (card_pair e.ne))).elim
  | .grow old _ _ _ hv _ => ⟨_,subset_insert ..,(card_insert_of_notMem hv).symm,old⟩

def Small (G : SimpleGraph V) : Prop :=
  ∀ U, Two G U → U.card ≤ 12 → need (U.card-2) ≤ extra G U

theorem lowerStep (sm : Small G) (rem : Remnant G)
    (h : Two G U) (ih : Before G U.card) : need (U.card-2) ≤ extra G U :=
  if sz : U.card ≤ 12 then sm U h sz
  else
    match critical (show 11 ≤ U.card-2 from by omega) with
    | ⟨u,hu,t,z⟩ =>
      if eq : U.card = tri u+3 then z.le.trans (mainStep rem h hu eq ih)
      else
        match h.previous (by omega) with
        | ⟨S,sub,n,k⟩ =>
          z.le.trans ((need_floor (show tri u+1 ≤ S.card-2 from by omega)).trans
            ((ih S k (by omega)).trans (extra_mono _ sub)))

theorem lowerAll (sm : Small G) (rem : Remnant G) (h : Two G U) :
    need (U.card-2) ≤ extra G U :=
  Nat.strongRecOn (motive := Before G) (U.card+1)
    (fun _ ih X hX sz ↦ lowerStep sm rem hX (ih X.card sz)) U h (by omega)

theorem fromSmall (sm : Small G) (rem : Remnant G) (h : Two G U)
    {r : ℕ} (e : U.card = r+2) (off : ∀ j, r ≠ tri j) :
    bound r ≤ score G U :=
  have t := lowerAll sm rem h
  have l := congrArg need (show U.card-2=r from by omega)
  have q := off_triangle off
  have m := score_eq G U
  show r+3+2*tau r ≤ score G U from by omega

end Slow39

