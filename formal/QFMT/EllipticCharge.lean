import QFMT.Specification
import Mathlib.Algebra.Group.TransferInstance
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases

/-!
# Exact algebra of the selected rank--degree action

This file proves the integral and modular algebra of the convention
`(r, d) ↦ (d, -r)`.  These results are unconditional statements about an
explicit coordinate map.  They do not assert that a geometric
Fourier--Mukai transform induces that map.
-/

namespace QFMT

open scoped Matrix

/-- Coordinate equivalence used to transport the additive group structure. -/
def numericalChargeProdEquiv : NumericalCharge ≃ ℤ × ℤ where
  toFun q := (q.rank, q.degree)
  invFun q := ⟨q.1, q.2⟩
  left_inv q := by cases q; rfl
  right_inv q := rfl

instance numericalChargeAddCommGroup : AddCommGroup NumericalCharge :=
  numericalChargeProdEquiv.addCommGroup

@[simp] theorem NumericalCharge.rank_zero : (0 : NumericalCharge).rank = 0 := rfl
@[simp] theorem NumericalCharge.degree_zero : (0 : NumericalCharge).degree = 0 := rfl
@[simp] theorem NumericalCharge.rank_add (q p : NumericalCharge) :
    (q + p).rank = q.rank + p.rank := rfl
@[simp] theorem NumericalCharge.degree_add (q p : NumericalCharge) :
    (q + p).degree = q.degree + p.degree := rfl
@[simp] theorem NumericalCharge.rank_neg (q : NumericalCharge) :
    (-q).rank = -q.rank := rfl
@[simp] theorem NumericalCharge.degree_neg (q : NumericalCharge) :
    (-q).degree = -q.degree := rfl

/-- The inverse coordinate formula to `numericalPoincareAction`. -/
def numericalPoincareInverse (q : NumericalCharge) : NumericalCharge :=
  ⟨-q.degree, q.rank⟩

/-- Coordinatewise negation on the integral charge lattice. -/
def negateNumericalCharge (q : NumericalCharge) : NumericalCharge :=
  ⟨-q.rank, -q.degree⟩

@[simp]
theorem numericalPoincareInverse_action (q : NumericalCharge) :
    numericalPoincareInverse (numericalPoincareAction q) = q := by
  ext <;> simp [numericalPoincareInverse, numericalPoincareAction]

@[simp]
theorem numericalPoincareAction_inverse (q : NumericalCharge) :
    numericalPoincareAction (numericalPoincareInverse q) = q := by
  ext <;> simp [numericalPoincareInverse, numericalPoincareAction]

/-- The selected integral action packaged as an additive automorphism. -/
def numericalPoincareEquiv : NumericalCharge ≃+ NumericalCharge where
  toFun := numericalPoincareAction
  invFun := numericalPoincareInverse
  left_inv := numericalPoincareInverse_action
  right_inv := numericalPoincareAction_inverse
  map_add' q p := by
    ext <;> simp [numericalPoincareAction, add_comm]

@[simp]
theorem numericalPoincareAction_sq (q : NumericalCharge) :
    numericalPoincareAction (numericalPoincareAction q) =
      negateNumericalCharge q := by
  rfl

@[simp]
theorem negateNumericalCharge_eq_neg (q : NumericalCharge) :
    negateNumericalCharge q = -q := by
  rfl

@[simp]
theorem numericalPoincareAction_fourth (q : NumericalCharge) :
    numericalPoincareAction
        (numericalPoincareAction
          (numericalPoincareAction (numericalPoincareAction q))) = q := by
  ext <;> simp [numericalPoincareAction]

/-- The matrix of `(r, d) ↦ (d, -r)` on column coordinates. -/
def numericalPoincareMatrix : Matrix (Fin 2) (Fin 2) ℤ :=
  !![0, 1; -1, 0]

/-- The matrix definition uses column-vector rank--degree coordinates. -/
@[simp]
theorem numericalPoincareMatrix_mulVec (q : NumericalCharge) :
    numericalPoincareMatrix *ᵥ ![q.rank, q.degree] =
      ![(numericalPoincareAction q).rank,
        (numericalPoincareAction q).degree] := by
  ext i
  fin_cases i <;>
    simp [numericalPoincareMatrix, numericalPoincareAction,
      Matrix.mulVec, dotProduct, Fin.sum_univ_two]

/-- The selected matrix has determinant one. -/
@[simp]
theorem numericalPoincareMatrix_det :
    numericalPoincareMatrix.det = 1 := by
  norm_num [numericalPoincareMatrix, Matrix.det_fin_two_of]

/-- The standard alternating form on rank--degree coordinates. -/
def chargeSymplecticForm (q p : NumericalCharge) : ℤ :=
  q.rank * p.degree - q.degree * p.rank

/-- The selected coordinate action preserves the alternating form. -/
@[simp]
theorem numericalPoincareAction_preserves_symplectic
    (q p : NumericalCharge) :
    chargeSymplecticForm (numericalPoincareAction q)
        (numericalPoincareAction p) =
      chargeSymplecticForm q p := by
  simp [chargeSymplecticForm, numericalPoincareAction]
  ring

/-- The inverse formula on the modular charge coordinates. -/
def finitePoincareInverse (n : ℕ) (q : FiniteCharge n) : FiniteCharge n :=
  (-q.2, q.1)

@[simp]
theorem finitePoincareInverse_action (n : ℕ) (q : FiniteCharge n) :
    finitePoincareInverse n (finitePoincareAction n q) = q := by
  simp [finitePoincareInverse, finitePoincareAction]

@[simp]
theorem finitePoincareAction_inverse (n : ℕ) (q : FiniteCharge n) :
    finitePoincareAction n (finitePoincareInverse n q) = q := by
  simp [finitePoincareInverse, finitePoincareAction]

/-- The modular action packaged as an additive automorphism. -/
def finitePoincareEquiv (n : ℕ) : FiniteCharge n ≃+ FiniteCharge n where
  toFun := finitePoincareAction n
  invFun := finitePoincareInverse n
  left_inv := finitePoincareInverse_action n
  right_inv := finitePoincareAction_inverse n
  map_add' q p := by
    ext <;> simp [finitePoincareAction, add_comm]

@[simp]
theorem finitePoincareAction_sq (n : ℕ) (q : FiniteCharge n) :
    finitePoincareAction n (finitePoincareAction n q) = (-q.1, -q.2) := by
  simp [finitePoincareAction]

@[simp]
theorem finitePoincareAction_fourth (n : ℕ) (q : FiniteCharge n) :
    finitePoincareAction n
        (finitePoincareAction n
          (finitePoincareAction n (finitePoincareAction n q))) = q := by
  simp [finitePoincareAction]

/-- The standard alternating form after reduction modulo `n`. -/
def finiteChargeSymplecticForm (n : ℕ)
    (q p : FiniteCharge n) : ZMod n :=
  q.1 * p.2 - q.2 * p.1

/-- The modular action preserves the reduced alternating form for every `n`. -/
@[simp]
theorem finitePoincareAction_preserves_symplectic
    (n : ℕ) (q p : FiniteCharge n) :
    finiteChargeSymplecticForm n (finitePoincareAction n q)
        (finitePoincareAction n p) =
      finiteChargeSymplecticForm n q p := by
  simp [finiteChargeSymplecticForm, finitePoincareAction]
  ring

/--
At modulus zero Mathlib defines `ZMod 0` to be `ℤ`, so the charge model is
definitionally the integral lattice rather than a finite type.
-/
def finiteChargeZeroEquiv : FiniteCharge 0 ≃ ℤ × ℤ :=
  Equiv.refl _

/-- Reduction at modulus zero is an additive equivalence with the integral lattice. -/
def reduceChargeEquivZero : NumericalCharge ≃+ FiniteCharge 0 where
  toFun := reduceCharge 0
  invFun q := ⟨q.1, q.2⟩
  left_inv q := by cases q; rfl
  right_inv q := rfl
  map_add' q p := by
    ext <;> simp [reduceCharge]

/-- The API value `FiniteCharge 0` is infinite. -/
theorem finiteCharge_zero_infinite : Infinite (FiniteCharge 0) :=
  inferInstance

/-- The API value `FiniteCharge 1` is trivial. -/
theorem finiteCharge_one_subsingleton : Subsingleton (FiniteCharge 1) :=
  inferInstance

/-- The trivial modulus-one charge type has a canonical unique element. -/
instance finiteChargeOneUnique : Unique (FiniteCharge 1) where
  default := 0
  uniq q := Subsingleton.elim q 0

/-- Every charge is zero at modulus one. -/
@[simp]
theorem finiteCharge_one_eq_zero (q : FiniteCharge 1) :
    q = (0, 0) :=
  Subsingleton.elim _ _

/-- Consequently the modulus-one action is the identity on its sole element. -/
@[simp]
theorem finitePoincareAction_one (q : FiniteCharge 1) :
    finitePoincareAction 1 q = q :=
  Subsingleton.elim _ _

/-- For `n ≠ 1`, and hence in particular for `n ≥ 2`, the charge type is nontrivial. -/
theorem finiteCharge_nontrivial (n : ℕ) (h : n ≠ 1) :
    Nontrivial (FiniteCharge n) := by
  haveI : Nontrivial (ZMod n) := ZMod.nontrivial_iff.mpr h
  infer_instance

/-- For a nonzero modulus, the finite charge model has exactly `n²` elements. -/
theorem finiteCharge_card (n : ℕ) [NeZero n] :
    Fintype.card (FiniteCharge n) = n ^ 2 := by
  simp [FiniteCharge, Fintype.card_prod, ZMod.card, pow_two]

/-- Every operational modulus `n ≥ 2` gives a finite nontrivial charge model. -/
theorem finiteCharge_operational (n : ℕ) (h : 2 ≤ n) :
    Finite (FiniteCharge n) ∧ Nontrivial (FiniteCharge n) := by
  have hn0 : n ≠ 0 := Nat.ne_of_gt (lt_of_lt_of_le Nat.zero_lt_two h)
  have hn1 : n ≠ 1 := Nat.ne_of_gt (lt_of_lt_of_le Nat.one_lt_two h)
  letI : NeZero n := ⟨hn0⟩
  exact ⟨inferInstance, finiteCharge_nontrivial n hn1⟩

end QFMT
