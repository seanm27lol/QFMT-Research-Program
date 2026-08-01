# Categorified Langlands and quantum-Fourier horizon

Status: literature-audited research horizon plus algebraic corridor preview;
no finite-rung promotion

This note records a real but higher-categorical meeting point among QFMT,
CMCM, factorization homology, character stacks, and quantum geometric
Langlands. It corrects a dimensional ambiguity that would otherwise inflate
the present project:

> A rigorous higher-categorical quasicoherent character-stack theory exists
> and glues through factorization homology. It is not the ordinary
> Atiyah-style \(2\mathrm{Cob}\to\mathrm{Vect}\) theory, and it is not by
> itself the full nilpotent-support Betti-Langlands field theory.

Nothing in this note completes QFMT Rung 1, unlocks QFMT Rung 2, completes
CMCM's geometric-cobordism rung, or constructs the selected geometric
finite-shadow comparison, label-register encoding, circuit, defect, or
physical comparison. The repository does now construct the narrower
actual-character cyclic quantum-double label algebra and its transported
coordinate quarter-turn.

The repository now contains an **Abelian QFM Corridor** preview: an integral
cohomological Poincaré-kernel transform, a project-local quantum-torus
automorphism, an algebraically normalized finite DFT/Weyl realization, its
\(1/\sqrt n\)-normalized unitary on the explicit cyclic Hilbert space, an
actual-character cyclic quantum-double label model, and a phase-forgetting
CMCM finite diagonal Frobenius shadow all carry the same quarter-turn of
coordinates or labels. Each link is checked at its stated type.
There is no theorem identifying this corridor with the global nonabelian
quantum geometric Langlands correspondence, a category-valued
factorization-homology theory, a geometric Fourier--Mukai functor, the
geometric-to-quantum-double comparison `QFMT-CMP-001`, a label-register
encoding, a circuit or physical process, or the smooth oriented bordism
category.

## 1. Four theories that must remain distinct

### 1.1 Ordinary two-dimensional TQFT

An ordinary oriented two-dimensional TQFT is a symmetric monoidal functor
from an oriented bordism category to a one-category such as vector spaces or
modules. A closed surface is a bordism
\(\varnothing\to\varnothing\), hence evaluates to an endomorphism of the
monoidal unit, not to a dg category.

This is the level closest to the present CMCM algebraic theory. CMCM currently
has an algebraic generators-and-relations source, monoidal and symmetric
quotients, commutative-Frobenius semantics, and concrete surface-word
evaluations. It does not yet prove that its source is equivalent to the
geometric oriented smooth bordism category.

### 1.2 Quasicoherent character-stack factorization theory

For a derived mapping stack

\[
\operatorname{Loc}_G(M):=\operatorname{Map}(M,BG),
\]

the quasicoherent theory described by Ben-Zvi--Nadler assigns, at its
higher-categorical levels,

\[
\begin{aligned}
M_2&\longmapsto QC(\operatorname{Loc}_G(M_2)),\\
M_1&\longmapsto
  QC(\operatorname{Loc}_G(M_1))\text{-}\mathrm{mod},\\
M_0&\longmapsto
  \bigl(QC(\operatorname{Loc}_G(M_0))\text{-}\mathrm{mod}\bigr)
  \text{-}\mathrm{mod}.
\end{aligned}
\]

Here “\(\mathrm{mod}\)” denotes a higher category of module categories, not
an ordinary module category that can be inserted into CMCM's current
`ModuleCat ℤ` target. Cutting and gluing are expressed by relative tensor
products. This is a rigorous higher-categorical excision statement, but the
category-on-surface indexing is not the ordinary Atiyah two-dimensional
indexing.

For a complex reductive \(G\) in the cited characteristic-zero setting, with
\(\operatorname{Rep}(G)\simeq QC(BG)\) understood as the presentable
derived/dg representation category rather than the abelian category of
finite-dimensional representations, the factorization-homology calculation
has the form

\[
\int_M\operatorname{Rep}(G)
\simeq QC(\operatorname{Loc}_G(M)).
\]

For comparison, the standard dimension-indexed extended two-dimensional TFT
associated with a perfect stack \(X\) has the indexing

\[
\mathrm{pt}\mapsto QC(X),\qquad
S^1\mapsto QC(LX),\qquad
\Sigma\mapsto
\Gamma(\operatorname{Map}(\Sigma,X),\mathcal O).
\]

These two displays are related, but they are not the same assignment with
degrees renamed.

### 1.3 Character field theory

For an affine algebraic group \(G\) over a characteristic-zero field,
Ben-Zvi--Gunningham--Nadler construct a rigorous extended oriented
two-dimensional character field theory with

\[
\mathrm{pt}\mapsto D(G),\qquad
S^1\mapsto D(G/G),\qquad
\Sigma\mapsto
C_*^{BM}(\operatorname{Loc}_G(\Sigma)).
\]

This is a useful model of how a categorified point value and a category-valued
circle reduce to a chain-complex-valued closed-surface invariant. It does not
identify a surface directly with \(QC(\operatorname{Loc}_G(\Sigma))\).

### 1.4 Betti-Langlands spectral categories

The spectral category relevant to Betti geometric Langlands is not generally
plain \(QC(\operatorname{Loc}_{\check G}(M))\). It includes a nilpotent
singular-support condition, expressed in common formulations by
\(\operatorname{IndCoh}_{\mathcal N}\) or, on compact objects,
\(\operatorname{DCoh}_{\mathcal N}\).

Betti spectral gluing proves a precise Verlinde/Hochschild gluing result for
the compact \(\operatorname{DCoh}_{\mathcal N}\) category; any Ind-completed
formulation requires its separately stated passage to
\(\operatorname{IndCoh}_{\mathcal N}\). That is substantial evidence for
field-theoretic structure, but it does not turn the plain quasicoherent
assignment into the full Betti-Langlands category, nor does it supply CMCM
with a Lean construction of geometric smooth gluing.

## 2. Three precise meanings of “quantum Fourier”

The phrase “quantum Fourier--Mukai transform” is not one established object.
At least three rigorous constructions are relevant, with different types.

### 2.1 Fourier duality for twisted differential operators

Polishchuk--Rothstein construct Fourier transforms for special
\(D\)-algebras on dual abelian varieties, including twisted differential
operators. For a nondegenerate twisting class \(\mu\), their convention gives
a dual twisting of the form

\[
D_\mu\longmapsto D_{-\mu^{-1}}.
\]

After choosing a principal self-duality and a scalar coordinate, this is the
source of a reciprocal-level formula such as \(k\mapsto-1/k\). The sign,
polarization, and normalization cannot be discarded. The abelian elliptic
specialization is a credible QFMT bridge, but it is not the general
nonabelian quantum geometric Langlands equivalence.

### 2.2 Punctured-torus quantum Fourier automorphism

Brochier--Jordan construct the elliptic double \(E_H\) of a quasitriangular
Hopf algebra \(H\). Its punctured-torus mapping-class-group action contains an
algebra automorphism they explicitly call the **quantum Fourier transform**.
For \(H=U_q(\mathfrak g)\), it degenerates to the classical Fourier transform
on \(D(\mathfrak g)\) as \(q\to1\).

This is the sharpest immediate QFMT research target in this literature:
topology supplies the modular \(S\)-operation, and the transform is an
explicit algebra automorphism rather than a naming analogy. It is still not a
quantum-computing circuit or a finite Hilbert-space QFT.

Ben-Zvi--Brochier--Jordan identify the punctured-torus factorization-homology
category for \(\operatorname{Rep}_q(G)\) with modules for quantum differential
operators and explain its elliptic modular/difference-Fourier symmetry
topologically.

The local file `formal/QFMT/QuantumTorus.lean` now proves a deliberately
smaller algebraic analogue. For a commutative ring \(R\), a unit \(q\), and
finitely supported coefficients on \(\mathbb Z^2\), it constructs

\[
e_{(a,b)}e_{(c,d)}
  =q^{-bc}e_{(a+c,b+d)}
\]

and the exact algebra automorphism

\[
\mathcal S_q(e_{(a,b)})=q^{ab}e_{(b,-a)}.
\]

The defining \(UV=qVU\) relation, inverse, generator images, square on basis
terms, and fourth-power law are Lean-verified. This local result is
`QFMT-QTORUS-ALG-001`; it does not identify the algebra with a selected
elliptic double or prove the broader `QFMT-QTORUS-001`.

The companion file `formal/QFMT/FiniteFourier.lean` uses Mathlib's
algebraically normalized positive-exponent inverse DFT to prove

\[
F(U_aV_b)F^{-1}=\chi(ab)U_bV_{-a}
\]

for every nonzero modulus. It checks the \(n=2\) and sign-sensitive \(n=3\)
benchmarks, and proves that the quadratic rephasing equation \(2c=-1\) has a
solution for odd moduli and no solution for even moduli. This is an exact
finite complex-linear theorem, not a unitary-normalization or physical-gate
claim.

The separate file `formal/QFMT/FiniteFourierUnitary.lean` uses the explicit
Hilbert space `EuclideanSpace ℂ (ZMod n)` and the \(1/\sqrt n\)-normalized
positive-exponent matrix. Character orthogonality proves that the matrix is
unitary; its bundled linear isometry preserves norms and inner products and
obeys the same phased Weyl conjugation law. This is the narrow
`QFMT-FINQFT-001` operational certificate for that finite cyclic register,
not a construction of geometric Fourier--Mukai provenance, a
label-register encoding or geometric comparison square, a compiled circuit,
hardware, physical defect, or topological protection.

The file `formal/QFMT/QuantumDoubleLabels.lean` now provides the independent
actual-character label type

\[
A_n=\operatorname{AddChar}(\mathbb Z/n\mathbb Z,\mathbb C)
       \times \mathbb Z/n\mathbb Z,
\]

the additive coordinate equivalence
`finiteChargeToQuantumDoubleLabel n`, and the transported quarter-turn
`quantumDoubleQuarterTurn n`. Vacuum, fusion, duality, square, and
fourth-power laws are Lean-verified. The same file proves that the Weyl
coefficient is the corresponding twist scalar. For general nonzero \(n\),
the quarter-turn inverts twist and the symmetric mutual-monodromy
(double-braiding) scalar; it does not construct categorical braiding. At
\(n=2\), inverse phases equal the original phases, so the label map preserves
the frozen twist and mutual-monodromy tables. These are
`QFMT-QDLABEL-001`, `QFMT-QDMODDATA-001`, `QFMT-QDCOORD-001`, and the
label-level `QFMT-ANY-001`.

This coordinate-to-label theorem is not a state-space equivalence. The
verified cyclic Fourier Hilbert space
\(H_{\mathrm{cyc}}(n)=\ell^2(\mathbb Z/n\mathbb Z)\) has dimension \(n\),
whereas the unconstructed formal label register
\(H_{\mathrm{lab}}(n)=\ell^2(A_n)\) has dimension \(n^2\). No encoding arrow
between these two spaces is defined.

### 2.3 Quantum Betti Langlands and 2-Fourier--Mukai

The quantum Betti proposal compares twisted automorphic sheaves with singular
support in the global nilpotent cone,
\(\operatorname{Shv}_{\kappa,\mathrm{Nilp}}(\operatorname{Bun}_G(X))\),
with the factorization homology

\[
\int_X\operatorname{Rep}_q(\check G).
\]

The level is a dualizable bilinear datum; for a simple group, scalar formulas
are convention-dependent and can include the lacing number, critical/Coxeter
shift, and normalization. It should not be frozen globally as
\(k^\vee=-1/k\) without the exact convention.

Recent progress sharpens the status:

- Chen--Zhao calculate the factorization homology of the quantum torus and
  prove a version of the quantum Betti conjecture for tori.
- Bogdanova constructs the quantum Betti Langlands functor via Whittaker
  coefficients and proves compatibility with a 2-Fourier--Mukai equivalence
  between sheaves of categories over gerbe 2-stacks. The paper describes the
  constructed functor as expected to be an equivalence; compatibility is not
  permission to report the full general equivalence as proved there.

The 2-Fourier--Mukai equivalence in this statement is a genuine categorified
Fourier--Mukai structure. It is nevertheless different from the elliptic
rank--degree matrix, the Brochier--Jordan algebra automorphism, and the
quantum-computing discrete Fourier transform.

## 3. Exact relationship to CMCM

The current CMCM path is one-categorical:

```text
algebraic Cob₂ words
  -> monoidal quotient
  -> symmetric quotient
  -> ordinary functor into ModuleCat ℤ
  -> scalar/module-map surface evaluations
```

Its `TQFT2d` record packages an ordinary functor together with strong
monoidal and braided structure. The source is an algebraic presentation, and
the target is a one-category. At the QFMT-pinned CMCM revision
`7fd53c60217c271436168e42e56bfb594efc0064`, the geometric prelude now
includes smooth tangent-orientation data, a verified
boundary-parametrized cylinder, a homeomorphism from the stored
parametrization to the model-theoretic boundary, a bundled smooth
`BoundaryCollar`, and the convention that incoming boundary orientations are
reversed while outgoing orientations are retained. It further constructs the
compact pushout in `TopCat` of two collared cobordisms along their common
parametrized seam. The canonical inclusions are injective; cross-piece
equalities are exactly the unique seam identifications; the outer boundary is
injective; and the descent, uniqueness, collar-zero, and seam-orientation
laws are proved. The glued carrier is compact, Hausdorff, and second
countable.

Those collars are supplied as fields of bundled data. CMCM does not yet
prove that every compact surface admits one, construct a collar for its
cylinder, give the model-theoretic boundary subtype a smooth-manifold
structure, prove the topological pushout locally Euclidean with boundary,
equip it with a compatible smooth structure, prove smooth composition,
identity, or associativity laws, form a diffeomorphism-class bordism category,
or compare that geometric source with its algebraic
generators-and-relations source.

The character-stack path is higher-categorical:

```text
surface / stratified surface
  -> derived mapping stack Loc_G(-)
  -> QC, IndCoh_N, or Rep_q factorization homology
  -> dg category / module higher category
  -> selected trace, Hochschild, K-theoretic, or homological invariant
```

Consequently the literature does not invalidate CMCM's geometric rung. It
shows that CMCM should eventually have two separate extensions:

1. **geometric-source completion** -- construct the oriented smooth bordism
   category and compare it with the existing algebraic source; and
2. **categorified-target extension** -- define an appropriate higher/Morita
   target and then a separately proved invariant-extraction or
   decategorification map.

A possible comparison square is

\[
\begin{CD}
\text{higher character-stack theory}(M)
  @>{\text{gluing}}>>
\text{higher character-stack theory}(M')\\
@V{\mathcal I}VV @VV{\mathcal I}V\\
\text{CMCM-compatible invariant}(M)
  @>>{\text{gluing}}>
\text{CMCM-compatible invariant}(M'),
\end{CD}
\]

where \(\mathcal I\) must be selected explicitly: Grothendieck group,
Hochschild homology, Borel--Moore chains, Euler characteristic, or another
functor. No generic “decategorification” arrow may be assumed.

A type-correct CMCM-facing theorem template first requires the following
choices:

- a categorified field theory \(Z\) with a stated higher bordism source;
- a named symmetric-monoidal one-categorical sector
  \(\mathcal B_Z\), obtained by an explicit codimension/hom-category
  truncation or dimensional reduction of that source;
- an induced ordinary symmetric-monoidal functor
  \(Z_1:\mathcal B_Z\to\mathcal H_Z\);
- a symmetric-monoidal invariant-extraction or shadow functor
  \(\mathrm{Sh}:\mathcal H_Z\to C\) into an ordinary symmetric monoidal
  category \(C\); and
- a symmetric-monoidal comparison functor
  \(i:\mathrm{Cob2SymmetricObj}\to\mathcal B_Z\).

For a standard dimension-indexed extended two-dimensional theory, this
sector may already be the relevant bordism one-category. For a
category-on-surface higher theory it is additional structure; the raw higher
theory cannot be inserted directly into the ordinary composite below.

The extracted pair-of-pants, cap, copair-of-pants, and cup maps should first
be packaged as

\[
A_{\mathrm{Sh}}:\operatorname{CommFrobeniusData}(C).
\]

Only after those choices are constructed does the bridge theorem become the
monoidal natural isomorphism

\[
i\mathbin{\gg}Z_1\mathbin{\gg}\mathrm{Sh}
\;\cong\;
A_{\mathrm{Sh}}.\mathrm{toCob2SymmetricFunctor}.
\]

Here the comparison is between the functors together with their specified
strong symmetric-monoidal/braided structure, not merely an equality of bare
underlying functors.

CMCM's proved universal equivalence between strong braided functors out of
its symmetric algebraic source and commutative Frobenius data would classify
the ordinary right-hand side. It does not construct \(Z\), the
one-categorical sector, \(Z_1\), \(\mathrm{Sh}\), or \(i\), and it does not
replace the missing comparison between CMCM's algebraic source and the
geometric oriented bordism category.

There is now one checked, much narrower ordinary shadow. Through the CMCM
revision pinned by QFMT's Lake dependency,
`formal/QFMT/FiniteFrobeniusShadow.lean` indexes the finite diagonal
commutative Frobenius datum by
\((\mathbb Z/n\mathbb Z)^2\). The modular quarter-turn relabels its delta
basis, gives an isomorphism of Frobenius data and of the interpreted algebraic
symmetric theory, and every connected genus word evaluates to \(n^2\) times
the unit identity. The explicit \(n=2\) and \(n=3\) values are \(4\) and \(9\).

This is `QFMT-CMCMFIN-001`, not `QFMT-CATDEC-001`. It is an ordinary
one-categorical Frobenius theory, receives labels rather than a
factorization-homology category, and forgets the central coefficient phase in
both the quantum-torus and finite Weyl formulas.

There is also a distinct checked ordinary-topological sewing result.
`formal/QFMT/TopologicalChargeGluing.lean` uses CMCM's compact Hausdorff
second-countable seam pushout to identify continuous fields valued in the
discrete modular charge space with pairs of continuous fields on the pieces
that agree on the seam. The restriction/gluing equivalence is equivariant for
the finite Poincaré quarter-turn, and the discrete integral-to-modular
reduction square remains compatible after sewing, including the `ZMod 0`
edge case.

This is `QFMT-CMCMGLUE-001`, not `QFMT-CATDEC-001` or
`QFMT-CMCMDEF-001`. It is the universal mapping property of an ordinary
`TopCat` pushout with a discrete target. It is not factorization homology, a
smooth gluing theorem, a defect or state-space TQFT, geometric
Fourier--Mukai provenance, or the program's topological certificate.

### `QFMT-CATDEC-001`

**Speculation.** A selected higher character-stack or quantum-character-stack
theory admits a precisely defined invariant-extraction functor whose gluing
maps compare with a stated extension of the CMCM algebraic surface theory.

Upgrade to **Conjecture** requires a pinned CMCM commit, the exact higher
source and target, the named codimension/hom-category truncation or
dimensional reduction, induced ordinary functor, one selected extraction
functor, a common comparison target, and a commuting proposition. The current
CMCM `TQFT2d` record is not a higher target.

## 4. Exact relationship to QFMT

The present QFMT theorem spine remains the finite elliptic rank--degree
benchmark. The Langlands literature supplies three future comparison
directions, not shortcuts:

1. compare the integral cohomological Poincaré calculation with the abelian
   twisted-\(D\)-algebra transform;
2. construct a selected punctured-torus elliptic-double model and compute its
   mapping-class \(S\)-automorphism; and
3. prove an invariant-extraction theorem from a torus/quantum-character
   category to an explicitly retained finite or integral shadow.

### 4.1 The Abelian QFM Corridor preview

The checked part of the current corridor is:

```text
integral exterior kernel             twisted Laurent algebra
T_F(r+dω)=d-rω̂                      S_q(e_(a,b))=q^(ab)e_(b,-a)
          |                                      |
          +--------- shared quarter-turn --------+
                             |
             +---------------+------------------+
             |               |                  |
 finite DFT/Weyl       actual-character     CMCM diagonal shadow
 conjugation           label algebra        δ_x ↦ δ_(Sx)
 χ(ab)U_bV_(-a)        W_n(χ_e,m)           Z(Σ_g)=n²
             |
 normalized cyclic unitary on H_cyc(n), dimension n
 ‖Fψ‖=‖ψ‖, ⟪Fψ,Fφ⟫=⟪ψ,φ⟫

 formal label register H_lab(n)=ℓ²(A_n), dimension n²
 QFMT-LAB-001: Conjecture; no encoding arrow from H_cyc(n)

 separate ordinary-topological precursor:
 Cont(CMCM seam pushout, A_n) ≃ seam-compatible fields on the pieces
 restriction/gluing commutes with S_n and integral-to-modular reduction
```

The vertical phrase “shared quarter-turn” means equality of the explicitly
retained coordinate or exponent action. It does not mean equality of the
derived, deformed, finite-linear, and Frobenius objects. In particular, the
CMCM arrow forgets the central phase.

The release title **Fully Realized Selected-Case QFMT** is reserved until one
selected case has all five certificates:

1. a mathematical/geometric construction and invariant comparison;
2. a quantum-algebraic deformation and Fourier automorphism;
3. an operational finite encoding and unitary, isometric, or CPTP process;
4. a topological bordism, factorization-homology, or defect gluing theorem at
   the correct categorical level; and
5. checked comparison maps joining those four layers.

The corridor supplies a mathematical invariant-model calculation, a local
quantum-algebraic certificate, a narrow finite-cyclic-register operational
certificate, an ordinary phase-forgetting TQFT shadow, and a narrow
discrete-field topological sewing precursor. The last result is not the
topological certificate in item 4. The corridor does not yet supply the actual
geometric provenance, the higher-topological certificate, or the full
comparison joining the selected layers.

### `QFMT-QTORUS-001`

**Speculation.** For a frozen quasitriangular Hopf algebra \(H\), elliptic
double \(E_H\), mapping-class lift, and invariant extraction, the
Brochier--Jordan quantum Fourier automorphism induces the selected QFMT
matrix or a precisely stated deformation of it.

Upgrade to **Conjecture** requires fixing \(H\), its ground ring and
factorizability/ribbon hypotheses, the exact automorphism, source and target
invariant, bases, \(q\)-specialization, and equality. A shared
\(\widetilde{SL_2(\mathbb Z)}\) symbol is not a comparison theorem.

## 5. Evidence-gated research fork

```text
checked Abelian corridor preview
  |-- QFMT-COHFM-001
  |-- QFMT-QTORUS-ALG-001
  |-- QFMT-FINDFT-001
  |-- QFMT-FINQFT-001
  |-- QFMT-QDLABEL-001
  |-- QFMT-QDMODDATA-001
  |-- QFMT-QDCOORD-001
  |-- QFMT-QDCHECK-001
  |-- QFMT-CMCMFIN-001
  `-- QFMT-CMCMGLUE-001

LG-0  source/type audit for the broader literature comparisons
  |
  +--> LG-1  abelian elliptic twisted-D-algebra specialization
  |             |
  |             +--> compare with QFMT-COHFM-001 and QFMT-FM-001
  |
  +--> LG-2  punctured-torus elliptic double and quantum Fourier automorphism
  |             |
  |             +--> QFMT-QTORUS-001 invariant comparison
  |
  +--> LG-3  selected torus factorization-homology model
                |
                +--> QFMT-CATDEC-001 CMCM-compatible extraction
```

`LG-0` must record exact versions, conventions, theorem numbers, and whether
each cited result is a theorem, conjecture, constructed functor, or expected
equivalence. No branch edge reaches a finite operational process without a
separate encoding and unitarity/isometry/CPTP theorem.

## 6. Primary sources and scope

- David Ben-Zvi and David Nadler,
  [*Betti Geometric Langlands*](https://arxiv.org/abs/1606.08523).
  Source for the quasicoherent higher assignment and the Betti program;
  plain \(QC\) is not the complete nilpotent-support spectral category.
- David Ben-Zvi and David Nadler,
  [*Betti Spectral Gluing*](https://arxiv.org/abs/1602.07379).
  Proves nilpotent-support surface gluing; it does not construct the fully
  extended \((3+1)\)-dimensional theory.
- David Ben-Zvi, John Francis, and David Nadler,
  [*Integral Transforms and Drinfeld Centers in Derived Algebraic
  Geometry*](https://arxiv.org/abs/0805.0157).
  Source for derived tensor-product/integral-transform calculations and the
  standard dimension-indexed extended-two-dimensional comparison.
- David Ben-Zvi, Sam Gunningham, and David Nadler,
  [*The Character Field Theory and Homology of Character
  Varieties*](https://arxiv.org/abs/1705.04266).
  Constructs the extended oriented character field theory and its
  Borel--Moore surface value.
- David Ben-Zvi, Adrien Brochier, and David Jordan,
  [*Integrating Quantum Groups over
  Surfaces*](https://arxiv.org/abs/1501.04652).
  Constructs category-valued surface factorization homology and quantum
  character varieties; it describes the two-dimensional part of a
  prospective four-dimensional theory.
- Adrien Brochier and David Jordan,
  [*Fourier Transform for Quantum \(D\)-Modules via the Punctured Torus
  Mapping Class Group*](https://arxiv.org/abs/1403.1841).
  Source for the explicitly named quantum Fourier automorphism.
- Alexander Polishchuk and Mitchell Rothstein,
  [*Fourier Transform for
  \(D\)-Algebras*](https://arxiv.org/abs/math/9901009).
  Source for reciprocal duality of nondegenerate twisted differential
  operators on dual abelian varieties.
- Lin Chen and Yifei Zhao,
  [*The Quantum Torus as an
  \(\mathbb E_M\)-Category*](https://arxiv.org/abs/2511.18113).
  Calculates the quantum-torus factorization homology and confirms a version
  of the quantum Betti proposal for tori.
- Ekaterina Bogdanova,
  [*Quantum Betti Geometric Langlands
  Functor*](https://arxiv.org/abs/2606.29585).
  Constructs the functor and proves its 2-Fourier--Mukai compatibility; the
  general equivalence remains an expected conclusion in that paper.

## 7. Explicit nonclaims

This branch does not claim:

- that modern derived geometry has already been formalized in CMCM or Lean;
- that the quasicoherent theory is the full Betti-Langlands spectral theory;
- that a category assigned to a surface is an ordinary Atiyah
  \(2\mathrm{Cob}\to\mathrm{Vect}\) value;
- that factorization homology of \(\operatorname{Rep}_q(\check G)\) is a
  finite-dimensional, unitary, or fully extended four-dimensional theory in
  general;
- that the quantum Betti functor is a proved general equivalence merely
  because the functor and a compatibility theorem have been constructed;
- that the abelian reciprocal TDO parameter always equals \(-1/k\) without
  nondegeneracy, self-duality, sign, polarization, and normalization choices;
- that nonabelian quantum-Langlands dual levels always equal \(-1/k\)
  without lacing, critical-shift, and level conventions;
- that any cited quantum Fourier transform is a quantum-computing QFT;
- that this branch constructs conventional finite-group/cocycle
  Dijkgraaf--Witten theory; or
- that the higher categorical theory supplies QFMT's finite anyon wall,
  encoding, circuit, device, or current geometric Fourier--Mukai theorem;
- that the proved finite cyclic-register unitary supplies the
  \(n^2\)-dimensional quantum-double label-register encoding, geometric
  comparison, circuit, device, defect, or topological protection;
- that the bundled CMCM collar interface proves collar existence for every
  compact surface, constructs a collared cylinder, proves its compact
  Hausdorff second-countable topological seam pushout locally Euclidean or
  smooth, supplies smooth composition or a geometric bordism category, or
  compares that category with the algebraic source;
- that sewing continuous discrete modular-charge fields across that pushout
  is factorization homology, a defect or state-space TQFT, geometric
  Fourier--Mukai provenance, or a completed topological certificate; or
- that the Abelian QFM Corridor is a fully realized selected-case QFMT or a
  promotion of Rung 1 or Rung 2.

Rung 1 remains `RECLASSIFY`, and Rung 2 remains locked.
