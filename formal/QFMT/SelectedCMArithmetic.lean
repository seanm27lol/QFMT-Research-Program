import QFMT.FiniteWeylBasis
import QFMT.EllipticGeometry
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.Tactic.FinCases

/-!
# Certified local arithmetic for the selected CM elliptic curve

This module freezes the good-prime arithmetic input of the integral equation
`y² = x³ - x` before constructing any operator. For an odd prime `p`, the
coefficient

`a_p = p + 1 - #E(F_p)`

is computed by exact enumeration of the equation's finite-field solutions.
It is not supplied as a free spectral parameter. Unit scalings
`(x,y) ↦ (u²x,u³y)` give explicitly equivalent presentations and preserve
the point count, trace, Weyl coefficients, and synthesized operator.

The resulting companion matrix has trace `a_p`, determinant `p`, the expected
degree-two characteristic polynomial, and an exact four-term expansion in
QFMT's already verified two-state Weyl basis. The ordinary finite determinant
identity is a local Euler-factor identity only.

The Weyl register has dimension two independently of the arithmetic prime
`p`. This companion realization is not claimed normal, self-adjoint, unitary,
or a `p`-dimensional Frobenius representation.

The database-backed curve metadata and the separately frozen bad-factor and
completed-normalization conventions are recorded in
`models/selected_cm_arithmetic/SOURCE.md`.
This file does not construct a cohomological Frobenius or Hecke correspondence,
a global Euler product, analytic continuation, an explicit formula, a
Hilbert--Pólya operator, or any relation to zero ordinates.
-/

noncomputable section

namespace QFMT

open scoped Matrix ZMod

/-- An odd prime, hence a prime of good reduction for `y² = x³ - x`. -/
structure SelectedCMGoodPrime where
  p : ℕ
  prime : p.Prime
  ne_two : p ≠ 2

namespace SelectedCMGoodPrime

instance (v : SelectedCMGoodPrime) : NeZero v.p :=
  ⟨v.prime.ne_zero⟩

instance (v : SelectedCMGoodPrime) : Fact v.p.Prime :=
  ⟨v.prime⟩

end SelectedCMGoodPrime

/-- The selected integral Weierstrass equation reduced modulo a good prime. -/
def selectedCMReduction (v : SelectedCMGoodPrime) :
    WeierstrassCurve (ZMod v.p) where
  a₁ := 0
  a₂ := 0
  a₃ := 0
  a₄ := -1
  a₆ := 0

@[simp]
theorem selectedCMReduction_discriminant (v : SelectedCMGoodPrime) :
    (selectedCMReduction v).Δ = (64 : ZMod v.p) := by
  norm_num [selectedCMReduction, WeierstrassCurve.Δ,
    WeierstrassCurve.b₂, WeierstrassCurve.b₄,
    WeierstrassCurve.b₆, WeierstrassCurve.b₈]

theorem selectedCMReduction_discriminant_ne_zero
    (v : SelectedCMGoodPrime) :
    (selectedCMReduction v).Δ ≠ 0 := by
  rw [selectedCMReduction_discriminant]
  intro h
  have hdvd : v.p ∣ 64 :=
    (ZMod.natCast_eq_zero_iff 64 v.p).mp h
  have hp2 : v.p ∣ 2 := by
    apply v.prime.dvd_of_dvd_pow
    rw [show 2 ^ 6 = 64 by norm_num]
    exact hdvd
  exact v.ne_two
    ((Nat.prime_dvd_prime_iff_eq v.prime Nat.prime_two).mp hp2)

instance selectedCMReduction_isElliptic (v : SelectedCMGoodPrime) :
    (selectedCMReduction v).IsElliptic where
  isUnit := by
    rw [selectedCMReduction_discriminant]
    exact isUnit_iff_ne_zero.mpr (by
      simpa only [selectedCMReduction_discriminant] using
        selectedCMReduction_discriminant_ne_zero v)

/-- Affine solutions to `y² = x³ - x` over the selected residue field. -/
def selectedCMAffinePoints (v : SelectedCMGoodPrime) :
    Finset (ZMod v.p × ZMod v.p) :=
  Finset.univ.filter fun q => q.2 ^ 2 = q.1 ^ 3 - q.1

/-- Projective point count, including the unique point at infinity. -/
def selectedCMPointCount (v : SelectedCMGoodPrime) : ℕ :=
  (selectedCMAffinePoints v).card + 1

/-- Equation-derived good-prime coefficient `a_p = p + 1 - #E(F_p)`. -/
def selectedCMTrace (v : SelectedCMGoodPrime) : ℤ :=
  (v.p : ℤ) + 1 - selectedCMPointCount v

@[simp]
theorem selectedCMTrace_eq (v : SelectedCMGoodPrime) :
    selectedCMTrace v =
      (v.p : ℤ) - (selectedCMAffinePoints v).card := by
  simp [selectedCMTrace, selectedCMPointCount]

/-! ## Invariance under equivalent short-Weierstrass presentations -/

/-- The unit-scaled presentation `y² = x³ - u⁴x`. -/
def selectedCMScaledAffinePoints (v : SelectedCMGoodPrime)
    (u : (ZMod v.p)ˣ) : Finset (ZMod v.p × ZMod v.p) :=
  Finset.univ.filter fun q =>
    q.2 ^ 2 = q.1 ^ 3 - (u : ZMod v.p) ^ 4 * q.1

/-- Coordinate scaling `(x,y) ↦ (u²x,u³y)` as an ambient equivalence. -/
def selectedCMScaleEquiv (v : SelectedCMGoodPrime)
    (u : (ZMod v.p)ˣ) :
    (ZMod v.p × ZMod v.p) ≃ (ZMod v.p × ZMod v.p) :=
  Equiv.prodCongr (Units.mulLeft (u ^ 2)) (Units.mulLeft (u ^ 3))

theorem selectedCMScaleEquation_iff (v : SelectedCMGoodPrime)
    (u : (ZMod v.p)ˣ) (x y : ZMod v.p) :
    ((↑(u ^ 3) * y) ^ 2 =
        (↑(u ^ 2) * x) ^ 3 - ↑u ^ 4 * (↑(u ^ 2) * x)) ↔
      y ^ 2 = x ^ 3 - x := by
  constructor
  · intro h
    apply (Units.mulLeft (u ^ 6)).injective
    simp only [Units.mulLeft_apply]
    push_cast
    calc
      ↑u ^ 6 * y ^ 2 = (↑u ^ 3 * y) ^ 2 := by ring
      _ = (↑u ^ 2 * x) ^ 3 - ↑u ^ 4 * (↑u ^ 2 * x) := by
        simpa using h
      _ = ↑u ^ 6 * (x ^ 3 - x) := by ring
  · intro h
    push_cast
    calc
      (↑u ^ 3 * y) ^ 2 = ↑u ^ 6 * y ^ 2 := by ring
      _ = ↑u ^ 6 * (x ^ 3 - x) := by rw [h]
      _ = (↑u ^ 2 * x) ^ 3 - ↑u ^ 4 * (↑u ^ 2 * x) := by ring

theorem selectedCMScaleEquiv_mem (v : SelectedCMGoodPrime)
    (u : (ZMod v.p)ˣ) (q : ZMod v.p × ZMod v.p)
    (hq : q ∈ selectedCMAffinePoints v) :
    selectedCMScaleEquiv v u q ∈ selectedCMScaledAffinePoints v u := by
  rcases q with ⟨x, y⟩
  simp only [selectedCMAffinePoints, selectedCMScaledAffinePoints,
    Finset.mem_filter, Finset.mem_univ, true_and, selectedCMScaleEquiv,
    Equiv.prodCongr_apply, Units.mulLeft_apply] at hq ⊢
  simpa [Prod.map] using
    (selectedCMScaleEquation_iff v u x y).2 hq

/-- Unit-scaled presentations have the same number of affine solutions. -/
theorem selectedCMScaledAffinePoints_card (v : SelectedCMGoodPrime)
    (u : (ZMod v.p)ˣ) :
    (selectedCMScaledAffinePoints v u).card =
      (selectedCMAffinePoints v).card := by
  symm
  apply Finset.card_bij
    (fun q _ => selectedCMScaleEquiv v u q)
  · exact selectedCMScaleEquiv_mem v u
  · intro a₁ ha₁ a₂ ha₂ h
    exact (selectedCMScaleEquiv v u).injective h
  · intro b hb
    let e := selectedCMScaleEquiv v u
    let a := e.symm b
    refine ⟨a, ?_, ?_⟩
    · have haScaled : e a ∈ selectedCMScaledAffinePoints v u := by
        simpa [a, e] using hb
      rcases a with ⟨x, y⟩
      simp only [selectedCMAffinePoints, Finset.mem_filter,
        Finset.mem_univ, true_and]
      apply (selectedCMScaleEquation_iff v u x y).mp
      simpa [e, selectedCMScaleEquiv, Prod.map,
        selectedCMScaledAffinePoints] using haScaled
    · change e (e.symm b) = b
      exact e.apply_symm_apply b

/-- Trace computed from the unit-scaled presentation. -/
def selectedCMScaledTrace (v : SelectedCMGoodPrime)
    (u : (ZMod v.p)ˣ) : ℤ :=
  (v.p : ℤ) - (selectedCMScaledAffinePoints v u).card

@[simp]
theorem selectedCMScaledTrace_eq (v : SelectedCMGoodPrime)
    (u : (ZMod v.p)ˣ) :
    selectedCMScaledTrace v u = selectedCMTrace v := by
  rw [selectedCMScaledTrace, selectedCMTrace_eq,
    selectedCMScaledAffinePoints_card]

/-! ## Companion matrix and local factor -/

/-- Integral companion matrix with characteristic polynomial
`X² - a_p X + p`. -/
def selectedCMLocalCompanionMatrix (v : SelectedCMGoodPrime) :
    Matrix (Fin 2) (Fin 2) ℤ :=
  !![0, -(v.p : ℤ); 1, selectedCMTrace v]

@[simp]
theorem selectedCMLocalCompanionMatrix_trace (v : SelectedCMGoodPrime) :
    (selectedCMLocalCompanionMatrix v).trace = selectedCMTrace v := by
  simp [selectedCMLocalCompanionMatrix, Matrix.trace_fin_two]

@[simp]
theorem selectedCMLocalCompanionMatrix_det (v : SelectedCMGoodPrime) :
    (selectedCMLocalCompanionMatrix v).det = (v.p : ℤ) := by
  simp [selectedCMLocalCompanionMatrix, Matrix.det_fin_two]

theorem selectedCMLocalCompanionMatrix_charpoly (v : SelectedCMGoodPrime) :
    (selectedCMLocalCompanionMatrix v).charpoly =
      Polynomial.X ^ 2 - Polynomial.C (selectedCMTrace v) * Polynomial.X +
        Polynomial.C (v.p : ℤ) := by
  rw [Matrix.charpoly_fin_two]
  simp

/-- Good local Euler polynomial in low-to-high convention
`1 - a_p T + p T²`. -/
def selectedCMGoodEulerPolynomial (v : SelectedCMGoodPrime) : Polynomial ℤ :=
  1 - Polynomial.C (selectedCMTrace v) * Polynomial.X +
    Polynomial.C (v.p : ℤ) * Polynomial.X ^ 2

/-- The unique bad prime in the frozen source card. -/
def selectedCMBadPrime : ℕ := 2

/-- Frozen additive-prime Euler-polynomial convention from the source card.
This is an input, not a Lean derivation of the reduction type or local factor. -/
def selectedCMBadEulerPolynomial : Polynomial ℤ := 1

@[simp]
theorem selectedCMBadEulerPolynomial_eq_one :
    selectedCMBadEulerPolynomial = 1 := rfl

/-- Complex form of the integral companion matrix. -/
def selectedCMLocalCompanionMatrixFinC (v : SelectedCMGoodPrime) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  !![0, -(v.p : ℂ); 1, (selectedCMTrace v : ℂ)]

/-- Ordinary finite determinant form of the good local Euler polynomial. -/
theorem selectedCMLocalCompanionMatrix_eulerFactor
    (v : SelectedCMGoodPrime) (T : ℂ) :
    (1 - T • selectedCMLocalCompanionMatrixFinC v).det =
      1 - (selectedCMTrace v : ℂ) * T + (v.p : ℂ) * T ^ 2 := by
  simp [selectedCMLocalCompanionMatrixFinC, Matrix.det_fin_two]
  ring

/-! ## Explicit two-state operator and Weyl synthesis -/

/-- Complex companion matrix indexed by the two-state cyclic register. -/
def selectedCMLocalCompanionMatrixC (v : SelectedCMGoodPrime) :
    Matrix (ZMod 2) (ZMod 2) ℂ :=
  fun i j =>
    if i = 0 then
      if j = 0 then 0 else -(v.p : ℂ)
    else if j = 0 then 1 else (selectedCMTrace v : ℂ)

/-- The equation-derived companion matrix acting on QFMT's two-state Hilbert
space. -/
noncomputable def selectedCMLocalCompanionOperator (v : SelectedCMGoodPrime) :
    Module.End ℂ (FiniteHilbertState 2) :=
  Matrix.toEuclideanLin (selectedCMLocalCompanionMatrixC v)

theorem selectedCMLocalCompanionOperator_apply_zero
    (v : SelectedCMGoodPrime) (ψ : FiniteHilbertState 2) :
    selectedCMLocalCompanionOperator v ψ 0 = -(v.p : ℂ) * ψ 1 := by
  change (selectedCMLocalCompanionMatrixC v *ᵥ ψ.ofLp) 0 = _
  rw [Matrix.mulVec, dotProduct]
  have hu : (Finset.univ : Finset (ZMod 2)) = {0, 1} := by decide
  rw [hu]
  simp [selectedCMLocalCompanionMatrixC]

theorem selectedCMLocalCompanionOperator_apply_one
    (v : SelectedCMGoodPrime) (ψ : FiniteHilbertState 2) :
    selectedCMLocalCompanionOperator v ψ 1 =
      ψ 0 + (selectedCMTrace v : ℂ) * ψ 1 := by
  change (selectedCMLocalCompanionMatrixC v *ᵥ ψ.ofLp) 1 = _
  rw [Matrix.mulVec, dotProduct]
  have hu : (Finset.univ : Finset (ZMod 2)) = {0, 1} := by decide
  rw [hu]
  simp [selectedCMLocalCompanionMatrixC]

theorem selectedCMLocalCompanionMatrixC_trace (v : SelectedCMGoodPrime) :
    (selectedCMLocalCompanionMatrixC v).trace =
      (selectedCMTrace v : ℂ) := by
  classical
  unfold Matrix.trace
  have hu : (Finset.univ : Finset (ZMod 2)) = {0, 1} := by decide
  rw [hu]
  simp [selectedCMLocalCompanionMatrixC]

theorem selectedCMLocalCompanionOperator_trace (v : SelectedCMGoodPrime) :
    LinearMap.trace ℂ (FiniteHilbertState 2)
      (selectedCMLocalCompanionOperator v) = (selectedCMTrace v : ℂ) := by
  unfold selectedCMLocalCompanionOperator
  rw [Matrix.toEuclideanLin_eq_toLin_orthonormal]
  rw [Matrix.trace_toLin_eq]
  exact selectedCMLocalCompanionMatrixC_trace v

/-- The four Weyl coefficients of the companion matrix, ordered by
`(0,0), (0,1), (1,0), (1,1)`. -/
def selectedCMWeylKernel (v : SelectedCMGoodPrime) :
    FiniteCharge 2 → ℂ :=
  fun q =>
    if q = (0, 0) then (selectedCMTrace v : ℂ) / 2
    else if q = (0, 1) then -(selectedCMTrace v : ℂ) / 2
    else if q = (1, 0) then ((1 - v.p : ℤ) : ℂ) / 2
    else (((v.p : ℤ) + 1 : ℤ) : ℂ) / 2

@[simp]
theorem selectedCMWeylKernel_zero_zero (v : SelectedCMGoodPrime) :
    selectedCMWeylKernel v (0, 0) = (selectedCMTrace v : ℂ) / 2 := by
  simp [selectedCMWeylKernel]

@[simp]
theorem selectedCMWeylKernel_zero_one (v : SelectedCMGoodPrime) :
    selectedCMWeylKernel v (0, 1) = -(selectedCMTrace v : ℂ) / 2 := by
  simp [selectedCMWeylKernel]

@[simp]
theorem selectedCMWeylKernel_one_zero (v : SelectedCMGoodPrime) :
    selectedCMWeylKernel v (1, 0) = ((1 - v.p : ℤ) : ℂ) / 2 := by
  simp [selectedCMWeylKernel]

@[simp]
theorem selectedCMWeylKernel_one_one (v : SelectedCMGoodPrime) :
    selectedCMWeylKernel v (1, 1) =
      (((v.p : ℤ) + 1 : ℤ) : ℂ) / 2 := by
  simp [selectedCMWeylKernel]

@[simp]
theorem selectedCM_stdAddChar_modTwo_one :
    ZMod.stdAddChar (1 : ZMod 2) = (-1 : ℂ) := by
  change ZMod.stdAddChar ((1 : ℤ) : ZMod 2) = (-1 : ℂ)
  rw [ZMod.stdAddChar_coe]
  convert Complex.exp_pi_mul_I using 2
  norm_num
  ring

theorem selectedCMWeylQuantization_apply_zero
    (v : SelectedCMGoodPrime) (ψ : FiniteHilbertState 2) :
    finiteWeylQuantization 2 (selectedCMWeylKernel v) ψ 0 =
      -(v.p : ℂ) * ψ 1 := by
  rw [finiteWeylQuantization_apply]
  have hcharge : (Finset.univ : Finset (FiniteCharge 2)) =
      {(0, 0), (0, 1), (1, 0), (1, 1)} := by decide
  rw [hcharge]
  simp [selectedCMWeylKernel, finiteHilbertWeyl, finiteWeylUV,
    finiteBackShift, finiteClock]
  ring

theorem selectedCMWeylQuantization_apply_one
    (v : SelectedCMGoodPrime) (ψ : FiniteHilbertState 2) :
    finiteWeylQuantization 2 (selectedCMWeylKernel v) ψ 1 =
      ψ 0 + (selectedCMTrace v : ℂ) * ψ 1 := by
  rw [finiteWeylQuantization_apply]
  have hcharge : (Finset.univ : Finset (FiniteCharge 2)) =
      {(0, 0), (0, 1), (1, 0), (1, 1)} := by decide
  have hone : (1 : ZMod 2) + 1 = 0 := by decide
  rw [hcharge]
  simp [selectedCMWeylKernel, finiteHilbertWeyl, finiteWeylUV,
    finiteBackShift, finiteClock]
  rw [hone]
  simp
  ring

/-- The arithmetic companion operator is exactly the synthesis of its four
explicit Weyl coefficients. -/
theorem selectedCMLocalCompanionOperator_eq_weylQuantization
    (v : SelectedCMGoodPrime) :
    selectedCMLocalCompanionOperator v =
      finiteWeylQuantization 2 (selectedCMWeylKernel v) := by
  apply LinearMap.ext
  intro ψ
  apply PiLp.ext
  intro x
  fin_cases x
  · exact (selectedCMLocalCompanionOperator_apply_zero v ψ).trans
      (selectedCMWeylQuantization_apply_zero v ψ).symm
  · exact (selectedCMLocalCompanionOperator_apply_one v ψ).trans
      (selectedCMWeylQuantization_apply_one v ψ).symm

/-- Weyl coefficients computed from the scaled presentation. -/
def selectedCMScaledWeylKernel (v : SelectedCMGoodPrime)
    (u : (ZMod v.p)ˣ) : FiniteCharge 2 → ℂ :=
  fun q =>
    if q = (0, 0) then (selectedCMScaledTrace v u : ℂ) / 2
    else if q = (0, 1) then -(selectedCMScaledTrace v u : ℂ) / 2
    else if q = (1, 0) then ((1 - v.p : ℤ) : ℂ) / 2
    else (((v.p : ℤ) + 1 : ℤ) : ℂ) / 2

/-- Equivalent presentations give exactly the same Weyl kernel. -/
theorem selectedCMScaledWeylKernel_eq (v : SelectedCMGoodPrime)
    (u : (ZMod v.p)ˣ) :
    selectedCMScaledWeylKernel v u = selectedCMWeylKernel v := by
  funext q
  simp only [selectedCMScaledWeylKernel, selectedCMWeylKernel,
    selectedCMScaledTrace_eq]

/-- Operator synthesized from the scaled presentation. -/
noncomputable def selectedCMScaledLocalCompanionOperator
    (v : SelectedCMGoodPrime) (u : (ZMod v.p)ˣ) :
    Module.End ℂ (FiniteHilbertState 2) :=
  finiteWeylQuantization 2 (selectedCMScaledWeylKernel v u)

/-- Equivalent presentations produce the same finite operator. -/
theorem selectedCMScaledLocalCompanionOperator_eq
    (v : SelectedCMGoodPrime) (u : (ZMod v.p)ˣ) :
    selectedCMScaledLocalCompanionOperator v u =
      selectedCMLocalCompanionOperator v := by
  rw [selectedCMScaledLocalCompanionOperator,
    selectedCMScaledWeylKernel_eq,
    selectedCMLocalCompanionOperator_eq_weylQuantization]

/-! ## Kernel-checked retained examples -/

def selectedCMGoodPrimeThree : SelectedCMGoodPrime :=
  ⟨3, by decide, by norm_num⟩

def selectedCMGoodPrimeFive : SelectedCMGoodPrime :=
  ⟨5, by decide, by norm_num⟩

def selectedCMGoodPrimeThirteen : SelectedCMGoodPrime :=
  ⟨13, by decide, by norm_num⟩

theorem selectedCMPointCount_three :
    selectedCMPointCount selectedCMGoodPrimeThree = 4 := by decide

theorem selectedCMPointCount_five :
    selectedCMPointCount selectedCMGoodPrimeFive = 8 := by decide

theorem selectedCMPointCount_thirteen :
    selectedCMPointCount selectedCMGoodPrimeThirteen = 8 := by decide

theorem selectedCMTrace_three :
    selectedCMTrace selectedCMGoodPrimeThree = 0 := by decide

theorem selectedCMTrace_five :
    selectedCMTrace selectedCMGoodPrimeFive = -2 := by decide

theorem selectedCMTrace_thirteen :
    selectedCMTrace selectedCMGoodPrimeThirteen = 6 := by decide

end QFMT
