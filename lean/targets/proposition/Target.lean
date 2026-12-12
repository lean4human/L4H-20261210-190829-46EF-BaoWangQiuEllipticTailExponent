import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Topology.Order.IsLUB

open scoped BigOperators

/-- The coefficient polynomial from equation (3.2). -/
noncomputable def BaoWangQiuEllipticTail.g6 (k : ℕ) (a : ℝ) : ℝ :=
  a * (∏ j ∈ Finset.range k, (a + j)) * (∏ j ∈ Finset.range k, (1 - a + j))

/-- The polynomial truncated after index n, inclusive. -/
noncomputable def BaoWangQiuEllipticTail.S (n : ℕ) (a : ℝ) : ℝ :=
  ∑ k ∈ Finset.range (n + 1),
    BaoWangQiuEllipticTail.g6 k a / ((k + 1 : ℝ) * (Nat.factorial k : ℝ) ^ 2)

/-- The parameter exponent from equation (3.6). -/
noncomputable def BaoWangQiuEllipticTail.lambda10 (n : ℕ) (a : ℝ) : ℝ :=
  a / (1 - a) *
    ((Real.sin (Real.pi * a) + Real.pi * (1 - a) * Real.cos (Real.pi * a) -
        Real.pi * (1 - a) ^ 2 * deriv (BaoWangQiuEllipticTail.S n) a) /
      (Real.sin (Real.pi * a) - Real.pi * (1 - a) * BaoWangQiuEllipticTail.S n a))

/-- Open problem 3.5(2) for positive truncation orders. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n → IsLUB (BaoWangQiuEllipticTail.lambda10 n '' Set.Ioc 0 (1 / 2)) 2
