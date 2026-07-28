import QFMT.EllipticFiniteDescent
import QFMT.QuantumTorus
import RequestProject.FiniteDiagonalFrobenius

/-!
# A finite Frobenius shadow of the charge rotation

This module is the first checked interface between QFMT and the pinned CMCM
algebraic TQFT package.  For every nonzero modulus `n`, the finite phase-space
label type `FiniteCharge n` indexes CMCM's diagonal commutative Frobenius
datum.  The arithmetic Poincaré rotation is a permutation of those labels, so
it induces both an isomorphism of Frobenius data and a monoidal natural
automorphism of the associated algebraic symmetric theory.

The quantum-torus Fourier automorphism has the same rotation on exponent
labels, while retaining an additional central phase.  The reduction theorem
below compares only that exponent-label square.  The diagonal Frobenius
shadow deliberately forgets the quantum phase; it is not a faithful
decategorification of the quantum torus, a geometric Fourier--Mukai functor,
or a construction of a topological defect.
-/

open CategoryTheory MonoidalCategory

noncomputable section

namespace QFMT

/-- Coordinatewise reduction of the integral quantum-torus exponent lattice. -/
def reduceLattice (n : ℕ) (x : ℤ × ℤ) : FiniteCharge n :=
  (x.1, x.2)

/-- The modular charge rotation as a permutation of finite labels. -/
def finitePoincarePerm (n : ℕ) : Equiv.Perm (FiniteCharge n) :=
  (finitePoincareEquiv n).toEquiv

@[simp]
theorem finitePoincarePerm_apply (n : ℕ) (q : FiniteCharge n) :
    finitePoincarePerm n q = finitePoincareAction n q := rfl

/-- The exponent rotation in the algebraic quantum Fourier transform reduces
to the finite Poincaré action.  This theorem forgets the coefficient phase. -/
@[simp]
theorem reduceLattice_quantumFourierRotate (n : ℕ) (x : ℤ × ℤ) :
    reduceLattice n (QuantumTorus.rotate x) =
      finitePoincareAction n (reduceLattice n x) := by
  rcases x with ⟨a, b⟩
  simp [reduceLattice, QuantumTorus.rotate, finitePoincareAction]

/-- CMCM's finite labelled diagonal Frobenius datum on the modular charge
phase space.  The nonzero hypothesis is necessary because Mathlib defines
`ZMod 0 = ℤ`, so `FiniteCharge 0` is infinite. -/
abbrev finiteFrobeniusShadow (n : ℕ) [NeZero n] :
    CommFrobeniusData (ModuleCat ℤ) :=
  FiniteDiagonalFrobenius.diagonal ℤ (FiniteCharge n)

/-- Relabeling the diagonal basis by the finite Poincaré rotation is an
isomorphism of all four Frobenius structure maps. -/
def finitePoincareFrobeniusIso (n : ℕ) [NeZero n] :
    finiteFrobeniusShadow n ≅ finiteFrobeniusShadow n :=
  FiniteDiagonalFrobenius.relabelIso ℤ (FiniteCharge n)
    (finitePoincarePerm n)

/-- The corresponding automorphism of the interpreted algebraic symmetric
theory. -/
noncomputable def finitePoincareInterpretedIso (n : ℕ) [NeZero n] :
    Cob2Symmetric.interpretFrobenius.obj (finiteFrobeniusShadow n) ≅
      Cob2Symmetric.interpretFrobenius.obj (finiteFrobeniusShadow n) :=
  FiniteDiagonalFrobenius.interpretedRelabelIso ℤ (FiniteCharge n)
    (finitePoincarePerm n)

/-- On a delta-function basis state, the CMCM Frobenius automorphism is
exactly the QFMT modular charge rotation. -/
@[simp]
theorem finitePoincare_relabel_basis
    (n : ℕ) [NeZero n] (q : FiniteCharge n) :
    FiniteDiagonalFrobenius.relabelHom ℤ (FiniteCharge n)
        (finitePoincarePerm n)
        (FiniteDiagonalFrobenius.basis ℤ (FiniteCharge n) q) =
      FiniteDiagonalFrobenius.basis ℤ (FiniteCharge n)
        (finitePoincareAction n q) := by
  simpa using
    (FiniteDiagonalFrobenius.relabelHom_basis ℤ (FiniteCharge n)
      (finitePoincarePerm n) q)

/-- Every connected genus word in the finite Frobenius shadow evaluates to
the phase-space cardinality `n²`. -/
theorem finiteFrobeniusShadow_Z_genus_eq_smul_id
    (n g : ℕ) [NeZero n] :
    (finiteFrobeniusShadow n).toCob2Functor.map
        (⟦DijkgraafWitten.genusWord g⟧ : Cob2Hom 0 0) =
      (n ^ 2 : ℤ) • 𝟙 (𝟙_ (ModuleCat ℤ)) := by
  simpa [finiteCharge_card n] using
    (FiniteDiagonalFrobenius.Z_genus_eq_smul_id
      ℤ (FiniteCharge n) g)

/-- The modulus-two shadow has four labels. -/
theorem finiteFrobeniusShadow_two_Z_genus (g : ℕ) :
    (finiteFrobeniusShadow 2).toCob2Functor.map
        (⟦DijkgraafWitten.genusWord g⟧ : Cob2Hom 0 0) =
      (4 : ℤ) • 𝟙 (𝟙_ (ModuleCat ℤ)) := by
  simpa using finiteFrobeniusShadow_Z_genus_eq_smul_id 2 g

/-- The modulus-three shadow has nine labels. -/
theorem finiteFrobeniusShadow_three_Z_genus (g : ℕ) :
    (finiteFrobeniusShadow 3).toCob2Functor.map
        (⟦DijkgraafWitten.genusWord g⟧ : Cob2Hom 0 0) =
      (9 : ℤ) • 𝟙 (𝟙_ (ModuleCat ℤ)) := by
  simpa using finiteFrobeniusShadow_Z_genus_eq_smul_id 3 g

end QFMT
