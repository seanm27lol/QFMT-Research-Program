# QFMT glossary

This glossary fixes names and prevents distinct mathematical objects from
being silently identified. Definitions are not physical-realization claims.
Project claims use exactly the evidence labels in `AGENTS.md`.

## Evidence labels

- **Lean-verified** — the exact declaration builds and its reported axioms have
  been audited.
- **Verified computation** — a deterministic checker accepts the recorded
  artifact.
- **Experimental** — a preregistered observation from a physical device or
  system retains raw physical data and uncertainty analysis, and the declared
  analysis supports the statement.
- **Conjecture** — a precise mathematical or operational target with fixed
  definitions and hypotheses but no accepted proof or validation.
- **Speculation** — motivating interpretation without a formal bridge.

## Geometric objects

- **`E`** — the selected complex elliptic curve
  `y²z = x³ − xz²`, with origin `O = [0:1:0]`.
- **`Ê`** — the dual abelian variety `Pic⁰(E)`. The principal polarization can
  identify `E` with `Ê`, but QFMT records that identification as a chosen map.
- **`P`** — the normalized Poincaré line bundle on `E × Ê`, trivialized on
  `{O} × Ê` and `E × {0}`.
- **`Φ_P`** — the Fourier--Mukai functor
  `R p₂*(L p₁* (-) ⊗ᴸ P)`. Rung 0 specifies it; no Lean construction exists.
- **`N(E)`** — the numerical Grothendieck group of `E`. Rank and degree provide
  the intended coordinates, but that identification is not yet formalized in
  QFMT.

## Charge models

- **`ChargeLattice`** — the selected coordinate model `ℤ × ℤ`, ordered as
  `(rank, degree)`. This is a model, not by itself a theorem about `N(E)`.
- **`S`** — the convention `(r,d) ↦ (d,−r)`, with column matrix
  `[[0,1],[-1,0]]`.
- **`FiniteCharge n`** — the Lean coordinate type
  `(ZMod n) × (ZMod n)`. Under Mathlib's convention `ZMod 0 = ℤ`, this type
  is finite only for `n > 0`; the operational benchmark fixes `n = 2`.
- **`reduceCharge n`** — coordinatewise reduction
  `ChargeLattice → FiniteCharge n`.
- **`\overline N_n(E)`** — the geometric numerical quotient
  `N(E)/nN(E)`. Relating this quotient to `FiniteCharge n` requires the
  unproved rank--degree coordinate theorem.
- **`E[n](ℂ)`** — the group of complex \(n\)-torsion points
  `ker([n] : E(ℂ) → E(ℂ))`. Rung 0 does not use the finite group scheme as a
  substitute for this explicitly selected type.
- **`A_n`** — the electric--magnetic label set
  `\widehat G × G` for `G = ℤ/nℤ` in the untwisted quantum double. A chosen
  exponent coordinate system can present its labels as
  `(ℤ/nℤ) × (ℤ/nℤ)`.

`\overline N_n(E)`, `E[n](ℂ)`, and `A_n` are three distinct typed objects. An
abstract isomorphism of their underlying finite abelian groups is not a
canonical identification and does not transport geometric or physical
semantics.

## Operational objects

- **Encoding** — an explicit map from a finite mathematical label/state space
  into a Hilbert space, code space, or channel domain.
- **Defect/wall** — a topological interface with specified fusion and action on
  excitations. A label permutation alone is not a constructed wall.
- **Typed IR** — the future intermediate representation for kernels, defects,
  ribbon/ZX diagrams, and circuits.
- **Certificate** — a compact witness checked independently of the search or
  optimization process that produced it.
- **Observable** — a registered, computable statistic with units, controls,
  uncertainty analysis, and a falsification threshold.

## Benchmark-specific warning

At `n = 2`, `−x = x`, so the reduction of `S` is the electric--magnetic swap.
This intentionally loses the integral sign and order-four information:
`S² = −I` on `ChargeLattice`, whereas the finite swap squares to the identity.
The first benchmark therefore cannot distinguish `S` from `S⁻¹`.
