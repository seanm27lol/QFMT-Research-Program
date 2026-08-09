import QFMT.FiniteConvolutionSpectrum

/-!
# Finite cyclic convolution sewing

This module packages cyclic convolution as an associative, unital finite
sewing law. Its translation-invariant matrix realizes sewing as matrix
multiplication, its continuous operator realizes sewing as composition, and
the Fourier symbol turns sewing into pointwise multiplication. Closing a
two-kernel composite is computed both as a return amplitude and as a spectral
pairing.

This is a finite algebraic operator-sewing theorem. It is not the geometric
seam pushout of `QFMT.TopologicalChargeGluing`, a TQFT state assignment, an
excision theorem, factorization homology, or an arithmetic trace formula.
-/

noncomputable section

namespace QFMT

open scoped ComplexConjugate ZMod

/-- A cyclic kernel is recovered from its translation-invariant matrix. -/
theorem cyclicConvolutionMatrix_injective (n : ℕ) :
    Function.Injective
      (cyclicConvolutionMatrix : (ZMod n → ℂ) →
        Matrix (ZMod n) (ZMod n) ℂ) := by
  intro κ μ h
  funext x
  have hx := congrArg (fun A => A x 0) h
  simpa [cyclicConvolutionMatrix] using hx

/-- Associativity of finite cyclic kernel sewing. -/
theorem cyclicConvolution_assoc
    {n : ℕ} [NeZero n] (κ μ ν : ZMod n → ℂ) :
    cyclicConvolution (cyclicConvolution κ μ) ν =
      cyclicConvolution κ (cyclicConvolution μ ν) := by
  apply cyclicConvolutionMatrix_injective n
  simp only [cyclicConvolutionMatrix_convolution, Matrix.mul_assoc]

/-- The delta kernel is a left unit for cyclic kernel sewing. -/
theorem cyclicDeltaKernel_convolution
    {n : ℕ} [NeZero n] (κ : ZMod n → ℂ) :
    cyclicConvolution (cyclicDeltaKernel : ZMod n → ℂ) κ = κ := by
  apply cyclicConvolutionMatrix_injective n
  rw [cyclicConvolutionMatrix_convolution, cyclicConvolutionMatrix_delta,
    one_mul]

/-- The delta kernel is a right unit for cyclic kernel sewing. -/
theorem cyclicConvolution_deltaKernel
    {n : ℕ} [NeZero n] (κ : ZMod n → ℂ) :
    cyclicConvolution κ (cyclicDeltaKernel : ZMod n → ℂ) = κ := by
  apply cyclicConvolutionMatrix_injective n
  rw [cyclicConvolutionMatrix_convolution, cyclicConvolutionMatrix_delta,
    mul_one]

/-- Kernel sewing is continuous-operator composition. -/
theorem cyclicConvolutionOperator_convolution
    (n : ℕ) [NeZero n] (κ μ : ZMod n → ℂ) :
    cyclicConvolutionOperator n (cyclicConvolution κ μ) =
      (cyclicConvolutionOperator n κ).comp
        (cyclicConvolutionOperator n μ) := by
  unfold cyclicConvolutionOperator
  rw [cyclicConvolutionMatrix_convolution]
  exact map_mul (Matrix.toEuclideanCLM (n := ZMod n) (𝕜 := ℂ))
    (cyclicConvolutionMatrix κ) (cyclicConvolutionMatrix μ)

/-- The delta kernel realizes the identity continuous operator. -/
theorem cyclicConvolutionOperator_delta
    (n : ℕ) [NeZero n] :
    cyclicConvolutionOperator n
        (cyclicDeltaKernel : ZMod n → ℂ) =
      ContinuousLinearMap.id ℂ (FiniteHilbertState n) := by
  unfold cyclicConvolutionOperator
  rw [cyclicConvolutionMatrix_delta]
  exact map_one (Matrix.toEuclideanCLM (n := ZMod n) (𝕜 := ℂ))

/-- Fourier symbols turn finite kernel sewing into pointwise multiplication. -/
theorem cyclicFourierSymbol_convolution
    (n : ℕ) [NeZero n] (κ μ : ZMod n → ℂ) (k : ZMod n) :
    cyclicFourierSymbol (cyclicConvolution κ μ) k =
      cyclicFourierSymbol κ k * cyclicFourierSymbol μ k := by
  have hdiag :
      Matrix.diagonal (cyclicFourierSymbol (cyclicConvolution κ μ)) =
        Matrix.diagonal (cyclicFourierSymbol κ) *
          Matrix.diagonal (cyclicFourierSymbol μ) := by
    calc
      Matrix.diagonal (cyclicFourierSymbol (cyclicConvolution κ μ)) =
          normalizedFiniteFourierMatrix n *
            cyclicConvolutionMatrix (cyclicConvolution κ μ) *
              (normalizedFiniteFourierMatrix n).conjTranspose :=
        (unitaryFourier_diagonalizes_cyclicConvolution n
          (cyclicConvolution κ μ)).symm
      _ = normalizedFiniteFourierMatrix n *
            (cyclicConvolutionMatrix κ * cyclicConvolutionMatrix μ) *
              (normalizedFiniteFourierMatrix n).conjTranspose := by
        rw [cyclicConvolutionMatrix_convolution]
      _ = normalizedFiniteFourierMatrix n * cyclicConvolutionMatrix κ *
            ((normalizedFiniteFourierMatrix n).conjTranspose *
              normalizedFiniteFourierMatrix n) *
                cyclicConvolutionMatrix μ *
                  (normalizedFiniteFourierMatrix n).conjTranspose := by
        rw [normalizedFiniteFourierMatrix_conjTranspose_mul]
        simp only [mul_one, Matrix.mul_assoc]
      _ = (normalizedFiniteFourierMatrix n * cyclicConvolutionMatrix κ *
            (normalizedFiniteFourierMatrix n).conjTranspose) *
          (normalizedFiniteFourierMatrix n * cyclicConvolutionMatrix μ *
            (normalizedFiniteFourierMatrix n).conjTranspose) := by
        noncomm_ring
      _ = _ := by
        rw [unitaryFourier_diagonalizes_cyclicConvolution,
          unitaryFourier_diagonalizes_cyclicConvolution]
  have hk := congrFun (congrFun hdiag k) k
  simpa using hk

/-- Closing a composite convolution operator gives the return amplitude of
the sewn kernel. -/
theorem cyclicConvolution_trace_composition_return
    (n : ℕ) [NeZero n] (κ μ : ZMod n → ℂ) :
    Matrix.trace
        (cyclicConvolutionMatrix κ * cyclicConvolutionMatrix μ) =
      (n : ℂ) * cyclicConvolution κ μ 0 := by
  rw [← cyclicConvolutionMatrix_convolution]
  exact trace_cyclicConvolutionMatrix (cyclicConvolution κ μ)

/-- Closing a composite convolution operator is the pairing of its two
Fourier symbols. -/
theorem cyclicConvolution_trace_composition_spectral
    (n : ℕ) [NeZero n] (κ μ : ZMod n → ℂ) :
    Matrix.trace
        (cyclicConvolutionMatrix κ * cyclicConvolutionMatrix μ) =
      ∑ k : ZMod n, cyclicFourierSymbol κ k * cyclicFourierSymbol μ k := by
  rw [← cyclicConvolutionMatrix_convolution]
  simpa [cyclicFourierSymbol_convolution] using
    (cyclicConvolution_trace_power_spectral n (cyclicConvolution κ μ) 1)

end QFMT
