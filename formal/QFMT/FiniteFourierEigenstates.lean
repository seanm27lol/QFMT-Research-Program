import QFMT.FiniteFourierUnitary

/-!
# Delta states and finite Fourier character eigenstates

This module isolates the first spectral consequence of the verified unitary
finite Fourier transform.  A delta state at `a : ZMod n` is sent to a
normalized Fourier character state.  The latter is an eigenstate of every
back-shift, represented by the pure-translation Weyl operator
`finiteHilbertWeyl b 0`.

The eigenstate theorem is transported from the existing exact Weyl
intertwining law.  It does not repeat the character-orthogonality sum used to
prove unitarity, and it does not identify this finite operator with a
Hilbert--Polya operator, a Hecke operator, or a geometric Fourier--Mukai
transform.
-/

noncomputable section

namespace QFMT

open scoped ZMod

/-- The coordinate delta state supported at `a`. -/
noncomputable def finiteDeltaState
    {n : ℕ} (a : ZMod n) : FiniteHilbertState n :=
  WithLp.toLp 2 (fun x => if x = a then (1 : ℂ) else 0)

@[simp]
theorem finiteDeltaState_apply
    {n : ℕ} (a x : ZMod n) :
    finiteDeltaState a x = if x = a then (1 : ℂ) else 0 :=
  rfl

/-- A coordinate delta state is nonzero. -/
theorem finiteDeltaState_ne_zero
    {n : ℕ} (a : ZMod n) :
    finiteDeltaState a ≠ 0 := by
  intro h
  have ha := congrArg (fun ψ : FiniteHilbertState n => ψ a) h
  simp at ha

/-- The normalized positive-exponent Fourier character labelled by `a`,
defined by applying the already verified unitary Fourier transform to the
delta state at `a`. -/
noncomputable def finiteFourierCharacterState
    (n : ℕ) [NeZero n] (a : ZMod n) : FiniteHilbertState n :=
  unitaryFiniteFourier n (finiteDeltaState a)

@[simp]
theorem finiteFourierCharacterState_apply
    (n : ℕ) [NeZero n] (a k : ZMod n) :
    finiteFourierCharacterState n a k =
      finiteFourierNormalization n * ZMod.stdAddChar (a * k) := by
  rw [finiteFourierCharacterState, unitaryFiniteFourier_apply]
  simp

/-- A Fourier character state is nonzero because it is the image of a
nonzero delta state under a linear isometric equivalence. -/
theorem finiteFourierCharacterState_ne_zero
    (n : ℕ) [NeZero n] (a : ZMod n) :
    finiteFourierCharacterState n a ≠ 0 := by
  intro h
  apply finiteDeltaState_ne_zero a
  apply (unitaryFiniteFourier n).injective
  simpa [finiteFourierCharacterState] using h

/-- A coordinate delta state is an eigenstate of the pure-clock Weyl
operator.  This elementary input is what the Fourier intertwining theorem
transports to the translation eigenstate below. -/
theorem finiteDeltaState_clock_eigenstate
    {n : ℕ} [NeZero n] (a b : ZMod n) :
    finiteHilbertWeyl 0 b (finiteDeltaState a) =
      ZMod.stdAddChar (b * a) • finiteDeltaState a := by
  apply PiLp.ext
  intro x
  by_cases h : x = a
  · subst x
    simp [finiteHilbertWeyl, finiteWeylUV, finiteClock]
  · simp [finiteHilbertWeyl, finiteWeylUV, finiteClock, h]

/-- The normalized Fourier character labelled by `a` is an eigenstate of
translation by `b`.  Translation is represented by the pure-translation
Weyl operator `finiteHilbertWeyl b 0`, and the positive-exponent convention
gives eigenvalue `stdAddChar (b * a)`.

The proof uses `unitaryFiniteFourier_weyl_intertwining` at Weyl exponent
`(0, b)` and the clock eigenstate theorem above; it performs no Fourier sum.
-/
theorem finiteFourierCharacterState_translation_eigenstate
    (n : ℕ) [NeZero n] (a b : ZMod n) :
    finiteHilbertWeyl b 0 (finiteFourierCharacterState n a) =
      ZMod.stdAddChar (b * a) • finiteFourierCharacterState n a := by
  have h :=
    unitaryFiniteFourier_weyl_intertwining n 0 b (finiteDeltaState a)
  rw [finiteDeltaState_clock_eigenstate] at h
  simpa [finiteFourierCharacterState] using h.symm

end QFMT
