import QFMT.FiniteWeylSewing

/-!
# Finite Weyl quantization foundation

This module bundles the ordered finite Weyl maps as complex-linear
endomorphisms of `FiniteHilbertState n`. The previously verified pointwise
projective composition law is upgraded to an equality of linear operators.
It then defines the finite Weyl quantization (or synthesis) map: a function on
the phase-space label type `FiniteCharge n` is sent to the corresponding finite
linear combination of Weyl operators. A delta coefficient synthesizes exactly
its labeled Weyl operator. Finally, the cocycle defines a twisted convolution
on phase-space coefficients, and quantization sends that convolution exactly
to operator composition.

These results require a nonzero modulus, so `FiniteCharge n` is finite. No
linear independence, Weyl basis, injectivity, surjectivity, quantization
equivalence, algebra equivalence, CMCM state assignment, geometric sewing
theorem, or arithmetic interpretation is claimed here.
-/

noncomputable section

namespace QFMT

/-- Each finite Weyl map preserves addition on the finite Hilbert state. -/
theorem finiteHilbertWeyl_add
    {n : ℕ} [NeZero n] (a b : ZMod n)
    (ψ φ : FiniteHilbertState n) :
    finiteHilbertWeyl a b (ψ + φ) =
      finiteHilbertWeyl a b ψ + finiteHilbertWeyl a b φ := by
  apply PiLp.ext
  intro x
  simp [finiteHilbertWeyl, finiteWeylUV, finiteBackShift, finiteClock,
    mul_add]

/-- The ordered finite Weyl map as a complex-linear endomorphism. -/
noncomputable def finiteHilbertWeylLinear
    {n : ℕ} [NeZero n] (a b : ZMod n) :
    Module.End ℂ (FiniteHilbertState n) where
  toFun := finiteHilbertWeyl a b
  map_add' := finiteHilbertWeyl_add a b
  map_smul' := finiteHilbertWeyl_smul a b

@[simp]
theorem finiteHilbertWeylLinear_apply
    {n : ℕ} [NeZero n] (a b : ZMod n)
    (ψ : FiniteHilbertState n) :
    finiteHilbertWeylLinear a b ψ = finiteHilbertWeyl a b ψ :=
  rfl

/-- Operator-level projective composition law, with the exact frozen cocycle
sign inherited from `finiteHilbertWeyl_comp`. -/
theorem finiteHilbertWeylLinear_comp
    {n : ℕ} [NeZero n] (a b c d : ZMod n) :
    (finiteHilbertWeylLinear a b).comp (finiteHilbertWeylLinear c d) =
      ZMod.stdAddChar (-(b * c)) •
        finiteHilbertWeylLinear (a + c) (b + d) := by
  apply LinearMap.ext
  intro ψ
  exact finiteHilbertWeyl_comp a b c d ψ

/-- Linear Weyl synthesis from phase-space coefficients to endomorphisms of
the finite cyclic Hilbert state. -/
noncomputable def finiteWeylQuantization
    (n : ℕ) [NeZero n] :
    (FiniteCharge n → ℂ) →ₗ[ℂ] Module.End ℂ (FiniteHilbertState n) where
  toFun f := ∑ q : FiniteCharge n,
    f q • finiteHilbertWeylLinear q.1 q.2
  map_add' f g := by
    simp [Pi.add_apply, add_smul, Finset.sum_add_distrib]
  map_smul' c f := by
    simp [Pi.smul_apply, Finset.smul_sum, smul_smul]

@[simp]
theorem finiteWeylQuantization_apply
    (n : ℕ) [NeZero n] (f : FiniteCharge n → ℂ)
    (ψ : FiniteHilbertState n) :
    finiteWeylQuantization n f ψ =
      ∑ q : FiniteCharge n, f q • finiteHilbertWeyl q.1 q.2 ψ := by
  simp [finiteWeylQuantization]

/-- The delta coefficient at a single finite phase-space label. -/
noncomputable def finiteChargeDelta
    {n : ℕ} [NeZero n] (q : FiniteCharge n) : FiniteCharge n → ℂ :=
  fun r => if r = q then 1 else 0

@[simp]
theorem finiteChargeDelta_apply_self
    {n : ℕ} [NeZero n] (q : FiniteCharge n) :
    finiteChargeDelta q q = 1 := by
  simp [finiteChargeDelta]

/-- A delta phase-space coefficient synthesizes its labeled Weyl operator. -/
theorem finiteWeylQuantization_delta
    (n : ℕ) [NeZero n] (q : FiniteCharge n) :
    finiteWeylQuantization n (finiteChargeDelta q) =
      finiteHilbertWeylLinear q.1 q.2 := by
  classical
  simp [finiteWeylQuantization, finiteChargeDelta]

/-- Twisted convolution for the exact cocycle of the ordered finite Weyl
system. -/
def finiteWeylTwistedConvolution
    {n : ℕ} [NeZero n]
    (κ μ : FiniteCharge n → ℂ) : FiniteCharge n → ℂ :=
  fun r => ∑ q : FiniteCharge n,
    κ q * μ (r - q) *
      ZMod.stdAddChar (-(q.2 * (r - q).1))

/-- Expanding a composite of quantized phase-space kernels exposes the exact
Weyl cocycle coefficient. -/
theorem finiteWeylQuantization_comp_expansion
    (n : ℕ) [NeZero n] (κ μ : FiniteCharge n → ℂ) :
    (finiteWeylQuantization n κ).comp (finiteWeylQuantization n μ) =
      ∑ q : FiniteCharge n, ∑ p : FiniteCharge n,
        (κ q * μ p * ZMod.stdAddChar (-(q.2 * p.1))) •
          finiteHilbertWeylLinear (q.1 + p.1) (q.2 + p.2) := by
  apply LinearMap.ext
  intro ψ
  change
    (∑ q : FiniteCharge n, κ q • finiteHilbertWeylLinear q.1 q.2)
        ((∑ p : FiniteCharge n, μ p • finiteHilbertWeylLinear p.1 p.2) ψ) = _
  simp only [LinearMap.sum_apply, LinearMap.smul_apply]
  simp_rw [map_sum, map_smul]
  simp only [Finset.smul_sum, smul_smul]
  apply Finset.sum_congr rfl
  intro q hq
  apply Finset.sum_congr rfl
  intro p hp
  simp only [finiteHilbertWeylLinear_apply]
  rw [finiteHilbertWeyl_comp]
  rw [smul_smul]

/-- Expanding quantization after twisted convolution yields the same cocycle
sum as operator composition. -/
theorem finiteWeylQuantization_twistedConvolution_expansion
    (n : ℕ) [NeZero n] (κ μ : FiniteCharge n → ℂ) :
    finiteWeylQuantization n (finiteWeylTwistedConvolution κ μ) =
      ∑ q : FiniteCharge n, ∑ p : FiniteCharge n,
        (κ q * μ p * ZMod.stdAddChar (-(q.2 * p.1))) •
          finiteHilbertWeylLinear (q.1 + p.1) (q.2 + p.2) := by
  change
    (∑ r : FiniteCharge n,
      (∑ q : FiniteCharge n,
        κ q * μ (r - q) * ZMod.stdAddChar (-(q.2 * (r - q).1))) •
          finiteHilbertWeylLinear r.1 r.2) = _
  simp_rw [Finset.sum_smul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro q hq
  refine (Fintype.sum_equiv (Equiv.addLeft q)
    (fun p : FiniteCharge n =>
      (κ q * μ p * ZMod.stdAddChar (-(q.2 * p.1))) •
        finiteHilbertWeylLinear (q.1 + p.1) (q.2 + p.2))
    (fun r : FiniteCharge n =>
      (κ q * μ (r - q) * ZMod.stdAddChar (-(q.2 * (r - q).1))) •
        finiteHilbertWeylLinear r.1 r.2) ?_).symm
  intro p
  simp

/-- Finite Weyl quantization sends cocycle-twisted convolution exactly to
composition of the synthesized endomorphisms. -/
theorem finiteWeylQuantization_twistedConvolution
    (n : ℕ) [NeZero n] (κ μ : FiniteCharge n → ℂ) :
    finiteWeylQuantization n (finiteWeylTwistedConvolution κ μ) =
      (finiteWeylQuantization n κ).comp
        (finiteWeylQuantization n μ) := by
  rw [finiteWeylQuantization_twistedConvolution_expansion,
    finiteWeylQuantization_comp_expansion]

end QFMT
