import Mathlib

/-!
# The algebraic quantum torus and its Fourier automorphism

This file constructs the rank-two algebraic quantum torus directly as a
twisted group algebra.  Its basis is indexed by `ℤ × ℤ`, and the twist is
chosen so that the quarter-turn of the exponent lattice lifts to an algebra
automorphism.

No geometric Fourier--Mukai claim is made here.  The construction is the
algebraic target expected from quantizing the character torus, and supplies a
precise finite-support model against which later geometric bridges can be
stated.
-/

noncomputable section

namespace QFMT

/--
Finite `R`-linear combinations of lattice monomials, with the multiplication
specified below.  The parameter is a unit because arbitrary integral powers
occur in the twisting cocycle.
-/
structure QuantumTorus (R : Type*) [Monoid R] [Zero R] (q : Rˣ) where
  toFinsupp : (ℤ × ℤ) →₀ R

namespace QuantumTorus

variable {R : Type*} [CommRing R] {q : Rˣ}

/-- Insert a finitely supported coefficient function into the quantum torus. -/
def ofFinsupp (f : (ℤ × ℤ) →₀ R) : QuantumTorus R q := ⟨f⟩

@[simp]
theorem eta (f : QuantumTorus R q) : ofFinsupp f.toFinsupp = f := by
  cases f
  rfl

private def add (f g : QuantumTorus R q) : QuantumTorus R q :=
  ⟨f.toFinsupp + g.toFinsupp⟩

private def smul {S : Type*} [SMulZeroClass S R] (r : S)
    (f : QuantumTorus R q) : QuantumTorus R q :=
  ⟨r • f.toFinsupp⟩

instance : Zero (QuantumTorus R q) := ⟨⟨0⟩⟩
instance : Add (QuantumTorus R q) := ⟨add⟩

instance {S : Type*} [SMulZeroClass S R] :
    SMulZeroClass S (QuantumTorus R q) where
  smul := smul
  smul_zero r := by
    apply congr_arg ofFinsupp
    exact smul_zero r

@[simp]
theorem toFinsupp_zero : (0 : QuantumTorus R q).toFinsupp = 0 := rfl

@[simp]
theorem toFinsupp_add (f g : QuantumTorus R q) :
    (f + g).toFinsupp = f.toFinsupp + g.toFinsupp := rfl

@[simp]
theorem toFinsupp_smul {S : Type*} [SMulZeroClass S R] (r : S)
    (f : QuantumTorus R q) :
    (r • f).toFinsupp = r • f.toFinsupp := rfl

theorem toFinsupp_injective :
    Function.Injective
      (toFinsupp : QuantumTorus R q → ((ℤ × ℤ) →₀ R)) := by
  intro f g h
  cases f
  cases g
  simp_all

@[ext]
theorem ext {f g : QuantumTorus R q}
    (h : ∀ x, f.toFinsupp x = g.toFinsupp x) : f = g := by
  apply toFinsupp_injective
  ext x
  exact h x

instance : AddMonoid (QuantumTorus R q) where
  __ := toFinsupp_injective.addMonoid _ toFinsupp_zero toFinsupp_add
    (fun _ _ ↦ toFinsupp_smul _ _)

instance : AddCommMonoid (QuantumTorus R q) where
  __ := toFinsupp_injective.addCommMonoid _ toFinsupp_zero toFinsupp_add
    (fun _ _ ↦ toFinsupp_smul _ _)

instance : Neg (QuantumTorus R q) :=
  ⟨fun f ↦ ⟨-f.toFinsupp⟩⟩

@[simp]
theorem toFinsupp_neg (f : QuantumTorus R q) :
    (-f).toFinsupp = -f.toFinsupp := rfl

instance : AddGroup (QuantumTorus R q) where
  zsmul := zsmulRec
  neg_add_cancel f := by
    apply toFinsupp_injective
    simp

instance : AddCommGroup (QuantumTorus R q) where
  add_comm := add_comm

instance {S : Type*} [Semiring S] [Module S R] :
    Module S (QuantumTorus R q) where
  __ := toFinsupp_injective.module _
    ⟨⟨toFinsupp, toFinsupp_zero⟩, toFinsupp_add⟩ toFinsupp_smul

/-- The lattice basis element with coefficient `r`. -/
def basis (x : ℤ × ℤ) (r : R := 1) : QuantumTorus R q :=
  ⟨Finsupp.single x r⟩

@[simp]
theorem toFinsupp_basis (x : ℤ × ℤ) (r : R) :
    (basis (q := q) x r).toFinsupp = Finsupp.single x r := rfl

@[simp]
theorem basis_zero (x : ℤ × ℤ) :
    basis (q := q) x (0 : R) = 0 := by
  apply toFinsupp_injective
  simp

@[simp]
theorem basis_add (x : ℤ × ℤ) (r s : R) :
    basis (q := q) x (r + s) = basis x r + basis x s := by
  apply toFinsupp_injective
  simp

@[simp]
theorem smul_basis (r s : R) (x : ℤ × ℤ) :
    r • basis (q := q) x s = basis x (r * s) := by
  apply toFinsupp_injective
  simp [smul_eq_mul]

/-- Sum a quantum-torus element by applying an additive family to its basis coefficients. -/
def sum {N : Type*} [AddCommMonoid N] (f : QuantumTorus R q)
    (h : (ℤ × ℤ) → R → N) : N :=
  f.toFinsupp.sum h

@[simp]
theorem sum_zero {N : Type*} [AddCommMonoid N]
    (h : (ℤ × ℤ) → R → N) :
    sum (0 : QuantumTorus R q) h = 0 := by
  simp [sum]

@[simp]
theorem sum_basis {N : Type*} [AddCommMonoid N] (x : ℤ × ℤ) (r : R)
    (h : (ℤ × ℤ) → R → N) (h0 : h x 0 = 0) :
    sum (basis (q := q) x r) h = h x r := by
  exact Finsupp.sum_single_index h0

theorem sum_add_index {N : Type*} [AddCommMonoid N]
    (f g : QuantumTorus R q) (h : (ℤ × ℤ) → R → N)
    (h0 : ∀ x, h x 0 = 0)
    (hadd : ∀ x r s, h x (r + s) = h x r + h x s) :
    sum (f + g) h = sum f h + sum g h := by
  exact Finsupp.sum_add_index' h0 hadd

@[simp]
theorem sum_add {N : Type*} [AddCommMonoid N] (f : QuantumTorus R q)
    (h k : (ℤ × ℤ) → R → N) :
    sum f (fun x r ↦ h x r + k x r) = sum f h + sum f k := by
  exact Finsupp.sum_add

@[simp]
theorem sum_const_zero {N : Type*} [AddCommMonoid N]
    (f : QuantumTorus R q) :
    sum f (fun _ _ ↦ (0 : N)) = 0 := by
  exact Finsupp.sum_fun_zero f.toFinsupp

@[elab_as_elim]
theorem induction_linear {p : QuantumTorus R q → Prop} (f : QuantumTorus R q)
    (zero : p 0)
    (add : ∀ f g, p f → p g → p (f + g))
    (basis : ∀ x r, p (basis x r)) : p f := by
  rcases f with ⟨f⟩
  change (fun g : (ℤ × ℤ) →₀ R ↦ p ⟨g⟩) f
  exact Finsupp.induction_linear (motive := fun g ↦ p ⟨g⟩) f zero
    (fun x y hx hy ↦ add ⟨x⟩ ⟨y⟩ hx hy)
    (fun x r ↦ basis x r)

/-- The normalized cocycle defining the quantum-torus multiplication. -/
def twist (q : Rˣ) (x y : ℤ × ℤ) : Rˣ :=
  q ^ (-x.2 * y.1)

@[simp]
theorem twist_zero_left (x : ℤ × ℤ) :
    twist q (0, 0) x = 1 := by
  simp [twist]

@[simp]
theorem twist_zero_right (x : ℤ × ℤ) :
    twist q x (0, 0) = 1 := by
  simp [twist]

/-- The exponent identity expressing the two-cocycle law. -/
theorem twist_cocycle (x y z : ℤ × ℤ) :
    twist q x y * twist q (x + y) z =
      twist q y z * twist q x (y + z) := by
  simp only [twist, Prod.fst_add, Prod.snd_add]
  rw [← zpow_add, ← zpow_add]
  congr 1
  ring

theorem coe_twist_cocycle (x y z : ℤ × ℤ) :
    (twist q x y : R) * (twist q (x + y) z : R) =
      (twist q y z : R) * (twist q x (y + z) : R) := by
  exact congr_arg Units.val (twist_cocycle x y z)

/-- Twisted convolution on finite lattice sums. -/
private def mul (f g : QuantumTorus R q) : QuantumTorus R q :=
  sum f fun x r ↦
    sum g fun y s ↦
      basis (x + y) (r * s * (twist q x y : R))

instance : Mul (QuantumTorus R q) := ⟨mul⟩

theorem mul_def (f g : QuantumTorus R q) :
    f * g =
      sum f fun x r ↦
        sum g fun y s ↦
          basis (x + y) (r * s * (twist q x y : R)) := rfl

@[simp]
theorem basis_mul_basis (x y : ℤ × ℤ) (r s : R) :
    basis (q := q) x r * basis y s =
      basis (x + y) (r * s * (twist q x y : R)) := by
  rw [mul_def, sum_basis, sum_basis]
  · simp
  · simp

private theorem left_distrib' (f g h : QuantumTorus R q) :
    f * (g + h) = f * g + f * h := by
  classical
  simp only [mul_def]
  have inner (x : ℤ × ℤ) (r : R) :
      sum (g + h)
          (fun y s ↦ basis (q := q) (x + y) (r * s * (twist q x y : R))) =
        sum g
            (fun y s ↦ basis (q := q) (x + y) (r * s * (twist q x y : R))) +
          sum h
            (fun y s ↦ basis (q := q) (x + y) (r * s * (twist q x y : R))) := by
    apply sum_add_index
    · intro y
      simp
    · intro y s t
      rw [mul_add, add_mul, basis_add]
  rw [show
    (fun x r ↦
      sum (g + h)
        (fun y s ↦ basis (q := q) (x + y) (r * s * (twist q x y : R)))) =
    (fun x r ↦
      sum g
          (fun y s ↦ basis (q := q) (x + y) (r * s * (twist q x y : R))) +
        sum h
          (fun y s ↦ basis (q := q) (x + y) (r * s * (twist q x y : R)))) by
      funext x r
      exact inner x r]
  exact sum_add f _ _

private theorem right_distrib' (f g h : QuantumTorus R q) :
    (f + g) * h = f * h + g * h := by
  classical
  simp only [mul_def]
  rw [sum_add_index]
  · intro x
    simp
  · intro x r s
    rw [show
      (fun y t ↦ basis (x + y) ((r + s) * t * (twist q x y : R))) =
      (fun y t ↦
        basis (x + y) (r * t * (twist q x y : R)) +
          basis (x + y) (s * t * (twist q x y : R))) by
        funext y t
        rw [add_mul, add_mul, basis_add]]
    exact sum_add h _ _

private theorem zero_mul' (f : QuantumTorus R q) : 0 * f = 0 := by
  simp [mul_def]

private theorem mul_zero' (f : QuantumTorus R q) : f * 0 = 0 := by
  simp [mul_def]

instance : NonUnitalNonAssocRing (QuantumTorus R q) where
  left_distrib := left_distrib'
  right_distrib := right_distrib'
  zero_mul := zero_mul'
  mul_zero := mul_zero'

private theorem mul_assoc' (f g h : QuantumTorus R q) :
    f * g * h = f * (g * h) := by
  induction f using induction_linear with
  | zero => simp
  | add f₁ f₂ hf₁ hf₂ =>
      rw [add_mul, add_mul, add_mul]
      exact congrArg₂ (· + ·) hf₁ hf₂
  | basis x r =>
      induction g using induction_linear with
      | zero => simp
      | add g₁ g₂ hg₁ hg₂ =>
          rw [mul_add, add_mul, add_mul, mul_add]
          exact congrArg₂ (· + ·) hg₁ hg₂
      | basis y s =>
          induction h using induction_linear with
          | zero => simp
          | add h₁ h₂ hh₁ hh₂ =>
              rw [mul_add, mul_add, mul_add]
              exact congrArg₂ (· + ·) hh₁ hh₂
          | basis z t =>
              simp only [basis_mul_basis]
              congr 1
              · exact add_assoc x y z
              · calc
                  (r * s * (twist q x y : R)) * t *
                        (twist q (x + y) z : R) =
                      r * s * t *
                        ((twist q x y : R) * (twist q (x + y) z : R)) := by
                          ring
                  _ = r * s * t *
                        ((twist q y z : R) * (twist q x (y + z) : R)) := by
                          rw [coe_twist_cocycle]
                  _ = r * (s * t * (twist q y z : R)) *
                        (twist q x (y + z) : R) := by
                          ring

instance : NonUnitalRing (QuantumTorus R q) where
  mul_assoc := mul_assoc'

instance : One (QuantumTorus R q) :=
  ⟨basis (0, 0) 1⟩

theorem one_def : (1 : QuantumTorus R q) = basis (0, 0) 1 := rfl

instance : AddMonoidWithOne (QuantumTorus R q) where

instance : AddGroupWithOne (QuantumTorus R q) where

private theorem one_mul' (f : QuantumTorus R q) : 1 * f = f := by
  induction f using induction_linear with
  | zero => simp
  | add f g hf hg => simp [hf, hg, mul_add]
  | basis x r =>
      rcases x with ⟨a, b⟩
      simp [one_def]

private theorem mul_one' (f : QuantumTorus R q) : f * 1 = f := by
  induction f using induction_linear with
  | zero => simp
  | add f g hf hg => simp [hf, hg, add_mul]
  | basis x r =>
      rcases x with ⟨a, b⟩
      simp [one_def]

instance : NonAssocRing (QuantumTorus R q) where
  one_mul := one_mul'
  mul_one := mul_one'

instance : Ring (QuantumTorus R q) where

/-- Scalars embed as multiples of the zero lattice monomial. -/
def scalarRingHom : R →+* QuantumTorus R q where
  toFun r := basis (0, 0) r
  map_zero' := by simp
  map_one' := rfl
  map_add' r s := by simp
  map_mul' r s := by simp

instance : Algebra R (QuantumTorus R q) where
  algebraMap := scalarRingHom
  smul_def' r f := by
    induction f using induction_linear with
    | zero => simp
    | add f g hf hg => simp [hf, hg, mul_add]
    | basis x s =>
        rcases x with ⟨a, b⟩
        simp [scalarRingHom]
  commutes' r f := by
    induction f using induction_linear with
    | zero => simp
    | add f g hf hg => simp [hf, hg, mul_add, add_mul]
    | basis x s =>
        rcases x with ⟨a, b⟩
        simp [scalarRingHom, mul_comm]

@[simp]
theorem algebraMap_apply (r : R) :
    algebraMap R (QuantumTorus R q) r = basis (0, 0) r := rfl

/-- The first standard quantum-torus generator. -/
def U : QuantumTorus R q := basis (1, 0) 1

/-- The second standard quantum-torus generator. -/
def V : QuantumTorus R q := basis (0, 1) 1

/-- The defining quantum-torus relation `U V = q V U`. -/
theorem U_mul_V :
    U (R := R) (q := q) * V =
      (q : R) • (V * U) := by
  simp [U, V, twist, ← Units.val_mul]

/-- Quarter-turn of the exponent lattice. -/
def rotate (x : ℤ × ℤ) : ℤ × ℤ :=
  (x.2, -x.1)

/-- The inverse quarter-turn of the exponent lattice. -/
def rotateInv (x : ℤ × ℤ) : ℤ × ℤ :=
  (-x.2, x.1)

@[simp]
theorem rotate_add (x y : ℤ × ℤ) :
    rotate (x + y) = rotate x + rotate y := by
  rcases x with ⟨a, b⟩
  rcases y with ⟨c, d⟩
  simp [rotate, add_comm]

@[simp]
theorem rotateInv_add (x y : ℤ × ℤ) :
    rotateInv (x + y) = rotateInv x + rotateInv y := by
  rcases x with ⟨a, b⟩
  rcases y with ⟨c, d⟩
  simp [rotateInv, add_comm]

@[simp]
theorem rotateInv_rotate (x : ℤ × ℤ) :
    rotateInv (rotate x) = x := by
  rcases x with ⟨a, b⟩
  simp [rotate, rotateInv]

@[simp]
theorem rotate_rotateInv (x : ℤ × ℤ) :
    rotate (rotateInv x) = x := by
  rcases x with ⟨a, b⟩
  simp [rotate, rotateInv]

@[simp]
theorem rotate_rotate (x : ℤ × ℤ) :
    rotate (rotate x) = (-x.1, -x.2) := by
  rcases x with ⟨a, b⟩
  simp [rotate]

/-- The phase correcting the lattice quarter-turn to an algebra map. -/
def phase (q : Rˣ) (x : ℤ × ℤ) : Rˣ :=
  q ^ (x.1 * x.2)

@[simp]
theorem phase_zero : phase q (0, 0) = 1 := by
  simp [phase]

theorem phase_rotate_cancel (x : ℤ × ℤ) :
    phase q x * phase q (rotate x) = 1 := by
  rcases x with ⟨a, b⟩
  simp only [phase, rotate]
  rw [← zpow_add]
  have h : a * b + b * -a = 0 := by ring
  rw [h, zpow_zero]

theorem phase_rotateInv_cancel (x : ℤ × ℤ) :
    phase q x * phase q (rotateInv x) = 1 := by
  rcases x with ⟨a, b⟩
  simp only [phase, rotateInv]
  rw [← zpow_add]
  have h : a * b + -b * a = 0 := by ring
  rw [h, zpow_zero]

theorem phase_twist_compatibility (x y : ℤ × ℤ) :
    twist q x y * phase q (x + y) =
      phase q x * phase q y * twist q (rotate x) (rotate y) := by
  rcases x with ⟨a, b⟩
  rcases y with ⟨c, d⟩
  simp only [twist, phase, rotate, Prod.fst_add, Prod.snd_add]
  rw [← zpow_add, ← zpow_add, ← zpow_add]
  congr 1
  ring

theorem coe_phase_twist_compatibility (x y : ℤ × ℤ) :
    (twist q x y : R) * (phase q (x + y) : R) =
      (phase q x : R) * (phase q y : R) *
        (twist q (rotate x) (rotate y) : R) := by
  exact congr_arg Units.val (phase_twist_compatibility x y)

/-- The underlying finite-sum formula for the quantum Fourier transform. -/
def fourier (f : QuantumTorus R q) : QuantumTorus R q :=
  sum f fun x r ↦ basis (rotate x) (r * (phase q x : R))

/-- The inverse finite-sum formula. -/
def fourierInv (f : QuantumTorus R q) : QuantumTorus R q :=
  sum f fun x r ↦ basis (rotateInv x) (r * (phase q x : R))

@[simp]
theorem fourier_zero : fourier (0 : QuantumTorus R q) = 0 := by
  simp [fourier]

@[simp]
theorem fourier_basis (x : ℤ × ℤ) (r : R) :
    fourier (basis (q := q) x r) =
      basis (rotate x) (r * (phase q x : R)) := by
  rw [fourier, sum_basis]
  simp

@[simp]
theorem fourier_add (f g : QuantumTorus R q) :
    fourier (f + g) = fourier f + fourier g := by
  apply sum_add_index
  · intro x
    simp
  · intro x r s
    simp [add_mul]

@[simp]
theorem fourier_smul (r : R) (f : QuantumTorus R q) :
    fourier (r • f) = r • fourier f := by
  induction f using induction_linear with
  | zero => simp
  | add f g hf hg => simp [smul_add, hf, hg]
  | basis x s =>
      simp [smul_basis, mul_assoc]

@[simp]
theorem fourierInv_zero : fourierInv (0 : QuantumTorus R q) = 0 := by
  simp [fourierInv]

@[simp]
theorem fourierInv_basis (x : ℤ × ℤ) (r : R) :
    fourierInv (basis (q := q) x r) =
      basis (rotateInv x) (r * (phase q x : R)) := by
  rw [fourierInv, sum_basis]
  simp

@[simp]
theorem fourierInv_add (f g : QuantumTorus R q) :
    fourierInv (f + g) = fourierInv f + fourierInv g := by
  apply sum_add_index
  · intro x
    simp
  · intro x r s
    simp [add_mul]

@[simp]
theorem fourierInv_smul (r : R) (f : QuantumTorus R q) :
    fourierInv (r • f) = r • fourierInv f := by
  induction f using induction_linear with
  | zero => simp
  | add f g hf hg => simp [smul_add, hf, hg]
  | basis x s =>
      simp [smul_basis, mul_assoc]

theorem coe_phase_rotate_cancel (x : ℤ × ℤ) :
    (phase q x : R) * (phase q (rotate x) : R) = 1 := by
  exact congr_arg Units.val (phase_rotate_cancel x)

theorem coe_phase_rotateInv_cancel (x : ℤ × ℤ) :
    (phase q x : R) * (phase q (rotateInv x) : R) = 1 := by
  exact congr_arg Units.val (phase_rotateInv_cancel x)

@[simp]
theorem fourierInv_fourier (f : QuantumTorus R q) :
    fourierInv (fourier f) = f := by
  induction f using induction_linear with
  | zero => simp
  | add f g hf hg => simp [hf, hg]
  | basis x r =>
      simp only [fourier_basis, fourierInv_basis, rotateInv_rotate]
      congr 1
      calc
        (r * (phase q x : R)) * (phase q (rotate x) : R) =
            r * ((phase q x : R) * (phase q (rotate x) : R)) := by ring
        _ = r := by rw [coe_phase_rotate_cancel]; simp

@[simp]
theorem fourier_fourierInv (f : QuantumTorus R q) :
    fourier (fourierInv f) = f := by
  induction f using induction_linear with
  | zero => simp
  | add f g hf hg => simp [hf, hg]
  | basis x r =>
      simp only [fourierInv_basis, fourier_basis, rotate_rotateInv]
      congr 1
      calc
        (r * (phase q x : R)) * (phase q (rotateInv x) : R) =
            r * ((phase q x : R) * (phase q (rotateInv x) : R)) := by ring
        _ = r := by rw [coe_phase_rotateInv_cancel]; simp

theorem fourier_mul (f g : QuantumTorus R q) :
    fourier (f * g) = fourier f * fourier g := by
  induction f using induction_linear with
  | zero => simp
  | add f₁ f₂ hf₁ hf₂ =>
      rw [add_mul, fourier_add, fourier_add, add_mul, hf₁, hf₂]
  | basis x r =>
      induction g using induction_linear with
      | zero => simp
      | add g₁ g₂ hg₁ hg₂ =>
          rw [mul_add, fourier_add, fourier_add, mul_add, hg₁, hg₂]
      | basis y s =>
          simp only [basis_mul_basis, fourier_basis, rotate_add]
          congr 1
          calc
            (r * s * (twist q x y : R)) * (phase q (x + y) : R) =
                r * s *
                  ((twist q x y : R) * (phase q (x + y) : R)) := by ring
            _ = r * s *
                  ((phase q x : R) * (phase q y : R) *
                    (twist q (rotate x) (rotate y) : R)) := by
                      rw [coe_phase_twist_compatibility]
            _ = (r * (phase q x : R)) * (s * (phase q y : R)) *
                  (twist q (rotate x) (rotate y) : R) := by ring

/--
The quantum Fourier transform as an `R`-algebra automorphism.  On a lattice
monomial it is
`e_(a,b) ↦ q^(a*b) e_(b,-a)`.
-/
def quantumFourier : QuantumTorus R q ≃ₐ[R] QuantumTorus R q where
  toFun := fourier
  invFun := fourierInv
  left_inv := fourierInv_fourier
  right_inv := fourier_fourierInv
  map_mul' := fourier_mul
  map_add' := fourier_add
  commutes' r := by
    simp [rotate, phase]

@[simp]
theorem quantumFourier_apply (f : QuantumTorus R q) :
    quantumFourier (R := R) (q := q) f = fourier f := rfl

@[simp]
theorem quantumFourier_symm_apply (f : QuantumTorus R q) :
    (quantumFourier (R := R) (q := q)).symm f = fourierInv f := rfl

/-- Explicit exponent-lattice action of the quantum Fourier transform. -/
@[simp]
theorem quantumFourier_monomial (a b : ℤ) (r : R) :
    quantumFourier (R := R) (q := q) (basis (a, b) r) =
      basis (b, -a) (r * (q ^ (a * b) : Rˣ)) := by
  simp [quantumFourier_apply, rotate, phase]

/-- Image of the first generator under the quantum Fourier transform. -/
@[simp]
theorem quantumFourier_U :
    quantumFourier (R := R) (q := q) U =
      basis (0, -1) 1 := by
  simp [U, rotate, phase]

/-- Image of the second generator under the quantum Fourier transform. -/
@[simp]
theorem quantumFourier_V :
    quantumFourier (R := R) (q := q) V = U := by
  simp [U, V, rotate, phase]

/-- Two quantum Fourier transforms act by inversion on every lattice basis term. -/
theorem quantumFourier_sq_basis (x : ℤ × ℤ) (r : R) :
    quantumFourier (R := R) (q := q)
        (quantumFourier (basis x r)) =
      basis (-x.1, -x.2) r := by
  simp only [quantumFourier_apply, fourier_basis, rotate_rotate]
  congr 1
  calc
    (r * (phase q x : R)) * (phase q (rotate x) : R) =
        r * ((phase q x : R) * (phase q (rotate x) : R)) := by ring
    _ = r := by rw [coe_phase_rotate_cancel]; simp

/-- The quantum Fourier automorphism has order dividing four. -/
theorem quantumFourier_fourth (f : QuantumTorus R q) :
    quantumFourier (R := R) (q := q)
        (quantumFourier
          (quantumFourier
            (quantumFourier f))) = f := by
  induction f using induction_linear with
  | zero => simp
  | add f g hf hg =>
      simpa only [map_add] using congrArg₂ (· + ·) hf hg
  | basis x r =>
      rw [quantumFourier_sq_basis, quantumFourier_sq_basis]
      rcases x with ⟨a, b⟩
      simp

end QuantumTorus

end QFMT
