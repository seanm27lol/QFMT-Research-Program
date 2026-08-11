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
- a sharp conditional bridge: after source and target additive coordinate
  equivalences and an additive transform are supplied, checking the images
  of the rank and degree generators alone forces the entire induced action
  and every finite reduction square; and
- the corresponding modular laws and reduction square for every Mathlib
  `ZMod n`, with `n=0` explicitly infinite and `n=1` trivial.

An independent exact checker passes frozen sign-sensitive vectors, 9,384
exhaustive modular checks, and 729 reduction checks. The repository does not
construct the selected curve as the required projective scheme, its Picard
dual and normalized Poincaré bundle, a Fourier--Mukai functor, or numerical
\(K\)-theory. The conditional theorem is `QFMT-NUMBRIDGE-001`; it assumes,
rather than constructs, those coordinate equivalences and the transform.
Consequently `QFMT-NUM-001`, `QFMT-FM-001`, and the geometric descent remain
**Conjecture**, and Rung 2 is not unlocked.

Work has nevertheless completed a deliberately parallel
[quantum-double label algebra prepass](models/quantum_double/README.md).
Lean converts the first modular coordinate into an actual cyclic character,
transports the signed quarter-turn to the distinct
electric-character/magnetic-flux label type, and proves its fusion, dual,
order, twist, and mutual-monodromy laws. At modulus two it is the involutive
electric--magnetic swap and preserves the frozen twist and
mutual-monodromy tables. For every modulus greater than two, exact witnesses
prove that both scalar functions are inverted rather than preserved. An
independent exact-exponent checker exhausts moduli 1 through 8 and retains a
hashed canonical four-label table. This accepts the \(n^2\)-element label
algebra and its operator-index scalar bridge as a parallel prepass: the Weyl
coefficient \(\chi(em)\) on the \(n\)-dimensional cyclic Fourier space equals
the twist of the corresponding label. It neither supplies the missing
geometric comparison `QFMT-CMP-001`, a Hilbert-space encoding or unitary on
the \(n^2\)-element label register, categorical braiding, nor a wall. Rung 1
therefore remains `RECLASSIFY`, and Rung 2 remains locked.

A parallel [string-theory T-duality and defect
branch](spec/STRING_T_DUALITY_BRANCH.md) now builds directly on
Leung--Yau--Zaslow and Gevorgyan--Sarkissian. Its first precise invariant
target is now checked: an integral exterior-algebra Poincaré kernel and fiber
integration give the same signed rank--degree matrix. Later targets
reconstruct a worldsheet T-duality defect, its RR-field transform, and a
possible defect-decorated CMCM interface. These are separate from the finite
anyon-wall and operational-gate claims and do not change the current rung
decision.

A second [categorified Langlands and quantum-Fourier
horizon](spec/CATEGORIFIED_LANGLANDS_HORIZON.md) distinguishes ordinary
two-dimensional TQFT, category-valued factorization theories, Betti spectral
categories, twisted-\(D\)-algebra Fourier duality, and the punctured-torus
quantum Fourier automorphism. Its first project-local quantum-torus
\(S\)-automorphism is now checked; the Brochier--Jordan
elliptic-double/invariant comparison and the higher CMCM shadow still require
separate constructions. The pinned CMCM source now supplies locally
compatible tangent orientations, a topological boundary identification, and
chosen-collar neighborhood and orientation-compatibility data. It also
constructs the compact `TopCat` pushout of two collared cobordisms along their
parametrized seam, proves the exact seam identifications, retains injective
outer boundary data, exposes the pushout descent/uniqueness API, and proves
that the glued carrier is Hausdorff and second countable. QFMT now uses that
API to sew continuous fields valued in the discrete modular charge space,
with an exact restriction/gluing equivalence equivariant for the finite
Poincaré quarter-turn and compatible with integral-to-modular reduction. CMCM
still proves no general collar-existence theorem, local-Euclidean-with-boundary
or compatible smooth structure on the pushout, smooth composition, geometric
cobordism category, or comparison with such a category. This horizon neither
upgrades the finite QFMT ladder nor completes that geometric bordism program.

The first **Abelian QFM Corridor** preview now supplies seven narrower,
Lean-verified links:

- an integral exterior-algebra Poincaré-kernel calculation sends
  \(r+d\omega\) to \(d-r\widehat\omega\);
- for arbitrary additive source and target groups, supplied rank--degree
  coordinate equivalences, and a supplied additive transform, its two
  generator images determine the full signed quarter-turn and all finite
  reduction triangles;
- a finitely supported twisted Laurent algebra has an exact algebra
  automorphism
  \(e_{(a,b)}\mapsto q^{ab}e_{(b,-a)}\), with the stated generator images and
  fourth-power law;
- Mathlib's algebraically normalized inverse DFT on
  \(\mathbb Z/n\mathbb Z\) exactly conjugates the ordered finite Weyl
  operators by
  \(F(U_aV_b)F^{-1}=\chi(ab)U_bV_{-a}\), including checked \(n=2\) and \(n=3\)
  benchmarks, an odd-modulus quadratic-phase coefficient, and its
  even-modulus obstruction;
- on the explicit Hilbert space
  \(\ell^2(\mathbb Z/n\mathbb Z)=\mathrm{EuclideanSpace}_{\mathbb C}
  (\mathbb Z/n\mathbb Z)\), the \(1/\sqrt n\)-normalized positive-exponent
  Fourier matrix is unitary, preserves norms and inner products, and obeys
  the same phased Weyl conjugation law;
- for every nonzero modulus, the coordinate rotation relabels CMCM's finite
  diagonal Frobenius basis, induces an isomorphism of its interpreted
  algebraic symmetric theory, and leaves every connected genus-word value
  equal to \(n^2\); and
- for every modulus, including Mathlib's infinite `ZMod 0` case, continuous
  modular-charge fields on CMCM's compact Hausdorff second-countable seam
  pushout are equivalent to seam-compatible fields on its two pieces; this
  sewing equivalence commutes with the finite quarter-turn and with the
  integral-to-modular reduction square.

These are comparison-compatible algebraic results together with one narrow
topological sewing precursor, not a fully realized QFMT. The exterior
calculation and conditional bridge do not construct the
derived Fourier--Mukai functor or numerical \(K\)-groups, the quantum torus
is not the general nonabelian quantum geometric Langlands equivalence, and
the CMCM Frobenius model is an ordinary algebraic TQFT that forgets the
quantum phase. The charge-field sewing theorem is the universal mapping law
for a `TopCat` pushout with a discrete target. Registered as
`QFMT-CMCMGLUE-001`, it is a narrow topological sewing precursor, not
factorization homology, a smooth gluing theorem, a defect or state-space TQFT,
or the program's topological certificate.
The normalized finite Fourier module supplies a narrow finite-Hilbert-space
operational certificate on the declared \(n\)-dimensional cyclic register.
Its verified operator-index phase agrees with the corresponding
quantum-double twist, but it neither encodes nor acts unitarily on the
\(n^2\)-element label register. It also does not supply the selected
geometric Fourier--Mukai provenance or `QFMT-CMP-001`, a compiled circuit, a
physical realization, or topological protection. The exact CMCM revision is
recorded by the QFMT Lake dependency.

A parallel [finite spectral and Hilbert--Pólya
branch](spec/FINITE_SPECTRAL_HILBERT_POLYA_BRANCH.md) now proves three further
finite statements in Lean: normalized Fourier character states are exact
translation eigenstates; the normalized Fourier unitary diagonalizes cyclic
convolution, with explicit continuous-operator eigenvectors and
conjugate-symmetric kernels giving a self-adjoint finite operator and real
symbols; and the resulting
characteristic polynomial, determinant, and trace powers have exact spectral
factorizations and return-amplitude formulas. These are
`QFMT-FINEIG-001`, `QFMT-FINSPEC-001`, and `QFMT-FINTRACE-001`. Those cyclic
kernels remain arbitrary, so those results neither locate zeta zeros nor
construct a Hilbert--Pólya operator. The branch records a gated direction
through arithmetic provenance, local Euler factors, an actual explicit formula,
self-adjoint operator convergence, and a global trace/determinant theorem.
Rung 1 remains `RECLASSIFY`, and Rung 2 remains locked.

The new `QFMT-CMARITH-001` supplies the first independently arithmetic finite
local pilot on a separate operator: exact point counts for the frozen equation
\(y^2=x^3-x\) define the good-prime trace, unit coordinate scalings preserve
it, and the integral companion matrix has the expected characteristic and
good local determinant polynomials. Its two-state complex action is exactly
the synthesis of four explicit coefficients in the verified Weyl basis. Lean
proves the generic invariance/operator identities and kernel-checks the primes
\(3,5,13\); an offline exact checker independently recomputes 14 retained good
primes and all unit-scaled presentations. This is not a cohomological
Frobenius/Hecke construction, global Euler product, explicit formula,
self-adjoint limit, Hilbert--Pólya operator, or zero theorem.
The Weyl register is two-dimensional independently of the arithmetic prime;
the local companion realization is not claimed normal, self-adjoint, unitary,
or a \(p\)-dimensional Frobenius representation.

The same finite branch now also packages cyclic convolution as an associative,
unital algebraic sewing law. Its matrix and continuous-operator realizations
send sewing to multiplication and composition, Fourier symbols send it to
pointwise multiplication, and closing a two-kernel composite gives the exact
return and spectral trace formulas (`QFMT-FINSEW-001`). Separately, the
ordered Weyl maps satisfy the projective composition law with cocycle
`χ(-bc)` (`QFMT-WEYLCOCYCLE-001`). They now bundle as linear endomorphisms;
the linear phase-space synthesis map sends a delta coefficient to its labeled
Weyl operator and sends the cocycle-twisted convolution to operator composition
(`QFMT-WEYLQUANT-001`). Matrix-entry coefficient recovery now proves that
this synthesis map is injective and, by its verified dimension equality,
surjective. Thus the ordered Weyl maps form a basis of the full endomorphism
space and synthesis is a complex-linear equivalence
(`QFMT-WEYLBASIS-001`); twisted convolution is consequently associative and
unital. The `n`-dimensional cyclic state still is not the `n^2`-element
`FiniteCharge n` label space itself. No bundled algebra equivalence, physical
quantization semantics, connection from operator composition to CMCM's
topological seam pushout, geometric state assignment, or excision theorem is
claimed.

The phrase **Fully Realized Selected-Case QFMT** is reserved until one
selected case has all five certificates: mathematical/geometric, quantum
algebraic, operational, topological, and comparison. The corridor presently
contains rigorous parts of the first two, a finite-model operational
certificate, a narrow ordinary-TQFT comparison shadow, and a discrete-field
topological sewing precursor. It still lacks the geometric provenance,
higher-topological certificate, and full comparison that would connect those
pieces into one selected-case QFMT. Rung 1 therefore remains `RECLASSIFY`,
and Rung 2 remains locked.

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
  higher-categorical targets, the Abelian QFM Corridor preview, and the exact
  decategorification boundary with CMCM.
- [Finite spectral and Hilbert--Pólya
  branch](spec/FINITE_SPECTRAL_HILBERT_POLYA_BRANCH.md) -- the exact finite
  eigenstate, convolution-spectrum, determinant, and trace results together
  with the arithmetic-provenance and analytic-limit gates required before any
  Hilbert--Pólya claim.
- [Rung-1 gate](reviews/rung-1-gate.md) -- algebraic-release evidence and the
  `RECLASSIFY` decision.
- [Finite cyclic-register unitary
  gate](reviews/finite-unitary-qft-gate.md) -- semantic and axiom review for
  the narrow `QFMT-FINQFT-001` operational certificate.
- [Quantum-double label prepass](models/quantum_double/README.md), its
  [information-loss audit](spec/FINITE_SHADOW_LOSS.md), and
  [gate](reviews/quantum-double-label-prepass-gate.md) -- actual-character
  labels, exact modular-data laws and obstructions, and the non-promoting
  decision boundary.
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
make quantum-double-label-prepass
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
