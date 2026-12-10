import Mathlib

noncomputable def a397346Exponent (a : ℕ → ℤ) : PowerSeries ℚ :=
  PowerSeries.mk fun n =>
    if n = 0 then 0
    else if n = 1 then 1
    else
      (((2 : ℤ) : ℚ) * (n : ℚ) ^ 2 - 1) * (a n : ℚ) /
        (((2 : ℤ) : ℚ) * (n : ℚ) ^ 2)

def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℤ,
    PowerSeries.mk (fun n => (a n : ℚ)) =
      (PowerSeries.exp ℚ).subst (a397346Exponent a) →
    ∀ n : ℕ, 2 ≤ n →
      a n % 8 = if n % 4 = 2 then 4 else if n % 4 = 0 then 0 else 2
