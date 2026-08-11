# Selected CM elliptic arithmetic source card

## Frozen arithmetic object

This card freezes the arithmetic input used by `QFMT-CMARITH-001` before any
operator or spectrum is defined.

- Base field: \(\mathbb Q\).
- Integral Weierstrass equation: \(y^2=x^3-x\).
- Weierstrass coefficients: `[0, 0, 0, -1, 0]`.
- LMFDB label: `32.a3`.
- Cremona label: `32a2`.
- Conductor: \(N=32\).
- Minimal discriminant: \(\Delta=64\).
- CM discriminant: \(-4\).
- Bad prime: \(2\), with additive reduction.

For every retained good prime \(p\ne2\), the coefficient is defined by the
point count, not imported as a spectral target:

\[
  a_p=p+1-\#E(\mathbb F_p),\qquad
  L_p(T)^{-1}=1-a_pT+pT^2.
\]

The completed normalization convention frozen for later work is

\[
  \Lambda(E,s)=32^{s/2}(2\pi)^{-s}\Gamma(s)L(E,s).
\]

This normalization is a specification for future global work. The present
claim proves only finite local point-count, presentation-invariance, matrix,
Weyl-synthesis, trace, characteristic-polynomial, and determinant identities.

## Provenance and evidence boundary

Retrieved on **2026-08-11**:

- [LMFDB curve page](https://www.lmfdb.org/EllipticCurve/Q/32/a/3/)
- [LMFDB isogeny-class page](https://www.lmfdb.org/EllipticCurve/Q/32/a/)
- [LMFDB L-function identity page](https://www.lmfdb.org/L/2/2e5/1.1/c1/0/0)
- [LMFDB curve-data API](https://www.lmfdb.org/api/ec_curvedata/?lmfdb_label=32.a3&_format=json)
- [LMFDB isogeny-class API](https://www.lmfdb.org/api/ec_classdata/?conductor=32&_format=json)
- [LMFDB local-data API](https://www.lmfdb.org/api/ec_localdata/?lmfdb_label=32.a3&_format=json)

The immutable field-level archive is
[`lmfdb_provenance.json`](lmfdb_provenance.json), SHA-256
`d72ecbd44cafcb4fe0a023fb9c764a882a4353c3c52305030242959ff2dfd9b1`.
It records the retrieval commands and date, exact canonical API subsets and
their field-level hashes, and the separately observed human-page fields. The
API code `reduction_type=0` is retained verbatim; the curve page itself labels
the \(p=2\) reduction as additive. The isogeny-class page displays the bad
factor at \(2\) as `1` and the first five good factors. The L-function page is
archived only as identity/conductor provenance; it is not cited for the
displayed completed-normalization formula.

The labels, conductor, minimal-model metadata, CM discriminant, and
bad-reduction classification (including the unique local record at \(p=2\))
are **database-backed inputs**, not conclusions of the Lean file. The
good-factor convention and the completed normalization are frozen source-card
conventions consistent with those inputs. The additive-prime local Euler
polynomial `1` is displayed on the human isogeny-class page and frozen here as
the bad-factor convention; it is not returned by the archived API subsets.
None of these formulas is a Lean-derived fact in this release.

Lean independently defines the displayed equation's finite-field point count,
verifies its discriminant and nonsingularity after reduction at every odd
prime, proves generic unit-scaling presentation invariance and the finite
operator identities, and kernel-checks concrete point counts and traces for
\(p=3,5,13\). The offline Python checker independently re-enumerates all 14
retained good-prime records and every unit-scaled presentation using integer
modular arithmetic.

Within `local_data.json`, `derived_checks` is explicitly an output-only
namespace. Its Euler-polynomial coefficients and Weyl numerators are
recomputed by the checker from \(p\) and the enumerated trace; they are not
LMFDB inputs. The fail-closed schema rejects unknown top-level, nested-record,
and derived-output keys.

Neither implementation reads zero ordinates, target eigenvalues, fitted
spectra, or an optimization output. The JSON `good_local_data` list contains
only good primes; the bad prime \(p=2\) is recorded separately. No global Euler
product, analytic continuation, explicit formula, Hilbert--Pólya operator, or
critical-line claim is made.
