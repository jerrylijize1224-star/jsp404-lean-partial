import Prize.JSP404.ThirtyeightExact
import Prize.JSP404.Sector22CoreExclusions37
import Prize.JSP404.Sector22Packing37

/-! A configuration with at least 37 points attains the 9π/11 angular bound.
The finite packing proof excludes 25 jointly realizable middle rows. -/
namespace Prize.JSP404
open Sector22

theorem Sector22.Model.middle_card_le_twentyfour {V : Type*} (M : Model V) (s : Finset V)
    (hs : ∀ u ∈ s, ∃ m, M.Fits u (middle m)) : s.card ≤ 24 := by
  classical
  by_contra! h
  obtain ⟨rows, v, hcard, fits, pair⟩ := M.selected_rows s hs
  apply Course37.impossible rows
  refine ⟨by omega, pair, ?_, ?_⟩
  · intro c g
    exact Cores38.no_selected_core M rows v fits c g (Cores38.excluded c)
  · intro c g
    exact M.no_rotated_rows rows v fits (Cores37.row c)
      (fun i j eq => Cores37.row_injective c i j eq) g (Cores37.excluded c)

theorem Sector22.Model.card_le_thirtysix {V : Type*} [Fintype V] (M : Model V) :
    Fintype.card V ≤ 36 := by
  classical
  let A (u : V) := ∃ r, M.Fits u (0, r)
  let B (u : V) := ∃ m, M.Fits u (middle m)
  let rest := Finset.univ.filter (fun u => ¬ A u)
  have ha := M.arc_card (Finset.univ.filter A) (fun u h => (Finset.mem_filter.mp h).2)
  have hb := M.middle_card_le_twentyfour (rest.filter B) (fun u h => (Finset.mem_filter.mp h).2)
  have hc := M.star_card (rest.filter (fun u => ¬ B u)) (by
    intro u hu
    obtain ⟨hr, hn⟩ := Finset.mem_filter.mp hu
    exact ((M.classify u).resolve_left (Finset.mem_filter.mp hr).2).resolve_left hn)
  have h₁ := Finset.card_filter_add_card_filter_not (s := Finset.univ) A
  have h₂ := Finset.card_filter_add_card_filter_not (s := rest) B
  change (Finset.univ.filter A).card + rest.card = Fintype.card V at h₁
  omega

theorem guaranteedAngle_nine_pi_elevenths_of_thirtyseven {N : ℕ} (hn : 37 ≤ N) :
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
  have bound := M.card_le_thirtysix
  simp only [Fintype.card_coe, hs] at bound
  omega

/-- Restrict a 38-point counterexample at each larger threshold to 37 points. -/
theorem thirtyseven_isSharpBound : IsSharpBound 37 (9 * Real.pi / 11) := by
  obtain ⟨hl, hu, _, above⟩ := thirtyeight_isSharpBound
  exact ⟨hl, hu, guaranteedAngle_nine_pi_elevenths_of_thirtyseven le_rfl,
    fun b hb h => above b hb (h.mono_card (by decide))⟩

theorem alpha_thirtyseven : alpha 37 = 9 * Real.pi / 11 := thirtyseven_isSharpBound.alpha_eq

end Prize.JSP404
