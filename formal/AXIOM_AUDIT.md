# Rung-1 axiom audit

Command:

```bash
cd formal
lake env lean QFMT/AxiomAudit.lean
```

Output under Lean 4.28.0 and Mathlib v4.28.0:

```text
'QFMT.reduceCharge_numericalPoincareAction' depends on axioms: [propext, Quot.sound]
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
```

`propext`, `Classical.choice`, and `Quot.sound` are standard Lean
dependencies accepted by the project policy. No declaration above depends on
`sorryAx` or a custom project axiom.
