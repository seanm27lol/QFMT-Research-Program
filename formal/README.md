# Canonical Lean package

This directory is the one canonical Lean package for QFMT. Do not copy Lean
source snapshots from CMCM or experimental repositories into this tree.

Rung 0 pins Lean and Mathlib and supplies the type-level finite-charge
interface in `QFMT/Specification.lean`. Rung 1 adds:

- `QFMT/EllipticGeometry.lean`: the selected coefficient-level complex
  Weierstrass model, exact discriminant, and ellipticity instance;
- `QFMT/EllipticCharge.lean`: additive charge automorphisms, matrix
  convention, determinant, order, and alternating-form algebra;
- `QFMT/ConditionalNumericalBridge.lean`: a generic conditional bridge from
  supplied additive rank--degree coordinates and a supplied transform; two
  generator images determine its entire induced coordinate action and all
  finite reduction triangles (`QFMT-NUMBRIDGE-001`);
- `QFMT/EllipticFiniteDescent.lean`: the exact coordinate reduction square;
- `QFMT/EllipticKernelNumerics.lean`: matrix-level inverse and composition
  identities; and
- `QFMT/EllipticChargeExamples.lean`: frozen edge and sign examples.

The parallel **Abelian QFM Corridor** preview adds six modules:

- `QFMT/PoincareCohomology.lean`: an integral exterior-algebra kernel,
  determinant-based coefficient extraction, source-fiber integration, and
  the checked formula
  `transform (sourceEvenClass r d) = dualEvenClass d (-r)`;
- `QFMT/QuantumTorus.lean`: finitely supported twisted Laurent sums, their
  ring and algebra structure, `U * V = q • (V * U)`, and the exact algebra
  equivalence
  `e_(a,b) ↦ q^(a*b) e_(b,-a)` with its generator and fourth-power laws;
- `QFMT/FiniteFourier.lean`: Mathlib's algebraically normalized positive-
  exponent inverse DFT on `ZMod n`, exact Weyl conjugation with its central
  character phase, modulus-two and modulus-three benchmarks, and the
  existence of the quadratic rephasing coefficient precisely at odd
  moduli;
- `QFMT/FiniteFourierUnitary.lean`: the explicit Hilbert space
  `EuclideanSpace ℂ (ZMod n)`, the `1 / √n` positive-exponent matrix, its
  unitary-group and linear-isometry packaging, norm and inner-product
  preservation, and exact phased Weyl conjugation;
- `QFMT/FiniteFrobeniusShadow.lean`: the cross-repository interface to CMCM's
  finite diagonal Frobenius datum, including rotation of delta-basis labels,
  the induced interpreted-theory isomorphism, and connected genus-word value
  `n ^ 2` for every nonzero modulus (with explicit modulus-two and
  modulus-three theorems); and
- `QFMT/TopologicalChargeGluing.lean`: the cross-repository sewing equivalence
  between continuous modular-charge fields on CMCM's compact Hausdorff
  second-countable seam pushout and seam-compatible fields on its pieces,
  together with equivariance for the finite quarter-turn and compatibility
  with discrete integral-to-modular reduction, including `ZMod 0`
  (`QFMT-CMCMGLUE-001`).

A separate finite spectral branch builds on the same explicit cyclic Hilbert
space without changing either rung decision:

- `QFMT/FiniteFourierEigenstates.lean`: delta states, normalized Fourier
  character states, and exact clock/translation eigenstate equations; and
- `QFMT/FiniteConvolutionSpectrum.lean`: cyclic convolution as a continuous
  finite-Hilbert-space operator, explicit nonzero Fourier eigenvectors,
  unitary diagonalization, self-adjointness for conjugate-symmetric kernels,
  real Fourier symbols, characteristic-polynomial and determinant products,
  and the equality between spectral trace powers and closed convolution
  returns;
- `QFMT/FiniteConvolutionSewing.lean`: associative/unital cyclic convolution,
  operator composition, Fourier-symbol multiplication, and two-kernel closure
  traces; and
- `QFMT/FiniteWeylSewing.lean`: the exact projective composition phase for
  ordered finite Weyl maps; and
- `QFMT/FiniteWeylQuantization.lean`: bundled linear Weyl endomorphisms,
  phase-space synthesis, delta synthesis, and the exact theorem sending the
  cocycle-twisted convolution to endomorphism composition; and
- `QFMT/FiniteWeylBasis.lean`: matrix-entry coefficient recovery, injective
  and surjective Weyl synthesis, the resulting complex-linear equivalence and
  full endomorphism basis, and associative/unital twisted convolution.

These are finite-dimensional spectral theorems. They do not define an
arithmetic `L`-function, construct a Hilbert--Pólya operator, justify an
infinite-dimensional limit, or identify their determinant with any completed
zeta function.
The Weyl basis theorem is a finite complex-linear equivalence. It does not
bundle an algebra equivalence and supplies no geometric or physical
quantization semantics.

A separate, non-promoting quantum-double label prepass adds
`QFMT/QuantumDoubleLabels.lean`.  It replaces the first modular coordinate
with an actual positive-exponent additive character, proves the label
equivalence, fusion/unit/dual laws, the exact transported coordinate square,
and the quarter-turn identities.  The transported map inverts twist and
mutual monodromy in general; it becomes the involutive electric--magnetic
swap preserving those scalar tables at modulus two, while explicit witnesses
prove nonpreservation for every modulus greater than two.  The mutual
monodromy scalar is not categorical braiding data, and this module constructs
no tensor functor or wall.

These files deliberately do not claim construction of a projective elliptic
scheme, Picard dual, normalized Poincaré bundle, derived integral transform,
or numerical `K`-group. In particular, the conditional bridge assumes the
two coordinate equivalences and transform and therefore does not upgrade
`QFMT-NUM-001` or `QFMT-FM-001`. The corridor files also do not construct
factorization homology, a quantum-Betti equivalence, a topological defect, or
a geometric smooth bordism comparison. `finiteFourier` remains an exact
complex-linear equivalence under Mathlib's algebraic inverse-DFT
normalization. The separate `unitaryFiniteFourier` construction proves a
narrow operational certificate on its declared finite cyclic Hilbert space;
it does not construct the geometric Fourier--Mukai provenance, selected
quantum-double label comparison, circuit, hardware process, or topological
protection. In particular, the finite Frobenius shadow remembers the rotation
of labels and deliberately forgets the central quantum-torus/finite-Weyl
phase.

The topological charge module uses the universal mapping property of CMCM's
ordinary `TopCat` pushout with a discrete target. It does not construct local
Euclidean charts, a smooth glued surface, smooth cobordism composition,
factorization homology, a defect or state-space TQFT, or geometric
Fourier--Mukai provenance. It therefore does not supply the program's
topological certificate or change either rung decision.

The quantum-double prepass is likewise separate from the
`n`-dimensional Fourier register: its full label inventory has `n ^ 2`
elements.  The proved equality between the Weyl coefficient and a label
twist is an index/scalar comparison, not a Hilbert-space encoding.  The
geometric comparison remains blocked, so Rung 1 stays `RECLASSIFY` and Rung 2
stays locked.

`QFMT/AxiomAudit.lean` keeps the exact kernel-dependency report in the package
build, with recorded output in `AXIOM_AUDIT.md`. The external CMCM source is
consumed through the Lake dependency rather than copied into this package;
that dependency is the authoritative revision pin after integration. The
pinned CMCM revision constructs a compact `TopCat` seam pushout and its
universal mapping API and proves that the carrier is Hausdorff and second
countable. It does not prove local Euclidean-with-boundary or compatible
smooth structure and does not construct smooth cobordism composition.

Build from this directory:

```bash
lake exe cache get
lake build
```

Release checks must also scan the package for `sorry`, `admit`, `sorryAx`,
custom axioms, `unsafe`, and `native_decide`, and audit headline declarations
with `#print axioms`.
