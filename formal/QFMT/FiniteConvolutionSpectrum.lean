import QFMT.FiniteFourierUnitary
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Tactic.NoncommRing

/-!
# Finite cyclic convolution spectrum

This file adds a finite spectral layer to the verified positive-exponent
Fourier transform on `QFMT.FiniteHilbertState`.  A kernel on `ZMod n` defines
the translation-invariant matrix

`Cκ x y = κ (x - y)`.

The existing normalized Fourier unitary diagonalizes this matrix.  A kernel
satisfying `κ (-a) = conj (κ a)` gives a Hermitian matrix and therefore real
Fourier symbols.  The characteristic polynomial, spectral determinant, and
trace powers are then computed exactly.

These are finite-dimensional harmonic-analysis theorems.  They do not define
an arithmetic `L`-function, a Hilbert--Pólya operator, a compact-resolvent
limit, or a regularized determinant, and they imply nothing about the zeros of
the Riemann zeta function.
-/

noncomputable section

namespace QFMT

open scoped ComplexConjugate ZMod

/-- Cyclic convolution of two kernels, with the convention compatible with
`cyclicConvolutionMatrix`. -/
def cyclicConvolution {n : ℕ} [NeZero n]
    (κ μ : ZMod n → ℂ) : ZMod n → ℂ :=
  fun x => ∑ a : ZMod n, κ a * μ (x - a)

/-- The convolution unit concentrated at zero. -/
def cyclicDeltaKernel {n : ℕ} : ZMod n → ℂ :=
  fun x => if x = 0 then 1 else 0

/-- The `m`-fold cyclic convolution power, with the zeroth power equal to the
delta kernel. -/
def cyclicConvolutionPower {n : ℕ} [NeZero n]
    (κ : ZMod n → ℂ) : ℕ → ZMod n → ℂ
  | 0 => cyclicDeltaKernel
  | m + 1 => cyclicConvolution κ (cyclicConvolutionPower κ m)

/-- The translation-invariant matrix associated with a cyclic kernel. -/
def cyclicConvolutionMatrix {n : ℕ} (κ : ZMod n → ℂ) :
    Matrix (ZMod n) (ZMod n) ℂ :=
  fun x y => κ (x - y)

/-- Cyclic convolution acting on the explicit finite Hilbert state space. -/
noncomputable def cyclicConvolutionOperator
    (n : ℕ) [NeZero n] (κ : ZMod n → ℂ) :
    FiniteHilbertState n →L[ℂ] FiniteHilbertState n :=
  Matrix.toEuclideanCLM (n := ZMod n) (𝕜 := ℂ)
    (cyclicConvolutionMatrix κ)

/-- The positive-exponent Fourier symbol compatible with conjugation by
`normalizedFiniteFourierMatrix`. -/
def cyclicFourierSymbol {n : ℕ} [NeZero n]
    (κ : ZMod n → ℂ) (k : ZMod n) : ℂ :=
  ∑ a : ZMod n, κ a * ZMod.stdAddChar (a * k)

@[simp]
theorem cyclicConvolutionMatrix_apply {n : ℕ} (κ : ZMod n → ℂ)
    (x y : ZMod n) :
    cyclicConvolutionMatrix κ x y = κ (x - y) :=
  rfl

@[simp]
theorem cyclicConvolutionMatrix_delta {n : ℕ} [NeZero n] :
    cyclicConvolutionMatrix (cyclicDeltaKernel : ZMod n → ℂ) = 1 := by
  classical
  ext x y
  simp [cyclicConvolutionMatrix, cyclicDeltaKernel, Matrix.one_apply,
    sub_eq_zero]

/-- Kernel convolution is represented by matrix multiplication. -/
theorem cyclicConvolutionMatrix_convolution {n : ℕ} [NeZero n]
    (κ μ : ZMod n → ℂ) :
    cyclicConvolutionMatrix (cyclicConvolution κ μ) =
      cyclicConvolutionMatrix κ * cyclicConvolutionMatrix μ := by
  classical
  ext x z
  simp only [cyclicConvolutionMatrix, cyclicConvolution, Matrix.mul_apply]
  refine (Fintype.sum_equiv (Equiv.subLeft x)
    (fun y : ZMod n => κ (x - y) * μ (y - z))
    (fun a : ZMod n => κ a * μ ((x - z) - a)) ?_).symm
  intro y
  change κ (x - y) * μ (y - z) =
    κ (x - y) * μ ((x - z) - (x - y))
  congr 1
  ring_nf

/-- Matrix powers are exactly convolution powers of the defining kernel. -/
theorem cyclicConvolutionMatrix_pow {n : ℕ} [NeZero n]
    (κ : ZMod n → ℂ) (m : ℕ) :
    cyclicConvolutionMatrix κ ^ m =
      cyclicConvolutionMatrix (cyclicConvolutionPower κ m) := by
  induction m with
  | zero =>
      simp [cyclicConvolutionPower, cyclicConvolutionMatrix_delta]
  | succ m ih =>
      rw [pow_succ']
      rw [ih]
      rw [← cyclicConvolutionMatrix_convolution]
      rfl

/-- Trace of a cyclic convolution matrix is the cardinality times the value of
the kernel at zero. -/
theorem trace_cyclicConvolutionMatrix {n : ℕ} [NeZero n]
    (κ : ZMod n → ℂ) :
    Matrix.trace (cyclicConvolutionMatrix κ) = (n : ℂ) * κ 0 := by
  classical
  simp [Matrix.trace, cyclicConvolutionMatrix, ZMod.card]

/-- Closed-walk/return-amplitude form of the finite trace formula. -/
theorem cyclicConvolution_trace_power_return {n : ℕ} [NeZero n]
    (κ : ZMod n → ℂ) (m : ℕ) :
    Matrix.trace (cyclicConvolutionMatrix κ ^ m) =
      (n : ℂ) * cyclicConvolutionPower κ m 0 := by
  rw [cyclicConvolutionMatrix_pow, trace_cyclicConvolutionMatrix]

/-- Entry formula for the adjoint normalized Fourier matrix. -/
theorem normalizedFiniteFourierMatrix_conjTranspose_apply
    (n : ℕ) [NeZero n] (x k : ZMod n) :
    (normalizedFiniteFourierMatrix n).conjTranspose x k =
      finiteFourierNormalization n * ZMod.stdAddChar (-(x * k)) := by
  rw [Matrix.conjTranspose_apply, normalizedFiniteFourierMatrix_apply,
    star_mul, star_finiteFourierNormalization]
  have hchar :=
    (AddChar.map_neg_eq_conj
      (ψ := (ZMod.stdAddChar : AddChar (ZMod n) ℂ)) (x * k)).symm
  change star (ZMod.stdAddChar (x * k)) * finiteFourierNormalization n = _
  rw [show star (ZMod.stdAddChar (x * k)) =
      ZMod.stdAddChar (-(x * k)) by exact hchar]
  ring

/-- The second unitary matrix identity, named in the concrete Fourier
notation used below. -/
theorem normalizedFiniteFourierMatrix_mul_conjTranspose
    (n : ℕ) [NeZero n] :
    normalizedFiniteFourierMatrix n *
        (normalizedFiniteFourierMatrix n).conjTranspose = 1 :=
  (normalizedFiniteFourierUnitaryMatrix n).property.2

/-- Every column of the adjoint Fourier matrix is an eigenvector of cyclic
convolution, with eigenvalue the corresponding Fourier symbol. -/
theorem cyclicConvolutionMatrix_mul_fourierAdjoint
    (n : ℕ) [NeZero n] (κ : ZMod n → ℂ) :
    cyclicConvolutionMatrix κ *
        (normalizedFiniteFourierMatrix n).conjTranspose =
      (normalizedFiniteFourierMatrix n).conjTranspose *
        Matrix.diagonal (cyclicFourierSymbol κ) := by
  classical
  ext x k
  rw [Matrix.mul_diagonal]
  simp only [Matrix.mul_apply, cyclicConvolutionMatrix_apply,
    normalizedFiniteFourierMatrix_conjTranspose_apply]
  simp only [cyclicFourierSymbol]
  have hreindex :
      (∑ y : ZMod n,
          κ (x - y) *
            (finiteFourierNormalization n *
              ZMod.stdAddChar (-(y * k)))) =
        ∑ a : ZMod n,
          κ a *
            (finiteFourierNormalization n *
              ZMod.stdAddChar (-((x - a) * k))) := by
    exact Fintype.sum_equiv (Equiv.subLeft x) _ _ (fun y => by
      simp only [Equiv.subLeft_apply]
      congr 2
      ring_nf)
  rw [hreindex]
  have hterm (a : ZMod n) :
      κ a *
          (finiteFourierNormalization n *
            ZMod.stdAddChar (-((x - a) * k))) =
          (finiteFourierNormalization n *
            ZMod.stdAddChar (-(x * k))) *
          (κ a * ZMod.stdAddChar (a * k)) := by
    have hchar :
        ZMod.stdAddChar (-((x - a) * k)) =
          ZMod.stdAddChar (-(x * k)) * ZMod.stdAddChar (a * k) := by
      rw [← ZMod.stdAddChar.map_add_eq_mul]
      congr 1
      ring
    rw [hchar]
    ring
  simp_rw [hterm]
  rw [← Finset.mul_sum]

/-- The existing normalized Fourier unitary diagonalizes every cyclic
convolution matrix. -/
theorem unitaryFourier_diagonalizes_cyclicConvolution
    (n : ℕ) [NeZero n] (κ : ZMod n → ℂ) :
    normalizedFiniteFourierMatrix n * cyclicConvolutionMatrix κ *
        (normalizedFiniteFourierMatrix n).conjTranspose =
      Matrix.diagonal (cyclicFourierSymbol κ) := by
  rw [Matrix.mul_assoc, cyclicConvolutionMatrix_mul_fourierAdjoint]
  rw [← Matrix.mul_assoc]
  rw [normalizedFiniteFourierMatrix_mul_conjTranspose, one_mul]

/-- The unnormalized negative character compatible with the project's
positive-exponent Fourier symbol. -/
noncomputable def cyclicNegativeCharacter
    (n : ℕ) [NeZero n] (k : ZMod n) : ZMod n → ℂ :=
  fun x => ZMod.stdAddChar (-(x * k))

/-- The negative character bundled as a state in the explicit finite Hilbert
space. -/
noncomputable def cyclicNegativeCharacterState
    (n : ℕ) [NeZero n] (k : ZMod n) : FiniteHilbertState n :=
  WithLp.toLp 2 (cyclicNegativeCharacter n k)

/-- Every negative character is an eigenvector of the convolution matrix for
the corresponding positive Fourier symbol. -/
theorem cyclicConvolutionMatrix_negativeCharacter_eigen
    (n : ℕ) [NeZero n] (κ : ZMod n → ℂ) (k : ZMod n) :
    (cyclicConvolutionMatrix κ).mulVec (cyclicNegativeCharacter n k) =
      cyclicFourierSymbol κ k • cyclicNegativeCharacter n k := by
  funext x
  simp only [Matrix.mulVec, dotProduct, cyclicConvolutionMatrix_apply,
    cyclicNegativeCharacter, cyclicFourierSymbol, Pi.smul_apply, smul_eq_mul]
  have hreindex :
      (∑ y : ZMod n, κ (x - y) * ZMod.stdAddChar (-(y * k))) =
        ∑ a : ZMod n, κ a * ZMod.stdAddChar (-((x - a) * k)) := by
    refine Fintype.sum_equiv (Equiv.subLeft x) _ _ (fun y => ?_)
    simp
  rw [hreindex]
  have hterm (a : ZMod n) :
      κ a * ZMod.stdAddChar (-((x - a) * k)) =
        (κ a * ZMod.stdAddChar (a * k)) *
          ZMod.stdAddChar (-(x * k)) := by
    have hphase : -((x - a) * k) = a * k + -(x * k) := by ring
    rw [hphase, ZMod.stdAddChar.map_add_eq_mul]
    ring
  simp_rw [hterm]
  rw [Finset.sum_mul]

/-- Operator form of the negative-character eigen-equation. -/
theorem cyclicConvolutionOperator_negativeCharacter_eigen
    (n : ℕ) [NeZero n] (κ : ZMod n → ℂ) (k : ZMod n) :
    cyclicConvolutionOperator n κ (cyclicNegativeCharacterState n k) =
      cyclicFourierSymbol κ k • cyclicNegativeCharacterState n k := by
  change Matrix.toEuclideanCLM (n := ZMod n) (𝕜 := ℂ)
      (cyclicConvolutionMatrix κ)
      (WithLp.toLp 2 (cyclicNegativeCharacter n k)) =
    cyclicFourierSymbol κ k • WithLp.toLp 2 (cyclicNegativeCharacter n k)
  rw [Matrix.toEuclideanCLM_toLp, ← WithLp.toLp_smul,
    cyclicConvolutionMatrix_negativeCharacter_eigen]

/-- A character state is nonzero. -/
theorem cyclicNegativeCharacterState_ne_zero
    (n : ℕ) [NeZero n] (k : ZMod n) :
    cyclicNegativeCharacterState n k ≠ 0 := by
  intro h
  change WithLp.toLp 2 (cyclicNegativeCharacter n k) = 0 at h
  have hfun : cyclicNegativeCharacter n k = 0 :=
    (WithLp.toLp_eq_zero 2).mp h
  have h0 := congrFun hfun (0 : ZMod n)
  simp [cyclicNegativeCharacter] at h0

/-- The operator eigen-equation together with the nonzero witness, packaged in
Mathlib's eigenspace API. -/
theorem cyclicConvolutionOperator_hasEigenvector
    (n : ℕ) [NeZero n] (κ : ZMod n → ℂ) (k : ZMod n) :
    Module.End.HasEigenvector (cyclicConvolutionOperator n κ).toLinearMap
      (cyclicFourierSymbol κ k) (cyclicNegativeCharacterState n k) := by
  rw [Module.End.hasEigenvector_iff, Module.End.mem_eigenspace_iff]
  exact ⟨cyclicConvolutionOperator_negativeCharacter_eigen n κ k,
    cyclicNegativeCharacterState_ne_zero n k⟩

/-- Reconstruction of the convolution matrix from its Fourier diagonal. -/
theorem cyclicConvolutionMatrix_eq_fourierAdjoint_mul_diagonal_mul_fourier
    (n : ℕ) [NeZero n] (κ : ZMod n → ℂ) :
    cyclicConvolutionMatrix κ =
      (normalizedFiniteFourierMatrix n).conjTranspose *
        Matrix.diagonal (cyclicFourierSymbol κ) *
          normalizedFiniteFourierMatrix n := by
  calc
    cyclicConvolutionMatrix κ =
        ((normalizedFiniteFourierMatrix n).conjTranspose *
          normalizedFiniteFourierMatrix n) *
            cyclicConvolutionMatrix κ *
              ((normalizedFiniteFourierMatrix n).conjTranspose *
                normalizedFiniteFourierMatrix n) := by
          rw [normalizedFiniteFourierMatrix_conjTranspose_mul]
          simp
    _ = (normalizedFiniteFourierMatrix n).conjTranspose *
        (normalizedFiniteFourierMatrix n * cyclicConvolutionMatrix κ *
          (normalizedFiniteFourierMatrix n).conjTranspose) *
            normalizedFiniteFourierMatrix n := by
          simp only [Matrix.mul_assoc]
    _ = (normalizedFiniteFourierMatrix n).conjTranspose *
        Matrix.diagonal (cyclicFourierSymbol κ) *
          normalizedFiniteFourierMatrix n := by
          rw [unitaryFourier_diagonalizes_cyclicConvolution]

/-- The characteristic polynomial factors through the explicit Fourier
symbols. -/
theorem cyclicConvolution_charpoly_factorization
    (n : ℕ) [NeZero n] (κ : ZMod n → ℂ) :
    (cyclicConvolutionMatrix κ).charpoly =
      ∏ k : ZMod n,
        (Polynomial.X - Polynomial.C (cyclicFourierSymbol κ k)) := by
  classical
  rw [cyclicConvolutionMatrix_eq_fourierAdjoint_mul_diagonal_mul_fourier]
  calc
    (((normalizedFiniteFourierMatrix n).conjTranspose *
        Matrix.diagonal (cyclicFourierSymbol κ)) *
          normalizedFiniteFourierMatrix n).charpoly =
      (normalizedFiniteFourierMatrix n *
        ((normalizedFiniteFourierMatrix n).conjTranspose *
          Matrix.diagonal (cyclicFourierSymbol κ))).charpoly :=
        Matrix.charpoly_mul_comm _ _
    _ = (((normalizedFiniteFourierMatrix n *
        (normalizedFiniteFourierMatrix n).conjTranspose) *
          Matrix.diagonal (cyclicFourierSymbol κ))).charpoly := by
        rw [Matrix.mul_assoc]
    _ = (Matrix.diagonal (cyclicFourierSymbol κ)).charpoly := by
        rw [normalizedFiniteFourierMatrix_mul_conjTranspose, one_mul]
    _ = ∏ k : ZMod n,
        (Polynomial.X - Polynomial.C (cyclicFourierSymbol κ k)) :=
      Matrix.charpoly_diagonal _

/-- Finite spectral determinant: the determinant of `zI - Cκ` is the product
over the explicitly computed Fourier eigenvalues. -/
theorem cyclicConvolution_spectralDeterminant
    (n : ℕ) [NeZero n] (κ : ZMod n → ℂ) (z : ℂ) :
    (Matrix.scalar (ZMod n) z - cyclicConvolutionMatrix κ).det =
      ∏ k : ZMod n, (z - cyclicFourierSymbol κ k) := by
  rw [← Matrix.eval_charpoly]
  rw [cyclicConvolution_charpoly_factorization]
  simp only [Polynomial.eval_prod, Polynomial.eval_sub, Polynomial.eval_X,
    Polynomial.eval_C]

/-- Spectral side of the finite trace formula. -/
theorem cyclicConvolution_trace_power_spectral
    (n : ℕ) [NeZero n] (κ : ZMod n → ℂ) (m : ℕ) :
    Matrix.trace (cyclicConvolutionMatrix κ ^ m) =
      ∑ k : ZMod n, (cyclicFourierSymbol κ k) ^ m := by
  classical
  rw [cyclicConvolutionMatrix_eq_fourierAdjoint_mul_diagonal_mul_fourier]
  have hpow :
      (((normalizedFiniteFourierMatrix n).conjTranspose *
          Matrix.diagonal (cyclicFourierSymbol κ) *
            normalizedFiniteFourierMatrix n) ^ m) =
        (normalizedFiniteFourierMatrix n).conjTranspose *
          (Matrix.diagonal (cyclicFourierSymbol κ) ^ m) *
            normalizedFiniteFourierMatrix n := by
    induction m with
    | zero =>
        simp [normalizedFiniteFourierMatrix_conjTranspose_mul]
    | succ m ih =>
        rw [pow_succ, ih]
        rw [pow_succ]
        calc
          ((normalizedFiniteFourierMatrix n).conjTranspose *
              Matrix.diagonal (cyclicFourierSymbol κ) ^ m *
                normalizedFiniteFourierMatrix n) *
              ((normalizedFiniteFourierMatrix n).conjTranspose *
                Matrix.diagonal (cyclicFourierSymbol κ) *
                  normalizedFiniteFourierMatrix n) =
            (normalizedFiniteFourierMatrix n).conjTranspose *
              Matrix.diagonal (cyclicFourierSymbol κ) ^ m *
                (normalizedFiniteFourierMatrix n *
                  (normalizedFiniteFourierMatrix n).conjTranspose) *
                    Matrix.diagonal (cyclicFourierSymbol κ) *
                      normalizedFiniteFourierMatrix n := by
                noncomm_ring
          _ = (normalizedFiniteFourierMatrix n).conjTranspose *
              (Matrix.diagonal (cyclicFourierSymbol κ) ^ m *
                Matrix.diagonal (cyclicFourierSymbol κ)) *
                  normalizedFiniteFourierMatrix n := by
                rw [normalizedFiniteFourierMatrix_mul_conjTranspose]
                simp only [mul_one, Matrix.mul_assoc]
  rw [hpow]
  rw [Matrix.trace_mul_cycle]
  rw [normalizedFiniteFourierMatrix_mul_conjTranspose, one_mul]
  rw [Matrix.diagonal_pow, Matrix.trace_diagonal]
  rfl

/-- Complete finite trace formula: closed convolution returns equal the sum of
spectral powers. -/
theorem cyclicConvolution_trace_formula
    (n : ℕ) [NeZero n] (κ : ZMod n → ℂ) (m : ℕ) :
    (n : ℂ) * cyclicConvolutionPower κ m 0 =
      ∑ k : ZMod n, (cyclicFourierSymbol κ k) ^ m := by
  rw [← cyclicConvolution_trace_power_return]
  exact cyclicConvolution_trace_power_spectral n κ m

/-- The kernel symmetry required for a self-adjoint cyclic convolution
operator. -/
def IsHermitianCyclicKernel {n : ℕ} (κ : ZMod n → ℂ) : Prop :=
  ∀ a, κ (-a) = star (κ a)

/-- A conjugate-symmetric cyclic kernel gives a Hermitian convolution matrix. -/
theorem cyclicConvolutionMatrix_isHermitian
    {n : ℕ} [NeZero n] (κ : ZMod n → ℂ)
    (hκ : IsHermitianCyclicKernel κ) :
    Matrix.IsHermitian (cyclicConvolutionMatrix κ) := by
  change (cyclicConvolutionMatrix κ).conjTranspose =
    cyclicConvolutionMatrix κ
  ext x y
  simp only [cyclicConvolutionMatrix_apply, Matrix.conjTranspose_apply]
  rw [← hκ (y - x)]
  congr 1
  ring

/-- A conjugate-symmetric kernel therefore gives a genuinely self-adjoint
continuous operator on the explicit finite Hilbert state space. -/
theorem cyclicConvolutionOperator_isSelfAdjoint
    (n : ℕ) [NeZero n] (κ : ZMod n → ℂ)
    (hκ : IsHermitianCyclicKernel κ) :
    IsSelfAdjoint (cyclicConvolutionOperator n κ) := by
  rw [isSelfAdjoint_iff]
  change star (Matrix.toEuclideanCLM (n := ZMod n) (𝕜 := ℂ)
      (cyclicConvolutionMatrix κ)) =
    Matrix.toEuclideanCLM (n := ZMod n) (𝕜 := ℂ)
      (cyclicConvolutionMatrix κ)
  rw [← map_star, Matrix.star_eq_conjTranspose,
    (cyclicConvolutionMatrix_isHermitian κ hκ).eq]

/-- Under the Hermitian kernel condition, every Fourier symbol is real in the
precise sense of being fixed by complex conjugation. -/
theorem cyclicFourierSymbol_star_eq
    {n : ℕ} [NeZero n] (κ : ZMod n → ℂ)
    (hκ : IsHermitianCyclicKernel κ) (k : ZMod n) :
    star (cyclicFourierSymbol κ k) = cyclicFourierSymbol κ k := by
  classical
  change (starRingEnd ℂ) (∑ a : ZMod n,
    κ a * ZMod.stdAddChar (a * k)) =
      ∑ a : ZMod n, κ a * ZMod.stdAddChar (a * k)
  rw [map_sum]
  change (∑ a : ZMod n,
      star (κ a * ZMod.stdAddChar (a * k))) =
    ∑ a : ZMod n, κ a * ZMod.stdAddChar (a * k)
  have hterm (a : ZMod n) :
      star (κ a * ZMod.stdAddChar (a * k)) =
        ZMod.stdAddChar (-(a * k)) * κ (-a) := by
    rw [star_mul]
    rw [show star (ZMod.stdAddChar (a * k)) =
        ZMod.stdAddChar (-(a * k)) by
      exact (AddChar.map_neg_eq_conj
        (ψ := (ZMod.stdAddChar : AddChar (ZMod n) ℂ)) (a * k)).symm]
    rw [← hκ a]
  simp_rw [hterm]
  exact Fintype.sum_equiv (Equiv.neg (ZMod n))
    (fun a : ZMod n => ZMod.stdAddChar (-(a * k)) * κ (-a))
    (fun b : ZMod n => κ b * ZMod.stdAddChar (b * k))
    (fun a => by
      simp only [Equiv.neg_apply]
      rw [show -(a * k) = (-a) * k by ring]
      ring)

/-- Equivalent imaginary-part formulation of the reality of the Fourier
symbol. -/
theorem cyclicFourierSymbol_im_eq_zero
    {n : ℕ} [NeZero n] (κ : ZMod n → ℂ)
    (hκ : IsHermitianCyclicKernel κ) (k : ZMod n) :
    (cyclicFourierSymbol κ k).im = 0 := by
  apply Complex.conj_eq_iff_im.mp
  simpa [RCLike.star_def] using cyclicFourierSymbol_star_eq κ hκ k

end QFMT
