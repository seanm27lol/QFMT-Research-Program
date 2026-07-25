import QFMT.EllipticCharge
import Mathlib.Tactic.FinCases

/-!
# Matrix-composition checks at the numerical boundary

This file records the identity, order, and inverse-composition laws of the
selected numerical matrix.  Matrix multiplication here is only the numerical
shadow expected from composition of normalized integral transforms.  No
kernel, convolution, derived pushforward, or Fourier--Mukai functor is
constructed, so these theorems do not establish a kernel identity.
-/

namespace QFMT

open scoped Matrix

/-- The inverse matrix to the selected numerical Poincaré matrix. -/
def numericalPoincareInverseMatrix : Matrix (Fin 2) (Fin 2) ℤ :=
  !![0, -1; 1, 0]

/-- The inverse matrix is the negative of the forward matrix. -/
@[simp]
theorem numericalPoincareInverseMatrix_eq_neg :
    numericalPoincareInverseMatrix = -numericalPoincareMatrix := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [numericalPoincareMatrix, numericalPoincareInverseMatrix]

/-- The forward numerical matrix followed by its inverse is the identity. -/
@[simp]
theorem numericalPoincareMatrix_mul_inverse :
    numericalPoincareMatrix * numericalPoincareInverseMatrix = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [numericalPoincareMatrix, numericalPoincareInverseMatrix,
      Matrix.mul_apply, Fin.sum_univ_two]

/-- The inverse numerical matrix followed by the forward matrix is the identity. -/
@[simp]
theorem numericalPoincareInverseMatrix_mul :
    numericalPoincareInverseMatrix * numericalPoincareMatrix = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [numericalPoincareMatrix, numericalPoincareInverseMatrix,
      Matrix.mul_apply, Fin.sum_univ_two]

/-- Squaring the selected numerical matrix gives minus the identity. -/
@[simp]
theorem numericalPoincareMatrix_sq :
    numericalPoincareMatrix * numericalPoincareMatrix =
      !![-1, 0; 0, -1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [numericalPoincareMatrix, Matrix.mul_apply, Fin.sum_univ_two]

/-- Four matrix compositions return the identity. -/
@[simp]
theorem numericalPoincareMatrix_fourth :
    numericalPoincareMatrix ^ 4 = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [pow_succ, numericalPoincareMatrix, Matrix.mul_apply,
      Fin.sum_univ_two]

/-- Matrix of the alternating rank--degree pairing. -/
def numericalChargePairingMatrix : Matrix (Fin 2) (Fin 2) ℤ :=
  !![0, 1; -1, 0]

/-- The column-coordinate matrix preserves the pairing matrix. -/
theorem numericalPoincareMatrix_preserves_pairing :
    (numericalPoincareMatrix)ᵀ * numericalChargePairingMatrix *
        numericalPoincareMatrix =
      numericalChargePairingMatrix := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [numericalPoincareMatrix, numericalChargePairingMatrix,
      Matrix.mul_apply, Fin.sum_univ_two]

/-- The inverse matrix uses the opposite square-root-of-minus-one convention. -/
@[simp]
theorem numericalPoincareInverseMatrix_det :
    numericalPoincareInverseMatrix.det = 1 := by
  norm_num [numericalPoincareInverseMatrix, Matrix.det_fin_two_of]

end QFMT
