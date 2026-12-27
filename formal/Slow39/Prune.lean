import Slow39.Canopy

/-! # Exact removal of arbitrary subfamilies of a terminal group -/
namespace Slow39
open Finset
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V}
  {U S X L : Finset V} {v w a b c d x y : V}

theorem Two.other (h : Two G S) (n : 3 ≤ S.card) (p : x ∈ S) (y : V) :
    ∃ z ∈ S, z ≠ y ∧ G.Adj x z :=
  Two.rec (motive := fun U _ ↦ 3 ≤ U.card → x ∈ U → ∃ z ∈ U, z ≠ y ∧ G.Adj x z)
    (fun ab k ↦ (Nat.not_succ_le_self 2 (k.trans_eq (card_pair ab.ne))).elim)
    (fun {U a b v} _ ha hb ab nv nb ih _ hx ↦
      have va := (nb a ha).mpr (.inl rfl)
      have vb := (nb b hb).mpr (.inr rfl)
      if eq : x = v then
        if k : a = y then
          ⟨b,mem_insert_of_mem hb,fun l ↦ ab.ne (k.trans l.symm),eq.symm ▸ vb⟩
        else ⟨a,mem_insert_of_mem ha,k,eq.symm ▸ va⟩
      else
        have ox := (mem_insert.mp hx).resolve_left eq
        if s : 3 ≤ U.card then
          (ih s ox).elim fun z t ↦ ⟨z,mem_insert_of_mem t.1,t.2⟩
        else
          have sub : ({a,b} : Finset V) ⊆ U := by grind
          have e := eq_of_subset_of_card_le sub
            ((show U.card ≤ 2 from by omega).trans_eq (card_pair ab.ne).symm)
          if k : v ≠ y then ⟨v,mem_insert_self ..,k,by grind [va.symm,vb.symm]⟩
          else if t : x = a then
            ⟨b,mem_insert_of_mem hb,by grind,t.symm ▸ ab⟩
          else ⟨a,mem_insert_of_mem ha,by grind,by grind [ab.symm]⟩) h n p


theorem Two.stays (h : Two G S) (n : 3 ≤ S.card) (s : S ⊆ U) (p : x ∈ S)
    (f : OnEdge G U x a b) : a ∈ S ∧ b ∈ S :=
  ⟨(h.other n p b).elim fun z hz ↦
    ((f z (s hz.1)).mp hz.2.2).resolve_right hz.2.1 ▸ hz.1,
   (h.other n p a).elim fun z hz ↦
    ((f z (s hz.1)).mp hz.2.2).resolve_left hz.2.1 ▸ hz.1⟩

theorem Two.removeOne (h : Two G U) (px : x ∈ U) (pa : a ∈ U) (pb : b ∈ U)
    (ab : G.Adj a b) (f : OnEdge G U x a b) : Two G (U.erase x) :=
  have na := ((f a pa).mpr (.inl rfl)).ne
  have nb := ((f b pb).mpr (.inr rfl)).ne
  Two.rec (motive := fun S _ ↦ x ∈ S → a ∈ S → b ∈ S → OnEdge G S x a b →
    Two G (S.erase x))
    (fun e x₁ a₁ b₁ _ ↦ False.elim (by grind [ab.ne]))
    (fun {S c d v} old hc hd e nv onv ih x₁ a₁ b₁ g ↦
      if eq : x = v then
        have ez : (insert v S).erase x = S := Finset.ext fun _ ↦ by grind
        ez.symm ▸ old
      else
        have ox := (mem_insert.mp x₁).resolve_left eq
        if k : 3 ≤ S.card then
          have l := old.stays k (subset_insert _ _) ox g
          have nn : ¬G.Adj v x := fun edge ↦
            ((g v (mem_insert_self ..)).mp edge.symm).elim
              (fun t ↦ nv (t.symm ▸ l.1)) (fun t ↦ nv (t.symm ▸ l.2))
          have ca := fun t : c = x ↦ nn ((onv x ox).mpr (.inl t.symm))
          have db := fun t : d = x ↦ nn ((onv x ox).mpr (.inr t.symm))
          have child := ih ox l.1 l.2 (fun z hz ↦ g z (mem_insert_of_mem hz))
          have ex : (insert v S).erase x = insert v (S.erase x) := Finset.ext fun _ ↦ by grind
          ex.symm ▸ child.grow (mem_erase.mpr ⟨ca,hc⟩) (mem_erase.mpr ⟨db,hd⟩)
            e (fun m ↦ nv (mem_erase.mp m).2) (fun z hz ↦ onv z (mem_erase.mp hz).2)
        else
          have sub : ({a,b} : Finset V) ⊆ (insert v S).erase x := by grind
          have n₁ := card_insert_of_notMem nv
          have n₂ := card_erase_add_one x₁
          have n₃ := card_pair ab.ne
          have t := eq_of_subset_of_card_le sub (by omega)
          t ▸ Two.base ab) h px pa pb f


theorem Two.removeGroup (h : Two G U) (s : L ⊆ U) (pa : a ∈ U) (pb : b ∈ U)
    (ab : G.Adj a b) (q : ∀ x ∈ L, OnEdge G U x a b) : Two G (U \ L) :=
  have na : a ∉ L := fun m ↦ ((q a m a pa).mpr (.inl rfl)).ne rfl
  have nb : b ∉ L := fun m ↦ ((q b m b pb).mpr (.inr rfl)).ne rfl
  L.strongInductionOn (p := fun T ↦ T ⊆ L → Two G (U \ T))
    (fun T ih sub ↦ T.eq_empty_or_nonempty.elim (fun e ↦ by simpa [e] using h)
      (fun ne ↦ ne.elim fun x hx ↦
        have old := ih _ (erase_ssubset hx) ((erase_subset ..).trans sub)
        have xx := sub hx
        have k : x ∈ U \ T.erase x := mem_sdiff.mpr ⟨s xx,notMem_erase _ _⟩
        have a₁ : a ∈ U \ T.erase x := mem_sdiff.mpr
          ⟨pa,fun m ↦ na (sub (mem_erase.mp m).2)⟩
        have b₁ : b ∈ U \ T.erase x := mem_sdiff.mpr
          ⟨pb,fun m ↦ nb (sub (mem_erase.mp m).2)⟩
        have e : (U \ T.erase x).erase x = U \ T := Finset.ext fun _ ↦ by grind
        e ▸ old.removeOne k a₁ b₁ ab (fun z hz ↦ q x xx z (mem_sdiff.mp hz).1)))
    (Subset.refl _)

/-- The original uncolored graph has a book with at least k actual simplicial leaves. -/
def Wide (G : SimpleGraph V) (U : Finset V) (k : ℕ) : Prop :=
  ∃ a ∈ U, ∃ b ∈ U, G.Adj a b ∧ ∃ L ⊆ U, k ≤ L.card ∧ ∀ x ∈ L, OnEdge G U x a b

omit [DecidableEq V] in
theorem wide_of (s : L ⊆ U) (pa : a ∈ U) (pb : b ∈ U) (ab : G.Adj a b)
    {k : ℕ} (n : k ≤ L.card) (q : ∀ x ∈ L, OnEdge G U x a b) :
    Wide G U k := ⟨a,pa,b,pb,ab,L,s,n,q⟩


theorem edgePush (h : Two G U) (s : L ⊆ U) (pa : a ∈ U) (pb : b ∈ U)
    (e : G.Adj a b) (on : ∀ x ∈ L, OnEdge G U x a b)
    {p t : ℕ} (pl : p ≤ L.card)
    (leaves : ∀ I ⊆ L, I.Nonempty → I.card ≤ p → Two G (U \ I) →
      t ≤ 2 + extra G (U \ I))
    (one : t ≤ 1+p+extra G (U.erase a))
    (two : t ≤ 1+p+extra G (U.erase b)) : t ≤ extra G U :=
  (exists_subset_card_eq pl).elim fun P pp ↦
    have f : Fan G {a,b} P :=
      pairFan e (fun x k ↦ ((on x (pp.1 k) a pa).mpr (.inl rfl)).symm)
        (fun x k ↦ ((on x (pp.1 k) b pb).mpr (.inr rfl)).symm)
    have sub : ({a,b} : Finset V) ∪ P ⊆ U :=
      union_subset (by grind) (pp.1.trans s)
    have ne : (({a,b} : Finset V) ∪ P).Nonempty :=
      (insert_nonempty ..).mono subset_union_left
    have sz := (card_union_of_disjoint f.dis).trans (congrArg₂ (· + ·) (card_pair e.ne) pp.2)
    push sub ne fun I ok ↦
      (f.choices ok.2.1 ok.2.2).elim
        (fun k ↦ k.elim fun x m ↦
          have d : I.card = 1 := m.2.symm ▸ card_singleton x
          have g : U \ I = U.erase x := by simp [m.2,sdiff_singleton_eq_erase]
          have endpt : t ≤ 1+p+extra G (U.erase x) :=
            (mem_insert.mp m.1).elim (fun eq ↦ eq.symm ▸ one)
              (fun eq ↦ (mem_singleton.mp eq).symm ▸ two)
          have eq' := congrArg (extra G) g
          by omega)
        (fun i ↦
          have j := i.trans pp.1
          have l := (card_le_card i).trans_eq pp.2
          have q := leaves I j ok.1 l
            (h.removeGroup (j.trans s) pa pb e (fun z hz ↦ on z (j hz)))
          by omega)


def Before (G : SimpleGraph V) (n : ℕ) : Prop :=
  ∀ X, Two G X → X.card < n → need (X.card-2) ≤ extra G X

theorem leafBound {u p : ℕ} (n : U.card = tri u + 3)
    (ih : Before G U.card) (s : L ⊆ U) (paid : 2*u+1 ≤ 2+need (tri u+1-p))
    (I : Finset V) (i : I ⊆ L) (ne : I.Nonempty) (pi : I.card ≤ p)
    (child : Two G (U \ I)) : 2*u+1 ≤ 2+extra G (U \ I) :=
  have k := card_sdiff_add_card_eq_card (i.trans s)
  have pos := card_pos.mpr ne
  have g := ih _ child (by omega)
  have m := need_mono (show tri u+1-p ≤ (U \ I).card-2 from by omega)
  by omega

theorem Two.endGain (h : Two G U) (p : v ∈ U) :
    tau (U.card-2) ≤ extra G (U.erase v) :=
  have e := card_erase_add_one p
  have t : (U.erase v).card-1 = U.card-2 := by omega
  by simpa only [t] using (h.oneDown v).lower

theorem wideGain {u : ℕ} (hu : 4 ≤ u) (n : U.card = tri u+3)
    (h : Two G U) (ih : Before G U.card) (k : Wide G U u) :
    2*u+1 ≤ extra G U :=
  have add : ∀ z ∈ U, 2*u+1 ≤ 1+u+extra G (U.erase z) :=
    fun _ hz ↦
      have g := h.endGain hz
      have t := le_tau.mpr (show tri u ≤ U.card-2 from by omega)
      by omega
  match k with
  | ⟨_,pa,_,pb,e,_,s,sz,l⟩ =>
    edgePush h s pa pb e l sz (leafBound n ih s (peelBound hu le_rfl)) (add _ pa) (add _ pb)

end Slow39

