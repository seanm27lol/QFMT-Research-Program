# Finite spectral branch gate

Date: 2026-08-08

Reviewed content digest: `sha256:34faf5245960361748dc01ad1b22cf29c3964f6e79cb8e0c26a07aab8f6b6053`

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

The sign convention was reviewed explicitly: columns of the adjoint of the
positive-exponent Fourier matrix are negative characters, and their
eigenvalues are the positive Fourier symbols used in the statements.

## Validation

The release audit ran:

```text
lake env lean QFMT/FiniteFourierEigenstates.lean
lake env lean QFMT/FiniteConvolutionSpectrum.lean
lake build QFMT.FiniteFourierEigenstates
lake build QFMT.FiniteConvolutionSpectrum
lake build
lake env lean QFMT/AxiomAudit.lean
uv run --frozen python scripts/validate_rung1.py --allow-pending
uv run --frozen python scripts/validate_quantum_double_prepass.py --allow-pending
git diff --check
```

Every command passed. The project-owned Lean-source scan found no forbidden
release placeholder or escape-hatch declaration. The headline axiom audit
reported only `propext`, `Classical.choice`, and `Quot.sound`. No `sorryAx` or custom project axiom is present.

## Scientific boundary

This branch proves a finite-dimensional spectral model. It is not a Hilbert--Pólya operator, does not define an arithmetic `L`-function, and does not
prove that any finite determinant is a zeta or completed `L`-function. A
future promotion requires a kernel derived independently from arithmetic
data, a controlled infinite-dimensional limit, operator-domain and
self-adjointness theorems, an appropriate trace or regularized determinant,
and an independently proved explicit-formula or completed-`L` identity.

Fourier--Mukai and Hecke eigensheaf constructions may organize local or
categorical eigendata; they do not directly identify global `L`-function
zeros with this finite spectrum.
