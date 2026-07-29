# Abelian QFM Corridor gate record

Release decision: **ACCEPTED AS A NARROW ALGEBRAIC PREVIEW**

Rung-1 decision: **RECLASSIFY (UNCHANGED)**

Rung-2 status: **LOCKED**

Review date: 2026-07-29

Pinned CMCM source:
`e370a0192454341e89fda716e1e503fd530f4a68`

## Accepted checked scope

This checkpoint accepts five placeholder-free corridor results and one
conditional bridge:

1. `QFMT-COHFM-001`: the determinant-minor exterior-algebra model of the
   integral Poincaré kernel satisfies
   \(T_F(r+d\omega)=d-r\widehat\omega\).
2. `QFMT-QTORUS-ALG-001`: the project-local twisted Laurent algebra on
   \(\mathbb Z^2\) has the phase-corrected algebra automorphism
   \(e_{(a,b)}\mapsto q^{ab}e_{(b,-a)}\), including its generator and
   fourth-power laws.
3. `QFMT-FINDFT-001`: Mathlib's algebraically normalized positive-exponent
   inverse DFT exactly conjugates finite Weyl operators by
   \(F(U_aV_b)F^{-1}=\chi(ab)U_bV_{-a}\), with checked moduli two and three
   and the proved odd/even phase-coefficient boundary.
4. `QFMT-FINQFT-001`: on `EuclideanSpace ℂ (ZMod n)`, the
   \(1/\sqrt n\)-normalized positive-exponent Fourier matrix is unitary; its
   bundled linear isometry preserves norms and inner products and obeys the
   same phased Weyl conjugation law.
5. `QFMT-CMCMFIN-001`: the finite modular charge rotation relabels the delta
   basis of the Lake-pinned CMCM diagonal Frobenius datum, induces the
   interpreted-theory isomorphism, and leaves each connected genus-word value
   equal to \(n^2\), including the explicit values four and nine.
6. `QFMT-NUMBRIDGE-001`: supplied source and target rank--degree coordinates,
   a supplied additive transform, and the two signed generator images imply
   the full Poincaré quarter-turn and its finite comparison triangles.

The fifth result compares only the exponent/label rotation. It deliberately
forgets the central coefficient phase present in the quantum-torus and finite
Weyl formulas.

## Five-certificate boundary

The phrase **Fully Realized Selected-Case QFMT** remains reserved until one
selected case has all five certificates:

1. mathematical/geometric;
2. quantum algebraic;
3. operational;
4. topological; and
5. comparison.

This preview contains an invariant-model calculation, a local
quantum-algebraic certificate, an exact finite cyclic-register unitary, and a
phase-forgetting ordinary algebraic TQFT shadow. The unitary is a narrow
operational certificate for its declared Hilbert space. It does not construct
the geometric Fourier--Mukai functor, selected quantum-double label encoding
and comparison, circuit or physical implementation, factorization homology
or a defect-gluing theory, or the full comparison maps. It therefore cannot
promote Rung 1 or unlock Rung 2.

## Reproducibility and dependency boundary

QFMT imports CMCM as the Lake package `RibbonLean` from
`https://github.com/seanm27lol/Liquid-TQFT-CMCM-cont.` at the exact immutable
revision
`e370a0192454341e89fda716e1e503fd530f4a68`.
The source is consumed as a dependency rather than copied into QFMT.

The same release includes `QFMT-NUMBRIDGE-001`, a conditional additive
comparison theorem. Given source and target rank--degree coordinate
equivalences and the two sign-sensitive generator images, the induced map is
the verified Poincaré quarter-turn; the comparison triangle then descends to
every finite charge model. These hypotheses are supplied data, not a
construction of numerical \(K_0\), the Poincaré bundle, or the geometric
Fourier--Mukai transform. Accordingly `QFMT-NUM-001` and `QFMT-FM-001`
remain Conjecture.

## Validation record

The release validation includes:

```bash
cd formal && lake build
cd formal && lake build QFMT.ConditionalNumericalBridge
cd formal && lake build QFMT.FiniteFourierUnitary
cd formal && lake build QFMT.FiniteFrobeniusShadow
cd formal && lake env lean QFMT/AxiomAudit.lean
uv lock --check
uv sync --frozen
uv run --frozen python models/elliptic/reference.py --check models/elliptic/reference_vectors.json
uv run --frozen python -m pytest models/elliptic/tests
uv run --frozen python scripts/validate_rung0.py --allow-pending
uv run --frozen python scripts/validate_rung1.py --allow-pending
make pdf
git diff --check
```

The full Lean package build completed 8,051 jobs. The CMCM-dependent target
and the complete axiom-audit file compile under Lean 4.28.0 and Mathlib
v4.28.0. The project-source admission scan finds no executable `sorry`,
`admit`, `sorryAx`, custom `axiom`, `unsafe`, or `native_decide`.

The audited headline declarations depend only on subsets of Lean's standard
`propext`, `Classical.choice`, and `Quot.sound`. No `sorryAx` or custom project axiom
appears in the audit.

The deterministic 24-page v0.8 plan PDF has SHA-256
`a857e663490cacd09abb59310c064ba4bb19a68ccc9ae44f88ca9f847b5a3700`.
All 24 pages were rendered. Contact sheets plus original-resolution views of
the title, CMCM/conditional-bridge pages 5--7, and conclusion page 22 were
visually inspected for clipping, overlap, and legibility.

## Explicit nonclaims

This gate does not accept:

- a derived Fourier--Mukai functor or geometric numerical-\(K\) comparison;
- a general nonabelian quantum geometric Langlands equivalence;
- an identification of the local quantum torus with a selected elliptic
  double or factorization-homology value;
- a selected quantum-double label encoding or comparison square, compiled
  circuit, hardware process, or physical/topological realization of the
  proved finite cyclic-register unitary;
- a topological defect or higher categorical field theory;
- an equivalence with the smooth oriented bordism category; or
- a faithful decategorification retaining the quantum coefficient phase.
