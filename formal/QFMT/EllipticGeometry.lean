import Mathlib.AlgebraicGeometry.EllipticCurve.Weierstrass
import Mathlib.Data.Complex.Basic

/-!
# The selected elliptic Weierstrass model

This file constructs the complex Weierstrass curve selected in `QFMT-SPEC.md`
and verifies its nonsingularity by an exact discriminant computation.

Mathlib's `WeierstrassCurve` is a computational Weierstrass-equation model.
The declarations below do not construct the associated projective scheme,
coherent or derived categories, a normalized Poincaré bundle, a
Fourier--Mukai functor, or its action on numerical `K`-theory.  Those are
separate geometric bridges required before `QFMT-FM-001` can be promoted.
-/

namespace QFMT

/--
The selected complex Weierstrass equation

`Y² = X³ - X`,

represented by `a₁ = a₂ = a₃ = a₆ = 0` and `a₄ = -1`.
-/
def selectedEllipticCurve : WeierstrassCurve ℂ where
  a₁ := 0
  a₂ := 0
  a₃ := 0
  a₄ := -1
  a₆ := 0

/-- The selected Weierstrass equation has discriminant `64`. -/
@[simp]
theorem selectedEllipticCurve_discriminant :
    selectedEllipticCurve.Δ = (64 : ℂ) := by
  norm_num [selectedEllipticCurve, WeierstrassCurve.Δ, WeierstrassCurve.b₂,
    WeierstrassCurve.b₄, WeierstrassCurve.b₆, WeierstrassCurve.b₈]

/-- In particular, the selected discriminant does not vanish. -/
theorem selectedEllipticCurve_discriminant_ne_zero :
    selectedEllipticCurve.Δ ≠ 0 := by
  rw [selectedEllipticCurve_discriminant]
  norm_num

/-- The selected complex Weierstrass equation is nonsingular. -/
instance selectedEllipticCurve_isElliptic :
    selectedEllipticCurve.IsElliptic where
  isUnit := by
    rw [selectedEllipticCurve_discriminant]
    exact isUnit_iff_ne_zero.mpr (by norm_num)

end QFMT
