# Finite cyclic-register unitary gate record

Release decision: **ACCEPTED AS A NARROW FINITE-REGISTER OPERATIONAL CERTIFICATE**

Claim: `QFMT-FINQFT-001`

Rung-1 decision: **RECLASSIFY (UNCHANGED)**

Rung-2 status: **LOCKED**

Review date: 2026-07-29

## Accepted theorem

For every nonzero modulus \(n\), the positive-exponent \(1/\sqrt n\)
Fourier matrix on
`EuclideanSpace ℂ (ZMod n)` is unitary. Its bundled linear-isometry
equivalence preserves norms and inner products and conjugates the transported
ordered Weyl maps by

\[
F(U_aV_b)F^{-1}=\chi(ab)U_bV_{-a}.
\]

The accepted Lean evidence is:

- `QFMT.normalizedFiniteFourierMatrix_conjTranspose_mul`;
- `QFMT.normalizedFiniteFourierMatrix_mem_unitaryGroup`;
- `QFMT.unitaryFiniteFourier_norm`;
- `QFMT.unitaryFiniteFourier_inner`; and
- `QFMT.unitaryFiniteFourier_conj_weyl`.

The construction uses the explicit Hilbert space
`EuclideanSpace ℂ (ZMod n)`, Mathlib's canonical additive character, and the
real positive normalization coefficient \(1/\sqrt n\). Character
orthogonality proves the matrix identity. The matrix is then packaged through
the matrix unitary group and a bundled linear isometry equivalence.

## Semantic boundary

This result is a narrow operational certificate for the declared finite
cyclic register. It does not construct:

- the selected \(D(\mathbb Z_2)\) electric--magnetic label register;
- a label-to-state encoding or the frozen geometric/label comparison square;
- a geometric Poincaré Fourier--Mukai transform or numerical-\(K\) bridge;
- a compiled circuit, locality theorem, resource bound, or hardware process;
- an anyon wall, physical defect, topological protection, or
  factorization-homology theory; or
- a comparison joining the geometric, quantum-algebraic, operational, and
  topological layers.

Accordingly this result does not upgrade `QFMT-REAL-001`, does not change the
Rung-1 `RECLASSIFY` decision, and does not unlock Rung 2.

## Axiom audit

The exact accepted output is:

```text
'QFMT.normalizedFiniteFourierMatrix_conjTranspose_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.normalizedFiniteFourierMatrix_mem_unitaryGroup' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.unitaryFiniteFourier_norm' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.unitaryFiniteFourier_inner' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.unitaryFiniteFourier_conj_weyl' depends on axioms: [propext, Classical.choice, Quot.sound]
```

These are standard Lean dependencies accepted by project policy. No `sorryAx` or custom project axiom
appears.

## Validation contract

The release validation is:

```bash
cd formal && lake env lean QFMT/FiniteFourierUnitary.lean
cd formal && lake build QFMT.FiniteFourierUnitary
cd formal && lake env lean QFMT/AxiomAudit.lean
cd formal && lake build
uv run --frozen python scripts/validate_rung0.py --allow-pending
uv run --frozen python scripts/validate_rung1.py --allow-pending
make rung1
git diff --check
```

The project-source scan covers `formal/QFMT.lean` and
`formal/QFMT/**/*.lean` and forbids executable `sorry`, `admit`, `sorryAx`,
custom `axiom`, `unsafe`, and `native_decide`. Pinned third-party package
sources under `formal/.lake/packages/` are outside the project-source policy.

Every command above returned exit status zero. The full Lean package build
completed 8,049 jobs. The exact checker passed 9,384 exhaustive modular checks
and 729 reduction checks, and all four Python tests passed. The strict
Rung-1 validator accepted the refreshed reviewed-content digest. The
deterministic 22-page v0.6 plan PDF has SHA-256
`5c0584e4b3d0602a57b83641dafe0373f284c3d80e894bd9f8c597f858b80613`;
its title, corridor, and conclusion pages were rendered and visually
inspected.
