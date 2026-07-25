# Canonical Lean package

This directory is the one canonical Lean package for QFMT. Do not copy Lean
source snapshots from CMCM or experimental repositories into this tree.

Rung 0 pins Lean and Mathlib and supplies the type-level finite-charge
interface in `QFMT/Specification.lean`. Rung 1 adds:

- `QFMT/EllipticGeometry.lean`: the selected coefficient-level complex
  Weierstrass model, exact discriminant, and ellipticity instance;
- `QFMT/EllipticCharge.lean`: additive charge automorphisms, matrix
  convention, determinant, order, and alternating-form algebra;
- `QFMT/EllipticFiniteDescent.lean`: the exact coordinate reduction square;
- `QFMT/EllipticKernelNumerics.lean`: matrix-level inverse and composition
  identities; and
- `QFMT/EllipticChargeExamples.lean`: frozen edge and sign examples.

These files deliberately do not claim construction of a projective elliptic
scheme, Picard dual, normalized Poincaré bundle, derived integral transform,
or numerical `K`-group. `QFMT/AxiomAudit.lean` keeps the exact
kernel-dependency report in the package build, with recorded output in
`AXIOM_AUDIT.md`.

Build from this directory:

```bash
lake exe cache get
lake build
```

Release checks must also scan the package for `sorry`, `admit`, `sorryAx`,
custom axioms, `unsafe`, and `native_decide`, and audit headline declarations
with `#print axioms`.
