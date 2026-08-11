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
TOPOLOGICAL_GATE = Path("reviews/topological-charge-gluing-gate.md")
FINITE_SPECTRAL_GATE = Path("reviews/finite-spectral-branch-gate.md")
SELECTED_CM_ARITHMETIC_GATE = Path("reviews/selected-cm-arithmetic-gate.md")
RELEASE_GATE_RECORDS = {
    GATE,
    Path("reviews/quantum-double-label-prepass-gate.md"),
    TOPOLOGICAL_GATE,
    FINITE_SPECTRAL_GATE,
    SELECTED_CM_ARITHMETIC_GATE,
}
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
EXPECTED_CMCM_REV = "7fd53c60217c271436168e42e56bfb594efc0064"
HISTORICAL_CORRIDOR_CMCM_REV = "e370a0192454341e89fda716e1e503fd530f4a68"

REQUIRED = [
    "formal/QFMT/EllipticGeometry.lean",
    "formal/QFMT/EllipticCharge.lean",
    "formal/QFMT/ConditionalNumericalBridge.lean",
    "formal/QFMT/EllipticFiniteDescent.lean",
    "formal/QFMT/EllipticKernelNumerics.lean",
    "formal/QFMT/EllipticChargeExamples.lean",
    "formal/QFMT/PoincareCohomology.lean",
    "formal/QFMT/QuantumTorus.lean",
    "formal/QFMT/FiniteFourier.lean",
    "formal/QFMT/FiniteFourierUnitary.lean",
    "formal/QFMT/FiniteWeylSewing.lean",
    "formal/QFMT/FiniteWeylQuantization.lean",
    "formal/QFMT/FiniteWeylBasis.lean",
    "formal/QFMT/FiniteFourierEigenstates.lean",
    "formal/QFMT/FiniteConvolutionSpectrum.lean",
    "formal/QFMT/FiniteConvolutionSewing.lean",
    "formal/QFMT/QuantumDoubleLabels.lean",
    "formal/QFMT/FiniteFrobeniusShadow.lean",
    "formal/QFMT/TopologicalChargeGluing.lean",
    "formal/QFMT/SelectedCMArithmetic.lean",
    "formal/AXIOM_AUDIT.md",
    "models/elliptic/reference.py",
    "models/elliptic/reference_vectors.json",
    "models/elliptic/tests/test_reference.py",
    "models/elliptic/CHECKS.md",
    "models/quantum_double/README.md",
    "models/quantum_double/enumerate_labels.py",
    "models/quantum_double/reference_tables/quantum_double_n2.json",
    "models/quantum_double/tests/test_enumerate_labels.py",
    "models/selected_cm_arithmetic/SOURCE.md",
    "models/selected_cm_arithmetic/check_local_data.py",
    "models/selected_cm_arithmetic/local_data.json",
    "models/selected_cm_arithmetic/lmfdb_provenance.json",
    "models/selected_cm_arithmetic/tests/test_local_data.py",
    "spec/RUNG1_GEOMETRY_AUDIT.md",
    "spec/FINITE_SHADOW_LOSS.md",
    "spec/STRING_T_DUALITY_BRANCH.md",
    "spec/STRING_T_DUALITY_TYPE_DIAGRAM.md",
    "spec/CATEGORIFIED_LANGLANDS_HORIZON.md",
    "spec/FINITE_SPECTRAL_HILBERT_POLYA_BRANCH.md",
    "spec/CLAIM_LEDGER.md",
    "reviews/abelian-qfm-corridor-gate.md",
    "reviews/finite-unitary-qft-gate.md",
    "reviews/quantum-double-label-prepass-gate.md",
    "reviews/topological-charge-gluing-gate.md",
    "reviews/finite-spectral-branch-gate.md",
    "reviews/selected-cm-arithmetic-gate.md",
    "reviews/rung-1-gate.md",
    "scripts/validate_quantum_double_prepass.py",
    "scripts/validate_selected_cm_arithmetic.py",
]

CONDITIONAL_BRIDGE_HEADLINES = [
    "inducedRankDegreeAction_eq_numericalPoincare_of_basis",
    "conditional_numericalPoincare_triangle",
    "conditional_finitePoincare_triangle",
]

TOPOLOGICAL_GLUE_HEADLINES = [
    "cmcmTopologicalGluingRegularity",
    "finiteChargeFieldGluingEquiv",
    "finiteChargeFieldGluingEquiv_poincare",
    "numericalPoincareTopHom_reduceCharge",
    "finiteChargeFieldGluingEquiv_reduce_poincare",
]

FINITE_SPECTRAL_HEADLINES = [
    "finiteFourierCharacterState_translation_eigenstate",
    "unitaryFourier_diagonalizes_cyclicConvolution",
    "cyclicConvolutionOperator_hasEigenvector",
    "cyclicConvolutionOperator_isSelfAdjoint",
    "cyclicConvolution_spectralDeterminant",
    "cyclicConvolution_trace_formula",
]

FINITE_SEWING_HEADLINES = [
    "finiteHilbertWeyl_comp",
    "cyclicConvolution_assoc",
    "cyclicDeltaKernel_convolution",
    "cyclicConvolution_deltaKernel",
    "cyclicConvolutionOperator_convolution",
    "cyclicConvolutionOperator_delta",
    "cyclicFourierSymbol_convolution",
    "cyclicConvolution_trace_composition_return",
    "cyclicConvolution_trace_composition_spectral",
]

FINITE_WEYL_QUANTIZATION_HEADLINES = [
    "finiteHilbertWeylLinear_comp",
    "finiteWeylQuantization_delta",
    "finiteWeylQuantization_twistedConvolution",
]

FINITE_WEYL_BASIS_HEADLINES = [
    "finiteWeylQuantization_matrixEntry",
    "finiteWeylQuantization_coefficientRecovery",
    "finiteWeylQuantization_injective",
    "finiteWeylQuantization_finrank_eq",
    "finiteWeylQuantization_surjective",
    "finiteWeylQuantizationEquiv",
    "finiteWeylBasis",
    "finiteWeylBasis_apply",
    "finiteWeylTwistedConvolution_assoc",
    "finiteHilbertWeylLinear_zero_zero",
    "finiteWeylTwistedConvolution_delta_zero_left",
    "finiteWeylTwistedConvolution_delta_zero_right",
]

SELECTED_CM_ARITHMETIC_HEADLINES = [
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
    *CONDITIONAL_BRIDGE_HEADLINES,
    "reduceCharge_numericalPoincareInverse",
    "reduceCharge_symplecticForm",
    "numericalPoincareInverseMatrix_eq_neg",
    "numericalPoincareMatrix_mul_inverse",
    "numericalPoincareMatrix_fourth",
    "numericalPoincareMatrix_preserves_pairing",
    "PoincareCohomology.transform_one",
    "PoincareCohomology.transform_omega",
    "PoincareCohomology.transform_sourceEvenClass",
    "PoincareCohomology.transform_eq_numericalPoincareMatrix",
    "QuantumTorus.U_mul_V",
    "QuantumTorus.quantumFourier_monomial",
    "QuantumTorus.quantumFourier_fourth",
    "finiteFourier_weyl_intertwining",
    "finiteFourier_conj_U",
    "finiteFourier_conj_V",
    "modTwo_fourier_conj_U",
    "modThree_fourier_conj_U",
    "oddPhaseCoefficient_spec",
    "even_no_phaseCoefficient",
    "normalizedFiniteFourierMatrix_conjTranspose_mul",
    "normalizedFiniteFourierMatrix_mem_unitaryGroup",
    "unitaryFiniteFourier_norm",
    "unitaryFiniteFourier_inner",
    "unitaryFiniteFourier_conj_weyl",
    *FINITE_SPECTRAL_HEADLINES,
    *FINITE_SEWING_HEADLINES,
    *FINITE_WEYL_QUANTIZATION_HEADLINES,
    *FINITE_WEYL_BASIS_HEADLINES,
    *SELECTED_CM_ARITHMETIC_HEADLINES,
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
    "reduceLattice_quantumFourierRotate",
    "finitePoincare_relabel_basis",
    "finiteFrobeniusShadow_Z_genus_eq_smul_id",
    "finiteFrobeniusShadow_two_Z_genus",
    "finiteFrobeniusShadow_three_Z_genus",
    *TOPOLOGICAL_GLUE_HEADLINES,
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
if cmcm_package.get("url") != "https://github.com/seanm27lol/Liquid-TQFT-CMCM-cont.":
    fail(f"unexpected CMCM repository URL: {cmcm_package.get('url')!r}")

lakefile = (ROOT / "formal/lakefile.toml").read_text(encoding="utf-8")
for marker in (
    'name = "RibbonLean"',
    'git = "https://github.com/seanm27lol/Liquid-TQFT-CMCM-cont."',
    f'rev = "{EXPECTED_CMCM_REV}"',
):
    if marker not in lakefile:
        fail(f"formal/lakefile.toml is missing CMCM pin marker: {marker}")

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
    source_name = declaration.rsplit(".", 1)[-1]
    if not re.search(
        rf"^(?:noncomputable\s+)?(?:def|theorem|abbrev|instance)\s+"
        rf"{re.escape(source_name)}\b",
        formal_source,
        re.MULTILINE,
    ):
        fail(f"missing headline declaration: {declaration}")
    if f"#print axioms QFMT.{declaration}" not in axiom_audit:
        fail(f"headline declaration absent from axiom audit: {declaration}")

recorded_axiom_audit = (ROOT / "formal/AXIOM_AUDIT.md").read_text(
    encoding="utf-8"
)
for declaration in (
    CONDITIONAL_BRIDGE_HEADLINES
    + TOPOLOGICAL_GLUE_HEADLINES
    + FINITE_SPECTRAL_HEADLINES
    + FINITE_SEWING_HEADLINES
    + FINITE_WEYL_QUANTIZATION_HEADLINES
    + FINITE_WEYL_BASIS_HEADLINES
    + SELECTED_CM_ARITHMETIC_HEADLINES
):
    marker = f"'QFMT.{declaration}' depends on axioms:"
    if marker not in recorded_axiom_audit:
        fail(f"conditional headline absent from recorded axiom audit: {declaration}")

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
    "QFMT-COHFM-001": "Lean-verified",
    "QFMT-QTORUS-ALG-001": "Lean-verified",
    "QFMT-FINDFT-001": "Lean-verified",
    "QFMT-FINQFT-001": "Lean-verified",
    "QFMT-FINSEW-001": "Lean-verified",
    "QFMT-WEYLCOCYCLE-001": "Lean-verified",
    "QFMT-WEYLQUANT-001": "Lean-verified",
    "QFMT-WEYLBASIS-001": "Lean-verified",
    "QFMT-CMARITH-001": "Lean-verified",
    "QFMT-CMCMFIN-001": "Lean-verified",
    "QFMT-NUMBRIDGE-001": "Lean-verified",
    "QFMT-CMCMGLUE-001": "Lean-verified",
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

for path, markers in {
    "README.md": (
        "Abelian QFM Corridor",
        "Fully Realized Selected-Case QFMT",
        "Rung 2 remains locked",
    ),
    "RUNGS.md": (
        "Five-certificate release vocabulary",
        "Mathematical/geometric certificate",
        "Quantum algebraic certificate",
        "Operational certificate",
        "Topological certificate",
        "Comparison certificate",
    ),
}.items():
    source = (ROOT / path).read_text(encoding="utf-8")
    for marker in markers:
        if marker not in source:
            fail(f"{path} is missing corridor boundary marker: {marker}")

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

corridor_gate = (ROOT / "reviews/abelian-qfm-corridor-gate.md").read_text(
    encoding="utf-8"
)
for marker in (
    "Release decision: **ACCEPTED AS A NARROW ALGEBRAIC PREVIEW**",
    "Rung-1 decision: **RECLASSIFY (UNCHANGED)**",
    "Rung-2 status: **LOCKED**",
    HISTORICAL_CORRIDOR_CMCM_REV,
    "QFMT-COHFM-001",
    "QFMT-QTORUS-ALG-001",
    "QFMT-FINDFT-001",
    "QFMT-FINQFT-001",
    "QFMT-CMCMFIN-001",
    "QFMT-NUMBRIDGE-001",
    "No `sorryAx` or custom project axiom",
):
    if marker not in corridor_gate:
        fail(f"corridor gate is missing boundary marker: {marker}")

unitary_gate = (ROOT / "reviews/finite-unitary-qft-gate.md").read_text(
    encoding="utf-8"
)
for marker in (
    "Release decision: **ACCEPTED AS A NARROW FINITE-REGISTER OPERATIONAL CERTIFICATE**",
    "QFMT-FINQFT-001",
    "Rung-1 decision: **RECLASSIFY (UNCHANGED)**",
    "Rung-2 status: **LOCKED**",
    "does not upgrade `QFMT-REAL-001`",
    "No `sorryAx` or custom project axiom",
):
    if marker not in unitary_gate:
        fail(f"finite-unitary gate is missing boundary marker: {marker}")

quantum_double_gate = (
    ROOT / "reviews/quantum-double-label-prepass-gate.md"
).read_text(encoding="utf-8")
for marker in (
    "Decision: ACCEPTED AS A PARALLEL ALGEBRAIC PREPASS; "
    "RUNG 1 RECLASSIFY UNCHANGED; RUNG 2 LOCKED",
    "finite label algebra",
    "not a braided tensor autoequivalence",
    "not a topological wall",
    "a152f9c082515886a5c684ed7905d4c0b154f075f2f55a6bca933bf87a684372",
):
    if marker not in quantum_double_gate:
        fail(f"quantum-double prepass gate is missing boundary marker: {marker}")

topological_gate = (ROOT / TOPOLOGICAL_GATE).read_text(encoding="utf-8")
for marker in (
    "Decision: **ACCEPTED AS A NARROW TOPOLOGICAL SEWING PRECURSOR**",
    "Rung-1 decision: **RECLASSIFY (UNCHANGED)**",
    "Rung-2 status: **LOCKED**",
    EXPECTED_CMCM_REV,
    "QFMT-CMCMGLUE-001",
    "not smooth cobordism composition",
    "No `sorryAx` or custom project axiom",
):
    if marker not in topological_gate:
        fail(f"topological charge-gluing gate is missing boundary marker: {marker}")

finite_spectral_gate = (ROOT / FINITE_SPECTRAL_GATE).read_text(encoding="utf-8")
for marker in (
    "Decision: **ACCEPTED AS A FINITE SPECTRAL PRECURSOR**",
    "Rung-1 decision: **RECLASSIFY (UNCHANGED)**",
    "Rung-2 status: **LOCKED**",
    "QFMT-FINEIG-001",
    "QFMT-FINSPEC-001",
    "QFMT-FINTRACE-001",
    "QFMT-FINSEW-001",
    "QFMT-WEYLCOCYCLE-001",
    "QFMT-WEYLQUANT-001",
    "QFMT-WEYLBASIS-001",
    "finite complex-linear Weyl basis",
    "not a bundled algebra equivalence",
    "n-dimensional cyclic state",
    "n^2-element finite-charge label space",
    "not a geometric excision theorem",
    "Hilbert--Pólya",
    "No `sorryAx` or custom project axiom",
):
    if marker not in finite_spectral_gate:
        fail(f"finite spectral gate is missing boundary marker: {marker}")

selected_cm_arithmetic_gate = (
    ROOT / SELECTED_CM_ARITHMETIC_GATE
).read_text(encoding="utf-8")
for marker in (
    "Decision: **ACCEPTED AS AN INDEPENDENTLY ARITHMETIC LOCAL PILOT**",
    "Rung-1 decision: **RECLASSIFY (UNCHANGED)**",
    "Rung-2 status: **LOCKED**",
    "QFMT-CMARITH-001",
    "8428a3ba2137369940e063d789ca98447a75d5f7e66509836fc6f9259fe351bc",
    "d72ecbd44cafcb4fe0a023fb9c764a882a4353c3c52305030242959ff2dfd9b1",
    "not a cohomological Frobenius or Hecke operator",
    "not a global Euler product",
    "Hilbert--Pólya",
    "No `sorryAx` or custom project axiom",
):
    if marker not in selected_cm_arithmetic_gate:
        fail(f"selected-CM arithmetic gate is missing boundary marker: {marker}")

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
    topological_match = GATE_DIGEST.search(topological_gate)
    if not topological_match:
        fail("topological charge-gluing gate does not record a reviewed content digest")
    if topological_match.group(1) != digest:
        fail(
            "topological charge-gluing content changed after review: "
            f"expected {topological_match.group(1)}, found {digest}"
        )
    finite_spectral_match = GATE_DIGEST.search(finite_spectral_gate)
    if not finite_spectral_match:
        fail("finite spectral gate does not record a reviewed content digest")
    if finite_spectral_match.group(1) != digest:
        fail(
            "finite spectral content changed after review: "
            f"expected {finite_spectral_match.group(1)}, found {digest}"
        )
    selected_cm_match = GATE_DIGEST.search(selected_cm_arithmetic_gate)
    if not selected_cm_match:
        fail("selected-CM arithmetic gate does not record a reviewed content digest")
    if selected_cm_match.group(1) != digest:
        fail(
            "selected-CM arithmetic content changed after review: "
            f"expected {selected_cm_match.group(1)}, found {digest}"
        )

print("PASS: QFMT Rung-1 algebraic-release structure and evidence boundaries")
