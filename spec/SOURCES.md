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

## String-theory T-duality and sigma-model defects

5. Naichung Conan Leung, Shing-Tung Yau, and Eric Zaslow,
   *From Special Lagrangian to Hermitian--Yang--Mills via Fourier--Mukai
   Transform*, arXiv:math/0005118.
   <https://arxiv.org/abs/math/0005118>

   Supports the semi-flat SYZ dual-torus relationship between selected
   special Lagrangian branes with local systems and bundle data satisfying
   the deformed Hermitian--Yang--Mills equation. It motivates QFMT's
   Poincaré-kernel and mirror-brane branch. It does not provide the selected
   finite anyon comparison, quantum gate, circuit, or hardware realization.

6. Eva Gevorgyan and Gor Sarkissian,
   *Defects, Non-Abelian T-Duality, and the Fourier--Mukai Transform of the
   Ramond--Ramond Fields*, arXiv:1310.1264.
   <https://arxiv.org/abs/1310.1264>

   Supports a sigma-model topological-defect construction for non-Abelian
   T-duality under its stated hypotheses and a Fourier--Mukai description of
   the induced Ramond--Ramond-field transformation. This directly motivates
   the kernel-as-defect research branch. It does not construct QFMT's selected
   \(D(\mathbb Z_2)\) anyon wall, establish a finite operational quantum
   process, or complete the proposed K-theory lift of its non-Abelian
   transform, which the paper presents as future work. It does not address a
   derived-category lift.

The repository-local reconstruction and the boundary between these source
results, the finite QFMT ladder, and CMCM are specified in
[`STRING_T_DUALITY_BRANCH.md`](STRING_T_DUALITY_BRANCH.md).

## Categorified Langlands and quantum Fourier structures

7. David Ben-Zvi and David Nadler,
   *Betti Geometric Langlands*, arXiv:1606.08523.
   <https://arxiv.org/abs/1606.08523>

   Supports the higher quasicoherent character-stack assignment and its
   relative-tensor-product gluing picture. The category-on-surface indexing
   is higher-categorical, not an ordinary
   \(2\mathrm{Cob}\to\mathrm{Vect}\) assignment, and plain quasicoherent
   sheaves are not the complete nilpotent-support spectral category.

8. David Ben-Zvi and David Nadler,
   *Betti Spectral Gluing*, arXiv:1602.07379.
   <https://arxiv.org/abs/1602.07379>

   Proves the stated nilpotent-support surface-gluing theorem. It does not
   supply a Lean geometric bordism category for CMCM or construct the fully
   extended \((3+1)\)-dimensional Betti-Langlands field theory.

9. David Ben-Zvi, John Francis, and David Nadler,
   *Integral Transforms and Drinfeld Centers in Derived Algebraic Geometry*,
   arXiv:0805.0157.
   <https://arxiv.org/abs/0805.0157>

   Supports derived tensor-product and integral-transform calculations and
   the standard extended-two-dimensional categorical indexing comparison
   used in the project type audit.

10. David Ben-Zvi, Sam Gunningham, and David Nadler,
    *The Character Field Theory and Homology of Character Varieties*,
    arXiv:1705.04266.
    <https://arxiv.org/abs/1705.04266>

    Constructs an extended oriented character field theory with point,
    circle, and Borel--Moore-chain surface values. It does not assign
    \(QC(\operatorname{Loc}_G(\Sigma))\) as the ordinary closed-surface
    amplitude.

11. David Ben-Zvi, Adrien Brochier, and David Jordan,
    *Integrating Quantum Groups over Surfaces*, arXiv:1501.04652.
    <https://arxiv.org/abs/1501.04652>

    Supports category-valued factorization homology of quantum-group
    representation categories and quantum character varieties. It does not
    establish a finite-dimensional unitary quantum-computing process.

12. Adrien Brochier and David Jordan,
    *Fourier Transform for Quantum \(D\)-Modules via the Punctured Torus
    Mapping Class Group*, arXiv:1403.1841.
    <https://arxiv.org/abs/1403.1841>

    Constructs the elliptic double and an explicitly named quantum Fourier
    automorphism from the punctured-torus mapping-class action. This is the
    primary source for `QFMT-QTORUS-001`, not evidence for a circuit QFT.

13. Alexander Polishchuk and Mitchell Rothstein,
    *Fourier Transform for \(D\)-Algebras*, arXiv:math/9901009.
    <https://arxiv.org/abs/math/9901009>

    Supports Fourier duality for special \(D\)-algebras on dual abelian
    varieties, including reciprocal twisting for nondegenerate twisted
    differential operators. Scalar formulas require the source's sign,
    polarization, and invertibility conventions.

14. Lin Chen and Yifei Zhao,
    *The Quantum Torus as an \(\mathbb E_M\)-Category*,
    arXiv:2511.18113.
    <https://arxiv.org/abs/2511.18113>

    Calculates quantum-torus factorization homology and confirms a version of
    the quantum Betti proposal for tori. It does not prove the general
    nonabelian quantum Betti equivalence.

15. Ekaterina Bogdanova,
    *Quantum Betti Geometric Langlands Functor*, arXiv:2606.29585.
    <https://arxiv.org/abs/2606.29585>

    Constructs the quantum Betti functor and proves compatibility with a
    2-Fourier--Mukai equivalence over gerbe 2-stacks. The paper presents the
    general functor as expected to be an equivalence; QFMT must preserve that
    distinction.

The repository-local type audit, CMCM shadow target, and strict nonclaims are
in
[`CATEGORIFIED_LANGLANDS_HORIZON.md`](CATEGORIFIED_LANGLANDS_HORIZON.md).

## Defects and finite models

16. Alexei Kitaev and Liang Kong, *Models for Gapped Boundaries and Domain
   Walls*, arXiv:1104.5047. <https://arxiv.org/abs/1104.5047>

   Supports categorical models of phases, boundaries, and walls. It does not
   identify the selected Fourier--Mukai transform with a wall.

17. Jacob C. Bridgeman, Stephen D. Bartlett, and Andrew C. Doherty,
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
