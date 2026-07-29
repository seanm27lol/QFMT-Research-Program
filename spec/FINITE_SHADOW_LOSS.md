# Finite quantum-double shadow: retained data and losses

Status: exact label-algebra prepass; no Rung-2 promotion

The project currently has three distinct finite-looking objects:

1. the defined coordinate type
   `FiniteCharge n = ZMod n × ZMod n`;
2. the proposed geometric quotient
   \(\overline N_n(E)=N(E)/nN(E)\); and
3. the cyclic quantum-double label set
   \(A_n=\widehat{\mathbb Z_n}\times\mathbb Z_n\).

Only the first object is already available unconditionally in the local Lean
coordinate model. The geometric quotient and its induced
Fourier--Mukai action still depend on the missing geometric and
numerical-\(K\) bridge.

The quantum-double prepass chooses the positive-exponent character
identification

\[
j_n:\mathbb Z_n\longrightarrow\widehat{\mathbb Z_n},\qquad
j_n(e)(m)=\zeta_n^{em},\qquad \zeta_n=e^{2\pi i/n},
\]

and thereby obtains the bookkeeping equivalence

\[
(e,m)\longleftrightarrow(j_n(e),m).
\]

This equivalence has trivial kernel and full image at the finite
coordinate-label step. That fact does not supply the missing map from
numerical \(K\)-theory or show that a geometric transform induces the
coordinate action.

## Exact data retained

In exponent coordinates, the prepass retains:

- electric and magnetic residues modulo \(n\);
- componentwise fusion and its unit;
- duality by componentwise negation;
- the signed rotation \(W_n(e,m)=(m,-e)\);
- the twist exponent \(em\bmod n\); and
- the mutual-monodromy exponent
  \(em'+e'm\bmod n\).

The deterministic checker represents the phase \(\zeta_n^k\) only by the
exact residue \(k\bmod n\). No floating-point approximation, branch choice,
or numerical equality tolerance is used.

## Information discarded before the label model

Passing from an integral rank--degree pair to residues modulo \(n\) forgets
all changes by \(n\mathbb Z\times n\mathbb Z\). In particular, at \(n=2\):

- \(e=-e\) and \(m=-m\);
- the signed quarter-turn and its inverse become indistinguishable;
- the integral order-four action collapses to an involution; and
- no mod-2 result can recover the sign in the integral formula
  \((r,d)\mapsto(d,-r)\).

The coordinate reduction also retains none of the following geometric or
derived information:

- the elliptic curve, its origin, polarization, or Picard dual;
- a normalized Poincaré bundle;
- coherent sheaves, extensions, or derived morphisms;
- cohomological shifts;
- numerical-equivalence provenance;
- the Fourier--Mukai kernel, pullback, tensor product, or pushforward; or
- a proof that rank and degree classify the selected numerical
  Grothendieck groups.

Consequently the coordinate-label equivalence cannot upgrade
`QFMT-FIN-001` or `QFMT-CMP-001`.

## Character-choice dependence

The map \(j_n\) fixes:

- the positive root \(\zeta_n=e^{2\pi i/n}\);
- electric-first, magnetic-second coordinate order; and
- the sign in \(W_n(e,m)=(m,-e)\).

Changing the root to its inverse, reversing coordinate order, or changing
the signed rotation changes formulas and requires a new convention review.
At \(n=2\), the unique nontrivial character hides the root-inversion
distinction; that accidental simplification must not be generalized to odd
moduli.

## Scalar modular data is not categorical structure

The checked function

\[
B((e,m),(e',m'))=\zeta_n^{em'+e'm}
\]

is the symmetric mutual-monodromy or double-braiding scalar. It is not a
categorical braiding morphism. Likewise
\(\theta(e,m)=\zeta_n^{em}\) is a scalar twist function on labels, not a
ribbon category.

The prepass does not construct:

- simple objects or morphism spaces of a Drinfeld-center or representation
  category;
- associators, unitors, braiding morphisms, \(F\)-symbols, or \(R\)-symbols;
- pentagon, hexagon, ribbon, dagger, or positivity coherence;
- a braided tensor autoequivalence; or
- an invertible categorical or topological defect.

At \(n=2\), the label permutation preserves the frozen twist and
mutual-monodromy tables. This remains a label-level modular-data statement.
It does not by itself prove a braided autoequivalence.

For \(n>2\), the exact laws are

\[
\theta(W_nx)=\theta(x)^{-1},\qquad
B(W_nx,W_ny)=B(x,y)^{-1}.
\]

The witnesses \(x=(1,1)\) for twist and
\(x=(1,0),y=(0,1)\) for mutual monodromy prove nonpreservation. These
inverse laws do not choose between an anti-braided, orientation-reversing,
opposite-theory, or other categorical interpretation.
`QFMT-ODDSEM-001` therefore remains **Speculation**.

## Separation from the finite Fourier register

The finite Fourier development acts on the \(n\)-dimensional Hilbert space
\(\ell^2(\mathbb Z_n)\). The full cyclic quantum-double label inventory has
\(n^2\) elements, so its formal label register would instead have dimension
\(n^2\).

The same exponent pair can index a Weyl operator and a quantum-double label,
and the scalar \(\zeta_n^{em}\) appears in both calculations. That
index-level scalar agreement is not:

- an equivalence of the two Hilbert spaces;
- an encoding of anyon labels into Fourier-register states;
- the label-register unitary `QFMT-LAB-001`;
- an operational realization `QFMT-REAL-001`; or
- a physical/topological implementation.

## Edge moduli

- `n = 0` is excluded from this finite label prepass. In Mathlib,
  `ZMod 0 = ℤ`, so the coordinate type is infinite.
- `n = 1` is checked and retained as a valid but trivial one-label boundary.
- `n = 2` is the frozen primary finite benchmark.
- Larger moduli are algebraic diagnostics only until their orientation and
  categorical semantics pass a separate review.

## Gate consequence

The exact label algebra and checker may be accepted as a parallel prepass.
They do not satisfy the Rung-2 prerequisite that Rung 1 receive an
independent `PASS`. Rung 1 remains `RECLASSIFY`, Rung 2 remains locked, and
no wall, physical process, or experiment is claimed.
