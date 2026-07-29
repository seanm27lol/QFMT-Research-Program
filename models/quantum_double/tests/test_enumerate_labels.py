import json
from pathlib import Path

import pytest

from models.quantum_double.enumerate_labels import (
    DEFAULT_REFERENCE,
    canonical_primary_table,
    check_boundary_cases,
    check_primary_table,
    character_exponent,
    dual,
    exhaustive_modulus_checks,
    fusion,
    iterate_rotation,
    labels,
    mutual_monodromy,
    ordered_braiding_phase,
    phase_inv,
    rotate,
    twist,
    verify_all_small,
)


def test_retained_primary_table_is_canonical() -> None:
    document = json.loads(DEFAULT_REFERENCE.read_text(encoding="utf-8"))
    assert document == canonical_primary_table()
    assert len(check_primary_table(DEFAULT_REFERENCE)) == 64


def test_zero_and_invalid_moduli_are_rejected() -> None:
    for invalid in (0, -1, True, 2.0):
        with pytest.raises(ValueError):
            labels(invalid)
        with pytest.raises(ValueError):
            rotate(invalid, (0, 0))


def test_modulus_one_is_trivial_but_valid() -> None:
    assert labels(1) == ((0, 0),)
    assert fusion(1, (10, -7), (3, 22)) == (0, 0)
    assert dual(1, (10, -7)) == (0, 0)
    assert rotate(1, (10, -7)) == (0, 0)
    assert twist(1, (10, -7)) == 0
    assert mutual_monodromy(1, (10, -7), (3, 22)) == 0


def test_modulus_two_electric_magnetic_boundary() -> None:
    vacuum = (0, 0)
    electric = (1, 0)
    magnetic = (0, 1)
    composite = (1, 1)

    assert rotate(2, vacuum) == vacuum
    assert rotate(2, electric) == magnetic
    assert rotate(2, magnetic) == electric
    assert rotate(2, composite) == composite

    for label in labels(2):
        assert iterate_rotation(2, label, 2) == label
        assert twist(2, rotate(2, label)) == twist(2, label)
        for other in labels(2):
            assert (
                mutual_monodromy(2, rotate(2, label), rotate(2, other))
                == mutual_monodromy(2, label, other)
            )


def test_modulus_three_detects_inverse_twist_and_monodromy() -> None:
    twist_witness = (1, 1)
    assert twist(3, twist_witness) == 1
    assert twist(3, rotate(3, twist_witness)) == 2
    assert twist(3, rotate(3, twist_witness)) == phase_inv(
        3, twist(3, twist_witness)
    )

    left = (1, 0)
    right = (0, 1)
    assert mutual_monodromy(3, left, right) == 1
    assert mutual_monodromy(3, rotate(3, left), rotate(3, right)) == 2

    assert iterate_rotation(3, left, 2) == dual(3, left)
    assert iterate_rotation(3, left, 2) != left
    assert iterate_rotation(3, left, 4) == left


def test_ordered_phase_has_swapped_inverse_law() -> None:
    for n in range(1, 9):
        for left in labels(n):
            for right in labels(n):
                assert (
                    ordered_braiding_phase(
                        n, rotate(n, left), rotate(n, right)
                    )
                    == phase_inv(n, ordered_braiding_phase(n, right, left))
                )


def test_character_and_twist_use_exact_exponents() -> None:
    assert character_exponent(5, 3, 4) == 2
    assert twist(5, (3, 4)) == 2
    assert mutual_monodromy(5, (3, 4), (2, 1)) == 1


def test_exhaustive_small_model_and_boundaries() -> None:
    counts = exhaustive_modulus_checks(range(1, 9))
    boundaries = check_boundary_cases(8)
    assert counts == {
        "moduli": 8,
        "labels": 204,
        "label_pairs": 8772,
        "label_triples": 446964,
    }
    assert boundaries == {
        "trivial_modulus_checks": 4,
        "modulus_two_labels": 4,
        "orientation_sensitive_witnesses": 12,
    }


def test_tampered_reference_table_is_rejected(tmp_path: Path) -> None:
    document = canonical_primary_table()
    document["rotation_table"]["electric"] = "electric"
    tampered = tmp_path / "tampered.json"
    tampered.write_text(json.dumps(document), encoding="utf-8")
    with pytest.raises(AssertionError):
        check_primary_table(tampered)


def test_combined_verification() -> None:
    digest, exhaustive, boundaries = verify_all_small()
    assert len(digest) == 64
    assert exhaustive["moduli"] == 8
    assert boundaries["orientation_sensitive_witnesses"] == 12
