import Slow39.Tips

/-! # Simultaneous pruning of terminal degree-two vertices -/

namespace Slow39
open Finset
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V}
  {U S H K X D L P Q : Finset V} {v w x y a b c d : V}

/-- The current unpruned graph is U. Outside H every vertex is attached to
exactly two adjacent vertices of H. -/
structure Canopy (G : SimpleGraph V) (U H : Finset V) : Prop where
  core : Two G H
  inc : H ⊆ U
  hung : ∀ x ∈ U, x ∉ H → ∃ a ∈ H, ∃ b ∈ H, G.Adj a b ∧ OnEdge G U x a b

theorem Canopy.fill (h : Canopy G U H) (s : H ⊆ X) (t : X ⊆ U) : Two G X :=
  X.strongInductionOn (p := fun T ↦ H ⊆ T → T ⊆ U → Two G T)
    (fun T ih k l ↦
      if eq : T ⊆ H then (Subset.antisymm k eq) ▸ h.core
      else
        (not_subset.mp eq).elim fun x hx ↦
          have sub : H ⊆ T.erase x := fun _ g ↦ mem_erase.mpr
            ⟨fun e ↦ hx.2 (e ▸ g),k g⟩
          have old := ih _ (erase_ssubset hx.1) sub ((erase_subset ..).trans l)
          match h.hung x (l hx.1) hx.2 with
          | ⟨_,ha,_,hb,e,nb⟩ =>
            insert_erase hx.1 ▸ old.grow (sub ha) (sub hb) e (notMem_erase _ _)
              (fun _ hz ↦ nb _ (l (mem_erase.mp hz).2))) s t

theorem Canopy.shrink (h : Canopy G U H) (vtip : Tip G H v a b)
    (empty : ∀ x ∈ U, x ∉ H → ¬ G.Adj v x) : Canopy G U (H.erase v) :=
  have ins : H.erase v ⊆ U := (erase_subset ..).trans h.inc
  have adj : OnEdge G U v a b := fun x hx ↦
    if z : x ∈ H then vtip.nb x z
    else ⟨fun l ↦ (empty x hx z l).elim, fun k ↦
      (z (k.elim (fun e ↦ e.symm ▸ vtip.left) (fun e ↦ e.symm ▸ vtip.right))).elim⟩
  ⟨vtip.drop,ins,fun x hx nh ↦
    if eq : x = v then
      ⟨a,mem_erase.mpr ⟨vtip.va.ne.symm,vtip.left⟩,
       b,mem_erase.mpr ⟨vtip.vb.ne.symm,vtip.right⟩,vtip.edge,eq.symm ▸ adj⟩
    else
      have nx := fun m : x ∈ H ↦ nh (mem_erase.mpr ⟨eq,m⟩)
      match h.hung x hx nx with
      | ⟨c,hc,d,hd,e,nb⟩ =>
        have q := empty x hx nx
        have no := fun k : c = v ↦ q (k ▸ ((nb c (h.inc hc)).mpr (.inl rfl)).symm)
        have no' := fun k : d = v ↦ q (k ▸ ((nb d (h.inc hd)).mpr (.inr rfl)).symm)
        ⟨c,mem_erase.mpr ⟨no,hc⟩,d,mem_erase.mpr ⟨no',hd⟩,e,nb⟩⟩


open Classical in
noncomputable def tipsAt (G : SimpleGraph V) (U H : Finset V) (v : V) : Finset V :=
  (U \ H).filter fun x ↦ G.Adj v x

open Classical in
theorem mem_tips : x ∈ tipsAt G U H v ↔ (x ∈ U ∧ x ∉ H) ∧ G.Adj v x :=
  mem_filter.trans (and_congr_left' mem_sdiff)

open scoped Classical in
theorem Two.frame (hu : Two G U) :
    ∃ H, Canopy G U H ∧ ∀ v a b, Tip G H v a b → (tipsAt G U H v).Nonempty :=
  have k : Canopy G U U := ⟨hu,Subset.refl _,fun _ e n ↦ (n e).elim⟩
  U.strongInductionOn (p := fun S ↦ Canopy G U S →
    ∃ H, Canopy G U H ∧ ∀ v a b, Tip G H v a b → (tipsAt G U H v).Nonempty)
    (fun S ih h ↦
      if ok : ∀ v a b, Tip G S v a b → (tipsAt G U S v).Nonempty then ⟨S,h,ok⟩
      else
        (not_forall.mp ok).elim fun _ t ↦
          (not_forall.mp t).elim fun _ s ↦
            (not_forall.mp s).elim fun _ z ↦
              have a := Classical.not_imp.mp z
              ih _ (erase_ssubset a.1.vin)
                (h.shrink a.1 fun x hx nx e ↦ a.2 ⟨x,mem_tips.mpr ⟨⟨hx,nx⟩,e⟩⟩)) k


theorem Canopy.upkeep (h : Canopy G U H) (_sub : S ⊆ H) (hs : Two G S)
    (in₁ : S ⊆ X) (in₂ : X ⊆ U) (core : ∀ x ∈ X, x ∈ H → x ∈ S)
    (clean : ∀ x ∈ X, x ∉ H → ∀ y ∈ H, G.Adj y x → y ∈ S) :
    Canopy G X S :=
  ⟨hs,in₁,fun x hx nx ↦
    have no : x ∉ H := fun k ↦ nx (core x hx k)
    match h.hung x (in₂ hx) no with
    | ⟨a,ha,b,hb,e,nb⟩ =>
      ⟨a,clean x hx no a ha ((nb a (h.inc ha)).mpr (.inl rfl)).symm,
       b,clean x hx no b hb ((nb b (h.inc hb)).mpr (.inr rfl)).symm,
       e,fun z hz ↦ nb z (in₂ hz)⟩⟩

noncomputable def tuft (G : SimpleGraph V) (U H : Finset V) (v : V) : Finset V :=
  insert v (tipsAt G U H v)

theorem mem_tuft : x ∈ tuft G U H v ↔ x = v ∨ (x ∈ U ∧ x ∉ H) ∧ G.Adj v x :=
  mem_insert.trans (or_congr_right mem_tips)

theorem Canopy.cut (h : Canopy G U H) (t : Tip G H v a b) :
    Canopy G (U \ tuft G U H v) (H.erase v) :=
  have p := h.inc
  h.upkeep (erase_subset ..) t.drop
    (fun _ _ ↦ by grind [mem_tuft])
    sdiff_subset (fun _ _ _ ↦ by grind [mem_tuft])
    (fun _ _ _ _ _ _ ↦ by grind [mem_tuft])

theorem Canopy.cut₂ (h : Canopy G U H) (q : Two G ((H.erase v).erase w)) :
    Canopy G ((U \ tuft G U H v) \ tuft G U H w) ((H.erase v).erase w) :=
  have p := h.inc
  h.upkeep ((erase_subset ..).trans (erase_subset ..)) q
    (fun _ _ ↦ by grind [mem_tuft]) (sdiff_subset.trans sdiff_subset)
    (fun _ _ _ ↦ by grind [mem_tuft])
    (fun _ _ _ _ _ _ ↦ by grind [mem_tuft])


theorem Canopy.token (h : Canopy G U H) (hv : v ∈ H) {x : V}
    (l : x ∈ tipsAt G U H v) :
    ∃ b ∈ H, G.Adj v b ∧ OnEdge G U x v b :=
  have r := mem_tips.mp l
  match h.hung x r.1.1 r.1.2 with
  | ⟨a,ha,b,hb,e,nb⟩ =>
    ((nb v (h.inc hv)).mp r.2.symm).elim
      (fun t ↦ ⟨b,hb,t.symm ▸ e,t.symm ▸ nb⟩)
      (fun t ↦ ⟨a,ha,t.symm ▸ e.symm,
        fun z hz ↦ (nb z hz).trans (by simp [t,or_comm])⟩)

theorem Canopy.indep (h : Canopy G U H) (hv : v ∈ H) (hw : w ∈ H)
    (ne : v ≠ w) (no : ¬G.Adj v w) :
    Disjoint (tuft G U H v) (tuft G U H w) :=
  disjoint_left.mpr fun x hx hy ↦
    (mem_tuft.mp hx).elim
      (fun e ↦ by grind [mem_tuft])
      (fun l ↦
        have r : G.Adj w x := by grind [mem_tuft]
        match h.token hv (mem_tips.mpr l) with
        | ⟨b,_,e,nb⟩ =>
          ((nb w (h.inc hw)).mp r.symm).elim ne.symm (fun t ↦ no (t.symm ▸ e)))

theorem Canopy.endpoints (h : Canopy G U H) (vtip : Tip G H v a b)
    (l : x ∈ tipsAt G U H v) :
    OnEdge G U x v a ∨ OnEdge G U x v b :=
  match h.token vtip.vin l with
  | ⟨z,hz,e,nb⟩ =>
    ((vtip.nb z hz).mp e).elim (fun t ↦ .inl (t ▸ nb)) (fun t ↦ .inr (t ▸ nb))

theorem Canopy.tuftSub (h : Canopy G U H) (hv : v ∈ H) :
    tuft G U H v ⊆ U :=
  insert_subset (h.inc hv) (fun _ g ↦ (mem_tips.mp g).1.1)

theorem tuftSize (G : SimpleGraph V) (U : Finset V) (hv : v ∈ H) :
    (tuft G U H v).card = (tipsAt G U H v).card+1 :=
  card_insert_of_notMem (fun m ↦ (mem_tips.mp m).1.2 hv)

theorem tuftValue (G : SimpleGraph V) (U H : Finset V) (v : V) :
    tau (tipsAt G U H v).card ≤ extra G (tuft G U H v) :=
  spokes (fun _ m ↦ (mem_tips.mp m).2)

end Slow39
