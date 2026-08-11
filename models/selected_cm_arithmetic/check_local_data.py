#!/usr/bin/env python3
"""Offline checker for the selected CM elliptic local arithmetic fixture."""

from __future__ import annotations

import argparse
import hashlib
import json
import math
from pathlib import Path
from typing import Any


DEFAULT_DATA = Path(__file__).with_name("local_data.json")
DEFAULT_PROVENANCE = Path(__file__).with_name("lmfdb_provenance.json")
FORBIDDEN_KEYS = {
    "zero_ordinates",
    "zeta_zeros",
    "target_eigenvalues",
    "fitted_spectrum",
    "spectral_targets",
    "known_zeros",
}


def is_prime(p: int) -> bool:
    if isinstance(p, bool) or not isinstance(p, int) or p < 2:
        return False
    return all(p % d for d in range(2, math.isqrt(p) + 1))


def affine_point_count(p: int, scale: int = 1) -> int:
    """Count `y^2 = x^3 - scale^4 x` over `F_p` by exact enumeration."""
    coefficient = pow(scale, 4, p)
    return sum(
        1
        for x in range(p)
        for y in range(p)
        if (y * y - (x * x * x - coefficient * x)) % p == 0
    )


def _reject_forbidden_keys(value: Any, path: str = "$") -> None:
    if isinstance(value, dict):
        for key, child in value.items():
            if key in FORBIDDEN_KEYS:
                raise AssertionError(f"forbidden fitted-spectrum key at {path}.{key}")
            _reject_forbidden_keys(child, f"{path}.{key}")
    elif isinstance(value, list):
        for index, child in enumerate(value):
            _reject_forbidden_keys(child, f"{path}[{index}]")


def _assert_exact_keys(value: dict[str, Any], expected: set[str], path: str) -> None:
    actual = set(value)
    assert actual == expected, (
        f"unexpected keys at {path}: missing={sorted(expected - actual)}, "
        f"extra={sorted(actual - expected)}"
    )


def _canonical_sha256(value: Any) -> str:
    encoded = json.dumps(
        value, sort_keys=True, separators=(",", ":")
    ).encode()
    return hashlib.sha256(encoded).hexdigest()


def check_provenance(path: Path = DEFAULT_PROVENANCE) -> dict[str, Any]:
    raw = path.read_bytes()
    document = json.loads(raw)
    _assert_exact_keys(
        document,
        {
            "schema_version",
            "retrieved_date",
            "canonicalization",
            "retrieval_commands",
            "api_records",
            "human_page_observations",
            "interpretation_boundary",
        },
        "$provenance",
    )
    assert document["schema_version"] == 1
    assert document["retrieved_date"] == "2026-08-11"
    assert document["canonicalization"] == (
        "UTF-8 JSON with sorted keys and separators (comma, colon)"
    )
    assert document["retrieval_commands"] == [
        "curl -LsS 'https://www.lmfdb.org/api/ec_curvedata/"
        "?lmfdb_label=32.a3&_format=json'",
        "curl -LsS 'https://www.lmfdb.org/api/ec_classdata/"
        "?conductor=32&_format=json'",
        "curl -LsS 'https://www.lmfdb.org/api/ec_localdata/"
        "?lmfdb_label=32.a3&_format=json'",
    ]

    api_records = document["api_records"]
    _assert_exact_keys(
        api_records, {"curve_data", "class_data", "local_data"},
        "$provenance.api_records",
    )
    expected_api_keys = {
        "url",
        "table",
        "response_timestamp",
        "canonical_subset_sha256",
        "canonical_subset",
    }
    for name, record in api_records.items():
        _assert_exact_keys(
            record, expected_api_keys, f"$provenance.api_records.{name}"
        )
        assert record["canonical_subset_sha256"] == _canonical_sha256(
            record["canonical_subset"]
        )

    curve = api_records["curve_data"]["canonical_subset"]
    _assert_exact_keys(
        curve,
        {
            "Clabel",
            "absD",
            "ainvs",
            "bad_primes",
            "cm",
            "conductor",
            "lmfdb_iso",
            "lmfdb_label",
            "num_bad_primes",
            "signD",
        },
        "$provenance.api_records.curve_data.canonical_subset",
    )
    assert curve == {
        "Clabel": "32a2",
        "absD": 64,
        "ainvs": [0, 0, 0, -1, 0],
        "bad_primes": [2],
        "cm": -4,
        "conductor": 32,
        "lmfdb_iso": "32.a",
        "lmfdb_label": "32.a3",
        "num_bad_primes": 1,
        "signD": 1,
    }

    class_data = api_records["class_data"]["canonical_subset"]
    _assert_exact_keys(
        class_data,
        {"aplist", "class_deg", "class_size", "conductor", "lmfdb_iso"},
        "$provenance.api_records.class_data.canonical_subset",
    )
    assert class_data["conductor"] == 32
    assert class_data["lmfdb_iso"] == "32.a"
    assert class_data["class_deg"] == 4
    assert class_data["class_size"] == 4
    assert class_data["aplist"] == [
        0, 0, -2, 0, 0, 6, 2, 0, 0, -10, 0, -2, 10,
        0, 0, 14, 0, -10, 0, 0, -6, 0, 0, 10, 18,
    ]

    local_data = api_records["local_data"]["canonical_subset"]
    _assert_exact_keys(
        local_data,
        {
            "conductor",
            "conductor_valuation",
            "discriminant_valuation",
            "kodaira_symbol",
            "lmfdb_label",
            "prime",
            "reduction_type",
            "root_number",
            "tamagawa_number",
        },
        "$provenance.api_records.local_data.canonical_subset",
    )
    assert local_data == {
        "conductor": 32,
        "conductor_valuation": 5,
        "discriminant_valuation": 6,
        "kodaira_symbol": 3,
        "lmfdb_label": "32.a3",
        "prime": 2,
        "reduction_type": 0,
        "root_number": -1,
        "tamagawa_number": 2,
    }

    pages = document["human_page_observations"]
    _assert_exact_keys(
        pages,
        {"curve_page", "isogeny_class_page", "l_function_identity_page"},
        "$provenance.human_page_observations",
    )
    _assert_exact_keys(pages["curve_page"], {"url", "observation"},
                       "$provenance.human_page_observations.curve_page")
    _assert_exact_keys(
        pages["isogeny_class_page"],
        {"url", "bad_l_factor_observation", "displayed_good_factors"},
        "$provenance.human_page_observations.isogeny_class_page",
    )
    _assert_exact_keys(
        pages["isogeny_class_page"]["displayed_good_factors"],
        {"3", "5", "7", "11", "13"},
        "$provenance.human_page_observations.isogeny_class_page.displayed_good_factors",
    )
    _assert_exact_keys(
        pages["l_function_identity_page"],
        {"url", "label", "origin", "conductor"},
        "$provenance.human_page_observations.l_function_identity_page",
    )
    assert pages["curve_page"]["observation"] == (
        "The local-data row at p=2 labels the reduction type additive."
    )
    assert pages["isogeny_class_page"]["bad_l_factor_observation"] == (
        "prime 2 -> 1"
    )

    boundary = document["interpretation_boundary"]
    _assert_exact_keys(
        boundary,
        {
            "reduction_type_code",
            "bad_local_factor",
            "completed_normalization",
            "derived_fixture_fields",
        },
        "$provenance.interpretation_boundary",
    )
    assert "not an API-returned formula" in boundary["completed_normalization"]
    assert "checker-derived outputs" in boundary["derived_fixture_fields"]
    return {
        "document": document,
        "sha256": hashlib.sha256(raw).hexdigest(),
    }


def check_document(
    path: Path = DEFAULT_DATA,
    provenance_path: Path = DEFAULT_PROVENANCE,
) -> dict[str, int | str]:
    raw = path.read_bytes()
    document = json.loads(raw)
    _reject_forbidden_keys(document)

    _assert_exact_keys(
        document,
        {
            "schema_version",
            "claim_id",
            "curve",
            "normalization",
            "bad_local_data",
            "good_local_data",
            "anti_circularity",
            "provenance",
        },
        "$",
    )
    assert document["schema_version"] == 2
    assert document["claim_id"] == "QFMT-CMARITH-001"
    _assert_exact_keys(
        document["curve"],
        {
            "base_field",
            "equation",
            "a_invariants",
            "lmfdb_label",
            "cremona_label",
            "conductor",
            "minimal_discriminant",
            "cm_discriminant",
        },
        "$.curve",
    )
    assert document["curve"] == {
        "base_field": "Q",
        "equation": "y^2 = x^3 - x",
        "a_invariants": [0, 0, 0, -1, 0],
        "lmfdb_label": "32.a3",
        "cremona_label": "32a2",
        "conductor": 32,
        "minimal_discriminant": 64,
        "cm_discriminant": -4,
    }
    assert len(document["bad_local_data"]) == 1
    _assert_exact_keys(
        document["bad_local_data"][0],
        {"p", "reduction", "euler_polynomial_coefficients_low_to_high"},
        "$.bad_local_data[0]",
    )
    assert document["bad_local_data"] == [
        {
            "p": 2,
            "reduction": "additive",
            "euler_polynomial_coefficients_low_to_high": [1],
        }
    ]
    _assert_exact_keys(
        document["normalization"],
        {
            "good_trace",
            "good_euler_polynomial_coefficients_low_to_high",
            "completed_l_function",
        },
        "$.normalization",
    )
    assert document["normalization"] == {
        "good_trace": "a_p = p + 1 - #E(F_p)",
        "good_euler_polynomial_coefficients_low_to_high": ["1", "-a_p", "p"],
        "completed_l_function": (
            "Lambda(E,s) = 32^(s/2) (2*pi)^(-s) Gamma(s) L(E,s)"
        ),
    }
    _assert_exact_keys(
        document["provenance"],
        {
            "retrieved",
            "lmfdb_curve_page",
            "lmfdb_curve_api",
            "lmfdb_class_api",
            "lmfdb_localdata_api",
        },
        "$.provenance",
    )
    assert document["provenance"] == {
        "retrieved": "2026-08-11",
        "lmfdb_curve_page": "https://www.lmfdb.org/EllipticCurve/Q/32/a/3/",
        "lmfdb_curve_api": (
            "https://www.lmfdb.org/api/ec_curvedata/"
            "?lmfdb_label=32.a3&_format=json"
        ),
        "lmfdb_class_api": (
            "https://www.lmfdb.org/api/ec_classdata/"
            "?conductor=32&_format=json"
        ),
        "lmfdb_localdata_api": (
            "https://www.lmfdb.org/api/ec_localdata/"
            "?lmfdb_label=32.a3&_format=json"
        ),
    }
    _assert_exact_keys(
        document["anti_circularity"],
        {"definition_inputs", "forbidden_keys"},
        "$.anti_circularity",
    )
    assert document["anti_circularity"]["definition_inputs"] == [
        "integral equation",
        "good prime",
        "finite-field point enumeration",
    ]
    assert document["anti_circularity"]["forbidden_keys"] == [
        "zero_ordinates",
        "zeta_zeros",
        "target_eigenvalues",
        "fitted_spectrum",
        "spectral_targets",
        "known_zeros",
    ]

    records = document["good_local_data"]
    primes = [record["p"] for record in records]
    assert len(records) == 14
    assert primes == [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]
    assert 2 not in primes

    point_tests = 0
    scale_tests = 0
    for record in records:
        _assert_exact_keys(
            record,
            {
                "p",
                "affine_point_count",
                "projective_point_count",
                "trace",
                "derived_checks",
            },
            f"$.good_local_data[{record.get('p', '?')}]",
        )
        _assert_exact_keys(
            record["derived_checks"],
            {
                "euler_polynomial_coefficients_low_to_high",
                "weyl_numerators_over_2",
            },
            f"$.good_local_data[{record['p']}].derived_checks",
        )
        p = record["p"]
        assert is_prime(p) and p != 2
        affine = affine_point_count(p)
        point_tests += p * p
        projective = affine + 1
        trace = p + 1 - projective
        assert record["affine_point_count"] == affine
        assert record["projective_point_count"] == projective
        assert record["trace"] == trace
        assert record["derived_checks"][
            "euler_polynomial_coefficients_low_to_high"
        ] == [1, -trace, p]
        assert record["derived_checks"]["weyl_numerators_over_2"] == [
            trace,
            -trace,
            1 - p,
            p + 1,
        ]
        for unit in range(1, p):
            assert affine_point_count(p, unit) == affine
            scale_tests += p * p

    provenance_result = check_provenance(provenance_path)
    archived_curve = provenance_result["document"]["api_records"][
        "curve_data"
    ]["canonical_subset"]
    assert archived_curve["ainvs"] == document["curve"]["a_invariants"]
    assert archived_curve["lmfdb_label"] == document["curve"]["lmfdb_label"]
    assert archived_curve["Clabel"] == document["curve"]["cremona_label"]
    assert archived_curve["conductor"] == document["curve"]["conductor"]
    assert archived_curve["absD"] == document["curve"]["minimal_discriminant"]
    assert archived_curve["cm"] == document["curve"]["cm_discriminant"]

    archived_aplist = provenance_result["document"]["api_records"][
        "class_data"
    ]["canonical_subset"]["aplist"]
    archived_primes = [
        2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47,
        53, 59, 61, 67, 71, 73, 79, 83, 89, 97,
    ]
    archived_traces = dict(zip(archived_primes, archived_aplist, strict=True))
    for record in records:
        assert archived_traces[record["p"]] == record["trace"]

    return {
        "records": len(records),
        "point_tests": point_tests,
        "scale_tests": scale_tests,
        "sha256": hashlib.sha256(raw).hexdigest(),
        "provenance_sha256": provenance_result["sha256"],
    }


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", type=Path, default=DEFAULT_DATA)
    args = parser.parse_args()
    result = check_document(args.check)
    print(
        "PASS: selected CM local arithmetic; "
        f"records={result['records']} point_tests={result['point_tests']} "
        f"scale_tests={result['scale_tests']} sha256:{result['sha256']} "
        f"provenance_sha256:{result['provenance_sha256']}"
    )


if __name__ == "__main__":
    main()
