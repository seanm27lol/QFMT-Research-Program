# Rung 0 toolchain and pin policy

This file records the reproducibility boundary for the QFMT program. It does
not install anything. The local audit was performed on 2026-07-25 in a working
tree based on parent commit
`cbdc7818b2dd1bae3a7ec7ab1a6314dc453eaf5d`. That parent does not identify the
new Rung 0 corpus. The authoritative reviewed corpus is identified by the
content digest in `reviews/rung-0-gate.md`, excluding the gate record itself;
the eventual release commit is recorded separately after publication.

The observations in the audit table are **verified computations**: the named
commands were run and their outputs inspected. A host installation is not
automatically a project dependency or a project pin.

## Audited state

| Component | Audited result | Project status |
|---|---|---|
| Lean on `PATH` | Lean `4.32.1`, commit `f054605aea4b840552cca2e725580bffd1e1b704`, `arm64-apple-darwin24.6.0` | Observed only; **not** the formal baseline |
| Lake on `PATH` | `5.0.0-src+f054605` (Lean `4.32.1`) | Observed only; follows the ambient Lean |
| Canonical CMCM Lean pin | `leanprover/lean4:v4.28.0`, commit `7e01a1bf5c70fc6167d49c345d3bf80596e9a79b`, `arm64-apple-darwin24.6.0` in the audited installation | Adopted formal baseline |
| Lake under the formal pin | `5.0.0-src+7e01a1b` (Lean `4.28.0`) | Adopted formal baseline |
| Canonical CMCM Mathlib pin | tag `v4.28.0`, manifest commit `8f9d9cff6bd728b17a24e163c9402775d9e6a365` | Adopted formal baseline |
| Tectonic | `0.16.9` | Required now for the plan PDF |
| Tectonic Linux CI asset | official `tectonic-0.16.9-x86_64-unknown-linux-gnu.tar.gz`, SHA-256 `f3c825128095dc3399ea11c08c18035b33050a216930c295c79e8eb11bd21de4` | Required CI binary |
| Tectonic TeX bundle | `https://relay.fullyjustified.net/default_bundle_v33.tar`; Tectonic cache content digest `6ffe055852f8faf66c0acbe1a7fb27f87b869a90bad1204f3bf4d9683f597c7c` | Required now for a reproducible PDF |
| PDF source epoch | `SOURCE_DATE_EPOCH=1784937600` (`2026-07-25T00:00:00Z`) | Required metadata pin |
| Plan PDF v0.7 | SHA-256 `025f25a7c74ac8da0c56afdd7d4b0c7006265aaab2320a15150ddafe3418a25d` | Required tracked output |
| Python on `PATH` | CPython `3.14.6` at `/opt/homebrew/opt/python@3.14/bin/python3.14` | Observed only; not the QFMT runtime |
| QFMT Python pin | CPython `3.12.12` at `/opt/homebrew/opt/python@3.12/bin/python3.12` | Adopted baseline |
| `uv` on `PATH` | `0.11.32` (`3010295ae`, dated 2026-07-23, `aarch64-apple-darwin`) | Adopted environment/lock tool for CI and release checks |
| Retired local `uv` | `0.9.7` (`0adb44480`, dated 2025-10-30) hit a macOS `dynamic_store` panic during locked-environment work | Historical audit result; not permitted at a gate |
| PyZX | Not installed in the audited host Python; `pyproject.toml` and `uv.lock` select optional `pyzx==0.10.4` | Pinned but future optional |
| Qiskit | Not installed in the audited host Python; `pyproject.toml` and `uv.lock` select optional `qiskit==2.5.1` and `qiskit-aer==0.17.2` | Pinned but future optional |
| Qiskit IBM Runtime | Not installed and not yet selected | Future optional; must be pinned at its hardware first-use gate |

For provenance, the earlier local experiment repository at commit
`a3972a53e9c312c9f37d10807feae756984b2a2b` also reports PyZX `0.10.4`.
That is evidence about that experiment, not evidence that the QFMT
environment works. QFMT independently records `pyzx==0.10.4` and must still
build and test its own locked environment.

The canonical CMCM implementation upstream
`https://github.com/seanm27lol/Liquid-TQFT-CMCM-cont.` had `main` at
`84ac5c2ad8211c2cfdc713d96ce12ca092560582` when audited. Its
`lean-toolchain`, `lakefile.toml`, and `lake-manifest.json` supply the
Lean/Mathlib pins above. The publication repository
`https://github.com/seanm27lol/Liquid-TQFT-lean-CMCM.git` was at
`c238e2f2a070c11368a98bee9c2ac3e8dc6a289c`; it is not the package authority.

## Required now

### Plan and specification documents

Rung 0 requires Tectonic `0.16.9` and bundle v33 with the digest recorded
above. A build using an unversioned moving default bundle is useful for local
drafting but is not a release-reproducibility result.

Linux CI downloads the official release asset
`tectonic-0.16.9-x86_64-unknown-linux-gnu.tar.gz` and must verify SHA-256
`f3c825128095dc3399ea11c08c18035b33050a216930c295c79e8eb11bd21de4`
before extraction. The binary hash and the TeX bundle digest are separate
pins; checking one does not check the other.

The exact CI download check is:

```bash
curl -L \
  https://github.com/tectonic-typesetting/tectonic/releases/download/tectonic%400.16.9/tectonic-0.16.9-x86_64-unknown-linux-gnu.tar.gz \
  -o /tmp/tectonic.tar.gz
echo \
  "f3c825128095dc3399ea11c08c18035b33050a216930c295c79e8eb11bd21de4  /tmp/tectonic.tar.gz" |
  sha256sum -c -
```

The workflow's third-party actions are also immutable inputs. Rung 0 pins:

```text
actions/checkout@11d5960a326750d5838078e36cf38b85af677262  # v4.4.0
astral-sh/setup-uv@d0cc045d04ccac9d8b7881df0226f9e82c39688e  # v6.8.0
actions/cache@0057852bfaa89a56745cba8c7296529d2fc39830  # v4.3.0
```

Major-version aliases such as `@v4` or `@v6` are not acceptable at a
reproducibility gate because their referents can move.

Verification:

```bash
tectonic --version
SOURCE_DATE_EPOCH=1784937600 tectonic --only-cached \
  --bundle https://relay.fullyjustified.net/default_bundle_v33.tar \
  QFMT_Project_Plan.tex
sha256sum QFMT_Project_Plan.pdf
pdftotext QFMT_Project_Plan.pdf /tmp/qfmt-plan.txt
grep -F 'Quantum Fourier' /tmp/qfmt-plan.txt
grep -F 'Milestone Roadmap' /tmp/qfmt-plan.txt
grep -F 'Toolchain' /tmp/qfmt-plan.txt
```

The expected first line is `Tectonic 0.16.9`; the current v0.7 PDF digest is
`025f25a7c74ac8da0c56afdd7d4b0c7006265aaab2320a15150ddafe3418a25d`.
Repeated offline builds produced that same digest, and selected pages were
rendered and visually inspected. Earlier versioned PDF hashes remain in their
historical gate addenda. The source epoch pins PDF creation metadata as well
as the document inputs. On the audited machine,
Tectonic's URL-to-content mapping can be checked with:

```bash
cat "$HOME/Library/Caches/Tectonic/bundles/hashes/https,58,,47,,47,relay.fullyjustified.net,47,default_bundle_v33.tar"
```

The expected digest is
`6ffe055852f8faf66c0acbe1a7fb27f87b869a90bad1204f3bf4d9683f597c7c`.
CI should cache or otherwise supply this exact bundle rather than relying on
whatever a relay serves in the future.

### Formal baseline

Every QFMT Lean package must use:

```text
leanprover/lean4:v4.28.0
```

and must pin Mathlib as:

```toml
[[require]]
name = "mathlib"
git = "https://github.com/leanprover-community/mathlib4.git"
rev = "v4.28.0"
```

The resolved manifest revision must be
`8f9d9cff6bd728b17a24e163c9402775d9e6a365`. The host's default Lean
`4.32.1` is deliberately irrelevant. Run Lean through the package:

```bash
cd formal
test "$(cat lean-toolchain)" = "leanprover/lean4:v4.28.0"
lake env lean --version
grep -n '"rev": "8f9d9cff6bd728b17a24e163c9402775d9e6a365"' lake-manifest.json
lake build
```

The expected Lean version is `4.28.0`. `formal/` is not accepted as a release
target until these files exist, the full build succeeds, executable
`sorry`/`admit` and undocumented custom axioms are absent, and headline
theorems have recorded `#print axioms` output.

### Python environment metadata

Rung 0 selects CPython `3.12.12` in `.python-version` and as an exact
`requires-python` constraint in `pyproject.toml`; a range such as
`>=3.12,<3.13` would be insufficient by itself. The committed `uv.lock`
resolves both optional groups and had SHA-256
`1a9c77126f106849bf20ebff74b6b7859f14eb3878232a63baafd5f36ab897fc`
when audited.

Verification:

```bash
test "$(cat .python-version)" = "3.12.12"
grep -n 'requires-python = "==3.12.12"' pyproject.toml
uv --version
uv lock --check
uv sync --frozen
uv run python -VV
```

The audited machine has Python `3.12.12`. Falling back to the host's Python
`3.14.6` is not permitted. The expected `uv --version` output is
`uv 0.11.32`; the retired `0.9.7` executable is also not permitted for a
release gate.

### Rung-1 Python-lock extension

Rung 1 adds the exact checker test dependency `pytest==8.4.2`. After that
addition, `uv.lock` has SHA-256
`d8de250f773970b2dd8ceb9e727a21abb40b8d92e69e148e7862795b1d1a1153`.
This does not rewrite the historical Rung-0 lock observation above; it
records the current release input. The current validation commands are:

```bash
uv lock --check
uv sync --frozen
uv run --frozen python models/elliptic/reference.py \
  --check models/elliptic/reference_vectors.json
uv run --frozen python -m pytest models/elliptic/tests
```

## Future optional tools and their first-use gates

Rung 0 may select an optional version before installing it, but “latest” is
never an acceptable pin. When one of the following tools first becomes
executable, its locked environment and consumer must be validated together:

| Tool | Earliest intended use | Gate before use in evidence |
|---|---|---|
| Python | Exact rank-degree and modular-arithmetic reference computations | Use CPython `3.12.12`, require it exactly in `pyproject.toml`, commit `uv.lock`, add deterministic tests, and run `uv sync --frozen`; do not treat host Python `3.14.6` as selected merely because it is present |
| SageMath | Optional independent exact algebra checks | Record its full release/build and a locked execution image; results remain verified computation unless checked by Lean |
| PyZX | Diagram simplification or circuit-equivalence witness generation | Use selected `pyzx==0.10.4`, resolve it in `uv.lock`, retain input/output graphs and rewrite witness, and run an independent deterministic checker |
| Qiskit | Circuit construction, transpilation, and exact/noiseless/noisy software simulation | Use selected `qiskit==2.5.1` and `qiskit-aer==0.17.2`, resolve them in `uv.lock`, and retain QASM, seeds, transpiler settings, layouts, noise models, and outputs; deterministic or exactly reproducible software results may earn **Verified computation**, never **Experimental** merely because the simulator samples |
| Qiskit IBM Runtime | Observations of a physical quantum device | Pin `qiskit-ibm-runtime` separately, preregister before credentials or device access, and retain backend, job, calibration, session, circuit, layout, and raw-count metadata; **Experimental** status additionally requires uncertainty analysis and the registered decision rule |
| Lean-Quantum / Lean-QEC | A selected encoding reaches their supported API | Add each as an exact Git commit in the formal manifest and audit its axioms/API; a paper citation is not a dependency |
| Tensor-network and SAT/SMT tools | A finite model or contextuality checker is specified | Pin an executable/container and require a compact independently checked certificate where practical |

Recommended Python verification after a lock is added:

```bash
uv --version
uv sync --frozen
uv run python -VV
uv run python - <<'PY'
from importlib.metadata import PackageNotFoundError, version
for package in ("pyzx", "qiskit", "qiskit-aer", "qiskit-ibm-runtime"):
    try:
        print(package, version(package))
    except PackageNotFoundError:
        print(package, "NOT INSTALLED")
PY
```

The package list printed by that command must agree with the rung's declared
dependencies. Optional packages are expected to print `NOT INSTALLED` before
their first-use rung. At the quantum-tooling first-use gate, provision the
already locked optional group explicitly:

```bash
uv sync --frozen --extra quantum
uv run python -c 'import pyzx, qiskit, qiskit_aer'
```

Installing the optional group is not itself evidence that a diagram or
circuit is semantically correct.

## Canonical-package and no-copy policy

1. The canonical reusable CMCM Lean source is the implementation repository
   `Liquid-TQFT-CMCM-cont.`, not its paper mirror and not an Aristotle upload.
   QFMT integrations must record an exact upstream commit. The audited
   rung-0 reference is
   `84ac5c2ad8211c2cfdc713d96ce12ca092560582`; the current Lake integration
   pin is `7fd53c60217c271436168e42e56bfb594efc0064`. This revision includes the
   compact `TopCat` seam pushout, its universal mapping API, and proofs that
   the glued carrier is Hausdorff and second countable. It does not prove that
   the carrier is locally Euclidean with boundary or smoothly compatible
   across the seam, and it does not construct smooth cobordism composition.
2. QFMT must consume CMCM through a pinned Lake/Git dependency (or a
   provenance-equivalent read-only checkout). It must not copy
   `RequestProject/*.lean`, `Ribbon.lean`, generated `.olean` files, or a
   tarball snapshot into this repository.
3. New QFMT-specific theorems belong to one canonical package under
   `formal/`. Experiment code may reference theorem names and exact commits,
   but must not maintain a second Lean source tree.
4. The string-theory branch may reuse CMCM's monoidal, symmetric, Frobenius,
   surface, and ribbon APIs only after recording a new exact integration pin.
   The current CMCM source is not defect-decorated: it has no sigma-model
   phase regions, T-duality line defects, junction labels, or RR-field
   semantics. Those structures and their comparison theorem must be
   constructed rather than inferred from `TQFT2d` packaging.
5. An Aristotle archive is an untrusted proposed patch. Integrate only the
   intended source diff, rebuild under the exact package pins, scan for
   admissions and unsafe axioms, audit theorem meaning, and retain task and
   archive hashes.
6. External search tools may generate certificates. Their results enter the
   evidence chain only after the pinned checker accepts the exact artifact.
   PyZX equivalence and reproducible Aer simulation may earn **Verified
   computation**, not **Lean-verified** or **Experimental**, through
   documentation alone. **Experimental** is reserved here for registered
   observations of a physical device or system with uncertainty analysis;
   hardware data are not Lean proofs.
7. Each release records the QFMT commit, all upstream commits, lockfiles,
   tool-version output, certificate hashes, and (when applicable) raw
   experimental provenance. Dirty working trees are not release inputs.

## Pin-change protocol

A pin update is a scientific change, not housekeeping. It requires a dedicated
commit or pull request that records:

1. old and new versions/commits and the reason for the change;
2. regenerated lockfiles without unrelated dependency drift;
3. full Lean, document, checker, and deterministic reference-test results;
4. headline axiom audits and semantic statement review;
5. changed artifact hashes and any changed numerical/circuit output; and
6. an explicit statement that no experimental result was silently recomputed
   under the new stack.

Until those gates pass, the previous pin remains authoritative.
