import QFMT.EllipticGeometry
import QFMT.ConditionalNumericalBridge
import QFMT.EllipticChargeExamples
import QFMT.PoincareCohomology
import QFMT.QuantumTorus
import QFMT.FiniteFourier
import QFMT.FiniteFourierUnitary
import QFMT.FiniteWeylSewing
import QFMT.FiniteWeylQuantization
import QFMT.FiniteWeylBasis
import QFMT.FiniteFourierEigenstates
import QFMT.FiniteConvolutionSpectrum
import QFMT.FiniteConvolutionSewing
import QFMT.QuantumDoubleLabels
import QFMT.FiniteFrobeniusShadow
import QFMT.TopologicalChargeGluing
import QFMT.SelectedCMArithmetic

/-!
# Abelian QFM Corridor axiom audit

This file keeps the kernel dependencies of the Rung-0 scaffold and the
Rung-1 algebraic release, together with the conditional rank--degree,
cohomological, quantum-torus, finite-Fourier, and finite-CMCM-shadow corridor
headlines, together with the finite spectral branch, visible in the ordinary
package build and in CI. The selected-CM arithmetic pilot is audited as a
separate local input/operator certificate, without a global spectral claim.
-/

#print axioms QFMT.reduceCharge_numericalPoincareAction
#print axioms QFMT.inducedRankDegreeAction_eq_numericalPoincare_of_basis
#print axioms QFMT.conditional_numericalPoincare_triangle
#print axioms QFMT.conditional_finitePoincare_triangle
#print axioms QFMT.selectedEllipticCurve_discriminant
#print axioms QFMT.selectedEllipticCurve_discriminant_ne_zero
#print axioms QFMT.selectedEllipticCurve_isElliptic
#print axioms QFMT.numericalPoincareMatrix_det
#print axioms QFMT.numericalPoincareMatrix_mulVec
#print axioms QFMT.numericalPoincareAction_fourth
#print axioms QFMT.numericalPoincareAction_preserves_symplectic
#print axioms QFMT.finitePoincareAction_fourth
#print axioms QFMT.finitePoincareAction_preserves_symplectic
#print axioms QFMT.finiteCharge_zero_infinite
#print axioms QFMT.finiteCharge_one_subsingleton
#print axioms QFMT.finiteCharge_card
#print axioms QFMT.finiteCharge_operational
#print axioms QFMT.reduceCharge_numericalPoincareInverse
#print axioms QFMT.reduceCharge_symplecticForm
#print axioms QFMT.reduceChargeEquivZero
#print axioms QFMT.numericalPoincareInverseMatrix_eq_neg
#print axioms QFMT.numericalPoincareMatrix_mul_inverse
#print axioms QFMT.numericalPoincareMatrix_sq
#print axioms QFMT.numericalPoincareMatrix_fourth
#print axioms QFMT.numericalPoincareMatrix_preserves_pairing
#print axioms QFMT.PoincareCohomology.transform_one
#print axioms QFMT.PoincareCohomology.transform_omega
#print axioms QFMT.PoincareCohomology.transform_sourceEvenClass
#print axioms QFMT.PoincareCohomology.transform_eq_numericalPoincareMatrix
#print axioms QFMT.QuantumTorus.U_mul_V
#print axioms QFMT.QuantumTorus.quantumFourier_monomial
#print axioms QFMT.QuantumTorus.quantumFourier_fourth
#print axioms QFMT.finiteFourier_weyl_intertwining
#print axioms QFMT.finiteFourier_conj_U
#print axioms QFMT.finiteFourier_conj_V
#print axioms QFMT.modTwo_fourier_conj_U
#print axioms QFMT.modThree_fourier_conj_U
#print axioms QFMT.oddPhaseCoefficient_spec
#print axioms QFMT.even_no_phaseCoefficient
#print axioms QFMT.normalizedFiniteFourierMatrix_conjTranspose_mul
#print axioms QFMT.normalizedFiniteFourierMatrix_mem_unitaryGroup
#print axioms QFMT.unitaryFiniteFourier_norm
#print axioms QFMT.unitaryFiniteFourier_inner
#print axioms QFMT.unitaryFiniteFourier_conj_weyl
#print axioms QFMT.finiteHilbertWeyl_comp
#print axioms QFMT.finiteHilbertWeylLinear_comp
#print axioms QFMT.finiteWeylQuantization_delta
#print axioms QFMT.finiteWeylQuantization_twistedConvolution
#print axioms QFMT.finiteWeylQuantization_matrixEntry
#print axioms QFMT.finiteWeylQuantization_coefficientRecovery
#print axioms QFMT.finiteWeylQuantization_injective
#print axioms QFMT.finiteWeylQuantization_finrank_eq
#print axioms QFMT.finiteWeylQuantization_surjective
#print axioms QFMT.finiteWeylQuantizationEquiv
#print axioms QFMT.finiteWeylBasis
#print axioms QFMT.finiteWeylBasis_apply
#print axioms QFMT.finiteWeylTwistedConvolution_assoc
#print axioms QFMT.finiteHilbertWeylLinear_zero_zero
#print axioms QFMT.finiteWeylTwistedConvolution_delta_zero_left
#print axioms QFMT.finiteWeylTwistedConvolution_delta_zero_right
#print axioms QFMT.finiteDeltaState_clock_eigenstate
#print axioms QFMT.finiteFourierCharacterState_translation_eigenstate
#print axioms QFMT.cyclicConvolutionMatrix_convolution
#print axioms QFMT.unitaryFourier_diagonalizes_cyclicConvolution
#print axioms QFMT.cyclicConvolutionOperator_hasEigenvector
#print axioms QFMT.cyclicConvolution_charpoly_factorization
#print axioms QFMT.cyclicConvolution_spectralDeterminant
#print axioms QFMT.cyclicConvolution_trace_power_return
#print axioms QFMT.cyclicConvolution_trace_power_spectral
#print axioms QFMT.cyclicConvolution_trace_formula
#print axioms QFMT.cyclicConvolutionMatrix_isHermitian
#print axioms QFMT.cyclicConvolutionOperator_isSelfAdjoint
#print axioms QFMT.cyclicFourierSymbol_im_eq_zero
#print axioms QFMT.cyclicConvolution_assoc
#print axioms QFMT.cyclicDeltaKernel_convolution
#print axioms QFMT.cyclicConvolution_deltaKernel
#print axioms QFMT.cyclicConvolutionOperator_convolution
#print axioms QFMT.cyclicConvolutionOperator_delta
#print axioms QFMT.cyclicFourierSymbol_convolution
#print axioms QFMT.cyclicConvolution_trace_composition_return
#print axioms QFMT.cyclicConvolution_trace_composition_spectral
#print axioms QFMT.finiteChargeToQuantumDoubleLabel_poincare
#print axioms QFMT.quantumDoubleQuarterTurn_sq
#print axioms QFMT.quantumDoubleQuarterTurn_fourth
#print axioms QFMT.quantumDoubleQuarterTurn_twist
#print axioms QFMT.quantumDoubleQuarterTurn_monodromy
#print axioms QFMT.quantumDoubleQuarterTurn_involutive_two
#print axioms QFMT.quantumDoubleQuarterTurn_preserves_twist_two
#print axioms QFMT.quantumDoubleQuarterTurn_preserves_monodromy_two
#print axioms QFMT.quantumDoubleQuarterTurn_does_not_preserve_twist
#print axioms QFMT.quantumDoubleQuarterTurn_does_not_preserve_monodromy
#print axioms QFMT.finiteFourierWeylPhase_eq_quantumDoubleTwist
#print axioms QFMT.reduceLattice_quantumFourierRotate
#print axioms QFMT.finitePoincare_relabel_basis
#print axioms QFMT.finiteFrobeniusShadow_Z_genus_eq_smul_id
#print axioms QFMT.finiteFrobeniusShadow_two_Z_genus
#print axioms QFMT.finiteFrobeniusShadow_three_Z_genus
#print axioms QFMT.cmcmTopologicalGluingRegularity
#print axioms QFMT.finiteChargeFieldGluingEquiv
#print axioms QFMT.finiteChargeFieldGluingEquiv_poincare
#print axioms QFMT.numericalPoincareTopHom_reduceCharge
#print axioms QFMT.finiteChargeFieldGluingEquiv_reduce_poincare
#print axioms QFMT.selectedCMReduction_discriminant_ne_zero
#print axioms QFMT.selectedCMScaledAffinePoints_card
#print axioms QFMT.selectedCMScaledTrace_eq
#print axioms QFMT.selectedCMLocalCompanionMatrix_trace
#print axioms QFMT.selectedCMLocalCompanionMatrix_det
#print axioms QFMT.selectedCMLocalCompanionMatrix_charpoly
#print axioms QFMT.selectedCMLocalCompanionMatrix_eulerFactor
#print axioms QFMT.selectedCMLocalCompanionOperator_trace
#print axioms QFMT.selectedCMLocalCompanionOperator_eq_weylQuantization
#print axioms QFMT.selectedCMScaledWeylKernel_eq
#print axioms QFMT.selectedCMScaledLocalCompanionOperator_eq
#print axioms QFMT.selectedCMPointCount_three
#print axioms QFMT.selectedCMPointCount_five
#print axioms QFMT.selectedCMPointCount_thirteen
#print axioms QFMT.selectedCMTrace_three
#print axioms QFMT.selectedCMTrace_five
#print axioms QFMT.selectedCMTrace_thirteen
