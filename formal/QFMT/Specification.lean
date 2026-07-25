import Mathlib.Data.ZMod.Basic

/-!
# Rung-zero finite charge interface

This module freezes the elementary types and sign convention selected by
`QFMT-SPEC.md`.  It proves only an arithmetic compatibility: coordinatewise
reduction modulo `n` commutes with the formula `(r, d) ↦ (d, -r)`.

It does **not** formalize an elliptic curve, a Poincaré bundle, a
Fourier--Mukai functor, an identification with numerical `K`-theory, an anyon
model, or a quantum process.  Those bridges require separate theorems in later
rungs.
-/

namespace QFMT

/-- The selected rank--degree coordinate model.  No geometric provenance is
asserted by this structure alone. -/
@[ext]
structure NumericalCharge where
  rank : ℤ
  degree : ℤ
deriving DecidableEq, Repr

/--
Coordinatewise reduction target. Under Mathlib's convention `ZMod 0 = ℤ`,
this type is finite only when `n > 0`; the operational benchmark below uses
`n = 2`.
-/
abbrev FiniteCharge (n : ℕ) := ZMod n × ZMod n

/-- The convention selected for the candidate Poincaré numerical action. -/
def numericalPoincareAction (q : NumericalCharge) : NumericalCharge :=
  ⟨q.degree, -q.rank⟩

/-- The same coordinate formula on the finite charge model. -/
def finitePoincareAction (n : ℕ) (q : FiniteCharge n) : FiniteCharge n :=
  (q.2, -q.1)

/-- Reduce an integral rank--degree pair coordinatewise. -/
def reduceCharge (n : ℕ) (q : NumericalCharge) : FiniteCharge n :=
  (q.rank, q.degree)

/-- The first operational benchmark uses the toric-code modulus. -/
def benchmarkModulus : ℕ := 2

/--
The candidate coordinate formula commutes with reduction.

This is an arithmetic theorem about the selected model, not a proof that a
geometric Fourier--Mukai transform or physical defect induces either map.
-/
@[simp]
theorem reduceCharge_numericalPoincareAction (n : ℕ) (q : NumericalCharge) :
    reduceCharge n (numericalPoincareAction q) =
      finitePoincareAction n (reduceCharge n q) := by
  simp [reduceCharge, numericalPoincareAction, finitePoincareAction]

end QFMT
