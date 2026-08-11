# Finite spectral branch gate

Date: 2026-08-08

Reviewed content digest: `sha256:a41d18dd5ee3d57fbc2f67d8ef014134f863d7b50fffe33c09106602a36d730b`

The original finite-spectral release was frozen at
`sha256:34faf5245960361748dc01ad1b22cf29c3964f6e79cb8e0c26a07aab8f6b6053`.
The finite-sewing extension was frozen at
`sha256:52ddb137fe68046ade991abf2fccfda04ce4ca1ea29eee2eb754695eb59b3e83`.
The Weyl-quantization extension was frozen at
`sha256:3204804cbcc88471f43612be70de8c3b94f0152d3dd00d45e10ff45d52e63b47`
on 2026-08-09. The 2026-08-10 Weyl-basis extension was frozen at
`sha256:a0fe674a74985c110afe517dcde55250bb481fb168a64f279406cf058585c91f`.
The current digest above is shared with the 2026-08-11 selected-CM release;
this gate's finite-spectral decision and scope remain unchanged under the same
CMCM pin `7fd53c60217c271436168e42e56bfb594efc0064`.

The 2026-08-11 `QFMT-CMARITH-001` release is reviewed separately in
`reviews/selected-cm-arithmetic-gate.md`. It provides an equation-derived
local companion/Weyl operator; it does not change the arbitrary-kernel scope
of the cyclic convolution theorems reviewed here.

Decision: **ACCEPTED AS A FINITE SPECTRAL PRECURSOR**

Rung-1 decision: **RECLASSIFY (UNCHANGED)**

Rung-2 status: **LOCKED**

## Reviewed claims

- `QFMT-FINEIG-001` (**Lean-verified**): delta and normalized Fourier
  character states satisfy the declared clock and translation eigenstate
  equations.
- `QFMT-FINSPEC-001` (**Lean-verified**): the normalized positive-exponent
  Fourier unitary diagonalizes cyclic convolution; conjugate-symmetric
  kernels give self-adjoint continuous operators with real symbols and
  explicit nonzero eigenvectors.
- `QFMT-FINTRACE-001` (**Lean-verified**): the characteristic polynomial and
  finite spectral determinant factor over the Fourier symbols, and spectral
  trace powers equal closed convolution returns.
- `QFMT-FINSEW-001` (**Lean-verified**): cyclic convolution is associative and
  unital; its matrix and continuous-operator realizations compose, Fourier
  symbols multiply, and closing a two-kernel composite gives the exact return
  and spectral trace expressions.
- `QFMT-WEYLCOCYCLE-001` (**Lean-verified**): ordered Weyl maps obey the exact
  projective composition law with cocycle `χ(-bc)`.
- `QFMT-WEYLQUANT-001` (**Lean-verified**): the ordered Weyl maps bundle as
  complex-linear endomorphisms; delta phase-space coefficients synthesize
  their labeled operators; and the exact cocycle-twisted convolution maps to
  endomorphism composition.
- `QFMT-WEYLBASIS-001` (**Lean-verified**): matrix-entry Fourier inversion
  recovers every phase-space coefficient, Weyl synthesis is bijective and
  gives a finite complex-linear Weyl basis/equivalence, and the twisted
  convolution is associative and unital.

The sign convention was reviewed explicitly: columns of the adjoint of the
positive-exponent Fourier matrix are negative characters, and their
eigenvalues are the positive Fourier symbols used in the statements.

## Validation

The release audit ran:

```text
lake env lean QFMT/FiniteFourierEigenstates.lean
lake env lean QFMT/FiniteConvolutionSpectrum.lean
lake env lean QFMT/FiniteConvolutionSewing.lean
lake env lean QFMT/FiniteWeylSewing.lean
lake env lean QFMT/FiniteWeylQuantization.lean
lake env lean QFMT/FiniteWeylBasis.lean
lake build QFMT.FiniteFourierEigenstates
lake build QFMT.FiniteConvolutionSpectrum
lake build QFMT.FiniteConvolutionSewing
lake build QFMT.FiniteWeylSewing
lake build QFMT.FiniteWeylQuantization
lake build QFMT.FiniteWeylBasis
lake build
lake env lean QFMT/AxiomAudit.lean
uv run --frozen python scripts/validate_rung1.py --allow-pending
uv run --frozen python scripts/validate_quantum_double_prepass.py --allow-pending
git diff --check
```

Every command passed. The project-owned Lean-source scan found no forbidden
release placeholder or escape-hatch declaration. The headline axiom audit
reported only `propext`, `Classical.choice`, and `Quot.sound`. No `sorryAx` or custom project axiom is present.

For the 2026-08-09 extension, `make finite-sewing-prepass` reran both focused
Lean elaborations, both named builds, the complete project axiom audit, and
the pending-digest structural validator. Every step passed. The integrated
Weyl-quantization release then completed the final full build and shared
digest freeze.

For the 2026-08-09 Weyl-quantization extension,
`make weyl-quantization-prepass` reran the focused elaboration and named
build, the complete project axiom audit, and the pending-digest structural
validator. The three new headline declarations depend only on `propext`,
`Classical.choice`, and `Quot.sound`.

For the 2026-08-10 Weyl-basis extension, `make weyl-basis-prepass` reran the
focused elaboration and named build, the complete project axiom audit, and the
pending-digest structural validator. Its coefficient-recovery, bijectivity,
basis-value, associativity, and unit headlines depend only on `propext`,
`Classical.choice`, and `Quot.sound`.

## Scientific boundary

This branch proves a finite-dimensional spectral model. Its cyclic kernels
remain arbitrary. It is not a Hilbert--Pólya operator, does not define an
arithmetic `L`-function, and does not prove that any finite determinant is a
zeta or completed `L`-function. A future promotion requires a genuinely
arithmetic convolution/Hecke kernel; the separate selected-CM local companion
pilot is not such a kernel. Promotion also requires a controlled
infinite-dimensional limit, operator-domain and
self-adjointness theorems, an appropriate trace or regularized determinant,
and an independently proved explicit-formula or completed-`L` identity.

Fourier--Mukai and Hecke eigensheaf constructions may organize local or
categorical eigendata; they do not directly identify global `L`-function
zeros with this finite spectrum.

The sewing extension is strictly algebraic. The `n-dimensional cyclic state`
used by convolution is not the `n^2-element finite-charge label space`
`FiniteCharge n`. The Weyl cocycle is the prerequisite used by the
phase-space module. Matrix-entry recovery now proves a
**finite complex-linear Weyl basis** and synthesis equivalence, together with
associative/unital twisted convolution. This is **not a bundled algebra equivalence**:
no star-algebra, positivity, Hilbert-state label encoding, or algebra-isomorphism
structure is constructed. The extension neither
connects to the `TopologicalChargeGluing` seam pushout nor constructs a TQFT
state assignment; it is not a geometric excision theorem, physical gate, or
arithmetic/Hilbert--Pólya identification.
