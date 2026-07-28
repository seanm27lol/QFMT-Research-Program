# String-theory and CMCM branch type diagram

This diagram supplements the frozen finite benchmark in `TYPE_DIAGRAM.md`.
Solid arrows are definitions in the branch specification. Dashed arrows are
unconstructed Conjectures, Speculation, or comparison obligations. None is a
finite quantum gate.

```mermaid
flowchart LR
  HE["H_even exterior model of E<br/>span_Z{1, ω}"]
  HEh["H_even exterior model of Ê<br/>span_Z{1, ω̂}"]
  HE -->|"T_F: wedge with K_F, then source coefficient<br/>QFMT-COHFM-001: Lean-verified invariant model"| HEh

  NE["N(E)"]
  NEh["N(Ê)"]
  NE -. "geometric ch/rank-degree comparison<br/>part of missing QFMT-FM-001 bridge" .-> HE
  NEh -. "geometric ch/rank-degree comparison<br/>part of missing QFMT-FM-001 bridge" .-> HEh
  NE -. "N(Φ_P)<br/>QFMT-FM-001: Conjecture" .-> NEh

  SX["selected sigma model on X"]
  SXh["selected T-dual sigma model on X̂"]
  SX -. "worldsheet line defect D_P<br/>QFMT-STDEF-001: Speculation" .-> SXh

  RRX["selected RR object on X"]
  RRXh["selected RR object on X̂"]
  SX -. "RR-field inventory" .-> RRX
  SXh -. "RR-field inventory" .-> RRXh
  RRX -. "T_F = p̂_*(e^F ∧ p^*(-))<br/>QFMT-RRFM-001: Speculation" .-> RRXh

  C2["current CMCM algebraic Cob₂ source"]
  C2d["proposed defect-decorated Cob₂ source"]
  Target["selected symmetric monoidal target"]
  C2 -. "future undecorated inclusion/comparison" .-> C2d
  C2d -. "Z_def<br/>QFMT-CMCMDEF-001: Speculation" .-> Target
  SX -. "future phase/line labeling" .-> C2d

  A2["D(Z/2Z) anyon labels<br/>separate finite branch"]
  Hcode["finite Hilbert/code space<br/>separate operational branch"]
```

The absence of arrows to `A2` and `Hcode` is intentional. A future comparison
must separately construct:

1. a map from the retained cohomological or RR invariant to finite labels;
2. a theorem relating a worldsheet defect to a gapped anyon wall, if such a
   relation exists; and
3. an encoding plus a unitary, isometry, or CPTP process.

The cohomological square eventually sought is:

```text
N(E)  ------- N(Φ_P) ------->  N(Ê)
 | geometric ch/rank-degree       | geometric ch/rank-degree
 v                                v
H_even(E) ------- T_F -------> H_even(Ê)
 | (1,ω)-coordinates              | (1,ω̂)-coordinates
 v                                v
 Z²  -------- (r,d)↦(d,−r) --->  Z²
```

The bottom coordinate action and the exterior-algebra middle arrow are
currently Lean-verified at their stated algebraic types. In particular,
`QFMT-COHFM-001` proves the determinant-minor/fiber-integration calculation
inside the frozen exterior model. It does not construct a Poincaré line
bundle, a derived Fourier--Mukai functor, a geometric Chern character, or
numerical \(K\)-theory. The upper row and both geometric vertical comparisons
therefore remain part of the Rung-1 Fourier--Mukai/numerical-\(K\) blocker.
