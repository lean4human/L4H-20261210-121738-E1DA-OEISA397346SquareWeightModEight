-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.ParametricExponentialSquareCongruence

open D5.S1.Recurrence.Residue.ParametricExponentialSquareCongruence

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro coeffs hSeries n hn
  have hSource :
      PowerSeries.mk (fun j => (coeffs j : ℚ)) =
        (PowerSeries.exp ℚ).subst (exponent 2 (fun j => (coeffs j : ℚ))) := by
    simpa only [a397346Exponent, exponent] using hSeries
  have hCoefficient : (coeffs n : ℚ) = (a 2 n : ℚ) :=
    ((source_iff 2 (by decide) (fun j => (coeffs j : ℚ))).mp hSource) n
  have hInteger : coeffs n = a 2 n := by
    exact_mod_cast hCoefficient
  rw [hInteger]
  exact residues_q2 n hn
