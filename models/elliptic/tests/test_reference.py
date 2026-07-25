from pathlib import Path

from models.elliptic.reference import (
    action,
    alternating,
    check_document,
    inverse_action,
    iterate,
    modular_action,
    reduce_charge,
)


VECTORS = Path(__file__).parents[1] / "reference_vectors.json"


def test_frozen_document_and_exhaustive_checks() -> None:
    exhaustive, reductions = check_document(VECTORS)
    assert exhaustive > 0
    assert reductions > 0


def test_integral_inverse_and_order() -> None:
    for q in [(0, 0), (1, 0), (0, 1), (2, -3), (10**30, -(10**29))]:
        assert inverse_action(action(q)) == q
        assert action(inverse_action(q)) == q
        assert iterate(action, q, 2) == (-q[0], -q[1])
        assert iterate(action, q, 4) == q


def test_integral_alternating_form() -> None:
    vectors = [(0, 0), (1, 0), (0, 1), (2, -3), (-5, 7)]
    for q in vectors:
        for p in vectors:
            assert alternating(action(q), action(p)) == alternating(q, p)


def test_edge_moduli_match_lean_convention() -> None:
    assert modular_action(0, (2, -3)) == (-3, -2)
    assert reduce_charge(0, (2, -3)) == (2, -3)
    assert modular_action(1, (2, -3)) == (0, 0)
