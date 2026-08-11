#!/usr/bin/env python3
"""Deterministic structural audit for the QFMT rung-zero checkpoint."""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path
from urllib.parse import unquote


ROOT = Path(__file__).resolve().parents[1]

REQUIRED = [
    "AGENTS.md",
    "LANGLANDS_AND_IUT_BRIDGES.md",
    "README.md",
    "QFMT-SPEC.md",
    "QFMT_Project_Plan.tex",
    "QFMT_Project_Plan.pdf",
    "RUNGS.md",
    "TOOLCHAIN.md",
    "Makefile",
    ".github/workflows/rung-zero.yml",
    "spec/CLAIM_LEDGER.md",
    "spec/GLOSSARY.md",
    "spec/TYPE_DIAGRAM.md",
    "spec/STRING_T_DUALITY_BRANCH.md",
    "spec/STRING_T_DUALITY_TYPE_DIAGRAM.md",
    "spec/CATEGORIFIED_LANGLANDS_HORIZON.md",
    "spec/THEOREM_DEPENDENCIES.md",
    "spec/SOURCES.md",
    "spec/REVIEW_PROTOCOL.md",
    "formal/lean-toolchain",
    "formal/lakefile.toml",
    "formal/lake-manifest.json",
    "formal/QFMT/Specification.lean",
    "formal/QFMT/AxiomAudit.lean",
    ".python-version",
    "pyproject.toml",
    "uv.lock",
]

EVIDENCE_LABELS = {
    "Lean-verified",
    "Verified computation",
    "Experimental",
    "Conjecture",
    "Speculation",
}

REQUIRED_SPEC_CLAIM_IDS = {
    "QFMT-GEO-001",
    "QFMT-NUM-001",
    "QFMT-FM-001",
    "QFMT-MAT-001",
    "QFMT-FM-002",
    "QFMT-COHFM-001",
    "QFMT-FIN-001",
    "QFMT-SCAFFOLD-001",
    "QFMT-TOOL-001",
    "QFMT-ODD-001",
    "QFMT-ODDSEM-001",
    "QFMT-ANY-001",
    "QFMT-CMP-001",
    "QFMT-LAB-001",
    "QFMT-REAL-001",
    "QFMT-DEFECT-001",
    "QFMT-STDEF-001",
    "QFMT-RRFM-001",
    "QFMT-CMCMDEF-001",
    "QFMT-QTORUS-001",
    "QFMT-CATDEC-001",
    "QFMT-COMP-001",
    "QFMT-EXP-001",
    "QFMT-COND-001",
    "QFMT-DBRANE-001",
    "QFMT-LANG-001",
    "QFMT-IUT-001",
}

REQUIRED_LEDGER_CLAIM_IDS = REQUIRED_SPEC_CLAIM_IDS | {
    "QFMT-GEOMODEL-001",
    "QFMT-FINCALC-001",
    "QFMT-CHECK-001",
    "QFMT-QTORUS-ALG-001",
    "QFMT-FINDFT-001",
    "QFMT-FINQFT-001",
    "QFMT-CMCMFIN-001",
    "QFMT-NUMBRIDGE-001",
    "QFMT-CMARITH-001",
}

EXPECTED_MATHLIB_REV = "8f9d9cff6bd728b17a24e163c9402775d9e6a365"
EXPECTED_UV_LOCK_SHA256 = "d8de250f773970b2dd8ceb9e727a21abb40b8d92e69e148e7862795b1d1a1153"
EXPECTED_PLAN_PDF_SHA256 = "c5ae1a826da4249b3820318931db49b849417f36d80894daae73ccad19dc3937"
EXPECTED_SOURCE_DATE_EPOCH = "1784937600"

FORBIDDEN_LEAN = re.compile(
    r"\b(?:sorry|admit|sorryAx|native_decide|unsafe)\b|^\s*axiom\b",
    re.MULTILINE,
)
PROJECT_LEAN_FILES = [
    ROOT / "formal/QFMT.lean",
    *sorted((ROOT / "formal/QFMT").rglob("*.lean")),
]
MARKDOWN_LINK = re.compile(r"\[[^\]]+\]\(([^)]+)\)")
GATE_PATH = Path("reviews/rung-0-gate.md")
GATE_DIGEST = re.compile(r"Reviewed content digest: `sha256:([0-9a-f]{64})`")


def fail(message: str) -> None:
    print(f"FAIL: {message}", file=sys.stderr)
    raise SystemExit(1)


def audited_content_digest() -> str:
    """Hash every repository file except the self-referential gate record."""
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
        if raw and Path(raw.decode()) != GATE_PATH
    )
    digest = hashlib.sha256()
    for relative_path in paths:
        path = ROOT / relative_path
        if not path.is_file():
            continue
        digest.update(relative_path.as_posix().encode())
        digest.update(b"\0")
        digest.update(hashlib.sha256(path.read_bytes()).digest())
    return digest.hexdigest()


parser = argparse.ArgumentParser()
parser.add_argument(
    "--allow-pending",
    action="store_true",
    help="run the complete pre-gate audit without requiring a PASS record",
)
args = parser.parse_args()


missing = [path for path in REQUIRED if not (ROOT / path).is_file()]
if missing:
    fail("missing rung-zero artifacts: " + ", ".join(missing))

toolchain = (ROOT / "formal/lean-toolchain").read_text().strip()
if toolchain != "leanprover/lean4:v4.28.0":
    fail(f"unexpected Lean toolchain pin: {toolchain!r}")

lakefile = (ROOT / "formal/lakefile.toml").read_text()
if 'rev = "v4.28.0"' not in lakefile:
    fail("Mathlib is not pinned to v4.28.0")

manifest = json.loads((ROOT / "formal/lake-manifest.json").read_text())
mathlib_revisions = {
    package.get("rev")
    for package in manifest["packages"]
    if package.get("name") == "mathlib"
}
if mathlib_revisions != {EXPECTED_MATHLIB_REV}:
    fail(f"unexpected resolved Mathlib revision: {sorted(mathlib_revisions)}")

python_pin = (ROOT / ".python-version").read_text().strip()
if python_pin != "3.12.12":
    fail(f"unexpected Python pin: {python_pin!r}")

pyproject = (ROOT / "pyproject.toml").read_text()
for pin in (
    'requires-python = "==3.12.12"',
    '"pyzx==0.10.4"',
    '"qiskit==2.5.1"',
    '"qiskit-aer==0.17.2"',
):
    if pin not in pyproject:
        fail(f"missing Python dependency pin: {pin}")

uv_lock_digest = hashlib.sha256((ROOT / "uv.lock").read_bytes()).hexdigest()
if uv_lock_digest != EXPECTED_UV_LOCK_SHA256:
    fail(f"unexpected uv.lock digest: {uv_lock_digest}")

pdf_digest = hashlib.sha256((ROOT / "QFMT_Project_Plan.pdf").read_bytes()).hexdigest()
if pdf_digest != EXPECTED_PLAN_PDF_SHA256:
    fail(f"unexpected plan PDF digest: {pdf_digest}")

makefile = (ROOT / "Makefile").read_text()
workflow = (ROOT / ".github/workflows/rung-zero.yml").read_text()
for source, source_name in ((makefile, "Makefile"), (workflow, "rung-zero workflow")):
    if EXPECTED_SOURCE_DATE_EPOCH not in source:
        fail(f"{source_name} is missing the fixed PDF source epoch")
for action_pin in (
    "actions/checkout@11d5960a326750d5838078e36cf38b85af677262",
    "astral-sh/setup-uv@d0cc045d04ccac9d8b7881df0226f9e82c39688e",
    "actions/cache@0057852bfaa89a56745cba8c7296529d2fc39830",
):
    if action_pin not in workflow:
        fail(f"rung-zero workflow is missing immutable action pin: {action_pin}")

spec = (ROOT / "QFMT-SPEC.md").read_text()
compact_spec = re.sub(r"\s+", "", spec)
for marker in (
    r"E:\quady^2z=x^3-xz^2",
    r"O=[0:1:0]",
    r"S_{\mathrm{FM}}:=\begin{pmatrix}0&1\\-1&0\end{pmatrix}",
    r"G:=\mathbbZ/2\mathbbZ",
    r"A_2:=\widehatG\timesG",
):
    if marker not in compact_spec:
        fail(f"QFMT-SPEC.md is missing frozen benchmark marker: {marker}")

for policy_path in (
    "AGENTS.md",
    "QFMT-SPEC.md",
    "RUNGS.md",
    "spec/GLOSSARY.md",
    "QFMT_Project_Plan.tex",
):
    normalized_policy = re.sub(r"\s+", " ", (ROOT / policy_path).read_text())
    if "precise mathematical or operational target" not in normalized_policy:
        fail(
            f"{policy_path} does not preserve the frozen Conjecture definition"
        )

rungs = (ROOT / "RUNGS.md").read_text()
plan = (ROOT / "QFMT_Project_Plan.tex").read_text()
for stale_status_phrase in (
    "physical realization remains conjectural",
    "Physical interpretations remain conjectural",
    "**Conjecture:** existence of a physical topological wall",
    "marking unconstructed arrows as conjectural",
    "**Conjecture/speculation targets:** record exact future theorem signatures",
    "**Conjecture:** general classification statements not yet proved.",
):
    if stale_status_phrase in rungs or stale_status_phrase in plan:
        fail(
            "untyped physical interpretation was promoted from Speculation: "
            + stale_status_phrase
        )
if "**Speculation:** existence of a physical topological wall" not in rungs:
    fail("Rung 2 must retain speculative status for the unconstructed physical wall")
if "speculative, unconstructed physical realization" not in re.sub(
    r"\s+", " ", plan
):
    fail("the project plan must retain speculative status for physical realization")

type_diagram = (ROOT / "spec/TYPE_DIAGRAM.md").read_text()
for type_marker in (
    "QFMT-REAL-001: Speculation",
    "QFMT-DEFECT-001: Speculation",
    "registered physical-device/system execution",
):
    if type_marker not in type_diagram:
        fail(f"type diagram is missing frozen scope marker: {type_marker}")
if "anyon wall or logical process" in type_diagram:
    fail("type diagram conflates categorical wall and operational process")

string_branch = (ROOT / "spec/STRING_T_DUALITY_BRANCH.md").read_text()
string_type_diagram = (
    ROOT / "spec/STRING_T_DUALITY_TYPE_DIAGRAM.md"
).read_text()
for branch_marker in (
    "QFMT-COHFM-001",
    "QFMT-STDEF-001",
    "QFMT-RRFM-001",
    "QFMT-CMCMDEF-001",
    "do not complete Rung 1, unlock Rung 2",
):
    if branch_marker not in string_branch:
        fail(f"string-theory branch is missing evidence-boundary marker: {branch_marker}")
for type_marker in (
    "QFMT-COHFM-001: Lean-verified invariant model",
    "QFMT-STDEF-001: Speculation",
    "QFMT-RRFM-001: Speculation",
    "QFMT-CMCMDEF-001: Speculation",
    "separate finite branch",
):
    if type_marker not in string_type_diagram:
        fail(f"string-theory type diagram is missing scope marker: {type_marker}")

langlands_horizon = (
    ROOT / "spec/CATEGORIFIED_LANGLANDS_HORIZON.md"
).read_text()
for horizon_marker in (
    "QFMT-QTORUS-ALG-001",
    "QFMT-FINDFT-001",
    "QFMT-CMCMFIN-001",
    "QFMT-QTORUS-001",
    "QFMT-CATDEC-001",
    "Fully Realized Selected-Case QFMT",
    "It is not the ordinary",
    "conventional finite-group/cocycle",
    "quantum-computing circuit or a finite",
    "toCob2SymmetricFunctor",
    "codimension/hom-category",
    "Z_1",
    "raw higher",
):
    if horizon_marker not in langlands_horizon:
        fail(
            "categorified-Langlands horizon is missing type/evidence marker: "
            + horizon_marker
        )

bridges = (ROOT / "LANGLANDS_AND_IUT_BRIDGES.md").read_text()
if "does not yet contain a Lean package" in bridges:
    fail("Langlands/IUT note has stale Rung 0 Lean-package status")
for bridge_status_marker in (
    "Rung-1 algebraic release",
    "does not contain a formal Fourier--Mukai kernel",
):
    if bridge_status_marker not in bridges:
        fail(
            "Langlands/IUT note must preserve the current formal boundary: "
            + bridge_status_marker
        )

toolchain_doc = (ROOT / "TOOLCHAIN.md").read_text()
normalized_toolchain_doc = re.sub(r"\s+", " ", toolchain_doc)
if "at QFMT commit" in normalized_toolchain_doc:
    fail("toolchain audit misidentifies the parent commit as the reviewed corpus")
for provenance_marker in (
    "working tree based on parent commit",
    "authoritative reviewed corpus",
    "content digest in `reviews/rung-0-gate.md`",
):
    if provenance_marker not in normalized_toolchain_doc:
        fail(f"toolchain audit is missing provenance marker: {provenance_marker}")

ledger = (ROOT / "spec/CLAIM_LEDGER.md").read_text()
for label in EVIDENCE_LABELS:
    if f"- **{label}**" not in ledger:
        fail(f"claim ledger status policy is missing {label}")

missing_spec_claim_ids = sorted(
    claim_id
    for claim_id in REQUIRED_SPEC_CLAIM_IDS
    if claim_id not in spec
)
if missing_spec_claim_ids:
    fail(
        "specification is missing frozen claim IDs: "
        + ", ".join(missing_spec_claim_ids)
    )

missing_ledger_claim_ids = sorted(
    claim_id
    for claim_id in REQUIRED_LEDGER_CLAIM_IDS
    if claim_id not in ledger
)
if missing_ledger_claim_ids:
    fail(
        "claim ledger is missing required claim IDs: "
        + ", ".join(missing_ledger_claim_ids)
    )

ledger_rows = [
    line
    for line in ledger.splitlines()
    if re.match(r"^\| `QFMT-[A-Z]+(?:-[A-Z]+)*-\d{3}` \|", line)
]
ledger_ids = [
    re.search(r"`(QFMT-[A-Z]+(?:-[A-Z]+)*-\d{3})`", row).group(1)
    for row in ledger_rows
]
if len(ledger_ids) != len(set(ledger_ids)):
    fail("claim ledger contains a duplicate stable claim ID")
for row, claim_id in zip(ledger_rows, ledger_ids, strict=True):
    row_labels = [label for label in EVIDENCE_LABELS if f"**{label}**" in row]
    if len(row_labels) != 1:
        fail(f"{claim_id} must have exactly one evidence label in its ledger row")
status_by_id = {
    claim_id: next(label for label in EVIDENCE_LABELS if f"**{label}**" in row)
    for row, claim_id in zip(ledger_rows, ledger_ids, strict=True)
}
if status_by_id.get("QFMT-SCAFFOLD-001") != "Lean-verified":
    fail("QFMT-SCAFFOLD-001 must retain its narrow Lean-verified status")
if status_by_id.get("QFMT-TOOL-001") != "Verified computation":
    fail("QFMT-TOOL-001 must record the deterministic reproducibility audit")
for lean_verified_id in (
    "QFMT-GEOMODEL-001",
    "QFMT-MAT-001",
    "QFMT-FINCALC-001",
    "QFMT-COHFM-001",
    "QFMT-QTORUS-ALG-001",
    "QFMT-FINDFT-001",
    "QFMT-FINQFT-001",
    "QFMT-CMCMFIN-001",
):
    if status_by_id.get(lean_verified_id) != "Lean-verified":
        fail(f"{lean_verified_id} must have Lean-verified status in ledger v0.6")
if status_by_id.get("QFMT-CHECK-001") != "Verified computation":
    fail("QFMT-CHECK-001 must retain its Verified computation status")
for speculative_id in (
    "QFMT-ODDSEM-001",
    "QFMT-REAL-001",
    "QFMT-DEFECT-001",
    "QFMT-STDEF-001",
    "QFMT-RRFM-001",
    "QFMT-CMCMDEF-001",
    "QFMT-QTORUS-001",
    "QFMT-CATDEC-001",
    "QFMT-COMP-001",
    "QFMT-EXP-001",
):
    if status_by_id.get(speculative_id) != "Speculation":
        fail(f"{speculative_id} must remain Speculation at the rung-zero gate")

for lean_file in PROJECT_LEAN_FILES:
    text = lean_file.read_text()
    match = FORBIDDEN_LEAN.search(text)
    if match:
        line = text.count("\n", 0, match.start()) + 1
        fail(f"forbidden Lean token in {lean_file.relative_to(ROOT)}:{line}")

for markdown_file in (
    ROOT / "LANGLANDS_AND_IUT_BRIDGES.md",
    ROOT / "README.md",
    ROOT / "QFMT-SPEC.md",
    ROOT / "RUNGS.md",
    *sorted((ROOT / "spec").glob("*.md")),
):
    text = markdown_file.read_text()
    for raw_target in MARKDOWN_LINK.findall(text):
        target = raw_target.strip("<>").split("#", maxsplit=1)[0]
        if (
            not target
            or target.startswith("\\")
            or re.match(r"^[a-z][a-z0-9+.-]*:", target, re.IGNORECASE)
        ):
            continue
        if "/" not in target and not re.search(r"\.[A-Za-z0-9]{1,8}$", target):
            continue
        linked_path = (markdown_file.parent / unquote(target)).resolve()
        if not linked_path.exists():
            fail(
                "broken repository-relative link in "
                f"{markdown_file.relative_to(ROOT)}: {raw_target}"
            )

content_digest = audited_content_digest()
gate_path = ROOT / GATE_PATH
if args.allow_pending:
    print(f"PASS: pre-gate artifact audit; reviewed content digest sha256:{content_digest}")
elif not gate_path.is_file():
    fail("missing reviews/rung-0-gate.md; run --allow-pending before recording the gate")
else:
    gate = gate_path.read_text()
    if "Decision: **PASS**" not in gate:
        fail("reviews/rung-0-gate.md does not record Decision: **PASS**")
    for gate_marker in (
        "Automated structural result: **PASS**",
        "Independent review decision: **PASS**",
        "Review date:",
        "Independent internal semantic reviewer:",
        "External domain sign-off: **not performed**",
    ):
        if gate_marker not in gate:
            fail(f"rung-zero gate is missing review field: {gate_marker}")
    digest_match = GATE_DIGEST.search(gate)
    if not digest_match:
        fail("rung-zero gate does not record its reviewed content digest")
    if digest_match.group(1) != content_digest:
        fail(
            "rung-zero files changed after review: expected "
            f"{digest_match.group(1)}, found {content_digest}"
        )

print("PASS: QFMT rung-zero structure, pins, evidence ledger, and Lean source audit")
