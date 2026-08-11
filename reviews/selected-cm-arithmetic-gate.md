# Selected-CM arithmetic pilot gate

Date: 2026-08-11

Reviewed content digest: `sha256:a41d18dd5ee3d57fbc2f67d8ef014134f863d7b50fffe33c09106602a36d730b`

Frozen local-data SHA-256:
`8428a3ba2137369940e063d789ca98447a75d5f7e66509836fc6f9259fe351bc`

Frozen LMFDB provenance SHA-256:
`d72ecbd44cafcb4fe0a023fb9c764a882a4353c3c52305030242959ff2dfd9b1`

Decision: **ACCEPTED AS AN INDEPENDENTLY ARITHMETIC LOCAL PILOT**

Rung-1 decision: **RECLASSIFY (UNCHANGED)**

Rung-2 status: **LOCKED**

## Reviewed claim

`QFMT-CMARITH-001` is **Lean-verified** at its declared finite local scope.
For each odd prime, exact enumeration of \(y^2=x^3-x\) defines the good-prime
trace. Unit coordinate scalings preserve the affine count and trace. The
integral local companion matrix has trace \(a_p\), determinant \(p\),
characteristic polynomial \(X^2-a_pX+p\), and ordinary complex determinant
\(1-a_pT+pT^2\). Its action on QFMT's two-state Hilbert space equals synthesis
from the four explicit Weyl coefficients
\(\tfrac12(a_p,-a_p,1-p,p+1)\). Equivalent scaled presentations give the same
kernel and synthesized operator. Lean kernel-checks the point counts and
traces for \(p=3,5,13\).

The source card, exact JSON fixture, and field-level LMFDB archive were
committed in the separate provenance-first commit `affe6ea` before
Lean/operator integration. The offline checker independently re-enumerates
all 14 retained good-prime records and every unit-scaled presentation. It
recursively rejects zero-ordinate, target-eigenvalue, fitted-spectrum, and
related keys, and its fail-closed schema rejects unknown fields.

## Provenance boundary

The curve labels, conductor, minimal-model metadata, CM discriminant, and bad
reduction at \(p=2\) are database-backed source inputs. The human
isogeny-class page displays the additive-prime local polynomial \(1\), which
is frozen as the bad-factor convention. The completed normalization is a
separate project-frozen convention, not an API-returned formula. Neither is a
conclusion of Lean.

The finite local companion matrix is not a cohomological Frobenius or Hecke operator.
Its Weyl register is two-dimensional independently of the arithmetic prime.
The companion realization is not claimed normal, self-adjoint, unitary, or a
\(p\)-dimensional Frobenius representation.
This release is not a global Euler product, analytic continuation, functional
equation, explicit formula, self-adjoint approximation, Hilbert--Pólya
operator, or zero-spectrum theorem. It does not promote QFMT Rung 1 or unlock
Rung 2.

## Validation

The release audit ran:

```text
lake env lean QFMT/SelectedCMArithmetic.lean
lake build QFMT.SelectedCMArithmetic
lake build
lake env lean QFMT/AxiomAudit.lean
uv run --frozen python models/selected_cm_arithmetic/check_local_data.py --check models/selected_cm_arithmetic/local_data.json
uv run --frozen python -m pytest models/selected_cm_arithmetic/tests
uv run --frozen python scripts/validate_selected_cm_arithmetic.py --allow-pending
uv run --frozen python scripts/validate_rung1.py --allow-pending
git diff --check
```

Every command passed. The exact checker reported 14 retained records, 10,462
base-equation tests, and 374,584 scale tests. All seven fixture and
schema-negative tests passed. The project-owned Lean-source scan found no
forbidden placeholder or escape hatch. The audited headlines depend only on
`propext`, `Classical.choice`, and `Quot.sound`. No `sorryAx` or custom project axiom is present.
