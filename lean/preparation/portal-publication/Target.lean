import Mathlib

def wishpool_target_prop : Prop :=
  ∃ n : ℕ, 0 < n ∧ n.primeFactors.card = 3 ∧
    ∃ f : Polynomial ℤ, ∀ (j : ℕ) (hj : j < n.divisors.card),
      f.eval (j : ℤ) =
        ((n.divisors.sort (· ≤ ·)).get
          ⟨j, by simpa only [Finset.length_sort] using hj⟩ : ℤ)
