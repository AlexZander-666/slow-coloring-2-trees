import Slow39.Join

/-! # The connected remainder after coloring a single old endpoint -/
namespace Slow39
open Finset
variable {V : Type*} [DecidableEq V] (G : SimpleGraph V)

/-- A spanning tree in construction order. Extra edges are allowed. -/
inductive Linked : Finset V → Prop where
  | root (x : V) : Linked {x}
  | add {x y : V} {X : Finset V} (h : Linked X) (hy : y ∈ X)
      (hx : x ∉ X) (e : G.Adj x y) : Linked (insert x X)

variable {G} {U S X Y L : Finset V} {v w a b : V}

theorem Linked.ne (h : Linked G X) : X.Nonempty :=
  match h with
  | .root _ => singleton_nonempty _
  | .add _ _ _ _ => insert_nonempty ..

theorem Linked.spread (h : Linked G X) (s : X ⊆ U)
    (link : ∀ x ∈ U, x ∉ X → ∃ y ∈ X, G.Adj x y) : Linked G U :=
  U.strongInductionOn (p := fun Z ↦ X ⊆ Z →
    (∀ x ∈ Z, x ∉ X → ∃ y ∈ X, G.Adj x y) → Linked G Z)
    (fun Z ih t ht ↦
      if c : Z ⊆ X then
        (Subset.antisymm t c) ▸ h
      else
        (not_subset.mp c).elim fun x hx ↦
          have tx : X ⊆ Z.erase x := fun _ hy ↦ mem_erase.mpr
            ⟨fun e ↦ hx.2 (e ▸ hy),t hy⟩
          have child := ih _ (erase_ssubset hx.1) tx fun z hz ↦ ht z (mem_erase.mp hz).2
          (ht x hx.1 hx.2).elim fun _ hy ↦
            insert_erase hx.1 ▸ child.add (tx hy.1) (notMem_erase _ _) hy.2) s link


structure Cluster (G : SimpleGraph V) (U : Finset V) (v : V) (L : Finset V) : Prop where
  inside : v ∈ U
  sub : L ⊆ U
  edge : ∀ x ∈ L, G.Adj v x
  pos : L.Nonempty
  remove : ∀ I ⊆ L, Linked G (U \ I)
  rest : (U \ insert v L) = ∅ ∨ Linked G (U \ insert v L)

theorem makeCluster (h : Linked G S) (s : S ⊆ U) (hv : v ∈ S)
    (link : ∀ x ∈ U, x ∉ S → ∃ y ∈ S, G.Adj x y)
    (p : L.Nonempty) (l : L ⊆ U \ S) (e : ∀ x ∈ L, G.Adj v x)
    (r : (U \ insert v L) = ∅ ∨ Linked G (U \ insert v L)) :
    Cluster G U v L :=
  ⟨s hv,l.trans sdiff_subset,e,p,
    fun _ q ↦ h.spread (fun _ hx ↦ mem_sdiff.mpr
      ⟨s hx,fun xi ↦ (mem_sdiff.mp (l (q xi))).2 hx⟩)
      (fun x hx ↦ link x (mem_sdiff.mp hx).1),r⟩

theorem clusterRoot (hU : 2 ≤ U.card) (s : ({v} : Finset V) ⊆ U)
    (link : ∀ x ∈ U, x ∉ ({v} : Finset V) → ∃ y ∈ ({v} : Finset V), G.Adj x y) :
    ∃ v L, Cluster G U v L :=
  have w : ({v} : Finset V).card < U.card := (card_singleton _).trans_lt hU
  have d : U \ insert v (U \ {v}) = ∅ := Finset.ext fun _ ↦ by grind
  ⟨v,U \ {v},makeCluster (.root v) s (mem_singleton_self _) link
    (sdiff_nonempty_of_card_lt_card w) (Subset.refl _)
    (fun x hx ↦ (link x (mem_sdiff.mp hx).1 (mem_sdiff.mp hx).2).elim
      fun _ a ↦ (mem_singleton.mp a.1) ▸ a.2.symm) (Or.inl d)⟩


open Classical in
theorem clusterStep (h : Linked G S) (hy : w ∈ S) (hv : v ∉ S) (vw : G.Adj v w)
    (s : insert v S ⊆ U)
    (link : ∀ x ∈ U, x ∉ insert v S → ∃ y ∈ insert v S, G.Adj x y)
    (ih : S ⊆ U → (∀ x ∈ U, x ∉ S → ∃ y ∈ S, G.Adj x y) →
      ∃ a L, Cluster G U a L) : ∃ a L, Cluster G U a L :=
  let L := (U \ insert v S).filter (fun x ↦ G.Adj v x)
  have sub : S ⊆ U := (subset_insert _ _).trans s
  have clear : ∀ x ∈ U, x ≠ v → x ∉ S → x ∉ L → ∃ y ∈ S, G.Adj x y :=
    fun x hx ne nx nl ↦
      have no : x ∉ insert v S := fun z ↦ (mem_insert.mp z).elim ne nx
      (link x hx no).elim fun y ey ↦
        ⟨y,(mem_insert.mp ey.1).resolve_left fun eq ↦
          nl (mem_filter.mpr ⟨mem_sdiff.mpr ⟨hx,no⟩, eq ▸ ey.2.symm⟩),ey.2⟩
  if p : L.Nonempty then
    have ls : L ⊆ U \ insert v S := filter_subset _ _
    have sm : S ⊆ U \ insert v L := fun x hx ↦ mem_sdiff.mpr ⟨sub hx,
      fun z ↦ (mem_insert.mp z).elim
        (fun e ↦ hv (e ▸ hx))
        (fun l ↦ (mem_sdiff.mp (ls l)).2 (mem_insert_of_mem hx))⟩
    have rem : Linked G (U \ insert v L) := h.spread sm fun x hx nx ↦
      clear x (mem_sdiff.mp hx).1 (by grind) nx (by grind)
    ⟨v,L,makeCluster (h.add hy hv vw) s (mem_insert_self ..) link p ls
      (fun _ hx ↦ (mem_filter.mp hx).2) (Or.inr rem)⟩
  else
    ih sub fun x hx nx ↦
      if e : x = v then e.symm ▸ ⟨w,hy,vw⟩
      else clear x hx e nx fun z ↦ p ⟨x,z⟩


theorem Linked.cluster (h : Linked G U) (hn : 2 ≤ U.card) : ∃ v L, Cluster G U v L :=
  have go : ∀ S : Finset V, Linked G S → S ⊆ U →
      (∀ x ∈ U, x ∉ S → ∃ y ∈ S, G.Adj x y) → ∃ a L, Cluster G U a L :=
    fun _ hs ↦ Linked.rec (motive := fun X _ ↦ X ⊆ U →
      (∀ x ∈ U, x ∉ X → ∃ y ∈ X, G.Adj x y) → ∃ a L, Cluster G U a L)
      (fun _ ↦ clusterRoot hn)
      (fun k hy nx e ih s l ↦ clusterStep k hy nx e s l ih) hs
  go U h (Subset.refl _) fun _ k n ↦ (n k).elim

theorem Cluster.absent (p : Cluster G U v L) : v ∉ L := fun e ↦ (p.edge _ e).ne rfl

theorem Cluster.big (p : Cluster G U v L) {j : ℕ} (hj : tri j + 1 ≤ U.card)
    (s : j ≤ L.card) (pos : 1 ≤ j)
    (ih : ∀ T ⊂ U, Linked G T → tau (T.card-1) ≤ extra G T) :
    j ≤ extra G U :=
  (exists_subset_card_eq s).elim fun P hp ↦
    have sj := hp.2
    have n : v ∉ P := fun h ↦ p.absent (hp.1 h)
    have m : insert v P ⊆ U := insert_subset p.inside (hp.1.trans p.sub)
    have sz := card_insert_of_notMem n
    push m (insert_nonempty ..) fun I ok ↦
      have f := oneFan p.edge
      have sub : I ⊆ {v} ∪ L := ok.2.1.trans (by simpa using insert_subset_insert v hp.1)
      (f.choices sub ok.2.2).elim
        (fun e ↦ e.elim fun x hx ↦
          have ce : I.card = 1 := hx.2.symm ▸ card_singleton x
          by omega)
        (fun l ↦
          have d : v ∉ I := fun e ↦ p.absent (l e)
          have s' : I ⊆ P := fun x hx ↦ (mem_insert.mp (ok.2.1 hx)).resolve_left
            (fun e ↦ d (e ▸ hx))
          have loss := ssubset_iff_of_subset (show U \ I ⊆ U from sdiff_subset) |>.mpr
            (ok.1.elim fun x hx ↦ ⟨x,l.trans p.sub hx, fun y ↦ (mem_sdiff.mp y).2 hx⟩)
          have g := ih _ loss (p.remove I l)
          have r := card_sdiff_add_card_eq_card (l.trans p.sub)
          have c := card_le_card s'
          have t : tri j = tri (j-1)+(j-1)+1 :=
            (show j-1+1=j from by omega) ▸ tri_succ (j-1)
          have w := le_tau.mpr (show tri (j-1) ≤ (U \ I).card-1 from by omega)
          by omega)


theorem Cluster.small (p : Cluster G U v L) {j : ℕ} (hj : tri j + 1 ≤ U.card)
    (s : L.card < j)
    (ih : ∀ T ⊂ U, Linked G T → tau (T.card-1) ≤ extra G T) :
    j ≤ extra G U :=
  let R := U \ insert v L
  have sub : insert v L ⊆ U := insert_subset p.inside p.sub
  have lt : R ⊂ U := (ssubset_iff_of_subset sdiff_subset).mpr
    ⟨v,p.inside,fun e ↦ (mem_sdiff.mp e).2 (mem_insert_self ..)⟩
  have c : R.card + (insert v L).card = U.card := card_sdiff_add_card_eq_card sub
  have n := card_insert_of_notMem p.absent
  have t : tri j = tri (j-1)+(j-1)+1 :=
    (show j-1+1=j from by omega) ▸ tri_succ (j-1)
  have nei : R ≠ ∅ := fun e ↦
    have z : R.card = 0 := card_eq_zero.mpr e
    by omega
  have g := ih R lt (p.rest.resolve_left nei)
  have z := le_tau.mpr (show tri (j-1) ≤ R.card-1 from by omega)
  have d : Disjoint (insert v L) R := disjoint_left.mpr fun _ h k ↦ (mem_sdiff.mp k).2 h
  have l := pack G sub lt.1 d
  have e := spokes p.edge
  have w := le_tau.mpr (show tri 1 ≤ L.card from card_pos.mpr p.pos)
  by omega

theorem Linked.lower (h : Linked G U) : tau (U.card-1) ≤ extra G U :=
  U.strongInductionOn (p := fun X ↦ Linked G X → tau (X.card-1) ≤ extra G X)
    (fun X ih k ↦
      if w : 2 ≤ X.card then
        have t := tri_tau (X.card-1)
        have l : tri (tau (X.card-1))+1 ≤ X.card := by omega
        have z : 1 ≤ tau (X.card-1) := le_tau.mpr (show 1 ≤ X.card-1 from by omega)
        (k.cluster w).elim fun _ a ↦ a.elim fun L p ↦
          (le_or_gt (tau (X.card-1)) L.card).elim
            (fun big ↦ p.big l big z ih) (fun small ↦ p.small l small ih)
      else
        have e : X.card-1 = 0 := by omega
        show tau (X.card-1) ≤ extra G X from e.symm ▸
          (show tau 0 ≤ extra G X from Nat.zero_le _)) h


theorem Two.linked (h : Two G U) : Linked G U :=
  Two.rec (motive := fun X _ ↦ Linked G X)
    (fun e ↦ (Linked.root _).add (mem_singleton_self _) (by simp [e.ne]) e)
    (fun _ ha _ _ hv nb ih ↦ ih.add ha hv ((nb _ ha).mpr (Or.inl rfl))) h

theorem Two.oneDown (h : Two G U) (x : V) : Linked G (U.erase x) :=
  Two.rec (motive := fun X _ ↦ Linked G (X.erase x))
    (fun {a b} e ↦
      if l : a = x then
        have n := e.ne
        have t : ({a,b} : Finset V).erase x = {b} := Finset.ext fun _ ↦ by grind
        t.symm ▸ Linked.root _
      else if r : b = x then
        have t : ({a,b} : Finset V).erase x = {a} := Finset.ext fun _ ↦ by grind
        t.symm ▸ Linked.root _
      else
        have t : ({a,b} : Finset V).erase x = {a,b} := Finset.ext fun _ ↦ by grind
        t.symm ▸ (Two.base e).linked)
    (fun {S a b v} old ha hb e hv nb ih ↦
      if z : v = x then
        have t : (insert v S).erase x = S := Finset.ext fun _ ↦ by grind
        t.symm ▸ old.linked
      else
        have t : (insert v S).erase x = insert v (S.erase x) := Finset.ext fun _ ↦ by grind
        have n : v ∉ S.erase x := fun i ↦ hv (mem_erase.mp i).2
        have w : Linked G (insert v (S.erase x)) :=
          if k : a = x then
            ih.add (mem_erase.mpr ⟨fun p ↦ e.ne (k.trans p.symm),hb⟩)
              n ((nb _ hb).mpr (Or.inr rfl))
          else ih.add (mem_erase.mpr ⟨k,ha⟩) n ((nb _ ha).mpr (Or.inl rfl))
        t.symm ▸ w) h

end Slow39

