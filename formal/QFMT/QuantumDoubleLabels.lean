import QFMT.FiniteFourier
import Mathlib.Analysis.Fourier.FiniteAbelian.PontryaginDuality

/-!
# Cyclic quantum-double labels and the transported quarter-turn

This file freezes an independently typed finite label model.  For nonzero
`n`, an electric exponent is converted into an actual complex additive
character of `ZMod n`, while the magnetic coordinate remains an element of
`ZMod n`:

`(e, m) ↦ (χₑ, m)`.

Fusion is the additive product law, the twist is `χₑ(m)`, and the symmetric
scalar called `quantumDoubleMonodromy` is the mutual-monodromy (double
braiding) pairing.  It is not a categorical braiding.

Conjugating the already verified coordinate rotation `(e, m) ↦ (m, -e)`
through the label equivalence gives a lawful additive label automorphism.  It
inverts twist and mutual monodromy for general `n`; at `n = 2` the inverse
phases coincide with the original phases and the map is the unsigned
electric--magnetic swap.  For every `n > 2`, explicit witnesses prove that
twist and mutual monodromy are not preserved.

These statements construct neither a braided tensor functor nor a defect,
wall, modular tensor category, geometric Fourier--Mukai transform, or
label-register quantum operation.  In particular, the commuting square below
uses the project-local coordinate action, not an induced geometric transform.
-/

noncomputable section

namespace QFMT

open scoped ZMod

/-- Electric labels are actual complex-valued characters of the cyclic group. -/
abbrev CyclicElectricCharacter (n : ℕ) :=
  AddChar (ZMod n) ℂ

/--
The independently typed cyclic quantum-double label space, in frozen
electric-character/magnetic-flux order.
-/
abbrev QuantumDoubleLabel (n : ℕ) :=
  CyclicElectricCharacter n × ZMod n

/-- Positive-exponent identification of an electric exponent with a character. -/
noncomputable def electricCharacterEquiv (n : ℕ) [NeZero n] :
    ZMod n ≃+ CyclicElectricCharacter n :=
  AddChar.zmodAddEquiv

/-- Evaluation of the selected character is the canonical cyclic phase. -/
@[simp]
theorem electricCharacterEquiv_apply
    (n : ℕ) [NeZero n] (e m : ZMod n) :
    electricCharacterEquiv n e m = ZMod.stdAddChar (e * m) := by
  change
    ((AddChar.circleEquivComplex (AddChar.zmod n e)) m : ℂ) =
      ZMod.stdAddChar (e * m)
  rfl

/-- The character pairing selected above is symmetric in its two exponents. -/
theorem electricCharacterEquiv_apply_comm
    (n : ℕ) [NeZero n] (e m : ZMod n) :
    electricCharacterEquiv n e m =
      electricCharacterEquiv n m e := by
  simp only [electricCharacterEquiv_apply, mul_comm]

/--
Convert the first modular coordinate into an electric character while
retaining the second coordinate as magnetic flux.
-/
noncomputable def finiteChargeToQuantumDoubleLabel
    (n : ℕ) [NeZero n] :
    FiniteCharge n ≃+ QuantumDoubleLabel n :=
  AddEquiv.prodCongr (electricCharacterEquiv n) (AddEquiv.refl (ZMod n))

@[simp]
theorem finiteChargeToQuantumDoubleLabel_apply
    (n : ℕ) [NeZero n] (e m : ZMod n) :
    finiteChargeToQuantumDoubleLabel n (e, m) =
      (electricCharacterEquiv n e, m) :=
  rfl

@[simp]
theorem finiteChargeToQuantumDoubleLabel_symm_apply
    (n : ℕ) [NeZero n] (x : QuantumDoubleLabel n) :
    (finiteChargeToQuantumDoubleLabel n).symm x =
      ((electricCharacterEquiv n).symm x.1, x.2) :=
  rfl

/-- Fusion of labels is the product additive-group law. -/
def quantumDoubleFusion {n : ℕ}
    (x y : QuantumDoubleLabel n) : QuantumDoubleLabel n :=
  x + y

/-- The vacuum label. -/
def quantumDoubleVacuum (n : ℕ) : QuantumDoubleLabel n :=
  0

/-- The fusion dual of a label. -/
def quantumDoubleDual {n : ℕ}
    (x : QuantumDoubleLabel n) : QuantumDoubleLabel n :=
  -x

@[simp]
theorem quantumDoubleFusion_vacuum_left
    {n : ℕ} (x : QuantumDoubleLabel n) :
    quantumDoubleFusion (quantumDoubleVacuum n) x = x := by
  simp [quantumDoubleFusion, quantumDoubleVacuum]

@[simp]
theorem quantumDoubleFusion_vacuum_right
    {n : ℕ} (x : QuantumDoubleLabel n) :
    quantumDoubleFusion x (quantumDoubleVacuum n) = x := by
  simp [quantumDoubleFusion, quantumDoubleVacuum]

theorem quantumDoubleFusion_assoc
    {n : ℕ} (x y z : QuantumDoubleLabel n) :
    quantumDoubleFusion (quantumDoubleFusion x y) z =
      quantumDoubleFusion x (quantumDoubleFusion y z) := by
  simp [quantumDoubleFusion, add_assoc]

theorem quantumDoubleFusion_comm
    {n : ℕ} (x y : QuantumDoubleLabel n) :
    quantumDoubleFusion x y = quantumDoubleFusion y x := by
  simp [quantumDoubleFusion, add_comm]

@[simp]
theorem quantumDoubleFusion_dual
    {n : ℕ} (x : QuantumDoubleLabel n) :
    quantumDoubleFusion x (quantumDoubleDual x) =
      quantumDoubleVacuum n := by
  simp [quantumDoubleFusion, quantumDoubleDual, quantumDoubleVacuum]

/-- The ordered scalar phase `χₓ(mᵧ)`.  This is not an `R`-matrix. -/
def quantumDoubleOrderedPhase {n : ℕ}
    (x y : QuantumDoubleLabel n) : ℂ :=
  x.1 y.2

/-- The topological twist scalar `χ(m)` of a cyclic label. -/
def quantumDoubleTwist {n : ℕ}
    (x : QuantumDoubleLabel n) : ℂ :=
  x.1 x.2

/--
The symmetric mutual-monodromy scalar
`χₓ(mᵧ) χᵧ(mₓ)`.  It models the scalar of a double braiding; it does not
construct categorical braiding data.
-/
def quantumDoubleMonodromy {n : ℕ}
    (x y : QuantumDoubleLabel n) : ℂ :=
  quantumDoubleOrderedPhase x y * quantumDoubleOrderedPhase y x

theorem quantumDoubleMonodromy_comm
    {n : ℕ} (x y : QuantumDoubleLabel n) :
    quantumDoubleMonodromy x y = quantumDoubleMonodromy y x := by
  simp [quantumDoubleMonodromy, mul_comm]

@[simp]
theorem quantumDoubleOrderedPhase_from_charge
    (n : ℕ) [NeZero n] (e m e' m' : ZMod n) :
    quantumDoubleOrderedPhase
        (finiteChargeToQuantumDoubleLabel n (e, m))
        (finiteChargeToQuantumDoubleLabel n (e', m')) =
      ZMod.stdAddChar (e * m') := by
  exact electricCharacterEquiv_apply n e m'

@[simp]
theorem quantumDoubleTwist_from_charge
    (n : ℕ) [NeZero n] (e m : ZMod n) :
    quantumDoubleTwist
        (finiteChargeToQuantumDoubleLabel n (e, m)) =
      ZMod.stdAddChar (e * m) := by
  exact electricCharacterEquiv_apply n e m

@[simp]
theorem quantumDoubleMonodromy_from_charge
    (n : ℕ) [NeZero n] (e m e' m' : ZMod n) :
    quantumDoubleMonodromy
        (finiteChargeToQuantumDoubleLabel n (e, m))
        (finiteChargeToQuantumDoubleLabel n (e', m')) =
      ZMod.stdAddChar (e * m' + e' * m) := by
  simp only [quantumDoubleMonodromy,
    quantumDoubleOrderedPhase_from_charge]
  rw [← ZMod.stdAddChar.map_add_eq_mul]

/--
The central scalar in the verified Weyl-intertwining formula is exactly the
twist of the corresponding operator-index label.

This compares scalars and indices only.  It is not an equivalence between the
`n`-dimensional Fourier Hilbert space and the `n²`-element label register.
-/
theorem finiteFourierWeylPhase_eq_quantumDoubleTwist
    (n : ℕ) [NeZero n] (e m : ZMod n) :
    ZMod.stdAddChar (e * m) =
      quantumDoubleTwist
        (finiteChargeToQuantumDoubleLabel n (e, m)) := by
  rw [quantumDoubleTwist_from_charge]

/--
The selected coordinate quarter-turn transported to the distinct label type.
-/
noncomputable def quantumDoubleQuarterTurn
    (n : ℕ) [NeZero n] :
    QuantumDoubleLabel n ≃+ QuantumDoubleLabel n :=
  (finiteChargeToQuantumDoubleLabel n).symm.trans
    ((finitePoincareEquiv n).trans
      (finiteChargeToQuantumDoubleLabel n))

@[simp]
theorem quantumDoubleQuarterTurn_apply
    (n : ℕ) [NeZero n]
    (χ : CyclicElectricCharacter n) (m : ZMod n) :
    quantumDoubleQuarterTurn n (χ, m) =
      (electricCharacterEquiv n m,
        -(electricCharacterEquiv n).symm χ) := by
  rfl

/--
The exact coordinate-to-label square.  Both horizontal maps here are defined
project-local algebraic maps; no geometric Fourier--Mukai map occurs in this
statement.
-/
@[simp]
theorem finiteChargeToQuantumDoubleLabel_poincare
    (n : ℕ) [NeZero n] (q : FiniteCharge n) :
    finiteChargeToQuantumDoubleLabel n
        (finitePoincareAction n q) =
      quantumDoubleQuarterTurn n
        (finiteChargeToQuantumDoubleLabel n q) := by
  simp [quantumDoubleQuarterTurn, finitePoincareEquiv]

@[simp]
theorem quantumDoubleQuarterTurn_vacuum
    (n : ℕ) [NeZero n] :
    quantumDoubleQuarterTurn n (quantumDoubleVacuum n) =
      quantumDoubleVacuum n :=
  map_zero (quantumDoubleQuarterTurn n)

theorem quantumDoubleQuarterTurn_fusion
    (n : ℕ) [NeZero n] (x y : QuantumDoubleLabel n) :
    quantumDoubleQuarterTurn n (quantumDoubleFusion x y) =
      quantumDoubleFusion
        (quantumDoubleQuarterTurn n x)
        (quantumDoubleQuarterTurn n y) :=
  map_add (quantumDoubleQuarterTurn n) x y

@[simp]
theorem quantumDoubleQuarterTurn_dual
    (n : ℕ) [NeZero n] (x : QuantumDoubleLabel n) :
    quantumDoubleQuarterTurn n (quantumDoubleDual x) =
      quantumDoubleDual (quantumDoubleQuarterTurn n x) :=
  map_neg (quantumDoubleQuarterTurn n) x

@[simp]
theorem quantumDoubleQuarterTurn_sq
    (n : ℕ) [NeZero n] (x : QuantumDoubleLabel n) :
    quantumDoubleQuarterTurn n (quantumDoubleQuarterTurn n x) =
      -x := by
  rw [← (finiteChargeToQuantumDoubleLabel n).apply_symm_apply x]
  repeat' rw [← finiteChargeToQuantumDoubleLabel_poincare]
  rw [finitePoincareAction_sq]
  rw [show
    (-((finiteChargeToQuantumDoubleLabel n).symm x).1,
      -((finiteChargeToQuantumDoubleLabel n).symm x).2) =
        -((finiteChargeToQuantumDoubleLabel n).symm x) by
          ext <;> rfl]
  rw [map_neg,
    (finiteChargeToQuantumDoubleLabel n).apply_symm_apply]

@[simp]
theorem quantumDoubleQuarterTurn_fourth
    (n : ℕ) [NeZero n] (x : QuantumDoubleLabel n) :
    quantumDoubleQuarterTurn n
        (quantumDoubleQuarterTurn n
          (quantumDoubleQuarterTurn n
            (quantumDoubleQuarterTurn n x))) = x := by
  rw [quantumDoubleQuarterTurn_sq, quantumDoubleQuarterTurn_sq, neg_neg]

/-- The ordered phase is sent to the inverse phase with its arguments swapped. -/
theorem quantumDoubleQuarterTurn_orderedPhase
    (n : ℕ) [NeZero n] (x y : QuantumDoubleLabel n) :
    quantumDoubleOrderedPhase
        (quantumDoubleQuarterTurn n x)
        (quantumDoubleQuarterTurn n y) =
      (quantumDoubleOrderedPhase y x)⁻¹ := by
  let q := (finiteChargeToQuantumDoubleLabel n).symm x
  let q' := (finiteChargeToQuantumDoubleLabel n).symm y
  have hx : x = finiteChargeToQuantumDoubleLabel n q :=
    ((finiteChargeToQuantumDoubleLabel n).apply_symm_apply x).symm
  have hy : y = finiteChargeToQuantumDoubleLabel n q' :=
    ((finiteChargeToQuantumDoubleLabel n).apply_symm_apply y).symm
  rcases q with ⟨e, m⟩
  rcases q' with ⟨e', m'⟩
  rw [hx, hy, ← finiteChargeToQuantumDoubleLabel_poincare,
    ← finiteChargeToQuantumDoubleLabel_poincare]
  simp only [quantumDoubleOrderedPhase_from_charge,
    finitePoincareAction]
  rw [show m * -e' = -(e' * m) by ring]
  exact AddChar.map_neg_eq_inv _ _

/-- The transported quarter-turn inverts the twist for every nonzero modulus. -/
@[simp]
theorem quantumDoubleQuarterTurn_twist
    (n : ℕ) [NeZero n] (x : QuantumDoubleLabel n) :
    quantumDoubleTwist (quantumDoubleQuarterTurn n x) =
      (quantumDoubleTwist x)⁻¹ := by
  let q := (finiteChargeToQuantumDoubleLabel n).symm x
  have hx : x = finiteChargeToQuantumDoubleLabel n q :=
    ((finiteChargeToQuantumDoubleLabel n).apply_symm_apply x).symm
  rcases q with ⟨e, m⟩
  rw [hx, ← finiteChargeToQuantumDoubleLabel_poincare]
  simp only [quantumDoubleTwist_from_charge, finitePoincareAction]
  rw [show m * -e = -(e * m) by ring]
  exact AddChar.map_neg_eq_inv _ _

/--
The transported quarter-turn inverts mutual monodromy for every nonzero
modulus.
-/
@[simp]
theorem quantumDoubleQuarterTurn_monodromy
    (n : ℕ) [NeZero n] (x y : QuantumDoubleLabel n) :
    quantumDoubleMonodromy
        (quantumDoubleQuarterTurn n x)
        (quantumDoubleQuarterTurn n y) =
      (quantumDoubleMonodromy x y)⁻¹ := by
  let q := (finiteChargeToQuantumDoubleLabel n).symm x
  let q' := (finiteChargeToQuantumDoubleLabel n).symm y
  have hx : x = finiteChargeToQuantumDoubleLabel n q :=
    ((finiteChargeToQuantumDoubleLabel n).apply_symm_apply x).symm
  have hy : y = finiteChargeToQuantumDoubleLabel n q' :=
    ((finiteChargeToQuantumDoubleLabel n).apply_symm_apply y).symm
  rcases q with ⟨e, m⟩
  rcases q' with ⟨e', m'⟩
  rw [hx, hy, ← finiteChargeToQuantumDoubleLabel_poincare,
    ← finiteChargeToQuantumDoubleLabel_poincare]
  simp only [quantumDoubleMonodromy_from_charge,
    finitePoincareAction]
  rw [show m * -e' + m' * -e =
    -(e * m' + e' * m) by ring]
  exact AddChar.map_neg_eq_inv _ _

/-- The actual-character label set has exactly `n²` elements for nonzero `n`. -/
theorem quantumDoubleLabel_card
    (n : ℕ) [NeZero n] :
    Fintype.card (QuantumDoubleLabel n) = n ^ 2 := by
  simp [QuantumDoubleLabel, Fintype.card_prod,
    AddChar.card_eq, ZMod.card, pow_two]

/-! ## Exact modulus-two boundary -/

theorem stdAddChar_modTwo_inv (t : ZMod 2) :
    (ZMod.stdAddChar t)⁻¹ = ZMod.stdAddChar t := by
  rw [← AddChar.map_neg_eq_inv, ZMod.neg_eq_self_mod_two]

@[simp]
theorem quantumDoubleQuarterTurn_involutive_two
    (x : QuantumDoubleLabel 2) :
    quantumDoubleQuarterTurn 2
        (quantumDoubleQuarterTurn 2 x) = x := by
  rw [quantumDoubleQuarterTurn_sq]
  rcases x with ⟨χ, m⟩
  apply Prod.ext
  · ext t
    change (-χ) t = χ t
    rw [AddChar.neg_apply', ← AddChar.map_neg_eq_inv,
      ZMod.neg_eq_self_mod_two]
  · exact ZMod.neg_eq_self_mod_two m

@[simp]
theorem quantumDoubleQuarterTurn_preserves_twist_two
    (x : QuantumDoubleLabel 2) :
    quantumDoubleTwist (quantumDoubleQuarterTurn 2 x) =
      quantumDoubleTwist x := by
  rw [quantumDoubleQuarterTurn_twist]
  let q := (finiteChargeToQuantumDoubleLabel 2).symm x
  have hx : x = finiteChargeToQuantumDoubleLabel 2 q :=
    ((finiteChargeToQuantumDoubleLabel 2).apply_symm_apply x).symm
  rcases q with ⟨e, m⟩
  rw [hx, quantumDoubleTwist_from_charge]
  exact stdAddChar_modTwo_inv (e * m)

@[simp]
theorem quantumDoubleQuarterTurn_preserves_monodromy_two
    (x y : QuantumDoubleLabel 2) :
    quantumDoubleMonodromy
        (quantumDoubleQuarterTurn 2 x)
        (quantumDoubleQuarterTurn 2 y) =
      quantumDoubleMonodromy x y := by
  rw [quantumDoubleQuarterTurn_monodromy]
  let q := (finiteChargeToQuantumDoubleLabel 2).symm x
  let q' := (finiteChargeToQuantumDoubleLabel 2).symm y
  have hx : x = finiteChargeToQuantumDoubleLabel 2 q :=
    ((finiteChargeToQuantumDoubleLabel 2).apply_symm_apply x).symm
  have hy : y = finiteChargeToQuantumDoubleLabel 2 q' :=
    ((finiteChargeToQuantumDoubleLabel 2).apply_symm_apply y).symm
  rcases q with ⟨e, m⟩
  rcases q' with ⟨e', m'⟩
  rw [hx, hy, quantumDoubleMonodromy_from_charge]
  exact stdAddChar_modTwo_inv (e * m' + e' * m)

noncomputable def modTwoElectricLabel : QuantumDoubleLabel 2 :=
  finiteChargeToQuantumDoubleLabel 2 (1, 0)

noncomputable def modTwoMagneticLabel : QuantumDoubleLabel 2 :=
  finiteChargeToQuantumDoubleLabel 2 (0, 1)

noncomputable def modTwoCompositeLabel : QuantumDoubleLabel 2 :=
  finiteChargeToQuantumDoubleLabel 2 (1, 1)

@[simp]
theorem quantumDoubleQuarterTurn_modTwo_electric :
    quantumDoubleQuarterTurn 2 modTwoElectricLabel =
      modTwoMagneticLabel := by
  change
    quantumDoubleQuarterTurn 2
        (finiteChargeToQuantumDoubleLabel 2 (1, 0)) =
      finiteChargeToQuantumDoubleLabel 2 (0, 1)
  rw [← finiteChargeToQuantumDoubleLabel_poincare]
  congr 1

@[simp]
theorem quantumDoubleQuarterTurn_modTwo_magnetic :
    quantumDoubleQuarterTurn 2 modTwoMagneticLabel =
      modTwoElectricLabel := by
  change
    quantumDoubleQuarterTurn 2
        (finiteChargeToQuantumDoubleLabel 2 (0, 1)) =
      finiteChargeToQuantumDoubleLabel 2 (1, 0)
  rw [← finiteChargeToQuantumDoubleLabel_poincare]
  congr 1

@[simp]
theorem quantumDoubleQuarterTurn_modTwo_composite :
    quantumDoubleQuarterTurn 2 modTwoCompositeLabel =
      modTwoCompositeLabel := by
  change
    quantumDoubleQuarterTurn 2
        (finiteChargeToQuantumDoubleLabel 2 (1, 1)) =
      finiteChargeToQuantumDoubleLabel 2 (1, 1)
  rw [← finiteChargeToQuantumDoubleLabel_poincare]
  congr 1

theorem quantumDoubleLabel_card_two :
    Fintype.card (QuantumDoubleLabel 2) = 4 := by
  norm_num [quantumDoubleLabel_card]

/-! ## The exact obstruction above modulus two -/

theorem stdAddChar_one_ne_inv
    (n : ℕ) [NeZero n] (hn : 2 < n) :
    ZMod.stdAddChar (1 : ZMod n) ≠
      (ZMod.stdAddChar (1 : ZMod n))⁻¹ := by
  letI : Fact (2 < n) := ⟨hn⟩
  intro h
  rw [← AddChar.map_neg_eq_inv] at h
  have harg : (1 : ZMod n) = -1 :=
    ZMod.injective_stdAddChar h
  exact ZMod.neg_one_ne_one harg.symm

/-- The canonical dyon witness `(e,m)=(1,1)`. -/
noncomputable def quantumDoubleDyonGenerator
    (n : ℕ) [NeZero n] : QuantumDoubleLabel n :=
  finiteChargeToQuantumDoubleLabel n (1, 1)

/-- The canonical purely electric witness. -/
noncomputable def quantumDoubleElectricGenerator
    (n : ℕ) [NeZero n] : QuantumDoubleLabel n :=
  finiteChargeToQuantumDoubleLabel n (1, 0)

/-- The canonical purely magnetic witness. -/
noncomputable def quantumDoubleMagneticGenerator
    (n : ℕ) [NeZero n] : QuantumDoubleLabel n :=
  finiteChargeToQuantumDoubleLabel n (0, 1)

@[simp]
theorem quantumDoubleTwist_dyonGenerator
    (n : ℕ) [NeZero n] :
    quantumDoubleTwist (quantumDoubleDyonGenerator n) =
      ZMod.stdAddChar (1 : ZMod n) := by
  change
    quantumDoubleTwist
        (finiteChargeToQuantumDoubleLabel n (1, 1)) =
      ZMod.stdAddChar (1 : ZMod n)
  rw [quantumDoubleTwist_from_charge]
  norm_num

@[simp]
theorem quantumDoubleMonodromy_electric_magnetic
    (n : ℕ) [NeZero n] :
    quantumDoubleMonodromy
        (quantumDoubleElectricGenerator n)
        (quantumDoubleMagneticGenerator n) =
      ZMod.stdAddChar (1 : ZMod n) := by
  change
    quantumDoubleMonodromy
        (finiteChargeToQuantumDoubleLabel n (1, 0))
        (finiteChargeToQuantumDoubleLabel n (0, 1)) =
      ZMod.stdAddChar (1 : ZMod n)
  rw [quantumDoubleMonodromy_from_charge]
  norm_num

/--
For every `n > 2`, the transported quarter-turn fails to preserve the twist
on the canonical dyon.
-/
theorem quantumDoubleQuarterTurn_does_not_preserve_twist
    (n : ℕ) [NeZero n] (hn : 2 < n) :
    quantumDoubleTwist
        (quantumDoubleQuarterTurn n
          (quantumDoubleDyonGenerator n)) ≠
      quantumDoubleTwist (quantumDoubleDyonGenerator n) := by
  rw [quantumDoubleQuarterTurn_twist,
    quantumDoubleTwist_dyonGenerator]
  exact Ne.symm (stdAddChar_one_ne_inv n hn)

/--
For every `n > 2`, the transported quarter-turn fails to preserve mutual
monodromy on the canonical electric/magnetic pair.
-/
theorem quantumDoubleQuarterTurn_does_not_preserve_monodromy
    (n : ℕ) [NeZero n] (hn : 2 < n) :
    quantumDoubleMonodromy
        (quantumDoubleQuarterTurn n
          (quantumDoubleElectricGenerator n))
        (quantumDoubleQuarterTurn n
          (quantumDoubleMagneticGenerator n)) ≠
      quantumDoubleMonodromy
        (quantumDoubleElectricGenerator n)
        (quantumDoubleMagneticGenerator n) := by
  rw [quantumDoubleQuarterTurn_monodromy,
    quantumDoubleMonodromy_electric_magnetic]
  exact Ne.symm (stdAddChar_one_ne_inv n hn)

end QFMT
