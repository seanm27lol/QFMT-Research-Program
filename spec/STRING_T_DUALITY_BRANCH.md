# String-theory T-duality and defect branch

Status: active parallel research branch; no finite quantum operation claimed

Typed companion diagram:
[`STRING_T_DUALITY_TYPE_DIAGRAM.md`](STRING_T_DUALITY_TYPE_DIAGRAM.md)

This branch records how QFMT will build on the string-theory relationship
among Fourier--Mukai transforms, mirror symmetry, T-duality, topological
defects, and Ramond--Ramond fields. It is parallel to the finite
`D(ℤ/nℤ)` ladder. Results here do not complete Rung 1, unlock Rung 2, or
establish a quantum Fourier-transform gate.

The primary sources are:

- Naichung Conan Leung, Shing-Tung Yau, and Eric Zaslow,
  [*From Special Lagrangian to Hermitian--Yang--Mills via Fourier--Mukai
  Transform*](https://arxiv.org/abs/math/0005118); and
- Eva Gevorgyan and Gor Sarkissian,
  [*Defects, Non-Abelian T-Duality, and the Fourier--Mukai Transform of the
  Ramond--Ramond Fields*](https://arxiv.org/abs/1310.1264).

These sources establish serious geometric and physical provenance. Under
their stated hypotheses, they connect dual-torus or T-dual sigma-model data
to Fourier--Mukai transformations of branes, bundles, or RR fields. They do
not construct QFMT's selected finite anyon wall, Hilbert-space encoding,
unitary gate, circuit, or device.

Gevorgyan--Sarkissian complete a differential-form/RR-field calculation at
their stated scope; their proposed non-Abelian K-theory lift is future work,
not a theorem this repository may import. That paper therefore strengthens
the worldsheet-defect/RR branch without closing QFMT's algebraic
derived-category or numerical-\(K\) gap.

## Typed distinctions

This branch keeps three notions of defect separate.

1. A **worldsheet or sigma-model topological defect** is a line interface in
   a two-dimensional sigma model whose defect equations implement a duality.
2. A **gapped categorical or anyon domain wall** is an interface between
   \(2+1\)-dimensional topological phases with fusion, braiding, and
   simple-label action.
3. An **operational quantum process** is an explicit unitary, isometry, or
   CPTP map on stated finite Hilbert or code spaces.

No arrow among these notions exists merely because all three can be called a
"defect." Every comparison needs its own typed construction and theorem.
Likewise, an RR polyform or cohomology class is not a qubit state.

## Branch dependency spine

```text
ST-0: primary-source and convention audit
   |
   +--> ST-1: integral cohomological Poincaré-kernel calculation
   |             |
   |             +--> comparison input for QFMT-FM-001
   |                  (not a proof of the derived theorem)
   |
   +--> ST-2: selected sigma-model defect and RR-field transform
                 |
                 +--> selected input for Rung 9
                 |
                 +--> ST-3: defect-decorated CMCM interface
```

There is no evidentiary edge from this branch to `QFMT-FIN-001`,
`QFMT-CMP-001`, `QFMT-REAL-001`, or `QFMT-DEFECT-001`. Such an edge may be
added only after a separately reviewed comparison theorem is stated and
proved.

## ST-0 — Primary-source reconstruction

The source audit must freeze:

- original and dual targets and all regularity hypotheses;
- the correspondence space and both projections;
- orientation and fiber-integration conventions;
- the Poincaré or defect line bundle and its curvature;
- \(B\)-field, gauge-invariant curvature, and twisting conventions;
- grading, signs, normalizations, and the precise RR-field source and target;
- the exact meaning of "topological defect" in the selected sigma model; and
- the hypotheses under which the group action is free or has no isotropy.

The audit will distinguish an abelian dual-torus specialization from the
non-Abelian construction in Gevorgyan--Sarkissian. It will not silently use a
non-Abelian theorem as a theorem about the elliptic benchmark.

Planned artifact: `spec/STRING_T_DUALITY_SOURCE_AUDIT.md`.

## ST-1 — Integral cohomological Poincaré transform

The first Lean-feasible target is a kernel-derived cohomological calculation.
It is designed to sit strictly between the current matrix algebra and the
full geometric/derived theorem.

Let the integral exterior algebra have normally ordered degree-one generators

\[
e_1<e_2<\widehat e_1<\widehat e_2,
\]

and define

\[
\omega=e_1\wedge e_2,\qquad
\widehat\omega=\widehat e_1\wedge\widehat e_2,\qquad
F=e_1\wedge\widehat e_1+e_2\wedge\widehat e_2.
\]

Freeze the source and dual orientations by
\(\int_E\omega=\int_{\widehat E}\widehat\omega=1\). Put
\(a_i=e_i\wedge\widehat e_i\). With the displayed generator order,

\[
F\wedge F=-2\,\omega\wedge\widehat\omega.
\]

Rather than divide by two over \(\mathbb Z\), define the integral kernel
class by

\[
K_F:=(1+a_1)(1+a_2)
  =1+F-\omega\wedge\widehat\omega.
\]

After extension of scalars to \(\mathbb Q\), this is the truncated
\(e^F=1+F+F^2/2\). No division is needed in the formal integral definition.
Define fiber integration by extracting the coefficient of the normally
ordered source volume:

\[
T_F(\alpha)
 :=\int_E K_F\wedge\alpha.
\]

The exact target is

\[
T_F(1)=-\widehat\omega,\qquad
T_F(\omega)=1,
\]

and hence

\[
T_F(r+d\omega)=d-r\widehat\omega.
\tag{ST-cohomological-FM}
\]

### `QFMT-COHFM-001`

**Conjecture.** In a project-local integral exterior-algebra model with the
orientation and generator order above, the kernel transform \(T_F\) satisfies
equation (ST-cohomological-FM), and its matrix in the ordered bases
\((1,\omega)\) and \((1,\widehat\omega)\) is

\[
\begin{pmatrix}0&1\\-1&0\end{pmatrix}.
\]

Upgrade requires a placeholder-free Lean theorem, direct examples, an axiom
audit, and an independent sign calculation. The planned file is
`formal/QFMT/PoincareCohomology.lean`.

A stretch theorem will construct the reverse transform with the dual
orientation and prove that the two selected matrices compose to \(-I\), then
to \(I\) at fourth power. The reverse kernel, projection order, and
inversion/shift interpretation must be checked against the geometric
convention before that theorem is named as a Fourier--Mukai inverse.

This theorem would derive the selected matrix from a Poincaré-curvature
kernel rather than assume it. It still would not construct
\(D^b\operatorname{Coh}(E)\), the normalized algebraic Poincaré bundle,
Grothendieck--Riemann--Roch, the Chern-character comparison, numerical
\(K_0\), or the induced derived Fourier--Mukai functor. Therefore it would
not by itself upgrade `QFMT-FM-001` or turn Rung 1 into `PASS`.

Before implementation, an algebraic-geometry review must confirm the chosen
integral bases, normalized Poincaré first Chern class, projection order, dual
orientation, and Todd/GRR normalization. Mathlib reconnaissance must also
decide whether its exterior-algebra basis API can express the coefficient
map cleanly; a small project-local bitset exterior algebra is acceptable only
if its antisymmetry and basis laws are themselves proved and it is described
as an invariant-cohomology model.

## ST-2 — Sigma-model defect and RR-field transform

The source-audit target has the schematic correspondence

\[
X \xleftarrow{\;p\;} Q \xrightarrow{\;\widehat p\;} \widehat X
\]

with a defect line bundle or gauge-invariant curvature \(\mathcal F\) on
\(Q\). After the exact twisted complexes and conventions are frozen, the
candidate RR transform has pull--kernel--push form

\[
\mathcal T_{\mathcal F}(G)
  =\widehat p_*\!\left(e^{\mathcal F}\wedge p^*G\right).
\tag{ST-RR}
\]

The displayed formula records the intended shape only. The source audit must
fix whether \(G\) denotes a differential form, twisted-cohomology class,
differential-cohomology class, or another object; it must also fix the
orientation, degree shift, normalization, and signs.

### `QFMT-STDEF-001`

**Speculation.** A selected worldsheet line defect constructed from frozen
correspondence-space and line-bundle data satisfies the required sigma-model
topological-defect equations and implements the selected T-duality.

Upgrade to **Conjecture** requires one exact sigma-model source, target,
defect object, regularity hypothesis list, and proposition. A literature
citation alone does not create a repository-local proof.

### `QFMT-RRFM-001`

**Speculation.** For the same selected defect, its induced action on the
precisely typed RR object agrees with equation (ST-RR).

Upgrade to **Conjecture** requires the completed ST-0 audit and exact
source/target complexes. Upgrade beyond Conjecture requires a proof or a
deterministic symbolic certificate at the scope actually claimed.

The Leung--Yau--Zaslow transform supplies a complementary mirror-symmetry
direction: specialize their dual-flat-torus construction to the selected
elliptic/SYZ setting and compare its brane/bundle transform with the same
Poincaré convention. That specialization needs its own source audit before it
receives a claim ID.

## ST-3 — CMCM integration contract

QFMT and the CMCM repositories meet most naturally at decorated worldsheet
semantics, but the bridge is not present today.

The existing CMCM implementation supplies:

- an algebraic `Cob₂` generators-and-relations source;
- lawful monoidal and symmetric quotients;
- packaged strong monoidal, braided `TQFT2d` functors;
- commutative-Frobenius universal-property infrastructure;
- finite diagonal surface-word evaluations;
- a first geometric cobordism substrate; and
- ribbon-category input-side identities.

It does **not** currently supply a bordism category whose surfaces carry
sigma-model phase regions, defect lines, junction labels, or RR fields.
Its diagonal finite-state Frobenius example is not the conventional
finite-group Dijkgraaf--Witten state-sum theory, and neither it nor the ribbon
layer constructs QFMT's anyon wall.

The candidate extension is a defect-decorated source and theory

\[
\operatorname{Cob}^{\mathrm{def}}_2(\mathcal B,\mathcal D)
 \xrightarrow{\;Z_{\mathrm{def}}\;} \mathcal C,
\]

where region labels \(\mathcal B\), line labels \(\mathcal D\), junction
data, gluing, tensor product, and equivalence are all explicit. The required
comparison would:

1. embed or recover the undecorated CMCM source;
2. represent the selected Poincaré/T-duality interface by a line label;
3. prove that fusion of selected defect labels matches the declared kernel
   composition at the invariant being retained; and
4. prove that the induced charge action agrees with `QFMT-COHFM-001` or the
   later RR-field theorem.

### `QFMT-CMCMDEF-001`

**Speculation.** A defect-decorated extension of the pinned CMCM source admits
a packaged theory in which the selected T-duality defect has the declared
cohomological or RR-field action.

Upgrade to **Conjecture** requires an exact pinned CMCM commit, a defined
decorated source category, target category, line-defect object, functor, and
comparison proposition. No claim is made that the existing
`toSymmetricTQFT2d` is already defect-decorated or that its ordinary functor
is a sigma-model realization.

The sigma-model and \(2+1\)-dimensional anyon-wall branches remain separate.
A later theorem may connect them, but shared categorical vocabulary is not
such a theorem.

## Branch exit and rollback rules

The branch records a successful intermediate result when it produces either:

- the Lean-verified integral cohomological transform;
- a source-faithful reconstruction of one selected sigma-model defect/RR
  transformation; or
- a precise obstruction showing why the selected comparison cannot be made.

It must stop or reclassify when:

- a sign or degree convention cannot be reconciled;
- fiber integration or twisting is ill-typed;
- a source theorem requires hypotheses absent from the selected benchmark;
- only an action on cohomology is available but prose claims an action on
  derived objects or states;
- the CMCM source lacks the decorations required by the claim; or
- a sigma-model interface is being relabeled as an anyon wall or quantum gate
  without a separate comparison theorem.
