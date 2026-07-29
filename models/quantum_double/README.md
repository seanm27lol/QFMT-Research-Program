# Quantum-double label algebra prepass

This directory contains an exact, deterministic checker for the exponent
presentation of the cyclic quantum-double label set

\[
(e,m)\in(\mathbb Z/n\mathbb Z)^2,
\]

with electric character exponent first and magnetic flux second. It uses the
positive-root convention

\[
j_n(e)(m)=\zeta_n^{em},\qquad
\zeta_n=e^{2\pi i/n}.
\]

The checker never numerically evaluates \(\zeta_n\). A phase
\(\zeta_n^k\) is represented by the exact residue \(k\bmod n\). Thus phase
multiplication is addition of exponents and phase inversion is negation of
an exponent.

## Checked formulas

The exact model uses

\[
\begin{aligned}
(e,m)\otimes(e',m')&=(e+e',m+m'),\\
(e,m)^\vee&=(-e,-m),\\
W_n(e,m)&=(m,-e),\\
\theta(e,m)&=\zeta_n^{em},\\
B((e,m),(e',m'))&=\zeta_n^{em'+e'm}.
\end{aligned}
\]

Here \(B\) is named the **mutual monodromy** or double-braiding scalar. It is
not itself a categorical braiding morphism. The checker proves exhaustively
for the retained small moduli that

\[
W_n^2=-I,\qquad W_n^4=I,\qquad
\theta(W_nx)=\theta(x)^{-1},\qquad
B(W_nx,W_ny)=B(x,y)^{-1},
\]

along with the fusion, unit, dual, quadratic-refinement, and bilinearity laws.
For the optional ordered scalar convention
\(R(x,y)=\chi_x(m_y)\), it checks the more precise law

\[
R(W_nx,W_ny)=R(y,x)^{-1}.
\]

## Boundary cases

- Modulus zero is rejected: under the project and Mathlib convention
  `ZMod 0 = ℤ`, it is not a finite cyclic label benchmark.
- Modulus one is accepted and checked as a trivial one-label model.
- At modulus two, \(W_2\) fixes the vacuum and composite labels, exchanges
  electric and magnetic labels, is involutive, and preserves twist and mutual
  monodromy.
- For every checked \(n>2\), `(1, 1)` witnesses twist nonpreservation and
  `(1, 0), (0, 1)` witness mutual-monodromy nonpreservation. Both transformed
  phases are the exact inverse root exponent.

## Reproduce

From the repository root:

```bash
uv run --frozen python models/quantum_double/enumerate_labels.py \
  --verify-all-small
uv run --frozen python -m pytest models/quantum_double/tests
```

The first command checks the retained canonical table
[`reference_tables/quantum_double_n2.json`](reference_tables/quantum_double_n2.json)
and exhausts moduli 1 through 8. The retained table fixes the label order,
fusion table, duals, rotation, twist exponents, and mutual-monodromy
exponents for the primary modulus. Its SHA-256 digest is
`a152f9c082515886a5c684ed7905d4c0b154f075f2f55a6bca933bf87a684372`.
The current exact run covers 204 labels, 8,772 label pairs, 446,964 label
triples, and 12 explicit \(n>2\) nonpreservation witnesses.

## Evidence boundary

This is a finite label-algebra prepass. It does not:

- construct the selected elliptic curve, its numerical \(K\)-group, or a
  geometric Fourier--Mukai transform;
- prove that the geometric finite shadow descends to these labels;
- prove the project comparison claim `QFMT-CMP-001`;
- construct a representation category, modular tensor category, braided
  tensor autoequivalence, or topological wall;
- identify this \(n^2\)-element label set with the separate
  \(n\)-dimensional finite-Fourier Hilbert space; or
- construct a circuit, physical encoding, unitary/channel implementation, or
  experiment.

Rung 1 therefore remains `RECLASSIFY`, and Rung 2 remains locked.
