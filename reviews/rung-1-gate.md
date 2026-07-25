# Rung 1 gate record

Decision: **RECLASSIFY**

Automated structural result: **PASS**

Algebraic release review: **PASS**

Geometric promotion: **BLOCKED**

Review date: 2026-07-25

Rung-0 release base:
`989592f6cf8e521492d7ebf5467f056a0e323510`

Reviewed content digest: `sha256:1cd19367cec5d780b9ebff075ce49ade2d02fcafe9a1791958fe26bfd1d7d039`

Independent internal reviewers:

- OpenAI Codex subagent `/root/qfmt_spec`, read-only primary-source and
  convention audit;
- OpenAI Codex subagent `/root/qfmt_audit`, read-only pinned-Mathlib
  Weierstrass API and scope audit; and
- OpenAI Codex subagent `/root/qfmt_toolchain`, read-only independent Lean API
  prototype and coordinate-algebra audit.

External algebraic-geometry sign-off: **not performed**

## Decision

The Rung-1 coordinate-algebra package is accepted as a rigorous,
placeholder-free release. It verifies the selected coefficient-level
Weierstrass model, the complete integral and modular algebra of the frozen
matrix, reduction compatibility, edge cases, and independent exact checks.

The rung does not receive positive `PASS`. The exact exit contract requires
an unconditional construction of the selected Poincaré Fourier--Mukai
transform and its induced numerical-\(K\) action. The pinned library has
general ingredients but no connected construction of the required Picard
dual, normalized Poincaré bundle, coherent derived integral transform,
numerical \(K_0\), or induced matrix. The repository neither assumes that
bridge nor hides it in a structure field. Accordingly `QFMT-FM-001`,
geometric `QFMT-FIN-001`, and categorical `QFMT-FM-002` remain Conjecture,
and Rung 2 remains locked.

## Accepted Lean scope

The following source files build:

- `formal/QFMT/EllipticGeometry.lean`;
- `formal/QFMT/EllipticCharge.lean`;
- `formal/QFMT/EllipticFiniteDescent.lean`;
- `formal/QFMT/EllipticKernelNumerics.lean`; and
- `formal/QFMT/EllipticChargeExamples.lean`.

Accepted results include:

- exact discriminant \(64\), nonvanishing, and
  `WeierstrassCurve.IsElliptic` for the selected complex coefficients;
- the column-coordinate realization of
  \(S=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)\);
- determinant one, explicit inverse, \(S^2=-I\), \(S^4=I\), and preservation
  of the alternating form;
- forward and inverse additive automorphisms;
- the same laws over every `ZMod n`;
- additive reduction and pairing compatibility;
- `FiniteCharge 0` as an infinite integral-lattice edge case and
  `FiniteCharge 1` as a trivial edge case; and
- sign-sensitive named examples at integral, mod-2, and mod-3 coordinates.

These are statements about the selected coordinate definitions. The names
`Poincare` in the established API record the frozen candidate convention and
do not supply geometric provenance.

## Independent exact computation

The checker in `models/elliptic/reference.py` uses Python integers and exact
remainder arithmetic. Its frozen JSON includes zero, structure-sheaf,
point-sheaf, negative-coordinate, large-integer, mod-0, mod-1, mod-2, mod-3,
and mod-5 cases.

Recorded output:

```text
PASS: frozen vectors plus 9384 exhaustive modular checks and 729 reduction checks
```

Pytest collected four tests:

```text
models/elliptic/tests/test_reference.py ....                             [100%]
4 passed
```

This computation checks the coordinate implementation and its laws. It
cannot establish that a geometric transform induces the matrix.

## Axiom and source audits

`formal/AXIOM_AUDIT.md` records the literal output for the headline
declarations. Every result depends only on a subset of `propext`,
`Classical.choice`, and `Quot.sound`. No result depends on `sorryAx` or a
custom project axiom.

The complete project Lean-source scan found no executable `sorry`, `admit`,
`sorryAx`, custom `axiom`, `unsafe`, or `native_decide`.

`spec/RUNG1_GEOMETRY_AUDIT.md` freezes the transform direction,
normalization, rank--degree column order, shift, anchor images, convolution
order, and exact formalization frontier. The source audit supports the
mathematical convention but does not count as a Lean proof of the absent
bridge.

## Validation record

The final gate ran:

```bash
cd formal && lake build
cd formal && lake env lean QFMT/EllipticGeometry.lean
cd formal && lake env lean QFMT/EllipticCharge.lean
cd formal && lake env lean QFMT/EllipticFiniteDescent.lean
cd formal && lake env lean QFMT/EllipticKernelNumerics.lean
cd formal && lake env lean QFMT/EllipticChargeExamples.lean
cd formal && lake env lean QFMT/AxiomAudit.lean
uv lock --check
uv sync --frozen
uv run --frozen python models/elliptic/reference.py --check models/elliptic/reference_vectors.json
uv run --frozen python -m pytest models/elliptic/tests
uv run --frozen python scripts/validate_rung1.py
git diff --check
```

Every command returned exit status zero. The full package build completed
1,611 jobs. The Python environment used CPython 3.12.12 and pytest 8.4.2.

### CI source-scan correction

After the first remote run, the structural scanners were narrowed from every
Lean file recursively under `formal/` to the canonical project sources
`formal/QFMT.lean` and `formal/QFMT/**/*.lean`. On a fresh CI checkout,
`formal/.lake/packages/` contains dependency source, and scanning it treated
an `unsafe` declaration inside `LeanSearchClient` as if it belonged to QFMT.
The Lean build itself had completed all 1,611 jobs successfully.

The corrected scanners retain the complete no-admission policy for QFMT-owned
source while excluding pinned third-party dependency implementation. Both
pre-gate validators, the strict Rung-1 validator, and `make rung1` pass with
the refreshed content digest above. No mathematical declaration or evidence
status changed in this correction.

## Promotion blocker

Positive Rung-1 `PASS` requires a later development to construct, not assume:

1. the selected elliptic curve at the scheme level with origin and dual;
2. the normalized Poincaré bundle;
3. the coherent derived categories and integral-transform functor;
4. numerical \(K_0\), rank--degree coordinates, and shift behavior;
5. the two sign-fixing anchor isomorphisms; and
6. the induced numerical map and its finite descent.

Until those exist and pass semantic review, the correct next action is to
treat this release as an algebraic precursor or contribute the missing
general infrastructure. Advancing into Rung 2 under the present dependency
contract would be scope inflation.
