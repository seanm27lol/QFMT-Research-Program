# Rung-1 Fourier--Mukai convention and formalization audit

Audit date: 2026-07-25

Pinned formal dependency: Mathlib v4.28.0 at
`8f9d9cff6bd728b17a24e163c9402775d9e6a365`

## Frozen convention

Let \(E\) be the selected elliptic curve with origin \(0\), let
\(\widehat E=\operatorname{Pic}^0(E)\), and normalize the Poincaré bundle
\(\mathcal P\) by

\[
\mathcal P|_{\{0\}\times\widehat E}\simeq\mathcal O_{\widehat E},
\qquad
\mathcal P|_{E\times\{\widehat0\}}\simeq\mathcal O_E.
\]

The intended unshifted transform direction is

\[
\Phi_{\mathcal P}^{E\to\widehat E}(A)
 = Rp_{2*}(Lp_1^*A\otimes^L\mathcal P).
\]

This agrees with the general integral-transform convention in
[Stacks Project, Definition 57.8.1](https://stacks.math.columbia.edu/tag/0FYQ)
and Mukai's formula (1.4) in
[Mukai, *Duality between \(D(X)\) and \(D(\widehat X)\)* (1981)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/BDBEBAC584BE15236C2D62C383A34245/S002776300001922Xa.pdf/duality-between-d-x-and-with-its-application-to-picard-sheaves.pdf).

For an elliptic curve, the two sign-fixing anchors are

\[
\Phi_{\mathcal P}(\mathcal O_E)\simeq k(\widehat0)[-1],
\qquad
\Phi_{\mathcal P}(k(x))\simeq\mathcal P_x.
\]

The first is the dimension-one specialization of the computation used in
Mukai's Theorem 2.2; the second is Mukai's Example 2.6. With rank--degree
column vectors, odd shifts negate \(K\)-classes, while
\(\mathcal P_x\) has rank one and degree zero. Thus the two matrix columns are
\((0,-1)^T\) and \((1,0)^T\), giving

\[
S=\begin{pmatrix}0&1\\-1&0\end{pmatrix},
\qquad (r,d)^T\longmapsto(d,-r)^T.
\]

Define the same-kernel reverse transform by

\[
G(B)=Rp_{1*}(\mathcal P\otimes^L Lp_2^*B):
D^b(\widehat E)\longrightarrow D^b(E).
\]

With the corresponding rank--degree coordinates its numerical matrix is also
\(S\). It is not literally the inverse of \(\Phi_{\mathcal P}\). Mukai's
Theorem 2.2 gives the inversion pullback and shift:

\[
G\circ\Phi_{\mathcal P}\simeq[-1_E]^*[-1],
\qquad
\Phi_{\mathcal P}\circ G\simeq[-1_{\widehat E}]^*[-1].
\]

Thus an actual quasi-inverse is
\((-1_E)^*\circ G[1]\). Pullback by inversion preserves rank and degree,
whereas the odd shift negates the numerical class, so this quasi-inverse has
matrix \(-S=S^{-1}\), exactly matching the separately defined coordinate
inverse in the formal package.

If \(K\in D(X\times Y)\) and \(L\in D(Y\times Z)\), this project writes

\[
L\star K =
Rp_{13*}(Lp_{12}^*K\otimes^L Lp_{23}^*L),
\]

so \(\Phi_L\circ\Phi_K\simeq\Phi_{L\star K}\), following Mukai,
Proposition 1.3.

## Convention hazards checked

- Coordinates are columns ordered `(rank, degree)`.
- The transform is from the first factor to the second.
- The shift on the structure sheaf is retained; suppressing `[-1]` reverses
  the first matrix column.
- Dualizing the kernel, transposing it, reversing the transform, or silently
  identifying \(E\) with \(\widehat E\) can replace the selected matrix by an
  inverse or transpose.
- The reverse transform with the same Poincaré kernel is not called a literal
  inverse.

## What the pinned library can construct

`formal/QFMT/EllipticGeometry.lean` uses Mathlib's
`WeierstrassCurve ℂ` to define the equation \(y^2=x^3-x\), proves
\(\Delta=64\), proves nonvanishing, and installs
`WeierstrassCurve.IsElliptic`. These are unconditional Lean theorems.

Mathlib also contains general scheme, morphism, sheaf, quasicoherent-sheaf,
and abstract derived-category infrastructure. Those components are useful
prerequisites, but their presence does not supply the specialized bridge.

## Exact blocking frontier

A source-tree audit at the pinned Mathlib revision found no declaration for a
Fourier--Mukai transform or a Poincaré bundle/sheaf. It also found no
specialized construction in which all of the following are connected:

1. the selected Weierstrass equation as a smooth proper projective
   genus-one `Scheme` with origin;
2. its dual elliptic curve or Picard scheme and normalized Poincaré line
   bundle;
3. coherent derived categories with the required pullback, derived tensor,
   and proper pushforward;
4. integral-transform functors and the two anchor isomorphisms above;
5. numerical \(K_0\), rank, degree, the Euler pairing, and
   \(N(E)\simeq\mathbb Z^2\);
6. functorial descent to numerical \(K\)-theory and the induced matrix;
7. kernel convolution, graph of inversion, and cohomological-shift
   bookkeeping.

The reconnaissance commands included:

```bash
rg -n -i 'fourier.?mukai|poincar[eé] (bundle|sheaf)|poincare (bundle|sheaf)' \
  formal/.lake/packages/mathlib/Mathlib -g '*.lean'
rg -n -i \
  'numerical k|grothendieck.*(coherent|sheaf)|picard (scheme|group)|dual abelian|abelian variet' \
  formal/.lake/packages/mathlib/Mathlib -g '*.lean'
```

The first command returned no matches. The second returned general sheaf
infrastructure and the Picard group of a commutative ring, not the required
Picard scheme, Poincaré bundle, or numerical \(K\)-group pipeline.

## Conditional two-generator bridge

`formal/QFMT/ConditionalNumericalBridge.lean` now isolates the reusable
algebra that begins after the missing geometry. For arbitrary additive groups
\(K,\widehat K\), it accepts:

1. an additive equivalence from \(K\) to the project rank--degree lattice;
2. an additive equivalence from \(\widehat K\) to that lattice;
3. an additive transform \(K\to\widehat K\); and
4. the images of the rank and degree coordinate generators.

If the two images are \((0,-1)\) and \((1,0)\), respectively,
`inducedRankDegreeAction_eq_numericalPoincare_of_basis` proves equality of the
entire induced action with the selected quarter-turn.
`conditional_numericalPoincare_triangle` gives the pointwise comparison, and
`conditional_finitePoincare_triangle` descends it through every modular
reduction.

This is Lean-verified as `QFMT-NUMBRIDGE-001`, with only `propext` and
`Quot.sound` in the recorded axiom output. Its strength is that two
generator-image checks suffice; its boundary is that every geometric object
and map in the numbered list is supplied. It neither defines the numerical
\(K\)-groups nor proves that rank and degree give the required equivalences,
and it does not construct the Poincaré transform. Thus `QFMT-NUM-001` and
`QFMT-FM-001` remain Conjecture.

## New cohomological precursor

The parallel string-theory branch now specifies `QFMT-COHFM-001`; see
[`STRING_T_DUALITY_BRANCH.md`](STRING_T_DUALITY_BRANCH.md). Its
Lean-verified integral exterior-algebra calculation derives

\[
T_F(r+d\omega)=d-r\widehat\omega
\]

by wedging with a factorized Poincaré-curvature kernel and extracting the
source volume coefficient. This is a stronger kernel-derived precursor than
defining the matrix directly.

It does not change the blocking frontier above. The proposed model does not
construct the algebraic Poincaré line bundle, derived integral transform,
geometric Chern character/GRR theorem, or numerical \(K_0\). Its comparison
with the actual transform remains one of the missing vertical arrows in the
Rung-1 geometric square.

## Decision consequence

The source audit supports the selected matrix convention mathematically, and
the repository machine-checks its complete coordinate algebra. It does not
turn that literature-backed convention into an unconditional Lean theorem
about a constructed Fourier--Mukai functor. Therefore:

- the coefficient-level selected elliptic model is Lean-verified;
- the integral and modular coordinate algebra is Lean-verified;
- the conditional two-generator bridge is Lean-verified, but its coordinate
  equivalences, transform, and generator images are hypotheses;
- the exact independent checker is Verified computation;
- `QFMT-GEO-001`, `QFMT-NUM-001`, `QFMT-FM-001`, the geometric part of
  `QFMT-FIN-001`, and the categorical part of `QFMT-FM-002` remain
  Conjecture;
- Rung 1 is released as a rigorous algebraic precursor with decision
  `RECLASSIFY`, not positive `PASS`.
