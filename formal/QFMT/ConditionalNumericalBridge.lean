import QFMT.EllipticCharge

/-!
# Conditional numerical bridge

This file isolates the exact extra data needed to connect an abstract additive
transform to the already verified rank--degree calculation.  It assumes
additive coordinate equivalences on the source and target and checks the
transform on the two coordinate generators.  Under those assumptions, the
entire induced action is the selected Poincaré quarter-turn.

This construction is deliberately conditional.  It does not construct
numerical `K`-groups, a Poincaré bundle, an integral transform, or a
Fourier--Mukai equivalence, and it does not change the release status of any
geometric or finite-shadow claim.
-/

namespace QFMT

/-- The unit vector in the rank coordinate. -/
def rankUnitCharge : NumericalCharge :=
  ⟨1, 0⟩

/-- The unit vector in the degree coordinate. -/
def degreeUnitCharge : NumericalCharge :=
  ⟨0, 1⟩

/-- Projection to the rank coordinate as an additive homomorphism. -/
def NumericalCharge.rankAddHom : NumericalCharge →+ ℤ where
  toFun := NumericalCharge.rank
  map_zero' := rfl
  map_add' _ _ := rfl

/-- Projection to the degree coordinate as an additive homomorphism. -/
def NumericalCharge.degreeAddHom : NumericalCharge →+ ℤ where
  toFun := NumericalCharge.degree
  map_zero' := rfl
  map_add' _ _ := rfl

@[simp]
theorem NumericalCharge.rank_zsmul (z : ℤ) (q : NumericalCharge) :
    (z • q).rank = z • q.rank :=
  NumericalCharge.rankAddHom.map_zsmul q z

@[simp]
theorem NumericalCharge.degree_zsmul (z : ℤ) (q : NumericalCharge) :
    (z • q).degree = z • q.degree :=
  NumericalCharge.degreeAddHom.map_zsmul q z

@[simp]
theorem numericalPoincareAction_rankUnitCharge :
    numericalPoincareAction rankUnitCharge = ⟨0, -1⟩ := by
  rfl

@[simp]
theorem numericalPoincareAction_degreeUnitCharge :
    numericalPoincareAction degreeUnitCharge = ⟨1, 0⟩ := by
  rfl

/--
The coordinate action induced by an additive transform after choosing
rank--degree coordinates on its source and target.
-/
def inducedRankDegreeAction
    {K Khat : Type*} [AddCommGroup K] [AddCommGroup Khat]
    (sourceCoordinates : K ≃+ NumericalCharge)
    (targetCoordinates : Khat ≃+ NumericalCharge)
    (transform : K →+ Khat) :
    NumericalCharge →+ NumericalCharge :=
  targetCoordinates.toAddMonoidHom.comp
    (transform.comp sourceCoordinates.symm.toAddMonoidHom)

@[simp]
theorem inducedRankDegreeAction_apply
    {K Khat : Type*} [AddCommGroup K] [AddCommGroup Khat]
    (sourceCoordinates : K ≃+ NumericalCharge)
    (targetCoordinates : Khat ≃+ NumericalCharge)
    (transform : K →+ Khat) (q : NumericalCharge) :
    inducedRankDegreeAction sourceCoordinates targetCoordinates transform q =
      targetCoordinates (transform (sourceCoordinates.symm q)) :=
  rfl

/-- Every rank--degree charge is the corresponding linear combination of the
two coordinate generators. -/
theorem NumericalCharge.eq_rank_degree_zsmul (q : NumericalCharge) :
    q = q.rank • rankUnitCharge + q.degree • degreeUnitCharge := by
  apply NumericalCharge.ext <;>
    simp [rankUnitCharge, degreeUnitCharge]

/--
Checking the two coordinate generators determines the full induced additive
action.
-/
theorem inducedRankDegreeAction_eq_numericalPoincare_of_basis
    {K Khat : Type*} [AddCommGroup K] [AddCommGroup Khat]
    (sourceCoordinates : K ≃+ NumericalCharge)
    (targetCoordinates : Khat ≃+ NumericalCharge)
    (transform : K →+ Khat)
    (hRank :
      targetCoordinates
          (transform (sourceCoordinates.symm rankUnitCharge)) =
        ⟨0, -1⟩)
    (hDegree :
      targetCoordinates
          (transform (sourceCoordinates.symm degreeUnitCharge)) =
        ⟨1, 0⟩) :
    inducedRankDegreeAction sourceCoordinates targetCoordinates transform =
      numericalPoincareEquiv.toAddMonoidHom := by
  apply AddMonoidHom.ext
  intro q
  calc
    inducedRankDegreeAction sourceCoordinates targetCoordinates transform q =
        q.rank • inducedRankDegreeAction sourceCoordinates targetCoordinates
            transform rankUnitCharge +
          q.degree • inducedRankDegreeAction sourceCoordinates
            targetCoordinates transform degreeUnitCharge := by
      have h := congrArg
        (fun p =>
          inducedRankDegreeAction sourceCoordinates targetCoordinates
            transform p)
        q.eq_rank_degree_zsmul
      simpa only [map_add, map_zsmul] using h
    _ = q.rank • (⟨0, -1⟩ : NumericalCharge) +
          q.degree • (⟨1, 0⟩ : NumericalCharge) := by
      rw [inducedRankDegreeAction_apply, hRank,
        inducedRankDegreeAction_apply, hDegree]
    _ = numericalPoincareAction q := by
      apply NumericalCharge.ext <;>
        simp [numericalPoincareAction]
    _ = numericalPoincareEquiv.toAddMonoidHom q := rfl

/--
The resulting pointwise comparison triangle in rank--degree coordinates.
-/
theorem conditional_numericalPoincare_triangle
    {K Khat : Type*} [AddCommGroup K] [AddCommGroup Khat]
    (sourceCoordinates : K ≃+ NumericalCharge)
    (targetCoordinates : Khat ≃+ NumericalCharge)
    (transform : K →+ Khat)
    (hRank :
      targetCoordinates
          (transform (sourceCoordinates.symm rankUnitCharge)) =
        ⟨0, -1⟩)
    (hDegree :
      targetCoordinates
          (transform (sourceCoordinates.symm degreeUnitCharge)) =
        ⟨1, 0⟩)
    (x : K) :
    targetCoordinates (transform x) =
      numericalPoincareAction (sourceCoordinates x) := by
  have h := DFunLike.congr_fun
    (inducedRankDegreeAction_eq_numericalPoincare_of_basis
      sourceCoordinates targetCoordinates transform hRank hDegree)
    (sourceCoordinates x)
  simpa using h

/--
The conditional integral comparison descends to every finite charge model.
-/
theorem conditional_finitePoincare_triangle
    {K Khat : Type*} [AddCommGroup K] [AddCommGroup Khat]
    (sourceCoordinates : K ≃+ NumericalCharge)
    (targetCoordinates : Khat ≃+ NumericalCharge)
    (transform : K →+ Khat)
    (hRank :
      targetCoordinates
          (transform (sourceCoordinates.symm rankUnitCharge)) =
        ⟨0, -1⟩)
    (hDegree :
      targetCoordinates
          (transform (sourceCoordinates.symm degreeUnitCharge)) =
        ⟨1, 0⟩)
    (n : ℕ) (x : K) :
    reduceCharge n (targetCoordinates (transform x)) =
      finitePoincareAction n (reduceCharge n (sourceCoordinates x)) := by
  rw [conditional_numericalPoincare_triangle
    sourceCoordinates targetCoordinates transform hRank hDegree]
  exact reduceCharge_numericalPoincareAction n (sourceCoordinates x)

end QFMT
