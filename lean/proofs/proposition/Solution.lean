-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.ArithSums.HannaLaurentDivisorFormula

open D5.S3.ArithSums.HannaLaurentRowSums
open D5.S3.ArithSums.HannaLaurentDivisorFormula

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  have hpos : 0 < n := by omega
  have h₃ := (divisor_formula n hpos).2.2.2.2.1 hn
  simpa only [wishpool_target_prop, series, HahnSeries.SummableFamily.coeff_hsum,
    family, HahnSeries.SummableFamily.coe_mk, summand, z, Nat.cast_ofNat] using h₃
