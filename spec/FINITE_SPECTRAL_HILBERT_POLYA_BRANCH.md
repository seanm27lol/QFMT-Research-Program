# Finite spectral branch and a gated Hilbert--Pólya direction

## Decision boundary

This is a parallel research branch. It does not change the finite
Fourier--Mukai rung decision: Rung 1 remains `RECLASSIFY`, Rung 2 remains
locked, and no later rung is opened.

The branch has seven narrow finite-spectral **Lean-verified** claims:

1. `QFMT-FINEIG-001`: normalized finite Fourier character states are
   nonzero translation eigenstates with the exact positive-exponent
   eigenvalue;
2. `QFMT-FINSPEC-001`: the normalized Fourier unitary diagonalizes cyclic
   convolution; the associated finite continuous operator has explicit
   nonzero character eigenvectors, while a conjugate-symmetric kernel makes
   that operator self-adjoint and gives real Fourier symbols; and
3. `QFMT-FINTRACE-001`: the characteristic polynomial, finite spectral
   determinant, and trace powers factor through those symbols, and the trace
   powers equal cyclic return amplitudes;
4. `QFMT-FINSEW-001`: cyclic convolution is associative and unital, its
   matrix and continuous-operator realizations preserve composition, Fourier
   symbols preserve multiplication, and closing a two-kernel composite has
   exact return and spectral expressions; and
5. `QFMT-WEYLCOCYCLE-001`: the ordered finite Weyl maps satisfy the exact
   projective composition law with cocycle `χ(-bc)`; and
6. `QFMT-WEYLQUANT-001`: the Weyl maps bundle as linear endomorphisms, delta
   phase-space coefficients synthesize their labeled operators, and the
   cocycle-twisted convolution synthesizes to operator composition; and
7. `QFMT-WEYLBASIS-001`: matrix-entry Fourier inversion recovers every
   phase-space coefficient, so Weyl synthesis is injective and surjective,
   gives a complex-linear equivalence and full endomorphism basis, and makes
   the twisted convolution associative and unital.

It now also has a separate independently arithmetic local pilot:

8. `QFMT-CMARITH-001`: for the frozen equation \(y^2=x^3-x\), exact
   good-prime point counts define \(a_p\); unit-scaled presentations preserve
   the count, trace, explicit two-state Weyl coefficients, and synthesized
   companion operator; the companion matrix has characteristic polynomial
   \(X^2-a_pX+p\) and determinant form \(1-a_pT+pT^2\).

These theorems establish a finite, exact model of

```text
arbitrary cyclic kernel
        -> convolution operator
        -> Fourier eigenstates/eigenvalues
        -> determinant and trace identities
        -> finite algebraic sewing and closure.
```

The seven cyclic convolution/Weyl results do **not** establish arithmetic
provenance: their cyclic kernels remain arbitrary functions on `ZMod n`.
Consequently such a kernel can be chosen after seeing any desired finite
spectrum. `QFMT-CMARITH-001` closes that circularity gap only for a distinct
two-state companion operator whose entries are fixed by equation-derived
local point counts. It does not turn the arbitrary cyclic convolution family
into an arithmetic one, and it is not evidence for a zeta-zero operator.

**Speculation:** this finite chain is useful infrastructure for a serious
Hilbert--Pólya search only if it is followed by an independently arithmetic
kernel, a genuine explicit formula, and a controlled infinite-dimensional
limit. The path below makes those gates falsifiable. It is a foreseeable
research direction, not evidence that the final operator exists.

## What the current formalization proves

Fix a nonzero modulus \(n\), a kernel
\(\kappa:\mathbb Z/n\mathbb Z\to\mathbb C\), and

\[
  C_\kappa(x,y)=\kappa(x-y),\qquad
  \widehat\kappa(k)=
    \sum_a\kappa(a)\,\chi(ak).
\]

The project proves the following exact statements.

| Claim | Evidence | Exact boundary |
|---|---|---|
| The Fourier image of a delta state is a nonzero character state and is an eigenstate of every pure translation. | **Lean-verified** (`QFMT-FINEIG-001`) | Finite additive cyclic group only; no Hecke, Frobenius, Fourier--Mukai, or zeta interpretation. |
| The existing normalized Fourier matrix satisfies \(FC_\kappa F^*=\operatorname{diag}(\widehat\kappa)\), and the induced continuous operator has the corresponding nonzero character eigenvectors. If \(\kappa(-a)=\overline{\kappa(a)}\), then that operator is self-adjoint and every \(\widehat\kappa(k)\) is real. | **Lean-verified** (`QFMT-FINSPEC-001`) | Bounded finite-dimensional operator only; no unbounded-domain construction, compatible compact-resolvent limit, or global analytic operator. |
| \(\det(zI-C_\kappa)=\prod_k(z-\widehat\kappa(k))\) and, for every \(m\), \(\operatorname{Tr}(C_\kappa^m)=n\kappa^{*m}(0)=\sum_k\widehat\kappa(k)^m\). | **Lean-verified** (`QFMT-FINTRACE-001`) | An ordinary finite determinant and power-trace identity, not a Fredholm or zeta-regularized determinant and not Weil's explicit formula. |
| Cyclic convolution has the delta kernel as a two-sided unit, is associative, maps to matrix multiplication and continuous-operator composition, and obeys \(\widehat{\kappa*\mu}=\widehat\kappa\,\widehat\mu\); closing the composite gives both \(n(\kappa*\mu)(0)\) and \(\sum_k\widehat\kappa(k)\widehat\mu(k)\). | **Lean-verified** (`QFMT-FINSEW-001`) | Finite algebraic operator sewing only; not CMCM's topological seam pushout, a TQFT state assignment, factorization homology, or geometric excision. |
| Ordered Weyl maps obey \(W_{a,b}W_{c,d}=\chi(-bc)W_{a+c,b+d}\). | **Lean-verified** (`QFMT-WEYLCOCYCLE-001`) | The cocycle sign is frozen; the stronger synthesis result is tracked separately. |
| The Weyl maps bundle as complex-linear endomorphisms; the linear map from `FiniteCharge n → ℂ` coefficients sends a delta at \(q\) to \(W_q\), and sends the cocycle-twisted convolution to endomorphism composition. | **Lean-verified** (`QFMT-WEYLQUANT-001`) | A finite synthesis/multiplicativity theorem; its separate basis upgrade is `QFMT-WEYLBASIS-001`, while algebra equivalence, CMCM state assignment, circuit, and geometric excision remain unproved. |
| Matrix-entry Fourier inversion recovers each phase-space coefficient; Weyl synthesis is bijective, its images form a basis of the full endomorphism space, and the twisted convolution is associative and unital. | **Lean-verified** (`QFMT-WEYLBASIS-001`) | A finite complex-linear equivalence only: no bundled algebra equivalence, star-algebra/positivity result, Hilbert-state encoding of the label set, CMCM state assignment, circuit, or geometric excision. |
| For the selected integral CM equation, exact point counts define the good-prime trace; unit scalings preserve it; the companion matrix has the expected trace, determinant, characteristic polynomial and good local determinant; and its two-state action equals synthesis from four explicit Weyl coefficients. | **Lean-verified** (`QFMT-CMARITH-001`), with a separate **Verified computation** checker for 14 retained good primes | Independently arithmetic finite local pilot only. LMFDB metadata and global normalization are frozen source inputs; there is no cohomological Frobenius/Hecke construction, global Euler product, explicit formula, self-adjoint limit, or zero theorem. |

This is the correct finite analogue of diagonalizing a translation-invariant
operator. It is not yet a finite approximation to a particular global
arithmetic operator.

## Finite state and label-space boundary

The convolution theorems act on the `n`-dimensional cyclic Hilbert state
`FiniteHilbertState n`, whose coordinates are indexed by `ZMod n`.
`FiniteCharge n = ZMod n × ZMod n` instead has `n^2` labels for nonzero `n`;
those pairs index Weyl operators and CMCM's separate diagonal Frobenius
shadow. The project now goes beyond cardinality: matrix-entry coefficient
recovery proves that the Weyl operators are a basis of
`End(FiniteHilbertState n)`, and Weyl synthesis is a complex-linear
equivalence sending twisted convolution to composition. This is not a bundled
algebra equivalence, and it does not identify `FiniteCharge n` with the
Hilbert-state coordinate type. None of this supplies a state assignment on CMCM's
topological gluing carrier. A geometric excision theorem remains a separate,
later obligation.

## Where Fourier--Mukai eigenobjects do and do not connect

Mukai's transform and the \(D\)-module extensions of Laumon and Rothstein
show that a kernel transform on an abelian variety can exchange geometric
objects with objects over a dual parameter space. In abelian settings,
translation or convolution actions can thereby become tensor or multiplication
actions, which is the categorical pattern behind character eigenobjects.
Geometric Langlands promotes a related pattern to Hecke eigensheaves.

**Speculation:** this is a valuable design principle for the categorical side
of QFMT: define the action first, transport it through an actual kernel
equivalence, and prove an eigenobject equation. Decategorification by a
function--sheaf or trace construction could then yield numerical eigenvalue
data in arithmetic settings where such a construction is available.

There is no valid direct inference

```text
Fourier--Mukai equivalence
  -> Hecke eigensheaf
  -> eigenvalue of a self-adjoint Hilbert-space operator
  -> nontrivial zero of an L-function.
```

The arrows have different types. A Hecke eigensheaf is a categorical
eigenobject whose eigenvalue is typically a local system or Langlands
parameter. A Hilbert--Pólya eigenvalue would be a real spectral number for an
operator on a Hilbert space. A nontrivial zeta zero is a point in the complex
plane. Relating them requires independent function--sheaf/Frobenius traces,
analytic Hilbert-space completion, and a global trace or determinant theorem.
The present project constructs none of those bridges.

## The most credible next arithmetic testbed

The current additive cyclic group should not be forced to carry all the
arithmetic. The next mathematically natural extension is convolution on an
arbitrary finite abelian group, followed by a selected arithmetic group such
as a ray class group or a finite quotient carrying genuine Hecke data.
Characters then diagonalize convolution for a reason fixed before any
spectrum is inspected.

Two compatible lanes are worth keeping distinct.

### Lane A: the Riemann-zeta benchmark

**Speculation:** define finite operators from prime-power data, with weights
derived from the von Mangoldt coefficients and a frozen test function. The
operator must be defined without loading a table of zeta zeros. Its trace side
must reproduce a rigorously truncated prime sum together with the
archimedean and pole terms required by the explicit formula.

This lane has the cleanest final Hilbert--Pólya statement, but the hardest
geometric provenance: there is no known number-field cohomology with a
Frobenius operator playing the role available over finite fields.

### Lane B: the selected elliptic equation as an arithmetic benchmark

The repository selected \(y^2=x^3-x\) for a complex geometric benchmark.
The separate source card now freezes its integral model, good/bad-place and
normalization conventions, and database-backed metadata before operator
construction.

The first local pilot is complete as `QFMT-CMARITH-001`: point counts supply
independently computed \(a_p\), unit scalings give a presentation-invariance
theorem, and the companion matrix and its two-state Weyl synthesis have exact
good-local identities. This does not build the completed motivic
\(L\)-function or place the operator in the self-adjoint/convolution pipeline.
It proves no Riemann hypothesis, but it is a falsifiable test that local
operator entries come from arithmetic rather than a fitted spectrum.

The function-field model is the control case: Grothendieck--Lefschetz traces
and Deligne's purity theorem show that cohomology and Frobenius really can
turn point counts into determinant and spectral statements. That success is
an architectural model, not a theorem transferring the construction to
number fields.

## Gated path from the finite branch to a Hilbert--Pólya target

The order of these gates is part of the scientific claim. Passing a later
numerical check cannot repair a failed earlier provenance gate.

### HP-0 -- finite spectral algebra

**Status: Lean-verified.** The seven claims in this document supply exact
eigenstate, diagonalization, finite continuous-operator eigenvectors,
self-adjointness under the kernel symmetry, Hermitian-reality, determinant,
trace-power, algebraic sewing/closure, projective Weyl-cocycle, finite
twisted-convolution synthesis, coefficient-recovery, and Weyl-basis
identities for the finite cyclic model.

**Exit test:** focused/full builds, axiom audit, semantic review of the sign
and adjoint conventions, and explicit boundary tests for small moduli.

### HP-1 -- independently arithmetic kernels

**Status: selected-CM finite local pilot Lean-verified; general gate open.**
`QFMT-CMARITH-001` selects and freezes its curve before defining the operator,
derives every companion/Weyl coefficient from exact point counts, proves
unit-scaling presentation invariance, and forbids zero-ordinate or fitted
spectrum keys in its independent checker. The broader gate still requires an
arithmetic convolution family, such as one from zeta von Mangoldt data or a
ray-class/Dirichlet family, on the finite abelian group appropriate to that
source.

**Required artifact:** a deterministic certificate or Lean theorem showing
that every matrix coefficient is computed from the frozen arithmetic input.
No zero ordinate, precomputed target eigenvalue, or optimization against a
zero table may enter the definition.

**Falsifier:** two arithmetically equivalent presentations yield incompatible
kernels, the construction depends on a choice with no invariance theorem, or
the recovered local coefficients disagree with an independent checker.

### HP-2 -- local Euler factors from operator data

**Status: good-prime selected-CM pilot Lean-verified; full gate open.** The
ordinary determinant of the equation-derived companion matrix is proved to be
\(1-a_pT+pT^2\) for every selected good prime. The bad prime and completed
normalization are frozen and source-audited, but their analytic/global
assembly is not a Lean theorem. The full gate requires determinant or trace
data for every selected local factor, with bad and archimedean contributions
separately justified.

An ordinary finite determinant can serve here when the local factor is
finite-dimensional. It still cannot be called a global spectral determinant.

**Falsifier:** the determinant has the wrong normalization, functional
equation symmetry, local degree, conductor contribution, or bad-prime factor.

### HP-3 -- a genuine explicit-formula theorem

**Status: Speculation.** Fix a test-function space and prove an equality whose
arithmetic side contains prime-power/local terms and whose spectral side is a
trace or spectral distribution. The archimedean gamma factor, pole/trivial
zeros, signs, and convergence hypotheses must be explicit.

The current identity

\[
 n\kappa^{*m}(0)=\sum_k\widehat\kappa(k)^m
\]

is a useful algebraic template, but it is not this gate: both sides are
rephrasings of the same arbitrary finite kernel. A successful HP-3 theorem
must identify one side independently with arithmetic data and control all
completion terms.

**Falsifier:** equality holds only after fitting eigenvalues to known zeros,
omits a distributional term, or fails under enlargement of the test-function
class.

### HP-4 -- compatible self-adjoint approximants

**Status: Speculation.** Construct Hilbert spaces \(\mathcal H_N\), genuinely
self-adjoint operators \(H_N\), and comparison maps into a fixed Hilbert space
\(\mathcal H\). State a convergence mode appropriate to spectral conclusions,
preferably strong or norm resolvent convergence, and prove tightness or the
compactness property needed to prevent spectral escape.

Finite Hermitian matrices alone do not pass. Every finite Hermitian matrix has
real spectrum; that fact says nothing about convergence to the ordinates of
zeta zeros.

**Falsifier:** spectral pollution, loss of multiplicity, dependence on an
arbitrary cutoff/bucketing choice, absence of a common dense domain, or no
convergent resolvent.

### HP-5 -- global analytic operator and trace ideal

**Status: Speculation.** Construct a densely defined self-adjoint operator
\(H\) with a proved domain and an appropriate discrete-spectrum or scattering
framework. Establish that the test operators used in HP-3 are trace class, or
replace the trace by an explicitly justified regularization.

This is where a finite-dimensional TQFT trace stops being sufficient.
Infinite-dimensional Hilbert spaces are generally not dualizable in the
ordinary rigid category, and the identity is not trace class. CMCM's
Frobenius and ribbon traces can organize finite/categorical shadows, but an
analytic trace ideal, nuclearity theorem, or scattering formalism is a new
mandatory construction.

### HP-6 -- global determinant or complete spectral measure

**Status: Speculation.** Prove one of two noncircular global bridges:

- a regularized determinant identity identifying the completed selected
  \(L\)-function with a determinant of \(H\), up to a fully controlled
  nonvanishing factor; or
- a trace/explicit-formula uniqueness theorem identifying the complete
  spectral measure of \(H\) with the zero distribution, with correct
  multiplicities and no extra or missing spectrum.

The finite theorem `QFMT-FINTRACE-001` supplies only the algebraic shape of
this target. Passing from finite determinants to Fredholm or zeta-regularized
determinants requires new convergence and normalization theorems.

### HP-7 -- Hilbert--Pólya consequence

**Status: Speculation.** Only after HP-1 through HP-6 may the project state a
Hilbert--Pólya theorem: the independently constructed self-adjoint spectrum is
complete for the nontrivial zero ordinates of the selected completed
\(L\)-function. Self-adjointness would then put those ordinates on the real
axis in the normalized \(s=\tfrac12+i\gamma\) coordinate.

This final logical implication is simple; constructing and identifying the
operator is the unsolved content.

## How CMCM can serve as a backbone without being the operator

CMCM contributes exact finite categorical traces, Frobenius closure
calculations, symmetric-monoidal presentation semantics, and a topological
seam-gluing API. These can support three precursor questions:

1. whether the finite matrix trace agrees with the relevant categorical
   trace under a concrete realization functor;
2. whether arithmetic kernels compose by a sewing law whose decategorified
   image is convolution; and
3. whether local trace contributions are compatible with a rigorously typed
   gluing operation.

**Speculation:** proving these comparisons would provide a proof-carrying
local-to-global architecture and could be genuinely useful even if the
Hilbert--Pólya operator does not emerge.

There is currently no theorem identifying prime places with CMCM boundary
circles, arithmetic Euler products with two-dimensional cobordism gluing, or
CMCM's ordinary categorical trace with an analytic trace on a candidate
Hilbert--Pólya space. Those comparisons must be constructed, not inferred
from a shared word such as “trace” or “gluing.”

## No-go and anti-circularity tests

Every proposed operator must pass all of the following before zero data are
used for an out-of-sample comparison.

- **Independent-definition test:** remove all zero tables; the construction
  and its parameters remain well-defined from arithmetic/geometric input.
- **Holdout test:** freeze parameters below a height or outside a set of
  primes, then test unseen data without refitting. This is a diagnostic, not
  proof.
- **Multiplicity test:** the theorem identifies multiplicities, not merely a
  visually similar counting function.
- **Completeness test:** prove no missing and no extra spectrum.
- **Completion test:** include pole, trivial-zero, gamma-factor, conductor,
  and bad-place terms.
- **Limit test:** state and prove a convergence topology strong enough for
  the claimed spectral conclusion.
- **Regularization test:** demonstrate independence from the chosen cutoff or
  record the exact anomaly.
- **Type test:** keep categorical eigenobjects, finite matrix eigenvectors,
  normal Hecke operators, self-adjoint Hamiltonians, and zeros of analytic
  functions distinct until explicit maps relate them.

Failure at one test is useful: it turns a vague analogy into a precise
obstruction and prevents a fitted finite spectrum from being advertised as a
Hilbert--Pólya construction.

## Primary-source map

These sources motivate different edges; none supplies the missing composite
bridge claimed by this branch.

- S. Mukai, [*Duality between \(D(X)\) and \(D(\widehat X)\) with its
  application to Picard sheaves*](https://doi.org/10.1017/S002776300001922X)
  -- the original abelian Fourier--Mukai equivalence.
- G. Laumon, [*Transformation de Fourier
  généralisée*](https://arxiv.org/abs/alg-geom/9603004), and M. Rothstein,
  [*Sheaves with connection on abelian
  varieties*](https://arxiv.org/abs/alg-geom/9602023) -- Fourier transforms
  for \(D\)-modules/connections on abelian varieties.
- A. Weil, [*Sur les « formules explicites » de la théorie des nombres
  premiers*](https://cds.cern.ch/record/471308) -- the zeros/local-terms
  explicit-formula architecture and the role of Fourier analysis.
- P. Deligne, [*La conjecture de Weil II*](https://www.numdam.org/item/PMIHES_1980__52__137_0.pdf)
  -- the function-field purity/cohomology control case; it is not a
  number-field Hilbert--Pólya construction.
- A. Connes, [*Trace formula in noncommutative geometry and the zeros of the
  Riemann zeta function*](https://arxiv.org/abs/math/9811068) -- an adelic
  trace-formula and absorption-spectrum program.
- C. Deninger, [*Number theory and dynamical systems on foliated
  spaces*](https://arxiv.org/abs/math/0204110) -- comparison of explicit
  formulas with dynamical Lefschetz trace formulas.
- M. V. Berry and J. P. Keating, [*The Riemann zeros and eigenvalue
  asymptotics*](https://doi.org/10.1137/S0036144598347497) -- the
  semiclassical \(xp\) and periodic-orbit direction; this is spectral
  motivation, not a constructed zeta operator.
- A. Connes and C. Consani, [*The Scaling
  Hamiltonian*](https://arxiv.org/abs/1910.14368) -- a semi-local
  operator-theoretic framework tied to Weil positivity.
- P. Etingof, E. Frenkel, and D. Kazhdan, [*Hecke operators and analytic
  Langlands correspondence for curves over local
  fields*](https://arxiv.org/abs/2103.01509) and [*A general framework for
  the analytic Langlands correspondence*](https://arxiv.org/abs/2311.03743)
  -- a closer Hilbert-space analogue of Hecke eigenspectra. Their compactness
  and spectral descriptions include conjectural components and do not identify
  the Riemann-zero spectrum.
- E. Bombieri, [*Problems of the Millennium: the Riemann
  Hypothesis*](https://www.claymath.org/wp-content/uploads/2022/05/riemann.pdf)
  -- the authoritative analytic problem statement and baseline against which
  any claimed consequence must be checked.

## Near-term work order

The next useful target is not “approximate the first zeta zeros.” After the
completed selected-CM local pilot, it is:

1. generalize the proved convolution/character theorem from additive
   `ZMod n` to a finite abelian group without duplicating the cyclic proof;
2. extend the selected-CM companion construction across a frozen finite set
   of good and bad places without calling it a self-adjoint operator;
3. construct a genuinely arithmetic convolution/Hecke kernel solely from
   certified coefficients and prove presentation invariance;
4. prove an all-place Euler assembly and then a genuine explicit-formula
   theorem with conductor, gamma, pole, and trivial-zero terms;
5. only then compare an out-of-sample spectral statistic; and
6. in parallel, use CMCM to prove finite categorical-trace versus matrix-trace
   comparison theorems, while keeping the later analytic trace gate separate.

That sequence can produce publishable, falsifiable mathematics well before a
Hilbert--Pólya operator exists. It also supplies a decisive test of the core
idea: whether the Fourier/categorical machinery derives spectral data from
arithmetic provenance, rather than merely repackaging a chosen spectrum.
