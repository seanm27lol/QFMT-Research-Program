# Abelian QFM Corridor gate record

Release decision: **ACCEPTED AS A NARROW ALGEBRAIC PREVIEW**

Rung-1 decision: **RECLASSIFY (UNCHANGED)**

Rung-2 status: **LOCKED**

Review date: 2026-07-28

Pinned CMCM source:
`5a40a4091c02b72055f8a79801b84126a1ebd23b`

## Accepted checked scope

This checkpoint accepts four placeholder-free, narrowly typed results:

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
4. `QFMT-CMCMFIN-001`: the finite modular charge rotation relabels the delta
   basis of the Lake-pinned CMCM diagonal Frobenius datum, induces the
   interpreted-theory isomorphism, and leaves each connected genus-word value
   equal to \(n^2\), including the explicit values four and nine.

The fourth result compares only the exponent/label rotation. It deliberately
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
quantum-algebraic certificate, an exact finite linear-equivalence theorem,
and a phase-forgetting ordinary algebraic TQFT shadow. It does not construct
the geometric Fourier--Mukai functor, a proved unitary operational
realization, factorization homology or a defect-gluing theory, or the full
comparison maps. It therefore cannot promote Rung 1 or unlock Rung 2.

## Reproducibility and dependency boundary

QFMT imports CMCM as the Lake package `RibbonLean` from
`https://github.com/seanm27lol/Liquid-TQFT-CMCM-cont.` at the exact immutable
revision
`5a40a4091c02b72055f8a79801b84126a1ebd23b`.
The source is consumed as a dependency rather than copied into QFMT.

## Validation record

The release validation includes:

```bash
cd formal && lake build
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

The full Lean package build completed 8,048 jobs. The CMCM-dependent target
and the complete axiom-audit file compile under Lean 4.28.0 and Mathlib
v4.28.0. The project-source admission scan finds no executable `sorry`,
`admit`, `sorryAx`, custom `axiom`, `unsafe`, or `native_decide`.

The audited headline declarations depend only on subsets of Lean's standard
`propext`, `Classical.choice`, and `Quot.sound`. No `sorryAx` or custom project axiom
appears in the audit.

The deterministic 22-page plan PDF has SHA-256
`597b9fc0f34f22b498160eb7bb6e55fe19f7aabeb9bd2269dc2f1176955f18b0`.
The title page and the corridor/five-certificate and conclusion pages were
rendered and visually inspected for clipping, overlap, and legibility.

## Explicit nonclaims

This gate does not accept:

- a derived Fourier--Mukai functor or geometric numerical-\(K\) comparison;
- a general nonabelian quantum geometric Langlands equivalence;
- an identification of the local quantum torus with a selected elliptic
  double or factorization-homology value;
- unitarity or a physical circuit for the algebraically normalized finite
  DFT;
- a topological defect or higher categorical field theory;
- an equivalence with the smooth oriented bordism category; or
- a faithful decategorification retaining the quantum coefficient phase.
