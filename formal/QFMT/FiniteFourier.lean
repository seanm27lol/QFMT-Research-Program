import QFMT.EllipticCharge
import Mathlib.Analysis.Fourier.ZMod

/-!
# Finite Fourier and Weyl operators

This module gives a finite-dimensional, complex-linear realization of the
already selected modular charge action `(a, b) ↦ (b, -a)`.

For a nonzero modulus `n`, the state space is the space of complex-valued
functions on `ZMod n`.  We use Mathlib's canonical primitive additive
character and its inverse discrete Fourier transform.  Thus `finiteFourier`
has the positive-exponent, algebraically normalized formula

`(finiteFourier ψ)(k) = n⁻¹ ∑ x, exp(2π i xk/n) ψ(x)`.

The translation operator is the back-shift
`(U_a ψ)(x) = ψ(x + a)`, while the clock operator is
`(V_b ψ)(x) = exp(2π i bx/n) ψ(x)`.  The main theorem proves

`F (U_a V_b) F⁻¹ = χ(ab) U_b V_{-a}`.

In particular, `F U F⁻¹ = V⁻¹` and `F V F⁻¹ = U`.  These are exact
finite linear-algebra statements.  They do not construct a geometric
Fourier--Mukai functor, a factorization-homology theory, or a physical quantum
gate.  Mathlib's inverse DFT is normalized algebraically; no claim of a
unitary normalization is made here.
-/

namespace QFMT

open scoped ZMod

/-- Complex wavefunctions on the nonzero finite cyclic group `ZMod n`. -/
abbrev FiniteWavefunction (n : ℕ) := ZMod n → ℂ

/--
The positive-exponent algebraically normalized discrete Fourier transform.

Mathlib denotes the negative-exponent counting-measure transform by `ZMod.dft`;
its inverse is exactly the convention fixed here.
-/
noncomputable def finiteFourier (n : ℕ) [NeZero n] :
    FiniteWavefunction n ≃ₗ[ℂ] FiniteWavefunction n :=
  ZMod.dft.symm

/-- The explicit normalized positive-exponent formula. -/
theorem finiteFourier_apply (n : ℕ) [NeZero n]
    (ψ : FiniteWavefunction n) (k : ZMod n) :
    finiteFourier n ψ k =
      (n : ℂ)⁻¹ •
        ∑ x : ZMod n, ZMod.stdAddChar (x * k) • ψ x :=
  ZMod.invDFT_apply ψ k

/-- Translation by `a`, represented as a back-shift of wavefunctions. -/
def finiteBackShift {n : ℕ} (a : ZMod n)
    (ψ : FiniteWavefunction n) : FiniteWavefunction n :=
  fun x => ψ (x + a)

/-- Multiplication by the canonical character with frequency `b`. -/
noncomputable def finiteClock {n : ℕ} [NeZero n] (b : ZMod n)
    (ψ : FiniteWavefunction n) : FiniteWavefunction n :=
  fun x => ZMod.stdAddChar (b * x) • ψ x

/-- The ordered Weyl operator `U_a V_b`. -/
noncomputable def finiteWeylUV {n : ℕ} [NeZero n] (a b : ZMod n)
    (ψ : FiniteWavefunction n) : FiniteWavefunction n :=
  finiteBackShift a (finiteClock b ψ)

@[simp]
theorem finiteBackShift_zero {n : ℕ} (ψ : FiniteWavefunction n) :
    finiteBackShift 0 ψ = ψ := by
  funext x
  simp [finiteBackShift]

@[simp]
theorem finiteClock_zero {n : ℕ} [NeZero n]
    (ψ : FiniteWavefunction n) :
    finiteClock 0 ψ = ψ := by
  funext x
  simp [finiteClock]

@[simp]
theorem finiteWeylUV_zero_zero {n : ℕ} [NeZero n]
    (ψ : FiniteWavefunction n) :
    finiteWeylUV 0 0 ψ = ψ := by
  simp [finiteWeylUV]

/-!
The following un-conjugated intertwining formula is the algebraic core.  It is
stated separately so that later modules can use the Weyl relation without
unfolding the inverse of the Fourier equivalence.
-/

theorem finiteFourier_weyl_intertwining
    (n : ℕ) [NeZero n] (a b : ZMod n)
    (ψ : FiniteWavefunction n) :
    finiteFourier n (finiteWeylUV a b ψ) =
      ZMod.stdAddChar (a * b) •
        finiteWeylUV b (-a) (finiteFourier n ψ) := by
  funext k
  rw [finiteFourier_apply]
  simp only [finiteWeylUV, finiteBackShift, finiteClock, Pi.smul_apply]
  rw [finiteFourier_apply]
  simp only [smul_eq_mul]
  have hreindex :
      (∑ x : ZMod n,
          ZMod.stdAddChar (x * k) *
            (ZMod.stdAddChar (b * (x + a)) * ψ (x + a))) =
        ∑ y : ZMod n,
          ZMod.stdAddChar ((y - a) * k) *
            (ZMod.stdAddChar (b * y) * ψ y) := by
    refine Fintype.sum_equiv (Equiv.addRight a) _ _ (fun x => ?_)
    simp
  rw [hreindex]
  have hterm (y : ZMod n) :
      ZMod.stdAddChar ((y - a) * k) *
          (ZMod.stdAddChar (b * y) * ψ y) =
        ZMod.stdAddChar (-a * k) *
          (ZMod.stdAddChar (y * (k + b)) * ψ y) := by
    rw [← mul_assoc, ← mul_assoc,
      ← ZMod.stdAddChar.map_add_eq_mul,
      ← ZMod.stdAddChar.map_add_eq_mul]
    congr 2
    ring
  simp_rw [hterm]
  rw [← Finset.mul_sum]
  have hphase :
      ZMod.stdAddChar (-a * k) =
        ZMod.stdAddChar (a * b) *
          ZMod.stdAddChar (-a * (k + b)) := by
    rw [← ZMod.stdAddChar.map_add_eq_mul]
    congr 1
    ring
  rw [hphase]
  ring

/--
Conjugation by the finite Fourier equivalence realizes the selected modular
charge action, including the central Weyl phase.
-/
theorem finiteFourier_conj_weyl
    (n : ℕ) [NeZero n] (a b : ZMod n)
    (ψ : FiniteWavefunction n) :
    finiteFourier n
        (finiteWeylUV a b ((finiteFourier n).symm ψ)) =
      ZMod.stdAddChar (a * b) • finiteWeylUV b (-a) ψ := by
  rw [finiteFourier_weyl_intertwining]
  simp

/-- The Fourier transform conjugates the unit back-shift to the inverse clock. -/
theorem finiteFourier_conj_U
    (n : ℕ) [NeZero n] (ψ : FiniteWavefunction n) :
    finiteFourier n
        (finiteBackShift 1 ((finiteFourier n).symm ψ)) =
      finiteClock (-1) ψ := by
  simpa [finiteWeylUV] using
    finiteFourier_conj_weyl n (1 : ZMod n) (0 : ZMod n) ψ

/-- The Fourier transform conjugates the unit clock to the back-shift. -/
theorem finiteFourier_conj_V
    (n : ℕ) [NeZero n] (ψ : FiniteWavefunction n) :
    finiteFourier n
        (finiteClock 1 ((finiteFourier n).symm ψ)) =
      finiteBackShift 1 ψ := by
  simpa [finiteWeylUV] using
    finiteFourier_conj_weyl n (0 : ZMod n) (1 : ZMod n) ψ

/--
The exponent pair on the right side of Fourier conjugation is definitionally
the project's finite Poincaré action.
-/
@[simp]
theorem finiteFourier_charge_action
    (n : ℕ) (a b : ZMod n) :
    finitePoincareAction n (a, b) = (b, -a) :=
  rfl

/-! ## Checked benchmark moduli -/

/-- Modulus two: the generator back-shift is conjugated to the inverse clock. -/
theorem modTwo_fourier_conj_U (ψ : FiniteWavefunction 2) :
    finiteFourier 2
        (finiteBackShift 1 ((finiteFourier 2).symm ψ)) =
      finiteClock (-1) ψ :=
  finiteFourier_conj_U 2 ψ

/-- Modulus two: the generator clock is conjugated to the back-shift. -/
theorem modTwo_fourier_conj_V (ψ : FiniteWavefunction 2) :
    finiteFourier 2
        (finiteClock 1 ((finiteFourier 2).symm ψ)) =
      finiteBackShift 1 ψ :=
  finiteFourier_conj_V 2 ψ

/-- Modulus two: the sign in the target charge agrees with modular negation. -/
@[simp]
theorem modTwo_fourier_charge_benchmark :
    finitePoincareAction 2 ((1, 0) : FiniteCharge 2) = (0, 1) := by
  decide

/-- Modulus three: the generator back-shift is conjugated to the inverse clock. -/
theorem modThree_fourier_conj_U (ψ : FiniteWavefunction 3) :
    finiteFourier 3
        (finiteBackShift 1 ((finiteFourier 3).symm ψ)) =
      finiteClock (-1) ψ :=
  finiteFourier_conj_U 3 ψ

/-- Modulus three: the generator clock is conjugated to the back-shift. -/
theorem modThree_fourier_conj_V (ψ : FiniteWavefunction 3) :
    finiteFourier 3
        (finiteClock 1 ((finiteFourier 3).symm ψ)) =
      finiteBackShift 1 ψ :=
  finiteFourier_conj_V 3 ψ

/-- Modulus three: a sign-sensitive charge test. -/
@[simp]
theorem modThree_fourier_charge_benchmark :
    finitePoincareAction 3 ((2, 1) : FiniteCharge 3) = (1, 1) := by
  decide

/-! ## Odd-modulus phase refinement and the even obstruction -/

/--
For an odd modulus, `-2⁻¹` is the canonical coefficient solving
`2c = -1`.  It is useful for absorbing the Weyl cocycle into a quadratic
rephasing.
-/
def oddPhaseCoefficient (n : ℕ) : ZMod n :=
  -((2 : ZMod n)⁻¹)

theorem oddPhaseCoefficient_spec {n : ℕ} (hn : Odd n) :
    (2 : ZMod n) * oddPhaseCoefficient n = -1 := by
  have hcop : Nat.Coprime 2 n := by
    rwa [Nat.odd_iff, ← Nat.two_dvd_ne_zero,
      ← Nat.prime_two.coprime_iff_not_dvd] at hn
  simp only [oddPhaseCoefficient, mul_neg]
  rw [show (2 : ZMod n) * (2 : ZMod n)⁻¹ = 1 from
    ZMod.coe_mul_inv_eq_one 2 hcop]

theorem odd_phaseCoefficient_exists {n : ℕ} (hn : Odd n) :
    ∃ c : ZMod n, (2 : ZMod n) * c = -1 :=
  ⟨oddPhaseCoefficient n, oddPhaseCoefficient_spec hn⟩

/--
At an even modulus there is no coefficient satisfying `2c = -1`; reducing
such an equation to `ZMod 2` would identify zero and one.
-/
theorem even_no_phaseCoefficient {n : ℕ} (hn : Even n) :
    ¬ ∃ c : ZMod n, (2 : ZMod n) * c = -1 := by
  rintro ⟨c, hc⟩
  have hdiv : 2 ∣ n := (even_iff_two_dvd.mp hn)
  have hcast := congrArg (ZMod.castHom hdiv (ZMod 2)) hc
  simp only [map_mul, map_ofNat, map_neg, map_one] at hcast
  have htwo : (2 : ZMod 2) = 0 := by decide
  have hneg : (-1 : ZMod 2) = 1 := by decide
  rw [htwo, hneg, zero_mul] at hcast
  exact zero_ne_one hcast

end QFMT
