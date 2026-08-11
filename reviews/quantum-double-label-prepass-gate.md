# Quantum-double label algebra prepass gate

Decision: ACCEPTED AS A PARALLEL ALGEBRAIC PREPASS; RUNG 1 RECLASSIFY UNCHANGED; RUNG 2 LOCKED

Automated structural result: **PASS**

Review date: 2026-07-29

Reviewed content digest: `sha256:a41d18dd5ee3d57fbc2f67d8ef014134f863d7b50fffe33c09106602a36d730b`

Primary exact-table SHA-256:
`a152f9c082515886a5c684ed7905d4c0b154f075f2f55a6bca933bf87a684372`

## Accepted scope

This gate accepts a finite label algebra prepass for the cyclic model with
labels in electric-character/magnetic-flux order:

\[
(\chi_e,m)\in\widehat{\mathbb Z_n}\times\mathbb Z_n.
\]

The Lean file uses Mathlib's actual complex additive characters and proves
that the positive-exponent character identification transports the defined
coordinate rotation

\[
(e,m)\longmapsto(m,-e)
\]

to an additive automorphism of the distinct label type. The accepted
headlines include:

- the exact coordinate-to-label commuting square;
- fusion, vacuum, dual, square, and fourth-power laws;
- inversion of twist and mutual monodromy for every nonzero modulus;
- twist and mutual-monodromy preservation at modulus two;
- the explicit electric/magnetic exchange and fixed composite at modulus
  two;
- all-\(n>2\) witnesses for failure of twist and mutual-monodromy
  preservation; and
- equality between the finite-Weyl coefficient and the corresponding label
  twist scalar.

The scalar named `quantumDoubleMonodromy` is mutual monodromy, or the
double-braiding scalar. It is not a categorical braiding.

## Exact retained computation

The independent checker represents a phase \(\zeta_n^k\) only by its integer
exponent modulo \(n\). It performs no floating-point complex evaluation. The
retained modulus-two JSON table fixes:

- the electric-first label order;
- fusion and dual tables;
- the signed rotation;
- twist exponents; and
- mutual-monodromy exponents.

The focused exact run checks moduli one through eight, comprising 204 labels,
8,772 label pairs, 446,964 label triples, and 12 explicit \(n>2\)
nonpreservation witnesses. Modulus zero is rejected because the project and
Mathlib convention makes `ZMod 0` infinite.

## Evidence boundary

This prepass does not establish the missing geometric Fourier--Mukai or
numerical-\(K\) bridge. In particular, the commuting square concerns the
project's explicitly defined coordinate action; it does not prove that a
geometric transform induces that action.

The parallel conditional numerical bridge proves that any additive transform
with chosen rank--degree coordinates and the two required signed generator
images induces the verified quarter-turn and its finite reductions. It does
not construct those coordinates or images geometrically, so
`QFMT-NUM-001` and `QFMT-FM-001` remain Conjecture.

The accepted scalar modular data is not a braided tensor autoequivalence,
not a topological wall, and not a modular tensor category. No defect,
factorization-homology theory, label-register unitary, Hilbert-space
encoding, circuit, channel, or physical process is constructed.

The \(n^2\)-element label inventory is also distinct from the
\(n\)-dimensional finite-Fourier Hilbert space. Their shared exponent indices
and phase scalar do not identify the two state spaces.

The exact inverse twist and monodromy laws above modulus two do not select an
anti-braided, orientation-reversing, or opposite-category interpretation.
That categorical semantics remains outside this gate.

## Validation contract

The dedicated target is:

```bash
make quantum-double-label-prepass
```

It expands to the focused Lean build, axiom audit, exact retained-table and
small-modulus checker, Python test suite, and deterministic gate validator.
The project-source scan covers `formal/QFMT.lean` and
`formal/QFMT/**/*.lean`; it excludes pinned dependencies and rejects
executable `sorry`, `admit`, `sorryAx`, custom `axiom`, `unsafe`, and
`native_decide`.

The validator also checks the Lean 4.28.0, Mathlib v4.28.0, immutable CMCM,
Python 3.12.12, pytest 8.4.2, and `uv.lock` pins. Accepted axiom-audit
dependencies are limited to Lean's standard `propext`, `Classical.choice`,
and `Quot.sound`; no `sorryAx` or project axiom is accepted.

The reviewed-content digest is finalized only after all files in the
parallel release tranche have stopped changing. Updating this gate's digest
does not alter the decision: Rung 1 remains `RECLASSIFY`, and Rung 2 remains
locked.

The digest excludes exactly the five mutable digest records: this record,
`reviews/rung-1-gate.md`, `reviews/topological-charge-gluing-gate.md`, and
`reviews/finite-spectral-branch-gate.md`, plus
`reviews/selected-cm-arithmetic-gate.md`. Excluding those records prevents
circular self-reference. Every source, specification, checker, paper,
lockfile, and other evidence artifact is included.
