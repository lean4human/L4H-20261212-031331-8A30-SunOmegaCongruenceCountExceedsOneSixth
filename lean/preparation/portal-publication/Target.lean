import Mathlib

def wishpool_target_prop : Prop :=
  ∀ x : ℝ, 14 ≤ x →
    let qualifying := (Finset.Icc (1 : ℕ) ⌊x⌋₊).filter
      (fun (k : ℕ) => (6 : ℤ) ∣ (k : ℤ) - (ArithmeticFunction.cardFactors k : ℤ))
    x / 6 < (qualifying.card : ℝ)
