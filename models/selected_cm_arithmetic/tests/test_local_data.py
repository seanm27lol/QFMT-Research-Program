import json
from pathlib import Path

import pytest

from models.selected_cm_arithmetic.check_local_data import (
    DEFAULT_DATA,
    affine_point_count,
    check_document,
)


def test_retained_local_data_recomputes_offline() -> None:
    result = check_document()
    assert result["records"] == 14
    assert len(result["sha256"]) == 64


def test_known_small_counts_are_equation_derived() -> None:
    assert affine_point_count(3) + 1 == 4
    assert affine_point_count(5) + 1 == 8
    assert affine_point_count(13) + 1 == 8


def test_tampered_point_count_is_rejected(tmp_path: Path) -> None:
    document = json.loads(DEFAULT_DATA.read_text(encoding="utf-8"))
    document["good_local_data"][0]["trace"] = 99
    tampered = tmp_path / "tampered.json"
    tampered.write_text(json.dumps(document), encoding="utf-8")
    with pytest.raises(AssertionError):
        check_document(tampered)


def test_fitted_spectrum_key_is_rejected(tmp_path: Path) -> None:
    document = json.loads(DEFAULT_DATA.read_text(encoding="utf-8"))
    document["target_eigenvalues"] = [1, 2, 3]
    tampered = tmp_path / "fitted.json"
    tampered.write_text(json.dumps(document), encoding="utf-8")
    with pytest.raises(AssertionError, match="forbidden fitted-spectrum key"):
        check_document(tampered)


def test_unexpected_nested_key_is_rejected(tmp_path: Path) -> None:
    document = json.loads(DEFAULT_DATA.read_text(encoding="utf-8"))
    document["good_local_data"][0]["unreviewed_metadata"] = "drift"
    tampered = tmp_path / "extra-key.json"
    tampered.write_text(json.dumps(document), encoding="utf-8")
    with pytest.raises(AssertionError, match="unexpected keys"):
        check_document(tampered)


def test_unexpected_top_level_oracle_key_is_rejected(tmp_path: Path) -> None:
    document = json.loads(DEFAULT_DATA.read_text(encoding="utf-8"))
    document["oracle"] = {"source": "unreviewed"}
    tampered = tmp_path / "oracle.json"
    tampered.write_text(json.dumps(document), encoding="utf-8")
    with pytest.raises(AssertionError, match="unexpected keys"):
        check_document(tampered)


def test_tampered_derived_output_is_rejected(tmp_path: Path) -> None:
    document = json.loads(DEFAULT_DATA.read_text(encoding="utf-8"))
    document["good_local_data"][0]["derived_checks"][
        "weyl_numerators_over_2"
    ] = [0, 0, 0, 0]
    tampered = tmp_path / "derived-output.json"
    tampered.write_text(json.dumps(document), encoding="utf-8")
    with pytest.raises(AssertionError):
        check_document(tampered)
