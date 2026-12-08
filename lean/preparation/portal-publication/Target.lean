import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Order.Field.Rat

open scoped BigOperators

/-- The physicists' Hermite polynomial over the rationals. -/
noncomputable def SheppardA381737.hermite (k : ℕ) : Polynomial ℚ :=
  ∑ r ∈ Finset.range (k / 2 + 1), Polynomial.monomial (k - 2 * r)
    ((-1 : ℚ) ^ r * k.factorial * 2 ^ (k - 2 * r) /
      (r.factorial * (k - 2 * r).factorial))

/-- The coefficient at exponent j maximizes the absolute value over the full row. -/
def SheppardA381737.isAbsMax (k j : ℕ) : Prop :=
  j ≤ k ∧ ∀ i : ℕ, i ≤ k →
    |(SheppardA381737.hermite k).coeff i| ≤ |(SheppardA381737.hermite k).coeff j|

def SheppardA381737.hasExactlyTwo (k : ℕ) : Prop :=
  ∃ u v : ℕ, u < v ∧ ∀ j : ℕ, SheppardA381737.isAbsMax k j ↔ j = u ∨ j = v

/-- The closed form evaluated with integer coefficients and a natural exponent. -/
def SheppardA381737.a (n : ℕ) : ℤ :=
  2 * (n : ℤ) * ((n : ℤ) + 2) + ((n : ℤ) + 1) * (-1 : ℤ) ^ (n + 1)

/-- OEIS A381737 Conjecture 1, with its positive one-based enumeration. -/
def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 1 ≤ n → 0 < SheppardA381737.a n) ∧
  (∀ n m : ℕ, 1 ≤ n → n < m → SheppardA381737.a n < SheppardA381737.a m) ∧
  ∀ k : ℕ, SheppardA381737.hasExactlyTwo k ↔
    ∃! n : ℕ, 1 ≤ n ∧ (k : ℤ) = SheppardA381737.a n
