# Canonical Lean package

This directory is the one canonical Lean package for QFMT. Do not copy Lean
source snapshots from CMCM or experimental repositories into this tree.

Rung 0 pins Lean and Mathlib and supplies only the type-level finite-charge
interface in `QFMT/Specification.lean`. Its single theorem verifies that the
chosen coordinate formula commutes with modular reduction. It deliberately
does not claim geometric or quantum semantics. `QFMT/AxiomAudit.lean` keeps
the exact kernel-dependency report in the package build.

Build from this directory:

```bash
lake exe cache get
lake build
```

Release checks must also scan the package for `sorry`, `admit`, `sorryAx`,
custom axioms, `unsafe`, and `native_decide`, and audit headline declarations
with `#print axioms`.
