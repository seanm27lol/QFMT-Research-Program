import QFMT.EllipticCharge
import RequestProject.Cob2GeometricSecondCountableGluing
import Mathlib.Topology.Instances.ZMod

/-!
# Topological gluing of modular charge fields

This module is a narrow QFMT/CMCM integration theorem.  It regards the
existing modular charge type as a discrete topological space and proves that
continuous charge fields on CMCM's topological seam pushout are equivalent to
pairs of continuous fields on the two pieces which agree on the common seam.
The equivalence is equivariant for the already verified finite Poincare
quarter-turn.

The carrier used here is CMCM's canonical compact, Hausdorff,
second-countable `TopCat` pushout.  The theorem is the universal sewing law for
maps out of that pushout.  It does not construct a locally Euclidean or smooth
gluing, a geometric bordism category, factorization homology, a topological
defect, a state-space TQFT, or geometric Fourier--Mukai provenance.  Under
Mathlib's convention `ZMod 0 = ℤ`, the type named `FiniteCharge 0` is infinite;
all statements below intentionally preserve that edge case.
-/

open CategoryTheory CategoryTheory.Limits

noncomputable section

namespace QFMT

open Cob2GeometricPrelude

/-- The modular charge set with its product discrete topology. -/
abbrev finiteChargeSpace (n : ℕ) : TopCat :=
  TopCat.of (FiniteCharge n)

/-- The defined modular Poincare quarter-turn as a continuous endomorphism. -/
noncomputable def finitePoincareTopHom (n : ℕ) :
    finiteChargeSpace n ⟶ finiteChargeSpace n :=
  TopCat.ofHom
    ⟨finitePoincareAction n, continuous_of_discreteTopology⟩

/-- The inverse quarter-turn as a continuous endomorphism. -/
noncomputable def finitePoincareInverseTopHom (n : ℕ) :
    finiteChargeSpace n ⟶ finiteChargeSpace n :=
  TopCat.ofHom
    ⟨finitePoincareInverse n, continuous_of_discreteTopology⟩

/-- The modular Poincare quarter-turn as a topological automorphism. -/
noncomputable def finitePoincareTopIso (n : ℕ) :
    finiteChargeSpace n ≅ finiteChargeSpace n where
  hom := finitePoincareTopHom n
  inv := finitePoincareInverseTopHom n
  hom_inv_id := by
    apply ConcreteCategory.hom_ext
    intro q
    exact finitePoincareInverse_action n q
  inv_hom_id := by
    apply ConcreteCategory.hom_ext
    intro q
    exact finitePoincareAction_inverse n q

/-! The integral-to-modular charge square at the level of discrete spaces. -/

instance numericalChargeTopologicalSpace : TopologicalSpace NumericalCharge := ⊥

instance numericalChargeDiscreteTopology : DiscreteTopology NumericalCharge :=
  ⟨rfl⟩

/-- The integral rank-degree charge lattice with its explicit discrete topology. -/
abbrev numericalChargeSpace : TopCat := TopCat.of NumericalCharge

/-- The defined integral quarter-turn as a continuous map. -/
noncomputable def numericalPoincareTopHom :
    numericalChargeSpace ⟶ numericalChargeSpace :=
  TopCat.ofHom
    ⟨numericalPoincareAction, continuous_of_discreteTopology⟩

/-- Coordinatewise reduction as a continuous map of discrete charge spaces. -/
noncomputable def reduceChargeTopHom (n : ℕ) :
    numericalChargeSpace ⟶ finiteChargeSpace n :=
  TopCat.ofHom
    ⟨reduceCharge n, continuous_of_discreteTopology⟩

/-- The existing arithmetic reduction square as an equality in `TopCat`. -/
theorem numericalPoincareTopHom_reduceCharge (n : ℕ) :
    numericalPoincareTopHom ≫ reduceChargeTopHom n =
      reduceChargeTopHom n ≫ finitePoincareTopHom n := by
  apply ConcreteCategory.hom_ext
  intro q
  exact reduceCharge_numericalPoincareAction n q

variable {M N P : OrientedClosedSmoothOneManifold}

/-- The three global topological properties proved for the CMCM seam pushout. -/
structure TopologicalGluingRegularity (X : TopCat) : Prop where
  compact : IsCompact (Set.univ : Set X)
  hausdorff : T2Space X
  secondCountable : SecondCountableTopology X

/-- Package CMCM's compactness, Hausdorffness, and second countability theorem. -/
theorem cmcmTopologicalGluingRegularity
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P) :
    TopologicalGluingRegularity (W.topologicalGluingCarrier V) where
  compact := W.topologicalGluingCarrier_isCompact V
  hausdorff := W.topologicalGluingCarrier_t2Space V
  secondCountable := W.topologicalGluingCarrier_secondCountable V

/-- The CMCM carrier on which charge fields are sewn is compact. -/
theorem finiteChargeGluingCarrier_isCompact
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P) :
    IsCompact (Set.univ : Set (W.topologicalGluingCarrier V)) :=
  W.topologicalGluingCarrier_isCompact V

/-- The CMCM carrier on which charge fields are sewn is Hausdorff. -/
theorem finiteChargeGluingCarrier_t2Space
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P) :
    T2Space (W.topologicalGluingCarrier V) :=
  W.topologicalGluingCarrier_t2Space V

/-- The CMCM carrier on which charge fields are sewn is second countable. -/
theorem finiteChargeGluingCarrier_secondCountable
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P) :
    SecondCountableTopology (W.topologicalGluingCarrier V) :=
  W.topologicalGluingCarrier_secondCountable V

/-- A pair of modular-charge fields on two cobordisms whose seam restrictions
agree. -/
structure CompatibleFiniteChargeFields
    (n : ℕ)
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P) where
  left : TopCat.of W.underlying.W ⟶ finiteChargeSpace n
  right : TopCat.of V.underlying.W ⟶ finiteChargeSpace n
  seam :
    W.underlying.outgoingBoundaryTopMap ≫ left =
      V.underlying.incomingBoundaryTopMap ≫ right

/-- Restrict a global modular-charge field to the two pieces. -/
noncomputable def restrictFiniteChargeField
    (n : ℕ)
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P)
    (h : W.topologicalGluingCarrier V ⟶ finiteChargeSpace n) :
    CompatibleFiniteChargeFields n W V where
  left := W.topologicalGluingInl V ≫ h
  right := W.topologicalGluingInr V ≫ h
  seam := by
    apply ConcreteCategory.hom_ext
    intro x
    exact congrArg h (W.topologicalGluing_seam V x)

/-- Glue a seam-compatible pair of modular-charge fields. -/
noncomputable def glueFiniteChargeFields
    (n : ℕ)
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P)
    (p : CompatibleFiniteChargeFields n W V) :
    W.topologicalGluingCarrier V ⟶ finiteChargeSpace n :=
  W.topologicalGluingDesc V p.left p.right p.seam

@[simp, reassoc]
theorem topologicalGluingInl_glueFiniteChargeFields
    (n : ℕ)
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P)
    (p : CompatibleFiniteChargeFields n W V) :
    W.topologicalGluingInl V ≫ glueFiniteChargeFields n W V p = p.left := by
  exact W.topologicalGluingInl_desc V p.left p.right p.seam

@[simp, reassoc]
theorem topologicalGluingInr_glueFiniteChargeFields
    (n : ℕ)
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P)
    (p : CompatibleFiniteChargeFields n W V) :
    W.topologicalGluingInr V ≫ glueFiniteChargeFields n W V p = p.right := by
  exact W.topologicalGluingInr_desc V p.left p.right p.seam

/-- The exact sewing equivalence for discrete modular-charge fields. -/
noncomputable def finiteChargeFieldGluingEquiv
    (n : ℕ)
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P) :
    (W.topologicalGluingCarrier V ⟶ finiteChargeSpace n) ≃
      CompatibleFiniteChargeFields n W V where
  toFun := restrictFiniteChargeField n W V
  invFun := glueFiniteChargeFields n W V
  left_inv h := by
    apply W.topologicalGluing_hom_ext V
    · simp [glueFiniteChargeFields, restrictFiniteChargeField]
    · simp [glueFiniteChargeFields, restrictFiniteChargeField]
  right_inv p := by
    cases p
    simp [restrictFiniteChargeField, glueFiniteChargeFields]

/-- Rotate both members of a compatible field pair. -/
noncomputable def rotateCompatibleFiniteChargeFields
    (n : ℕ)
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P)
    (p : CompatibleFiniteChargeFields n W V) :
    CompatibleFiniteChargeFields n W V where
  left := p.left ≫ finitePoincareTopHom n
  right := p.right ≫ finitePoincareTopHom n
  seam := by
    simpa only [Category.assoc] using
      congrArg (fun k => k ≫ finitePoincareTopHom n) p.seam

/-- Restriction to the two pieces commutes with the modular quarter-turn. -/
@[simp]
theorem restrictFiniteChargeField_poincare
    (n : ℕ)
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P)
    (h : W.topologicalGluingCarrier V ⟶ finiteChargeSpace n) :
    restrictFiniteChargeField n W V (h ≫ finitePoincareTopHom n) =
      rotateCompatibleFiniteChargeFields n W V
        (restrictFiniteChargeField n W V h) := by
  rfl

/-- Gluing a rotated pair is the rotation of its glued field. -/
theorem glueFiniteChargeFields_poincare
    (n : ℕ)
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P)
    (p : CompatibleFiniteChargeFields n W V) :
    glueFiniteChargeFields n W V
        (rotateCompatibleFiniteChargeFields n W V p) =
      glueFiniteChargeFields n W V p ≫ finitePoincareTopHom n := by
  apply W.topologicalGluing_hom_ext V
  · rw [topologicalGluingInl_glueFiniteChargeFields]
    change p.left ≫ finitePoincareTopHom n =
      W.topologicalGluingInl V ≫
        glueFiniteChargeFields n W V p ≫ finitePoincareTopHom n
    rw [← Category.assoc, topologicalGluingInl_glueFiniteChargeFields]
  · rw [topologicalGluingInr_glueFiniteChargeFields]
    change p.right ≫ finitePoincareTopHom n =
      W.topologicalGluingInr V ≫
        glueFiniteChargeFields n W V p ≫ finitePoincareTopHom n
    rw [← Category.assoc, topologicalGluingInr_glueFiniteChargeFields]

/-- Headline equivariance of the sewing equivalence. -/
theorem finiteChargeFieldGluingEquiv_poincare
    (n : ℕ)
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P)
    (h : W.topologicalGluingCarrier V ⟶ finiteChargeSpace n) :
    finiteChargeFieldGluingEquiv n W V
        (h ≫ finitePoincareTopHom n) =
      rotateCompatibleFiniteChargeFields n W V
        (finiteChargeFieldGluingEquiv n W V h) := by
  rfl

/-- Reduction and the quarter-turn commute after restriction across a glued
carrier.  This is the exact integral-to-modular sewing square. -/
theorem finiteChargeFieldGluingEquiv_reduce_poincare
    (n : ℕ)
    (W : CollaredOrientedParametrizedSmoothCobordism M N)
    (V : CollaredOrientedParametrizedSmoothCobordism N P)
    (h : W.topologicalGluingCarrier V ⟶ numericalChargeSpace) :
    finiteChargeFieldGluingEquiv n W V
        ((h ≫ numericalPoincareTopHom) ≫ reduceChargeTopHom n) =
      rotateCompatibleFiniteChargeFields n W V
        (finiteChargeFieldGluingEquiv n W V (h ≫ reduceChargeTopHom n)) := by
  rw [Category.assoc, numericalPoincareTopHom_reduceCharge, ← Category.assoc]
  exact finiteChargeFieldGluingEquiv_poincare n W V
    (h ≫ reduceChargeTopHom n)

end QFMT
