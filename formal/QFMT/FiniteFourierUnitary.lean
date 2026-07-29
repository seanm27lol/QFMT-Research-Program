import QFMT.FiniteFourier
import Mathlib.Analysis.CStarAlgebra.Matrix
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-!
# The normalized finite Fourier transform as a unitary operator

The algebraically normalized transform in `QFMT.FiniteFourier` is a convenient
linear equivalence on plain functions.  A quantum operation, however, must be
stated on a Hilbert space with the `L²` norm and must preserve that norm.

For every nonzero modulus `n`, this file uses the explicit finite Hilbert space

`EuclideanSpace ℂ (ZMod n)`

and the positive-exponent Fourier matrix

`n⁻¹ᐟ² exp(2π i xk/n)`.

Character orthogonality proves that this matrix is unitary.  Later declarations
compare the resulting linear isometry equivalence with the already verified
Weyl-operator rotation.  This is an exact finite operational certificate; it
does not construct a geometric Fourier--Mukai transform, topological defect,
factorization-homology theory, or hardware implementation.
-/

noncomputable section

namespace QFMT

open scoped ComplexConjugate ZMod

/-- The explicit `L²` state space of a nonzero finite cyclic register. -/
abbrev FiniteHilbertState (n : ℕ) := EuclideanSpace ℂ (ZMod n)

/-- The real positive normalization coefficient `1 / √n`, viewed in `ℂ`. -/
noncomputable def finiteFourierNormalization (n : ℕ) : ℂ :=
  ((Real.sqrt (n : ℝ))⁻¹ : ℝ)

@[simp]
theorem star_finiteFourierNormalization (n : ℕ) :
    star (finiteFourierNormalization n) = finiteFourierNormalization n := by
  simp [finiteFourierNormalization]

theorem finiteFourierNormalization_sq_mul_card
    (n : ℕ) [NeZero n] :
    finiteFourierNormalization n * finiteFourierNormalization n * (n : ℂ) = 1 := by
  have hn : 0 < (n : ℝ) := by
    exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne n)
  have hsqrt : Real.sqrt (n : ℝ) ≠ 0 := (Real.sqrt_pos.2 hn).ne'
  have hsquare :
      Real.sqrt (n : ℝ) * Real.sqrt (n : ℝ) = (n : ℝ) := by
    nlinarith [Real.sq_sqrt hn.le]
  have hreal :
      (Real.sqrt (n : ℝ))⁻¹ * (Real.sqrt (n : ℝ))⁻¹ * (n : ℝ) = 1 := by
    nth_rw 3 [← hsquare]
    calc
      (Real.sqrt (n : ℝ))⁻¹ * (Real.sqrt (n : ℝ))⁻¹ *
          (Real.sqrt (n : ℝ) * Real.sqrt (n : ℝ)) =
        ((Real.sqrt (n : ℝ))⁻¹ * Real.sqrt (n : ℝ)) *
          ((Real.sqrt (n : ℝ))⁻¹ * Real.sqrt (n : ℝ)) := by ring
      _ = 1 := by simp [hsqrt]
  change
    ((↑((Real.sqrt (n : ℝ))⁻¹) : ℂ) *
          ↑((Real.sqrt (n : ℝ))⁻¹) * (n : ℂ)) = 1
  exact_mod_cast hreal

theorem finiteFourierNormalization_eq_sqrt_mul_inv_card
    (n : ℕ) [NeZero n] :
    finiteFourierNormalization n =
      (Real.sqrt (n : ℝ) : ℂ) * (n : ℂ)⁻¹ := by
  have hn : 0 < (n : ℝ) := by
    exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne n)
  have hsqrt : Real.sqrt (n : ℝ) ≠ 0 := (Real.sqrt_pos.2 hn).ne'
  have hn0 : (n : ℝ) ≠ 0 := hn.ne'
  have hsquare :
      Real.sqrt (n : ℝ) * Real.sqrt (n : ℝ) = (n : ℝ) := by
    nlinarith [Real.sq_sqrt hn.le]
  have hreal :
      (Real.sqrt (n : ℝ))⁻¹ =
        Real.sqrt (n : ℝ) * (n : ℝ)⁻¹ := by
    field_simp [hsqrt, hn0]
    nlinarith
  change
    (↑((Real.sqrt (n : ℝ))⁻¹) : ℂ) =
      (Real.sqrt (n : ℝ) : ℂ) * (((n : ℝ) : ℂ))⁻¹
  rw [← Complex.ofReal_inv]
  exact_mod_cast hreal

/-- Orthogonality of the canonical additive character in the exact convention
used by the positive-exponent Fourier matrix. -/
theorem sum_stdAddChar_mul
    (n : ℕ) [NeZero n] (t : ZMod n) :
    ∑ k : ZMod n, ZMod.stdAddChar (k * t) =
      if t = 0 then (n : ℂ) else 0 := by
  simpa using
    (AddChar.sum_mulShift t (ZMod.isPrimitive_stdAddChar n))

/-- The positive-exponent Fourier matrix with quantum-mechanical
`1 / √n` normalization.  Rows are output labels and columns are input labels. -/
noncomputable def normalizedFiniteFourierMatrix
    (n : ℕ) [NeZero n] : Matrix (ZMod n) (ZMod n) ℂ :=
  fun k x =>
    finiteFourierNormalization n * ZMod.stdAddChar (x * k)

@[simp]
theorem normalizedFiniteFourierMatrix_apply
    (n : ℕ) [NeZero n] (k x : ZMod n) :
    normalizedFiniteFourierMatrix n k x =
      finiteFourierNormalization n * ZMod.stdAddChar (x * k) :=
  rfl

theorem normalizedFiniteFourierMatrix_conjTranspose_mul
    (n : ℕ) [NeZero n] :
    (normalizedFiniteFourierMatrix n).conjTranspose *
        normalizedFiniteFourierMatrix n = 1 := by
  classical
  ext i j
  simp only [Matrix.mul_apply, Matrix.conjTranspose_apply,
    normalizedFiniteFourierMatrix_apply]
  have hterm (x : ZMod n) :
      star
          (finiteFourierNormalization n *
            ZMod.stdAddChar (i * x)) *
          (finiteFourierNormalization n *
            ZMod.stdAddChar (j * x)) =
        finiteFourierNormalization n * finiteFourierNormalization n *
          ZMod.stdAddChar (x * (j - i)) := by
    calc
      star
            (finiteFourierNormalization n *
              ZMod.stdAddChar (i * x)) *
          (finiteFourierNormalization n *
            ZMod.stdAddChar (j * x)) =
        finiteFourierNormalization n * finiteFourierNormalization n *
          (conj (ZMod.stdAddChar (i * x)) *
            ZMod.stdAddChar (j * x)) := by
          rw [star_mul, star_finiteFourierNormalization]
          change
            (conj (ZMod.stdAddChar (i * x)) *
                finiteFourierNormalization n) *
                (finiteFourierNormalization n *
                  ZMod.stdAddChar (j * x)) =
              finiteFourierNormalization n * finiteFourierNormalization n *
                (conj (ZMod.stdAddChar (i * x)) *
                  ZMod.stdAddChar (j * x))
          ring
      _ = finiteFourierNormalization n * finiteFourierNormalization n *
          (ZMod.stdAddChar (-(i * x)) *
            ZMod.stdAddChar (j * x)) := by
          rw [AddChar.map_neg_eq_conj]
      _ = finiteFourierNormalization n * finiteFourierNormalization n *
          ZMod.stdAddChar (-(i * x) + j * x) := by
          rw [ZMod.stdAddChar.map_add_eq_mul]
      _ = finiteFourierNormalization n * finiteFourierNormalization n *
          ZMod.stdAddChar (x * (j - i)) := by
          congr 2
          ring
  simp_rw [hterm]
  rw [← Finset.mul_sum, sum_stdAddChar_mul]
  by_cases hij : i = j
  · subst j
    simp [finiteFourierNormalization_sq_mul_card]
  · have hji : j ≠ i := fun h => hij h.symm
    have ht : j - i ≠ 0 := sub_ne_zero.mpr hji
    rw [if_neg ht]
    simp [hij]

/-- The normalized Fourier matrix is a unitary matrix. -/
theorem normalizedFiniteFourierMatrix_mem_unitaryGroup
    (n : ℕ) [NeZero n] :
    normalizedFiniteFourierMatrix n ∈
      Matrix.unitaryGroup (ZMod n) ℂ := by
  rw [Matrix.mem_unitaryGroup_iff']
  simpa only [Matrix.star_eq_conjTranspose] using
    normalizedFiniteFourierMatrix_conjTranspose_mul n

/-- The normalized Fourier matrix, bundled as an element of the matrix
unitary group. -/
noncomputable def normalizedFiniteFourierUnitaryMatrix
    (n : ℕ) [NeZero n] :
    Matrix.unitaryGroup (ZMod n) ℂ :=
  ⟨normalizedFiniteFourierMatrix n,
    normalizedFiniteFourierMatrix_mem_unitaryGroup n⟩

/-- The normalized Fourier matrix acting continuously on the explicit finite
Hilbert space, bundled as a unitary endomorphism. -/
noncomputable def normalizedFiniteFourierOperator
    (n : ℕ) [NeZero n] :
    unitary
      (FiniteHilbertState n →L[ℂ] FiniteHilbertState n) := by
  refine
    ⟨Matrix.toEuclideanCLM (n := ZMod n) (𝕜 := ℂ)
        (normalizedFiniteFourierMatrix n), ?_⟩
  rcases normalizedFiniteFourierMatrix_mem_unitaryGroup n with
    ⟨hleft, hright⟩
  constructor
  · simpa only [map_star, map_mul, map_one] using
      congrArg
        (fun A =>
          Matrix.toEuclideanCLM (n := ZMod n) (𝕜 := ℂ) A)
        hleft
  · simpa only [map_star, map_mul, map_one] using
      congrArg
        (fun A =>
          Matrix.toEuclideanCLM (n := ZMod n) (𝕜 := ℂ) A)
        hright

/-- The quantum-mechanically normalized finite Fourier transform as a linear
isometry equivalence of the declared Hilbert state space. -/
noncomputable def unitaryFiniteFourier
    (n : ℕ) [NeZero n] :
    FiniteHilbertState n ≃ₗᵢ[ℂ] FiniteHilbertState n :=
  Unitary.linearIsometryEquiv (normalizedFiniteFourierOperator n)

@[simp]
theorem unitaryFiniteFourier_norm
    (n : ℕ) [NeZero n] (ψ : FiniteHilbertState n) :
    ‖unitaryFiniteFourier n ψ‖ = ‖ψ‖ :=
  (unitaryFiniteFourier n).norm_map ψ

@[simp]
theorem unitaryFiniteFourier_inner
    (n : ℕ) [NeZero n] (ψ φ : FiniteHilbertState n) :
    inner ℂ (unitaryFiniteFourier n ψ) (unitaryFiniteFourier n φ) =
      inner ℂ ψ φ :=
  (unitaryFiniteFourier n).inner_map_map ψ φ

/-- Coordinate formula for the normalized Fourier unitary. -/
theorem unitaryFiniteFourier_apply
    (n : ℕ) [NeZero n] (ψ : FiniteHilbertState n) (k : ZMod n) :
    unitaryFiniteFourier n ψ k =
      finiteFourierNormalization n *
        ∑ x : ZMod n, ZMod.stdAddChar (x * k) * ψ x := by
  change
    (Matrix.toEuclideanCLM (n := ZMod n) (𝕜 := ℂ)
        (normalizedFiniteFourierMatrix n) ψ) k =
      finiteFourierNormalization n *
        ∑ x : ZMod n, ZMod.stdAddChar (x * k) * ψ x
  rw [Matrix.ofLp_toEuclideanCLM]
  simp only [Matrix.mulVec, dotProduct,
    normalizedFiniteFourierMatrix_apply]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro x hx
  ring

/-- The Hilbert-space unitary is exactly `√n` times Mathlib's algebraically
normalized inverse DFT after forgetting the `L²` wrapper. -/
theorem unitaryFiniteFourier_eq_sqrt_mul_finiteFourier
    (n : ℕ) [NeZero n] (ψ : FiniteHilbertState n) (k : ZMod n) :
    unitaryFiniteFourier n ψ k =
      (Real.sqrt (n : ℝ) : ℂ) * finiteFourier n ψ.ofLp k := by
  rw [unitaryFiniteFourier_apply, finiteFourier_apply]
  simp only [smul_eq_mul]
  rw [finiteFourierNormalization_eq_sqrt_mul_inv_card]
  ring

/-- Function-level comparison after forgetting the `L²` wrapper. -/
theorem unitaryFiniteFourier_forget
    (n : ℕ) [NeZero n] (ψ : FiniteHilbertState n) :
    (unitaryFiniteFourier n ψ).ofLp =
      (Real.sqrt (n : ℝ) : ℂ) • finiteFourier n ψ.ofLp := by
  funext k
  simpa only [Pi.smul_apply, smul_eq_mul] using
    unitaryFiniteFourier_eq_sqrt_mul_finiteFourier n ψ k

/-- The already defined ordered Weyl operator, transported to the explicit
finite Hilbert state space. -/
noncomputable def finiteHilbertWeyl
    {n : ℕ} [NeZero n] (a b : ZMod n)
    (ψ : FiniteHilbertState n) : FiniteHilbertState n :=
  WithLp.toLp 2 (finiteWeylUV a b ψ.ofLp)

@[simp]
theorem finiteHilbertWeyl_apply
    {n : ℕ} [NeZero n] (a b : ZMod n)
    (ψ : FiniteHilbertState n) (x : ZMod n) :
    finiteHilbertWeyl a b ψ x =
      finiteWeylUV a b ψ.ofLp x :=
  rfl

@[simp]
theorem finiteHilbertWeyl_forget
    {n : ℕ} [NeZero n] (a b : ZMod n)
    (ψ : FiniteHilbertState n) :
    (finiteHilbertWeyl a b ψ).ofLp =
      finiteWeylUV a b ψ.ofLp :=
  rfl

theorem finiteHilbertWeyl_smul
    {n : ℕ} [NeZero n] (a b : ZMod n) (c : ℂ)
    (ψ : FiniteHilbertState n) :
    finiteHilbertWeyl a b (c • ψ) =
      c • finiteHilbertWeyl a b ψ := by
  apply PiLp.ext
  intro x
  simp only [finiteHilbertWeyl_apply, PiLp.smul_apply]
  simp [finiteWeylUV, finiteBackShift, finiteClock, smul_eq_mul]
  ring

/-- The normalized unitary obeys the same exact Weyl intertwining law as the
algebraically normalized transform. -/
theorem unitaryFiniteFourier_weyl_intertwining
    (n : ℕ) [NeZero n] (a b : ZMod n)
    (ψ : FiniteHilbertState n) :
    unitaryFiniteFourier n (finiteHilbertWeyl a b ψ) =
      ZMod.stdAddChar (a * b) •
        finiteHilbertWeyl b (-a) (unitaryFiniteFourier n ψ) := by
  apply PiLp.ext
  intro k
  rw [unitaryFiniteFourier_eq_sqrt_mul_finiteFourier]
  rw [finiteHilbertWeyl_forget]
  simp only [finiteHilbertWeyl_apply, PiLp.smul_apply, smul_eq_mul]
  rw [finiteFourier_weyl_intertwining]
  rw [unitaryFiniteFourier_forget]
  simp only [Pi.smul_apply, smul_eq_mul]
  simp [finiteWeylUV, finiteBackShift, finiteClock]
  ring

/-- Conjugation by the normalized unitary implements the selected modular
charge rotation on Weyl exponents, including its exact central phase. -/
theorem unitaryFiniteFourier_conj_weyl
    (n : ℕ) [NeZero n] (a b : ZMod n)
    (ψ : FiniteHilbertState n) :
    unitaryFiniteFourier n
        (finiteHilbertWeyl a b ((unitaryFiniteFourier n).symm ψ)) =
      ZMod.stdAddChar (a * b) •
        finiteHilbertWeyl b (-a) ψ := by
  simpa using
    unitaryFiniteFourier_weyl_intertwining n a b
      ((unitaryFiniteFourier n).symm ψ)

end QFMT
