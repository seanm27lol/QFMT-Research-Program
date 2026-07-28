# Rung-zero type diagram

The solid arrows below exist as definitions in the rung-zero coordinate model.
Dashed arrows are obligations, choices, conjectures, or speculative
interpretations. The labels are part of the specification.

The parallel string-theory/CMCM branch has a separate typed diagram in
[`STRING_T_DUALITY_TYPE_DIAGRAM.md`](STRING_T_DUALITY_TYPE_DIAGRAM.md).
Its worldsheet-defect and RR-field arrows do not alter or unlock this frozen
finite benchmark.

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

  F2 -. "chosen bookkeeping comparison\nQFMT-CMP-001: Conjecture" .-> A2["A₂ = Ĝ × G\nanyon labels"]
  F2b -. "chosen bookkeeping comparison\nQFMT-CMP-001: Conjecture" .-> A2b["A₂ = Ĝ × G\nanyon labels"]
  A2 -. "electric-magnetic label map\nproperties: QFMT-ANY-001" .-> A2b

  T2["E[2](ℂ)\ncomplex torsion points; deliberately separate"]
  Phase["D(ℤ₂) categorical phase"] -. "categorical/topological wall object and coherence\nQFMT-DEFECT-001: Speculation" .-> Phaseb["D(ℤ₂) categorical phase"]
  Phase -. "simple-label inventory" .-> A2
  Phaseb -. "simple-label inventory" .-> A2b

  A2 -. "Enc_in\nQFMT-REAL-001: Speculation" .-> Hin["H_in\nencoded Hilbert/code space"]
  A2b -. "Enc_out\nQFMT-REAL-001: Speculation" .-> Hout["H_out\nencoded Hilbert/code space"]
  Hin -. "U_phys or E_phys\nQFMT-REAL-001: Speculation" .-> Hout
  Proc["typed operational-process description\nQFMT-REAL-001: Speculation"]
  Proc -. "certified lowering\nQFMT-COMP-001: Speculation" .-> C["ribbon/ZX/circuit artifact"]
  C -. "registered physical-device/system execution\nfuture Experimental" .-> O["observable physical data"]
```

There is deliberately no rung-zero arrow between `N̄₂(E)`, `E[2](ℂ)`, and
`A₂`. The diagram records `E[2](ℂ)` as a distinct object, not as a comparison
target.

The operational encoding/process path `QFMT-REAL-001` and the
categorical/topological wall path `QFMT-DEFECT-001` are also deliberately
separate. A label permutation, Hilbert-space process, or circuit does not by
itself construct the wall object and coherence data.

## The rung-zero commuting square

Only the coordinate square is currently a formal result:

```text
ChargeLattice  -- defined S -->  ChargeLattice
      | reduceCharge n             | reduceCharge n
      v                            v
 FiniteCharge n -- defined S_n --> FiniteCharge n
```

`formal/QFMT/Specification.lean` proves
`ρ_n (S q) = S_n (ρ_n q)` for every `n`. This is **Lean-verified** arithmetic.
It does not prove either vertical coordinate model arises from numerical
`K`-theory, nor that `S_n` acts on anyons or quantum states.

## Required later comparison square

The project may speak of a quantum realization only after it supplies an
encoding `enc`, an operational map `U`, and a theorem such as

```text
A₂  -- W_EM --> A₂
 | enc          | enc
 v              v
Hcode -- U --> Hcode
```

with `U` proved unitary, isometric, or CPTP as appropriate. Until then the
bottom and vertical arrows are **Speculation**, not gates or channels.
