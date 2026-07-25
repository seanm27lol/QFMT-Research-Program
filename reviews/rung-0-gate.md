# Rung 0 gate record

Decision: **PASS**

Automated structural result: **PASS**

Independent review decision: **PASS**

Review date: 2026-07-25

Independent internal semantic reviewer: OpenAI Codex subagent
`/root/qfmt_audit`, operating as a read-only skeptical reviewer

Additional independent reviewers: OpenAI Codex subagents `/root/qfmt_spec`
and `/root/qfmt_toolchain`, both operating read-only for their final reviews

External domain sign-off: **not performed**

Reviewed content digest: `sha256:5e88da885d14dc12e3e59a4ab21f8b51b22523862ca13ff92ea392966111529a`

Parent repository commit:
`cbdc7818b2dd1bae3a7ec7ab1a6314dc453eaf5d`

The parent commit identifies the base working tree, not the new Rung 0 corpus.
The reviewed-content digest covers every tracked or non-ignored untracked
repository file, with this self-referential gate record excluded. A change to
any reviewed file invalidates this gate until the digest and review are
repeated. The eventual release commit must be recorded separately.

## Scope of the decision

This gate accepts the Rung 0 specification, evidence ledger, type boundaries,
toolchain pins, minimal Lean scaffold, reproducibility checks, and the
Rungs 0–10 execution plan. It accepts exactly two positive evidence claims:

- `QFMT-SCAFFOLD-001` is **Lean-verified** only for the coordinate theorem
  `QFMT.reduceCharge_numericalPoincareAction`.
- `QFMT-TOOL-001` is a **Verified computation** only for the deterministic
  Rung 0 reproducibility audit.

No geometric Fourier--Mukai theorem, categorical inverse theorem, finite anyon
comparison, physical encoding, defect realization, compiler-correctness
theorem, Langlands or IUT bridge, or experimental result is accepted by this
gate. The claim ledger contains no **Experimental** claim. Human
algebraic-geometry, tensor-category, Lean/Mathlib, and quantum-device reviews
required by later rungs were not performed.

## Independent semantic findings

The reviewers checked and accepted the following boundaries:

- the numerical quotient, `E[2](ℂ)`, and finite anyon labels remain distinct
  typed objects;
- the Poincaré-kernel geometric theorem remains a conjecture and cannot be
  promoted by proving only conditional coordinate algebra;
- the matrix-order claim and categorical inverse/kernel/shift claim are
  separate;
- exact odd-modulus algebra and its proposed categorical interpretation are
  separate;
- operational unitary/isometric/CPTP realization and a genuine categorical
  or topological defect are separate typed branches;
- deterministic, exact, noiseless, and noisy software simulations can earn
  **Verified computation**, but not **Experimental**;
- **Experimental** is reserved for preregistered physical-device or
  physical-system observations with retained raw data and uncertainty
  analysis;
- a **Conjecture** requires an exact, frozen mathematical or operational
  contract; an untyped or unconstructed interpretation remains
  **Speculation**;
- `FiniteCharge 0` is explicitly treated as an infinite `ℤ²` edge case, while
  the operational finite benchmark is `n = 2`;
- the Langlands/IUT note acknowledges the narrow arithmetic Lean scaffold
  without promoting either proposed bridge; and
- Rung 1 must reclassify, rather than overclaim, if the required unconditional
  geometric-to-numerical bridge cannot be formalized.

The reviewers reported no remaining critical or high-severity blocker.

## Validation evidence

The following commands were run against the reviewed content:

| Check | Outcome |
| --- | --- |
| `make pre-gate` | PASS; reproduced the reviewed content digest above |
| `make toolchain` | PASS |
| `make pdf` | PASS; two consecutive fixed-epoch offline builds were byte-identical |
| `cd formal && lake build` | PASS; 1111 jobs |
| `cd formal && lake env lean QFMT/Specification.lean` | PASS |
| `cd formal && lake env lean QFMT/AxiomAudit.lean` | PASS |
| `uv lock --check` | PASS; resolved 37 packages |
| `uv sync --frozen` | PASS |
| `uv run --frozen python -VV` | PASS; Python 3.12.12 |
| workflow YAML parse | PASS |
| project Lean forbidden-token scan | PASS; no executable `sorry`, `admit`, `sorryAx`, custom `axiom`, `unsafe`, or `native_decide` |
| `git diff --check` | PASS |

The exact headline axiom audit output was:

```text
'QFMT.reduceCharge_numericalPoincareAction' depends on axioms: [propext, Quot.sound]
```

No `sorryAx` or custom project axiom occurs in that output. `propext` and
`Quot.sound` are standard Lean dependencies accepted by the Rung 0 policy.

Pinned and checked content identifiers include:

- Lean `v4.28.0`;
- Mathlib `v4.28.0`, manifest revision
  `8f9d9cff6bd728b17a24e163c9402775d9e6a365`;
- Python `3.12.12`;
- `uv` `0.11.32`;
- `uv.lock` SHA-256
  `1a9c77126f106849bf20ebff74b6b7859f14eb3878232a63baafd5f36ab897fc`;
- Tectonic `0.16.9`;
- Tectonic bundle cache digest
  `6ffe055852f8faf66c0acbe1a7fb27f87b869a90bad1204f3bf4d9683f597c7c`;
- `SOURCE_DATE_EPOCH=1784937600`; and
- `QFMT_Project_Plan.pdf` SHA-256
  `0f3974d10a29ef11c818241f8b26c6e167d8c76fdabf17e3a156c8ff4c67b362`.

The sixteen-page PDF was rendered and visually inspected. No clipping,
overlap, or illegible table was found. The two pages affected by the final
evidence-policy wording were re-rendered and inspected. Tectonic emitted
underfull-box warnings only; these did not constitute a visual defect.

## Final strict gate execution

After this gate record was created, `make rung0` ran against the same reviewed
content and returned exit status 0. It rebuilt the pinned PDF, completed the
1111-job Lean build, reproduced the axiom audit, checked the frozen Python
environment, and passed the strict validator using this gate's digest. The
strict execution changed no reviewed-content hash.

## Review limitations

This is an independent internal engineering and semantic-consistency review,
not external human expert sign-off. It does not certify the conjectural
Fourier--Mukai provenance, tensor-category interpretation, defect semantics,
or physical realizability. Those promotions remain controlled by the later
rung-specific review gates in `spec/REVIEW_PROTOCOL.md`.

The CI contract pins its actions and material tool/artifact outputs, but the
runner image and the Elan bootstrap URL are not fully hermetic. Exact
Lean/Mathlib pins and output validation prevent silent promotion; a future
supply-chain hardening pass may additionally freeze the runner image and Elan
installer content.
