import QFMT.FiniteFourierUnitary

/-!
# Projective composition of finite Weyl operators

The ordered clock/translation operators on the finite cyclic Hilbert space
form a projective representation of the phase-space label group. This file
freezes the exact cocycle sign used by `FiniteWeylQuantization` to construct
the Weyl-synthesis map from `FiniteCharge n` coefficients to endomorphisms of
`FiniteHilbertState n` and prove twisted-convolution multiplicativity.

No phase-space operator basis, quantization equivalence, CMCM state
assignment, or geometric sewing theorem is claimed here.
-/

noncomputable section

namespace QFMT

/-- Exact projective composition law for the ordered finite Weyl operators. -/
theorem finiteHilbertWeyl_comp
    {n : ℕ} [NeZero n] (a b c d : ZMod n)
    (ψ : FiniteHilbertState n) :
    finiteHilbertWeyl a b (finiteHilbertWeyl c d ψ) =
      ZMod.stdAddChar (-(b * c)) •
        finiteHilbertWeyl (a + c) (b + d) ψ := by
  apply PiLp.ext
  intro x
  simp only [finiteHilbertWeyl_apply, PiLp.smul_apply,
    finiteWeylUV, finiteBackShift, finiteClock, smul_eq_mul]
  have hx : x + a + c = x + (a + c) := by ring
  rw [hx]
  rw [← mul_assoc, ← mul_assoc]
  congr 1
  rw [← ZMod.stdAddChar.map_add_eq_mul,
    ← ZMod.stdAddChar.map_add_eq_mul]
  congr 1
  ring

end QFMT
