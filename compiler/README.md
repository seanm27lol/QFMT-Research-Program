# Certificate-producing compiler

No compiler is implemented at rung 0. Future passes must preserve the typed
semantics fixed by `QFMT-SPEC.md` and retain:

- the input and output artifact hashes;
- a complete rewrite/lowering trace;
- tool and package versions;
- a deterministic certificate; and
- an independent checker result.

PyZX simplification or Qiskit transpilation alone is not theorem-level
evidence.
