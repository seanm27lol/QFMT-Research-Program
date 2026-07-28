#!/usr/bin/env python3
"""Deterministic structural audit for the QFMT Rung-1 algebraic release."""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
GATE = Path("reviews/rung-1-gate.md")
FORBIDDEN_LEAN = re.compile(
    r"\b(?:sorry|admit|sorryAx|native_decide|unsafe)\b|^\s*axiom\b",
    re.MULTILINE,
)
PROJECT_LEAN_FILES = [
    ROOT / "formal/QFMT.lean",
    *sorted((ROOT / "formal/QFMT").rglob("*.lean")),
]
GATE_DIGEST = re.compile(r"Reviewed content digest: `sha256:([0-9a-f]{64})`")
EXPECTED_MATHLIB_REV = "8f9d9cff6bd728b17a24e163c9402775d9e6a365"
EXPECTED_UV_LOCK_SHA256 = "d8de250f773970b2dd8ceb9e727a21abb40b8d92e69e148e7862795b1d1a1153"

REQUIRED = [
    "formal/QFMT/EllipticGeometry.lean",
    "formal/QFMT/EllipticCharge.lean",
    "formal/QFMT/EllipticFiniteDescent.lean",
    "formal/QFMT/EllipticKernelNumerics.lean",
    "formal/QFMT/EllipticChargeExamples.lean",
    "formal/AXIOM_AUDIT.md",
    "models/elliptic/reference.py",
    "models/elliptic/reference_vectors.json",
    "models/elliptic/tests/test_reference.py",
    "models/elliptic/CHECKS.md",
    "spec/RUNG1_GEOMETRY_AUDIT.md",
    "spec/STRING_T_DUALITY_BRANCH.md",
    "spec/STRING_T_DUALITY_TYPE_DIAGRAM.md",
    "spec/CATEGORIFIED_LANGLANDS_HORIZON.md",
    "spec/CLAIM_LEDGER.md",
    "reviews/rung-1-gate.md",
]

HEADLINE_DECLARATIONS = [
    "selectedEllipticCurve_discriminant",
    "selectedEllipticCurve_discriminant_ne_zero",
    "selectedEllipticCurve_isElliptic",
    "numericalPoincareMatrix_mulVec",
    "numericalPoincareMatrix_det",
    "numericalPoincareAction_fourth",
    "numericalPoincareAction_preserves_symplectic",
    "finitePoincareAction_fourth",
    "finitePoincareAction_preserves_symplectic",
    "finiteCharge_card",
    "finiteCharge_operational",
    "reduceCharge_numericalPoincareAction",
    "reduceCharge_numericalPoincareInverse",
    "reduceCharge_symplecticForm",
    "numericalPoincareInverseMatrix_eq_neg",
    "numericalPoincareMatrix_mul_inverse",
    "numericalPoincareMatrix_fourth",
    "numericalPoincareMatrix_preserves_pairing",
]


def fail(message: str) -> None:
    print(f"FAIL: {message}", file=sys.stderr)
    raise SystemExit(1)


def audited_content_digest() -> str:
    result = subprocess.run(
        [
            "git",
            "-C",
            str(ROOT),
            "ls-files",
            "-z",
            "--cached",
            "--others",
            "--exclude-standard",
        ],
        check=True,
        capture_output=True,
    )
    paths = sorted(
        Path(raw.decode())
        for raw in result.stdout.split(b"\0")
        if raw and Path(raw.decode()) != GATE
    )
    digest = hashlib.sha256()
    for relative in paths:
        path = ROOT / relative
        if path.is_file():
            digest.update(relative.as_posix().encode())
            digest.update(b"\0")
            digest.update(hashlib.sha256(path.read_bytes()).digest())
    return digest.hexdigest()


parser = argparse.ArgumentParser()
parser.add_argument("--allow-pending", action="store_true")
args = parser.parse_args()

missing = [path for path in REQUIRED if not (ROOT / path).is_file()]
if missing:
    fail("missing Rung-1 artifacts: " + ", ".join(missing))

if (ROOT / "formal/lean-toolchain").read_text().strip() != "leanprover/lean4:v4.28.0":
    fail("unexpected Lean toolchain pin")

manifest = json.loads((ROOT / "formal/lake-manifest.json").read_text())
mathlib_revisions = {
    package.get("rev")
    for package in manifest["packages"]
    if package.get("name") == "mathlib"
}
if mathlib_revisions != {EXPECTED_MATHLIB_REV}:
    fail(f"unexpected resolved Mathlib revision: {sorted(mathlib_revisions)}")

if '"pytest==8.4.2"' not in (ROOT / "pyproject.toml").read_text():
    fail("Rung-1 checker dependency pytest is not exactly pinned")
lock_digest = hashlib.sha256((ROOT / "uv.lock").read_bytes()).hexdigest()
if lock_digest != EXPECTED_UV_LOCK_SHA256:
    fail(f"unexpected uv.lock digest: {lock_digest}")

for lean_file in PROJECT_LEAN_FILES:
    source = lean_file.read_text(encoding="utf-8")
    match = FORBIDDEN_LEAN.search(source)
    if match:
        line = source.count("\n", 0, match.start()) + 1
        fail(f"forbidden Lean token in {lean_file.relative_to(ROOT)}:{line}")

formal_source = "\n".join(
    path.read_text(encoding="utf-8")
    for path in sorted((ROOT / "formal/QFMT").glob("*.lean"))
)
axiom_audit = (ROOT / "formal/QFMT/AxiomAudit.lean").read_text(encoding="utf-8")
for declaration in HEADLINE_DECLARATIONS:
    if declaration not in formal_source:
        fail(f"missing headline declaration: {declaration}")
    if f"#print axioms QFMT.{declaration}" not in axiom_audit:
        fail(f"headline declaration absent from axiom audit: {declaration}")

if "FourierMukai" in formal_source or "fourierMukai" in formal_source:
    fail("formal source claims a Fourier--Mukai construction that Rung 1 did not build")

vectors = json.loads(
    (ROOT / "models/elliptic/reference_vectors.json").read_text(encoding="utf-8")
)
if vectors.get("schema_version") != 1:
    fail("unexpected reference-vector schema")
if vectors.get("convention", {}).get("matrix") != [[0, 1], [-1, 0]]:
    fail("reference matrix differs from the frozen convention")
if 0 not in vectors.get("reduction_moduli", []):
    fail("reference checks omit the ZMod-zero edge case")
if 1 not in vectors.get("exhaustive_moduli", []):
    fail("reference checks omit the trivial ZMod-one edge case")

ledger = (ROOT / "spec/CLAIM_LEDGER.md").read_text(encoding="utf-8")
required_statuses = {
    "QFMT-GEOMODEL-001": "Lean-verified",
    "QFMT-MAT-001": "Lean-verified",
    "QFMT-FINCALC-001": "Lean-verified",
    "QFMT-CHECK-001": "Verified computation",
    "QFMT-GEO-001": "Conjecture",
    "QFMT-NUM-001": "Conjecture",
    "QFMT-FM-001": "Conjecture",
    "QFMT-FIN-001": "Conjecture",
    "QFMT-FM-002": "Conjecture",
    "QFMT-COHFM-001": "Conjecture",
    "QFMT-STDEF-001": "Speculation",
    "QFMT-RRFM-001": "Speculation",
    "QFMT-CMCMDEF-001": "Speculation",
    "QFMT-QTORUS-001": "Speculation",
    "QFMT-CATDEC-001": "Speculation",
}
for claim_id, status in required_statuses.items():
    row = next(
        (line for line in ledger.splitlines() if line.startswith(f"| `{claim_id}` |")),
        None,
    )
    if row is None or f"**{status}**" not in row:
        fail(f"{claim_id} must have status {status}")

geometry_audit = (ROOT / "spec/RUNG1_GEOMETRY_AUDIT.md").read_text(encoding="utf-8")
for marker in (
    "Phi_{\\mathcal P}(\\mathcal O_E)\\simeq k(\\widehat0)[-1]",
    "Phi_{\\mathcal P}(k(x))\\simeq\\mathcal P_x",
    "no declaration for a",
    "Rung 1 is released as a rigorous algebraic precursor with decision",
    "`RECLASSIFY`",
):
    if marker not in geometry_audit:
        fail(f"geometry audit is missing boundary marker: {marker}")

gate = (ROOT / GATE).read_text(encoding="utf-8")
for marker in (
    "Decision: **RECLASSIFY**",
    "Automated structural result: **PASS**",
    "Algebraic release review: **PASS**",
    "Geometric promotion: **BLOCKED**",
):
    if marker not in gate:
        fail(f"Rung-1 gate is missing marker: {marker}")

digest = audited_content_digest()
if args.allow_pending:
    print(f"PASS: Rung-1 pre-gate structure; reviewed content digest sha256:{digest}")
else:
    match = GATE_DIGEST.search(gate)
    if not match:
        fail("Rung-1 gate does not record a reviewed content digest")
    if match.group(1) != digest:
        fail(
            "Rung-1 content changed after review: "
            f"expected {match.group(1)}, found {digest}"
        )

print("PASS: QFMT Rung-1 algebraic-release structure and evidence boundaries")
