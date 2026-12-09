import Mathlib.Algebra.Algebra.Rat
import Mathlib.RingTheory.PowerSeries.Exp
import Mathlib.RingTheory.PowerSeries.Substitution

/-- The logarithmic input has coefficient zero in degree zero and `C n / n` otherwise. -/
noncomputable def hannaA156216LogarithmicInput {K : Type*} [Field K] [CharZero K]
    (C : ℕ → K) : PowerSeries K :=
  PowerSeries.mk fun n => if n = 0 then 0 else C n / (n : K)

/-- The literal formal exponential of the logarithmic input. -/
noncomputable def hannaA156216ExponentialSum {K : Type*} [Field K] [CharZero K]
    (C : ℕ → K) : PowerSeries K :=
  (PowerSeries.exp K).subst (hannaA156216LogarithmicInput C)

/-- All coefficients lie in the canonical image of the integers. -/
def hannaA156216IntegralSeries {K : Type*} [Field K] [CharZero K]
    (f : PowerSeries K) : Prop :=
  ∀ n, ∃ z : ℤ, PowerSeries.coeff n f = (z : K)

/-- Paul D. Hanna's second comment in OEIS A156216, internal revision 3. -/
def wishpool_target_prop : Prop :=
  ∀ (K : Type) (_ : Field K) (_ : CharZero K) (C : ℕ → K),
    hannaA156216IntegralSeries (hannaA156216ExponentialSum C) →
      hannaA156216IntegralSeries (hannaA156216ExponentialSum (fun n => C n ^ n))
