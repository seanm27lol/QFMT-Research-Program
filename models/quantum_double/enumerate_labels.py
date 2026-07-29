#!/usr/bin/env python3
"""Exact checker for the finite cyclic quantum-double label prepass.

The checker represents a phase ``ζ_n^k`` only by its exponent ``k mod n``.
It never evaluates a complex exponential or uses floating-point arithmetic.

The checked object is the exponent presentation of the label set

    (electric character exponent, magnetic flux) in (Z/nZ)^2.

This is finite label algebra.  It does not construct a quantum-double
category, a braided functor, a topological wall, a Fourier--Mukai transform,
or an operational quantum process.
"""

from __future__ import annotations

import argparse
import hashlib
import json
from itertools import product
from pathlib import Path
from typing import Iterable, Sequence

Label = tuple[int, int]
PhaseExponent = int

DEFAULT_REFERENCE = (
    Path(__file__).resolve().parent / "reference_tables" / "quantum_double_n2.json"
)
SMALL_MODULI = tuple(range(1, 9))

_PRIMARY_LABELS: tuple[tuple[str, Label], ...] = (
    ("vacuum", (0, 0)),
    ("electric", (1, 0)),
    ("magnetic", (0, 1)),
    ("composite", (1, 1)),
)


def require_positive_modulus(n: int) -> None:
    """Reject the nonfinite ``ZMod 0`` convention and invalid moduli."""
    if type(n) is not int or n <= 0:
        raise ValueError("quantum-double label modulus must be a positive integer")


def normalize_label(n: int, label: Sequence[int]) -> Label:
    """Return the canonical exponent representative of a label."""
    require_positive_modulus(n)
    if len(label) != 2 or any(type(value) is not int for value in label):
        raise ValueError(f"expected two integer label coordinates, got {label!r}")
    return label[0] % n, label[1] % n


def labels(n: int) -> tuple[Label, ...]:
    """Enumerate all electric-first labels in lexicographic exponent order."""
    require_positive_modulus(n)
    return tuple(product(range(n), repeat=2))


def phase(n: int, exponent: int) -> PhaseExponent:
    """Normalize the exact exponent representing ``ζ_n^exponent``."""
    require_positive_modulus(n)
    if type(exponent) is not int:
        raise ValueError(f"phase exponent must be an integer, got {exponent!r}")
    return exponent % n


def phase_mul(n: int, left: PhaseExponent, right: PhaseExponent) -> PhaseExponent:
    """Multiply phases by adding their exact root exponents."""
    return phase(n, phase(n, left) + phase(n, right))


def phase_inv(n: int, value: PhaseExponent) -> PhaseExponent:
    """Invert a phase by negating its exact root exponent."""
    return phase(n, -phase(n, value))


def character_exponent(n: int, electric: int, magnetic: int) -> PhaseExponent:
    """Evaluate ``j_n(e)(m) = ζ_n^(e*m)`` in exact exponent form."""
    return phase(n, electric * magnetic)


def vacuum(n: int) -> Label:
    require_positive_modulus(n)
    return 0, 0


def fusion(n: int, left: Label, right: Label) -> Label:
    """Componentwise fusion of electric and magnetic exponents."""
    left = normalize_label(n, left)
    right = normalize_label(n, right)
    return (left[0] + right[0]) % n, (left[1] + right[1]) % n


def dual(n: int, label: Label) -> Label:
    """The inverse label for componentwise fusion."""
    electric, magnetic = normalize_label(n, label)
    return (-electric) % n, (-magnetic) % n


def rotate(n: int, label: Label) -> Label:
    """The signed quarter-turn ``W_n(e,m) = (m,-e)``."""
    electric, magnetic = normalize_label(n, label)
    return magnetic, (-electric) % n


def twist(n: int, label: Label) -> PhaseExponent:
    """The exact exponent of ``θ(e,m) = ζ_n^(e*m)``."""
    electric, magnetic = normalize_label(n, label)
    return character_exponent(n, electric, magnetic)


def ordered_braiding_phase(n: int, left: Label, right: Label) -> PhaseExponent:
    """One ordered scalar phase ``R(x,y) = χ_x(m_y)``.

    This convention-dependent scalar is included only to check the exact
    swapped-inverse law.  It is not a categorical braiding morphism.
    """
    left = normalize_label(n, left)
    right = normalize_label(n, right)
    return character_exponent(n, left[0], right[1])


def mutual_monodromy(n: int, left: Label, right: Label) -> PhaseExponent:
    """The symmetric mutual-monodromy exponent.

    In exponent coordinates this is ``e*m' + e'*m mod n``.
    """
    return phase_mul(
        n,
        ordered_braiding_phase(n, left, right),
        ordered_braiding_phase(n, right, left),
    )


def iterate_rotation(n: int, label: Label, count: int) -> Label:
    if type(count) is not int or count < 0:
        raise ValueError("rotation count must be a nonnegative integer")
    result = normalize_label(n, label)
    for _ in range(count):
        result = rotate(n, result)
    return result


def _primary_label_name(label: Label) -> str:
    normalized = normalize_label(2, label)
    for name, candidate in _PRIMARY_LABELS:
        if normalized == candidate:
            return name
    raise AssertionError(f"unregistered modulus-two label: {normalized!r}")


def canonical_primary_table() -> dict:
    """Construct the exact canonical table for the primary modulus two."""
    names = [name for name, _ in _PRIMARY_LABELS]
    primary_labels = [label for _, label in _PRIMARY_LABELS]
    return {
        "schema_version": 1,
        "modulus": 2,
        "convention": {
            "label_order": [
                "electric_character_exponent",
                "magnetic_flux",
            ],
            "root": "zeta_n = exp(+2*pi*i/n)",
            "phase_representation": "integer exponent modulo n",
            "character": "j_n(e)(m) = zeta_n^(e*m)",
            "fusion": "(e,m) + (e',m')",
            "dual": "(e,m) -> (-e,-m)",
            "rotation": "(e,m) -> (m,-e)",
            "twist_exponent": "e*m",
            "mutual_monodromy_exponent": "e*m' + e'*m",
            "semantic_scope": "finite label algebra only",
        },
        "label_order": names,
        "labels": {
            name: [label[0], label[1]]
            for name, label in _PRIMARY_LABELS
        },
        "fusion_table": [
            [
                _primary_label_name(fusion(2, left, right))
                for right in primary_labels
            ]
            for left in primary_labels
        ],
        "dual_table": {
            name: _primary_label_name(dual(2, label))
            for name, label in _PRIMARY_LABELS
        },
        "rotation_table": {
            name: _primary_label_name(rotate(2, label))
            for name, label in _PRIMARY_LABELS
        },
        "twist_exponents": {
            name: twist(2, label)
            for name, label in _PRIMARY_LABELS
        },
        "mutual_monodromy_exponents": [
            [
                mutual_monodromy(2, left, right)
                for right in primary_labels
            ]
            for left in primary_labels
        ],
    }


def check_primary_table(path: Path = DEFAULT_REFERENCE) -> str:
    """Check the retained table and return its byte-level SHA-256 digest."""
    document = json.loads(path.read_text(encoding="utf-8"))
    expected = canonical_primary_table()
    if document != expected:
        raise AssertionError(
            "retained modulus-two table differs from the canonical exact model"
        )
    return hashlib.sha256(path.read_bytes()).hexdigest()


def exhaustive_modulus_checks(moduli: Iterable[int]) -> dict[str, int]:
    """Exhaustively check the exact label laws for the listed moduli."""
    counts = {
        "moduli": 0,
        "labels": 0,
        "label_pairs": 0,
        "label_triples": 0,
    }
    for n in moduli:
        require_positive_modulus(n)
        model_labels = labels(n)
        zero = vacuum(n)
        counts["moduli"] += 1

        for x in model_labels:
            assert fusion(n, zero, x) == x
            assert fusion(n, x, zero) == x
            assert fusion(n, x, dual(n, x)) == zero
            assert rotate(n, zero) == zero
            assert iterate_rotation(n, x, 2) == dual(n, x)
            assert iterate_rotation(n, x, 4) == x
            assert twist(n, rotate(n, x)) == phase_inv(n, twist(n, x))
            assert twist(n, dual(n, x)) == twist(n, x)
            counts["labels"] += 1

        for x in model_labels:
            for y in model_labels:
                fused = fusion(n, x, y)
                assert fused == fusion(n, y, x)
                assert rotate(n, fused) == fusion(n, rotate(n, x), rotate(n, y))
                assert dual(n, fused) == fusion(n, dual(n, x), dual(n, y))
                assert (
                    ordered_braiding_phase(n, rotate(n, x), rotate(n, y))
                    == phase_inv(n, ordered_braiding_phase(n, y, x))
                )
                assert (
                    mutual_monodromy(n, rotate(n, x), rotate(n, y))
                    == phase_inv(n, mutual_monodromy(n, x, y))
                )
                assert mutual_monodromy(n, x, y) == mutual_monodromy(n, y, x)
                assert twist(n, fused) == phase_mul(
                    n,
                    phase_mul(n, twist(n, x), twist(n, y)),
                    mutual_monodromy(n, x, y),
                )
                counts["label_pairs"] += 1

        for x in model_labels:
            for y in model_labels:
                for z in model_labels:
                    assert fusion(n, fusion(n, x, y), z) == fusion(
                        n, x, fusion(n, y, z)
                    )
                    assert mutual_monodromy(n, fusion(n, x, y), z) == phase_mul(
                        n,
                        mutual_monodromy(n, x, z),
                        mutual_monodromy(n, y, z),
                    )
                    counts["label_triples"] += 1

    return counts


def check_boundary_cases(max_modulus: int = 8) -> dict[str, int]:
    """Check the trivial, toric-code, and orientation-sensitive boundaries."""
    require_positive_modulus(max_modulus)
    if max_modulus < 3:
        raise ValueError("boundary audit requires a maximum modulus of at least three")

    assert labels(1) == ((0, 0),)
    assert rotate(1, (0, 0)) == (0, 0)
    assert twist(1, (0, 0)) == 0
    assert mutual_monodromy(1, (0, 0), (0, 0)) == 0

    for x in labels(2):
        assert iterate_rotation(2, x, 2) == x
        assert twist(2, rotate(2, x)) == twist(2, x)
        for y in labels(2):
            assert (
                mutual_monodromy(2, rotate(2, x), rotate(2, y))
                == mutual_monodromy(2, x, y)
            )

    witness_checks = 0
    for n in range(3, max_modulus + 1):
        twist_witness = (1, 1)
        twist_before = twist(n, twist_witness)
        twist_after = twist(n, rotate(n, twist_witness))
        assert twist_before == 1
        assert twist_after == n - 1
        assert twist_after != twist_before

        left = (1, 0)
        right = (0, 1)
        monodromy_before = mutual_monodromy(n, left, right)
        monodromy_after = mutual_monodromy(
            n, rotate(n, left), rotate(n, right)
        )
        assert monodromy_before == 1
        assert monodromy_after == n - 1
        assert monodromy_after != monodromy_before
        witness_checks += 2

    return {
        "trivial_modulus_checks": 4,
        "modulus_two_labels": len(labels(2)),
        "orientation_sensitive_witnesses": witness_checks,
    }


def verify_all_small(path: Path = DEFAULT_REFERENCE) -> tuple[str, dict, dict]:
    digest = check_primary_table(path)
    exhaustive = exhaustive_modulus_checks(SMALL_MODULI)
    boundaries = check_boundary_cases(max(SMALL_MODULI))
    return digest, exhaustive, boundaries


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--verify-all-small",
        action="store_true",
        help="check the retained n=2 table and exhaust moduli 1 through 8",
    )
    parser.add_argument(
        "--check",
        type=Path,
        default=DEFAULT_REFERENCE,
        help="retained primary reference table",
    )
    args = parser.parse_args()
    if not args.verify_all_small:
        parser.error("--verify-all-small is required")

    digest, exhaustive, boundaries = verify_all_small(args.check)
    print(
        "PASS: exact quantum-double label prepass;"
        f" n=2 table sha256:{digest};"
        f" {exhaustive['moduli']} moduli,"
        f" {exhaustive['labels']} labels,"
        f" {exhaustive['label_pairs']} label pairs,"
        f" {exhaustive['label_triples']} label triples,"
        f" {boundaries['orientation_sensitive_witnesses']}"
        " n>2 nonpreservation witnesses"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
