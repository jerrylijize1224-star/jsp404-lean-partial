import Prize.JSP404.Sector24Cycle
import Prize.JSP404.EquallySpacedBinaryAxes
import Prize.JSP404.Sharpness

/-! The sharp angle at 61 and 62 points, from Sendov (1995), Theorem 4.1.
We use finite colorings, a change of angular origin and a strict
cycle of edge fractions for the lower bound. The six-level binary
construction gives the matching upper bound. -/
namespace Prize.JSP404
namespace Sector24
open FiniteCliqueCertificate
variable {V : Type*} [Fintype V]

omit [Fintype V] in
theorem Model.link_of_fits (M : Model V) {u v : V} {i j : Index}
    (hu : M.Fits u (star i)) (hv : M.Fits v (star j)) (ne : u ≠ v) :
    link i j = true := by
  have h := hv u ne.symm
  rw [M.bin_reverse ne] at h
  exact link_of_labels _ _ _ (hu v ne) h

/-- Assign one row to each selected special point. Distinct points cannot
share a row because reversing their joining edge adds twelve bins. -/
theorem Model.special_indices (M : Model V) (s : Finset V)
    (hs : ∀ u ∈ s, M.Special u) :
    ∃ (t : Finset Index) (f : V → Index), t.card = s.card ∧ Clique link t ∧
      (∀ i ∈ t, ∃ u ∈ s, f u = i ∧ M.Fits u (star i)) ∧
      (∀ u ∉ s, f u = 24) := by
  classical
  let f (u : V) := if h : u ∈ s then Classical.choose (M.star_of_special (hs u h)) else 24
  have hf (u : V) (hu : u ∈ s) : M.Fits u (star (f u)) := by
    simp [f,hu]
    exact Classical.choose_spec (M.star_of_special (hs u hu))
  have inj : Set.InjOn f (s : Set V) := by
    intro u hu v hv he
    by_contra ne
    have h := M.link_of_fits (hf u hu) (hf v hv) ne
    rw [he,link_irrefl] at h
    contradiction
  refine ⟨s.image f,f,Finset.card_image_iff.mpr inj, ?_, ?_, ?_⟩
  · intro i hi j hj ne
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp hi
    obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp hj
    exact M.link_of_fits (hf u hu) (hf v hv) (fun eq => ne (congrArg f eq))
  · intro i hi
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp hi
    exact ⟨u,hu,rfl,hf u hu⟩
  · intro u h
    simp [f,h]

theorem Model.first_of_large (M : Model V) (large : 61 ≤ Fintype.card V) :
    ∃ (u : V) (r : Sector), M.Special u ∧ M.Fits u (11,r) := by
  obtain ⟨t,_,size,cl,models,_⟩ := M.special_indices M.specials (fun u => (M.mem_specials u).mp)
  have ex : ∃ i ∈ t, i.val < 24 := by
    by_contra! h
    have bound := later_bound t (fun i hi => mem_later i (h i hi)) cl
    have need := M.special_budget
    omega
  obtain ⟨i,hi,low⟩ := ex
  obtain ⟨u,hu,_,fit⟩ := models i hi
  have he : star i = (11,⟨i.val,low⟩) := by
    simp only [star,Prod.mk.injEq,Fin.ext_iff]
    constructor <;> norm_num <;> omega
  rw [he] at fit
  exact ⟨u,_,(M.mem_specials u).mp hu,fit⟩

/-- Either the distinguished point is special, or all ten special points
would be neighbors of its row. Nine neighbors force the entire circuit. -/
theorem Model.no_second_of_large (M : Model V) (large : 61 ≤ Fintype.card V)
    {u : V} (fit : M.Fits u (12,0)) : False := by
  classical
  have anchor : M.Fits u (star 24) := fit
  obtain ⟨t,f,size,cl,models,out⟩ := M.special_indices (M.specials.erase u)
    (fun v hv => (M.mem_specials v).mp (Finset.mem_of_mem_erase hv))
  have sub : ∀ i ∈ t, i ∈ around := by
    intro i hi
    obtain ⟨v,hv,_,hfit⟩ := models i hi
    exact mem_around i (M.link_of_fits anchor hfit (Finset.ne_of_mem_erase hv).symm)
  have bound := around_bound t sub cl
  have need := M.special_budget
  have hu : u ∈ M.specials := by
    by_contra h
    rw [Finset.erase_eq_of_notMem h] at size
    omega
  have count := Finset.card_erase_add_one hu
  have forced := route_forced t sub cl (by omega)
  apply Circuit.impossible M f
  intro i
  rcases Circuit.mem i with he | hi
  · rw [he]
    exact ⟨u,out u (Finset.notMem_erase _ _),(M.mem_specials u).mp hu,anchor⟩
  · obtain ⟨v,hv,eq,hf⟩ := models _ (forced _ hi)
    exact ⟨v,eq,(M.mem_specials v).mp (Finset.mem_of_mem_erase hv),hf⟩

theorem Model.card_le_sixty (M : Model V) : Fintype.card V ≤ 60 := by
  by_contra! large
  obtain ⟨u,r,hu,hf⟩ := M.first_of_large large
  obtain ⟨t,ht⟩ := M.rotate_first hu hf
  exact (M.shift t).no_second_of_large large ht

end Sector24

open Sector24

theorem guaranteedAngle_five_pi_sixths_of_sixtyone {N : ℕ} (hn : 61 ≤ N) :
    GuaranteedAngle N (5 * Real.pi / 6) := by
  rw [show 5 * Real.pi / 6 = 10 * Real.pi / 12 by ring]
  classical
  intro s hs
  let e := Complex.orthonormalBasisOneI.repr.symm
  let p (u : s) : ℂ := e (u : Plane)
  have hp : Function.Injective p := e.injective.comp Subtype.val_injective
  by_contra h
  have ha : ∀ u v w : s, u ≠ v → u ≠ w → v ≠ w →
      EuclideanGeometry.angle (p v) (p u) (p w) < 10 * Real.pi / 12 := by
    intro u v w huv huw hvw
    have hh : EuclideanGeometry.angle (v : Plane) (u : Plane) (w : Plane) < 10 * Real.pi / 12 := by
      apply lt_of_not_ge
      intro hx
      exact h ⟨v,v.property,u,u.property,w,w.property,
        (fun h => huv (Subtype.ext h.symm)),(fun h => hvw (Subtype.ext h)),
        (fun h => huw (Subtype.ext h)),hx⟩
    change InnerProductGeometry.angle (e (v : Plane)-e (u : Plane)) (e (w : Plane)-e (u : Plane)) < _
    rw [← map_sub, ← map_sub]
    change InnerProductGeometry.angle (e.toLinearIsometry ((v : Plane)-u)) (e.toLinearIsometry ((w : Plane)-u)) < _
    rwa [e.toLinearIsometry.angle_map]
  obtain ⟨M⟩ := model_of_complex p hp ha
  have bound := M.card_le_sixty
  simp only [Fintype.card_coe,hs] at bound
  omega

theorem sixtyone_sixtyfour_isSharpBound {N : ℕ} (h₁ : 61 ≤ N) (h₂ : N ≤ 64) :
    IsSharpBound N (5 * Real.pi / 6) := by
  refine ⟨by positivity, by linarith [Real.pi_pos],
    guaranteedAngle_five_pi_sixths_of_sixtyone h₁, ?_⟩
  intro b hb
  apply dyadic_not_guaranteed (n := 6) (by decide) (by norm_num; omega)
  norm_num
  linarith

theorem sixtyone_isSharpBound : IsSharpBound 61 (5 * Real.pi / 6) :=
  sixtyone_sixtyfour_isSharpBound (by decide) (by decide)

theorem sixtytwo_isSharpBound : IsSharpBound 62 (5 * Real.pi / 6) :=
  sixtyone_sixtyfour_isSharpBound (by decide) (by decide)

theorem alpha_sixtyone : alpha 61 = 5 * Real.pi / 6 :=
  sixtyone_isSharpBound.alpha_eq

theorem alpha_sixtytwo : alpha 62 = 5 * Real.pi / 6 :=
  sixtytwo_isSharpBound.alpha_eq

end Prize.JSP404
