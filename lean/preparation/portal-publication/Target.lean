import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.HahnSeries.Summable

open scoped BigOperators

/-- OEIS A391810, COMMENT (C.4). Take the coefficient of the bilateral Laurent
sum by adding the finitely many contributions at the specified degree. -/
def wishpool_target_prop : Prop :=
  let monomial (j : ℤ) : LaurentSeries ℚ := HahnSeries.single j 1
  let T (n k : ℕ) : ℚ :=
    ∑ᶠ j : ℤ, (monomial j * (1 - monomial j) ^ ((n : ℤ) + j)).coeff (-(k : ℤ))
  ∀ n : ℕ, 3 ≤ n → T n 3 = (n : ℚ) * ((n : ℚ) - 3) / 2 + 2
