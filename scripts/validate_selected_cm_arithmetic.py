#!/usr/bin/env python3
"""Deterministic gate audit for the selected-CM local arithmetic pilot."""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
GATE = Path("reviews/selected-cm-arithmetic-gate.md")
RELEASE_GATE_RECORDS = {
    Path("reviews/rung-1-gate.md"),
    Path("reviews/quantum-double-label-prepass-gate.md"),
    Path("reviews/topological-charge-gluing-gate.md"),
    Path("reviews/finite-spectral-branch-gate.md"),
    GATE,
}
FIXTURE = Path("models/selected_cm_arithmetic/local_data.json")
PROVENANCE = Path("models/selected_cm_arithmetic/lmfdb_provenance.json")
EXPECTED_FIXTURE_SHA256 = (
    "8428a3ba2137369940e063d789ca98447a75d5f7e66509836fc6f9259fe351bc"
)
EXPECTED_PROVENANCE_SHA256 = (
    "d72ecbd44cafcb4fe0a023fb9c764a882a4353c3c52305030242959ff2dfd9b1"
)
EXPECTED_MATHLIB_REV = "8f9d9cff6bd728b17a24e163c9402775d9e6a365"
EXPECTED_CMCM_REV = "7fd53c60217c271436168e42e56bfb594efc0064"
EXPECTED_UV_LOCK_SHA256 = (
    "d8de250f773970b2dd8ceb9e727a21abb40b8d92e69e148e7862795b1d1a1153"
)
FORBIDDEN_LEAN = re.compile(
    r"\b(?:sorry|admit|sorryAx|native_decide|unsafe)\b|^\s*axiom\b",
    re.MULTILINE,
)
GATE_DIGEST = re.compile(
    r"Reviewed content digest: `sha256:([0-9a-f]{64})`"
)

REQUIRED = [
    "Makefile",
    "formal/lean-toolchain",
    "formal/lake-manifest.json",
    "formal/AXIOM_AUDIT.md",
    "formal/QFMT.lean",
    "formal/QFMT/AxiomAudit.lean",
    "formal/QFMT/SelectedCMArithmetic.lean",
    "models/selected_cm_arithmetic/SOURCE.md",
    "models/selected_cm_arithmetic/__init__.py",
    "models/selected_cm_arithmetic/check_local_data.py",
    "models/selected_cm_arithmetic/local_data.json",
    "models/selected_cm_arithmetic/lmfdb_provenance.json",
    "models/selected_cm_arithmetic/tests/test_local_data.py",
    "spec/CLAIM_LEDGER.md",
    "spec/FINITE_SPECTRAL_HILBERT_POLYA_BRANCH.md",
    "spec/THEOREM_DEPENDENCIES.md",
    "reviews/selected-cm-arithmetic-gate.md",
    "scripts/validate_selected_cm_arithmetic.py",
    ".python-version",
    "pyproject.toml",
    "uv.lock",
]

AUDITED_HEADLINES = [
    "selectedCMReduction_discriminant_ne_zero",
    "selectedCMScaledAffinePoints_card",
    "selectedCMScaledTrace_eq",
    "selectedCMLocalCompanionMatrix_trace",
    "selectedCMLocalCompanionMatrix_det",
    "selectedCMLocalCompanionMatrix_charpoly",
    "selectedCMLocalCompanionMatrix_eulerFactor",
    "selectedCMLocalCompanionOperator_trace",
    "selectedCMLocalCompanionOperator_eq_weylQuantization",
    "selectedCMScaledWeylKernel_eq",
    "selectedCMScaledLocalCompanionOperator_eq",
    "selectedCMPointCount_three",
    "selectedCMPointCount_five",
    "selectedCMPointCount_thirteen",
    "selectedCMTrace_three",
    "selectedCMTrace_five",
    "selectedCMTrace_thirteen",
]


def fail(message: str) -> None:
    print(f"FAIL: {message}", file=sys.stderr)
    raise SystemExit(1)


def audited_content_digest() -> str:
    """Hash release content while excluding self-referential gate records."""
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
        if raw and Path(raw.decode()) not in RELEASE_GATE_RECORDS
    )
    digest = hashlib.sha256()
    for relative in paths:
        path = ROOT / relative
        if path.is_file():
            digest.update(relative.as_posix().encode())
            digest.update(b"\0")
            digest.update(hashlib.sha256(path.read_bytes()).digest())
    return digest.hexdigest()


def require_declaration(source: str, declaration: str) -> None:
    pattern = (
        rf"^(?:noncomputable\s+)?"
        rf"(?:def|theorem|abbrev|instance)\s+{re.escape(declaration)}\b"
    )
    if not re.search(pattern, source, re.MULTILINE):
        fail(f"missing required declaration: {declaration}")


parser = argparse.ArgumentParser()
parser.add_argument(
    "--allow-pending",
    action="store_true",
    help="run the pre-gate audit without requiring the recorded digest",
)
args = parser.parse_args()

missing = [path for path in REQUIRED if not (ROOT / path).is_file()]
if missing:
    fail("missing selected-CM arithmetic artifacts: " + ", ".join(missing))

if (ROOT / "formal/lean-toolchain").read_text().strip() != (
    "leanprover/lean4:v4.28.0"
):
    fail("unexpected Lean toolchain pin")

manifest = json.loads(
    (ROOT / "formal/lake-manifest.json").read_text(encoding="utf-8")
)
mathlib_revisions = {
    package.get("rev")
    for package in manifest["packages"]
    if package.get("name") == "mathlib"
}
if mathlib_revisions != {EXPECTED_MATHLIB_REV}:
    fail(f"unexpected resolved Mathlib revision: {sorted(mathlib_revisions)}")

cmcm_packages = [
    package for package in manifest["packages"] if package.get("name") == "RibbonLean"
]
if len(cmcm_packages) != 1:
    fail("expected exactly one resolved RibbonLean/CMCM package")
cmcm_package = cmcm_packages[0]
if cmcm_package.get("rev") != EXPECTED_CMCM_REV:
    fail(f"unexpected resolved CMCM revision: {cmcm_package.get('rev')!r}")
if cmcm_package.get("inputRev") != EXPECTED_CMCM_REV:
    fail(f"unexpected requested CMCM revision: {cmcm_package.get('inputRev')!r}")
if cmcm_package.get("url") != (
    "https://github.com/seanm27lol/Liquid-TQFT-CMCM-cont."
):
    fail(f"unexpected CMCM repository URL: {cmcm_package.get('url')!r}")

if (ROOT / ".python-version").read_text().strip() != "3.12.12":
    fail("unexpected Python pin")
if '"pytest==8.4.2"' not in (ROOT / "pyproject.toml").read_text():
    fail("pytest is not exactly pinned")
lock_digest = hashlib.sha256((ROOT / "uv.lock").read_bytes()).hexdigest()
if lock_digest != EXPECTED_UV_LOCK_SHA256:
    fail(f"unexpected uv.lock digest: {lock_digest}")

project_lean_files = [
    ROOT / "formal/QFMT.lean",
    *sorted((ROOT / "formal/QFMT").rglob("*.lean")),
]
for lean_file in project_lean_files:
    source = lean_file.read_text(encoding="utf-8")
    match = FORBIDDEN_LEAN.search(source)
    if match:
        line = source.count("\n", 0, match.start()) + 1
        fail(f"forbidden Lean token in {lean_file.relative_to(ROOT)}:{line}")

lean_source = (
    ROOT / "formal/QFMT/SelectedCMArithmetic.lean"
).read_text(encoding="utf-8")
for declaration in AUDITED_HEADLINES:
    require_declaration(lean_source, declaration)

root_import = (ROOT / "formal/QFMT.lean").read_text(encoding="utf-8")
if "import QFMT.SelectedCMArithmetic" not in root_import:
    fail("formal/QFMT.lean does not import QFMT.SelectedCMArithmetic")

axiom_audit = (
    ROOT / "formal/QFMT/AxiomAudit.lean"
).read_text(encoding="utf-8")
recorded_audit = (ROOT / "formal/AXIOM_AUDIT.md").read_text(encoding="utf-8")
for declaration in AUDITED_HEADLINES:
    if f"#print axioms QFMT.{declaration}" not in axiom_audit:
        fail(f"headline absent from axiom audit: {declaration}")
    if f"'QFMT.{declaration}' depends on axioms:" not in recorded_audit:
        fail(f"headline absent from recorded axiom audit: {declaration}")

fixture_path = ROOT / FIXTURE
fixture_digest = hashlib.sha256(fixture_path.read_bytes()).hexdigest()
if fixture_digest != EXPECTED_FIXTURE_SHA256:
    fail(f"unexpected selected-CM fixture SHA-256: {fixture_digest}")
provenance_path = ROOT / PROVENANCE
provenance_digest = hashlib.sha256(provenance_path.read_bytes()).hexdigest()
if provenance_digest != EXPECTED_PROVENANCE_SHA256:
    fail(f"unexpected selected-CM provenance SHA-256: {provenance_digest}")

checker = ROOT / "models/selected_cm_arithmetic/check_local_data.py"
checker_result = subprocess.run(
    [sys.executable, str(checker), "--check", str(fixture_path)],
    cwd=ROOT,
    text=True,
    capture_output=True,
)
if checker_result.returncode != 0:
    fail(
        "selected-CM exact checker failed:\n"
        + checker_result.stdout
        + checker_result.stderr
    )
for marker in (
    "records=14",
    "point_tests=10462",
    "scale_tests=374584",
    f"sha256:{EXPECTED_FIXTURE_SHA256}",
    f"provenance_sha256:{EXPECTED_PROVENANCE_SHA256}",
):
    if marker not in checker_result.stdout:
        fail(f"selected-CM checker output is missing marker: {marker}")

source_card = (
    ROOT / "models/selected_cm_arithmetic/SOURCE.md"
).read_text(encoding="utf-8")
for marker in (
    "LMFDB label: `32.a3`",
    "Cremona label: `32a2`",
    "Conductor: \\(N=32\\)",
    "Minimal discriminant: \\(\\Delta=64\\)",
    "CM discriminant: \\(-4\\)",
    "bad prime \\(p=2\\) is recorded separately",
    EXPECTED_PROVENANCE_SHA256,
    "not returned by the archived API subsets",
    "claim proves only finite local",
    "Hilbert--Pólya operator",
):
    if marker not in source_card:
        fail(f"source card is missing provenance/boundary marker: {marker}")
if "lfunc_lfunctions" in source_card or "lfunc_lfunctions" in fixture_path.read_text():
    fail("unavailable L-function API URL must not be cited as provenance")

tests_source = (
    ROOT / "models/selected_cm_arithmetic/tests/test_local_data.py"
).read_text(encoding="utf-8")
for test_name in (
    "test_retained_local_data_recomputes_offline",
    "test_known_small_counts_are_equation_derived",
    "test_tampered_point_count_is_rejected",
    "test_fitted_spectrum_key_is_rejected",
    "test_unexpected_nested_key_is_rejected",
    "test_unexpected_top_level_oracle_key_is_rejected",
    "test_tampered_derived_output_is_rejected",
):
    if f"def {test_name}(" not in tests_source:
        fail(f"selected-CM test suite is missing: {test_name}")

ledger = (ROOT / "spec/CLAIM_LEDGER.md").read_text(encoding="utf-8")
claim_row = next(
    (line for line in ledger.splitlines() if line.startswith("| `QFMT-CMARITH-001` |")),
    None,
)
if claim_row is None or "**Lean-verified**" not in claim_row:
    fail("QFMT-CMARITH-001 must be recorded as Lean-verified")

makefile = (ROOT / "Makefile").read_text(encoding="utf-8")
for marker in (
    "selected-cm-arithmetic-prepass:",
    "lake env lean QFMT/SelectedCMArithmetic.lean",
    "lake build QFMT.SelectedCMArithmetic",
    "models/selected_cm_arithmetic/check_local_data.py",
    "python -m pytest models/selected_cm_arithmetic/tests",
    "python scripts/validate_selected_cm_arithmetic.py",
):
    if marker not in makefile:
        fail(f"Makefile selected-CM target is missing marker: {marker}")

gate = (ROOT / GATE).read_text(encoding="utf-8")
for marker in (
    "Decision: **ACCEPTED AS AN INDEPENDENTLY ARITHMETIC LOCAL PILOT**",
    "QFMT-CMARITH-001",
    EXPECTED_FIXTURE_SHA256,
    EXPECTED_PROVENANCE_SHA256,
    "affe6ea",
    "not a cohomological Frobenius or Hecke operator",
    "not a global Euler product",
    "Hilbert--Pólya",
    "No `sorryAx` or custom project axiom",
):
    if marker not in gate:
        fail(f"selected-CM gate is missing boundary marker: {marker}")

digest = audited_content_digest()
if args.allow_pending:
    print(
        "PASS: selected-CM arithmetic pre-gate structure; "
        f"reviewed content digest sha256:{digest}"
    )
else:
    match = GATE_DIGEST.search(gate)
    if not match:
        fail("selected-CM gate does not record a content digest")
    if match.group(1) != digest:
        fail(
            "selected-CM content changed after review: "
            f"expected {match.group(1)}, found {digest}"
        )

print(
    "PASS: independently arithmetic selected-CM local pilot; "
    "no global spectral or rung promotion"
)
