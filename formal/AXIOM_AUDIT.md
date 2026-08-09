# Abelian QFM Corridor axiom audit

Command:

```bash
cd formal
lake env lean QFMT/AxiomAudit.lean
```

Output under Lean 4.28.0 and Mathlib v4.28.0:

```text
'QFMT.reduceCharge_numericalPoincareAction' depends on axioms: [propext, Quot.sound]
'QFMT.inducedRankDegreeAction_eq_numericalPoincare_of_basis' depends on axioms: [propext, Quot.sound]
'QFMT.conditional_numericalPoincare_triangle' depends on axioms: [propext, Quot.sound]
'QFMT.conditional_finitePoincare_triangle' depends on axioms: [propext, Quot.sound]
'QFMT.selectedEllipticCurve_discriminant' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.selectedEllipticCurve_discriminant_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.selectedEllipticCurve_isElliptic' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.numericalPoincareMatrix_det' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.numericalPoincareMatrix_mulVec' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.numericalPoincareAction_fourth' depends on axioms: [propext]
'QFMT.numericalPoincareAction_preserves_symplectic' depends on axioms: [propext, Quot.sound]
'QFMT.finitePoincareAction_fourth' depends on axioms: [propext, Quot.sound]
'QFMT.finitePoincareAction_preserves_symplectic' depends on axioms: [propext, Quot.sound]
'QFMT.finiteCharge_zero_infinite' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteCharge_one_subsingleton' depends on axioms: [propext]
'QFMT.finiteCharge_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteCharge_operational' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.reduceCharge_numericalPoincareInverse' depends on axioms: [propext, Quot.sound]
'QFMT.reduceCharge_symplecticForm' depends on axioms: [propext, Quot.sound]
'QFMT.reduceChargeEquivZero' depends on axioms: [propext, Quot.sound]
'QFMT.numericalPoincareInverseMatrix_eq_neg' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.numericalPoincareMatrix_mul_inverse' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.numericalPoincareMatrix_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.numericalPoincareMatrix_fourth' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.numericalPoincareMatrix_preserves_pairing' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.PoincareCohomology.transform_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.PoincareCohomology.transform_omega' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.PoincareCohomology.transform_sourceEvenClass' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.PoincareCohomology.transform_eq_numericalPoincareMatrix' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'QFMT.QuantumTorus.U_mul_V' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.QuantumTorus.quantumFourier_monomial' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.QuantumTorus.quantumFourier_fourth' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteFourier_weyl_intertwining' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteFourier_conj_U' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteFourier_conj_V' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.modTwo_fourier_conj_U' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.modThree_fourier_conj_U' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.oddPhaseCoefficient_spec' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.even_no_phaseCoefficient' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.normalizedFiniteFourierMatrix_conjTranspose_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.normalizedFiniteFourierMatrix_mem_unitaryGroup' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.unitaryFiniteFourier_norm' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.unitaryFiniteFourier_inner' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.unitaryFiniteFourier_conj_weyl' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteDeltaState_clock_eigenstate' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteFourierCharacterState_translation_eigenstate' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.cyclicConvolutionMatrix_convolution' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.unitaryFourier_diagonalizes_cyclicConvolution' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.cyclicConvolutionOperator_hasEigenvector' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.cyclicConvolution_charpoly_factorization' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.cyclicConvolution_spectralDeterminant' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.cyclicConvolution_trace_power_return' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.cyclicConvolution_trace_power_spectral' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.cyclicConvolution_trace_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.cyclicConvolutionMatrix_isHermitian' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.cyclicConvolutionOperator_isSelfAdjoint' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.cyclicFourierSymbol_im_eq_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteChargeToQuantumDoubleLabel_poincare' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.quantumDoubleQuarterTurn_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.quantumDoubleQuarterTurn_fourth' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.quantumDoubleQuarterTurn_twist' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.quantumDoubleQuarterTurn_monodromy' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.quantumDoubleQuarterTurn_involutive_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.quantumDoubleQuarterTurn_preserves_twist_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.quantumDoubleQuarterTurn_preserves_monodromy_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.quantumDoubleQuarterTurn_does_not_preserve_twist' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.quantumDoubleQuarterTurn_does_not_preserve_monodromy' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteFourierWeylPhase_eq_quantumDoubleTwist' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.reduceLattice_quantumFourierRotate' depends on axioms: [propext, Quot.sound]
'QFMT.finitePoincare_relabel_basis' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteFrobeniusShadow_Z_genus_eq_smul_id' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteFrobeniusShadow_two_Z_genus' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteFrobeniusShadow_three_Z_genus' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.cmcmTopologicalGluingRegularity' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteChargeFieldGluingEquiv' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteChargeFieldGluingEquiv_poincare' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.numericalPoincareTopHom_reduceCharge' depends on axioms: [propext, Classical.choice, Quot.sound]
'QFMT.finiteChargeFieldGluingEquiv_reduce_poincare' depends on axioms: [propext, Classical.choice, Quot.sound]
```

`propext`, `Classical.choice`, and `Quot.sound` are standard Lean
dependencies accepted by the project policy. No declaration above depends on
`sorryAx` or a custom project axiom.
