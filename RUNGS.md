# QFMT evidence-gated rung ladder

This document turns the research program in `QFMT_Project_Plan.tex` into an
operational sequence of gates. A rung is a scientific maturity level, not a
calendar milestone. Work may begin on later infrastructure in parallel, but no
claim may be promoted to a later rung until every exit criterion of the
preceding rung has been met.

The ladder is deliberately asymmetric: moving upward requires positive
evidence, while one failed semantic gate is enough to stop or reclassify a
claim. A well-specified obstruction or negative theorem is a successful
research result, but it does not silently count as the positive realization
theorem that failed.

## Current position

Rung 0 is a completed `PASS` specification and governance release. Rung 1 has
a recorded `RECLASSIFY` decision: its coefficient-level Weierstrass model,
coordinate algebra, modular reduction, and exact checker are released, while
the geometric Poincaré/Fourier--Mukai/numerical-\(K\) bridge required for a
positive `PASS` remains unconstructed. A new conditional theorem proves that,
once additive coordinate equivalences and an additive transform are supplied,
the two rank--degree generator images determine the full action and all finite
reduction triangles. It constructs none of those geometric inputs. Rung 2 is
therefore still locked, and
Rungs 2 through 10 remain unopened research gates under this dependency
ladder. Existing CMCM formalization is an important dependency and source of
reusable APIs; it does not by itself prove any QFMT realization claim.
A parallel string-theory source-reconstruction branch is now registered in
`spec/STRING_T_DUALITY_BRANCH.md`. It can produce scoped precursor results
without changing the locked status of the finite rung ladder. A separate
categorified-Langlands and quantum-Fourier horizon is registered in
`spec/CATEGORIFIED_LANGLANDS_HORIZON.md`; it likewise creates no bypass around
the geometric Rung-1 gate.
A parallel finite spectral branch is registered in
`spec/FINITE_SPECTRAL_HILBERT_POLYA_BRANCH.md`. It proves exact finite Fourier
eigenstates, cyclic-convolution diagonalization, explicit operator
eigenvectors, finite self-adjointness/Hermitian reality, and finite
determinant/trace formulas as `QFMT-FINEIG-001`,
`QFMT-FINSPEC-001`, and `QFMT-FINTRACE-001`. Its cyclic convolution kernels
remain arbitrary; those results therefore supply neither a zeta-zero result
nor a Hilbert--Pólya operator and create no promotion edge around Rung 1 or
Rung 2.
The branch additionally verifies `QFMT-FINSEW-001`: cyclic convolution is an
associative, unital finite algebraic sewing law whose matrix/operator images
compose and whose closure has the proved return/spectral trace. It also
verifies the exact projective Weyl cocycle as `QFMT-WEYLCOCYCLE-001`. The
linear synthesis map and exact twisted-convolution-to-composition theorem are
verified as `QFMT-WEYLQUANT-001`. Matrix-entry coefficient recovery,
injectivity, surjectivity, the resulting full Weyl basis and complex-linear
synthesis equivalence, and associative/unital twisted convolution are verified
as `QFMT-WEYLBASIS-001`.
The separate `QFMT-CMARITH-001` now supplies an independently arithmetic
finite local pilot: good-prime traces come from exact point counts of the
frozen equation \(y^2=x^3-x\), unit-scaled presentations give the same trace,
four Weyl coefficients, and synthesized two-state companion operator, and the
companion determinant gives the expected good local Euler polynomial. This
does not make the arbitrary cyclic convolution family arithmetic and does not
construct cohomological Frobenius/Hecke data, a global Euler product, explicit
formula, self-adjoint limit, Hilbert--Pólya operator, or zero identification.
The `n`-dimensional cyclic Hilbert state remains distinct from the
`n^2`-element `FiniteCharge n` coefficient-label space; the proved equivalence
is linear, not a bundled algebra equivalence or a physical state encoding.
None of these results supplies a
state assignment on CMCM's geometric carriers, a geometric excision theorem,
or an edge from topological charge-field gluing to operator composition.

An **Abelian QFM Corridor** preview now joins seven Lean-verified results
across those parallel branches: the integral cohomological
Poincaré-kernel formula, the conditional two-generator numerical bridge, an
exact quantum-torus \(S\)-automorphism, exact
algebraically normalized finite DFT/Weyl conjugation, its independently
proved \(1/\sqrt n\)-normalized unitary on the explicit cyclic Hilbert space,
the CMCM finite diagonal Frobenius shadow of the same label rotation, and an
exact sewing equivalence for continuous fields valued in the discrete modular
charge space on CMCM's topological seam pushout. The sewing equivalence is
equivariant for the finite quarter-turn and compatible with
integral-to-modular reduction, including the `ZMod 0` edge case. This is a
useful vertical comparison slice, not a rung promotion. It does not construct
the derived geometric transform, the geometric-to-label comparison, a
circuit or physical implementation, factorization-homology theory, higher
Langlands equivalence, topological defect, state-space TQFT, or smooth bordism
category.
Accordingly Rung 1 remains `RECLASSIFY`, Rung 2 remains locked, and no
existing gate decision changes.

The pinned CMCM geometric branch has also advanced from chosen collars to a
compact pushout in `TopCat` along a common parametrized seam. It proves the
canonical inclusions, exact cross-piece identification criterion, outer
boundary injection, descent and uniqueness, collar-zero agreement, and seam
orientation cancellation. The pinned revision additionally proves that this
compact pushout is Hausdorff and second countable. It does not prove that the
pushout is locally Euclidean with boundary or smoothly compatible across the
seam, so it is not smooth cobordism composition and does not supply the
topological certificate below. `QFMT-CMCMGLUE-001` uses only this ordinary
topological carrier and its universal mapping law to sew discrete charge
fields; it does not close those remaining geometric or higher-categorical
gaps.

A parallel quantum-double algebra prepass now supplies the independently
typed actual-character label space, its additive equivalence with the defined
modular coordinates, fusion/unit/dual laws, the transported signed
quarter-turn, and exact twist and mutual-monodromy results.  It proves the
modulus-two preservation boundary and the all-\(n>2\) nonpreservation
obstruction in Lean, with an independent exact-exponent table checker.  This
completes useful Rung-2 infrastructure without bypassing its missing
prerequisite: the square proved locally begins with the defined coordinate
action, not the geometric \(\overline\Phi_{\mathcal P}\).  The scalar inverse
laws do not construct a categorical braiding or choose braided,
anti-braided, orientation-reversing, or opposite-category semantics.

## Five-certificate release vocabulary

The title **Fully Realized Selected-Case QFMT** is reserved for a single
selected case carrying all five certificates below:

1. **Mathematical/geometric certificate:** the actual geometric
   Fourier--Mukai or selected Langlands transform is constructed, and its
   passage to the retained invariant is proved. The corridor's integral
   exterior calculation is a rigorous invariant model, but does not yet
   supply this certificate.
2. **Quantum algebraic certificate:** the chosen deformation, its
   hypotheses, and its Fourier automorphism are constructed and proved. The
   local twisted Laurent algebra supplies this certificate only for that
   algebraic model, not for a general elliptic double or quantum Langlands
   equivalence.
3. **Operational certificate:** an explicit finite encoding and a
   unitary, isometric, or CPTP process implement the stated transform on the
   declared domain. `FiniteFourierUnitary.lean` now supplies this certificate
   for the narrow positive-exponent Fourier transform on
   `EuclideanSpace ℂ (ZMod n)`: its \(1/\sqrt n\)-normalized matrix is unitary
   and obeys the exact Weyl law. This does not establish the separate
   geometric, quantum-double-label, circuit, physical, or topological
   comparisons required by the full selected-case program.
4. **Topological certificate:** the relevant geometric bordism,
   factorization-homology, or defect gluing theorem is constructed at its
   actual categorical level. An ordinary CMCM Frobenius theory is not this
   higher certificate, and CMCM's geometric source comparison remains open.
5. **Comparison certificate:** checked commuting maps identify the retained
   information across the geometric, quantum-algebraic, operational, and
   topological models. The present finite CMCM theorem compares the exponent
   rotation after forgetting its central phase; it is only a narrow partial
   comparison.

These certificates refine claim language; they do not replace the existing
rung gates or evidence labels.

## Evidence vocabulary

Every material statement in every artifact must carry exactly one of these
labels:

| Label | What licenses the label | What does **not** license the label |
|---|---|---|
| **Lean-verified** | The exact theorem builds with pinned Lean/Mathlib; its statement has been semantically reviewed; its axioms have been audited. | A compilable definition, a theorem with `sorry`, an unintended stronger hypothesis, or an unreviewed autoformalization. |
| **Verified computation** | A deterministic, version-pinned checker accepts a retained input, output, and certificate or reproducible trace. Exact, noiseless, stochastic, and noisy simulations remain in this class when their code, model, seeds, and outputs are reproducible. | A notebook screenshot, floating-point agreement alone, or an opaque solver result. |
| **Experimental** | Frozen predictions and controls predate observations from a physical device or system; raw physical data and uncertainty analysis are retained; the declared analysis supports the claim. | Any simulation, postselected examples, retrospective thresholds, or a single favorable hardware job. |
| **Conjecture** | A precise mathematical or operational target has fixed definitions and hypotheses but no accepted proof or validation. | An analogy, an untyped physical interpretation, or a desired conclusion without a type-correct statement or frozen operational contract. |
| **Speculation** | A motivating interpretation is clearly separated from the verified chain. | Any wording implying a theorem, implemented gate, topological protection, or physical device. |

The label applies to a precise proposition, computation, or experimental
claim—not to an entire file or project. A document can contain statements at
different levels if each is locally labeled.

## Global invariants

These rules apply at every rung.

1. **No semantic substitution.** A derived functor is not a quantum gate. A
   derived pushforward is not a partial trace. Sheaf gluing is not
   measurement. A basis permutation is not automatically a topological
   defect. Digital topological order is not passive material protection.
2. **One canonical formal source.** QFMT may depend on CMCM and other formal
   repositories by pinned commit; it must not maintain drifting copied
   snapshots.
3. **No release admissions.** Formal release targets contain no `sorry`,
   `admit`, `sorryAx`, undocumented custom axiom, `unsafe` escape hatch, or
   `native_decide`.
4. **Statements are reviewed before proofs are celebrated.** Test boundary
   cases, examples, counterexamples, universe assumptions, sign conventions,
   and whether hypotheses trivialize the conclusion.
5. **Every boundary carries provenance.** Record source commit, tool version,
   seed, command, input hash, output hash, certificate, and reviewer status.
6. **External tools search; small trusted checkers decide.** Sage, SAT/SMT,
   PyZX, tensor-network packages, and language models may produce candidates
   and certificates. Their output is not accepted merely because the tool says
   “verified.”
7. **Physical admissibility is explicit.** A proposed process must be proved
   unitary, isometric, or CPTP on a stated finite encoding. “Looks like a
   Fourier transform” is insufficient.
8. **Experiments are registered before execution.** Retain raw counts,
   emitted and transpiled circuits, layouts, seeds, job IDs, calibration
   snapshots, and frozen analysis code.
9. **No skipped gates.** Later results may be explored, but their claims retain
   the evidence status actually earned.
10. **Negative results remain visible.** A failed gate becomes an obstruction,
    counterexample, or scoped precursor; it is never deleted from the claim
    history to make the narrative look linear.
11. **“FiniteCharge” is conditional terminology.** Under Mathlib's convention
    `ZMod 0 ≃ ℤ`, so the project type
    `FiniteCharge 0 = ZMod 0 × ZMod 0` is equivalent to
    \(\mathbb Z^2\) and is not finite. `FiniteCharge 1` is finite but trivial.
    Only \(n\ge2\) is admitted as a nontrivial finite operational benchmark.

## Promotion protocol

For every rung, create a gate record at
`reviews/rung-N-gate.md` before declaring completion. A gate record cannot
contain the hash of the commit that contains that same record. It must instead
identify either (a) the parent/pre-gate commit whose tree was reviewed, or
(b) an independently generated content manifest/tree hash that excludes the
gate record itself and version-control metadata. Adding the gate record in a
follow-up evidence commit is permitted only if no reviewed artifact changes;
otherwise the checks must be rerun against a new reviewed tree.

The gate record must contain:

- the reviewed parent/pre-gate commit or noncircular reviewed-tree hash;
- a checklist of the rung’s artifacts and exit criteria;
- the commands run and their complete outcomes;
- hashes of certificates, datasets, and generated artifacts;
- the headline claims and their evidence labels;
- axiom output for headline Lean theorems;
- semantic-review findings, including unresolved objections;
- the no-go tests attempted;
- an **automated structural result** of `PASS` or `FAIL`;
- a separate **independent review decision** of `PASS`, `RECLASSIFY`,
  `STOP`, or `PENDING`;
- named review roles and dates, without implying external sign-off that has
  not actually occurred.

An automated checker may emit only the structural result; it cannot issue the
independent review decision. Only an independent-review `PASS` opens the next
rung. `RECLASSIFY` records a narrower result and repeats the same gate with
corrected claims. `STOP` freezes the positive branch until the blocking
mathematics or evidence changes. `PENDING` means that builds may be green but
the rung is not complete.

The command blocks below are minimum validation contracts. If a referenced
checker or Make target has not yet been implemented, that is a failing gate,
not permission to omit the command. Exact tool invocations may be updated only
through a reviewed change to `TOOLCHAIN.md` and this file.

## Dependency spine

```text
Rung 0: typed specification and governance
   ↓
Rung 1: exact numerical Fourier–Mukai charge shadow
   ↓
Rung 2: finite D(Z/nZ) label comparison and admissibility
   ↓
Rung 3: explicit encoding plus operational/defect realization
   ↓
Rung 4: proof-carrying diagram and circuit compiler
   ↓
Rung 5: registered simulation
   ↓
Rung 6: registered hardware test
   ↓
Rung 7: generalized defect families
   ↓
Rung 8: derived/condensed approximation or obstruction
   ↓
Rung 9: selected-case HMS realization functor
   ↓
Rung 10: realization classification and D-brane frontier
```

The parallel string-theory/CMCM branch has a different evidentiary role:

```text
ST-0: primary-source and convention audit
   ├──> ST-1: integral cohomological Poincaré-kernel calculation
   │             └──> convention/comparison input for Rung 1
   │                  (not a proof of the derived theorem)
   └──> ST-2: selected sigma-model defect and RR-field transform
                 └──> selected input for Rung 9

pinned CMCM source ──> ST-3: proposed defect-decorated bordism interface
```

This branch may proceed while Rung 1 remains `RECLASSIFY`, because source
reconstruction and a cohomological precursor are useful independent results.
It has no promotion edge to Rungs 2 or 3. In particular, a worldsheet
T-duality defect is not automatically a \(2+1\)-dimensional anyon wall, and
neither is automatically a finite unitary, isometry, or CPTP process.

The parallel finite spectral branch has a separate, non-promoting dependency
spine:

```text
QFMT-FINQFT-001
   ├──> QFMT-FINEIG-001: exact finite translation eigenstates
   └──> QFMT-FINSPEC-001: cyclic convolution spectrum/Hermitian reality
              └──> QFMT-FINTRACE-001: finite determinant and trace formula
                         - -> independently arithmetic kernel
                         - -> Euler-factor and explicit-formula theorems
                         - -> controlled self-adjoint analytic limit

QFMT-WEYLBASIS-001
   └──> QFMT-CMARITH-001: equation-derived local companion/Weyl operator
              - -> all-place Euler assembly and explicit formula
              - -> controlled self-adjoint analytic limit
```

The dashed steps are research gates, not established arrows. In particular,
the power-trace identity for an arbitrary finite kernel is not Weil's explicit
formula. The selected-CM companion is independently arithmetic but generally
not Hermitian and is only a good-local two-state operator. A finite Hermitian
matrix is not an analytic Hilbert--Pólya operator, and Fourier--Mukai or Hecke
eigenobjects do not by themselves identify zeta zeros.

Rungs 5 and 6 test a finite operational instance; they cannot prove the
general realization functor sought in Rungs 9–10.

---

## Rung 0 — Freeze the mathematical and physical contract

**Evidence level sought:** a frozen specification plus one deliberately
narrow Lean-verified scaffold, `QFMT-SCAFFOLD-001`. No geometric
Fourier--Mukai, finite-descent, anyon, compiler, or physical claim is promoted
at this rung.

### Objective

Choose one falsifiable elliptic-curve benchmark and make every arrow in the
proposed chain type-correct before implementing it. Freeze what is being
encoded, what information is discarded, what physical process would count as
a realization, and which observations could refute the claim.

### Prerequisites

- `AGENTS.md` and `QFMT_Project_Plan.tex` are the governing sources.
- The CMCM dependency is identified by repository URL and exact commit.
- The program lead chooses the benchmark; an automated proof service does not
  choose the research question or physical semantics.

### Exact artifacts

- `QFMT-SPEC.md`
  - the selected elliptic curve \(E\), its dual, and the Poincaré kernel;
  - the exact source category or numerical quotient used;
  - the ordered rank–degree/charge convention and sign/shift convention;
  - a primary modulus \(n_0\ge 2\);
  - if \(n_0=2\), sign-sensitive integral reference cases and an explicit
    statement that reduction modulo \(2\) cannot recover the sign; larger
    moduli may be used as algebraic obstruction diagnostics, while any
    categorical interpretation requires its own separately typed
    orientation/coherence review;
  - definitions of the finite source labels, target labels, encodings, and
    proposed process;
  - a typed statement of the finite comparison square;
  - operational observables and falsification conditions;
  - explicit nonclaims.
- `spec/CLAIM_LEDGER.md`, with a stable claim ID, exact proposition, evidence
  label, dependencies, status, and supporting artifact for every material
  claim.
- `spec/GLOSSARY.md`, separating similar but nonidentical terms such as kernel,
  transform, charge shadow, anyon-label action, wall, gate, channel, and
  realization.
- `spec/TYPE_DIAGRAM.md`, giving the domain and codomain of every arrow and
  marking each unconstructed arrow as **Conjecture** only when its contract is
  precise and frozen, and otherwise as **Speculation**.
- `spec/THEOREM_DEPENDENCIES.md`, listing theorem-sized obligations in
  dependency order and mapping them to planned Lean modules.
- `TOOLCHAIN.md`, pinning Lean, Mathlib, Python, exact-computation libraries,
  PyZX, circuit tooling, TeX, CMCM, and future experimental dependencies.
- `formal/QFMT/Specification.lean`, containing the coordinate types, the
  defined formula \((r,d)\mapsto(d,-r)\), coordinatewise `ZMod n` reduction,
  and only the arithmetic compatibility theorem
  `QFMT.reduceCharge_numericalPoincareAction`.
- `formal/QFMT/AxiomAudit.lean`, reproducing the headline theorem's exact
  kernel-dependency report.
- `formal/QFMT.lean`, `formal/lean-toolchain`, `formal/lakefile.toml`, and
  `formal/lake-manifest.json`, fixing the canonical package and its exact
  Lean/Mathlib dependencies.
- `scripts/validate_rung0.py`, a deterministic structural checker. Its
  structural `PASS` is not an independent semantic-review decision or a new
  scientific evidence claim.
- `spec/SOURCES.md` and `spec/REVIEW_PROTOCOL.md` may be used for detailed
  source provenance and review roles; they supplement rather than replace the
  required contract above.
- `reviews/rung-0-gate.md`.

### Theorem, computation, and experiment targets

- **Lean-verified:** `QFMT-SCAFFOLD-001` states only that, for the coordinate
  structures and maps defined in `formal/QFMT/Specification.lean`,
  coordinatewise reduction modulo every `n` commutes with the defined formula
  \((r,d)\mapsto(d,-r)\). Its checked theorem is
  `QFMT.reduceCharge_numericalPoincareAction`, with recorded axioms
  `[propext, Quot.sound]`. At `n = 0`, this is an arithmetic theorem into
  `FiniteCharge 0 ≃ ℤ²`, not a theorem about a finite system.
- **Conjecture targets:** record exact future theorem signatures for:
  1. the numerical Poincaré action;
  2. its reduction modulo \(n\);
  3. the finite-label comparison;
  4. the finite commuting square.
- **Speculation contracts:** record typed inventories, alternatives, falsifiers,
  and upgrade gates for unitary/isometric/CPTP admissibility and defect
  interpretation. Do not call these theorem signatures until one exact source,
  target, process or wall object, and proposition have been frozen.
- **Verified computation:** `QFMT-TOOL-001` records only the deterministic
  reproducibility audit. No mathematical benchmark computation is promoted at
  Rung 0. Freeze at least three hand-checkable reference vectors, including
  zero and a sign-sensitive vector, with expected results derived from the
  frozen convention; a truth table written in the specification is not yet a
  checked computation.
- **Future experimental target:** identify observables, null/negative
  controls, primary
  endpoint, uncertainty method, and a decision rule. These remain proposed,
  not experimental evidence, until registered physical-device data exist.

### Validation commands

```bash
ROOT="$(git rev-parse --show-toplevel)"
(
  set -euo pipefail
  cd "$ROOT"
  test -s QFMT-SPEC.md
  test -s spec/CLAIM_LEDGER.md
  test -s spec/GLOSSARY.md
  test -s spec/TYPE_DIAGRAM.md
  test -s spec/THEOREM_DEPENDENCIES.md
  test -s TOOLCHAIN.md
  test -s formal/QFMT/Specification.lean
  test -s reviews/rung-0-gate.md
  make rung0
  uv run python scripts/validate_rung0.py
  (cd formal && lake env lean QFMT/Specification.lean)
  AXIOMS="$(cd formal && lake env lean QFMT/AxiomAudit.lean)"
  printf '%s\n' "$AXIOMS"
  test "$AXIOMS" = \
    "'QFMT.reduceCharge_numericalPoincareAction' depends on axioms: [propext, Quot.sound]"
  pdftotext QFMT_Project_Plan.pdf - | rg -F "Quantum Fourier"
  pdftotext QFMT_Project_Plan.pdf - | rg -F "Milestone Roadmap"
  git diff --check
)
```

The gate review must also manually follow every arrow in
`spec/TYPE_DIAGRAM.md` and confirm that its displayed source and target agree
with the definitions in `QFMT-SPEC.md`.

### Exit criteria

- One benchmark and one primary modulus are frozen.
- `QFMT-SCAFFOLD-001` builds directly and in the full package with no
  admissions; its recorded axiom output is reproduced.
- Semantic review confirms that `QFMT-SCAFFOLD-001` is coordinate arithmetic
  only and does not establish the conjectural geometric action.
- Every arrow is typed; unknown constructions are visibly marked
  `Conjecture` or `Speculation`.
- The finite quotient and its information loss are explicit.
- The comparison square is a precise proposition, not a picture alone.
- Each physical claim names an observable and a falsification condition.
- Tool and dependency revisions are pinned.
- The claim ledger contains no unlabeled material claim.
- The automated structural result is `PASS`, and the separate internal
  semantic-review decision is `PASS`. External algebraic-geometry/HMS,
  TQFT/anyon, formalization, and quantum-code review remains an explicit gate
  when appropriately qualified reviewers are actually engaged; no sign-off is
  implied by creating a reviewer list.

### Explicit nonclaims

- No geometric Fourier–Mukai action has yet been formally proved; the
  coordinate scaffold does not supply that provenance.
- No derived category has been encoded into a quantum device.
- No topological defect, quantum gate, channel, circuit, or experiment exists.
- No relation to D-brane hardware, Langlands, IUT, or quantum advantage is
  established.

### Rollback and no-go conditions

- If the proposed comparison square cannot be typed without conflating a
  derived object, charge class, anyon label, and Hilbert-space state, stop and
  split it into separate maps.
- If no finite invariant preserves the structure required by the target,
  record an obstruction and redesign the benchmark.
- If different sources use incompatible signs or shifts, do not average them;
  freeze one convention and state comparison isomorphisms explicitly.
- If an observable cannot distinguish the proposed QFMT realization from an
  ordinary finite Fourier transform or generic label permutation, add a
  discriminating control before advancing.

### Optional Aristotle tasks

No open-ended Aristotle task is appropriate. After human semantic review,
Aristotle may check a minimal Lean file containing only the frozen type
signatures and trivial well-formedness examples. It must not choose the
benchmark, repair an ill-typed physical analogy by changing the statement, or
turn a conjectural arrow into an assumed field.

---

## Rung 1 — Verify the finite numerical Fourier–Mukai shadow

**Recorded decision (2026-07-25): `RECLASSIFY`.** The unconditional
coefficient-level Weierstrass model, integral and modular coordinate algebra,
reduction laws, examples, and independent exact checker are complete and
released. The pinned Mathlib audit found no normalized Poincaré-bundle,
Fourier--Mukai, or numerical-\(K\) bridge from which to prove
`QFMT-FM-001`. That claim and the geometric `QFMT-FIN-001` therefore remain
Conjecture, the algebraic work is a precursor rather than a positive Rung-1
PASS, and Rung 2 remains locked. See
`spec/RUNG1_GEOMETRY_AUDIT.md` and `reviews/rung-1-gate.md`.

**Evidence level sought:** Lean-verified exact coordinate algebra, supported
by an independent verified computation. The geometric claim
`QFMT-FM-001` becomes Lean-verified only if the selected curve, numerical
\(K\)-group map, Poincaré kernel/transform, and induced action are actually
constructed in the formal development; a theorem conditional on an imported
premise does not earn that status.

### Objective

Establish the action induced by the selected Poincaré Fourier–Mukai transform
on the frozen numerical charge lattice, then prove exactly what its reduction
modulo \(n\) preserves. Keep the geometric provenance theorem separate from
the elementary theorem that a chosen \(2\times2\) matrix has certain algebraic
properties.

### Prerequisites

- Rung 0 is `PASS`.
- A geometry reviewer has checked the kernel, rank–degree ordering, shift, and
  sign convention against primary sources.
- The formal package and CMCM/Mathlib revisions are pinned.

### Positive-`PASS` target artifacts

The list below is the full positive-exit contract. The released
`RECLASSIFY` precursor intentionally implements only the coordinate portion;
an existing filename does not imply that every target assigned to that file
has been constructed.

- `formal/QFMT/EllipticGeometry.lean`: the selected curve, numerical
  \(K\)-group coordinates, normalized kernel/transform, and the actual
  geometric-to-numerical theorem. A version containing the desired action as
  a hypothesis is only a conditional model.
- `formal/QFMT/EllipticCharge.lean`: charge lattice, selected matrix/action,
  inverse, composition, and reduction modulo \(n\).
- `formal/QFMT/ConditionalNumericalBridge.lean`: conditional transport from
  supplied source/target coordinate equivalences and a supplied additive
  transform; the two generator-image hypotheses determine the complete
  coordinate action and finite triangles. This is
  `QFMT-NUMBRIDGE-001`, not a construction of `QFMT-NUM-001` or
  `QFMT-FM-001`.
- `formal/QFMT/EllipticFiniteDescent.lean`: descent of the separately proved
  geometric numerical action to the mod-2 quotient.
- `formal/QFMT/EllipticKernelNumerics.lean`: identity, convolution order, and
  inverse-transform statements at the numerical boundary.
- `formal/QFMT/EllipticChargeExamples.lean`: small executable examples and
  edge cases.
- `models/elliptic/reference.py`: exact-integer/modular reference
  implementation, with no floating-point arithmetic.
- `models/elliptic/reference_vectors.json`: frozen inputs and expected outputs.
- `models/elliptic/CHECKS.md`: checker trust boundary and reproduction command.
- `formal/AXIOM_AUDIT.md`: literal `#print axioms` output for headline
  theorems.
- `reviews/rung-1-gate.md`.

The released precursor has narrower contents:

- `EllipticGeometry.lean` contains the coefficient-level complex
  Weierstrass model, discriminant, and ellipticity proof, but no scheme,
  numerical \(K\)-group, Poincaré bundle, or transform.
- `EllipticFiniteDescent.lean` proves descent of the explicitly defined
  coordinate automorphism, not of a separately constructed geometric action.
- `EllipticKernelNumerics.lean` proves matrix inverse, order, and pairing
  identities, not kernel convolution or a reverse-transform theorem.
- The charge, example, checker, axiom-audit, source-audit, and gate artifacts
  implement and verify the remaining algebraic release described above.

### Theorem, computation, and experiment targets

- **Lean-verified coordinate algebra:**
  - inverse and composition laws for the explicitly defined candidate matrix;
  - determinant and order statements actually implied by that convention;
  - preservation (or precise failure) of the selected bilinear/symplectic
    form;
  - algebraic `ZMod n` behavior for every API value of \(n\), including the
    facts that `FiniteCharge 0 ≃ ℤ²` is infinite and `FiniteCharge 1` is
    trivial; only \(n\ge2\) receives nontrivial finite operational semantics;
  - compatibility of integral action with reduction.
- **Lean-verified geometric target, required for an unconditional positive
  `QFMT-FM-001`:** the constructed selected Poincaré transform induces the
  matrix/action stated in `QFMT-SPEC.md`, followed by the separately
  constructed finite-descent theorem. A Lean theorem of the form “assuming
  the transform acts by this matrix, it acts by this matrix,” or a theorem
  about a defined coordinate map, verifies only the conditional/algebraic
  statement. It leaves `QFMT-FM-001` and `QFMT-FIN-001` Conjecture.
- **Lean-verified conditional bridge:** after the actual coordinate
  equivalences and transform are provided as inputs, the two sign-anchor
  generator images suffice to derive the complete integral and finite
  commuting triangles. This is reusable proof compression, but the
  hypotheses remain a semantic boundary and do not promote the geometric
  claims.
- **Verified computation:** exact agreement between Lean examples and the
  independent reference implementation for exhaustive small moduli and frozen
  sign-sensitive vectors. Computation of the chosen matrix cannot by itself
  establish that the geometric transform induces it.
- **Experimental:** none.

The familiar matrix \((r,d)\mapsto(d,-r)\) is a candidate convention, not a
fact to bake into a proof before the source and shift conventions are audited.

### Validation commands

```bash
ROOT="$(git rev-parse --show-toplevel)"
(
  set -euo pipefail
  cd "$ROOT"
  (cd formal && lake build)
  (cd formal && lake env lean QFMT/EllipticGeometry.lean)
  (cd formal && lake env lean QFMT/EllipticCharge.lean)
  (cd formal && lake env lean QFMT/EllipticFiniteDescent.lean)
  (cd formal && lake env lean QFMT/EllipticKernelNumerics.lean)
  (cd formal && lake env lean QFMT/EllipticChargeExamples.lean)
  uv run python models/elliptic/reference.py --check models/elliptic/reference_vectors.json
  uv run python -m pytest models/elliptic/tests
  if rg -n --glob '*.lean' \
      '\bsorry\b|\badmit\b|sorryAx|native_decide|^\s*axiom\b|^\s*unsafe\b' formal; then
    exit 1
  fi
  git diff --check
)
```

### Exit criteria

- Headline algebra and geometry theorems build without admissions or
  undocumented axioms.
- Axiom output is retained and semantically acceptable.
- Integral and modular reference cases agree exactly.
- Zero, primary-modulus, sign-sensitive integral, and inverse/composition
  cases are covered.
- A human reviewer confirms that the unconditional Lean theorem constructs
  and states the intended geometric numerical action, not merely an arbitrary
  matrix identity or a conclusion conditional on the action as a premise.
- If the formal package proves only conditional matrix algebra while the
  geometric result is supported by external literature or source review, the
  local algebra may be released as Lean-verified but the rung decision is
  `RECLASSIFY`, not positive `PASS`; `QFMT-FM-001` remains Conjecture and the
  QFMT comparison branch does not advance.

### Explicit nonclaims

- This is an action on a numerical quotient such as rank–degree data, not a
  formalization of \(D^b\!\operatorname{Coh}(E)\).
- Equality on charge classes is not equality of Fourier–Mukai functors.
- A finite symplectic matrix is not yet an anyon wall or a quantum gate.

### Rollback and no-go conditions

- If the primary source gives a different matrix because of ordering, dual,
  or shift conventions, change the specification and reference vectors before
  changing the proof.
- If reduction destroys the structure needed later, narrow the target or
  publish the obstruction; do not claim preservation.
- If exact and Lean computations disagree, freeze promotion until an
  independently reviewed convention resolves the discrepancy.
- If Mathlib lacks the geometry/derived-category infrastructure needed for an
  unconditional construction, keep the conditional algebra as a precursor;
  do not replace the missing bridge by an axiom, assumed structure field, or
  misleading theorem name.

### Optional Aristotle tasks

After definitions and theorem statements are frozen, bounded tasks include
matrix inverse/order lemmas, modular reduction compatibility, and preservation
of a fixed bilinear form. Require the returned diff, prompt, tool version, full
build, axiom audit, examples, and semantic review.

---

## Parallel branch ST — Reconstruct T-duality kernels and defects

**Role:** a source-reconstruction and string-theory branch. It does not
complete Rung 1, unlock Rung 2, or establish a finite quantum operation.

**Evidence level sought:** precisely typed repository-local Conjectures,
Lean-verified invariant calculations where practical, and independently
checked symbolic computations. Primary literature supplies provenance, not a
local evidence upgrade.

The complete contract is
[`spec/STRING_T_DUALITY_BRANCH.md`](spec/STRING_T_DUALITY_BRANCH.md).

### Objective

Build on Leung--Yau--Zaslow and Gevorgyan--Sarkissian through four separated
tasks:

1. audit the exact dual-torus, sigma-model, curvature, orientation, grading,
   and regularity conventions;
2. derive the selected matrix from an integral exterior-algebra
   Poincaré-kernel calculation;
3. reconstruct one selected worldsheet T-duality defect and its precisely
   typed RR-field pull--kernel--push action; and
4. specify, without assuming, a defect-decorated extension of the pinned CMCM
   cobordism source.

The completed invariant-model theorem `QFMT-COHFM-001` uses

\[
K_F=(1+e_1\wedge\widehat e_1)
    (1+e_2\wedge\widehat e_2)
\]

and source-fiber coefficient extraction to prove

\[
T_F(r+d\omega)=d-r\widehat\omega.
\]

This derives the current coordinate matrix from a cohomological kernel inside
the frozen integral exterior model. It does not construct the algebraic
Poincaré bundle, derived transform,
Chern-character/GRR comparison, or numerical \(K\)-group.

### Exact artifacts

- `spec/STRING_T_DUALITY_BRANCH.md`.
- `spec/STRING_T_DUALITY_SOURCE_AUDIT.md`, planned.
- `formal/QFMT/PoincareCohomology.lean`, containing determinant-minor
  coefficient extraction, fiber integration, the two basis images, and the
  signed linear formula.
- exact basis/sign reference calculations under
  `models/string_t_duality/`, when implemented.
- a later `reviews/string-t-duality-branch-gate.md`.
- CMCM integration only through an exact pinned dependency; no copied Lean
  source.

### Exit criteria

- The Poincaré-curvature basis, normal order, orientations, projection order,
  and signs are independently reviewed.
- Any cohomological theorem states its invariant-level scope and does not
  claim a derived-category construction.
- “Topological defect” is typed and proved only in the selected
  two-dimensional sigma-model sense.
- The RR transform has exact source, target, twist, grading, integration, and
  normalization conventions.
- The Gevorgyan--Sarkissian RR differential-form result is not promoted into
  the K-theoretic/derived lift that the source itself leaves for future work.
- Any CMCM comparison defines the required phase-region, line-defect, and
  junction decorations instead of treating existing `TQFT2d` packaging as if
  it already contained them.

### Explicit nonclaims

- No finite-dimensional Hilbert-space encoding, QFT gate, unitary, isometry,
  or CPTP map follows.
- A sigma-model worldsheet defect is not a gapped anyon-permuting wall.
- RR polyforms and cohomology classes are not qubit states.
- The cohomological calculation does not unlock Rung 2 or upgrade
  `QFMT-FM-001`.
- Existing CMCM diagonal Frobenius evaluations do not construct the
  conventional \(D(\mathbb Z_n)\) phase or the selected T-duality defect.

### Rollback and no-go conditions

- If a sign, orientation, degree, or twist convention cannot be reconciled,
  freeze promotion and record the mismatch.
- If a source theorem requires hypotheses absent from the selected benchmark,
  narrow the target rather than importing the conclusion.
- If Mathlib's exterior-algebra API is inadequate, a small project-local
  finite exterior model must prove its antisymmetry and basis laws and must be
  labeled as an invariant model.
- If a CMCM source extension cannot represent decorated defect lines and
  gluing, keep the relationship as `QFMT-CMCMDEF-001` Speculation.

### Optional Aristotle tasks

After the exterior basis and coefficient-map definitions are frozen,
appropriate bounded tasks are the kernel expansion, the transforms of
\(1\) and \(\omega\), linearity, and equality with the existing coordinate
action. Aristotle must not assume the Poincaré sign, GRR theorem, worldsheet
defect, or CMCM realization as a structure field.

---

## Parallel branch LG — Categorified Langlands and quantum Fourier

**Role:** a literature-audited higher-categorical research fork. It does not
complete Rung 1, unlock Rung 2, or identify an algebraic quantum Fourier
automorphism with a quantum-computing QFT.

**Evidence level sought:** first precisely typed **Conjectures**, then
Lean-verified algebraic shadows or independently verified computations where
the selected model is finite enough. The full higher-categorical theory is
not presently a Lean target.

The complete scope and source audit is
[`spec/CATEGORIFIED_LANGLANDS_HORIZON.md`](spec/CATEGORIFIED_LANGLANDS_HORIZON.md).

### LG-0 — source and type audit

Freeze which construction is meant:

- the quasicoherent character-stack factorization theory;
- the nilpotent-support Betti spectral category;
- character field theory;
- twisted-\(D\)-algebra Fourier duality;
- the elliptic-double quantum Fourier automorphism; or
- the quantum Betti functor and 2-Fourier--Mukai compatibility.

Record exact source statements, hypotheses, dimensions, categorical levels,
level conventions, and whether each conclusion is proved, constructed,
conjectured, or expected.

### LG-1 — abelian elliptic specialization

Compare the selected elliptic Poincaré transform and
`QFMT-COHFM-001` with one exact Polishchuk--Rothstein
twisted-\(D\)-algebra specialization. Freeze the polarization, twisting
class, sign, inverse, and any scalar level coordinate. Do not promote the
abelian example into general nonabelian quantum geometric Langlands.

### LG-2 — quantum-torus or elliptic-double \(S\)-automorphism

The first local algebraic model is now frozen in
`formal/QFMT/QuantumTorus.lean`: finitely supported functions on
\(\mathbb Z^2\) carry the cocycle-twisted multiplication
\(e_{(a,b)}e_{(c,d)}=q^{-bc}e_{(a+c,b+d)}\), and the phase-corrected
quarter-turn
\(e_{(a,b)}\mapsto q^{ab}e_{(b,-a)}\) is an algebra automorphism of order
dividing four. This earns the narrow `QFMT-QTORUS-ALG-001` result.

The broader `QFMT-QTORUS-001` remains **Speculation**: no theorem yet
identifies the local algebra with a selected Brochier--Jordan elliptic double,
extracts the required invariant from factorization homology, or proves a
quantum geometric Langlands comparison.

The same exponent rotation reduces to the finite charge action and relabels
CMCM's finite diagonal Frobenius datum in
`formal/QFMT/FiniteFrobeniusShadow.lean`. That ordinary algebraic TQFT shadow
forgets the coefficient phase; it is not factorization homology and does not
upgrade `QFMT-CATDEC-001`.

The separate `formal/QFMT/TopologicalChargeGluing.lean` now proves
`QFMT-CMCMGLUE-001`: continuous discrete modular-charge fields on CMCM's
compact Hausdorff second-countable seam pushout are exactly seam-compatible
fields on the pieces, and this restriction/gluing equivalence commutes with
the finite quarter-turn and integral reduction. This is ordinary topological
sewing only. It does not supply the categorified theory, smooth source,
factorization-homology gluing, defect data, or invariant-extraction functor
required by LG-3.

Separately, `formal/QFMT/FiniteFourier.lean` realizes the same modular
rotation on finite Weyl operators:

\[
F(U_aV_b)F^{-1}=\chi(ab)U_bV_{-a}.
\]

It checks the \(n=2\) and sign-sensitive \(n=3\) benchmarks and proves that a
coefficient \(c\) with \(2c=-1\) exists for odd moduli and cannot exist for
even moduli. The chosen inverse DFT is normalized algebraically.

`formal/QFMT/FiniteFourierUnitary.lean` then changes to the explicit finite
Hilbert space `EuclideanSpace ℂ (ZMod n)`, normalizes the same
positive-exponent matrix by \(1/\sqrt n\), proves that matrix unitary, bundles
it as a linear isometry equivalence, proves norm and inner-product
preservation, and transports the exact phased Weyl conjugation law. This is a
narrow finite-model operational certificate. It is not a circuit, hardware
implementation, selected \(D(\mathbb Z_2)\) label comparison, topological
defect, or geometric Fourier--Mukai realization.

### LG-3 — CMCM-compatible ordinary shadow

Choose a categorified theory \(Z\), a named one-categorical sector
\(\mathcal B_Z\) obtained by a codimension/hom-category truncation or
dimensional reduction, its induced ordinary functor \(Z_1\), a
symmetric-monoidal shadow \(\mathrm{Sh}\), and a source comparison \(i\).
Package the extracted pair-of-pants and cap data as a commutative Frobenius
datum \(A_{\mathrm{Sh}}\), then target the monoidal natural isomorphism

\[
i\mathbin{\gg}Z_1\mathbin{\gg}\mathrm{Sh}
\cong
A_{\mathrm{Sh}}.\mathrm{toCob2SymmetricFunctor}.
\]

CMCM's universal property can classify the ordinary right-hand side after
these inputs exist. It does not construct the categorified theory,
one-categorical sector, induced functor, shadow, or geometric bordism
comparison.

### Exit and rollback conditions

- `QFMT-QTORUS-001` and `QFMT-CATDEC-001` remain **Speculation** until every
  displayed source, target, map, hypothesis, and equality is frozen.
- No plain \(QC\) assignment may be reported as the complete
  nilpotent-support Betti spectral theory.
- A category-on-surface higher theory may not be described as the same typed
  object as an ordinary \(2\mathrm{Cob}\to\mathrm{Vect}\) surface amplitude.
- A constructed quantum Betti functor or compatibility theorem may not be
  reported as a proved general equivalence when the cited source calls the
  equivalence expected.
- No edge reaches a finite operational process without a separate encoding
  and unitary/isometry/CPTP theorem.
- If the selected shadow fails to preserve gluing or symmetric monoidal
  structure, publish the obstruction rather than assuming functoriality.

---

## Rung 2 — Compare with a finite \(D(\mathbb Z_n)\) label model

**Parallel prepass decision (2026-07-29): accepted without promotion.**
`formal/QFMT/QuantumDoubleLabels.lean`, the exact checker, retained modulus-two
table, and information-loss audit are complete.  The result is an additive
label automorphism with proved scalar modular-data laws and obstructions.  It
is not the geometric comparison `QFMT-CMP-001`, a categorical braiding
construction, or a wall.  Rung 1 remains `RECLASSIFY`, so this rung remains
locked.

The completed prepass inventory is:

- `finiteChargeToQuantumDoubleLabel n`, a verified additive equivalence from
  the defined coordinate type to the actual-character label type for nonzero
  \(n\);
- `quantumDoubleQuarterTurn n`, the verified transport of the defined signed
  coordinate quarter-turn to that label type;
- verified generic laws sending the twist and mutual-monodromy **scalars** to
  their inverses;
- verified preservation of those scalars at \(n=2\), where negation
  collapses; and
- verified all-\(n>2\) witnesses showing scalar nonpreservation.

The already verified cyclic Fourier unitary acts on
\(H_{\mathrm{cyc}}(n)=\ell^2(\mathbb Z_n)\), of dimension \(n\). The planned
label register \(H_{\mathrm{lab}}(n)=
\ell^2(\widehat{\mathbb Z_n}\times\mathbb Z_n)\), of dimension \(n^2\), and
its unitary `QFMT-LAB-001` remain unconstructed. A shared exponent pair and
phase scalar do not identify these Hilbert spaces.

**Evidence level sought:** Lean-verified finite algebra and verified exhaustive
computation. The unconstructed physical realization remains speculative.

### Objective

Define the electric/magnetic label system of the chosen finite quantum-double
model and determine whether the reduced charge action is fusion-, duality-,
ordered-phase-, mutual-monodromy-, and twist-compatible.  Keep these scalar
functions distinct from categorical braiding.  A later categorical
construction must separately classify any braided, orientation-reversed,
opposite-theory, or inadmissible semantics.

### Prerequisites

- Rung 1 is `PASS`.
- The exact \(D(\mathbb Z_n)\) convention for labels, fusion, duals, ordered
  phase, twist scalar, and mutual-monodromy scalar is frozen.
- Any claim about categorical braiding, anti-braiding, orientation reversal,
  or an opposite category has a separately frozen category, functor, and
  coherence statement.
- The project-local coordinate-to-label equivalence is explicit and verified.
  The geometrically sourced maps from the numerical-\(K\) quotients, their
  kernel/image statements, and `QFMT-CMP-001` remain separate obligations.

### Exact artifacts

- `formal/QFMT/QuantumDoubleLabels.lean` (parallel prepass complete).
- `formal/QFMT/FiniteComparison.lean`.
- `models/quantum_double/enumerate_labels.py` (parallel prepass complete).
- `models/quantum_double/reference_tables/` containing hashed fusion,
  mutual-monodromy, and twist tables for the primary modulus (parallel
  prepass complete).
- `spec/FINITE_SHADOW_LOSS.md`, documenting forgotten and identified data
  (parallel prepass complete).
- `reviews/rung-2-gate.md`.

### Theorem, computation, and experiment targets

- **Lean-verified:**
  - finite label fusion, unit, and dual laws;
  - bijectivity of the candidate label map when claimed;
  - the exact commuting square
    \(\iota_{\widehat E}\circ\overline\Phi_{\mathcal P}
      =W_{\mathrm{EM}}\circ\iota_E\)
    from reduced charges to finite labels. `W_EM` is the anyon-label map;
    the numerical-coordinate map `S₂` must not be applied directly to the
    distinct anyon-label type;
  - compatibility or incompatibility with fusion;
  - the ordered-phase, twist-scalar, and mutual-monodromy-scalar laws;
  - inverse and composition laws for the admitted label action; and
  - if categorical admissibility is claimed, the separately constructed
    categorical functor and its actual braiding/orientation coherence laws.
- **Verified computation:** exhaustive enumeration for the primary modulus,
  compared against retained tables. Larger moduli may be enumerated as
  algebraic obstruction diagnostics; those computations do not by themselves
  establish a braided, anti-braided, orientation-reversing, or
  opposite-category semantics.
- **Speculation:** existence of a physical topological wall realizing an
  admissible label action remains untyped and unconstructed unless independently
  specified and constructed at Rung 3.
- **Experimental:** none.

### Validation commands

```bash
ROOT="$(git rev-parse --show-toplevel)"
(
  set -euo pipefail
  cd "$ROOT"
  (cd formal && lake build)
  (cd formal && lake env lean QFMT/QuantumDoubleLabels.lean)
  (cd formal && lake env lean QFMT/FiniteComparison.lean)
  uv run python models/quantum_double/enumerate_labels.py --verify-all-small
  uv run python -m pytest models/quantum_double/tests
  if rg -n --glob '*.lean' \
      '\bsorry\b|\badmit\b|sorryAx|native_decide|^\s*axiom\b|^\s*unsafe\b' formal; then
    exit 1
  fi
  git diff --check
)
```

The completed non-promoting subset is checked separately by:

```bash
make quantum-double-label-prepass
```

### Exit criteria

- Rung 1 has first received `PASS`; the parallel prepass cannot waive this
  prerequisite.
- The finite comparison square is Lean-verified.
- Fusion, dual, ordered-phase, twist-scalar, mutual-monodromy, sign, and
  modulus edge cases pass.
- Any categorical braided, anti-braided, orientation-reversing, or
  opposite-category classification is supported by an actual category,
  functor, and coherence proof rather than inferred from scalar inverse laws.
- Exhaustive small-model computations match the formal result.
- The information-loss document makes clear why this is only a finite shadow.

These criteria are not currently met: `QFMT-FIN-001` and `QFMT-CMP-001`
remain Conjecture, categorical admissibility is unconstructed, and Rung 2 is
locked.

### Explicit nonclaims

- A compatible anyon-label permutation is not by itself a domain wall,
  locality-preserving logical operation, code deformation, or physical gate.
- The verified twist and mutual-monodromy functions are scalar data, not a
  categorical braiding or braided tensor autoequivalence.
- The verified coordinate-to-label square is not the geometrically sourced
  comparison `QFMT-CMP-001`, and the cyclic Fourier unitary is not the
  label-register unitary `QFMT-LAB-001`.
- This does not identify the derived category of the elliptic curve with the
  quantum-double phase.
- No modular tensor category or conventional Dijkgraaf–Witten state-sum
  construction is claimed unless separately built.

### Rollback and no-go conditions

- The action is now proved to invert twist and mutual monodromy in general.
  Do not infer an anti-braided/orientation-reversing category from those
  scalar identities alone, and do not call it a transparent oriented wall.
- If the label comparison works only because \(n=2\) erases a sign, retain
  that limitation explicitly and rely on Rung 1—not the mod-2 experiment—for
  the integral sign. Larger moduli remain algebraic obstruction diagnostics
  until a separate categorical semantic gate is constructed and passed.
- If the map preserves only the underlying set or fusion group, publish that
  narrower result and stop the topological-wall branch.

### Optional Aristotle tasks

Good bounded jobs are finite-group fusion/dual lemmas, exhaustive
finite-extensionality proofs, and frozen ordered-phase, twist, or
mutual-monodromy scalar statements. Aristotle must not introduce the desired
categorical functor or wall as a structure field, infer categorical braiding
from scalar identities, or weaken a requested compatibility theorem to fusion
preservation.

---

## Rung 3 — Construct an explicit finite operational realization

**Evidence level sought:** Lean-verified operational semantics plus verified
finite computation. “Topological defect” is licensed only by separate defect
data and laws.

### Objective

Construct finite encodings and an explicit unitary, isometry, or CPTP map that
implements the accepted finite shadow. If a topological-wall claim is made,
also construct the relevant wall/module/bimodule or code-deformation semantics
and prove its relationship to the operational map.

### Prerequisites

- Rung 2 is `PASS` with an admissible action.
- Input and output Hilbert/code spaces and inner products are fixed.
- The trusted boundary between CMCM, Lean-Quantum, Lean-QEC, and project-local
  definitions is documented.

### Exact artifacts

- `formal/QFMT/Encoding.lean`.
- `formal/QFMT/LabelRegister.lean`, limited to the formal finite
  Hilbert-space permutation.
- `formal/QFMT/PhysicalRealization.lean`, containing the explicit
  unitary/isometric/CPTP process rather than an assumed realization field.
- `formal/QFMT/CommutingSquare.lean`.
- `formal/QFMT/DefectRealization.lean` if a topological-defect claim is made.
- `models/quantum_double/operational_matrix.py`.
- `spec/OPERATIONAL_SEMANTICS.md`, including state normalization, basis,
  observables, and whether the process is unitary, isometric, or CPTP.
- `spec/DEFECT_SEMANTICS.md`, required before using “topological defect.”
- `reviews/rung-3-gate.md`.

### Theorem, computation, and experiment targets

- **Lean-verified:**
  - well-typed finite encodings;
  - orthonormality/isometry properties required by the encoding;
  - unitarity, isometry, or CPTP status of the explicit process;
  - the comparison equation
    \(U_K\circ\mathrm{Enc}_X=\mathrm{Enc}_Y\circ\Phi_K^{\mathrm{finite}}\),
    or a norm-bounded approximation with an explicit bound;
  - inverse and composition behavior;
  - if claimed, defect fusion/identity and the theorem connecting defect action
    to the operational process.
- **Verified computation:** exact matrix/channel checks and basis-state
  comparison for the complete primary finite instance.
- **Speculation:** scalability or hardware realization beyond the proved finite
  instance remains untyped and unconstructed. A future exact scaling theorem
  or preregistered operational prediction needs its own stable claim ID and
  frozen contract before it can be labeled **Conjecture**.
- **Experimental:** none.

### Validation commands

```bash
ROOT="$(git rev-parse --show-toplevel)"
(
  set -euo pipefail
  cd "$ROOT"
  (cd formal && lake build)
  (cd formal && lake env lean QFMT/LabelRegister.lean)
  (cd formal && lake env lean QFMT/PhysicalRealization.lean)
  (cd formal && lake env lean QFMT/CommutingSquare.lean)
  (cd formal && lake env lean QFMT/DefectRealization.lean)
  uv run python models/quantum_double/operational_matrix.py --verify
  uv run python -m pytest models/quantum_double/tests
  if rg -n --glob '*.lean' \
      '\bsorry\b|\badmit\b|sorryAx|native_decide|^\s*axiom\b|^\s*unsafe\b' formal; then
    exit 1
  fi
  git diff --check
)
```

If no defect claim is made, the missing `DefectRealization.lean` command is
replaced in the gate record by an explicit `NOT CLAIMED`, and all prose uses
“finite operational process,” not “topological defect.”

### Exit criteria

- The process has one of the three accepted operational types.
- The finite comparison square is Lean-verified on the declared domain.
- Exact computation agrees on every primary-instance basis element.
- Any topological adjective is backed by separate formal defect or code data,
  not inferred from unitarity alone.
- Resource dimensions and all discarded information are explicit.

### Explicit nonclaims

- A permutation unitary alone does not prove locality, fault tolerance, a
  gapped wall, or passive topological protection.
- A digital code-space operation is not material D-brane hardware.
- The result does not realize the whole derived functor.

### Rollback and no-go conditions

- If the process is not unitary/isometric/CPTP, call it a linear or
  categorical transform and stop the gate branch.
- If only a basis lookup table commutes, report that finite fact; do not
  generalize to arbitrary states without linear/channel semantics.
- If a label automorphism has no defect or local-code realization, retain it
  as an algebraic precursor and remove “wall” claims.

### Optional Aristotle tasks

Suitable frozen obligations include permutation-matrix unitarity, Kraus/Choi
CPTP equivalence for the selected channel, encoding isometry, and the finite
commuting square. Do not ask Aristotle to “prove the process is physical” or
allow it to assume unitarity as an input when that is the target.

---

## Rung 4 — Build a proof-carrying diagram and circuit compiler

**Evidence level sought:** Lean-verified compiler semantics and independently
verified certificates.

### Objective

Lower the Rung 3 process through a typed ribbon/ZX intermediate
representation to an executable circuit while retaining a checkable semantic
certificate at every boundary.

### Prerequisites

- Rung 3 is `PASS`.
- The source semantics and target circuit semantics are fixed.
- Supported gates, dimensions, measurements, ancillas, and classical control
  are explicitly delimited.

### Exact artifacts

- `formal/QFMT/IR/Syntax.lean` and `formal/QFMT/IR/Semantics.lean`, inside
  the canonical Lake package, plus the prose boundary document
  `ir/SEMANTICS.md`.
- `formal/QFMT/CompilerSoundness.lean`, inside the canonical Lake package,
  plus executable lowering/checker code under `compiler/`.
- `compiler/check_certificate.py`, with documented trusted core.
- `compiler/certificates/primary/`, containing canonical hashed certificates.
- `compiler/output/primary.qasm` and a canonical circuit manifest.
- `compiler/pyzx_adapter.py`, if PyZX is used.
- `compiler/RESOURCE_REPORT.md`.
- `reviews/rung-4-gate.md`.

### Theorem, computation, and experiment targets

- **Lean-verified:**
  - typed IR formation and denotation;
  - soundness of each admitted rewrite;
  - semantics preservation for each lowering pass;
  - composition and identity preservation;
  - the accepted certificate checker implies equality of denotations.
- **Verified computation:**
  - the primary emitted certificate passes from a clean checkout;
  - emitted QASM parses and its exact/symbolic denotation matches the IR;
  - independent PyZX or matrix checks agree without becoming the trusted
    kernel.
- **Experimental:** none.

### Validation commands

```bash
ROOT="$(git rev-parse --show-toplevel)"
(
  set -euo pipefail
  cd "$ROOT"
  (cd formal && lake build)
  uv run python compiler/check_certificate.py compiler/certificates/primary
  uv run python -m pytest compiler/tests ir/tests
  uv run python compiler/reproduce.py --manifest compiler/output/manifest.json
  git diff --check
)
```

### Exit criteria

- One end-to-end Rung 3 instance compiles reproducibly.
- Every semantics-changing pass emits a certificate accepted by the declared
  checker.
- Source and emitted-circuit denotations agree under pinned semantics.
- Gate count, depth, ancillas, measurements, classical control, and target
  dimension are reported.
- Rebuilding twice from the same inputs yields identical semantic artifacts or
  documents and checks all permitted nondeterminism.

### Explicit nonclaims

- PyZX success alone is not Lean verification.
- Circuit equivalence does not establish geometric Fourier–Mukai semantics;
  that link comes only from prior rungs.
- A compiled circuit is not evidence of noise robustness or topological
  protection.

### Rollback and no-go conditions

- If a lowering pass lacks a certificate, freeze it as an unverified prototype
  backend and exclude it from the proof-carrying claim.
- If qudit-to-qubit encoding changes semantics, prove and quantify the change
  or stop that backend.
- If optimization alters measurements, ancillas, or classical control outside
  the modeled semantics, reject the optimized circuit.

### Optional Aristotle tasks

After IR semantics are frozen, Aristotle may prove syntax induction,
congruence, functoriality, and individual rewrite-soundness lemmas. Jobs should
contain one named rule or compiler pass, not an open-ended request to verify a
compiler.

---

## Rung 5 — Run a preregistered simulation study

**Evidence level sought:** verified computation. Exact, noiseless-shot,
stochastic, and noisy simulation are computations, not experiments on a
physical system.

### Objective

Test the compiled finite realization under exact, noiseless-shot, and declared
noise models using frozen predictions, controls, and analysis.

### Prerequisites

- Rung 4 is `PASS`.
- Registration is timestamped and content-hashed before stochastic/noisy
  execution.
- Circuit, observable, noise-model, seed, and analysis versions are pinned.

### Exact artifacts

- `registrations/rung-5-simulation.md` and its immutable hash.
- `experiments/simulation/run.py`.
- `experiments/simulation/analyze.py`.
- `experiments/simulation/config/primary.toml`.
- `experiments/simulation/raw/` and `experiments/simulation/derived/`.
- `experiments/simulation/MANIFEST.json`.
- `experiments/simulation/REPORT.md`.
- `reviews/rung-5-gate.md`.

### Theorem, computation, and experiment targets

- **Verified computation:** exact state/channel or tensor-network results
  agree with the compiler semantics for tractable sizes. Reproducible
  noiseless-shot, stochastic-shot, and declared-noise simulations report the
  charge-permutation confusion matrix, process or logical fidelity, logical
  error, and uncertainty intervals under the simulated model.
- **Verified-computation controls:** identity, inverse/round-trip, wrong-sign
  or wrong-permutation, ordinary finite-Fourier baseline, and at least one
  noise-only/null control.
- **Conjecture:** the registered effect will survive a later physical-device
  test. No Experimental claim exists at this rung.

### Validation commands

```bash
ROOT="$(git rev-parse --show-toplevel)"
(
  set -euo pipefail
  cd "$ROOT"
  uv run python experiments/simulation/run.py --config experiments/simulation/config/primary.toml
  uv run python experiments/simulation/analyze.py --registration registrations/rung-5-simulation.md
  uv run python experiments/check_manifest.py experiments/simulation/MANIFEST.json
  uv run python -m pytest experiments/simulation/tests
  git diff --check
)
```

### Exit criteria

- Registration hash predates generated stochastic data.
- Exact/noiseless results reproduce the formal target.
- The simulated primary endpoint meets its frozen threshold with declared
  uncertainty and remains labeled Verified computation.
- Negative controls behave as registered.
- Raw and derived outputs, seeds, versions, and hashes reproduce from the
  manifest.
- Deviations and failed runs are retained.

### Explicit nonclaims

- Simulation is not hardware evidence.
- A favorable noise model is not fault tolerance or passive protection.
- Contextuality, quantum advantage, and D-brane realization are not inferred
  unless separately tested under appropriate definitions.

### Rollback and no-go conditions

- If exact simulation disagrees with the verified compiler semantics, return
  to Rung 4.
- If the effect is not distinguishable from the ordinary Fourier/permutation
  baseline, reclassify the demonstration.
- If the primary endpoint fails, report the registered null/failure result;
  do not tune the threshold on the same data.

### Optional Aristotle tasks

Normally none. Aristotle may verify a small exact formula used by the analysis
only after the statistic and hypotheses are frozen. It is not a statistics or
experimental-design authority.

---

## Rung 6 — Run a preregistered hardware test

**Evidence level sought:** experimental. Prior formal and computational
evidence remains separately labeled.

### Objective

Execute the certified circuit and controls on real hardware with complete
provenance and determine whether the registered finite-shadow observable
survives device noise.

### Prerequisites

- Rung 5 is `PASS`.
- Hardware predictions, stopping rule, exclusion criteria, transpilation
  policy, mitigation policy, and analysis are frozen before job submission.
- Device access and data-retention policies permit full provenance.

### Exact artifacts

- `registrations/rung-6-hardware.md` and timestamped hash.
- `experiments/hardware/submit.py` and `analyze.py`.
- `experiments/hardware/jobs/` with job IDs and immutable request metadata.
- `experiments/hardware/circuits/emitted/` and `transpiled/`.
- `experiments/hardware/calibration/`, layouts, seeds, and backend snapshots.
- `experiments/hardware/raw/` containing unmodified counts.
- `experiments/hardware/MANIFEST.json` and `REPORT.md`.
- `reviews/rung-6-gate.md`.

### Theorem, computation, and experiment targets

- **Experimental:** the frozen primary observable and confidence/credible
  interval meet the registered decision rule.
- **Controls:** interleaved identity, inverse, wrong-action, and ordinary
  Fourier/permutation circuits.
- **Robustness:** repeat across registered transpiler seeds and preferably two
  device/calibration windows.
- **Verified computation:** manifest hashes and the deterministic analysis
  pipeline reproduce every reported number from raw counts.

### Validation commands

```bash
ROOT="$(git rev-parse --show-toplevel)"
(
  set -euo pipefail
  cd "$ROOT"
  uv run python experiments/hardware/analyze.py --registration registrations/rung-6-hardware.md
  uv run python experiments/check_manifest.py experiments/hardware/MANIFEST.json
  uv run python -m pytest experiments/hardware/tests
  git diff --check
)
```

Submission is intentionally not part of a generic validation command; job
submission requires explicit human authorization and the frozen registration.

### Exit criteria

- Raw counts, jobs, transpiled circuits, layouts, seeds, and calibration
  snapshots are retained and hashed.
- The registered analysis reproduces without manual edits.
- Primary and control outcomes are reported with uncertainty.
- At least the registered replication requirement is met.
- All post hoc exploration is labeled exploratory.

### Explicit nonclaims

- Hardware execution does not prove quantum advantage.
- A digital demonstration does not prove passive topological protection.
- Device success does not promote the full derived, HMS, condensed, or
  D-brane interpretation.

### Rollback and no-go conditions

- Missing raw counts, calibration, layout, or transpiled circuit invalidates
  the affected run for the primary claim.
- A failed endpoint is reported as such; it cannot be rescued by an unregistered
  mitigation or subset.
- If controls explain the effect equally well, reclassify the result as a
  generic circuit/permutation demonstration.

### Optional Aristotle tasks

None for data interpretation. Formal proofs used upstream remain subject to
their own gates; a proof service cannot promote experimental evidence.

---

## Rung 7 — Generalize the defect family and composition laws

**Evidence level sought:** Lean-verified selected mathematical models,
verified computation, and optional separately registered experiments.

### Objective

Extend one complete finite chain first to twisted abelian
Dijkgraaf–Witten data and only then to carefully selected small non-Abelian
models, preserving composition, fusion, and operational semantics.

### Prerequisites

- Rungs 1–4 are `PASS`; Rungs 5–6 are required only for new experimental
  claims.
- The base \(D(\mathbb Z_n)\) case remains a regression target.
- Group, cocycle, gauge, pivotal/unitary, and orientation conventions are
  fixed.

### Exact artifacts

- `formal/QFMT/TwistedAbelian.lean`.
- `formal/QFMT/SelectedNonAbelian.lean` only after the abelian gate passes.
- `formal/QFMT/DefectComposition.lean`.
- `models/generalized/` with exact group/cocycle data and certificates.
- `compiler/certificates/generalized/`.
- `spec/GENERALIZATION_SCOPE.md`.
- `reviews/rung-7-gate.md`.

### Theorem, computation, and experiment targets

- **Lean-verified:** identities, composition/fusion, inverse/adjointhood where
  claimed, cocycle-condition use, and preservation of operational semantics.
- **Verified computation:** exact fusion/modular/reference tables for each
  admitted finite model.
- **Experimental:** only for separately preregistered generalized instances
  executed on a physical device; generalized simulations remain Verified
  computation.
- **Conjecture:** each separately registered extrapolation beyond the
  explicitly constructed groups and cocycles must have an exact statement,
  fixed hypotheses, and a stable claim ID. An informal extrapolation remains
  **Speculation**.

### Validation commands

```bash
ROOT="$(git rev-parse --show-toplevel)"
(
  set -euo pipefail
  cd "$ROOT"
  (cd formal && lake build)
  uv run python -m pytest models/generalized/tests compiler/tests
  uv run python compiler/check_certificate.py compiler/certificates/generalized
  if rg -n --glob '*.lean' \
      '\bsorry\b|\badmit\b|sorryAx|native_decide|^\s*axiom\b|^\s*unsafe\b' formal; then
    exit 1
  fi
  git diff --check
)
```

### Exit criteria

- At least one nontrivial twisted abelian instance passes the full formal and
  compiler chain.
- Composition/fusion is theorem-backed, not inferred from endpoint tables.
- Any non-Abelian instance has exact, reviewed scope and complete finite data.
- The original benchmark still passes regression checks.

### Explicit nonclaims

- Selected examples do not constitute a general modular tensor category,
  Reshetikhin–Turaev construction, or classification of defects.
- Numerical modular data alone does not prove categorical equivalence.
- Generalization does not supply the geometric realization functor.

### Rollback and no-go conditions

- Failure of associativity, pentagon/coherence, cocycle, dagger, or positivity
  obligations blocks physical language.
- If only fusion tables are available, label the result computational, not a
  constructed category.
- Do not proceed to non-Abelian models merely for novelty while the twisted
  abelian composition spine is incomplete.

### Optional Aristotle tasks

Good jobs include fixed cocycle identities, finite-group character lemmas,
individual coherence diagrams, and compiler rule soundness. “Build a modular
tensor category” or “formalize non-Abelian anyons” is not a bounded task.

---

## Rung 8 — Prove a derived/condensed finite-approximation theorem or obstruction

**Evidence level sought:** Lean-verified selected theorems and verified
quantitative computation. Untyped physical interpretations remain speculative
until an operational bridge is constructed.

### Objective

Determine when a selected derived or condensed object admits a finite
operational approximation that preserves the structures required by Rungs
1–4, with an explicit error/convergence bound—or prove an obstruction.

### Prerequisites

- The finite chain through Rung 4 is stable.
- A single derived/condensed target and topology/norm are selected.
- CMCM’s actual tensor, exactness, dualizability, and noncompactness results
  are audited at pinned commits.

### Exact artifacts

- `spec/CONDENSED_TARGET.md`.
- `formal/QFMT/FiniteApproximation.lean`.
- `formal/QFMT/ApproximationObstruction.lean` where appropriate.
- `models/condensed/truncation.py` with deterministic certificates.
- `models/condensed/BOUNDS.md`.
- `reviews/rung-8-gate.md`.

### Theorem, computation, and experiment targets

- **Lean-verified:** a truncation/approximation map, the exact structures it
  preserves, and either a quantitative convergence/error theorem or a
  no-go/obstruction theorem.
- **Verified computation:** certified bounds for explicit finite examples.
- **Conjecture:** each broader analytic, nuclear, liquid, or
  infinite-dimensional extension not covered by the theorem must be stated
  with exact objects, topology, hypotheses, conclusion, and a stable claim ID.
  An informal extension or physical interpretation remains **Speculation**.
- **Experimental:** only after a new registration and collection of physical
  device/system data; simulations remain Verified computation.

### Validation commands

```bash
ROOT="$(git rev-parse --show-toplevel)"
(
  set -euo pipefail
  cd "$ROOT"
  (cd formal && lake build)
  uv run python models/condensed/truncation.py --verify-certificates
  uv run python -m pytest models/condensed/tests
  if rg -n --glob '*.lean' \
      '\bsorry\b|\badmit\b|sorryAx|native_decide|^\s*axiom\b|^\s*unsafe\b' formal; then
    exit 1
  fi
  git diff --check
)
```

### Exit criteria

- The chosen topology/norm and error notion are explicit.
- A convergence bound or obstruction theorem is proved for a nontrivial
  selected case.
- Dagger/positivity/CPTP claims, if any, have separate proofs.
- The finite model’s lost information and approximation domain are quantified.

### Explicit nonclaims

- Ambient sheaf tensor is not automatically the liquid tensor.
- Condensed vocabulary alone supplies no physical advantage.
- A finite truncation is not the original infinite-dimensional theory.
- No noncompact Chern–Simons or infinite-dimensional QFMT is claimed without a
  rigorous mathematical construction.

### Rollback and no-go conditions

- If tensor exactness, dualizability, positivity, or continuity needed by the
  target is unavailable, state that obstruction rather than postulate it.
- If no quantitative approximation notion exists, keep the connection
  speculative.
- If bounds grow too quickly to support the finite realization, publish the
  scaling obstruction and stop the operational extension.

### Optional Aristotle tasks

Use only for frozen boundedness, exactness, functoriality, or finite-bound
sublemmas in an already-defined setting. Never ask it to invent the analytic
category, assume a missing exactness theorem, or formalize an undefined
infinite-dimensional physical theory.

---

## Rung 9 — Construct a selected-case HMS/kernel-to-defect realization

**Evidence level sought:** Lean-verified categorical results where formalized;
otherwise precisely scoped conjectures with expert mathematical review.

### Objective

For a selected elliptic/HMS case, construct an admissible category of kernels
and a realization into a category of defects, proving preservation of
identities and convolution/fusion composition.

### Prerequisites

- The finite realization and compiler spine through Rung 4 is complete.
- The chosen geometric and defect categories exist with the required
  composition and coherence.
- Algebraic-geometry/HMS and TQFT/domain-wall experts have reviewed the
  selected statement.

### Exact artifacts

- `spec/REALIZATION_FUNCTOR.md`.
- `formal/QFMT/AdmissibleKernels.lean`.
- `formal/QFMT/KernelConvolution.lean`.
- `formal/QFMT/DefectCategory.lean`.
- `formal/QFMT/RealizationFunctor.lean`.
- `formal/QFMT/RealizationComparison.lean`.
- `papers/selected_realization/` with theorem-to-prose cross-references.
- `reviews/rung-9-gate.md`.

### Theorem, computation, and experiment targets

- **Lean-verified, if claimed:**
  - well-defined kernel and defect categories;
  - convolution and fusion identity/associativity/coherence;
  - a realization functor \(\mathcal R\);
  - \(\mathcal R(K_2\star K_1)\cong
    \mathcal R(K_2)\boxtimes\mathcal R(K_1)\);
  - agreement of the selected finite shadow with the Rung 3 process.
- **Conjecture:** any exact, typed part of HMS or the realization bridge not
  formally or conventionally proved. An untyped realization interpretation
  remains **Speculation**.
- **Verified computation:** checked finite examples remain supporting evidence,
  not proof of the functor.
- **Experimental:** separately registered physical-device/system observations
  remain supporting evidence, not proof of the functor.

### Validation commands

```bash
ROOT="$(git rev-parse --show-toplevel)"
(
  set -euo pipefail
  cd "$ROOT"
  (cd formal && lake build)
  if rg -n --glob '*.lean' \
      '\bsorry\b|\badmit\b|sorryAx|native_decide|^\s*axiom\b|^\s*unsafe\b' formal; then
    exit 1
  fi
  uv run python scripts/check_theorem_paper_map.py papers/selected_realization
  make papers
  git diff --check
)
```

### Exit criteria

- Domains, codomains, 1-/2-morphisms, composition, identities, and equivalence
  notions are explicit.
- The composition comparison and coherence are proved for the selected case.
- The finite operational instance is shown to be the declared shadow of this
  realization, not merely a similar matrix.
- Formal theorem statements and paper claims pass independent semantic review.

### Explicit nonclaims

- A selected elliptic case is not all HMS.
- A realization on a finite invariant is not automatically a realization of
  the full derived category.
- A kernel-to-defect functor is not a D-brane computer or device blueprint.

### Rollback and no-go conditions

- If convolution/fusion types do not match, do not replace equality by analogy;
  construct the needed comparison data or stop.
- If the functor exists only after quotienting away the information of
  interest, report that limitation.
- If the selected physical category lacks unitarity/positivity, use
  categorical—not operational—language.

### Optional Aristotle tasks

Appropriate jobs are frozen convolution identity/associativity lemmas,
naturality squares, functor laws, and individual coherence goals. Whole HMS,
Fukaya categories, or the existence of the realization functor are not
theorem-sized proof-service requests.

---

## Rung 10 — Classify realizable kernels; approach the D-brane frontier

**Evidence level sought:** Lean-verified classification or obstruction
theorems where formalized, with all remaining local targets explicitly labeled
Conjecture or Speculation. External conventional mathematics supplies
provenance, not an additional project evidence label. This is a frontier, not
a promised deliverable.

### Objective

Characterize which geometric kernels admit topological, unitary, isometric,
or channel-level realizations, and prove obstructions for those that do not.
Only after such a bridge exists may selected D-brane interpretations be
promoted beyond speculation.

### Prerequisites

- At least one Rung 9 realization is complete.
- Multiple positive and negative examples are available.
- The operational meaning of positivity, dagger, duality, locality, and
  approximation is fixed.
- Relevant geometry, HMS/string theory, TQFT, operator-algebra/condensed, and
  quantum-information review is obtained.

### Exact artifacts

- `spec/REALIZABILITY_CRITERIA.md`.
- `formal/QFMT/Realizability.lean`.
- `formal/QFMT/Obstructions.lean`.
- `formal/QFMT/RealizationFamilies.lean`.
- `models/frontier/` for certified examples and counterexamples.
- `papers/realizability/`.
- `reviews/rung-10-gate.md`.

### Theorem, computation, and experiment targets

- **Lean-verified:** necessary or sufficient realizability conditions,
  closure under justified composition, and explicit obstruction theorems.
- **Verified computation:** certified classification of bounded finite
  families.
- **Conjecture:** each general classification statement not yet proved must
  have an exact typed proposition, fixed hypotheses, and a stable claim ID.
  An informal classification agenda remains **Speculation**.
- **Speculation:** D-brane hardware, noncompact Chern–Simons realization,
  broad Langlands implications, and IUT connections unless explicit typed
  mathematical bridges are independently constructed.
- **Experimental:** only for separately registered finite operational
  instances run on a physical device/system; experiments cannot by themselves
  prove the classification.

### Validation commands

```bash
ROOT="$(git rev-parse --show-toplevel)"
(
  set -euo pipefail
  cd "$ROOT"
  (cd formal && lake build)
  uv run python models/frontier/check_certificates.py
  if rg -n --glob '*.lean' \
      '\bsorry\b|\badmit\b|sorryAx|native_decide|^\s*axiom\b|^\s*unsafe\b' formal; then
    exit 1
  fi
  uv run python scripts/check_theorem_paper_map.py papers/realizability
  make papers
  git diff --check
)
```

### Exit criteria

There is no requirement that this rung “finish” the frontier. A release passes
only for its stated scope when:

- every classified family has precise hypotheses and retained examples;
- positive criteria construct the claimed realization rather than naming it;
- negative criteria exhibit a theorem-level obstruction;
- categorical and physical notions are kept separate;
- D-brane language is attached only to an explicit selected realization and
  expert-reviewed dictionary;
- open conjectures and speculation remain visibly labeled.

### Explicit nonclaims

- No universal D-brane computer follows from the program.
- No claim about Langlands or IUT follows from shared categorical vocabulary.
- No finite experiment proves a universal realization theorem.
- Undefined mathematics cannot be formalized by adding axioms and presented as
  a result.

### Rollback and no-go conditions

- A counterexample to a proposed criterion narrows or refutes it immediately.
- Failure of positivity, unitarity, locality, convergence, or compositionality
  blocks the corresponding physical language.
- If the infinite-dimensional target is not rigorously defined in the
  literature, retain it as a research question rather than a Lean structure
  populated by assumptions.
- A negative classification theorem is an acceptable endpoint and should not
  be reframed as a failed device proposal.

### Optional Aristotle tasks

Only bounded lemmas inside a frozen candidate classification are suitable:
closure properties, finite counterexamples, coherence, and explicit
obstruction calculations. Aristotle must not be asked to manufacture a
physical interpretation, prove an undefined frontier theory, or resolve HMS,
Langlands, or IUT wholesale.

---

## Release checklist shared by all positive rungs

Before tagging any rung release:

1. Freeze the reviewed parent/pre-gate commit or noncircular reviewed-tree
   manifest, together with exact dependency revisions.
2. Run the rung’s commands from a clean checkout.
3. Store complete output in the gate record or a content-addressed artifact.
4. Run `#print axioms` on every headline Lean theorem.
5. Scan formal sources for admissions and undocumented axioms.
6. Re-run small examples and boundary cases independently.
7. Check every paper sentence against the claim ledger.
8. Confirm generated and raw artifacts have manifests and hashes.
9. Record semantic review separately from proof/build review.
10. Confirm nonclaims and stopped branches remain visible.
11. Record automated structural `PASS`/`FAIL` separately, then use a signed or
    otherwise attributable independent human decision to mark the review
    `PASS`, `RECLASSIFY`, `STOP`, or `PENDING`.

The governing principle is simple: build the narrowest complete chain first,
and let stronger language be earned by stronger bridges.
