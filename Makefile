TECTONIC ?= tectonic
UV ?= uv
TECTONIC_BUNDLE ?= https://relay.fullyjustified.net/default_bundle_v33.tar
TECTONIC_BUNDLE_DIGEST := 6ffe055852f8faf66c0acbe1a7fb27f87b869a90bad1204f3bf4d9683f597c7c
TECTONIC_BUNDLE_CACHE_KEY := https,58,,47,,47,relay.fullyjustified.net,47,default_bundle_v33.tar
SOURCE_DATE_EPOCH ?= 1784937600
SOURCE := QFMT_Project_Plan.tex
PDF := QFMT_Project_Plan.pdf

.PHONY: all toolchain pdf formal axioms python-lock pre-gate spec rung0 rung1-python rung1 topological-charge-gluing quantum-double-label-prepass finite-sewing-prepass weyl-quantization-prepass weyl-basis-prepass selected-cm-arithmetic-prepass clean

all: rung1

toolchain:
	@test "$$($(TECTONIC) --version)" = "Tectonic 0.16.9"
	@test "$$($(UV) --version | cut -d ' ' -f 1-2)" = "uv 0.11.32"
	@$(UV) run --frozen python -c 'import platform; assert platform.python_version() == "3.12.12"'
	@CACHE_DIR="$$($(TECTONIC) -X show user-cache-dir)"; test "$$(cat "$$CACHE_DIR/hashes/$(TECTONIC_BUNDLE_CACHE_KEY)")" = "$(TECTONIC_BUNDLE_DIGEST)"

pdf:
	SOURCE_DATE_EPOCH=$(SOURCE_DATE_EPOCH) $(TECTONIC) --only-cached --bundle $(TECTONIC_BUNDLE) $(SOURCE)

formal:
	cd formal && lake build

axioms:
	cd formal && lake env lean QFMT/AxiomAudit.lean

python-lock:
	$(UV) lock --check
	$(UV) sync --frozen
	$(UV) run --frozen python -VV

pre-gate:
	$(UV) run --frozen python scripts/validate_rung1.py --allow-pending

spec:
	$(UV) run --frozen python scripts/validate_rung1.py

rung0: toolchain pdf formal axioms python-lock
	$(UV) run --frozen python scripts/validate_rung0.py --allow-pending

rung1-python:
	$(UV) run --frozen python models/elliptic/reference.py --check models/elliptic/reference_vectors.json
	$(UV) run --frozen python -m pytest models/elliptic/tests
	$(UV) run --frozen python models/selected_cm_arithmetic/check_local_data.py --check models/selected_cm_arithmetic/local_data.json
	$(UV) run --frozen python -m pytest models/selected_cm_arithmetic/tests

rung1: rung0 rung1-python spec

topological-charge-gluing:
	cd formal && lake env lean QFMT/TopologicalChargeGluing.lean
	cd formal && lake build QFMT.TopologicalChargeGluing
	cd formal && lake env lean QFMT/AxiomAudit.lean
	$(UV) run --frozen python scripts/validate_rung1.py

quantum-double-label-prepass:
	cd formal && lake env lean QFMT/QuantumDoubleLabels.lean
	cd formal && lake build QFMT.QuantumDoubleLabels
	cd formal && lake env lean QFMT/AxiomAudit.lean
	$(UV) run --frozen python models/quantum_double/enumerate_labels.py --verify-all-small
	$(UV) run --frozen python -m pytest models/quantum_double/tests
	$(UV) run --frozen python scripts/validate_quantum_double_prepass.py

finite-sewing-prepass:
	cd formal && lake env lean QFMT/FiniteConvolutionSewing.lean
	cd formal && lake env lean QFMT/FiniteWeylSewing.lean
	cd formal && lake build QFMT.FiniteConvolutionSewing
	cd formal && lake build QFMT.FiniteWeylSewing
	cd formal && lake env lean QFMT/AxiomAudit.lean
	$(UV) run --frozen python scripts/validate_rung1.py --allow-pending

weyl-quantization-prepass:
	cd formal && lake env lean QFMT/FiniteWeylQuantization.lean
	cd formal && lake build QFMT.FiniteWeylQuantization
	cd formal && lake env lean QFMT/AxiomAudit.lean
	$(UV) run --frozen python scripts/validate_rung1.py --allow-pending

weyl-basis-prepass:
	cd formal && lake env lean QFMT/FiniteWeylBasis.lean
	cd formal && lake build QFMT.FiniteWeylBasis
	cd formal && lake env lean QFMT/AxiomAudit.lean
	$(UV) run --frozen python scripts/validate_rung1.py --allow-pending

selected-cm-arithmetic-prepass:
	cd formal && lake env lean QFMT/SelectedCMArithmetic.lean
	cd formal && lake build QFMT.SelectedCMArithmetic
	cd formal && lake env lean QFMT/AxiomAudit.lean
	$(UV) run --frozen python models/selected_cm_arithmetic/check_local_data.py --check models/selected_cm_arithmetic/local_data.json
	$(UV) run --frozen python -m pytest models/selected_cm_arithmetic/tests
	$(UV) run --frozen python scripts/validate_selected_cm_arithmetic.py --allow-pending

clean:
	$(TECTONIC) -X clean
