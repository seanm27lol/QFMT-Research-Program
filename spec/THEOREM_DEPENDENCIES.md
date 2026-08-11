# Finite Poincaré-shadow theorem dependency graph

This began as the rung-0 dependency contract for the first QFMT benchmark and
now also records the separately gated **Abelian QFM Corridor** preview. It is
a map of theorem targets, completed narrow algebraic results, and evidence
gates. Each node carries the status assigned in
`spec/CLAIM_LEDGER.md`: precise mathematical targets and frozen operational
predictions may begin as **Conjecture**, while untyped or unconstructed
physical-realization and compiler bridges begin as **Speculation**. A node
becomes **Lean-verified** only when
its exact statement builds under the pinned formal toolchain and its axioms
and meaning have been audited. Compiler artifacts may instead become
**Verified computation**, and device results may become **Experimental**.
The Rung-1 algebraic release now verifies `A0`, `S1`, the coordinate parts of
`I1`, and the original coordinate-arithmetic scaffold `R1a`. It also verifies
the coefficient-level nonsingular Weierstrass model and records an independent
exact computation. `G1`, geometric `R1b`, and categorical `C1` remain
Conjecture, so these results supply no Fourier--Mukai provenance.  The
parallel label prepass now completes the actual-character encoding `E0`, the
defined coordinate-to-label square `EC`, and the scalar modular-data audit
`T0`; none substitutes for geometric square `E1`.

The verified node `NB` is a conditional proof bridge: supplied additive
rank--degree coordinates, a supplied additive transform, and its two
generator images determine the full integral action and all finite reduction
triangles. It does not construct any of those inputs and therefore does not
close `G1`.

In particular, this document does not claim that a Fourier--Mukai functor is a
quantum gate, that a finite charge shadow determines the derived functor, or
that preservation of one bilinear form constructs a topological wall.

## Frozen benchmark types

The convention card must select an elliptic curve \(E\), its dual
\(\widehat E\), projections, a normalized Poincaré kernel \(\mathcal P\), and
the shift/sign convention used for its Fourier--Mukai transform. The frozen
numerical-coordinate map is intended to record

\[
\nu_E([\mathcal F])
  =(\operatorname{rank}\mathcal F,\deg\mathcal F)\in\mathbb Z^2
\]

on \(N(E)=K_0^{\mathrm{num}}(E)\), with an analogous
\(\nu_{\widehat E}\) on the target.

The candidate integral action is

\[
S_{\mathbb Z}(r,d)=(d,-r),\qquad
S_{\mathbb Z}=
\begin{pmatrix}0&1\\-1&0\end{pmatrix}.
\]

This matrix is a theorem target, not a convention that may be assumed to prove
the geometric claim. Changing kernel normalization, transform direction, or
derived shift can change signs. The source theorem and sanity checks on
skyscraper and degree-zero line bundles must fix the convention before node
`G1` can close.

The primary modulus is \(n_0=2\). More generally, for \(n\ge 2\), define

\[
L_n=(\mathbb Z/n\mathbb Z)^2,\qquad
\rho_n:\mathbb Z^2\longrightarrow L_n,
\]

and the alternating forms

\[
\omega_{\mathbb Z}((r,d),(r',d'))=rd'-dr',
\quad
\omega_n=\omega_{\mathbb Z}\pmod n.
\]

The condition \(n\ge2\) is part of a finite operational benchmark. Lean may
also prove algebraic lemmas for broader `ZMod n` conventions, but those must
not be used to call \(n=0\) or \(n=1\) a nontrivial finite label model.
Modulus \(2\) deliberately erases the sign because \(-1=1\); therefore
\(n=3\) is the mandatory sign-sensitive reference calculation, but not yet an
operational \(D(\mathbb Z_3)\) wall target.

## Dependency DAG

```mermaid
flowchart TD
  G0["G0: normalization and numerical-charge specification"]
  G1["G1: Poincaré transform induces S_Z"]
  NB["NB: conditional two-generator bridge (verified)"]
  A0["A0: integral algebra of S_Z"]
  R1a["R1a: coordinate formula commutes with reduction"]
  R1b["R1b: geometric numerical action descends mod 2"]
  S1["S1: S_n preserves omega_n"]
  I1["I1: inverse and order laws"]
  C1["C1: numerical composition law"]
  E0["E0: actual-character finite label encoding (verified)"]
  EC["EC: defined coordinate-to-label square (verified)"]
  E1["E1: geometric finite-shadow/label square"]
  T0["T0: fusion/twist/mutual-monodromy scalar audit (verified)"]
  H0["H0: formal label-register unitary"]
  Q0["Q0: physical unitary/isometric/CPTP realization"]
  IR0["IR0: typed IR and denotational semantics"]
  L0["L0: certified lowering correctness"]
  V0["V0: exact/noiseless validation"]
  X0["X0: frozen preregistration and controls"]
  X1["X1: reproducible noisy software simulation"]
  X2["X2: hardware evidence"]

  G0 --> G1
  NB -. "proof tool after coordinates, transform, and anchors exist" .-> G1
  G0 --> A0
  G1 --> R1b
  R1a -. "arithmetic lemma only; G1 is mandatory" .-> R1b
  A0 --> S1
  R1a --> S1
  R1a --> I1
  A0 --> I1
  G1 --> C1
  I1 --> C1
  R1a --> EC
  I1 --> EC
  E0 --> EC
  EC --> T0
  E0 --> E1
  R1b --> E1
  E1 --> H0
  T0 --> Q0
  E1 --> Q0
  H0 --> Q0
  H0 --> IR0
  Q0 -. "required for defect/physical scope" .-> IR0
  IR0 --> L0
  L0 --> V0
  V0 --> X0
  X0 --> X1
  X1 --> X2
```

The arrows are proof/evidence dependencies. They are not all functors and do
not assert that experimental evidence proves upstream mathematics.
`A0`, `S1`, `I1`, and `C1` remain mandatory rung-1 review gates before the
program promotes the geometric comparison.  `E0`, `EC`, and `T0` have been
completed as a parallel algebraic prepass.  The bare definition of the
independent label set `E0` does not logically depend on the missing geometric
theorems; `EC` begins with the defined coordinate map, while `E1` still
requires `R1b`.

## Parallel string-theory dependency branch

This branch is specified in
[`STRING_T_DUALITY_BRANCH.md`](STRING_T_DUALITY_BRANCH.md). Its arrows are
source-reconstruction or proof dependencies; they do not unlock the finite
ladder.

```mermaid
flowchart TD
  ST0["ST0: source hypotheses and conventions"]
  ST1["ST1: integral exterior-algebra kernel"]
  ST2["ST2: fiber-integration transform"]
  ST3["ST3: selected sigma-model defect"]
  ST4["ST4: precisely typed RR-field transform"]
  ST5["ST5: defect-decorated CMCM source"]
  ST6["ST6: CMCM charge-action comparison"]
  G1["G1 remains: derived FM induces S_Z"]
  R9["selected input to Rung 9"]

  ST0 --> ST1
  ST1 --> ST2
  ST0 --> ST3
  ST3 --> ST4
  ST3 --> ST5
  ST4 --> ST6
  ST5 --> ST6
  ST4 --> R9
  ST2 -. "convention/comparison input only" .-> G1
```

The first exact theorem in this branch is now completed as
`QFMT-COHFM-001`:

\[
T_F(r+d\omega)=d-r\widehat\omega.
\]

It is implemented in `formal/QFMT/PoincareCohomology.lean` using
determinant-minor coefficient maps on Mathlib's exterior algebra. Its
internal comparison is

\[
T_F(\operatorname{chargeChern}(q))
=\operatorname{chargeChern}
  (\operatorname{numericalPoincareAction}(q)).
\]

Here the project-local source and target even classes are coordinate
embeddings into the finite exterior model. They are not geometric Chern
characters until a separate theorem constructs and identifies those maps.

`ST3` and `ST4` correspond to `QFMT-STDEF-001` and `QFMT-RRFM-001`; both
remain Speculation until their exact local types are frozen. `ST5` and `ST6`
correspond to `QFMT-CMCMDEF-001`. The existing CMCM source supplies useful
monoidal, symmetric, Frobenius, TQFT, tangent-orientation, boundary, and
chosen-collar packaging, but it currently lacks the phase-region,
line-defect, junction, and RR-field decorations required by these nodes. Its
collar interface does not prove collar existence. The pinned revision now
also constructs the compact `TopCat` pushout along a parametrized seam,
including its exact identifications and universal mapping property, but does
prove that pushout is Hausdorff and second countable. It does not prove local
Euclidean-with-boundary or compatible smooth structure and therefore does not
construct smooth geometric composition.

There are deliberately no arrows from this branch to `E1`, `T0`, `H0`, or
`Q0`. A sigma-model defect is not an anyon wall, and an RR transform is not a
finite operational process.

## Parallel categorified-Langlands dependency branch

This branch is specified in
[`CATEGORIFIED_LANGLANDS_HORIZON.md`](CATEGORIFIED_LANGLANDS_HORIZON.md).
Its arrows are source, construction, and comparison obligations, not
identifications with the finite ladder.

```mermaid
flowchart TD
  LG0["LG0: exact source and type audit"]
  FC["QFMT-FINCALC-001: modular charge action"]
  QA["QFMT-QTORUS-ALG-001: local twisted algebra"]
  FD["QFMT-FINDFT-001: finite DFT/Weyl"]
  FU["QFMT-FINQFT-001: normalized cyclic-register unitary"]
  FS["QFMT-CMCMFIN-001: finite ordinary shadow"]
  CS["CMCM compact/T2/second-countable seam pushout"]
  RS["QFMT-SCAFFOLD-001: integral reduction square"]
  SG["QFMT-CMCMGLUE-001: discrete charge-field sewing"]
  LG1["LG1: abelian elliptic twisted-D specialization"]
  LG2["LG2: quantum-torus / elliptic-double S automorphism"]
  LG3["LG3: selected invariant extraction"]
  LG4["LG4: CMCM-compatible ordinary shadow theorem"]
  QF["QFMT-QTORUS-001"]
  CD["QFMT-CATDEC-001"]
  OP["finite operational QFT"]

  FC --> FD
  FD --> FU
  FC --> FS
  FC --> SG
  CS --> SG
  RS --> SG
  QA -. "same exponent rotation; separate proof" .-> FD
  QA --> FS
  LG0 --> LG1
  LG0 --> LG2
  LG2 --> QF
  LG0 --> LG3
  LG3 --> LG4
  LG4 --> CD
  FU -. "finite Fourier model only; no selected label/geometric square" .-> OP
  QF -. "requires separate encoding and realization" .-> OP
  CD -. "does not construct a quantum process" .-> OP
```

The first project-local algebraic target is complete: the twisted Laurent
algebra, its explicit modular-\(S\) automorphism, and its fourth-power law are
`QFMT-QTORUS-ALG-001`. `QFMT-FINDFT-001` proves the same charge rotation with
the exact finite Weyl phase. `QFMT-FINQFT-001` normalizes that transform by
\(1/\sqrt n\) on the explicit cyclic Hilbert space, proves unitarity, and
retains the phased Weyl law. `QFMT-CMCMFIN-001` proves the corresponding
finite diagonal basis relabeling and genus values after forgetting that
phase. The new unitary is a narrow finite-model operational certificate; it
does not supply a state-space encoding into the separately verified
\(n^2\)-element quantum-double label inventory, the geometric comparison
square, circuit, physical process, or geometric provenance. The separate
label module compares the Weyl coefficient with a label twist at the
operator-index level only. None of these nodes discharges the broader
elliptic-double invariant comparison `QFMT-QTORUS-001`.

`QFMT-CMCMGLUE-001` is a separate completed ordinary-topological node. It
identifies continuous discrete modular-charge fields on CMCM's seam pushout
with seam-compatible fields on the two pieces, proves equivariance for the
finite quarter-turn, and combines this with the integral reduction square.
There is deliberately no edge from this node to `QFMT-CATDEC-001`: the sewing
theorem does not construct a categorified theory, invariant-extraction
functor, factorization homology, defect data, state-space TQFT, smooth
composition, or geometric Fourier--Mukai provenance.

For the CMCM edge, choose a categorified theory \(Z\), a named
one-categorical sector \(\mathcal B_Z\) obtained by an explicit
codimension/hom-category truncation or dimensional reduction, its induced
ordinary functor \(Z_1\), a symmetric-monoidal shadow \(\mathrm{Sh}\), and
source comparison \(i\). The target is to package the extracted structure as
\(A_{\mathrm{Sh}}\) and prove

\[
i\mathbin{\gg}Z_1\mathbin{\gg}\mathrm{Sh}
\cong
A_{\mathrm{Sh}}.\mathrm{toCob2SymmetricFunctor}.
\]

CMCM's ordinary commutative-Frobenius universal property can classify the
right-hand side once the inputs exist. It neither constructs those inputs nor
proves the missing geometric-bordism equivalence.

## Parallel finite spectral and Hilbert--Pólya branch

This branch is specified in
[`FINITE_SPECTRAL_HILBERT_POLYA_BRANCH.md`](FINITE_SPECTRAL_HILBERT_POLYA_BRANCH.md).
Its solid arrows are theorem dependencies; the dashed arrows are gated
research directions and confer no rung promotion.

```mermaid
flowchart TD
  FU["QFMT-FINQFT-001: normalized finite Fourier unitary"]
  FE["QFMT-FINEIG-001: finite translation eigenstates"]
  FS["QFMT-FINSPEC-001: convolution spectrum and Hermitian reality"]
  FT["QFMT-FINTRACE-001: finite determinant and trace formula"]
  SW["QFMT-FINSEW-001: finite convolution sewing and closure"]
  WC["QFMT-WEYLCOCYCLE-001: projective Weyl cocycle"]
  WQ["QFMT-WEYLQUANT-001: finite Weyl synthesis and twisted multiplicativity"]
  WB["QFMT-WEYLBASIS-001: finite complex-linear Weyl basis/equivalence"]
  CMAR["QFMT-CMARITH-001: equation-derived local companion/Weyl operator"]
  BA["bundled twisted algebra equivalence (not constructed)"]
  AK["broader independently arithmetic kernel family"]
  EF["all-place/global Euler-factor assembly"]
  EX["genuine explicit formula"]
  SA["self-adjoint analytic limit"]
  HP["complete Hilbert--Pólya identification"]

  FU --> FE
  FU --> FS
  FS --> FT
  FT --> SW
  FU --> WC
  WC --> WQ
  WQ --> WB
  WB --> CMAR
  WB -. "algebra structure not bundled" .-> BA
  SW -. "algebraic template only" .-> AK
  CMAR -. "local pilot only" .-> EF
  AK -.-> EF
  EF -.-> EX
  EX -.-> SA
  SA -.-> HP
```

`QFMT-FINEIG-001` isolates the exact character eigenstates already implicit
in the verified unitary/Weyl law. `QFMT-FINSPEC-001` diagonalizes the matrix
\(C_\kappa(x,y)=\kappa(x-y)\), packages the characters as genuine nonzero
eigenvectors of the associated finite continuous operator, and proves that
operator self-adjoint with real symbols under
\(\kappa(-a)=\overline{\kappa(a)}\). `QFMT-FINTRACE-001` factors its
characteristic polynomial and finite determinant and equates power traces
with both convolution returns and spectral power sums. `QFMT-FINSEW-001`
packages the same cyclic kernels as an associative, unital finite algebraic
sewing law and proves that matrix/operator realization and closure preserve
composition and trace. `QFMT-WEYLCOCYCLE-001` separately freezes the exact
projective phase. `QFMT-WEYLQUANT-001` bundles those maps as linear
endomorphisms, synthesizes phase-space coefficients, and proves that the
resulting cocycle-twisted convolution maps to operator composition.
`QFMT-WEYLBASIS-001` proves matrix-entry coefficient recovery, bijectivity,
the resulting complex-linear equivalence and full endomorphism basis, and
associative/unital twisted convolution. It does not bundle the coefficient
space as an algebra or construct an algebra equivalence.

`QFMT-CMARITH-001` is the first solid arithmetic-provenance edge: exact point
enumeration for the frozen equation \(y^2=x^3-x\) defines good-prime traces,
unit coordinate scalings preserve them, and the resulting integral companion
matrix has the expected good local determinant polynomial and an explicit
two-state Weyl synthesis. Its \(p=3,5,13\) examples are kernel-checked in Lean;
an offline exact checker recomputes 14 retained good-prime records and every
unit-scaled presentation. This remains a finite local pilot, not the broader
kernel family, all-place Euler assembly, or explicit formula shown by dashed
arrows.

The cyclic convolution kernel remains arbitrary. The separate selected-CM
companion operator is equation-derived but is not a convolution kernel, a
cohomological Frobenius or Hecke operator, or a self-adjoint approximant.
There is no global Euler-product or explicit-formula theorem, no operator
convergence, and no complete zero-spectrum identification.
Fourier--Mukai or Hecke eigenobjects also remain categorically distinct from
eigenvectors of a self-adjoint Hilbert-space operator. The dashed path cannot
be made solid by fitting a finite spectrum to a zero table.

There is also no solid edge from the cyclic sewing node to
`QFMT-CMCMGLUE-001`. The former composes operators on the `n`-dimensional
state indexed by `ZMod n`; the latter glues continuous fields valued in the
`n^2`-element `FiniteCharge n` space on a topological pushout. A state
assignment and excision comparison would be new theorems. The Weyl cocycle,
synthesis, and finite complex-linear Weyl basis do not supply them.

## Planned formal and evidence modules

These are ownership boundaries, not claims that the files or theorems already
exist. Names may change only together with this graph and the claim ledger.

| Nodes | Planned primary artifact | Boundary |
|---|---|---|
| `G0`, `G1` | `formal/QFMT/EllipticGeometry.lean` plus a reviewed source card | Selected curve, numerical \(K\)-group coordinates, kernel convention, and the geometric-to-numerical theorem; do not replace missing geometry with the matrix definition |
| `R1a` | existing `formal/QFMT/Specification.lean` | Lean-verified coordinate formula/reduction compatibility only; no \(E\), \(K\)-theory, or Fourier--Mukai semantics |
| `A0`, `S1`, `I1` | `formal/QFMT/EllipticCharge.lean` | Exact integral and `ZMod` algebra, including mod-2 and mod-3 examples |
| `NB`, `QFMT-NUMBRIDGE-001` | `formal/QFMT/ConditionalNumericalBridge.lean` | Completed implication from supplied source/target additive coordinate equivalences, a supplied additive transform, and two generator images to the full coordinate action and finite triangles; no numerical-\(K\) group, Poincaré transform, or coordinate equivalence is constructed |
| `R1b` | `formal/QFMT/EllipticFiniteDescent.lean` | Transfer from the separately proved geometric numerical action to the mod-2 numerical quotient |
| `C1` | `formal/QFMT/EllipticKernelNumerics.lean` | Numerical shadow of identity, convolution order, and inverse transform |
| `ST1`, `ST2` | `formal/QFMT/PoincareCohomology.lean` | Completed integral exterior kernel, determinant-minor fiber coefficient map, and cohomological charge calculation only; no derived or RR semantics |
| `LG1` | planned source card before any formal module | Abelian twisted-\(D\)-algebra specialization with exact polarization, twisting, and reciprocal-level convention |
| `QFMT-QTORUS-ALG-001` | `formal/QFMT/QuantumTorus.lean` | Completed project-local twisted Laurent algebra, phase-corrected quarter-turn automorphism, and power law; no elliptic-double identification |
| `QFMT-FINDFT-001` | `formal/QFMT/FiniteFourier.lean` | Completed algebraically normalized inverse-DFT/Weyl conjugation, \(n=2,3\) benchmarks, and odd/even phase boundary; no unitary or operational claim |
| `QFMT-FINQFT-001` | `formal/QFMT/FiniteFourierUnitary.lean` | Completed \(1/\sqrt n\)-normalized unitary on `EuclideanSpace ℂ (ZMod n)`, norm/inner-product preservation, and exact phased Weyl conjugation; finite cyclic-register certificate only, with no selected label/geometric/circuit/physical comparison |
| `QFMT-FINEIG-001` | `formal/QFMT/FiniteFourierEigenstates.lean` | Completed nonzero normalized Fourier character states and exact pure-translation eigenvalue law; finite additive cyclic register only, with no Hecke, Frobenius, Fourier--Mukai, or Hilbert--Pólya semantics |
| `QFMT-FINSPEC-001` | `formal/QFMT/FiniteConvolutionSpectrum.lean` | Completed normalized-Fourier diagonalization, nonzero character eigenvectors for the induced continuous operator, and finite self-adjointness/real-symbol theorems under kernel symmetry; no arithmetic provenance, unbounded-domain construction, or analytic operator limit |
| `QFMT-FINTRACE-001` | `formal/QFMT/FiniteConvolutionSpectrum.lean` | Completed characteristic-polynomial and finite-determinant factorizations and return/spectral power-trace formula; no Euler factor, Weil explicit formula, regularized determinant, or zero theorem |
| `QFMT-FINSEW-001` | `formal/QFMT/FiniteConvolutionSewing.lean` | Completed associative/unital cyclic kernel sewing, matrix/operator realization, Fourier-symbol multiplication, and two-kernel closure trace; `n`-dimensional cyclic state only, with no CMCM seam-pushout state assignment or geometric excision |
| `QFMT-WEYLCOCYCLE-001` | `formal/QFMT/FiniteWeylSewing.lean` | Completed exact projective composition phase for ordered Weyl maps; prerequisite only, with the later synthesis and basis upgrades tracked separately and no `FiniteCharge n` state-space identification |
| `QFMT-WEYLQUANT-001` | `formal/QFMT/FiniteWeylQuantization.lean` | Completed linear Weyl synthesis, delta recovery, and exact cocycle-twisted-convolution multiplicativity; the separate basis upgrade is tracked as `QFMT-WEYLBASIS-001` |
| `QFMT-WEYLBASIS-001` | `formal/QFMT/FiniteWeylBasis.lean` | Completed matrix-entry coefficient recovery, bijective complex-linear Weyl synthesis, full endomorphism basis, and associative/unital twisted convolution; no bundled algebra equivalence, CMCM state assignment, physical quantization, or geometric excision |
| `QFMT-CMARITH-001` | `formal/QFMT/SelectedCMArithmetic.lean` plus `models/selected_cm_arithmetic/` | Completed selected-CM good-prime point-count definition, unit-scaling presentation invariance, companion trace/determinant/characteristic-polynomial and local determinant identity, explicit two-state Weyl coefficients and synthesis, and p=3,5,13 Lean examples; the exact offline checker recomputes 14 retained good primes. No cohomological Frobenius/Hecke, global Euler product, explicit formula, self-adjoint limit, Hilbert--Pólya, or zero claim |
| `QFMT-CMCMFIN-001` | `formal/QFMT/FiniteFrobeniusShadow.lean` plus the Lake-pinned CMCM dependency | Completed finite delta-basis relabeling and connected genus value \(n^2\); ordinary phase-forgetting TQFT shadow only |
| `QFMT-CMCMGLUE-001` | `formal/QFMT/TopologicalChargeGluing.lean` plus CMCM revision `7fd53c60217c271436168e42e56bfb594efc0064` | Completed restriction/gluing equivalence for continuous discrete modular-charge fields, finite-quarter-turn equivariance, and sewn integral-reduction square on the compact Hausdorff second-countable pushout; no local-Euclidean, smooth, factorization-homology, defect, state-space, or geometric-transform claim |
| `LG2`, `QFMT-QTORUS-001` | planned exact elliptic-double/invariant comparison | Brochier--Jordan source object, hypotheses, invariant extraction, and comparison with the project-local algebra; no finite Hilbert-space or circuit semantics |
| `LG3`, `LG4`, `QFMT-CATDEC-001` | planned cross-project comparison specification | Exact higher theory, one-categorical codimension/truncation sector, induced ordinary functor, symmetric-monoidal shadow, pinned CMCM source comparison, extracted Frobenius datum, and monoidal natural isomorphism |
| `E0`, `EC`, `T0` | `formal/QFMT/QuantumDoubleLabels.lean` | Completed actual-character label encoding, defined coordinate-to-label square, fusion, ordered phase, twist, and mutual-monodromy scalar audit; no categorical braiding |
| `E1` | planned `formal/QFMT/FiniteComparison.lean` | Geometric finite-shadow-to-label square, depending on the still-missing numerical-\(K\)/Fourier--Mukai descent |
| `H0` | planned `formal/QFMT/LabelRegister.lean` | Formal \(n^2\)-dimensional label-register permutation only; distinct from the verified \(n\)-dimensional cyclic Fourier unitary |
| `Q0` | `formal/QFMT/PhysicalRealization.lean` | A future explicitly selected code/defect/process; must not be populated with an assumed bridge |
| `IR0` | `formal/QFMT/IR/Syntax.lean` and `formal/QFMT/IR/Semantics.lean` | Typed syntax and denotation, with label-only and physical scopes distinguished |
| `L0` | `formal/QFMT/CompilerSoundness.lean` and `compiler/` | Lowering relation, checker soundness, emitted artifact, and certificate |
| `V0` | `models/elliptic/`, `models/quantum_double/`, and `experiments/simulation/` | Exact reference vectors and pinned noiseless checks |
| `X0` | `registrations/` | Immutable protocol, prediction, controls, and decision rule |
| `X1` | `experiments/simulation/` | Reproducible noisy software artifacts and analysis; eligible for Verified computation, not Experimental |
| `X2` | `experiments/hardware/` | Registered physical-device observations, raw data, calibration provenance, uncertainty analysis, and decision |

The rung-zero file `formal/QFMT/Specification.lean` verifies one elementary
well-typed coordinate identity. That scaffold result does not by itself
discharge `G1`, `R1b`, `E1`, `Q0`, or any other semantic bridge in this
table. The later label module separately completes `E0`, `EC`, and the scalar
part of `T0`.

## Node contracts and gates

### G0 — normalization and numerical-charge specification

**Artifact, not a theorem.** Record \(E\), \(\widehat E\), \(\mathcal P\),
projection and transform direction, numerical \(K\)-group convention, basis
order, and derived-shift sign. Cite the exact source proposition used for
`G1`. The frozen curve is
\(y^2z=x^3-xz^2\) with \(O=[0:1:0]\), as specified in `QFMT-SPEC.md`.

**Gate:** review by an algebraic geometer or an equally explicit source audit;
compute the predicted images of at least a skyscraper sheaf and a normalized
degree-zero line bundle. A basis matrix written without these choices does not
pass.

### G1 — geometric-to-numerical action

**Target: Conjecture `QFMT-FM-001`.** For the selected admissible objects,

\[
\nu_{\widehat E}\!\left(
  N(\Phi_{\mathcal P})([\mathcal F])
\right)
=S_{\mathbb Z}\,\nu_E([\mathcal F]).
\]

There are two sharply different formal outcomes:

1. A theorem that accepts the geometric action as an explicit hypothesis or
   imported reviewed premise is only a **conditional Lean theorem**. The Lean
   kernel checks the implication from that premise; it does not check the
   premise. Such a result may support later conditional development, but it
   does not upgrade `QFMT-FM-001`, which remains a Conjecture.
2. An unconditional Lean-verified `QFMT-FM-001` requires actual formal
   definitions of the selected elliptic curve, numerical \(K\)-groups,
   normalized Poincaré kernel, derived transform, and induced numerical map,
   followed by a proof of the displayed equality without assuming that
   equality or an equivalent geometric-action premise.

`QFMT.inducedRankDegreeAction_eq_numericalPoincare_of_basis`,
`QFMT.conditional_numericalPoincare_triangle`, and
`QFMT.conditional_finitePoincare_triangle` now realize the first kind in its
strongest noncircular form: only the two generator images are assumed after
the coordinate equivalences and transform have been supplied. The result is
`QFMT-NUMBRIDGE-001`. It is useful once future geometry constructs those
inputs, but it does not change the Conjecture status of `QFMT-NUM-001` or
`QFMT-FM-001`.

If the geometric bridge is absent, a proved matrix formula must be named and
documented as an algebraic model or conditional theorem, not as a
machine-checked Fourier--Mukai theorem. An explicit hypothesis can leave a
clean `#print axioms` result, so the semantic hypothesis audit is mandatory.

**Gate for the Conjecture before full formalization:** source-level proof or
precise cited theorem, including the frozen anchors
\(\Phi_{\mathcal P}(\mathcal O_E)\simeq k(0)[-1]\) and
\(\Phi_{\mathcal P}(k(x))\simeq\mathcal P_x\), plus semantic review. This
review does not itself award Lean-verified status.

**Additional gate to upgrade `QFMT-FM-001` to Lean-verified:** the actual
geometric/derived bridge described above is formalized; the unconditional
theorem builds without admissions or a project axiom; `#print axioms` is
recorded; and reviewers confirm that no hypothesis restates the desired
action. The rank-degree shadow remains non-faithful and does not identify
functors or kernels.

### A0 — integral algebra of the candidate matrix

**Status: Lean-verified `QFMT-MAT-001` at the coordinate boundary.**

\[
\det S_{\mathbb Z}=1,\quad
\omega_{\mathbb Z}(S_{\mathbb Z}x,S_{\mathbb Z}y)
=\omega_{\mathbb Z}(x,y),\quad
S_{\mathbb Z}^2=-I,\quad S_{\mathbb Z}^4=I.
\]

**Gate result:** placeholder-free Lean proofs, zero and negative-coordinate
examples, independent exact checks, and the axiom audit pass. These elementary
algebra results do not close `G1`.

### R1a — coordinate reduction scaffold

**Status: Lean-verified `QFMT-SCAFFOLD-001`.** For the structures and maps
defined in `formal/QFMT/Specification.lean`, there is a well-typed coordinate
formula \(S_n:L_n\to L_n\) such that

\[
\rho_n(S_{\mathbb Z}x)=S_n(\rho_n x)
\]

for every \(n\) and every defined coordinate charge \(x\). The checked
declaration is `QFMT.reduceCharge_numericalPoincareAction`; its recorded axiom
audit is `[propext, Quot.sound]`.

This theorem mentions neither the selected elliptic curve nor a numerical
\(K\)-group, Poincaré bundle, Fourier--Mukai functor, or induced geometric
map. The name of the coordinate formula is not evidence that geometry induces
it. In particular, `R1a` does **not** prove `G1` or `R1b`.

**Maintenance gate:** pinned full build and direct compile pass, no forbidden
admissions, the stated axiom audit is reproduced, and the theorem retains its
coordinate-only docstring and hypotheses.

### R1b — geometric finite descent

**Target: Conjecture `QFMT-FIN-001` at \(n=2\), dependent on
`QFMT-FM-001`.** Construct the quotient homomorphism induced by the actual
numerical action

\[
\overline\Phi_{\mathcal P}:
\overline N_2(E)\longrightarrow\overline N_2(\widehat E)
\]

and prove that it is \((\bar r,\bar d)\mapsto(\bar d,\bar r)\) in the frozen
coordinates. Also state exactly what the quotient map forgets:
charges differing by \(2\mathbb Z^2\) become indistinguishable, and no object-
or morphism-level derived information is recovered from the quotient.

`R1a` may close the final coordinate calculation only after `G1` identifies
the actual numerical transform with the defined matrix. Without `G1`, reusing
`R1a` merely re-proves a fact about a chosen formula and leaves
`QFMT-FIN-001` a Conjecture.

**Gate:** `QFMT-FM-001` has passed its geometric and semantic gate; the
numerical quotient map and induced homomorphism are constructed; the Lean
descent square passes; all four mod-2 inputs are checked; and the separate
mod-3 calculation preserves the integral sign convention. Reduction is a
quotient of numerical charges, not a functor from
\(D^b\operatorname{Coh}(E)\) unless such a functor is separately constructed.

### S1 — finite symplectic preservation

**Status: Lean-verified as part of `QFMT-FINCALC-001`.**

\[
\omega_n(S_nx,S_ny)=\omega_n(x,y).
\]

**Gate result:** the Lean theorem holds for every Mathlib `ZMod n`, and the
independent checker exhausts moduli 1 through 8. This establishes preservation
of the chosen alternating form only.

It does **not** by itself establish preservation of fusion, categorical
braiding, topological spin, dagger, or positivity data of
\(D(\mathbb Z_n)\). The later label module separately proves fusion and the
frozen twist/mutual-monodromy scalar laws without constructing the category.

### I1 — inverse and finite composition identities

**Split status:** the integral and modular matrix identities are
Lean-verified by `QFMT-MAT-001` and `QFMT-FINCALC-001`; their interpretation
as `QFMT-FM-002` remains Conjecture at the categorical boundary.

\[
S_n^{-1}=-S_n,\qquad S_n^2=-I,\qquad S_n^4=I.
\]

Composition must use a declared order, so that matrix multiplication, function
composition, kernel convolution, IR sequencing, and circuit sequencing are
not silently reversed.

**Gate:** Lean inverse and composition theorems, left/right inverse tests, and
boundary cases such as \(n=2\), where \(-I=I\). Matrix invertibility does not
prove that the original derived functor is an equivalence.

### C1 — compatibility with geometric composition

**Target: Conjecture `QFMT-FM-002`.** For each separately admissible pair of
kernels whose
convolution is defined, numerical actions compose in the declared order:

\[
A_{K_2\star K_1}=A_{K_2}A_{K_1}.
\]

For the initial Poincaré benchmark, the minimal consequence is agreement of
the numerical inverse/composite with the reviewed inverse-transform
convention. This node is stronger than `I1`: it connects matrix algebra back
to kernels.

**Gate:** precise hypotheses on kernels and transforms, identity kernel,
inverse candidate, and convolution order; source or formal proof; semantic
review. Do not infer equality or natural isomorphism of functors from equality
of their \(2\times2\) numerical matrices.

### E0 — explicit finite label encoding

**Status: Lean-verified `QFMT-QDLABEL-001`.** For every nonzero modulus,
`finiteChargeToQuantumDoubleLabel` is the additive equivalence

\[
(e,m)\longmapsto(j_n(e),m),\qquad
j_n(e)(m)=\zeta_n^{em},
\]

from the coordinate type to
\(\widehat{\mathbb Z}_n\times\mathbb Z_n\), with electric character first.
The root, coordinate order, sign, and inverse are frozen explicitly.

**Gate result:** the Lean equivalence and inverse laws build, the label set
has cardinality \(n^2\), and the independent exact checker retains the full
modulus-two table. This is a coordinate-label equivalence, not the missing
map from numerical \(K\)-theory and not a Hilbert-space encoding.

### EC — defined coordinate-to-label square

**Status: Lean-verified `QFMT-QDCOORD-001`.** Transporting the defined
coordinate quarter-turn gives a label automorphism \(W_n\) and an exact
commuting square:

\[
\operatorname{encodeLabel}\circ S_n
=W_n\circ\operatorname{encodeLabel}.
\]

The same file proves \(W_n^2=-I\), \(W_n^4=I\), and identifies the finite-Weyl
coefficient with the twist of the corresponding operator-index label. This
square begins with the project-local coordinate formula. It is not the
geometric square `E1` and does not identify the \(n\)-dimensional Fourier
Hilbert space with an \(n^2\)-dimensional label register.

### E1 — encoded finite commuting square

**Target: Conjecture `QFMT-CMP-001`.** After constructing the geometric
finite shadow and the selected coordinate identifications, the frozen
modulus-two electric--magnetic swap must satisfy

\[
W_{\mathrm{EM}}\circ\iota_E
=\iota_{\widehat E}\circ\overline\Phi_{\mathcal P}.
\]

**Gate:** `G1` and `R1b`, construction of both geometric quotient maps and
coordinate identifications, Lean pointwise or function equality, and the
exhaustive finite check. The completed coordinate analogue `EC` may close the
last calculation only after the geometric provenance is supplied. Even then,
the square says nothing by itself about whether \(W_{\mathrm{EM}}\) is a
lawful topological defect or physical process.

### T0 — topological-data audit

**Scalar status: Lean-verified `QFMT-QDMODDATA-001`,
`QFMT-ODD-001`, and the label-level part of `QFMT-ANY-001`.** The label
quarter-turn preserves vacuum, fusion, and duality. For the frozen twist
\(\theta\) and mutual-monodromy scalar \(B\),

\[
\theta(W_nx)=\theta(x)^{-1},\qquad
B(W_nx,W_ny)=B(x,y)^{-1}.
\]

At \(n=2\), inversion is trivial: the electric--magnetic swap is involutive
and preserves both complete scalar tables. For every \(n>2\), explicit
witnesses prove nonpreservation. These are exact Lean theorems with an
independent exponent checker.

The function \(B\) is the double-braiding scalar, not a categorical braiding
morphism. No representation category, associator, braiding, ribbon
coherence, dagger, or positivity structure is constructed. The generic
inverse laws do not select an anti-braided, orientation-reversing,
opposite-category, or other semantic lift.

**Remaining categorical gate:** construct the selected category and functor,
then prove its tensor, braiding-or-reversed-braiding, twist, orientation, and
dagger/coherence laws. Until that succeeds, no transparent or
orientation-preserving wall is claimed.

### H0 — formal label-register unitary

**Target: Conjecture `QFMT-LAB-001`.** Linearly extend the four-element
permutation \(W_{\mathrm{EM}}\) to the explicitly defined basis of
\(\ell^2(A_2)\), and prove that this finite permutation matrix is unitary.
This label register has dimension four at \(n=2\) and dimension \(n^2\) in
general. It is not the already verified two-dimensional, or generally
\(n\)-dimensional, cyclic Fourier register.

A permutation of a finite orthonormal basis gives a unitary algebraic model
once that Hilbert-space encoding is defined. That fact alone does not prove
fault tolerance, locality, realizability by a domain wall, or passive
topological protection.

**Gate:** typed label-register Hilbert space, inner product, normalization,
inverse/unitarity proof, and explicit basis-action comparison. The theorem and
prose must retain “formal label register” scope.

### Q0 — physical realization

**Current status: Speculation `QFMT-REAL-001`.** To upgrade it to a precise
conjecture, construct an explicit process on a stated physical/code state
space and freeze a theorem asserting it is unitary, isometric, or CPTP, with
encoding/decoding correctness extending `E1`.

**Gate:** typed physical state space, preparation and sector observables,
locality/defect data actually claimed, unitary/isometric/channel semantics,
normalization or trace-preservation proof, and an explicit comparison
theorem. Without this node, use “finite charge-label action” or “label-register
unitary,” not “QFMT gate” or “topological wall.”

### IR0 — typed intermediate representation

**Current status: Speculation `QFMT-COMP-001`.** To upgrade it to a
conjecture, define a minimal IR whose denotation includes the selected
\(W_{\mathrm{EM}}\); prove identity and sequence semantics and represent the
encoding convention without an untyped QASM string. A label-register-only IR
may depend on `H0` without claiming `Q0`; a defect/physical IR must also depend
on `Q0`.

**Gate:** Lean-verified denotational semantics or an equivalently small
trusted checker, round-trip tests, and explicit global-phase policy. No rewrite
rule is accepted merely because PyZX performs it.

### L0 — certified lowering

**Current status: Speculation `QFMT-COMP-001`.** Once the syntax, semantics,
and checker statement are frozen, the target conjecture is that lowering
emits a circuit \(c\) and certificate \(\pi\) such that the pinned checker
verifies

\[
\llbracket c\rrbracket
=\llbracket \text{IR operation}\rrbracket
\]

under the declared qubit/qudit encoding and global-phase convention.

**Gate:** exact compiler/checker versions, deterministic certificate check,
negative corrupted-certificate tests, retained IR/circuit/certificate hashes,
gate set, ancillas, measurements, and resource counts. A PyZX success message
without the retained witness and checker invocation is insufficient.

If Qiskit subsequently transpiles \(c\), retain both circuits, the seed,
backend basis and layout, and a new semantic/equivalence check. The certificate
for the pre-transpiled circuit does not automatically certify the transpiled
artifact.

### V0 — exact and noiseless validation

**Target status after completion: Verified computation.** Exhaustively compare
the finite label action where feasible, evaluate the emitted circuit on the
full basis for the first modulus, and reproduce the intended noiseless
observable.

**Gate:** pinned environment, deterministic seeds, machine-readable outputs,
hashes, independent checker result, and deliberate failure tests. Simulation
corroborates the lowering; it does not replace `L0`.

### X0 — preregistration

**Artifact, not evidence after the fact.** Before calibrated-noise or hardware
runs, freeze the primary observable, predicted transformation, effect-size or
equivalence threshold, shot count, device eligibility, transpiler settings and
seeds, controls, exclusions, uncertainty method, and decision branches.

**Gate:** timestamped immutable registration whose hash is referenced by every
result. Hardware access must not occur first.

### X1 — noisy simulation

**Target status after completion: Verified computation.** Test the frozen
charge-label/process observable across pinned software noise models and
controls. Sampling does not make a software run Experimental when its
environment, pseudorandom seeds, inputs, and checker are exactly reproducible.

**Gate:** raw and summarized outputs, uncertainty intervals, all seeds and
noise parameters, exact circuit hashes, and comparison with the preregistered
decision rule. A favorable simulation is not evidence for the geometric node
`G1`.

### X2 — physical-device run

**Target status after completion: Experimental.** Observe a physical quantum
device using interleaved controls and candidate circuits under the
preregistered protocol. This label requires registered physical observations
and uncertainty analysis; a simulator cannot earn it.

**Gate:** raw counts, backend and job identifiers, submitted and transpiled
circuits, final layouts, calibration snapshots, sessions, seeds, timestamps,
exclusions, uncertainty analysis, and preferably a second device window.
Device agreement supports the operational implementation under tested
conditions; it does not prove a D-brane realization or a general
Fourier--Mukai-to-anyon functor.

## Evidence stop rules

- If `G1` lacks a reviewed sign/shift convention, later code may test the
  abstract matrix \(S\), but it may not call it the Poincaré action.
- If only `R1a` is available, all claims remain about a defined coordinate
  formula; even a correct modular truth table is not a finite
  Fourier--Mukai shadow.
- If `R1b` is available without any later encoding, claims stop at a lossy
  numerical quotient.
- The scalar part of `T0` is complete: at \(n>2\) the signed quarter-turn
  inverts twist and mutual monodromy. Do not infer an anti-braided,
  orientation-reversing, or wall semantics without the remaining categorical
  construction and gate.
- If `Q0` is absent, do not use “gate,” “channel,” or “physical QFMT.”
- If `L0` lacks a checked certificate, experiments use an uncertified
  implementation and must say so.
- If `X0` was not frozen before access, results are exploratory, not
  preregistered confirmatory evidence. In particular, a physical-device result
  cannot receive **Experimental** status under this program's gate.

These branches are intended outcomes of the research design, not excuses to
weaken a theorem statement after observing a failure.
