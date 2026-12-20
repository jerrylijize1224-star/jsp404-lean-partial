import Prize.JSP404.Sector22Layout35
import Prize.JSP404.Sector22ArcAlign
import Prize.JSP404.Sector22Low35
import Prize.JSP404.Sector22Positive

/-! Place any of the ten arc vertices on the horizontal axis from the
unique banded vertex. Both extreme ranges violate the 23-color bound.
The resulting angular restriction holds for the actual plane angles. -/
namespace Prize.JSP404.Sector22

variable {V : Type*} [Fintype V]

set_option maxHeartbeats 800000 in
theorem Model.anchor_of_thirtyfive (M : Model V) (large : 35 ≤ Fintype.card V)
    (pos : M.Positive) {a b : V} (hab : a ≠ b) (band : M.Banded a)
    (arc : ∃ r, M.Fits b (0,r)) :
    ¬(M.align a b).Fits b (0,2) ∧
    ∃ k : Sector, Hull.Start (M.align a b) b k ∧ 3 ≤ k.val ∧ k.val ≤ 9 ∧
      ∀ v, b ≠ v → k.val ≤ ((M.align a b).bin b v).val ∧
        ((M.align a b).bin b v).val ≤ k.val + 9 := by
  let N := M.align a b
  have axis : N.bin a b = 0 := M.align_bin a b
  have zero : Int.fract (N.raw a b) = 0 := by simp [N, Model.align]
  have fit := N.banded_fits hab band zero
  rw [axis] at fit
  obtain ⟨back,k,start,lo,hi,dirs⟩ := M.align_arc_start hab arc
  change N.bin b a = 11 at back
  obtain ⟨c, _, arcs, mids, _, only, ha, hm, _, cm, disj, _, outside, _⟩ :=
    N.tight_of_thirtyfive large
  have eq := (only a).mp band
  subst c
  have mem : b ∈ arcs := (ha b).mpr ⟨k,start.1⟩
  have hs (u : V) (hu : u ∈ mids) : u ≠ a ∧ u ≠ b ∧ ∃ m, N.Fits u (middle m) :=
    ⟨fun h => outside (h ▸ hu), fun h => Finset.disjoint_left.mp disj mem (h ▸ hu), (hm u).mp hu⟩
  have impossible (h : N.Fits b (0,2) ∨ N.Fits b (0,10)) : False := by
    have bound := Single35.Low.card_le N hab axis fit
      (h.imp_right fun high => ⟨high,fun _ hap hbp =>
        (pos.align a b).side hab hap hbp axis zero⟩) mids hs
    omega
  have first : k.val ≠ 2 := by
    intro h
    have e : k = 2 := Fin.ext h
    exact impossible (Or.inl (e ▸ start.1))
  have last : k.val < 10 := by
    by_contra! h
    apply impossible
    right
    intro v hv
    obtain ⟨lower, upper⟩ := dirs v hv
    change k.val ≤ (N.bin b v).val at lower
    change (N.bin b v).val ≤ k.val + 9 at upper
    have ne : (N.bin b v).val ≠ 20 := by
      intro he
      have gap : offset (N.bin b a) (N.bin b v) = 9 := by
        rw [back, show N.bin b v = 20 from Fin.ext he]
        rfl
      have drop := N.fract_descends hab.symm hv gap
      rw [N.fract_reverse hab,zero] at drop
      exact (Int.fract_nonneg _).not_gt drop
    exact (by decide +kernel : ∀ d : Sector, 10 ≤ d.val → d.val ≤ 19 →
      has (0,10) d = true) _ (by omega) (by omega)
  exact ⟨fun h => impossible (Or.inl h),k,start,by omega,by omega,dirs⟩

theorem Model.arc_angle_lt_eight (M : Model V) (large : 35 ≤ Fintype.card V)
    (pos : M.Positive) {a b v : V} (hab : a ≠ b) (band : M.Banded a)
    (arc : ∃ r, M.Fits b (0,r)) (hv : b ≠ v) : M.ang b a v < 8 := by
  obtain ⟨forbid,k,_,lo,hi,dirs⟩ := M.anchor_of_thirtyfive large pos hab band arc
  let N := M.align a b
  have zero : N.coord 0 a b = 0 := by
    rw [Model.coord, show N.bin a b = 0 from M.align_bin a b]
    simp [offset,N,Model.align]
  have back : N.coord 0 b a = 11 := by
    rw [N.coord_reverse_low 0 hab (by rw [zero]; norm_num),zero,zero_add]
  have d : k.val ≤ (N.bin b v).val ∧ (N.bin b v).val ≤ k.val + 9 := dirs v hv
  have label : offset 0 (N.bin b v) = (N.bin b v).val := by
    simp only [offset, Fin.val_zero]
    omega
  have l : (3:ℝ) ≤ (offset 0 (N.bin b v) : ℝ) := by exact_mod_cast (show 3 ≤ offset 0 (N.bin b v) by omega)
  have h : (offset 0 (N.bin b v) : ℝ) ≤ 18 := by exact_mod_cast (show offset 0 (N.bin b v) ≤ 18 by omega)
  have strict : 3 < N.coord 0 b v := by
    by_contra! small
    apply forbid
    intro w hw
    have dw : k.val ≤ (N.bin b w).val ∧ (N.bin b w).val ≤ k.val + 9 := dirs w hw
    have high : (offset 0 (N.bin b v) : ℝ) ≤ 3 := (N.coord_mem 0 b v).1.trans small
    have b₀ : offset 0 (N.bin b v) ≤ 3 := by exact_mod_cast high
    have last : (N.bin b w).val ≠ 12 := by
      intro he
      have gap : offset (N.bin b v) (N.bin b w) = 9 := by
        rw [show N.bin b v = 3 from Fin.ext (by omega), show N.bin b w = 12 from Fin.ext he]
        rfl
      have drop := N.fract_descends hv hw gap
      unfold Model.coord at small
      linarith [Int.fract_nonneg (N.raw b w)]
    exact (by decide +kernel : ∀ d : Sector, 3 ≤ d.val → d.val < 12 →
      has (0,2) d = true) (N.bin b w) (by omega) (by omega)
  change N.ang b a v < 8
  rw [N.ang_coord 0 hab.symm hv, back, circleDist]
  exact min_lt_of_left_lt (abs_lt.mpr (by constructor <;> linarith [(N.coord_mem 0 b v).1, (N.coord_mem 0 b v).2]))

/-- A 35-point planar counterexample must contain one point a and ten
other points b at each of which every ray makes strictly less than 8π/11 with ba. -/
theorem ten_angles_of_thirtyfive {W : Type*} [Fintype W] (p : W → ℂ)
    (hp : Function.Injective p) (large : 35 ≤ Fintype.card W)
    (h : ∀ u v w, u ≠ v → u ≠ w → v ≠ w →
      EuclideanGeometry.angle (p v) (p u) (p w) < 9 * Real.pi / 11) :
    ∃ a : W, ∃ s : Finset W, s.card = 10 ∧ a ∉ s ∧ ∀ b ∈ s, ∀ v, b ≠ v →
      EuclideanGeometry.angle (p a) (p b) (p v) < 8 * Real.pi / 11 := by
  obtain ⟨M,pos,e⟩ := positive_of_complex p hp h
  obtain ⟨a,_,s,_,_,only,ha,_,size,_,_,outside,_⟩ := M.tight_of_thirtyfive large
  refine ⟨a,s,size,outside,?_⟩
  intro b hb v hv
  have hab : a ≠ b := fun eq => outside (eq.symm ▸ hb)
  have bound := M.arc_angle_lt_eight large pos hab ((only a).mpr rfl) ((ha b).mp hb) hv
  rw [e, scaled, div_lt_iff₀ Real.pi_pos] at bound
  linarith

end Prize.JSP404.Sector22
