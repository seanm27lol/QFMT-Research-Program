#!/usr/bin/env python3
"""Deterministic gate audit for the cyclic quantum-double label prepass."""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
GATE = Path("reviews/quantum-double-label-prepass-gate.md")
RELEASE_GATE_RECORDS = {
    GATE,
    Path("reviews/rung-1-gate.md"),
    Path("reviews/topological-charge-gluing-gate.md"),
    Path("reviews/finite-spectral-branch-gate.md"),
    Path("reviews/selected-cm-arithmetic-gate.md"),
}
REFERENCE = Path(
    "models/quantum_double/reference_tables/quantum_double_n2.json"
)

EXPECTED_DECISION = (
    "ACCEPTED AS A PARALLEL ALGEBRAIC PREPASS; "
    "RUNG 1 RECLASSIFY UNCHANGED; RUNG 2 LOCKED"
)
EXPECTED_REFERENCE_SHA256 = (
    "a152f9c082515886a5c684ed7905d4c0b154f075f2f55a6bca933bf87a684372"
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
    "formal/lakefile.toml",
    "formal/lake-manifest.json",
    "formal/AXIOM_AUDIT.md",
    "formal/QFMT.lean",
    "formal/QFMT/AxiomAudit.lean",
    "formal/QFMT/ConditionalNumericalBridge.lean",
    "formal/QFMT/TopologicalChargeGluing.lean",
    "formal/QFMT/QuantumDoubleLabels.lean",
    "models/quantum_double/README.md",
    "models/quantum_double/enumerate_labels.py",
    "models/quantum_double/reference_tables/quantum_double_n2.json",
    "models/quantum_double/tests/test_enumerate_labels.py",
    "spec/FINITE_SHADOW_LOSS.md",
    "reviews/quantum-double-label-prepass-gate.md",
    "scripts/validate_quantum_double_prepass.py",
    ".python-version",
    "pyproject.toml",
    "uv.lock",
]

REQUIRED_DECLARATIONS = [
    "electricCharacterEquiv_apply",
    "finiteChargeToQuantumDoubleLabel",
    "quantumDoubleFusion",
    "quantumDoubleDual",
    "quantumDoubleTwist",
    "quantumDoubleMonodromy",
    "quantumDoubleLabel_card",
    "modTwoElectricLabel",
    "modTwoMagneticLabel",
    "modTwoCompositeLabel",
    "quantumDoubleQuarterTurn_modTwo_electric",
    "quantumDoubleQuarterTurn_modTwo_magnetic",
    "quantumDoubleQuarterTurn_modTwo_composite",
]

AUDITED_HEADLINES = [
    "finiteChargeToQuantumDoubleLabel_poincare",
    "quantumDoubleQuarterTurn_sq",
    "quantumDoubleQuarterTurn_fourth",
    "quantumDoubleQuarterTurn_twist",
    "quantumDoubleQuarterTurn_monodromy",
    "quantumDoubleQuarterTurn_involutive_two",
    "quantumDoubleQuarterTurn_preserves_twist_two",
    "quantumDoubleQuarterTurn_preserves_monodromy_two",
    "quantumDoubleQuarterTurn_does_not_preserve_twist",
    "quantumDoubleQuarterTurn_does_not_preserve_monodromy",
    "finiteFourierWeylPhase_eq_quantumDoubleTwist",
]

CONDITIONAL_AUDITED_HEADLINES = [
    "inducedRankDegreeAction_eq_numericalPoincare_of_basis",
    "conditional_numericalPoincare_triangle",
    "conditional_finitePoincare_triangle",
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
        if not path.is_file():
            continue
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
    fail("missing quantum-double prepass artifacts: " + ", ".join(missing))

if (ROOT / "formal/lean-toolchain").read_text().strip() != (
    "leanprover/lean4:v4.28.0"
):
    fail("unexpected Lean toolchain pin")

lakefile = (ROOT / "formal/lakefile.toml").read_text(encoding="utf-8")
for marker in (
    'rev = "v4.28.0"',
    'name = "RibbonLean"',
    'git = "https://github.com/seanm27lol/Liquid-TQFT-CMCM-cont."',
    f'rev = "{EXPECTED_CMCM_REV}"',
):
    if marker not in lakefile:
        fail(f"formal/lakefile.toml is missing pin marker: {marker}")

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
    package
    for package in manifest["packages"]
    if package.get("name") == "RibbonLean"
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

labels_source = (
    ROOT / "formal/QFMT/QuantumDoubleLabels.lean"
).read_text(encoding="utf-8")
for declaration in REQUIRED_DECLARATIONS + AUDITED_HEADLINES:
    require_declaration(labels_source, declaration)

conditional_source = (
    ROOT / "formal/QFMT/ConditionalNumericalBridge.lean"
).read_text(encoding="utf-8")
for declaration in CONDITIONAL_AUDITED_HEADLINES:
    require_declaration(conditional_source, declaration)

root_import = (ROOT / "formal/QFMT.lean").read_text(encoding="utf-8")
if "import QFMT.QuantumDoubleLabels" not in root_import:
    fail("formal/QFMT.lean does not import QFMT.QuantumDoubleLabels")
if "import QFMT.ConditionalNumericalBridge" not in root_import:
    fail("formal/QFMT.lean does not import QFMT.ConditionalNumericalBridge")

axiom_audit = (
    ROOT / "formal/QFMT/AxiomAudit.lean"
).read_text(encoding="utf-8")
if "import QFMT.QuantumDoubleLabels" not in axiom_audit:
    fail("axiom audit does not import QFMT.QuantumDoubleLabels")
if "import QFMT.ConditionalNumericalBridge" not in axiom_audit:
    fail("axiom audit does not import QFMT.ConditionalNumericalBridge")
for declaration in AUDITED_HEADLINES + CONDITIONAL_AUDITED_HEADLINES:
    marker = f"#print axioms QFMT.{declaration}"
    if marker not in axiom_audit:
        fail(f"audited headline absent from axiom audit: {declaration}")

recorded_axiom_audit = (
    ROOT / "formal/AXIOM_AUDIT.md"
).read_text(encoding="utf-8")
for declaration in CONDITIONAL_AUDITED_HEADLINES:
    marker = f"'QFMT.{declaration}' depends on axioms:"
    if marker not in recorded_axiom_audit:
        fail(f"conditional headline absent from recorded axiom audit: {declaration}")

reference_path = ROOT / REFERENCE
reference_digest = hashlib.sha256(reference_path.read_bytes()).hexdigest()
if reference_digest != EXPECTED_REFERENCE_SHA256:
    fail(
        "unexpected quantum-double reference SHA-256: "
        f"{reference_digest}"
    )
reference = json.loads(reference_path.read_text(encoding="utf-8"))
if reference.get("schema_version") != 1 or reference.get("modulus") != 2:
    fail("unexpected quantum-double reference schema or primary modulus")
convention = reference.get("convention", {})
if convention.get("label_order") != [
    "electric_character_exponent",
    "magnetic_flux",
]:
    fail("reference table does not use the frozen electric-first label order")
if convention.get("rotation") != "(e,m) -> (m,-e)":
    fail("reference table differs from the frozen signed rotation")
if convention.get("phase_representation") != (
    "integer exponent modulo n"
):
    fail("reference table does not use exact phase exponents")

checker_path = ROOT / "models/quantum_double/enumerate_labels.py"
checker_source = checker_path.read_text(encoding="utf-8")
for marker in (
    "SMALL_MODULI = tuple(range(1, 9))",
    "def exhaustive_modulus_checks(",
    "def check_boundary_cases(",
    "def verify_all_small(",
    "orientation_sensitive_witnesses",
    "--verify-all-small",
):
    if marker not in checker_source:
        fail(f"quantum-double checker is missing marker: {marker}")
for forbidden in ("import cmath", "import numpy", "import scipy"):
    if forbidden in checker_source:
        fail(f"quantum-double checker uses forbidden numerical path: {forbidden}")

checker_result = subprocess.run(
    [
        sys.executable,
        str(checker_path),
        "--verify-all-small",
        "--check",
        str(reference_path),
    ],
    cwd=ROOT,
    text=True,
    capture_output=True,
)
if checker_result.returncode != 0:
    fail(
        "quantum-double exact checker failed:\n"
        + checker_result.stdout
        + checker_result.stderr
    )
for marker in (
    f"n=2 table sha256:{EXPECTED_REFERENCE_SHA256}",
    "8 moduli",
    "204 labels",
    "8772 label pairs",
    "446964 label triples",
    "12 n>2 nonpreservation witnesses",
):
    if marker not in checker_result.stdout:
        fail(f"quantum-double checker output is missing marker: {marker}")

tests_source = (
    ROOT / "models/quantum_double/tests/test_enumerate_labels.py"
).read_text(encoding="utf-8")
for test_name in (
    "test_retained_primary_table_is_canonical",
    "test_zero_and_invalid_moduli_are_rejected",
    "test_modulus_one_is_trivial_but_valid",
    "test_modulus_two_electric_magnetic_boundary",
    "test_modulus_three_detects_inverse_twist_and_monodromy",
    "test_ordered_phase_has_swapped_inverse_law",
    "test_exhaustive_small_model_and_boundaries",
    "test_tampered_reference_table_is_rejected",
):
    if f"def {test_name}(" not in tests_source:
        fail(f"quantum-double test suite is missing: {test_name}")

readme = (
    ROOT / "models/quantum_double/README.md"
).read_text(encoding="utf-8")
for marker in (
    EXPECTED_REFERENCE_SHA256,
    "mutual monodromy",
    "Modulus zero is rejected",
    "Rung 1 therefore remains `RECLASSIFY`",
    "Rung 2 remains locked",
):
    if marker not in readme:
        fail(f"quantum-double README is missing boundary marker: {marker}")

loss_record = (ROOT / "spec/FINITE_SHADOW_LOSS.md").read_text(
    encoding="utf-8"
)
for marker in (
    "no Rung-2 promotion",
    "Scalar modular data is not categorical structure",
    "Separation from the finite Fourier register",
    "`QFMT-CMP-001`",
    "Rung 1 remains `RECLASSIFY`, Rung 2 remains locked",
):
    if marker not in loss_record:
        fail(f"finite-shadow loss record is missing marker: {marker}")

makefile = (ROOT / "Makefile").read_text(encoding="utf-8")
for marker in (
    "quantum-double-label-prepass:",
    "lake env lean QFMT/QuantumDoubleLabels.lean",
    "lake build QFMT.QuantumDoubleLabels",
    "models/quantum_double/enumerate_labels.py --verify-all-small",
    "python -m pytest models/quantum_double/tests",
    "python scripts/validate_quantum_double_prepass.py",
):
    if marker not in makefile:
        fail(f"Makefile prepass target is missing marker: {marker}")

gate = (ROOT / GATE).read_text(encoding="utf-8")
for marker in (
    f"Decision: {EXPECTED_DECISION}",
    "Automated structural result: **PASS**",
    EXPECTED_REFERENCE_SHA256,
    "conditional numerical bridge",
    "finite label algebra",
    "not a braided tensor autoequivalence",
    "not a topological wall",
):
    if marker not in gate:
        fail(f"quantum-double prepass gate is missing marker: {marker}")

digest = audited_content_digest()
if args.allow_pending:
    print(
        "PASS: quantum-double label prepass structure; "
        f"reviewed content digest sha256:{digest}"
    )
else:
    match = GATE_DIGEST.search(gate)
    if not match:
        fail("quantum-double prepass gate does not record a content digest")
    if match.group(1) != digest:
        fail(
            "quantum-double prepass content changed after review: "
            f"expected {match.group(1)}, found {digest}"
        )

print(
    "PASS: exact quantum-double label prepass; "
    "Rung 1 remains RECLASSIFY and Rung 2 remains locked"
)
