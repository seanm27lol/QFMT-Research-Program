# Rung-1 exact checker

Run from the repository root:

```bash
uv run --frozen python models/elliptic/reference.py \
  --check models/elliptic/reference_vectors.json
uv run --frozen python -m pytest models/elliptic/tests
```

The checker uses Python integers and exact remainder arithmetic only. It
validates the frozen sign-sensitive vectors, inverse and fourth-power laws,
the alternating form, and exhaustive charges and charge pairs for moduli
1 through 8. It also checks reduction compatibility for moduli 0 through 8,
where modulus zero deliberately follows Mathlib's convention `ZMod 0 = ℤ`.

The JSON file is data, not an oracle: expected values are checked by an
implementation independent of Lean, while exhaustive algebraic laws provide
cross-checks beyond the frozen examples.

This checker can detect implementation, sign, ordering, and modular-reduction
errors in the coordinate model. It cannot prove that a Poincaré bundle or
Fourier--Mukai functor induces the selected matrix.
