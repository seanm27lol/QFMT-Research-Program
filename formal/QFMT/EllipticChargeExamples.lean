import QFMT.EllipticFiniteDescent
import QFMT.EllipticKernelNumerics

/-!
# Sign-sensitive examples for the rank--degree action

These named examples mirror the frozen vectors consumed by the independent
exact checker in `models/elliptic`.
-/

namespace QFMT

@[simp]
theorem numerical_example_zero :
    numericalPoincareAction ⟨0, 0⟩ = ⟨0, 0⟩ := rfl

@[simp]
theorem numerical_example_sign_sensitive :
    numericalPoincareAction ⟨2, -3⟩ = ⟨-3, -2⟩ := rfl

@[simp]
theorem numerical_inverse_example_sign_sensitive :
    numericalPoincareInverse ⟨-3, -2⟩ = ⟨2, -3⟩ := rfl

@[simp]
theorem mod_two_example :
    finitePoincareAction 2 ((1, 0) : FiniteCharge 2) = (0, 1) := by
  decide

@[simp]
theorem mod_three_sign_example :
    finitePoincareAction 3 ((2, 1) : FiniteCharge 3) = (1, 1) := by
  decide

@[simp]
theorem modulus_one_collapses (q : FiniteCharge 1) :
    finitePoincareAction 1 q = (0, 0) := by
  exact finiteCharge_one_eq_zero _

@[simp]
theorem modulus_zero_is_integral :
    finitePoincareAction 0 ((2, -3) : FiniteCharge 0) = (-3, -2) := rfl

end QFMT
