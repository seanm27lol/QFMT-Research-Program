# Elliptic benchmark

The authoritative benchmark is specified in [`QFMT-SPEC.md`](../../QFMT-SPEC.md).
This directory is reserved for its exact finite calculations and fixtures.

Rung 0 selects the complex elliptic curve

\[
E : y^2z = x^3 - xz^2,\qquad O=[0:1:0],
\]

its dual `Pic⁰(E)`, the normalized Poincaré kernel, the rank--degree coordinate
model, and modulus `n = 2`. These selections are specifications, not a
Lean-verified construction of the geometric transform.

Rung 1 populates this directory with an independent exact checker:

- `reference.py` implements the integral and modular coordinate formulas;
- `reference_vectors.json` freezes sign-sensitive inputs and outputs;
- `tests/test_reference.py` checks inverse, order, pairing, and edge cases;
  and
- `CHECKS.md` records reproduction commands and the trust boundary.

These artifacts corroborate the coordinate algebra only. They do not
construct or verify geometric Fourier--Mukai provenance.
