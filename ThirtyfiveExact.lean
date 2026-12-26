import Prize.JSP404.Sector22TwoCases35
import Prize.JSP404.Sector22Four35
import Prize.JSP404.Sector22Three35

/-! The sharp angle at 35 points. The numerical value is from Sendov,
Acta Math. Hungar. 69 (1995), Theorem 4.1. Here a finite geometric reduction
and three checked refutations give the lower bound. Restriction from
36 points gives sharpness for every larger angle. -/
namespace Prize.JSP404
open Sector22.Single35

theorem thirtyfive_isSharpBound : IsSharpBound 35 (9 * Real.pi / 11) := by
  by_contra h
  rcases thirtyfive_remaining_cases h with h3 | h4
  · exact h3.elim (fun X => Case3.impossible X)
  · exact h4.elim (fun X => Case4.impossible X)

theorem guaranteedAngle_nine_pi_elevenths_of_thirtyfive {N : ℕ} (hn : 35 ≤ N) :
    GuaranteedAngle N (9 * Real.pi / 11) :=
  thirtyfive_isSharpBound.2.2.1.mono_card hn

theorem alpha_thirtyfive : alpha 35 = 9 * Real.pi / 11 :=
  thirtyfive_isSharpBound.alpha_eq

end Prize.JSP404
