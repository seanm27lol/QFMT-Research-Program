# Topological charge-gluing gate

Decision: **ACCEPTED AS A NARROW TOPOLOGICAL SEWING PRECURSOR**

Rung-1 decision: **RECLASSIFY (UNCHANGED)**
Rung-2 status: **LOCKED**

Reviewed content digest: `sha256:3204804cbcc88471f43612be70de8c3b94f0152d3dd00d45e10ff45d52e63b47`

## Audited scope

Claim `QFMT-CMCMGLUE-001` consumes CMCM revision
`7fd53c60217c271436168e42e56bfb594efc0064`. For composable chosen-collared
oriented smooth cobordisms, `formal/QFMT/TopologicalChargeGluing.lean` proves:

- the seam pushout used for fields is compact, Hausdorff, and second countable;
- continuous maps from that pushout to the discrete modular charge space are
  equivalent to compatible continuous maps on the two pieces;
- the equivalence commutes with the verified modular Poincaré quarter-turn;
- integral rank-degree rotation, coordinatewise modular reduction, and sewing
  form the stated commuting square.

The statements retain `n = 0`; under Mathlib's convention the target is
infinite rather than a finite register.

## Evidence boundary

This is the universal sewing law for discrete-valued fields on the proved
`TopCat` pushout. It is not smooth cobordism composition, a local-Euclidean or
smooth structure on the quotient, factorization homology, a state-space TQFT,
a topological defect, or geometric Fourier--Mukai provenance. It neither
constructs the inputs of `QFMT-FM-001` nor upgrades `QFMT-CMCMDEF-001` or
`QFMT-CATDEC-001`.

The focused and full pinned builds pass. The audited headlines depend only on
`propext`, `Classical.choice`, and `Quot.sound`. No `sorryAx` or custom project axiom
occurs.
