# Finite benchmark type diagram

The solid arrows below exist as definitions or verified maps in the current
finite algebraic benchmark, including the post-Rung-0 quantum-double-label
prepass. Dashed arrows are obligations, choices, conjectures, or speculative
interpretations. The labels are part of the specification.

The parallel string-theory/CMCM branch has a separate typed diagram in
[`STRING_T_DUALITY_TYPE_DIAGRAM.md`](STRING_T_DUALITY_TYPE_DIAGRAM.md).
Its worldsheet-defect and RR-field arrows do not alter or unlock this frozen
finite benchmark.

The pinned CMCM dependency separately constructs a compact `TopCat` pushout
along a parametrized collared-cobordism seam and proves that its carrier is
Hausdorff and second countable. It has not been proved locally Euclidean with
boundary or smoothly compatible across the seam, so it is not inserted as a
smooth composition arrow in this finite diagram. The separate solid sewing
diagram below uses only its ordinary topological universal mapping property.

The categorified-Langlands and quantum-Fourier fork is kept in
[`CATEGORIFIED_LANGLANDS_HORIZON.md`](CATEGORIFIED_LANGLANDS_HORIZON.md).
In particular, its category-on-surface values, algebra automorphisms, and
invariant-extraction functors are not silently inserted into any finite arrow
below.

```mermaid
flowchart LR
  DbE["DᵇCoh(E)"] -. "Φ_P\nConjecture in QFMT formal package" .-> DbEh["DᵇCoh(Ê)"]
  DbE -. "ν_E\nConjecture: numerical class" .-> NE["N(E)"]
  DbEh -. "ν_Ê\nConjecture: numerical class" .-> NEh["N(Ê)"]

  NE -. "rank-degree coordinates\nQFMT-NUM-001: Conjecture" .-> Z2["ChargeLattice = ℤ²"]
  NEh -. "rank-degree coordinates\nQFMT-NUM-001: Conjecture" .-> Z2b["ChargeLattice = ℤ²"]
  Z2 -->|"defined formula S(r,d)=(d,−r)"| Z2b

  Z2 -->|"reduceCharge 2\ndefinition"| F2["FiniteCharge 2 = (ZMod 2)²"]
  Z2b -->|"reduceCharge 2\ndefinition"| F2b["FiniteCharge 2 = (ZMod 2)²"]
  F2 -->|"finitePoincareAction 2\nSCAFFOLD-001 proves the square commutes"| F2b

  NE -. "quotient" .-> Nbar2["N̄₂(E)"]
  NEh -. "quotient" .-> Nbar2h["N̄₂(Ê)"]
  Nbar2 -. "chosen coordinate bijection\nconditional on QFMT-NUM-001" .-> F2
  Nbar2h -. "chosen coordinate bijection\nconditional on QFMT-NUM-001" .-> F2b
  Nbar2 -. "Φ̄_P\nQFMT-FIN-001: Conjecture" .-> Nbar2h

  F2 -->|"finiteChargeToQuantumDoubleLabel 2\nQFMT-QDLABEL-001: Lean-verified"| A2["A₂ = AddChar(ℤ/2,ℂ) × ℤ/2\nactual-character labels"]
  F2b -->|"finiteChargeToQuantumDoubleLabel 2\nQFMT-QDLABEL-001: Lean-verified"| A2b["A₂ = AddChar(ℤ/2,ℂ) × ℤ/2\nactual-character labels"]
  A2 -->|"quantumDoubleQuarterTurn 2\nQFMT-ANY-001: Lean-verified"| A2b

  Nbar2 -. "ι_E\nQFMT-CMP-001: Conjecture" .-> A2
  Nbar2h -. "ι_Ê\nQFMT-CMP-001: Conjecture" .-> A2b

  T2["E[2](ℂ)\ncomplex torsion points; deliberately separate"]
  Phase["D(ℤ₂) categorical phase"] -. "categorical/topological wall object and coherence\nQFMT-DEFECT-001: Speculation" .-> Phaseb["D(ℤ₂) categorical phase"]
  Phase -. "simple-label inventory" .-> A2
  Phaseb -. "simple-label inventory" .-> A2b

  HcycIn["H_cyc(n) = ℓ²(ZMod n)\ndimension n"]
  HcycOut["H_cyc(n) = ℓ²(ZMod n)\ndimension n"]
  HcycIn -->|"normalized cyclic DFT F_n\nQFMT-FINQFT-001: Lean-verified"| HcycOut

  A2 -. "basis-label extension\nQFMT-LAB-001: Conjecture" .-> HlabIn["H_lab(n) = ℓ²(A_n)\ndimension n²"]
  A2b -. "basis-label extension\nQFMT-LAB-001: Conjecture" .-> HlabOut["H_lab(n) = ℓ²(A_n)\ndimension n²"]
  HlabIn -. "linear extension of W_n\nQFMT-LAB-001: Conjecture" .-> HlabOut

  HlabIn -. "Enc_in\nQFMT-REAL-001: Speculation" .-> Hin["H_in\nencoded Hilbert/code space"]
  HlabOut -. "Enc_out\nQFMT-REAL-001: Speculation" .-> Hout["H_out\nencoded Hilbert/code space"]
  Hin -. "U_phys or E_phys\nQFMT-REAL-001: Speculation" .-> Hout
  Proc["typed operational-process description\nQFMT-REAL-001: Speculation"]
  Proc -. "certified lowering\nQFMT-COMP-001: Speculation" .-> C["ribbon/ZX/circuit artifact"]
  C -. "registered physical-device/system execution\nfuture Experimental" .-> O["observable physical data"]
```

There is still no constructed geometric arrow from `N̄₂(E)` or
`E[2](ℂ)` to `A₂`. The solid map from `FiniteCharge 2` to `A₂` is the
project-local actual-character equivalence; it does not identify
`FiniteCharge 2` with a quotient of numerical \(K\)-theory. The diagram
records `E[2](ℂ)` as a distinct object, not as a comparison target.

The operational encoding/process path `QFMT-REAL-001` and the
categorical/topological wall path `QFMT-DEFECT-001` are also deliberately
separate. A label permutation, Hilbert-space process, or circuit does not by
itself construct the wall object and coherence data.

The two Hilbert spaces are also deliberately separate. The verified cyclic
Fourier transform acts on
\(H_{\mathrm{cyc}}(n)=\ell^2(\mathbb Z/n\mathbb Z)\), of dimension \(n\).
The unconstructed formal label register is
\(H_{\mathrm{lab}}(n)=\ell^2(A_n)\), of dimension \(n^2\). There is no
encoding arrow between them.

## Verified sewing and coordinate commuting squares

The CMCM/QFMT topological sewing theorem has the distinct type boundary

```text
Cont(X, FiniteCharge n)  -- restriction/gluing equivalence -->
  {(f : Cont(W, FiniteCharge n), g : Cont(V, FiniteCharge n))
      | f and g agree on N}
          |                                      |
          | postcompose finite quarter-turn      | rotate both fields
          v                                      v
Cont(X, FiniteCharge n)  -- restriction/gluing equivalence --> compatible pairs
```

Here \(X\) is CMCM's compact Hausdorff second-countable seam pushout and every
charge space carries the discrete topology. The square holds for every
Mathlib modulus, including the infinite `ZMod 0` case. A second checked square
postcomposes a discrete integral charge field first with the integral
quarter-turn and reduction, or first with reduction and then with the finite
quarter-turn; restriction to the pieces gives the same compatible pair. This
is **Lean-verified QFMT-CMCMGLUE-001** in
`formal/QFMT/TopologicalChargeGluing.lean`.

Neither diagram constructs a smooth surface, factorization homology, a defect
or state-space TQFT, or a geometric Fourier--Mukai map. It is therefore not
the dashed geometric finite comparison and does not unlock Rung 2.

The generic conditional bridge has the following type boundary:

```text
K  -- supplied additive transform T -->  Khat
| supplied additive equivalence          | supplied additive equivalence
v                                        v
ℤ² -- inducedRankDegreeAction ---------> ℤ²
```

`formal/QFMT/ConditionalNumericalBridge.lean` proves that the bottom arrow is
the selected signed quarter-turn once the images of the two coordinate
generators are supplied, and then proves the corresponding triangle after
every finite reduction. This is `QFMT-NUMBRIDGE-001`. Neither vertical
equivalence nor the top transform is constructed by that file, so this square
does not instantiate \(K=N(E)\), does not prove `QFMT-NUM-001` or
`QFMT-FM-001`, and does not unlock Rung 2.

The original integral-to-modular coordinate square is a formal result:

```text
ChargeLattice  -- defined S -->  ChargeLattice
      | reduceCharge n             | reduceCharge n
      v                            v
 FiniteCharge n -- defined S_n --> FiniteCharge n
```

`formal/QFMT/Specification.lean` proves
`ρ_n (S q) = S_n (ρ_n q)` for every `n`. This is **Lean-verified** arithmetic.
It does not prove either vertical coordinate model arises from numerical
`K`-theory.

The actual-character label prepass also proves the distinct square

```text
FiniteCharge n  -- finitePoincareAction n -->  FiniteCharge n
      | finiteChargeToQuantumDoubleLabel n          | same
      v                                              v
QuantumDoubleLabel n -- quantumDoubleQuarterTurn n -> QuantumDoubleLabel n
```

This is `QFMT-QDCOORD-001`, proved in
`formal/QFMT/QuantumDoubleLabels.lean`. It says that the explicitly defined
modular coordinate action transports to the explicitly defined label type.
It is not `QFMT-CMP-001`: neither the numerical-\(K\)-theory quotient nor the
geometric map \(\overline\Phi_{\mathcal P}\) occurs in the theorem.

## Required later comparison square

The geometric finite comparison `QFMT-CMP-001` still requires the dashed
upper square

```text
N̄₂(E)  -- Φ̄_P -->  N̄₂(Ê)
  | ι_E                 | ι_Ê
  v                     v
 A₂    -- W_EM -->      A₂
```

with both vertical maps and the geometric finite action constructed.

Separately, the project may speak of a label-register realization only after
it constructs the linear extension on
\(H_{\mathrm{lab}}=\ell^2(A_n)\). An operational realization then requires
an encoding `Enc`, a physical map `U`, and a theorem such as

```text
H_lab  -- W_lab --> H_lab
  | Enc             | Enc
  v                 v
Hcode  -- U -->    Hcode
```

with `W_lab` proved unitary and `U` proved unitary, isometric, or CPTP as
appropriate. The already verified unitary on \(H_{\mathrm{cyc}}\) cannot fill
this square by dimension alone. Until then the bottom and vertical arrows
are **Speculation**, not gates or channels.

Rung 1 therefore remains `RECLASSIFY`, and Rung 2 remains locked.
