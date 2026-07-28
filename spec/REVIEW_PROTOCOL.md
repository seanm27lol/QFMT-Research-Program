# Semantic review protocol

Compilation proves type correctness, not that the formal statement matches the
intended mathematics or physics. Every rung therefore has two review layers.

## Automated review

Required before any rung is merged:

1. build every changed formal package;
2. scan release Lean source for forbidden placeholders and custom axioms;
3. run `#print axioms` on headline theorems;
4. run deterministic artifact/checker tests;
5. compare material prose claims with `spec/CLAIM_LEDGER.md`; and
6. verify that every new arrow appears in the governing typed diagram:
   `spec/TYPE_DIAGRAM.md` for the finite benchmark or the explicitly linked
   branch-specific type diagram.

Independent AI review may find mismatches, but it is not expert sign-off.

## Human domain review

The following roles are required before the corresponding claims are promoted:

| Review role | Required before | Review question |
| --- | --- | --- |
| Algebraic geometer / Fourier--Mukai expert | Geometric provenance in Rung 1 | Do the kernel normalization, shift, rank--degree convention, and matrix agree? |
| TQFT / tensor-category expert | Defect semantics in Rung 2 | Does the proposed label action extend to the claimed braided, anti-braided, or wall structure? |
| String-theory / sigma-model expert | Promotion of `QFMT-STDEF-001` or `QFMT-RRFM-001` | Are the T-duality hypotheses, defect equations, RR twists, pushforward, degree, and normalization faithful to the selected source? |
| Algebraic topologist / cohomological FM reviewer | Promotion of `QFMT-COHFM-001` | Do the Poincaré class, exterior signs, orientations, fiber integration, and GRR boundary match the intended elliptic convention? |
| Derived geometer / factorization-homology expert | Promotion of `QFMT-CATDEC-001` | Are the categorical degree, singular-support condition, gluing operation, shadow functor, and CMCM comparison typed correctly? |
| Quantum-group / representation-theory expert | Promotion of `QFMT-QTORUS-001` | Are the Hopf/ribbon hypotheses, elliptic-double relations, mapping-class lift, \(q\)-convention, and selected invariant action correct? |
| Lean / Mathlib reviewer | First formal release | Does the statement encode the intended theorem without hidden assumptions? |
| Quantum-code / hardware expert | Encoding and experiment rungs | Is the process genuinely unitary/isometric/CPTP and is the observable meaningful? |

No named reviewer or signature is recorded at rung 0. This file identifies the
roles and review questions without inventing approval.

## Sign-off record

Each review must add an immutable record containing:

- reviewer identity and relevant expertise;
- commit hash and artifact hashes reviewed;
- exact claims and theorem names;
- accepted caveats or requested changes;
- date; and
- signature or verifiable message reference.

Rung 0's internal engineering gate can close with this protocol in place.
Geometric or physical claim promotion cannot bypass the relevant human review.
