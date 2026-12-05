import Prize.JSP404.FortyExact
import Prize.JSP404.Sector22MiddleSelection
import Prize.JSP404.Sector22TriangleCore
import Prize.JSP404.Sector22Packing

/-! The seven-row triangle obstruction improves the middle-family capacity to
26, giving the sharp 39-point value in Sendov's first band above 32. -/
namespace Prize.JSP404
open Sector22

private theorem coreRow_injective (g : Fin 44) : Function.Injective (coreRow g) := by
  have checked : ∀ (t : Fin 44) (i j : Fin 7), coreRow t i = coreRow t j → i = j := by
    decide +kernel
  exact fun _ _ h => checked g _ _ h

theorem Sector22.Model.middle_card_le_twentysix {V : Type*} (M : Model V) (s : Finset V)
    (hs : ∀ u ∈ s, ∃ m, M.Fits u (middle m)) : s.card ≤ 26 := by
  classical
  by_contra! h
  obtain ⟨t, hts, ht⟩ := Finset.exists_subset_card_eq (show 27 ≤ s.card by omega)
  obtain ⟨rows, v, _, fits, pair, holes⟩ :=
    M.middle_selection t ht (fun u hu => hs u (hts hu))
  apply packing_impossible rows pair holes
  intro g hin
  let pick (i : Fin 7) : rows := ⟨coreRow g i, hin i⟩
  have hp : Function.Injective pick := fun _ _ e =>
    coreRow_injective g (congrArg Subtype.val e)
  exact M.no_coreRow g (fun i => v (pick i)) (v.injective.comp hp) (fun i => fits (pick i))

theorem Sector22.Model.card_le_thirtyeight {V : Type*} [Fintype V] (M : Model V) :
    Fintype.card V ≤ 38 := by
  classical
  let A (u : V) := ∃ r, M.Fits u (0, r)
  let B (u : V) := ∃ m, M.Fits u (middle m)
  let rest := Finset.univ.filter (fun u => ¬ A u)
  have ha := M.arc_card (Finset.univ.filter A) (fun u h => (Finset.mem_filter.mp h).2)
  have hb := M.middle_card_le_twentysix (rest.filter B) (fun u h => (Finset.mem_filter.mp h).2)
  have hc := M.star_card (rest.filter (fun u => ¬ B u)) (by
    intro u hu
    obtain ⟨hr, hn⟩ := Finset.mem_filter.mp hu
    exact ((M.classify u).resolve_left (Finset.mem_filter.mp hr).2).resolve_left hn)
  have h₁ := Finset.card_filter_add_card_filter_not (s := Finset.univ) A
  have h₂ := Finset.card_filter_add_card_filter_not (s := rest) B
  change (Finset.univ.filter A).card + rest.card = Fintype.card V at h₁
  omega

theorem guaranteedAngle_nine_pi_elevenths_of_thirtynine {N : ℕ} (hn : 39 ≤ N) :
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
  have bound := M.card_le_thirtyeight
  simp only [Fintype.card_coe, hs] at bound
  omega

/-- Restrict any 40-point counterexample at a larger threshold to 39 points. -/
theorem thirtynine_isSharpBound : IsSharpBound 39 (9 * Real.pi / 11) := by
  obtain ⟨hl, hu, _, above⟩ := forty_isSharpBound
  exact ⟨hl, hu, guaranteedAngle_nine_pi_elevenths_of_thirtynine le_rfl,
    fun b hb h => above b hb (h.mono_card (by decide))⟩

theorem alpha_thirtynine : alpha 39 = 9 * Real.pi / 11 := thirtynine_isSharpBound.alpha_eq

end Prize.JSP404
