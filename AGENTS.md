# Repository guidance

## Purpose

This repository develops a proof-carrying research program connecting selected
Fourier--Mukai transforms, finite categorical shadows, topological defects,
verified diagrammatic compilation, and quantum experiments.

## Evidence hierarchy

Every material claim must be labeled as exactly one of:

1. **Lean-verified** -- the precise theorem builds under the documented axioms.
2. **Verified computation** -- a deterministic checker validates the artifact.
3. **Experimental** -- supported by preregistered physical-device or
   physical-system observations, retained raw data, and uncertainty analysis.
4. **Conjecture** -- a precise mathematical or operational target with fixed
   definitions and hypotheses but no accepted proof or validation.
5. **Speculation** -- motivating interpretation without a formal bridge.

Never describe a derived functor as a quantum gate unless an explicit encoding
and unitary, isometric, or CPTP realization has been established. Never equate
derived pushforward with partial trace or sheaf gluing with measurement without
a theorem supplying that semantics.

Keep a two-dimensional sigma-model/worldsheet topological defect distinct from
a gapped \(2+1\)-dimensional anyon wall and from an operational quantum
process. A literature-backed RR-field Fourier--Mukai transform does not by
itself establish a K-theoretic/derived lift, finite encoding, or CMCM
realization.

Keep an ordinary \(2\mathrm{Cob}\)-valued TQFT distinct from a
category-valued factorization theory, and keep both distinct from a
quantum-computing QFT. A “quantum Fourier transform” in a quantum group,
twisted-\(D\)-module, or 2-categorical source inherits only the type and
theorems actually proved there.

## Working rules

- Preserve source and theorem provenance.
- Pin Lean, Mathlib, Python, circuit-tool, and TeX versions in executable work.
- Do not introduce `sorry`, `admit`, or undocumented custom axioms into formal
  release targets.
- Run `lake build` and headline-theorem axiom audits for Lean changes.
- Require semantic review of theorem statements, not only compiled proofs.
- External solvers should emit certificates checked by Lean or a small,
  deterministic checker where practical.
- Preregister hardware predictions and controls before device access.
- Retain raw counts, emitted and transpiled circuits, layouts, seeds, job IDs,
  calibration snapshots, and content hashes.
- Keep the D-brane realization labeled speculative until an explicit finite
  operational bridge exists.

## Document build

Run:

```bash
make pdf
```

The build is complete when `QFMT_Project_Plan.pdf` exists, the compiler reports
no errors, and a text extraction contains the title, toolchain section, roadmap,
and bibliography.
