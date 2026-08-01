# QFMT Rung-0 Specification

Version: 0.5

Status: frozen benchmark and theorem specification; no QFMT realization claimed

Authoritative claim register: [`spec/CLAIM_LEDGER.md`](spec/CLAIM_LEDGER.md)

Parallel string-theory research contract:
[`spec/STRING_T_DUALITY_BRANCH.md`](spec/STRING_T_DUALITY_BRANCH.md)

Parallel categorified-Langlands research horizon:
[`spec/CATEGORIFIED_LANGLANDS_HORIZON.md`](spec/CATEGORIFIED_LANGLANDS_HORIZON.md)

## 1. Purpose and evidence contract

This document fixes the first benchmark, its types, conventions, proposed
comparison, theorem targets, observables, falsifiers, and nonclaims. It is the
acceptance specification for rung 0. It is not evidence that the later
mathematical, compiler, or physical constructions exist.

Every factual or scientific assertion in this specification is attached to
exactly one repository evidence status:

- **Lean-verified**: the exact theorem builds under documented axioms;
- **Verified computation**: a deterministic checker validates the named
  artifact;
- **Experimental**: a preregistered observation from a physical device or
  system retains raw physical data and uncertainty analysis, and the declared
  analysis supports the claim;
- **Conjecture**: a precise mathematical or operational target is not yet
  proved in this repository; or
- **Speculation**: a motivating interpretation has no formal bridge.

Definitions, notation, and benchmark choices are specification decisions, not
evidence claims. External literature is provenance, not a substitute for a
local evidence artifact. The current ledger includes the Rung-0 scaffold and
reproducibility claims, the Rung-1 algebraic release, and separately labeled
conjectural and speculative branches. It contains no **Experimental** claim.
None of the verified algebraic results constructs the geometric
Fourier--Mukai, anyon, defect, categorified-Langlands, or physical bridge. A
status changes only when the ledger's stated upgrade gate is met.

## 2. Frozen benchmark

### 2.1 Geometry

The base field is \(k=\mathbb C\). Select the smooth projective plane cubic

\[
E:\quad y^2z=x^3-xz^2
\]

with origin \(O=[0:1:0]\). Let

\[
\widehat E := \operatorname{Pic}^0(E)
\]

and use the principal polarization

\[
\lambda_E:E\longrightarrow\widehat E,\qquad
x\longmapsto\mathcal O_E(x-O)
\]

only when an explicit self-duality is required. The curve, origin, and
polarization are fixed rather than left implicit. Their required smoothness
and elliptic-curve properties are the target
**Conjecture QFMT-GEO-001** until checked in a named artifact.

Plain-text audit form of the selected equation: `y²z = x³ − xz²`.

Why this curve:

1. it is an explicit reproducible complex elliptic curve;
2. it turns the general elliptic-curve rank--degree formula into one frozen
   theorem target; and
3. its chosen origin gives a normalized Poincaré bundle and a definite
   identification with its dual.

No later theorem may silently replace this curve, field, origin, or
polarization. Generalization to arbitrary elliptic curves is a separate
theorem.

### 2.2 Fourier--Mukai convention

Let

\[
\mathcal D_E := D^b\!\operatorname{Coh}(E),\qquad
\mathcal D_{\widehat E} := D^b\!\operatorname{Coh}(\widehat E).
\]

Choose a Poincaré line bundle
\(\mathcal P\in\operatorname{Coh}(E\times\widehat E)\) normalized by

\[
\mathcal P|_{\{O\}\times\widehat E}\simeq\mathcal O_{\widehat E},
\qquad
\mathcal P|_{E\times\{0\}}\simeq\mathcal O_E.
\]

With \(p_1:E\times\widehat E\to E\) and
\(p_2:E\times\widehat E\to\widehat E\), the transform is

\[
\Phi_{\mathcal P}(\mathcal F)
  :=Rp_{2*}\!\left(Lp_1^*\mathcal F\otimes^L\mathcal P\right).
\]

The direction \(E\to\widehat E\), the order of the projections, the
normalization, and the absence of an extra shift are frozen conventions.
Changing any of them requires a new benchmark version.

### 2.3 Numerical charges and matrix convention

Let

\[
N(E):=K_0^{\mathrm{num}}(E)
\]

be the numerical Grothendieck group. Use **column vectors in rank--degree
order**:

\[
\nu_E:N(E)\longrightarrow\mathbb Z^2,\qquad
\nu_E([\mathcal F])
  =\begin{pmatrix}\operatorname{rk}(\mathcal F)\\
                   \deg(\mathcal F)\end{pmatrix}.
\]

The required statement that rank and degree induce isomorphisms
\(N(E)\simeq\mathbb Z^2\) and
\(N(\widehat E)\simeq\mathbb Z^2\) is
**Conjecture QFMT-NUM-001** until checked locally. Use the same convention for
\(N(\widehat E)\). The selected target matrix is

\[
S_{\mathrm{FM}}
  :=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad
S_{\mathrm{FM}}\begin{pmatrix}r\\d\end{pmatrix}
  =\begin{pmatrix}d\\-r\end{pmatrix}.
\]

The theorem target is

\[
\nu_{\widehat E}\circ N(\Phi_{\mathcal P})
  =S_{\mathrm{FM}}\circ\nu_E.
\tag{FM}
\]

This is **Conjecture QFMT-FM-001** at rung 0. Its two mandatory sign anchors
are

\[
\Phi_{\mathcal P}(\mathcal O_E)\simeq k(0)[-1],
\qquad
\Phi_{\mathcal P}(k(x))\simeq\mathcal P_x.
\]

On numerical classes these send \((1,0)^T\) to \((0,-1)^T\) and
\((0,1)^T\) to \((1,0)^T\). A proof of a transposed or sign-changed matrix
does not satisfy the target unless the specification is versioned first.

The Lean-verified conditional bridge `QFMT-NUMBRIDGE-001` proves the
following strictly narrower implication. Given additive groups
\(K,\widehat K\), supplied additive equivalences
\(K\simeq\mathbb Z^2\) and \(\widehat K\simeq\mathbb Z^2\), and a supplied
additive map \(T:K\to\widehat K\), it is enough to check that the two
coordinate generators map to \((0,-1)\) and \((1,0)\). Those two hypotheses
determine the complete induced coordinate action and every modular reduction
triangle. The theorem does not construct \(N(E)\), \(N(\widehat E)\), either
coordinate equivalence, or \(N(\Phi_{\mathcal P})\); therefore
**QFMT-NUM-001** and **QFMT-FM-001** remain Conjecture.

The elementary matrix-order target

\[
S_{\mathrm{FM}}^2=-I,\qquad S_{\mathrm{FM}}^4=I
\]

is **Conjecture QFMT-MAT-001**. It is separate from the categorical
inverse/convolution/shift target **Conjecture QFMT-FM-002**. Proving the
matrix identities does not construct an inverse Fourier--Mukai kernel or a
natural isomorphism of functors.

### 2.4 First modulus

The first modulus is \(n = 2\). Set

\[
G:=\mathbb Z/2\mathbb Z,\qquad
\overline N_2(E):=N(E)/2N(E),
\qquad
\overline N_2(\widehat E):=N(\widehat E)/2N(\widehat E).
\]

Let \(\rho_E:N(E)\to\overline N_2(E)\) and
\(\rho_{\widehat E}:N(\widehat E)\to\overline N_2(\widehat E)\) be quotient
maps. The expected induced transform is

\[
\overline\Phi_{\mathcal P}:
\overline N_2(E)\longrightarrow\overline N_2(\widehat E),
\qquad
(\bar r,\bar d)\longmapsto(\bar d,\bar r).
\tag{finite-FM}
\]

Its construction and formula are
**Conjecture QFMT-FIN-001**.

Modulus \(2\) is chosen because it is the smallest nontrivial finite
benchmark and its reduced action is the electric--magnetic swap for
\(D(\mathbb Z_2)\). It also has a serious, deliberate limitation:

\[
-1=1\pmod 2,\qquad
\overline S_{\mathrm{FM}}^2=I.
\]

Thus this benchmark cannot distinguish \(S_{\mathrm{FM}}\) from
\(S_{\mathrm{FM}}^{-1}\), cannot recover the sign in \(-r\), and cannot
observe the integral order-four lift. Any claim that the mod-2 experiment
validates those integral facts is false by construction.

An odd modulus is not a drop-in replacement. For \(n>1\), freeze

\[
\zeta_n:=e^{2\pi i/n},\qquad
q_n(e,m):=\zeta_n^{em},\qquad
S_n(e,m):=(m,-e).
\]

The exact algebraic target is

\[
q_n(S_n(e,m))=q_n(e,m)^{-1}.
\tag{odd-twist}
\]

For every \(n>2\), the witness \((e,m)=(1,1)\) gives
\(q_n(S_n(1,1))=\zeta_n^{-1}\ne\zeta_n=q_n(1,1)\), so \(S_n\) does not
preserve this twist scalar. This calculation is
**Lean-verified QFMT-ODD-001** in
`formal/QFMT/QuantumDoubleLabels.lean`, with an independent exact-exponent
check in `models/quantum_double/enumerate_labels.py`.

The separate question whether the appropriate categorical target is
anti-braided, orientation reversing, an opposite theory, or something else
is **Speculation QFMT-ODDSEM-001**. The algebraic inverse-twist formula alone
does not select that semantics.

## 3. Three finite objects that must remain distinct

The following objects can have the same cardinality when \(n=2\), but they
are not definitionally or semantically interchangeable.

| Object | Type | Elements mean | Structure used here |
|---|---|---|---|
| finite numerical shadow | \(\overline N_2(E)=K_0^{\mathrm{num}}(E)/2K_0^{\mathrm{num}}(E)\) | parities of rank and degree | finite abelian group |
| geometric torsion | \(E[2](\mathbb C):=\ker([2]:E(\mathbb C)\to E(\mathbb C))\) | complex two-torsion points of the elliptic curve | finite abelian group |
| anyon labels | \(A_2=\widehat G\times G\) | electric character and magnetic flux labels of \(D(G)\) | fusion labels with twist and mutual-monodromy scalar data |

No map \(\overline N_2(E)\to E[2](\mathbb C)\) is used in rung 0. No equality among the
three objects is claimed. In particular, a coordinate bijection from
\(\overline N_2(E)\) to \(A_2\) is not a derived equivalence, a moduli
interpretation, or a correspondence between sheaves and anyons.

## 4. Anyon-label convention

Let

\[
\widehat G:=\operatorname{Hom}(G,U(1)).
\]

Fix the character isomorphism

\[
j:G\overset{\sim}{\longrightarrow}\widehat G,\qquad
j(e)(m)=(-1)^{em}.
\]

Use **electric first, magnetic second**:

\[
A_2:=\widehat G\times G,\qquad a=(\chi_e,m).
\]

In exponent coordinates, freeze the fusion and modular-data conventions

\[
(e,m)\otimes(e',m')=(e+e',m+m'),\qquad
q(e,m)=(-1)^{em},
\]

\[
b\bigl((e,m),(e',m')\bigr)
  =(-1)^{em'+e'm}.
\]

Here \(b\) is the symmetric mutual-monodromy, or double-braiding, scalar. It
is not by itself a categorical braiding morphism or braided category.

The candidate electric--magnetic label permutation is the typed map

\[
W_{\mathrm{EM}}:A_2\longrightarrow A_2,\qquad
W_{\mathrm{EM}}(\chi_e,m)
  :=\bigl(j(m),\,j^{-1}(\chi_e)\bigr).
\]

In exponent coordinates this is \((e,m)\mapsto(m,e)\). The target that this
map is an involutive automorphism of the \(D(\mathbb Z_2)\) fusion labels and
preserves their frozen twist and mutual-monodromy scalar data is now
**Lean-verified QFMT-ANY-001** in
`formal/QFMT/QuantumDoubleLabels.lean`; the retained four-label table is
checked independently. It is not a construction of a domain wall, a
categorical braiding, or a braided tensor autoequivalence.

For every nonzero \(n\), the formal prepass uses the signed lift
\[
W_n(\chi_e,m)=\bigl(j_n(m),-j_n^{-1}(\chi_e)\bigr).
\]
The minus sign disappears at \(n=2\). For \(n>2\), it is essential and causes
the proved inverse-twist and inverse-monodromy laws.

The project now has two explicit Lean maps at this coordinate/label level:

\[
\texttt{finiteChargeToQuantumDoubleLabel}_n:
  (\mathbb Z/n\mathbb Z)^2
    \overset{\sim}{\longrightarrow}
  \widehat{\mathbb Z_n}\times\mathbb Z_n
\]

and

\[
\texttt{quantumDoubleQuarterTurn}_n:
  \widehat{\mathbb Z_n}\times\mathbb Z_n
    \overset{\sim}{\longrightarrow}
  \widehat{\mathbb Z_n}\times\mathbb Z_n.
\]

They are additive equivalences for nonzero \(n\), and their commuting square
with the **defined coordinate map** `finitePoincareAction` is Lean-verified.
Neither map has domain \(\overline N_n(E)\) as a geometrically constructed
numerical-\(K\) quotient. Consequently they do not prove
**QFMT-FIN-001** or **QFMT-CMP-001**.

## 5. Typed object-and-arrow inventory

| Name | Domain | Codomain | Kind | Current evidence |
|---|---|---|---|---|
| \(\mathcal P\) | object of \(\operatorname{Coh}(E\times\widehat E)\) | -- | normalized kernel | **Conjecture QFMT-GEO-001** for the complete selected geometry |
| \(\Phi_{\mathcal P}\) | \(\mathcal D_E\) | \(\mathcal D_{\widehat E}\) | exact derived functor | **Conjecture QFMT-FM-001** for its stated numerical action |
| \(N(\Phi_{\mathcal P})\) | \(N(E)\) | \(N(\widehat E)\) | group homomorphism | **Conjecture QFMT-FM-001** |
| `inducedRankDegreeAction` | `NumericalCharge` | `NumericalCharge` | coordinate action induced by supplied additive coordinate equivalences and a supplied additive transform | definition; its two-generator determination theorem is **Lean-verified QFMT-NUMBRIDGE-001**, conditionally on those inputs |
| \(T_F\) | integral even exterior-algebra model of \(E\) | integral even exterior-algebra model of \(\widehat E\) | Poincaré-curvature kernel transform by wedge product and fiber integration | **Lean-verified QFMT-COHFM-001**; a cohomological precursor, not the derived functor |
| \(\rho_E\) | \(N(E)\) | \(\overline N_2(E)\) | quotient homomorphism | definition |
| \(\overline\Phi_{\mathcal P}\) | \(\overline N_2(E)\) | \(\overline N_2(\widehat E)\) | induced group homomorphism | **Conjecture QFMT-FIN-001** |
| `reduceCharge_numericalPoincareAction` | integral coordinate charge and \(n\) | equality of two finite coordinate charges | theorem that reduction commutes with the chosen formula | **Lean-verified QFMT-SCAFFOLD-001** |
| `finitePoincareTopIso n` | discrete `finiteChargeSpace n` | discrete `finiteChargeSpace n` | isomorphism in `TopCat` induced by the modular quarter-turn | **Lean-verified QFMT-CMCMGLUE-001**; coordinate topology only |
| `reduceChargeTopHom n` | discrete integral `numericalChargeSpace` | discrete `finiteChargeSpace n` | continuous coordinatewise reduction | **Lean-verified QFMT-CMCMGLUE-001** together with its Poincaré square |
| `finiteChargeFieldGluingEquiv n W V` | continuous maps from CMCM's seam pushout to `finiteChargeSpace n` | pairs of continuous maps on \(W,V\) agreeing on the seam | restriction/gluing equivalence | **Lean-verified QFMT-CMCMGLUE-001** for every \(n\), including `ZMod 0`; ordinary topological sewing only |
| \(j\) | \(G\) | \(\widehat G\) | chosen character isomorphism | definition |
| `finiteChargeToQuantumDoubleLabel n` | `FiniteCharge n` | `QuantumDoubleLabel n` | additive equivalence from an electric exponent and magnetic coordinate to an actual character label | **Lean-verified finite label algebra** for nonzero \(n\); no geometric provenance |
| `quantumDoubleQuarterTurn n` | `QuantumDoubleLabel n` | `QuantumDoubleLabel n` | transported additive label automorphism | **Lean-verified finite label algebra**; its twist and mutual-monodromy scalar laws are verified, but no categorical braiding is constructed |
| \(\iota_E\) | \(\overline N_2(E)\) | \(A_2\) | chosen coordinate bijection | definition conditional on **Conjecture QFMT-NUM-001** |
| \(\iota_{\widehat E}\) | \(\overline N_2(\widehat E)\) | \(A_2\) | chosen coordinate bijection | definition conditional on **Conjecture QFMT-NUM-001** |
| \(W_{\mathrm{EM}}\) | \(A_2\) | \(A_2\) | label permutation | definition; fusion, dual, order, twist, and mutual-monodromy properties are **Lean-verified QFMT-ANY-001** |
| \(U_{\mathrm{lab}}\) | \(H_{\mathrm{lab}}:=\ell^2(A_2)\) | \(H_{\mathrm{lab}}\) | linear extension of \(W_{\mathrm{EM}}\) | **Conjecture QFMT-LAB-001** until locally verified |
| \(\operatorname{Enc}_{\mathrm{in}}\) | \(H_{\mathrm{lab}}\) | \(H_{\mathrm{in}}\) | proposed linear isometry | unconstructed; part of **Speculation QFMT-REAL-001** |
| \(\operatorname{Enc}_{\mathrm{out}}\) | \(H_{\mathrm{lab}}\) | \(H_{\mathrm{out}}\) | proposed linear isometry | unconstructed; part of **Speculation QFMT-REAL-001** |
| \(U_{\mathrm{phys}}\) | \(H_{\mathrm{in}}\) | \(H_{\mathrm{out}}\) | proposed unitary or isometry | unconstructed; alternative in **Speculation QFMT-REAL-001** |
| \(\mathcal E_{\mathrm{phys}}\) | \(\mathsf{Dens}(H_{\mathrm{in}})\) | \(\mathsf{Dens}(H_{\mathrm{out}})\) | proposed CPTP map | unconstructed; alternative in **Speculation QFMT-REAL-001** |
| \(\mathfrak W_{\mathrm{EM}}\) | \(D(\mathbb Z_2)\) topological phase | \(D(\mathbb Z_2)\) topological phase | proposed invertible categorical defect/domain wall | unconstructed; **Speculation QFMT-DEFECT-001** |
| \(\mathfrak D_{\mathcal P}\) | selected sigma model with target \(X\) | selected T-dual sigma model with target \(\widehat X\) | proposed worldsheet topological defect | unconstructed and not yet fully typed; **Speculation QFMT-STDEF-001** |
| \(\mathcal T_{\mathcal F}\) | selected RR object on \(X\) | selected RR object on \(\widehat X\) | proposed pull--kernel--push transform induced by the worldsheet defect | unconstructed and not yet fully typed; **Speculation QFMT-RRFM-001** |
| \(Z_{\mathrm{def}}\) | proposed defect-decorated extension of the pinned CMCM source | selected symmetric monoidal target | proposed packaged decorated theory | unconstructed and not yet fully typed; **Speculation QFMT-CMCMDEF-001** |

The coordinate maps are

\[
\iota_E(\bar r,\bar d)=(j(\bar r),\bar d),\qquad
\iota_{\widehat E}(\bar r,\bar d)=(j(\bar r),\bar d).
\]

They are chosen bookkeeping maps. They do not arise from an encoding of
derived objects.

## 6. Exact comparison square

The Rung-2 mathematical headline is the commuting square

\[
\begin{CD}
\overline N_2(E) @>{\overline\Phi_{\mathcal P}}>>
  \overline N_2(\widehat E)\\
@V{\iota_E}VV @VV{\iota_{\widehat E}}V\\
A_2 @>{W_{\mathrm{EM}}}>> A_2 .
\end{CD}
\tag{comparison}
\]

Equivalently,

\[
\iota_{\widehat E}\circ\overline\Phi_{\mathcal P}
=W_{\mathrm{EM}}\circ\iota_E.
\]

This equality is **Conjecture QFMT-CMP-001** until the geometric induced
action and its comparison with the checked label map are constructed. The
coordinate-to-label square and complete four-row label table are now checked,
but they do not supply \(\overline\Phi_{\mathcal P}\). The target truth table
is:

| \((\bar r,\bar d)\) | finite FM output | anyon-coordinate output |
|---|---|---|
| \((0,0)\) | \((0,0)\) | vacuum \(\mapsto\) vacuum |
| \((1,0)\) | \((0,1)\) | electric \(\mapsto\) magnetic |
| \((0,1)\) | \((1,0)\) | magnetic \(\mapsto\) electric |
| \((1,1)\) | \((1,1)\) | composite \(\mapsto\) composite |

Passing this square proves only equality of two maps between four-element
label sets. It does not prove that \(\Phi_{\mathcal P}\) is physically
implemented.

### 6.1 Three independent bridge obligations

The remaining program has three distinct bridges, none of which is supplied
by the verified coordinate-to-label equivalence:

1. **Geometric-to-label bridge.** Construct the geometric finite descent
   \(\overline\Phi_{\mathcal P}\) and prove that the chosen maps from the
   numerical-\(K\) quotients to \(A_2\) make the comparison square commute.
   This is the unresolved content of **QFMT-FIN-001** and
   **QFMT-CMP-001**.
2. **Categorical-defect bridge.** Construct the relevant quantum-double
   category, a coherent categorical action, and an invertible defect or
   domain wall inducing the checked permutation on simple labels. Scalar
   twist and mutual-monodromy equalities do not construct categorical
   braiding. This remains **Speculation QFMT-DEFECT-001**.
3. **Physical/operational bridge.** Construct the intended label register,
   its encoding into an actual device or process, and a unitary, isometry, or
   CPTP map satisfying the operational square. This is not supplied by the
   categorical-defect bridge and remains **QFMT-LAB-001** followed by
   **Speculation QFMT-REAL-001**.

These obligations may inform one another, but no one of them can be used as
the proof of either of the others.

### 6.2 Cyclic Fourier space versus the planned label register

The verified normalized finite Fourier operator acts on

\[
H_{\mathrm{cyc}}(n):=\ell^2(\mathbb Z_n)
  \simeq \operatorname{EuclideanSpace}_{\mathbb C}(\operatorname{ZMod} n),
\qquad \dim H_{\mathrm{cyc}}(n)=n.
\]

The unconstructed label-register target in **QFMT-LAB-001** is instead

\[
H_{\mathrm{lab}}(n):=\ell^2(A_n),\qquad
A_n=\widehat{\mathbb Z_n}\times\mathbb Z_n,\qquad
\dim H_{\mathrm{lab}}(n)=n^2.
\]

The common exponent pair can index a Weyl operator on
\(H_{\mathrm{cyc}}(n)\) and a basis vector planned for
\(H_{\mathrm{lab}}(n)\), and their twist/phase scalars agree. That agreement
is not a Hilbert-space equivalence, label encoding, or construction of
\(U_{\mathrm{lab}}\). In particular, at \(n=2\) the verified cyclic Fourier
space has dimension two while the planned four-label register has dimension
four.

### 6.3 Conditional operational square

The label Hilbert space is only a formal linearization:

\[
H_{\mathrm{lab}}:=\ell^2(A_2).
\]

A future closed-system realization must supply actual Hilbert spaces,
isometric encodings, and a unitary or isometry with the typed equation

\[
\begin{CD}
H_{\mathrm{lab}} @>{U_{\mathrm{lab}}}>>
  H_{\mathrm{lab}}\\
@V{\operatorname{Enc}_{\mathrm{in}}}VV
@VV{\operatorname{Enc}_{\mathrm{out}}}V\\
H_{\mathrm{in}} @>{U_{\mathrm{phys}}}>>
  H_{\mathrm{out}} .
\end{CD}
\]

That is,

\[
U_{\mathrm{phys}}\circ\operatorname{Enc}_{\mathrm{in}}
=\operatorname{Enc}_{\mathrm{out}}\circ U_{\mathrm{lab}}.
\tag{operational-unitary}
\]

For an open or measurement-based realization, let
\(\mathsf{Dens}(H)\) denote density operators and
\(\operatorname{Ad}_V(\rho)=V\rho V^\dagger\). The required alternative is a
CPTP map satisfying, exactly or within a frozen norm bound,

\[
\mathcal E_{\mathrm{phys}}\circ
  \operatorname{Ad}_{\operatorname{Enc}_{\mathrm{in}}}
=
\operatorname{Ad}_{\operatorname{Enc}_{\mathrm{out}}}\circ
  \operatorname{Ad}_{U_{\mathrm{lab}}}
\tag{operational-channel}
\]

on a stated domain of registered inputs. Neither operational square has been
constructed; both belong to **Speculation QFMT-REAL-001**. A future rung must
select one contract rather than switching between them after seeing data.

This operational claim does not say the process is topological. An ordinary
encoded unitary could satisfy the square without constructing a domain wall.

### 6.4 Conditional categorical-defect contract

The stronger topological claim must separately supply:

- a precise \(D(\mathbb Z_2)\) phase/category \(\mathcal C_{D(G)}\);
- a typed defect hom-category
  \(\operatorname{Defect}_{\mathrm{top}}
    (\mathcal C_{D(G)},\mathcal C_{D(G)})\);
- an invertible defect
  \(\mathfrak W_{\mathrm{EM}}\) in that hom-category;
- fusion/coherence data and the induced action on simple labels; and
- a theorem that the induced label action is exactly \(W_{\mathrm{EM}}\),
  together with the actual categorical braiding/twist coherence and a
  separate theorem relating that structure to the checked twist and
  mutual-monodromy scalars.

The existence of such a wall is **Speculation QFMT-DEFECT-001**. A
label-level symmetry or operational channel does not establish it.
Conversely, a categorical wall theorem would not by itself provide a
laboratory encoding or a unitary/isometric/CPTP implementation; that remains
**Speculation QFMT-REAL-001**.

## 7. Information-loss budget

The pipeline

\[
\mathcal D_E\longrightarrow N(E)\longrightarrow\overline N_2(E)
\overset{\iota_E}{\longrightarrow}A_2
\]

forgets information at every step.

### 7.1 Derived category to numerical \(K\)-group

It forgets, among other things:

- the isomorphism class of a sheaf or complex;
- differentials, extension data, and most morphisms;
- the location of a point supporting a skyscraper sheaf;
- moduli of degree-zero line bundles;
- cohomological information beyond its alternating \(K\)-class; and
- all categorical composition data not visible numerically.

### 7.2 Integral numerical class to mod-2 class

It forgets:

- the magnitudes of rank and degree, retaining only parity;
- all distinctions between \((r,d)\) and \((r+2a,d+2b)\);
- the sign of either coordinate;
- the distinction between \(S_{\mathrm{FM}}\) and
  \(S_{\mathrm{FM}}^{-1}\); and
- the relation \(S_{\mathrm{FM}}^2=-I\), which reduces to an involution.

### 7.3 Finite charge shadow to anyon labels

The chosen bijection does not supply:

- a functor between \(D^b\!\operatorname{Coh}(E)\) and a fusion category;
- fusion spaces, \(F\)-symbols, \(R\)-symbols, associators, or a dagger;
- a braided tensor equivalence or a domain-wall object;
- a Hilbert-space encoding, positivity, normalization, or a Born rule; or
- a physical preparation, gate, channel, or measurement procedure.

These losses are part of the result, not implementation defects to hide.

## 8. Claim and theorem cards

Mathematical targets below start as **Conjecture** unless the ledger says
otherwise. The toolchain card is a reproducibility computation, not a
mathematical theorem.

### QFMT-GEO-001 — selected geometry

Prove that the chosen cubic with the stated origin is a smooth projective
elliptic curve over \(\mathbb C\), construct \(\widehat E\), and record the
normalized Poincaré bundle and principal polarization used by later files.

### QFMT-NUM-001 — numerical coordinates

Prove that rank and degree descend to, and jointly give, the selected
isomorphisms \(N(E)\simeq\mathbb Z^2\) and
\(N(\widehat E)\simeq\mathbb Z^2\). Fix the numerical-equivalence convention
used in the quotient.

### QFMT-FM-001 — integral numerical action

Construct \(N(\Phi_{\mathcal P})\) and prove equation (FM) with the frozen
rank--degree column convention. Include the two sign anchors
\(\mathcal O_E\) and \(k(x)\).

### QFMT-NUMBRIDGE-001 — conditional two-generator numerical bridge

For additive groups \(K,\widehat K\), supplied rank--degree coordinate
equivalences on both groups, and a supplied additive transform
\(T:K\to\widehat K\), prove that the two generator images
\((1,0)\mapsto(0,-1)\) and \((0,1)\mapsto(1,0)\) determine the entire induced
coordinate action. Derive both the pointwise integral comparison triangle and
its reduction through every `FiniteCharge n`. This is a theorem about the
consequences of explicit inputs and hypotheses, not a construction of
numerical \(K\)-theory or a Poincaré transform; it does not upgrade
**QFMT-NUM-001**, **QFMT-FM-001**, or **QFMT-FIN-001**.

### QFMT-MAT-001 — elementary matrix order

For the defined integral matrix \(S_{\mathrm{FM}}\), prove
\(S_{\mathrm{FM}}^2=-I\) and \(S_{\mathrm{FM}}^4=I\), including its inverse
\(S_{\mathrm{FM}}^{-1}=-S_{\mathrm{FM}}\). This is matrix algebra only and
must not be named as an inverse-kernel theorem.

### QFMT-FM-002 — categorical inverse, convolution, and shift

Construct the reverse normalized Poincaré transform and prove the appropriate
kernel-convolution/natural-isomorphism statements, including the inversion
pullback and cohomological shift. With the frozen convention, the intended
dimension-one target includes

\[
\Phi_{\widehat{\mathcal P}}\circ\Phi_{\mathcal P}
\simeq(-1_E)^*[-1]
\]

and the reverse composite on \(\widehat E\), with the numerical consequence
audited against **QFMT-MAT-001**. This is a categorical theorem target, not a
corollary of multiplying two matrices.

### QFMT-COHFM-001 — integral cohomological kernel transform

In the ordered integral exterior algebra and orientation frozen in
`spec/STRING_T_DUALITY_BRANCH.md`, construct the factorized Poincaré kernel
class

\[
K_F=(1+e_1\wedge\widehat e_1)
    (1+e_2\wedge\widehat e_2)
\]

and the source-fiber coefficient map \(T_F\). Prove

\[
T_F(r+d\omega)=d-r\widehat\omega.
\]

This target is **Conjecture**. Once proved, it derives the selected matrix
from an integral cohomological kernel model. It does not construct the
algebraic Poincaré bundle, derived Fourier--Mukai functor, Chern-character/GRR
comparison, or numerical \(K\)-group and therefore does not by itself upgrade
**QFMT-FM-001**.

### QFMT-QTORUS-001 — punctured-torus quantum Fourier comparison

Select a quasitriangular Hopf algebra \(H\), ground ring, elliptic double
\(E_H\), lift of the punctured-torus mapping-class \(S\)-operation, and a
precisely typed invariant extraction. Determine whether the resulting
Brochier--Jordan quantum Fourier automorphism induces the selected QFMT
matrix, or a stated deformation of it, on that invariant.

This claim is **Speculation**. It becomes a **Conjecture** only after the
algebra, hypotheses, automorphism, source and target invariant, bases,
\(q\)-specialization, and comparison equality are frozen. It is not a
quantum-computing QFT, circuit, or unitary merely because the source calls the
automorphism a quantum Fourier transform.

### QFMT-CATDEC-001 — categorified theory to CMCM-compatible shadow

Select a higher character-stack or quantum-character-stack theory \(Z\), an
explicit codimension/hom-category truncation or dimensional reduction
\(\mathcal B_Z\), the induced ordinary symmetric-monoidal functor
\(Z_1:\mathcal B_Z\to\mathcal H_Z\), a symmetric-monoidal
invariant-extraction functor \(\mathrm{Sh}:\mathcal H_Z\to C\), and a source
comparison \(i\) from CMCM's symmetric algebraic cobordism presentation to
\(\mathcal B_Z\). Construct the extracted commutative Frobenius datum
\(A_{\mathrm{Sh}}\) and prove a monoidal natural isomorphism

\[
i\mathbin{\gg}Z_1\mathbin{\gg}\mathrm{Sh}
\cong
A_{\mathrm{Sh}}.\mathrm{toCob2SymmetricFunctor}.
\]

This claim is **Speculation**. It becomes a **Conjecture** only after the
higher source and target, \(Z\), \(\mathcal B_Z\), \(Z_1\),
\(\mathrm{Sh}\), \(i\), common comparison category, and proposition are fixed
at exact commits and conventions. The raw category-on-surface theory is not
an ordinary functor that can be composed directly with CMCM. CMCM's existing
commutative-Frobenius universal property would classify the ordinary shadow;
it does not construct the categorified theory, its one-categorical sector,
the extraction functor, or geometric bordism comparison.

### QFMT-CMCMGLUE-001 — discrete modular-charge field sewing

For collared oriented parametrized smooth cobordisms \(W:M\to N\) and
\(V:N\to P\), let \(X=W\mathbin{\cup_N}V\) denote CMCM's `TopCat` pushout and
let \(A_n=(\mathbb Z/n\mathbb Z)^2\) carry the discrete topology. Prove, for
every Mathlib modulus \(n\), the exact restriction/gluing equivalence

\[
\operatorname{Cont}(X,A_n)
\simeq
\{(f,g)\mid f|_N=g|_N\}.
\]

Also prove that this equivalence is equivariant for the defined finite
Poincaré quarter-turn, that the integral-to-modular reduction square commutes
in `TopCat`, and that reduction followed by the quarter-turn remains
compatible after sewing. The theorem deliberately includes `ZMod 0 = ℤ`, so
the target named `FiniteCharge 0` is discrete but infinite.

This claim is **Lean-verified** in
`formal/QFMT/TopologicalChargeGluing.lean`, using the CMCM revision pinned by
Lake. That revision supplies compactness, Hausdorffness, second countability,
and the pushout universal mapping law. The theorem does not construct local
Euclidean charts or a smooth glued surface, a smooth bordism category,
factorization homology, a defect or state-space TQFT, or geometric
Fourier--Mukai provenance. It does not upgrade **QFMT-FM-001**,
**QFMT-CMCMDEF-001**, or **QFMT-CATDEC-001**, change Rung 1 from
`RECLASSIFY`, or unlock Rung 2.

### QFMT-SCAFFOLD-001 — coordinate reduction compatibility

The theorem
`QFMT.reduceCharge_numericalPoincareAction` in
`formal/QFMT/Specification.lean` proves, for every \(n\), that coordinatewise
reduction commutes with the **defined formula**
\((r,d)\mapsto(d,−r)\). This exact arithmetic statement is
**Lean-verified**. Its axiom audit reports `[propext, Quot.sound]`.

It does not construct \(E\), \(\mathcal P\), \(\Phi_{\mathcal P}\),
numerical \(K\)-theory, anyon labels, or a quantum process. In particular, it
does not by itself prove **QFMT-FM-001** or **QFMT-FIN-001**.

### QFMT-TOOL-001 — reproducibility audit

The exact lock resolution, selected tool versions, and named build/check
results recorded in `TOOLCHAIN.md` and `reviews/rung-0-gate.md` form a narrow
**Verified computation**. This claim is only that the recorded deterministic
audit commands produced the recorded reproducibility results for the audited
artifacts. It is not a proof of a Fourier--Mukai theorem, compiler semantics,
physical realization, or experiment.

### QFMT-FIN-001 — finite descent

Construct the quotient map and prove that the induced mod-2 action is
\((\bar r,\bar d)\mapsto(\bar d,\bar r)\). Test all four elements. This
remains **Conjecture**: the verified `finitePoincareAction` and
`finiteChargeToQuantumDoubleLabel` start from project-local coordinates, not
from a constructed geometric numerical-\(K\) quotient.

### QFMT-ODD-001 — exact odd-modulus twist calculation

For \(n>1\), prove equation (odd-twist). For every \(n>2\), prove non-
preservation of \(q_n\) using the explicit witness \((1,1)\). This is a
finite algebraic statement and does not determine a categorical
interpretation. **Completed as a Lean-verified label-algebra theorem** in
`formal/QFMT/QuantumDoubleLabels.lean`.

### QFMT-ODDSEM-001 — odd-modulus semantic target

Select and type the correct categorical meaning of the inverse-twist action:
anti-braided, orientation reversing, opposite-theory, or another reviewed
alternative. This remains **Speculation** until a specific category, functor,
and compatibility statement are frozen.

### QFMT-ANY-001 — finite label symmetry

For the stated \(D(\mathbb Z_2)\) conventions, prove that \(W_{\mathrm{EM}}\)
is involutive, respects fusion, and preserves the selected twist and
mutual-monodromy scalar functions. **Completed as a Lean-verified label-level
result**, with an independent exact four-label table. No categorical
braiding or wall follows.

### QFMT-CMP-001 — comparison square

Prove the comparison square commutes by extensional equality and retain a
deterministic four-row truth-table certificate. This remains
**Conjecture**. The verified square
`finiteChargeToQuantumDoubleLabel_poincare` transports the explicitly defined
coordinate action; it does not contain
\(\overline\Phi_{\mathcal P}\), \(\iota_E\), or
\(\iota_{\widehat E}\) with their required geometric provenance.

### QFMT-LAB-001 — formal label-register unitary

Define

\[
U_{\mathrm{lab}}|\chi_e,m\rangle
  :=|W_{\mathrm{EM}}(\chi_e,m)\rangle
\]

on \(\ell^2(A_2)\) and prove it is unitary. The theorem must say “label
register,” not “anyon wall” or “QFMT gate.” This remains
**Conjecture** and is not discharged by `unitaryFiniteFourier`, whose domain
is the separate two-dimensional space \(H_{\mathrm{cyc}}(2)\), rather than
the unconstructed four-dimensional label register
\(H_{\mathrm{lab}}(2)\).

### QFMT-REAL-001 — operational realization

Supply an explicit finite encoding and a unitary, isometric, or CPTP process
whose sector action realizes \(W_{\mathrm{EM}}\). Only after this target has
an appropriate proof or experimental artifact may physical-gate language be
used. Its present status is **Speculation**, not **Conjecture**, because the
bridge itself has not yet been constructed. Satisfying this card does not
license “topological wall” language.

### QFMT-DEFECT-001 — genuine categorical/topological wall

Construct an invertible defect/domain-wall object for the selected
\(D(\mathbb Z_2)\) phase and prove that its coherent categorical action
induces \(W_{\mathrm{EM}}\) on simple labels. Its present status is
**Speculation**. This card is not discharged by a permutation matrix,
ordinary circuit, or sector-transition experiment.

### QFMT-STDEF-001 — selected sigma-model T-duality defect

Freeze one sigma-model source, T-dual target, correspondence space, line
bundle, curvature, regularity hypotheses, and defect equations. Construct the
worldsheet line defect and prove that it implements the selected T-duality.
Its present status is **Speculation** until those exact types and hypotheses
are frozen. This is a two-dimensional sigma-model notion and is not
**QFMT-DEFECT-001**.

### QFMT-RRFM-001 — RR-field pull--kernel--push transform

For the selected sigma-model defect, freeze the exact RR source and target,
twist, grading, orientation, normalization, and fiber integration, then prove
that its induced action is the corresponding Fourier--Mukai
pull--kernel--push transform. Its present status is **Speculation** until the
source audit supplies those types. It is not a Hilbert-space gate or an
established derived/K-theoretic transform.

### QFMT-CMCMDEF-001 — defect-decorated CMCM extension

Define a defect-decorated extension of the pinned CMCM cobordism source,
including phase-region, line-defect, and junction labels, and construct a
packaged theory whose selected T-duality defect has the proved cohomological
or RR-field action. Its present status is **Speculation**. The current CMCM
`TQFT2d` and `toSymmetricTQFT2d` APIs do not themselves supply these
decorations or the comparison theorem. Its geometric branch now constructs a
compact topological pushout along a parametrized seam and proves its universal
mapping property, compactness, Hausdorffness, and second countability. It does
not prove that the carrier is locally Euclidean with boundary or smoothly
compatible across the seam and therefore does not yet define smooth
cobordism composition. `QFMT-CMCMGLUE-001` uses this carrier only to sew
discrete modular-charge fields; it supplies none of the defect decorations
required here.

### QFMT-COMP-001 — scope-indexed certified compiler

Construct a typed intermediate representation and certificate checker whose
denotation is indexed by its actual input scope: label-register,
operational-process, or categorical-defect. Its present status is
**Speculation**. Correct lowering at one scope must not be reported as
semantics preservation at either stronger scope.

### QFMT-COND-001 — condensed or liquid extension

State a precise continuity, exactness, convergence, obstruction, or
realization theorem showing what condensed or liquid structure adds to QFMT.
Its present status is **Speculation**. Importing condensed objects without a
new theorem or observable distinction does not satisfy this card.

## 9. Operational observables and falsifiers

These observables specify later experiments; they are not current
**Experimental** evidence.

Assume a future implementation supplies:

- finite input and output Hilbert spaces \(H_{\mathrm{in}}\) and
  \(H_{\mathrm{out}}\);
- four registered charge-sector projectors
  \(\{\Pi^{\mathrm{out}}_a\}_{a\in A_2}\);
- registered input preparations \(\rho^{\mathrm{in}}_a\) supported in the
  corresponding input sector; and
- a stated CPTP map \(\mathcal E_{\mathrm{phys}}\), including the channel
  induced by a unitary or isometry when that is the selected contract.

Define the sector transition probabilities

\[
T_{b|a}
  :=\operatorname{Tr}\!\left(
       \Pi^{\mathrm{out}}_b\,
       \mathcal E_{\mathrm{phys}}(\rho^{\mathrm{in}}_a)
     \right).
\]

The primary observable is the ordered four-vector

\[
\bigl(
T_{W(a)|a}
\bigr)_{a\in A_2},
\]

not merely its average. Secondary observables are:

\[
p_{\mathrm{correct}}
  :=\frac14\sum_{a\in A_2}T_{W(a)|a},
\qquad
p_{\mathrm{wrong}}
  :=\frac14\sum_a\sum_{b\ne W(a)}T_{b|a},
\]

plus leakage outside the registered sector resolution when those projectors
do not sum to the full identity.

The involution check applies the process twice and measures whether sector
\(a\) returns to \(a\). It tests only the mod-2 shadow; it cannot test the
integral relation \(S_{\mathrm{FM}}^2=-I\).

A coherence or process-fidelity observable may be added only after the
encoding specifies which superpositions of sector labels are operationally
allowed. Superselection labels must not silently be treated as ordinary
computational-basis states.

The registered physical claim is falsified if any of the following occurs:

1. the exact simulator or checker produces a truth table different from the
   comparison square;
2. the proposed process is not of its declared unitary, isometric, or CPTP
   type;
3. a registered lower confidence bound for
   \(p_{\mathrm{correct}}\) fails its preregistered threshold;
4. a wrong-label transition exceeds its preregistered family-wise bound;
5. the result does not survive the registered identity/null controls,
   transpiler seeds, or device-window rule; or
6. if **QFMT-DEFECT-001** is advertised, the result is explained by an
   ordinary relabeling or circuit permutation without categorical/topological
   wall evidence.

The sixth branch rejects the topological-wall claim but need not reject the
narrower operational claim **QFMT-REAL-001** if its exact process contract is
otherwise met.

Thresholds, shot counts, noise conditions, controls, and decision rules must
be frozen before hardware access. Because those hypotheses and thresholds are
not yet frozen, the future performance idea is
**Speculation QFMT-EXP-001**. It may become a **Conjecture** only when a
complete immutable preregistration makes the prediction mathematically and
operationally precise; it may become **Experimental** only after registered
data pass that decision rule.

## 10. Explicit Nonclaims

Rung 0 makes none of the following claims:

- that a Fourier--Mukai functor is a quantum gate;
- that \(D^b\!\operatorname{Coh}(E)\) is equivalent to
  \(\operatorname{Rep}(D(\mathbb Z_2))\);
- that an object of the derived category is an anyon or quantum state;
- that \(\overline N_2(E)\), \(E[2](\mathbb C)\), and \(A_2\) are the same
  object;
- that the coordinate square constructs a braided category, TQFT, domain
  wall, or physical defect;
- that a worldsheet/sigma-model topological defect is the same typed object as
  a gapped \(2+1\)-dimensional anyon wall;
- that an RR polyform or cohomology class is a qubit state;
- that the existing CMCM cobordism source is already defect-decorated or
  realizes the Poincaré/T-duality interface;
- that a label-register permutation is a topological implementation;
- that an operational unitary/isometry/CPTP realization constructs a
  categorical defect;
- that the matrix identities in **QFMT-MAT-001** prove the categorical
  inverse-kernel statement **QFMT-FM-002**;
- that the inverse-twist calculation **QFMT-ODD-001** selects the
  anti-braided, orientation-reversing, or opposite-theory interpretation
  considered in **QFMT-ODDSEM-001**;
- that derived pushforward is partial trace or sheaf gluing is measurement;
- that the benchmark is conventional finite-group/cocycle
  Dijkgraaf--Witten theory;
- that a category assigned to a surface in a higher factorization theory is
  the same type of value as an ordinary
  \(2\mathrm{Cob}\to\mathrm{Vect}\) surface amplitude;
- that plain \(QC(\operatorname{Loc}_{\check G})\) is the complete
  nilpotent-support Betti-Langlands spectral category;
- that the general quantum Betti Langlands equivalence has been proved;
- that any cited algebraic, twisted-\(D\)-module, or 2-Fourier--Mukai
  construction is a quantum-computing QFT;
- that CMCM's ordinary Frobenius universal property constructs a
  categorified field theory or an invariant-extraction functor;
- that the discrete-field sewing equivalence **QFMT-CMCMGLUE-001** is smooth
  cobordism gluing, factorization homology, a defect or state-space TQFT, or
  the program's topological certificate;
- that a digital circuit demonstrates passive topological protection;
- that condensed mathematics currently supplies a physical advantage;
- that HMS or a D-brane device has been constructed;
- that this benchmark establishes a geometric Langlands correspondence; or
- that it formalizes, verifies, explains, proves, or refutes IUT or the
  claimed proof of the \(abc\) conjecture.

The D-brane/QFMT interpretation is **Speculation QFMT-DBRANE-001**. The
Langlands extension is **Speculation QFMT-LANG-001**. The IUT relationship is
limited to a separate literacy/proof-engineering track and is
**Speculation QFMT-IUT-001**. The punctured-torus quantum-Fourier comparison
and categorified-to-CMCM shadow are separately registered as
**Speculation QFMT-QTORUS-001** and **Speculation QFMT-CATDEC-001**.

## 11. Rung-0 acceptance gate

Rung 0 is complete at the specification level when:

1. this document and the claim ledger are present and internally consistent;
2. the field, curve, origin, dual, kernel normalization, transform direction,
   vector ordering, matrix sign, modulus, and anyon ordering are frozen;
3. every arrow in the comparison square has an explicit domain and codomain;
4. the three finite objects are distinguished;
5. information loss and the mod-2 sign collapse are explicit;
6. theorem cards, observables, falsifiers, and nonclaims are present;
7. each material target has a stable claim ID and exactly one evidence label;
8. the Markdown links and ledger dependency graph pass deterministic checks;
9. the narrow Lean scaffold builds and its statement is not overinterpreted;
10. the reproducibility audit records exact locks, tool versions, commands,
    hashes, and build/check outcomes without presenting them as scientific
    evidence; and
11. no specification text is reported as a mathematical or physical proof.

Completion of this gate authorizes rung 1 work. It upgrades no scientific
claim by itself.
