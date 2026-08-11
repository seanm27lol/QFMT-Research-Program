# Rung 1 gate record

Decision: **RECLASSIFY**

Automated structural result: **PASS**

Algebraic release review: **PASS**

Geometric promotion: **BLOCKED**

Review date: 2026-07-25

Rung-0 release base:
`989592f6cf8e521492d7ebf5467f056a0e323510`

Reviewed content digest: `sha256:a41d18dd5ee3d57fbc2f67d8ef014134f863d7b50fffe33c09106602a36d730b`

The digest covers every tracked or nonignored release file except the five
mutable digest records: this record, the quantum-double label prepass gate,
the topological charge-gluing gate, the finite-spectral branch gate, and the
selected-CM arithmetic gate.
Excluding those records prevents circular self-reference; it excludes no
source, specification, checker, paper, lockfile, or other evidence artifact.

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
- `formal/QFMT/ConditionalNumericalBridge.lean`;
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

### String-theory and categorified-Langlands horizon addendum

On 2026-07-27, the reviewed corpus added two evidence-separated research
branches without changing the Rung-1 decision:

- `QFMT-COHFM-001` is a precisely typed cohomological-kernel **Conjecture**;
- `QFMT-STDEF-001`, `QFMT-RRFM-001`, and `QFMT-CMCMDEF-001` are
  **Speculation** pending their planned exact source/type audit;
- `QFMT-QTORUS-001` and `QFMT-CATDEC-001` are **Speculation** pending the
  exact LG-0 audit and construction of their local types.

The source update cites the T-duality, sigma-model-defect,
factorization-homology, character-field-theory, twisted-\(D\)-algebra,
punctured-torus quantum-Fourier, quantum-torus, and quantum-Betti primary
literature. The associated type audit preserves these boundaries:

- an ordinary \(2\mathrm{Cob}\)-valued TQFT is not a
  category-on-surface higher theory;
- plain quasicoherent character-stack values are not the complete
  nilpotent-support Betti spectral category;
- a sigma-model defect, an anyon wall, and an operational quantum process are
  different types;
- an algebraic or 2-categorical quantum Fourier transform is not a
  quantum-computing QFT; and
- CMCM's ordinary commutative-Frobenius universal property classifies only a
  separately constructed ordinary shadow.

Three independent read-only Codex reviews audited the additions:

- `/root/betti_gl_audit` checked dimensional indexing, Betti spectral
  support, and field-theory status;
- `/root/quantum_fm_audit` checked reciprocal-level conventions,
  quantum-Fourier source claims, and the status of recent quantum-Betti
  results; and
- `/root/cmcm_qfmt_fit` checked the proposed CMCM/QFMT comparison against the
  current CMCM architecture.

The reviews caught a material type defect in the first shadow formula. A raw
category-on-surface higher theory could not be composed directly with CMCM's
ordinary algebraic source. The corrected template now requires an explicit
codimension/hom-category truncation or dimensional reduction
\(\mathcal B_Z\), its induced ordinary symmetric-monoidal functor \(Z_1\), a
symmetric-monoidal shadow, and a source comparison before stating the
monoidal natural isomorphism. No higher theory or shadow is claimed to have
been constructed.

The v0.4 plan PDF has 20 pages and SHA-256
`68377ada79dd0faa2f3c65a6579445f26e1df24c643ee7a1d13244094e039295`.
Two successful offline Tectonic builds produced the same hash, and the new
section, conclusion, and bibliography were rendered to images and visually
inspected. One intervening retry encountered the already documented macOS
Tectonic `dynamic_store` panic while resolving the cached bundle URL; the
subsequent exact pinned build passed and reproduced the hash.

The addendum validation ran:

```bash
make pdf
make formal
make rung1-python
uv lock --check
make axioms
uv run --frozen python scripts/validate_rung0.py --allow-pending
uv run --frozen python scripts/validate_rung1.py --allow-pending
git diff --check
```

All mathematical/build/check commands returned exit status zero. The
pre-gate Rung-1 validator reported reviewed content digest
`sha256:16d00879c47be1f888cdf173e1fab233cc5a99c1bfa742966dfbd84df629aa71`.
The intermittent Tectonic runtime retry above is retained as a toolchain
observation rather than hidden. No Lean declaration changed; the axiom audit
still contains only subsets of `propext`, `Classical.choice`, and
`Quot.sound`, with no `sorryAx` or project axiom.

The algebraic release remains accepted, geometric promotion remains blocked,
the decision remains **RECLASSIFY**, and Rung 2 remains locked.

### Abelian QFM Corridor addendum

On 2026-07-28, the reviewed corpus added four placeholder-free, narrowly
typed Lean results without changing the Rung-1 decision:

- `QFMT-COHFM-001` is now **Lean-verified** for the frozen integral
  exterior-algebra kernel and fiber-integration model only;
- `QFMT-QTORUS-ALG-001` is **Lean-verified** for the project-local
  finite-support twisted Laurent algebra and its phase-corrected
  quarter-turn automorphism;
- `QFMT-FINDFT-001` is **Lean-verified** for Mathlib's algebraically
  normalized inverse DFT and the exact finite Weyl conjugation formula; and
- `QFMT-CMCMFIN-001` is **Lean-verified** for the phase-forgetting finite
  diagonal Frobenius shadow imported from CMCM.

The QFMT Lake package pins CMCM at immutable revision
`e370a0192454341e89fda716e1e503fd530f4a68`. The complete QFMT build,
including the cross-repository target, completed 8,051 jobs. The expanded
axiom audit reports only subsets of `propext`, `Classical.choice`, and
`Quot.sound`; no declaration depends on `sorryAx` or a custom project axiom.

The new release vocabulary reserves **Fully Realized Selected-Case QFMT**
until a single selected case has mathematical/geometric, quantum-algebraic,
operational, topological, and comparison certificates. The present corridor
now contains a narrow unitary finite-cyclic-register operational certificate;
it does not construct the derived geometric transform, selected
quantum-double label comparison, circuit or physical implementation,
factorization homology or defect gluing, or a structure-preserving comparison
across all layers. The broader `QFMT-QTORUS-001` and `QFMT-CATDEC-001` claims
therefore remain **Speculation**.

The v0.6 plan PDF has 22 pages and SHA-256
`5c0584e4b3d0602a57b83641dafe0373f284c3d80e894bd9f8c597f858b80613`.
The title page, corridor/five-certificate section, and conclusion were
rendered and visually inspected. The dedicated evidence records are
`reviews/abelian-qfm-corridor-gate.md` and
`reviews/finite-unitary-qft-gate.md`.

The algebraic preview is accepted at its stated types. Geometric promotion
remains blocked, the decision remains **RECLASSIFY**, and Rung 2 remains
locked.

### Quantum-double label and CMCM-collar addendum

On 2026-07-29, the reviewed corpus added a parallel, non-promoting
quantum-double label-algebra prepass. The actual-character label equivalence,
transported signed quarter-turn, fusion/dual/order laws, inverse twist and
mutual-monodromy scalar laws, modulus-two preservation boundary, and explicit
all-\(n>2\) obstructions are Lean-verified. The exact-exponent checker
exhausts moduli one through eight: 204 labels, 8,772 pairs, 446,964 triples,
and 12 nonpreservation witnesses; its retained modulus-two table has SHA-256
`a152f9c082515886a5c684ed7905d4c0b154f075f2f55a6bca933bf87a684372`.

The label set has \(n^2\) elements and is not the \(n\)-dimensional cyclic
Fourier Hilbert space. The proved mutual-monodromy function is a
double-braiding scalar, not a categorical braiding. The prepass constructs no
geometric Fourier--Mukai descent, label-register unitary, categorical wall,
circuit, or physical process. `QFMT-FIN-001` and `QFMT-CMP-001` remain
Conjecture.

The same release repins CMCM to
`e370a0192454341e89fda716e1e503fd530f4a68`. That source now includes tangent
orientations, the boundary-parametrized cylinder, a boundary homeomorphism,
chosen collar/orientation-compatibility data, and a compact topological
seam quotient with its universal descent property; it still proves no collar
existence, explicit cylinder collar, smooth structure on the quotient,
geometric bordism category, or algebraic/geometric comparison. The complete QFMT Lean build
passes all 8,051 jobs, and the expanded axiom audit contains only
`propext`, `Classical.choice`, and `Quot.sound`.

The v0.7 plan PDF has 23 pages and SHA-256
`025f25a7c74ac8da0c56afdd7d4b0c7006265aaab2320a15150ddafe3418a25d`.
The title page, label-prepass section, first-benchmark transition, and
conclusion were rendered and visually inspected. The dedicated evidence
record is `reviews/quantum-double-label-prepass-gate.md`.

This addendum does not change the gate decision: Rung 1 remains
**RECLASSIFY**, geometric promotion remains blocked, and Rung 2 remains
locked.

### Conditional numerical-bridge addendum

On 2026-07-29, `QFMT-NUMBRIDGE-001` added a placeholder-free conditional
comparison theorem. For arbitrary additive source and target groups equipped
with rank--degree coordinate equivalences, an additive transform whose two
coordinate generators have the required signed images induces exactly the
already verified Poincaré quarter-turn. The resulting pointwise comparison
triangle descends to every finite charge model.

The hypotheses package precisely the geometric information still missing:
they do not construct numerical \(K_0\), the normalized Poincaré bundle, an
integral transform, or a Fourier--Mukai equivalence. Thus this is a reusable
proof interface and not geometric promotion. `QFMT-NUM-001` and
`QFMT-FM-001` remain Conjecture, the Rung-1 decision remains
**RECLASSIFY**, and Rung 2 remains locked.

The synchronized deterministic v0.8 plan PDF has 24 pages and SHA-256
`a857e663490cacd09abb59310c064ba4bb19a68ccc9ae44f88ca9f847b5a3700`.
All pages were rendered; contact sheets plus original-resolution views of the
title, CMCM/conditional-bridge pages 5--7, and conclusion page 22 were
visually inspected and found clean.

### Finite cyclic-register unitary addendum

On 2026-07-29, the corridor added `QFMT-FINQFT-001` as a separate
**Lean-verified** claim. For every nonzero modulus, the
\(1/\sqrt n\)-normalized positive-exponent Fourier matrix on
`EuclideanSpace ℂ (ZMod n)` is unitary. The bundled linear isometry
equivalence preserves norms and inner products and satisfies the exact
phased Weyl conjugation law.

This is a narrow operational certificate for that explicitly declared finite
cyclic Hilbert space. It does not construct the selected quantum-double label
register, label-to-state encoding, geometric comparison square, circuit,
hardware process, physical defect, topological protection, or geometric
Fourier--Mukai provenance. It does not upgrade `QFMT-REAL-001`.

The focused source compile and full axiom audit passed. Each of the five new
headline declarations depends only on `[propext, Classical.choice,
Quot.sound]`; no `sorryAx` or custom project axiom appears. The dedicated
semantic record is `reviews/finite-unitary-qft-gate.md`.

The Rung-1 decision remains **RECLASSIFY**, and Rung 2 remains locked.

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
