import Slow39.Game
import Slow39.Cases
/-! # Slow coloring a clique joined to an independent set -/

namespace Slow39
open Finset
variable {V : Type*} [DecidableEq V] {G : SimpleGraph V}
  {U M I X Y C L : Finset V} {a b v : V} {k r : ℕ}

theorem cap (h : ∀ M, M ⊆ U → M.Nonempty →
    ∃ I, Legal G M I ∧ M.card - I.card + extra G (U \ I) ≤ k) :
    extra G U ≤ k :=
  have hk : score G U ≤ U.card + k :=
    defend fun m sub ne ↦ (h m sub ne).elim fun i hi ↦
      have d := card_sdiff_add_card_eq_card (hi.1.2.1.trans sub)
      have z := score_eq G (U \ i)
      have c := card_le_card hi.1.2.1
      ⟨i,hi.1,by omega⟩
  have eq := score_eq G U
  by omega

structure Fan (G : SimpleGraph V) (C L : Finset V) : Prop where
  dis : Disjoint C L
  clique : ∀ x ∈ C, ∀ y ∈ C, x ≠ y → G.Adj x y
  joint : ∀ x ∈ C, ∀ y ∈ L, G.Adj x y

omit [DecidableEq V] in
theorem Fan.sub (h : Fan G C L) (c : X ⊆ C) (l : Y ⊆ L) : Fan G X Y :=
  ⟨h.dis.mono c l,fun _ p _ q ↦ h.clique _ (c p) _ (c q),
    fun _ p _ q ↦ h.joint _ (c p) _ (l q)⟩

omit [DecidableEq V] in
theorem Free.sub (h : Free G I) (s : X ⊆ I) : Free G X :=
  fun _ p _ q ↦ h _ (s p) _ (s q)

theorem Fan.choices (h : Fan G C L) (s : I ⊆ C ∪ L) (f : Free G I) :
    (∃ x ∈ C, I = {x}) ∨ I ⊆ L :=
  if k : ∃ x ∈ I, x ∈ C then
    k.elim fun x hx ↦
      Or.inl ⟨x,hx.2,Subset.antisymm
        (fun y hy ↦ mem_singleton.mpr (Classical.byContradiction fun ne ↦
          f x hx.1 y hy ((mem_union.mp (s hy)).elim
            (fun p ↦ h.clique _ hx.2 _ p (Ne.symm ne))
            (fun q ↦ h.joint _ hx.2 _ q))))
        (singleton_subset_iff.mpr hx.1)⟩
  else
    Or.inr (fun y hy ↦ (mem_union.mp (s hy)).resolve_left fun hc ↦ k ⟨y,hy,hc⟩)


def bonus (c r : ℕ) := tri c - c + c*tau r

theorem stepCenter (c r : ℕ) :
    bonus (c+1) r = bonus c r + c + tau r :=
  have t := tri_succ c
  have b := tri_ge c
  have e : (c+1)*tau r = c*tau r + tau r := Nat.succ_mul c (tau r)
  show tri (c+1)-(c+1)+(c+1)*tau r = tri c-c+c*tau r+c+tau r from by omega

theorem stepLeaves {i : ℕ} (p : i ≤ tau r) (c : ℕ) :
    bonus c r ≤ c + bonus c (r-i) :=
  have t := tri_tau r
  have a := tri_succ (tau r - 1)
  have b : tri (tau r-1) ≤ r-i :=
    if e : tau r = 0 then
      e.symm ▸ (show tri (0-1) ≤ r-i from Nat.zero_le _)
    else
      have eq : tau r - 1 + 1 = tau r := by omega
      have q : tri (tau r) = tri (tau r-1) + (tau r-1) + 1 := eq ▸ a
      by omega
  have w := le_tau.mpr b
  have k := Nat.mul_le_mul_left c (show tau r ≤ tau (r-i)+1 from by omega)
  have d : c*(tau (r-i)+1) = c*tau (r-i)+c := Nat.mul_succ c (tau (r-i))
  show tri c - c + c*tau r ≤ c + (tri c - c + c*tau (r-i)) from by omega

theorem crossed {i : ℕ} (p : tau r < i) (l : i ≤ r) (c : ℕ) :
    c + bonus c (r-i) ≤ bonus c r :=
  have t := lt_tri r
  have a := tri_succ (tau r)
  have h := tri_tau (r-i)
  have s : tau (r-i) < tau r := lt_of_not_ge fun e ↦
    have g := tri_strict.monotone e
    by omega
  have j := Nat.mul_le_mul_left c (show tau (r-i)+1 ≤ tau r from s)
  have d : c*(tau (r-i)+1) = c*tau (r-i)+c := Nat.mul_succ c (tau (r-i))
  show c + (tri c-c+c*tau (r-i)) ≤ tri c-c+c*tau r from by omega


theorem Fan.center_rem (h : Fan G C L) (hx : a ∈ C) :
    (C ∪ L) \ {a} = (C.erase a) ∪ L :=
  have na := disjoint_left.mp h.dis hx
  Finset.ext fun z ↦ by grind

theorem Fan.leaf_rem (h : Fan G C L) (s : I ⊆ L) :
    (C ∪ L) \ I = C ∪ (L \ I) :=
  have f : ∀ x ∈ C, x ∉ I := fun _ hx hi ↦ disjoint_left.mp h.dis hx (s hi)
  Finset.ext fun z ↦ by grind


theorem Fan.lower {C L : Finset V} (h : Fan G C L) : bonus C.card L.card ≤ extra G (C ∪ L) :=
  C.eq_empty_or_nonempty.elim (fun e ↦ by simp [e,bonus]) fun ne ↦
    (exists_subset_card_eq (show tau L.card ≤ L.card from Nat.findGreatest_le _)).elim
      fun P hp ↦
        have e := card_union_of_disjoint (h.dis.mono_right hp.1)
        have w : P.card = tau L.card := hp.2
        have s : C ∪ P ⊆ C ∪ L := union_subset_union (Subset.refl _) hp.1
        push s (ne.mono subset_union_left) fun I ok ↦
          (h.choices (ok.2.1.trans s) ok.2.2).elim
            (fun t ↦ t.elim fun x ht ↦
              have cv := card_erase_add_one ht.1
              have z := Fan.lower (h.sub (erase_subset x C) (Subset.refl L))
              have ce : I.card = 1 := ht.2.symm ▸ card_singleton x
              have re : (C ∪ L) \ I = C.erase x ∪ L := ht.2.symm ▸ h.center_rem ht.1
              have q := (re.symm ▸ z : bonus (C.erase x).card L.card ≤ extra G ((C ∪ L) \ I))
              have k : bonus C.card L.card =
                  bonus (C.erase x).card L.card + (C.erase x).card + tau L.card :=
                congrArg (fun j ↦ bonus j L.card) cv.symm |>.trans (stepCenter _ _)
              by omega)
            (fun l ↦
              have dl := disjoint_left.mp h.dis
              have ip : I ⊆ P := fun _ ij ↦
                (mem_union.mp (ok.2.1 ij)).resolve_left fun z ↦ dl z (l ij)
              have p := card_le_card ip
              have b := card_pos.mpr ok.1
              have d := card_sdiff_add_card_eq_card l
              have z := Fan.lower (h.sub (Subset.refl C) (show L \ I ⊆ L from sdiff_subset))
              have q : bonus C.card (L.card-I.card) ≤ extra G ((C ∪ L) \ I) :=
                by simpa only [h.leaf_rem l,card_sdiff_of_subset l] using z
              have k := stepLeaves (show I.card ≤ tau L.card from p.trans_eq w) C.card
              by omega)
termination_by C.card + L.card
decreasing_by all_goals omega


theorem bonus_mono {r s : ℕ} (c : ℕ) (h : r ≤ s) : bonus c r ≤ bonus c s :=
  Nat.add_le_add_left (Nat.mul_le_mul_left c (tau_mono h)) _

theorem Fan.upper {C L : Finset V} (h : Fan G C L) (f : Free G L) :
    extra G (C ∪ L) ≤ bonus C.card L.card :=
  cap fun M sub ne ↦
    if n : M ⊆ L then
      have d := card_sdiff_add_card_eq_card n
      have p := card_pos.mpr ne
      have z := Fan.upper (h.sub (Subset.refl C) (show L \ M ⊆ L from sdiff_subset))
        (f.sub sdiff_subset)
      have g : extra G ((C ∪ L) \ M) ≤ bonus C.card L.card :=
        h.leaf_rem n |>.symm ▸ (z.trans (bonus_mono _ (card_le_card sdiff_subset)))
      ⟨M,⟨ne,Subset.refl _,f.sub n⟩,by omega⟩
    else
      let I := M ∩ L
      have l : I ⊆ L := inter_subset_right
      have sup : M ⊆ C ∪ I := by grind
      have count := (card_le_card sup).trans (card_union_le C I)
      if k : tau L.card < I.card then
        have p : I.Nonempty := card_pos.mp (Nat.zero_lt_of_lt k)
        have d := card_sdiff_add_card_eq_card l
        have dl : (L \ (M ∩ L)).card < L.card := (show (L \ I).card < L.card from by omega)
        have z := Fan.upper (h.sub (Subset.refl C) (show L \ I ⊆ L from sdiff_subset))
          (f.sub sdiff_subset)
        have q : extra G ((C ∪ L) \ I) ≤ bonus C.card (L.card-I.card) :=
          by simpa only [h.leaf_rem l,card_sdiff_of_subset l] using z
        have right := crossed k (card_le_card l) C.card
        ⟨I,⟨p,inter_subset_left,f.sub l⟩,by omega⟩
      else
        (not_subset.mp n).elim fun x hx ↦
          have t := (mem_union.mp (sub hx.1)).resolve_right hx.2
          have cv := card_erase_add_one t
          have z := Fan.upper (h.sub (erase_subset x C) (Subset.refl L)) f
          have q : extra G ((C ∪ L) \ {x}) ≤ bonus (C.erase x).card L.card :=
            (h.center_rem t).symm ▸ z
          have k' : bonus C.card L.card =
              bonus (C.erase x).card L.card + (C.erase x).card + tau L.card :=
            congrArg (fun j ↦ bonus j L.card) cv.symm |>.trans (stepCenter _ _)
          have ce := card_singleton x
          ⟨{x},⟨singleton_nonempty _,singleton_subset_iff.mpr hx.1,free_one G x⟩,by omega⟩
termination_by C.card + L.card
decreasing_by all_goals omega


theorem pairFan (ab : G.Adj a b) (ha : ∀ x ∈ L, G.Adj a x)
    (hb : ∀ x ∈ L, G.Adj b x) : Fan G {a,b} L :=
  have joint : ∀ x ∈ ({a,b} : Finset V), ∀ y ∈ L, G.Adj x y := by grind
  ⟨disjoint_left.mpr fun x hx hy ↦ (joint x hx x hy).ne rfl,
    by grind [ab.symm],joint⟩

omit [DecidableEq V] in
theorem oneFan (ha : ∀ x ∈ L, G.Adj a x) : Fan G {a} L :=
  ⟨disjoint_left.mpr fun x hx hy ↦ (ha x hy).ne (mem_singleton.mp hx).symm,
    fun _ hx _ hy hn ↦ (hn ((mem_singleton.mp hx).trans (mem_singleton.mp hy).symm)).elim,
    fun _ hx ↦ (mem_singleton.mp hx).symm ▸ ha⟩

theorem spokes (ha : ∀ x ∈ L, G.Adj a x) : tau L.card ≤ extra G (insert a L) :=
  by simpa [bonus,tri] using (oneFan ha).lower


theorem fan_two (h : G.Adj a b) (j : Fan G {a,b} L) (f : Free G L) :
    Two G ({a,b} ∪ L) :=
  L.strongInductionOn (p := fun S ↦ Fan G {a,b} S → Free G S →
      Two G ({a,b} ∪ S))
    (fun S ih js fs ↦ S.eq_empty_or_nonempty.elim
      (fun eq ↦ by simpa [eq] using Two.base h)
      (fun ne ↦ ne.elim fun x hx ↦
        let A : Finset V := {a,b}
        have t : x ∉ A := fun e ↦ disjoint_left.mp js.dis e hx
        have n : x ∉ A ∪ S.erase x := by grind
        have pa : a ∈ A ∪ S.erase x := by simp [A]
        have pb : b ∈ A ∪ S.erase x := by simp [A]
        have nb : ∀ w ∈ A ∪ S.erase x, G.Adj x w ↔ w = a ∨ w = b :=
          fun w hw ↦
            ⟨fun e ↦ (mem_union.mp hw).elim (fun k ↦ by simpa [A] using k)
              (fun k ↦ (fs x hx w (mem_erase.mp k).2 e).elim),
             fun k ↦ (js.joint w (by simp [k]) x hx).symm⟩
        have child := ih (S.erase x) (erase_ssubset hx)
          (js.sub (Subset.refl _) (erase_subset x S)) (fs.sub (erase_subset x S))
        have eq : insert x (A ∪ S.erase x) = A ∪ S := Finset.ext fun _ ↦ by grind
        eq ▸ (Two.grow child pa pb h n nb))) j f


theorem book_eq (h : Book G U) (size : U.card = r+2) : Two G U ∧ score G U = bound r :=
  h.elim fun a ha ↦ ha.2.elim fun b hb ↦
    let L := (U.erase a).erase b
    have e := hb.2.1
    have na : ∀ x ∈ L, G.Adj a x := fun x h ↦
      hb.2.2.1 x (mem_erase.mp (mem_erase.mp h).2).2 (mem_erase.mp (mem_erase.mp h).2).1
    have nb : ∀ x ∈ L, G.Adj b x := fun x h ↦
      hb.2.2.2.1 x (mem_erase.mp (mem_erase.mp h).2).2 (mem_erase.mp h).1
    have fan := pairFan e na nb
    have f : Free G L := hb.2.2.2.2
    have eq : ({a,b} : Finset V) ∪ L = U :=
      have ax := ha.1
      have bx := hb.1
      Finset.ext fun _ ↦ by grind
    have n₂ : ({a,b} : Finset V).card = 2 := by simp [e.ne]
    have sz : U.card = ({a,b} : Finset V).card + L.card :=
      (congrArg card eq.symm).trans (card_union_of_disjoint fan.dis)
    have nl : L.card = r := by omega
    have w := le_antisymm (fan.upper f) fan.lower
    have z : extra G U = 1 + 2*tau r :=
      by simpa only [eq,n₂,nl,bonus,show tri 2 - 2 = 1 from rfl] using w
    have g := score_eq G U
    ⟨eq ▸ fan_two e fan f, show score G U = r + 3 + 2*tau r from by omega⟩

theorem star_baseline : Baseline := fun _ _ _ size h ↦ book_eq h size

end Slow39

