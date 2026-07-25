import QFMT.EllipticCharge

/-!
# Reduction of the numerical charge action

The theorems here verify descent of the explicitly defined integral
rank--degree map to every modular charge model, and specialize it to the
modulus-two benchmark.

No geometric Fourier--Mukai functor is constructed in this file.  Therefore
these are numerical descent theorems, not a proof that a geometric transform
descends.
-/

namespace QFMT

/-- Coordinate reduction packaged as an additive homomorphism. -/
def reduceChargeAddHom (n : ℕ) : NumericalCharge →+ FiniteCharge n where
  toFun := reduceCharge n
  map_zero' := by ext <;> simp [reduceCharge]
  map_add' q p := by ext <;> simp [reduceCharge]

/-- The additive automorphisms form a commuting reduction square. -/
@[simp]
theorem reduceChargeAddHom_poincare (n : ℕ) (q : NumericalCharge) :
    reduceChargeAddHom n (numericalPoincareEquiv q) =
      finitePoincareEquiv n (reduceChargeAddHom n q) :=
  reduceCharge_numericalPoincareAction n q

/-- Reduction carries the integral alternating form to its modular form. -/
@[simp]
theorem reduceCharge_symplecticForm (n : ℕ) (q p : NumericalCharge) :
    finiteChargeSymplecticForm n (reduceCharge n q) (reduceCharge n p) =
      (chargeSymplecticForm q p : ZMod n) := by
  simp [finiteChargeSymplecticForm, reduceCharge, chargeSymplecticForm]

/-- Reduction also commutes with the explicit inverse coordinate formula. -/
@[simp]
theorem reduceCharge_numericalPoincareInverse (n : ℕ) (q : NumericalCharge) :
    reduceCharge n (numericalPoincareInverse q) =
      finitePoincareInverse n (reduceCharge n q) := by
  simp [reduceCharge, numericalPoincareInverse, finitePoincareInverse]

/-- The selected action descends to the modulus-two benchmark. -/
theorem benchmarkReduction_numericalPoincareAction (q : NumericalCharge) :
    reduceCharge benchmarkModulus (numericalPoincareAction q) =
      finitePoincareAction benchmarkModulus
        (reduceCharge benchmarkModulus q) :=
  reduceCharge_numericalPoincareAction benchmarkModulus q

/-- The selected inverse action descends to the modulus-two benchmark. -/
theorem benchmarkReduction_numericalPoincareInverse (q : NumericalCharge) :
    reduceCharge benchmarkModulus (numericalPoincareInverse q) =
      finitePoincareInverse benchmarkModulus
        (reduceCharge benchmarkModulus q) :=
  reduceCharge_numericalPoincareInverse benchmarkModulus q

/--
The forward and inverse maps remain mutually inverse after every reduction,
including Mathlib's edge-case API values `n = 0` and `n = 1`.
-/
theorem finiteDescent_forward_inverse (n : ℕ) (q : NumericalCharge) :
    finitePoincareInverse n
        (reduceCharge n (numericalPoincareAction q)) =
      reduceCharge n q := by
  rw [reduceCharge_numericalPoincareAction]
  exact finitePoincareInverse_action n (reduceCharge n q)

end QFMT
