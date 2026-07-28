import QFMT.EllipticCharge
import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum

/-!
# The integral cohomological Poincaré transform

This file carries out the invariant-cohomology calculation specified by
`spec/STRING_T_DUALITY_BRANCH.md`.  It is deliberately an exterior-algebra
calculation, not a construction of an elliptic curve, a Poincaré line bundle,
Grothendieck--Riemann--Roch, or a derived Fourier--Mukai functor.

The four degree-one generators are ordered

`e₁ < e₂ < ê₁ < ê₂`.

Coefficient extraction is defined independently of the desired transform:
for an ordered minor, restrict a vector to those coordinates and take the
determinant.  The universal alternating-map eliminator then extends these
minor maps to linear coefficient maps on the full exterior algebra.  Fiber
integration extracts exactly the four normally ordered coefficients that
contain the source volume `e₁ ∧ e₂`.
-/

noncomputable section

namespace QFMT
namespace PoincareCohomology

open scoped Matrix

/-- The free integral module on `e₁, e₂, ê₁, ê₂`, in that order. -/
abbrev TotalGenerators := Fin 4 → ℤ

/-- The integral exterior algebra of the source and dual generators. -/
abbrev TotalExterior := ExteriorAlgebra ℤ TotalGenerators

/-- The free integral module on the two dual generators. -/
abbrev DualGenerators := Fin 2 → ℤ

/-- The integral exterior algebra on `ê₁, ê₂`. -/
abbrev DualExterior := ExteriorAlgebra ℤ DualGenerators

/-- The standard ordered basis of the four-generator module. -/
def totalBasis : Module.Basis (Fin 4) ℤ TotalGenerators :=
  Pi.basisFun ℤ (Fin 4)

/-- The standard ordered basis of the dual two-generator module. -/
def dualBasis : Module.Basis (Fin 2) ℤ DualGenerators :=
  Pi.basisFun ℤ (Fin 2)

/-- A degree-one generator of the total exterior algebra. -/
def generator (i : Fin 4) : TotalExterior :=
  ExteriorAlgebra.ι ℤ (totalBasis i)

/-- A degree-one generator of the dual exterior algebra. -/
def dualGenerator (i : Fin 2) : DualExterior :=
  ExteriorAlgebra.ι ℤ (dualBasis i)

/-- The source generator `e₁`. -/
abbrev e₁ : TotalExterior := generator 0

/-- The source generator `e₂`. -/
abbrev e₂ : TotalExterior := generator 1

/-- The total-algebra copy of the dual generator `ê₁`. -/
abbrev ê₁ : TotalExterior := generator 2

/-- The total-algebra copy of the dual generator `ê₂`. -/
abbrev ê₂ : TotalExterior := generator 3

/-- The source orientation class `ω = e₁ ∧ e₂`. -/
def omega : TotalExterior := e₁ * e₂

/-- The dual orientation class inside the four-generator algebra. -/
def omegaHatTotal : TotalExterior := ê₁ * ê₂

/-- The dual orientation class in the target exterior algebra. -/
def omegaHat : DualExterior := dualGenerator 0 * dualGenerator 1

/--
Restriction to an ordered list of coordinates.  This is the linear map whose
rows are used by `minorAlternating`.
-/
def restrictCoordinates {n : ℕ} (indices : Fin n → Fin 4) :
    TotalGenerators →ₗ[ℤ] (Fin n → ℤ) :=
  LinearMap.pi fun j => totalBasis.coord (indices j)

/--
The alternating determinant/minor map associated with an ordered collection
of generator indices.
-/
def minorAlternating {n : ℕ} (indices : Fin n → Fin 4) :
    TotalGenerators [⋀^Fin n]→ₗ[ℤ] ℤ :=
  Matrix.detRowAlternating.compLinearMap (restrictCoordinates indices)

/--
The degree-indexed family which is the selected minor in degree `n` and zero
in every other exterior degree.
-/
def coefficientFamily {n : ℕ} (indices : Fin n → Fin 4) (k : ℕ) :
    TotalGenerators [⋀^Fin k]→ₗ[ℤ] ℤ :=
  if h : k = n then h ▸ minorAlternating indices else 0

/--
Coefficient extraction for a normally ordered exterior monomial.

This definition depends only on a determinant minor and the exterior
algebra's universal alternating-map eliminator; it contains no Fourier--Mukai
matrix or expected transform value.
-/
def coefficient {n : ℕ} (indices : Fin n → Fin 4) :
    TotalExterior →ₗ[ℤ] ℤ :=
  ExteriorAlgebra.liftAlternating (coefficientFamily indices)

/-- The determinant formula computed by `coefficient` on a pure wedge. -/
@[simp]
theorem coefficient_ιMulti {n : ℕ} (indices : Fin n → Fin 4)
    (vectors : Fin n → TotalGenerators) :
    coefficient indices (ExteriorAlgebra.ιMulti ℤ n vectors) =
      Matrix.det fun i j => vectors i (indices j) := by
  simp only [coefficient, ExteriorAlgebra.liftAlternating_apply_ιMulti,
    coefficientFamily, minorAlternating, Matrix.det]
  change Matrix.detRowAlternating
      (fun i => restrictCoordinates indices (vectors i)) =
    Matrix.detRowAlternating (fun i j => vectors i (indices j))
  apply congr_arg Matrix.detRowAlternating
  funext i j
  simp [restrictCoordinates, totalBasis, Module.Basis.coord]

/-- Coefficients of a pure wedge in the wrong exterior degree vanish. -/
@[simp]
theorem coefficient_ιMulti_of_ne {m n : ℕ} (indices : Fin n → Fin 4)
    (vectors : Fin m → TotalGenerators) (h : m ≠ n) :
    coefficient indices (ExteriorAlgebra.ιMulti ℤ m vectors) = 0 := by
  simp [coefficient, coefficientFamily, h]

/-- Ordered indices for the source volume. -/
def sourceVolumeIndices : Fin 2 → Fin 4 := ![0, 1]

/-- Ordered indices for `e₁ ∧ e₂ ∧ ê₁`. -/
def sourceVolumeHatOneIndices : Fin 3 → Fin 4 := ![0, 1, 2]

/-- Ordered indices for `e₁ ∧ e₂ ∧ ê₂`. -/
def sourceVolumeHatTwoIndices : Fin 3 → Fin 4 := ![0, 1, 3]

/-- Ordered indices for the total orientation. -/
def totalVolumeIndices : Fin 4 → Fin 4 := ![0, 1, 2, 3]

/-- Coefficient of `e₁ ∧ e₂`. -/
def sourceVolumeCoeff : TotalExterior →ₗ[ℤ] ℤ :=
  coefficient sourceVolumeIndices

/-- Coefficient of `e₁ ∧ e₂ ∧ ê₁`. -/
def sourceVolumeHatOneCoeff : TotalExterior →ₗ[ℤ] ℤ :=
  coefficient sourceVolumeHatOneIndices

/-- Coefficient of `e₁ ∧ e₂ ∧ ê₂`. -/
def sourceVolumeHatTwoCoeff : TotalExterior →ₗ[ℤ] ℤ :=
  coefficient sourceVolumeHatTwoIndices

/-- Coefficient of `e₁ ∧ e₂ ∧ ê₁ ∧ ê₂`. -/
def totalVolumeCoeff : TotalExterior →ₗ[ℤ] ℤ :=
  coefficient totalVolumeIndices

/--
Integration over the source torus.

The four extracted coefficients become the coefficients of
`1, ê₁, ê₂, ê₁ ∧ ê₂` in the dual exterior algebra.
-/
def fiberIntegrate : TotalExterior →ₗ[ℤ] DualExterior :=
  sourceVolumeCoeff.smulRight (1 : DualExterior) +
    sourceVolumeHatOneCoeff.smulRight (dualGenerator 0) +
    sourceVolumeHatTwoCoeff.smulRight (dualGenerator 1) +
    totalVolumeCoeff.smulRight omegaHat

/-- The two curvature summands `aᵢ = eᵢ ∧ êᵢ`. -/
def a₁ : TotalExterior := e₁ * ê₁
def a₂ : TotalExterior := e₂ * ê₂

/-- The integral Poincaré curvature class. -/
def poincareCurvature : TotalExterior := a₁ + a₂

/--
The integral kernel class `(1 + a₁)(1 + a₂)`.

This product definition avoids division by two over `ℤ`.
-/
def poincareKernel : TotalExterior := (1 + a₁) * (1 + a₂)

/-- Left multiplication by the integral Poincaré kernel. -/
def multiplyByKernel : TotalExterior →ₗ[ℤ] TotalExterior :=
  LinearMap.mulLeft ℤ poincareKernel

/-- Wedge with the kernel and then integrate over the source torus. -/
def transform : TotalExterior →ₗ[ℤ] DualExterior :=
  fiberIntegrate.comp multiplyByKernel

/-! ## Exterior signs and normal forms -/

/-- Every degree-one generator squares to zero. -/
@[simp]
theorem generator_sq (i : Fin 4) : generator i * generator i = 0 :=
  ExteriorAlgebra.ι_sq_zero (R := ℤ) (totalBasis i)

/-- Degree-one generators anticommute. -/
theorem generator_mul_swap (i j : Fin 4) :
    generator i * generator j = -(generator j * generator i) :=
  eq_neg_of_add_eq_zero_left
    (ExteriorAlgebra.ι_add_mul_swap (R := ℤ) (totalBasis i) (totalBasis j))

/-- The source orientation is the corresponding pure ordered wedge. -/
theorem omega_eq_ιMulti :
    omega =
      ExteriorAlgebra.ιMulti ℤ 2 ![totalBasis 0, totalBasis 1] := by
  simp [omega, generator, ExteriorAlgebra.ιMulti_apply]

/-- The first curvature monomial is a pure ordered wedge. -/
theorem a₁_eq_ιMulti :
    a₁ =
      ExteriorAlgebra.ιMulti ℤ 2 ![totalBasis 0, totalBasis 2] := by
  simp [a₁, generator, ExteriorAlgebra.ιMulti_apply]

/-- The second curvature monomial is a pure ordered wedge. -/
theorem a₂_eq_ιMulti :
    a₂ =
      ExteriorAlgebra.ιMulti ℤ 2 ![totalBasis 1, totalBasis 3] := by
  simp [a₂, generator, ExteriorAlgebra.ιMulti_apply]

/-- The normally ordered total orientation is a pure wedge. -/
theorem totalOrientation_eq_ιMulti :
    omega * omegaHatTotal =
      ExteriorAlgebra.ιMulti ℤ 4
        ![totalBasis 0, totalBasis 1, totalBasis 2, totalBasis 3] := by
  simp [omega, omegaHatTotal, generator, ExteriorAlgebra.ιMulti_apply,
    mul_assoc]

/-- The cross-term in the integral kernel carries the frozen minus sign. -/
theorem a₁_mul_a₂ :
    a₁ * a₂ = -(omega * omegaHatTotal) := by
  calc
    a₁ * a₂ = e₁ * (ê₁ * e₂) * ê₂ := by
      simp [a₁, a₂, mul_assoc]
    _ = e₁ * (-(e₂ * ê₁)) * ê₂ := by
      rw [generator_mul_swap 2 1]
    _ = -(omega * omegaHatTotal) := by
      simp [omega, omegaHatTotal, mul_assoc]

/-- Expansion of the integral kernel in the frozen normal order. -/
theorem poincareKernel_expand :
    poincareKernel =
      1 + poincareCurvature - omega * omegaHatTotal := by
  unfold poincareKernel poincareCurvature
  noncomm_ring [a₁_mul_a₂]

/-- The first curvature monomial annihilates the source volume. -/
@[simp]
theorem a₁_mul_omega : a₁ * omega = 0 := by
  calc
    a₁ * omega = e₁ * (ê₁ * e₁) * e₂ := by
      simp [a₁, omega, mul_assoc]
    _ = e₁ * (-(e₁ * ê₁)) * e₂ := by
      rw [generator_mul_swap 2 0]
    _ = 0 := by
      simp only [mul_neg, neg_mul]
      rw [← mul_assoc e₁ e₁ ê₁, generator_sq]
      simp

/-- The second curvature monomial annihilates the source volume. -/
@[simp]
theorem a₂_mul_omega : a₂ * omega = 0 := by
  calc
    a₂ * omega = e₂ * (ê₂ * e₁) * e₂ := by
      simp [a₂, omega, mul_assoc]
    _ = e₂ * (-(e₁ * ê₂)) * e₂ := by
      rw [generator_mul_swap 3 0]
    _ = -(e₂ * e₁ * (ê₂ * e₂)) := by
      simp [mul_assoc]
    _ = -(e₂ * e₁ * (-(e₂ * ê₂))) := by
      rw [generator_mul_swap 3 1]
    _ = e₂ * e₁ * (e₂ * ê₂) := by simp
    _ = -(e₁ * e₂) * (e₂ * ê₂) := by
      rw [generator_mul_swap 1 0]
    _ = 0 := by
      rw [neg_mul, mul_assoc]
      rw [← mul_assoc e₂ e₂ ê₂, generator_sq]
      simp

/-- Wedge multiplication by the kernel fixes the source orientation class. -/
@[simp]
theorem poincareKernel_mul_omega :
    poincareKernel * omega = omega := by
  unfold poincareKernel
  noncomm_ring [a₁_mul_omega, a₂_mul_omega]

/-! ## Independent coefficient checks -/

@[simp]
theorem sourceVolumeCoeff_one :
    sourceVolumeCoeff (1 : TotalExterior) = 0 := by
  simp [sourceVolumeCoeff, coefficient, coefficientFamily]

@[simp]
theorem sourceVolumeCoeff_omega :
    sourceVolumeCoeff omega = 1 := by
  change coefficient sourceVolumeIndices omega = 1
  rw [omega_eq_ιMulti, coefficient_ιMulti]
  have h :
      (fun i j =>
        (![totalBasis 0, totalBasis 1] : Fin 2 → TotalGenerators) i
          (sourceVolumeIndices j)) =
        !![(1 : ℤ), 0; 0, 1] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [sourceVolumeIndices, totalBasis]
  rw [h]
  norm_num [Matrix.det_fin_two_of]

@[simp]
theorem sourceVolumeCoeff_a₁ :
    sourceVolumeCoeff a₁ = 0 := by
  change coefficient sourceVolumeIndices a₁ = 0
  rw [a₁_eq_ιMulti, coefficient_ιMulti]
  have h :
      (fun i j =>
        (![totalBasis 0, totalBasis 2] : Fin 2 → TotalGenerators) i
          (sourceVolumeIndices j)) =
        !![(1 : ℤ), 0; 0, 0] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [sourceVolumeIndices, totalBasis]
  rw [h]
  norm_num [Matrix.det_fin_two_of]

@[simp]
theorem sourceVolumeCoeff_a₂ :
    sourceVolumeCoeff a₂ = 0 := by
  change coefficient sourceVolumeIndices a₂ = 0
  rw [a₂_eq_ιMulti, coefficient_ιMulti]
  have h :
      (fun i j =>
        (![totalBasis 1, totalBasis 3] : Fin 2 → TotalGenerators) i
          (sourceVolumeIndices j)) =
        !![0, (1 : ℤ); 0, 0] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [sourceVolumeIndices, totalBasis]
  rw [h]
  norm_num [Matrix.det_fin_two_of]

@[simp]
theorem totalVolumeCoeff_totalOrientation :
    totalVolumeCoeff (omega * omegaHatTotal) = 1 := by
  rw [totalOrientation_eq_ιMulti]
  simpa [totalVolumeCoeff, totalVolumeIndices, totalBasis] using
    coefficient_ιMulti totalVolumeIndices
      (![totalBasis 0, totalBasis 1, totalBasis 2, totalBasis 3] :
        Fin 4 → TotalGenerators)

@[simp]
theorem totalVolumeCoeff_one :
    totalVolumeCoeff (1 : TotalExterior) = 0 := by
  simp [totalVolumeCoeff, coefficient, coefficientFamily]

@[simp]
theorem totalVolumeCoeff_omega :
    totalVolumeCoeff omega = 0 := by
  rw [omega_eq_ιMulti]
  exact coefficient_ιMulti_of_ne totalVolumeIndices
    (![totalBasis 0, totalBasis 1] : Fin 2 → TotalGenerators) (by decide)

@[simp]
theorem totalVolumeCoeff_a₁ :
    totalVolumeCoeff a₁ = 0 := by
  rw [a₁_eq_ιMulti]
  exact coefficient_ιMulti_of_ne totalVolumeIndices
    (![totalBasis 0, totalBasis 2] : Fin 2 → TotalGenerators) (by decide)

@[simp]
theorem totalVolumeCoeff_a₂ :
    totalVolumeCoeff a₂ = 0 := by
  rw [a₂_eq_ιMulti]
  exact coefficient_ιMulti_of_ne totalVolumeIndices
    (![totalBasis 1, totalBasis 3] : Fin 2 → TotalGenerators) (by decide)

/-- A degree-three minor vanishes on the scalar unit. -/
@[simp]
theorem coefficient_three_one (indices : Fin 3 → Fin 4) :
    coefficient indices (1 : TotalExterior) = 0 := by
  simp [coefficient, coefficientFamily]

/-- A degree-three minor vanishes on the source orientation. -/
@[simp]
theorem coefficient_three_omega (indices : Fin 3 → Fin 4) :
    coefficient indices omega = 0 := by
  rw [omega_eq_ιMulti]
  exact coefficient_ιMulti_of_ne indices
    (![totalBasis 0, totalBasis 1] : Fin 2 → TotalGenerators) (by decide)

/-- A degree-three minor vanishes on the first degree-two curvature term. -/
@[simp]
theorem coefficient_three_a₁ (indices : Fin 3 → Fin 4) :
    coefficient indices a₁ = 0 := by
  rw [a₁_eq_ιMulti]
  exact coefficient_ιMulti_of_ne indices
    (![totalBasis 0, totalBasis 2] : Fin 2 → TotalGenerators) (by decide)

/-- A degree-three minor vanishes on the second degree-two curvature term. -/
@[simp]
theorem coefficient_three_a₂ (indices : Fin 3 → Fin 4) :
    coefficient indices a₂ = 0 := by
  rw [a₂_eq_ιMulti]
  exact coefficient_ιMulti_of_ne indices
    (![totalBasis 1, totalBasis 3] : Fin 2 → TotalGenerators) (by decide)

/-- A degree-three minor vanishes on the degree-four total orientation. -/
@[simp]
theorem coefficient_three_totalOrientation (indices : Fin 3 → Fin 4) :
    coefficient indices (omega * omegaHatTotal) = 0 := by
  rw [totalOrientation_eq_ιMulti]
  exact coefficient_ιMulti_of_ne indices
    (![totalBasis 0, totalBasis 1, totalBasis 2, totalBasis 3] :
      Fin 4 → TotalGenerators) (by decide)

/-- The degree-two source minor vanishes on the degree-four total orientation. -/
@[simp]
theorem sourceVolumeCoeff_totalOrientation :
    sourceVolumeCoeff (omega * omegaHatTotal) = 0 := by
  change coefficient sourceVolumeIndices (omega * omegaHatTotal) = 0
  rw [totalOrientation_eq_ιMulti]
  exact coefficient_ιMulti_of_ne sourceVolumeIndices
    (![totalBasis 0, totalBasis 1, totalBasis 2, totalBasis 3] :
      Fin 4 → TotalGenerators) (by decide)

/-- Both degree-three source-volume coefficients vanish on every even kernel term. -/
theorem degreeThreeCoeffs_kernel :
    sourceVolumeHatOneCoeff poincareKernel = 0 ∧
      sourceVolumeHatTwoCoeff poincareKernel = 0 := by
  rw [poincareKernel_expand, poincareCurvature]
  constructor <;>
    simp [sourceVolumeHatOneCoeff, sourceVolumeHatTwoCoeff]

/-! ## Fiber integration and the transform -/

/-- Integrating the source orientation gives the target unit. -/
@[simp]
theorem fiberIntegrate_omega :
    fiberIntegrate omega = 1 := by
  simp [fiberIntegrate, sourceVolumeHatOneCoeff, sourceVolumeHatTwoCoeff]

/-- Integrating the Poincaré kernel gives minus the dual orientation. -/
@[simp]
theorem fiberIntegrate_kernel :
    fiberIntegrate poincareKernel = -omegaHat := by
  obtain ⟨h₁, h₂⟩ := degreeThreeCoeffs_kernel
  rw [fiberIntegrate]
  simp only [LinearMap.add_apply, LinearMap.smulRight_apply]
  rw [h₁, h₂, poincareKernel_expand, poincareCurvature]
  simp

/-- The cohomological Poincaré transform sends `1` to `-ω̂`. -/
@[simp]
theorem transform_one :
    transform (1 : TotalExterior) = -omegaHat := by
  simp [transform, multiplyByKernel]

/-- The cohomological Poincaré transform sends `ω` to `1`. -/
@[simp]
theorem transform_omega :
    transform omega = 1 := by
  simp [transform, multiplyByKernel]

/-- The even source class with coordinates `(r,d)` in the basis `(1,ω)`. -/
def sourceEvenClass (r d : ℤ) : TotalExterior :=
  r • (1 : TotalExterior) + d • omega

/-- The even target class with coordinates `(r,d)` in the basis `(1,ω̂)`. -/
def dualEvenClass (r d : ℤ) : DualExterior :=
  r • (1 : DualExterior) + d • omegaHat

/--
The kernel-derived integral cohomological formula:

`T_F(r + d ω) = d - r ω̂`.
-/
@[simp]
theorem transform_sourceEvenClass (r d : ℤ) :
    transform (sourceEvenClass r d) = dualEvenClass d (-r) := by
  rw [sourceEvenClass, dualEvenClass, map_add, map_smul, map_smul,
    transform_one, transform_omega]
  module

/--
The independently computed transform agrees with the existing column-vector
rank--degree matrix.  The matrix occurs only in this comparison theorem, not
in `coefficient`, `fiberIntegrate`, `poincareKernel`, or `transform`.
-/
theorem transform_eq_numericalPoincareMatrix (r d : ℤ) :
    transform (sourceEvenClass r d) =
      dualEvenClass
        ((numericalPoincareMatrix *ᵥ ![r, d]) 0)
        ((numericalPoincareMatrix *ᵥ ![r, d]) 1) := by
  simp [numericalPoincareMatrix, Matrix.mulVec, dotProduct,
    Fin.sum_univ_two]

/-- Direct rank-one example. -/
example : transform (sourceEvenClass 1 0) = -omegaHat := by
  simp [sourceEvenClass]

/-- Direct degree-one example. -/
example : transform (sourceEvenClass 0 1) = 1 := by
  simp [sourceEvenClass]

end PoincareCohomology
end QFMT
