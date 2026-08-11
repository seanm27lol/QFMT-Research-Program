import QFMT.FiniteWeylQuantization
import QFMT.FiniteFourierEigenstates
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix

/-!
# Finite Weyl operator basis

This module proves that the ordered Weyl operators indexed by
`FiniteCharge n` form a basis of all complex-linear endomorphisms of the
finite cyclic Hilbert state when `n` is nonzero.

The proof first computes a matrix entry of the Weyl synthesis map on a delta
state. A second finite Fourier sum isolates any requested phase-space
coefficient by additive-character orthogonality. This gives injectivity of
Weyl synthesis. Its source and target both have complex dimension `n ^ 2`, so
finite-dimensional linear algebra gives surjectivity, a linear equivalence,
and the resulting Weyl basis. As consequences, the already defined
cocycle-twisted convolution is associative and has the zero-label delta as a
two-sided unit.

The equivalence here is a complex-linear equivalence. No bundled algebra
equivalence, star-algebra structure, positivity theorem, physical
quantization theorem, CMCM state assignment, geometric sewing theorem, or
Hilbert--Polya interpretation is asserted.
-/

noncomputable section

namespace QFMT

open scoped ZMod
open Module

/-- A matrix entry of Weyl synthesis is the finite Fourier transform, in the
clock label, of the coefficients with translation label `y - x`. -/
theorem finiteWeylQuantization_matrixEntry
    (n : ℕ) [NeZero n] (k : FiniteCharge n → ℂ)
    (x y : ZMod n) :
    finiteWeylQuantization n k (finiteDeltaState y) x =
      ∑ b : ZMod n, k (y - x, b) * ZMod.stdAddChar (b * y) := by
  rw [finiteWeylQuantization_apply]
  simp only [WithLp.ofLp_sum, Finset.sum_apply, PiLp.smul_apply, smul_eq_mul,
    finiteHilbertWeyl_apply,
    finiteWeylUV, finiteBackShift, finiteClock, finiteDeltaState_apply]
  rw [Fintype.sum_prod_type]
  rw [Finset.sum_eq_single (y - x)]
  · simp [mul_comm]
  · intro a ha hne
    have hxy : x + a ≠ y := by
      intro h
      apply hne
      exact eq_sub_iff_add_eq.mpr (by simpa [add_comm] using h)
    simp [hxy]
  · simp

/-- Explicit coefficient recovery from matrix entries of the synthesized
operator. The factor `n` is deliberately left on the right, so the theorem
does not hide a normalization convention. -/
theorem finiteWeylQuantization_coefficientRecovery
    (n : ℕ) [NeZero n] (k : FiniteCharge n → ℂ)
    (a b : ZMod n) :
    ∑ y : ZMod n,
        ZMod.stdAddChar (-(b * y)) *
          finiteWeylQuantization n k (finiteDeltaState y) (y - a) =
      (n : ℂ) * k (a, b) := by
  simp_rw [finiteWeylQuantization_matrixEntry]
  simp only [sub_sub_cancel]
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  have hphase (b' y : ZMod n) : -(b * y) + b' * y = y * (b' - b) := by ring
  have hterm (b' y : ZMod n) :
      ZMod.stdAddChar (-(b * y)) *
          (k (a, b') * ZMod.stdAddChar (b' * y)) =
        k (a, b') * ZMod.stdAddChar (y * (b' - b)) := by
    calc
      _ = k (a, b') *
          (ZMod.stdAddChar (-(b * y)) * ZMod.stdAddChar (b' * y)) := by
            ring
      _ = k (a, b') * ZMod.stdAddChar (-(b * y) + b' * y) := by
            rw [ZMod.stdAddChar.map_add_eq_mul]
      _ = _ := by rw [hphase]
  simp_rw [hterm, ← Finset.mul_sum]
  simp_rw [sum_stdAddChar_mul]
  simp [sub_eq_zero, mul_comm]

/-- Weyl synthesis has a trivial kernel: its matrix entries recover every
phase-space coefficient. -/
theorem finiteWeylQuantization_injective
    (n : ℕ) [NeZero n] :
    Function.Injective (finiteWeylQuantization n) := by
  intro k μ h
  funext q
  have hr := congrArg
    (fun T : Module.End ℂ (FiniteHilbertState n) =>
      ∑ y : ZMod n,
        ZMod.stdAddChar (-(q.2 * y)) * T (finiteDeltaState y) (y - q.1)) h
  change
    (∑ y : ZMod n,
        ZMod.stdAddChar (-(q.2 * y)) *
          finiteWeylQuantization n k (finiteDeltaState y) (y - q.1)) =
      ∑ y : ZMod n,
        ZMod.stdAddChar (-(q.2 * y)) *
          finiteWeylQuantization n μ (finiteDeltaState y) (y - q.1) at hr
  rw [finiteWeylQuantization_coefficientRecovery,
    finiteWeylQuantization_coefficientRecovery] at hr
  have hn : (n : ℂ) ≠ 0 := by exact_mod_cast (NeZero.ne n)
  exact mul_left_cancel₀ hn hr

/-- The coefficient space and the full endomorphism space have the same
complex dimension. -/
theorem finiteWeylQuantization_finrank_eq
    (n : ℕ) [NeZero n] :
    Module.finrank ℂ (FiniteCharge n → ℂ) =
      Module.finrank ℂ (Module.End ℂ (FiniteHilbertState n)) := by
  rw [Module.finrank_pi, Module.finrank_linearMap,
    (WithLp.linearEquiv 2 ℂ (ZMod n → ℂ)).finrank_eq,
    Module.finrank_pi]
  simp [Fintype.card_prod]

/-- Every complex-linear endomorphism of the finite cyclic Hilbert state has
a Weyl synthesis. -/
theorem finiteWeylQuantization_surjective
    (n : ℕ) [NeZero n] :
    Function.Surjective (finiteWeylQuantization n) :=
  (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (finiteWeylQuantization_finrank_eq n)).mp
      (finiteWeylQuantization_injective n)

/-- Weyl synthesis as a complex-linear equivalence between phase-space
coefficients and all endomorphisms of the finite Hilbert state. -/
noncomputable def finiteWeylQuantizationEquiv
    (n : ℕ) [NeZero n] :
    (FiniteCharge n → ℂ) ≃ₗ[ℂ] Module.End ℂ (FiniteHilbertState n) :=
  LinearEquiv.ofBijective (finiteWeylQuantization n)
    ⟨finiteWeylQuantization_injective n, finiteWeylQuantization_surjective n⟩

@[simp]
theorem finiteWeylQuantizationEquiv_apply
    (n : ℕ) [NeZero n] (k : FiniteCharge n → ℂ) :
    finiteWeylQuantizationEquiv n k = finiteWeylQuantization n k :=
  rfl

/-- The ordered finite Weyl operators, as a basis of the full complex-linear
endomorphism space. -/
noncomputable def finiteWeylBasis
    (n : ℕ) [NeZero n] :
    Basis (FiniteCharge n) ℂ (Module.End ℂ (FiniteHilbertState n)) :=
  Basis.ofEquivFun (finiteWeylQuantizationEquiv n).symm

/-- The basis vector at phase-space label `q` is exactly the previously
defined ordered Weyl operator at `q`. -/
@[simp]
theorem finiteWeylBasis_apply
    (n : ℕ) [NeZero n] (q : FiniteCharge n) :
    finiteWeylBasis n q = finiteHilbertWeylLinear q.1 q.2 := by
  rw [finiteWeylBasis, Basis.coe_ofEquivFun]
  change finiteWeylQuantizationEquiv n (Pi.single q 1) = _
  rw [finiteWeylQuantizationEquiv_apply]
  have hdelta : Pi.single q (1 : ℂ) = finiteChargeDelta q := by
    funext r
    simp [finiteChargeDelta, Pi.single_apply, eq_comm]
  rw [hdelta]
  exact finiteWeylQuantization_delta n q

/-- The cocycle-twisted convolution is associative. -/
theorem finiteWeylTwistedConvolution_assoc
    {n : ℕ} [NeZero n] (k μ ν : FiniteCharge n → ℂ) :
    finiteWeylTwistedConvolution
        (finiteWeylTwistedConvolution k μ) ν =
      finiteWeylTwistedConvolution k
        (finiteWeylTwistedConvolution μ ν) := by
  apply finiteWeylQuantization_injective n
  rw [finiteWeylQuantization_twistedConvolution,
    finiteWeylQuantization_twistedConvolution,
    finiteWeylQuantization_twistedConvolution,
    finiteWeylQuantization_twistedConvolution]
  exact LinearMap.comp_assoc _ _ _

/-- The zero-label ordered Weyl operator is the identity endomorphism. -/
@[simp]
theorem finiteHilbertWeylLinear_zero_zero
    {n : ℕ} [NeZero n] :
    finiteHilbertWeylLinear (0 : ZMod n) 0 = LinearMap.id := by
  apply LinearMap.ext
  intro ψ
  apply PiLp.ext
  intro x
  simp [finiteHilbertWeylLinear, finiteHilbertWeyl, finiteWeylUV]

/-- The delta coefficient at the zero phase-space label is a left unit for
the cocycle-twisted convolution. -/
theorem finiteWeylTwistedConvolution_delta_zero_left
    {n : ℕ} [NeZero n] (k : FiniteCharge n → ℂ) :
    finiteWeylTwistedConvolution
        (finiteChargeDelta ((0, 0) : FiniteCharge n)) k = k := by
  apply finiteWeylQuantization_injective n
  rw [finiteWeylQuantization_twistedConvolution,
    finiteWeylQuantization_delta, finiteHilbertWeylLinear_zero_zero,
    LinearMap.id_comp]

/-- The delta coefficient at the zero phase-space label is a right unit for
the cocycle-twisted convolution. -/
theorem finiteWeylTwistedConvolution_delta_zero_right
    {n : ℕ} [NeZero n] (k : FiniteCharge n → ℂ) :
    finiteWeylTwistedConvolution k
        (finiteChargeDelta ((0, 0) : FiniteCharge n)) = k := by
  apply finiteWeylQuantization_injective n
  rw [finiteWeylQuantization_twistedConvolution,
    finiteWeylQuantization_delta, finiteHilbertWeylLinear_zero_zero,
    LinearMap.comp_id]

end QFMT
