# Rung-zero source ledger

This file records source provenance and the exact boundary of what each source
supports. A cited result is background; it becomes a QFMT result only after it
receives one of the evidence statuses in `AGENTS.md`.

## Fourier--Mukai foundations

1. Shigeru Mukai, *Duality between D(X) and D(X̂) with its application to
   Picard sheaves*, Nagoya Math. J. 81 (1981), 153–175.
   <https://projecteuclid.org/euclid.nmj/1118786312>

   Supports the classical Poincaré-kernel equivalence for abelian varieties.
   It does not supply QFMT's finite anyon comparison or operational encoding.

2. The Stacks Project, Definition 57.8.1, *Fourier--Mukai functors*.
   <https://stacks.math.columbia.edu/tag/0FYQ>

   Fixes the convention
   `R pr₂*(L pr₁* M ⊗ᴸ K)`. It does not specialize the numerical matrix or
   formalize the construction in Lean.

3. Björn Andreas and Daniel Hernández Ruipérez,
   *Fourier Mukai Transforms and Applications to String Theory*,
   arXiv:math/0412328. <https://arxiv.org/abs/math/0412328>

   Provides geometric/physical background. It is not evidence for a QFMT
   quantum gate or hardware realization.

4. Alexander Polishchuk and Eric Zaslow,
   *Categorical Mirror Symmetry: The Elliptic Curve*,
   arXiv:math/9801119. <https://arxiv.org/abs/math/9801119>

   Supports the elliptic HMS context. No HMS theorem is part of rung 0.

## Defects and finite models

5. Alexei Kitaev and Liang Kong, *Models for Gapped Boundaries and Domain
   Walls*, arXiv:1104.5047. <https://arxiv.org/abs/1104.5047>

   Supports categorical models of phases, boundaries, and walls. It does not
   identify the selected Fourier--Mukai transform with a wall.

6. Jacob C. Bridgeman, Stephen D. Bartlett, and Andrew C. Doherty,
   *Tensor Networks with a Twist: Anyon-permuting domain walls and defects in
   PEPS*, arXiv:1708.08930. <https://arxiv.org/abs/1708.08930>

   Supports the existence of explicit anyon-permuting tensor-network models.
   QFMT has not yet constructed or certified one.

## Tool sources

- Mathlib v4.28.0: <https://github.com/leanprover-community/mathlib4/tree/v4.28.0>
- PyZX: <https://github.com/zxcalc/pyzx>
- Qiskit: <https://github.com/Qiskit/qiskit>
- Qiskit Aer: <https://github.com/Qiskit/qiskit-aer>
- Tectonic: <https://github.com/tectonic-typesetting/tectonic>

Exact executable pins and verification commands are in `TOOLCHAIN.md`.
