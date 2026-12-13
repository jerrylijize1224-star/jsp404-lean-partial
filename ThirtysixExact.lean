import Prize.JSP404.ThirtysevenExact
import Prize.JSP404.Sector22StarGeometry
import Prize.JSP404.Sector22StarAssembly

/-! For 36 vertices the only possible sizes under the strict angle bound
would be 10, 24 and 2. The last two vertices would both be banded.
Aligning their common edge gives an incompatible selection of 24 states. -/
namespace Prize.JSP404
open Sector22

theorem Sector22.Model.no_two_banded {V : Type*} [Fintype V] (M : Model V)
    {a b : V} (hab : a ≠ b) (ha : M.Banded a) (hb : M.Banded b)
    (large : 36 ≤ Fintype.card V) : False := by
  classical
  let N := M.align a b
  obtain ⟨left, right⟩ := M.align_pair hab ha hb
  obtain ⟨s, size, hs⟩ := N.other_vertices hab ha hb large
  obtain ⟨f,hf⟩ := TwoStars.realize N hab (M.align_bin a b) left right s hs
  exact TwoStars.impossible _ (TwoStars.of_vertices f hf (by simpa using size))

theorem Sector22.Model.card_le_thirtyfive {V : Type*} [Fintype V] (M : Model V) :
    Fintype.card V ≤ 35 := by
  classical
  by_contra! large
  let A (u : V) := ∃ r, M.Fits u (0, r)
  let B (u : V) := ∃ m, M.Fits u (middle m)
  let rest := Finset.univ.filter (fun u => ¬ A u)
  have ha := M.arc_card (Finset.univ.filter A) (fun u h => (Finset.mem_filter.mp h).2)
  have hb := M.middle_card_le_twentyfour (rest.filter B) (fun u h => (Finset.mem_filter.mp h).2)
  have hc : (rest.filter (fun u => ¬ B u)).card ≤ 1 := by
    have band (u : V) (hu : u ∈ rest.filter (fun u => ¬ B u)) : M.Banded u := by
      obtain ⟨hr, hn⟩ := Finset.mem_filter.mp hu
      obtain ⟨_,star⟩ :=
        ((M.classify u).resolve_left (Finset.mem_filter.mp hr).2).resolve_left hn
      exact fun _ _ hv hw => M.star_band star hv hw
    apply Finset.card_le_one.mpr
    intro u hu v hv
    by_contra hne
    exact M.no_two_banded hne (band u hu) (band v hv) large
  have h₁ := Finset.card_filter_add_card_filter_not (s := Finset.univ) A
  have h₂ := Finset.card_filter_add_card_filter_not (s := rest) B
  change (Finset.univ.filter A).card + rest.card = Fintype.card V at h₁
  omega

theorem guaranteedAngle_nine_pi_elevenths_of_thirtysix {N : ℕ} (hn : 36 ≤ N) :
    GuaranteedAngle N (9 * Real.pi / 11) := by
  classical
  intro s hs
  let e := Complex.orthonormalBasisOneI.repr.symm
  let p (u : s) : ℂ := e (u : Plane)
  have hp : Function.Injective p := e.injective.comp Subtype.val_injective
  by_contra h
  have ha : ∀ u v w : s, u ≠ v → u ≠ w → v ≠ w →
      EuclideanGeometry.angle (p v) (p u) (p w) < 9 * Real.pi / 11 := by
    intro u v w huv huw hvw
    have hh : EuclideanGeometry.angle (v : Plane) (u : Plane) (w : Plane) < 9 * Real.pi / 11 := by
      apply lt_of_not_ge
      intro hx
      exact h ⟨v, v.property, u, u.property, w, w.property,
        (fun h => huv (Subtype.ext h.symm)), (fun h => hvw (Subtype.ext h)),
        (fun h => huw (Subtype.ext h)), hx⟩
    change InnerProductGeometry.angle (e (v : Plane) - e (u : Plane)) (e (w : Plane) - e (u : Plane)) < _
    rw [← map_sub, ← map_sub]
    change InnerProductGeometry.angle (e.toLinearIsometry ((v : Plane) - u)) (e.toLinearIsometry ((w : Plane) - u)) < _
    rwa [e.toLinearIsometry.angle_map]
  obtain ⟨M⟩ := model_of_complex p hp ha
  have bound := M.card_le_thirtyfive
  simp only [Fintype.card_coe, hs] at bound
  omega

/-- Restrict a 37-point counterexample at each larger threshold to 36 points. -/
theorem thirtysix_isSharpBound : IsSharpBound 36 (9 * Real.pi / 11) := by
  obtain ⟨hl, hu, _, above⟩ := thirtyseven_isSharpBound
  exact ⟨hl, hu, guaranteedAngle_nine_pi_elevenths_of_thirtysix le_rfl,
    fun b hb h => above b hb (h.mono_card (by decide))⟩

theorem alpha_thirtysix : alpha 36 = 9 * Real.pi / 11 := thirtysix_isSharpBound.alpha_eq

end Prize.JSP404
