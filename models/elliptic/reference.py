#!/usr/bin/env python3
"""Independent exact checker for the Rung-1 coordinate model.

This module deliberately uses only Python integers and exact modular
arithmetic.  It checks the selected matrix, its inverse and fourth power,
the alternating form, reduction compatibility, frozen vectors, and
exhaustive finite cases.  It cannot establish geometric Fourier--Mukai
provenance.
"""

from __future__ import annotations

import argparse
import json
from itertools import product
from pathlib import Path
from typing import Iterable, Sequence

Charge = tuple[int, int]


def _pair(value: Sequence[int]) -> Charge:
    if len(value) != 2 or any(type(x) is not int for x in value):
        raise ValueError(f"expected a pair of integers, got {value!r}")
    return value[0], value[1]


def action(q: Charge) -> Charge:
    """Apply S(r,d) = (d,-r) over the integers."""
    rank, degree = q
    return degree, -rank


def inverse_action(q: Charge) -> Charge:
    """Apply S^{-1}(r,d) = (-d,r) over the integers."""
    rank, degree = q
    return -degree, rank


def alternating(q: Charge, p: Charge) -> int:
    """The standard alternating form r*d' - d*r'."""
    return q[0] * p[1] - q[1] * p[0]


def reduce_charge(n: int, q: Charge) -> Charge:
    """Reduce coordinatewise, with the Lean-compatible convention n=0."""
    if n < 0:
        raise ValueError("modulus must be nonnegative")
    if n == 0:
        return q
    return q[0] % n, q[1] % n


def modular_action(n: int, q: Charge) -> Charge:
    """Apply the selected action in (Z/nZ)^2; n=0 means Z^2."""
    return reduce_charge(n, action(reduce_charge(n, q)))


def iterate(function, q: Charge, count: int) -> Charge:
    result = q
    for _ in range(count):
        result = function(result)
    return result


def check_frozen_vectors(document: dict) -> None:
    if document.get("schema_version") != 1:
        raise AssertionError("unsupported vector schema")

    for case in document["integral_cases"]:
        q = _pair(case["input"])
        expected = _pair(case["action"])
        expected_inverse = _pair(case["inverse"])
        assert action(q) == expected, case["name"]
        assert inverse_action(q) == expected_inverse, case["name"]

    for case in document["modular_cases"]:
        n = case["modulus"]
        if type(n) is not int or n < 0:
            raise ValueError(f"invalid modulus in {case['name']!r}")
        q = _pair(case["input"])
        expected = _pair(case["action"])
        assert modular_action(n, q) == expected, case["name"]


def exhaustive_modulus_checks(moduli: Iterable[int]) -> int:
    """Exhaust all charges and charge pairs for each positive modulus."""
    checked = 0
    for n in moduli:
        if n <= 0:
            raise ValueError("exhaustive moduli must be positive")
        charges = list(product(range(n), repeat=2))
        for q in charges:
            step = lambda x, n=n: modular_action(n, x)
            assert modular_action(n, inverse_action(q)) == q
            assert reduce_charge(n, inverse_action(modular_action(n, q))) == q
            assert iterate(step, q, 4) == q
            checked += 3
        for q in charges:
            for p in charges:
                lhs = alternating(modular_action(n, q), modular_action(n, p)) % n
                rhs = alternating(q, p) % n
                assert lhs == rhs
                checked += 1
    return checked


def reduction_checks(moduli: Iterable[int], coordinates: range) -> int:
    """Check that the integral action commutes with every listed reduction."""
    checked = 0
    for n in moduli:
        for q in product(coordinates, repeat=2):
            assert reduce_charge(n, action(q)) == modular_action(n, reduce_charge(n, q))
            checked += 1
    return checked


def check_document(path: Path) -> tuple[int, int]:
    document = json.loads(path.read_text(encoding="utf-8"))
    check_frozen_vectors(document)
    exhaustive = exhaustive_modulus_checks(document["exhaustive_moduli"])
    reductions = reduction_checks(document["reduction_moduli"], range(-4, 5))
    return exhaustive, reductions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", type=Path, required=True)
    args = parser.parse_args()
    exhaustive, reductions = check_document(args.check)
    print(
        "PASS:"
        f" frozen vectors plus {exhaustive} exhaustive modular checks"
        f" and {reductions} reduction checks"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
