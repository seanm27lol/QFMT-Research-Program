# Potential Langlands Bridge and a Separate IUT-Literacy Track

**Status:** research-direction note, not a theorem claim

**Evidence classification:** **Speculation** applies to the proposed bridges,
rankings, and roadmaps under this repository's evidence hierarchy. Source
summaries are attributed background, not project results.

**Prepared:** July 21, 2026; updated July 27, 2026

## Executive verdict

The QFMT program could become useful to **geometric Langlands**, especially
through its elliptic-curve/Poincaré-kernel and kernel-convolution spine. That is
a credible mathematical pivot, although the repository currently contains a
program design rather than implemented Langlands mathematics.

The relationship to **inter-universal Teichmüller theory (IUT)** is much weaker.
QFMT may help build some prerequisite intuition and may supply useful
proof-engineering habits for distinguishing structures that must not be
silently identified. It does not presently explain, simplify, verify, or
refute IUT.

| Direction | Potential value | Present status |
| --- | --- | --- |
| Abelian/geometric Langlands | High if deliberately developed | Genuine mathematical entry point, no implementation yet |
| Hitchin-system or Betti Langlands | Medium, long-term | Requires major new geometric and higher-categorical infrastructure |
| Local or p-adic Langlands | Low at present | Condensed mathematics alone is far from the required setting |
| Understanding IUT prerequisites | Low, as a separate background track | Only limited arithmetic and proof-engineering overlap |
| Contributing to IUT itself | Low at present | Requires anabelian arithmetic geometry and IUT-specific machinery absent here |

## 1. Proposed QFMT ingredients and current boundaries

The current program proposes a proof-carrying chain

\[
\text{Fourier--Mukai kernel}
\longrightarrow \text{finite categorical shadow}
\longrightarrow \text{topological defect}
\longrightarrow \text{certified diagram/circuit}
\longrightarrow \text{observable}.
\]

Its most relevant proposed mathematical ingredients are:

- a Fourier--Mukai transform defined by a kernel;
- convolution as composition of kernels;
- an elliptic curve, its dual, and the Poincaré bundle;
- derived and sheaf-theoretic language;
- categorical defects and compositional verification; and
- a strict evidence hierarchy separating theorems, computations,
  experiments, conjectures, and speculation.

The repository now contains a Rung-1 algebraic release: the selected
coefficient-level Weierstrass model, integral rank--degree matrix laws,
modular reductions, edge cases, and independent exact checks are verified.
It still does not contain a formal Fourier--Mukai kernel, numerical
\(K\)-theory construction, Langlands category, IUT definition, or proved
bridge to either program. The claims below are therefore proposed research
routes; the algebraic release supplies none of their missing semantics.

## 2. The credible Langlands bridge

### 2.1 The elliptic/Poincaré seed

For an elliptic curve \(E\), its dual \(\widehat E\), and the Poincaré bundle
\(\mathcal P\) on \(E\times\widehat E\), QFMT starts from the ordinary
Fourier--Mukai transform

\[
D^b\operatorname{Coh}(E)
\xrightarrow{\Phi_{\mathcal P}}
D^b\operatorname{Coh}(\widehat E).
\]

This is a mathematically adjacent precursor to the rank-one or
\(G=\mathbb G_m\) geometric Langlands story, but it is not yet that story. A
schematic geometric-Langlands target is

\[
D\!\operatorname{-mod}\!\left(\operatorname{Bun}_{\mathbb G_m}(C)\right)
\simeq
\operatorname{QCoh}\!\left(\operatorname{LocSys}_{\mathbb G_m}(C)\right).
\]

Here \(\operatorname{Bun}_{\mathbb G_m}(C)\) is the Picard stack and the
spectral side parametrizes rank-one local systems. The missing upgrade is not
cosmetic: it involves flat connections, \(D\)-modules or the appropriate
sheaf theory, moduli stacks, and Hecke compatibility. Laumon and Rothstein
constructed the relevant Fourier--Mukai transforms for \(D\)-modules and flat
connections on abelian varieties:

- Gérard Laumon, [*Transformation de Fourier généralisée*](https://arxiv.org/abs/alg-geom/9603004).
- Mitchell Rothstein, [*Sheaves with connection on abelian varieties*](https://arxiv.org/abs/alg-geom/9602023).

### 2.2 What would make the result genuinely Langlands

A Fourier--Mukai equivalence does not become a Langlands equivalence merely by
being categorical. A Langlands-facing construction needs at least:

- a curve \(C\), a reductive group \(G\), and its Langlands dual \(\check G\);
- an automorphic category on \(\operatorname{Bun}_G(C)\);
- a spectral category on \(\operatorname{LocSys}_{\check G}(C)\);
- Hecke correspondences or the geometric Satake action; and
- an equivalence or kernel functor intertwining Hecke and spectral actions.

For the rank-one benchmark, a suitable headline identity would have the form

\[
\mathbb L\circ H_x
\simeq
(\mathcal V_{\mathrm{univ},x}\otimes -)\circ\mathbb L,
\]

where \(H_x\) is a Hecke translation and
\(\mathcal V_{\mathrm{univ},x}\) is the universal rank-one local system
evaluated at \(x\). Establishing such an intertwining square would supply
Langlands content that a numerical matrix alone cannot.

For the nonabelian horizon, Langlands-dual Hitchin systems have dual abelian
varieties as their generic fibers. This makes relative Fourier--Mukai methods a
natural bridge, while also introducing Prym varieties, gerbes, singular fibers,
and stacky structure:

- Ron Donagi and Tony Pantev,
  [*Langlands duality for Hitchin systems*](https://arxiv.org/abs/math/0604617).

The defect and brane language is also relevant in the specific four-dimensional
gauge-theoretic framework of Kapustin and Witten, not merely because QFMT uses
the words “defect” and “duality”:

- Anton Kapustin and Edward Witten,
  [*Electric-Magnetic Duality and the Geometric Langlands Program*](https://arxiv.org/abs/hep-th/0604151).
- David Ben-Zvi and David Nadler,
  [*Betti Geometric Langlands*](https://arxiv.org/abs/1606.08523).

### 2.3 Why the finite anyon shadow is not enough

QFMT proposes reducing numerical rank--degree data modulo \(n\) and comparing
the resulting symplectic action with electric--magnetic labels in
\(D(\mathbb Z_n)\). This is a useful finite test bed, but it is lossy.

Even when both are abstractly isomorphic to \((\mathbb Z/n)^2\),

\[
K_0^{\mathrm{num}}(E)/n
\quad\text{and}\quad
E[n]
\]

are not canonically the same object. The first records rank and degree; the
second is the geometric torsion subgroup of the elliptic curve. Comparing them
requires hypotheses and choices such as a level structure. Equality of two
\(SL_2(\mathbb Z/n)\) matrices would not establish a Langlands correspondence:
the numerical quotient forgets support, extensions, monodromy, and
Hecke-eigen data.

The circuit, hardware, contextuality, and noise-analysis branches should
therefore remain optional experiments unless a theorem proves that the finite
model retains an identifiable Hecke or spectral invariant.

### 2.4 A five-rung Langlands fork

1. **Finite geometric shadow.** Fix a base field over which \(n\) is invertible
   and a coefficient theory in which the required character pairing and roots
   of unity are available. Restrict the Poincaré biextension to
   \(E[n]\times\widehat E[n]\), construct its finite Fourier transform, and
   prove the translation/character relation. State explicitly which comparison
   with rank--degree data depends on a chosen level structure.
2. **The \(GL_1\) elliptic benchmark.** Introduce the Picard stack, rank-one
   local systems, and the universal Poincaré bundle with integrable connection.
   Prove one explicit Hecke-intertwining theorem.
3. **A regular Hitchin fiber.** For a small pair such as
   \(SL_2/PGL_2\), choose a smooth spectral curve and construct the
   Fourier--Mukai transform between the dual Prym fibers.
4. **Globalization.** Add the Hitchin base, gerbes, derived enhancements, and
   singular fibers. This would build classical/Dolbeault Langlands-duality
   infrastructure; a geometric-Langlands claim would still require the
   automorphic and spectral categories and Hecke compatibility.
5. **Categorical or physical realization.** Only after the preceding rungs,
   ask for interfaces compatible with Wilson, 't Hooft, Hecke, or spectral
   operators.

A defensible first note could be titled *Finite Translation--Character
Intertwining from the Poincaré Biextension of an Elliptic Curve*.

### 2.5 Categorified and quantum-Betti refinement

The phrase “geometric TQFT” hides a dimensional and categorical distinction
that matters for both QFMT and CMCM. Ben-Zvi--Nadler's quasicoherent
character-stack assignment is a rigorous higher-categorical factorization
theory with relative-tensor-product gluing; a category assigned to a surface
there is not the scalar that an ordinary
\(2\mathrm{Cob}\to\mathrm{Vect}\) theory assigns to a closed surface. The
full Betti spectral category also carries a nilpotent singular-support
condition and is not generally plain \(QC(\operatorname{Loc}_{\check G})\).

There are nevertheless literal quantum-Fourier structures worth developing.
Polishchuk--Rothstein give reciprocal Fourier duality for suitable twisted
differential operators on dual abelian varieties. Brochier--Jordan construct
an explicitly named quantum Fourier automorphism from the punctured-torus
mapping-class action on an elliptic double. Quantum-group factorization
homology supplies the larger surface setting, while recent quantum-Betti work
must be reported at its exact status: a constructed functor and
2-Fourier--Mukai compatibility do not automatically constitute a proved
general equivalence.

The immediate QFMT target is therefore algebraic: freeze a small quantum torus
or elliptic double, prove that its modular-\(S\) automorphism preserves the
relations and compute its power law, then compare a selected exponent
invariant with the existing rank--degree matrix. The CMCM target is different:
choose a categorified theory \(Z\), an explicit one-categorical
codimension/hom-category truncation or dimensional reduction
\(\mathcal B_Z\), its induced ordinary functor \(Z_1\), a
symmetric-monoidal shadow \(\mathrm{Sh}\), and a source comparison \(i\).
Only then can one ask whether the extracted ordinary theory agrees with the
CMCM functor classified by its commutative Frobenius datum. CMCM's universal
property classifies that ordinary shadow; it does not construct \(Z\),
\(\mathcal B_Z\), \(Z_1\), \(\mathrm{Sh}\), \(i\), or the missing geometric
bordism comparison.

The full source and type audit is
[`spec/CATEGORIFIED_LANGLANDS_HORIZON.md`](spec/CATEGORIFIED_LANGLANDS_HORIZON.md).
Its claims `QFMT-QTORUS-001` and `QFMT-CATDEC-001` remain **Speculation**.

## 3. Could QFMT help with understanding IUT?

### 3.1 What IUT actually uses

IUT is an arithmetic-geometric program built around an elliptic curve over a
number field and machinery including anabelian geometry, étale fundamental
groups, Frobenioids, étale theta functions, log-shells, Hodge theaters, and the
log-theta lattice. The first paper describes the goal as an arithmetic version
of Teichmüller theory for number fields equipped with an elliptic curve:

- Shinichi Mochizuki,
  [*Inter-universal Teichmüller Theory I: Construction of Hodge Theaters*](https://ems.press/journals/prims/articles/201525).
- Shinichi Mochizuki,
  [*A Panoramic Overview of Inter-universal Teichmüller Theory*](https://www.kurims.kyoto-u.ac.jp/preprint/file/RIMS1774.pdf).

This is not a theory of Fourier--Mukai kernels, derived categories, TQFTs,
anyons, or quantum circuits. The shared presence of elliptic curves, theta
language, and “different universes” does not create a theorem-level bridge.

### 3.2 The three limited ways QFMT could help

#### A. Elliptic and theta prerequisites

Studying the Poincaré bundle, dual elliptic curves, torsion, Weil pairings,
theta groups, and finite Heisenberg groups would build broad elliptic
background, but these are not thereby demonstrated IUT dependencies. More
direct preparation includes Tate uniformization, valuations and local fields,
étale and profinite fundamental groups, Kummer theory, anabelian geometry, and
Frobenioids. Ordinary Fourier--Mukai equivalence itself is not an IUT
ingredient.

#### B. Structure-transport discipline

One source of IUT's difficulty is its insistence on comparing multiple
reconstructed or “alien” copies of arithmetic data without silently carrying
every familiar ring structure across every link. QFMT's proof-carrying and
typed-interface philosophy could support a **pedagogical analogue**:

- represent different copies by distinct Lean types;
- expose only the structure preserved by a stated link;
- prevent additive, multiplicative, topological, or valuation structure from
  being transported without an explicit theorem; and
- record every comparison map and its permitted invariants.

This could clarify what a proposed argument is allowed to use. It would not
formalize a Hodge theater or validate an IUT inequality.

Distinct Lean types enforce only the interfaces chosen by the formalizer. They
do not show that those interfaces faithfully model Hodge theaters, log-links,
or theta-links, and they do not supply the disputed compatibility or numerical
inequality. Type safety is useful for a faithful formalization but is not
substantive evidence for IUT.

#### C. Formal verification methodology

IUT's length and unusual dependency structure make theorem-statement auditing,
dependency graphs, explicit interfaces, and kernel checking attractive in
principle. Mochizuki's April 2026 preliminary report describes an active,
staged Lean formalization effort. It says that the code is still
skeletal/bare-bones, is in the early part of Stage 1, and is not yet ready for
public release:

- Shinichi Mochizuki,
  [*On the Formalization of IUT: A Preliminary Progress Report*](https://www.kurims.kyoto-u.ac.jp/~motizuki/Formalization%20of%20IUT%20%282026-04%29.pdf).

The report's elementary model uses two distinct copies of a ring connected by
an isomorphism of multiplicative monoids induced by an \(N\)-th-power map that
does **not** preserve addition. This makes the typed “transport boundary” above
a relevant learning and formalization pattern. It does not show that QFMT
captures the anabelian reconstruction, theta/log-volume estimates, or disputed
inequality at the heart of IUT.

The October 2025 report records the earlier planning context:

- Shinichi Mochizuki,
  [*Report on the Current Situation*](https://www.kurims.kyoto-u.ac.jp/~motizuki/IUT-report-2025-10.pdf), §3.2.

These are author-side progress reports, not independent verification. They are
evidence of a formalization project and of a real interface-design parallel,
not evidence that a complete formalization exists, that the claimed proof is
correct, or that QFMT supplies the missing mathematics.

The separate Project LANA interim report, last updated July 20, 2026, gives the
most current cautious status. It describes low-resolution Lean code containing
many black boxes, not a complete formal proof. LANA has not reconstructed a
proof of the compatibility it identifies in the passage from IUT III, Theorem
3.11, to Corollary 3.12, and reserves judgment on whether the obstacle is a gap
or incomplete understanding:

- Project LANA,
  [*Interim Report on IUT Theory*](https://github.com/katobungen/LANA_report_202607/blob/pdf/LANA_report_202607.pdf).

None of these cited reports presents a complete machine-checked verification of
IUT or of its claimed consequence for the abc conjecture.

### 3.3 What QFMT does not presently contribute to IUT

The following QFMT branches should not be advertised as IUT tools without a
new and explicit theorem:

- Fourier--Mukai kernel convolution;
- Frobenius or ribbon-category identities;
- topological defects and \(D(\mathbb Z_n)\) anyons;
- ZX diagrams, circuits, hardware experiments, and contextuality;
- ordinary condensed abelian groups; and
- homological mirror symmetry or D-brane interpretations.

The missing IUT prerequisites include substantial algebraic number theory,
arithmetic geometry, étale and profinite fundamental groups, anabelian
reconstruction, log geometry, \(p\)-adic geometry, Tate curves, Frobenioids,
and the theory's specific theta/log-volume machinery.

### 3.4 A bounded IUT-literacy track

If this direction is pursued, it should remain separate from the QFMT theorem
spine and begin with modest outputs:

1. Produce an IUT prerequisite graph with definitions and primary sources.
2. Formalize standard, independently useful preliminaries: elliptic-curve
   torsion, Weil pairing, theta/Heisenberg groups, valuations, and selected
   profinite-group lemmas.
3. Reproduce the limited algebraic model from the April 2026 progress report.
   Let \(R\) be an integral domain and \(N\ge 2\), with \(N\ne 0\) in \(R\) and
   no nontrivial \(N\)-th roots of unity. Give two separately typed copies of
   \(R\), and formalize the \(N\)-th-power isomorphism from the multiplicative
   monoid \(R\setminus\{0\}\) to its image
   \((R\setminus\{0\})^N\), not a ring isomorphism. Prove in Lean exactly which
   structure crosses the link. Label this explicitly as a
   pedagogical/interface model, not an IUT formalization.
4. Translate one bounded, standard preparatory lemma from anabelian geometry
   only after an expert fixes the intended statement and dependencies.
5. Do not submit “formalize IUT” as a single automated-proof task.

## 4. Epistemic status of the claimed abc proof

The four IUT papers were published in a 2021 special issue of *Publications of
the Research Institute for Mathematical Sciences*. Publication should not be
conflated with broad expert consensus on the claimed consequence for the abc
conjecture. Peter Scholze and Jakob Stix made public a detailed critical
analysis arguing that the key proof step remains unjustified:

- [PRIMS special issue on IUT](https://ems.press/journals/prims/issues/1507).
- Peter Scholze and Jakob Stix,
  [*Why abc Is Still a Conjecture*](https://www.math.uni-bonn.de/people/scholze/WhyABCisStillaConjecture.pdf).

Project LANA's July 2026 report reaches no final verdict but likewise says that
it has not reconstructed the required compatibility. This repository should
therefore describe the claimed abc proof as **disputed** and should not use QFMT
analogies or a toy formal model as evidence for either side.

Kernel checking can verify a fully specified derivation relative to encoded
definitions and axioms. It cannot by itself establish that the encoding
faithfully represents IUT or its claimed abc consequence, and it cannot replace
the mathematical work needed to state and prove a missing compatibility.

## 5. Program decision

The two directions should be separated:

- **Langlands fork:** a genuine mathematical extension centered on
  \(\operatorname{Bun}_{\mathbb G_m}\), rank-one local systems, the Poincaré
  kernel with connection, and Hecke compatibility.
- **IUT-literacy track:** prerequisite study and proof-engineering experiments,
  with no claim that QFMT supplies IUT's core arithmetic geometry.

The Langlands fork could plausibly produce formal mathematical infrastructure.
The IUT track is presently best understood as a disciplined way to learn,
decompose, and audit an unusually complex theory.
