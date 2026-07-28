# QFMT Research Program

Private proof-carrying research program from admissible Fourier--Mukai kernels
to finite mathematical shadows, candidate topological operations, certified
diagrams or circuits, and falsifiable observables.

## Current checkpoint

Rung 0 froze one deliberately small benchmark:

- \(E:y^2z=x^3-xz^2\) over \(\mathbb C\), with \(O=[0:1:0]\);
- the normalized Poincaré transform \(E\to\widehat E\);
- rank--degree columns and candidate action \((r,d)\mapsto(d,-r)\);
- first modulus \(n=2\); and
- a carefully typed comparison target with the electric--magnetic label swap
  for \(D(\mathbb Z_2)\).

The acceptance contract is [QFMT-SPEC.md](QFMT-SPEC.md). The execution plan is
[RUNGS.md](RUNGS.md), and every material claim is tracked in the
[claim ledger](spec/CLAIM_LEDGER.md).

Rung 1 now has decision **RECLASSIFY**: its complete algebraic precursor is
released, but the unconditional geometric promotion is blocked by missing
formal infrastructure. Lean verifies:

- the selected complex Weierstrass equation has discriminant \(64\) and is
  nonsingular in Mathlib's coefficient-level model;
- the rank--degree matrix has determinant one, inverse \(-S\), square
  \(-I\), fourth power \(I\), and preserves the alternating form;
- the corresponding modular laws and reduction square for every Mathlib
  `ZMod n`, with `n=0` explicitly infinite and `n=1` trivial.

An independent exact checker passes frozen sign-sensitive vectors, 9,384
exhaustive modular checks, and 729 reduction checks. The repository does not
construct the selected curve as the required projective scheme, its Picard
dual and normalized Poincaré bundle, a Fourier--Mukai functor, or numerical
\(K\)-theory. Consequently `QFMT-FM-001` and its geometric descent remain
**Conjecture**, and Rung 2 is not unlocked.

A parallel [string-theory T-duality and defect
branch](spec/STRING_T_DUALITY_BRANCH.md) now builds directly on
Leung--Yau--Zaslow and Gevorgyan--Sarkissian. Its first precise target would
derive the same rank--degree matrix from an integral exterior-algebra Poincaré
kernel and fiber integration. Later targets reconstruct a worldsheet T-duality
defect, its RR-field transform, and a possible defect-decorated CMCM
interface. These are separate from the finite anyon-wall and operational-gate
claims and do not change the current rung decision.

A second [categorified Langlands and quantum-Fourier
horizon](spec/CATEGORIFIED_LANGLANDS_HORIZON.md) distinguishes ordinary
two-dimensional TQFT, category-valued factorization theories, Betti spectral
categories, twisted-\(D\)-algebra Fourier duality, and the punctured-torus
quantum Fourier automorphism. Its immediate candidate is an exact
quantum-torus \(S\)-automorphism calculation; its CMCM bridge requires a
separately constructed symmetric-monoidal shadow functor. It neither upgrades
the finite QFMT ladder nor completes CMCM's geometric bordism comparison.

## Checkpoint artifacts

- [QFMT-SPEC.md](QFMT-SPEC.md) -- frozen benchmark, types, theorem cards,
  observables, falsifiers, and nonclaims.
- [RUNGS.md](RUNGS.md) -- evidence-gated Rungs 0--10 with rollback conditions
  and bounded Aristotle tasks.
- [TOOLCHAIN.md](TOOLCHAIN.md) -- exact tool versions and provenance policy.
- [Type diagram](spec/TYPE_DIAGRAM.md) and
  [theorem dependencies](spec/THEOREM_DEPENDENCIES.md) -- distinct objects,
  arrows, and proof order.
- [Lean package](formal/README.md) -- canonical formal source and its current
  scope.
- [Rung-1 geometry audit](spec/RUNG1_GEOMETRY_AUDIT.md) -- source convention,
  exact sign anchors, available Mathlib infrastructure, and the blocking
  frontier.
- [String-theory T-duality branch](spec/STRING_T_DUALITY_BRANCH.md) and its
  [typed diagram](spec/STRING_T_DUALITY_TYPE_DIAGRAM.md) -- scoped
  Poincaré-kernel, worldsheet-defect, RR-field, and CMCM integration targets.
- [Categorified Langlands and quantum-Fourier
  horizon](spec/CATEGORIFIED_LANGLANDS_HORIZON.md) -- literature-audited
  higher-categorical targets, a concrete quantum-torus fork, and the exact
  decategorification boundary with CMCM.
- [Rung-1 gate](reviews/rung-1-gate.md) -- algebraic-release evidence and the
  `RECLASSIFY` decision.
- [Exact checker](models/elliptic/CHECKS.md) -- frozen vectors, exhaustive
  finite checks, and trust boundary.
- [Research plan](QFMT_Project_Plan.pdf) -- compiled program report; source is
  `QFMT_Project_Plan.tex`.
- [Langlands and IUT bridge note](LANGLANDS_AND_IUT_BRIDGES.md) -- a skeptical
  map of possible future relevance, not a present theorem.
- [Agent rules](AGENTS.md) -- durable evidence, build, and review requirements.

## Validate

The current complete gate is:

```bash
make rung1
```

Its components can be run separately:

```bash
make pdf
make formal
make python-lock
make rung1-python
make spec
```

`make rung0` retains the historical base checks without attempting to
re-certify the immutable Rung-0 reviewed-content digest against later work.

The formal package pins Lean and Mathlib to v4.28.0. Python and all optional
quantum-tool dependencies are exact-pinned in `.python-version`,
`pyproject.toml`, and `uv.lock`.

## Evidence policy

Each material result has exactly one status:

- **Lean-verified**
- **Verified computation**
- **Experimental**
- **Conjecture**
- **Speculation**

This repository does not claim that the coordinate matrix has been derived
from a Lean-constructed Fourier--Mukai functor, that such a functor is a
quantum gate, that a physical QFMT or D-brane computer exists, or that the
selected finite coordinate comparison constructs an anyon wall.

## Related repositories

- [Liquid-TQFT-CMCM-cont.](https://github.com/seanm27lol/Liquid-TQFT-CMCM-cont.)
  is the canonical formal source for reusable cobordism, Frobenius, symmetric
  monoidal, condensed, and ribbon infrastructure. The proposed
  defect-decorated T-duality interface is not yet part of that repository.
- [Applied-Experiments-of-CMCM](https://github.com/seanm27lol/Applied-Experiments-of-CMCM)
  supplies separate circuit and experimental prototypes; it does not prove
  the QFMT geometric or defect bridges.
