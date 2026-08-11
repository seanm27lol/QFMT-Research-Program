# QFMT Claim Ledger

Version: 1.3

Specification: [`../QFMT-SPEC.md`](../QFMT-SPEC.md)

## Status policy

Every material claim has exactly one status:

- **Lean-verified**
- **Verified computation**
- **Experimental**
- **Conjecture**
- **Speculation**

The status describes evidence present in this repository, not general
acceptance in the literature. Definitions and benchmark decisions are not
claims. Literature references establish provenance only. A claim is upgraded
only when its complete upgrade gate is satisfied; a partial artifact does not
change the label.

Ledger version 0.2 has four **Lean-verified** claims:
`QFMT-SCAFFOLD-001` for coordinate reduction, `QFMT-GEOMODEL-001` for the
coefficient-level nonsingular Weierstrass model, `QFMT-MAT-001` for the
integral matrix algebra, and `QFMT-FINCALC-001` for the modular coordinate
algebra. It has two narrow **Verified computation** claims:
`QFMT-TOOL-001` for the Rung-0 reproducibility audit and
`QFMT-CHECK-001` for the independent exact Rung-1 checker. It has no
**Experimental** claim. These results do not upgrade the unconstructed
scheme-theoretic, numerical-\(K\), Fourier--Mukai, anyon, defect, or physical
bridges.

Ledger version 0.3 registers a parallel string-theory branch inspired by
primary T-duality/Fourier--Mukai sources. It registered
`QFMT-COHFM-001` as a precise cohomological kernel **Conjecture**.
`QFMT-STDEF-001`, `QFMT-RRFM-001`, and
`QFMT-CMCMDEF-001` remain **Speculation** until their exact sigma-model,
RR-field, and decorated-bordism types are frozen. Registering these targets
does not promote any existing finite or physical claim.

Ledger version 0.4 registers a literature-audited categorified-Langlands
horizon. `QFMT-QTORUS-001` and `QFMT-CATDEC-001` remain **Speculation** until
an exact quantum algebra/invariant comparison and an exact
categorified-theory/shadow comparison, respectively, are frozen. Their
registration distinguishes genuine quantum-Fourier constructions from the
quantum-computing QFT and does not promote any existing claim.

Ledger version 0.5 records the **Abelian QFM Corridor** preview.
`QFMT-COHFM-001` is upgraded to **Lean-verified** for its exact integral
exterior-algebra statement. New narrow claims `QFMT-QTORUS-ALG-001` and
`QFMT-FINDFT-001`, and `QFMT-CMCMFIN-001` record, respectively, the local
twisted-Laurent algebra automorphism, algebraically normalized finite
DFT/Weyl conjugation, and its phase-forgetting finite diagonal Frobenius
shadow. None upgrades the broader `QFMT-QTORUS-001`,
`QFMT-CATDEC-001`, `QFMT-FM-001`, or any operational/topological claim.
Rung 1 remains `RECLASSIFY`, and Rung 2 remains locked.

Ledger version 0.6 adds `QFMT-FINQFT-001`. For every nonzero modulus, the
positive-exponent \(1/\sqrt n\) Fourier matrix on the explicit cyclic Hilbert
space is now proved unitary and its bundled linear isometry obeys the exact
phased Weyl conjugation law. This is a narrow finite-register operational
certificate. It does not by itself construct the selected quantum-double label
encoding, comparison square, circuit, hardware realization, topological
defect, or geometric Fourier--Mukai provenance; it does not upgrade
`QFMT-REAL-001`, change the Rung-1 decision, or unlock Rung 2.

Ledger version 0.7 records the independently typed cyclic quantum-double
label algebra as a parallel, non-promoting prepass.  New claims
`QFMT-QDLABEL-001`, `QFMT-QDMODDATA-001`, and `QFMT-QDCOORD-001` are
Lean-verified; `QFMT-QDCHECK-001` is a verified exact computation.
`QFMT-ODD-001` and the label-level scalar statement `QFMT-ANY-001` are
upgraded as corollaries.  The proved scalar is mutual monodromy, not a
categorical braiding.  `QFMT-FIN-001`, `QFMT-CMP-001`, `QFMT-LAB-001`,
`QFMT-ODDSEM-001`, and all wall/physical claims retain their prior status.
Rung 1 remains `RECLASSIFY`, and Rung 2 remains locked.

Ledger version 0.8 adds `QFMT-NUMBRIDGE-001`. Given supplied additive
rank--degree coordinate equivalences, a supplied additive transform, and its
two generator images, the full induced signed quarter-turn and every finite
reduction triangle are Lean-verified. The hypotheses are explicit data, not
constructions of numerical \(K\)-groups or the Poincaré transform.
`QFMT-NUM-001` and `QFMT-FM-001` remain **Conjecture**, Rung 1 remains
`RECLASSIFY`, and Rung 2 remains locked. The CMCM revision pinned by that
release also constructed a compact topological seam pushout, but had not yet
established the separation and countability properties supplied by the 0.9
pin and did not define smooth cobordism composition.

Ledger version 0.9 adds `QFMT-CMCMGLUE-001`. At the new exact CMCM pin,
continuous modular-charge fields on the compact Hausdorff second-countable
seam pushout are equivalent to seam-compatible fields on its pieces. Sewing
is equivariant for the finite Poincaré quarter-turn and compatible with
integral-to-modular reduction, including the infinite `ZMod 0` edge case.
This is a narrow discrete-field topological sewing theorem, not smooth
bordism gluing, factorization homology, a defect or state-space TQFT, the
geometric Fourier--Mukai transform, or the program's topological certificate.
No existing claim is promoted: Rung 1 remains `RECLASSIFY`, and Rung 2
remains locked.

Ledger version 1.0 adds a parallel finite spectral branch.
`QFMT-FINEIG-001`, `QFMT-FINSPEC-001`, and `QFMT-FINTRACE-001` are
**Lean-verified**, respectively, for exact finite translation eigenstates,
Fourier diagonalization of cyclic convolution with Hermitian-kernel reality,
and finite characteristic-polynomial/determinant/trace formulas. The kernel
is an arbitrary function on the finite additive cyclic group; none of these
claims gives it arithmetic provenance, identifies a Hecke or Frobenius
operator, proves Weil's explicit formula, constructs an analytic
Hilbert--Pólya operator, or locates an \(L\)-function zero. Rung 1 remains
`RECLASSIFY`, and Rung 2 remains locked.

Ledger version 1.1 adds `QFMT-WEYLQUANT-001`. The ordered finite Weyl maps
now bundle as complex-linear endomorphisms; a linear phase-space synthesis
map recovers each labeled Weyl operator from its delta coefficient and sends
the defined cocycle-twisted convolution to operator composition. This does
not prove a Weyl basis, independence or spanning, injectivity, surjectivity,
an algebra/quantization equivalence, CMCM state assignment, geometric
excision, physical semantics, arithmetic provenance, or a Hilbert--Pólya
identification. No rung decision changes.

Ledger version 1.2 adds `QFMT-WEYLBASIS-001`. A matrix-entry Fourier
inversion formula now recovers every phase-space coefficient, proving that
finite Weyl synthesis is bijective and supplies a complex-linear equivalence
and basis of the full endomorphism space. Twisted convolution is consequently
associative and unital. This does not bundle an algebra equivalence or prove
star-algebra, positivity, circuit, CMCM state-assignment, geometric,
arithmetic, or Hilbert--Pólya semantics. No rung decision changes.

Ledger version 1.3 adds `QFMT-CMARITH-001`. For the frozen integral equation
\(y^2=x^3-x\), exact finite-field enumeration now defines the good-prime
trace; unit-coordinate scalings preserve it, and its integral local companion
matrix has the expected trace, determinant, characteristic polynomial, local
determinant identity, and explicit four-term two-state Weyl synthesis. This is
an independently arithmetic finite local pilot. It is not a cohomological
Frobenius or Hecke operator, global Euler product, explicit formula,
self-adjoint Hilbert--Pólya operator, or zero-spectrum result. No rung decision
changes.

## Ledger

| Stable ID | Exact claim | Status | Current evidence artifact | Dependencies | Falsification or upgrade gate |
|---|---|---|---|---|---|
| `QFMT-GEO-001` | The cubic \(y^2z=x^3-xz^2\) with \(O=[0:1:0]\) is the selected smooth projective elliptic curve over \(\mathbb C\), with the stated principal polarization and normalized Poincaré bundle. | **Conjecture** | Partial only: `formal/QFMT/EllipticGeometry.lean` verifies the nonsingular coefficient model; `spec/RUNG1_GEOMETRY_AUDIT.md` records the missing scheme, polarization, and Poincaré-bundle construction | none | **Falsify:** singularity, wrong origin, or failed normalization. **Upgrade:** named Lean theorem(s), or a deterministic exact algebraic checker plus reviewed construction of the remaining geometric data. |
| `QFMT-GEOMODEL-001` | The complex Weierstrass equation with coefficients \(a_1=a_2=a_3=a_6=0,\ a_4=-1\) has discriminant \(64\) and satisfies Mathlib's `WeierstrassCurve.IsElliptic`. | **Lean-verified** | `QFMT.selectedEllipticCurve_discriminant`, `QFMT.selectedEllipticCurve_discriminant_ne_zero`, and `QFMT.selectedEllipticCurve_isElliptic` in `formal/QFMT/EllipticGeometry.lean`; axiom audit in `formal/AXIOM_AUDIT.md` | none | **Falsify/downgrade:** pinned build or axiom audit fails, coefficients change, or the theorem is represented as the stronger scheme/polarization claim `QFMT-GEO-001`. |
| `QFMT-NUM-001` | Rank and degree descend to, and jointly give, the selected isomorphisms \(N(E)\simeq\mathbb Z^2\) and \(N(\widehat E)\simeq\mathbb Z^2\). | **Conjecture** | Theorem card only: `QFMT-SPEC.md §8`; no local proof artifact | `QFMT-GEO-001` | **Falsify:** numerical equivalence retains an additional class or identifies distinct rank--degree pairs. **Upgrade:** exact Lean theorem or reviewed deterministic calculation from a precise presentation of numerical \(K_0\). |
| `QFMT-NUMBRIDGE-001` | For supplied additive equivalences \(K\simeq\mathbb Z^2\) and \(\widehat K\simeq\mathbb Z^2\) and a supplied additive map \(T:K\to\widehat K\), the generator images \((1,0)\mapsto(0,-1)\) and \((0,1)\mapsto(1,0)\) determine the full induced signed quarter-turn and its finite reduction triangles. | **Lean-verified** | `QFMT.inducedRankDegreeAction_eq_numericalPoincare_of_basis`, `QFMT.conditional_numericalPoincare_triangle`, and `QFMT.conditional_finitePoincare_triangle` in `formal/QFMT/ConditionalNumericalBridge.lean`; focused pinned build and standard-axiom audit | supplied coordinate equivalences, supplied transform, and the two generator-image hypotheses | **Falsify/downgrade:** a theorem fails under the pins, gains a forbidden dependency, or is advertised as constructing one of its inputs. It cannot upgrade `QFMT-NUM-001`, `QFMT-FM-001`, or `QFMT-FIN-001`: no numerical \(K\)-group, Poincaré kernel, or geometric transform is constructed. |
| `QFMT-FM-001` | For the frozen transform convention and rank--degree column vectors, \(N(\Phi_{\mathcal P})(r,d)=(d,-r)\), with matrix \(\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)\). | **Conjecture** | Source-level convention and sign anchors audited in `spec/RUNG1_GEOMETRY_AUDIT.md`; `QFMT-NUMBRIDGE-001` proves the consequence of supplied coordinates, transform, and generator images, but the induced geometric map and those inputs are not constructed in Lean | `QFMT-GEO-001`, `QFMT-NUM-001` | **Falsify:** either sign anchor gives a different column, or a reviewed convention audit finds a shift/projection mismatch. **Upgrade:** placeholder-free Lean construction of the actual numerical transform and proof of the frozen action, with build, axiom audit, and semantic review. The conditional bridge alone is insufficient. |
| `QFMT-MAT-001` | The defined integral matrix satisfies determinant one, \(S_{\mathrm{FM}}^2=-I\), \(S_{\mathrm{FM}}^4=I\), \(S_{\mathrm{FM}}^{-1}=-S_{\mathrm{FM}}\), and preserves the selected alternating form. | **Lean-verified** | `formal/QFMT/EllipticCharge.lean` and `formal/QFMT/EllipticKernelNumerics.lean`; direct examples; axiom audit in `formal/AXIOM_AUDIT.md` | none; this is matrix algebra about the frozen formula | **Falsify/downgrade:** any theorem fails under the pins, gains a forbidden dependency, or is advertised as a geometric transform theorem. This claim cannot upgrade `QFMT-FM-002`. |
| `QFMT-FM-002` | The reverse normalized Poincaré transform and kernel convolution satisfy the frozen categorical inverse/composite statement, including inversion pullback and cohomological shift; its numerical consequence agrees with the selected matrix convention. | **Conjecture** | `formal/QFMT/EllipticKernelNumerics.lean` verifies only the numerical matrix identities; `spec/RUNG1_GEOMETRY_AUDIT.md` freezes the categorical source statement, but no kernel or natural isomorphism is constructed | `QFMT-GEO-001`, `QFMT-FM-001`, `QFMT-MAT-001` | **Falsify:** the convolution order, reverse kernel, inversion pullback, shift, or induced numerical action differs from the frozen statement. **Upgrade:** construct the kernels/functors and natural isomorphisms, prove the convolution/composite theorem, run Lean and axiom audits where formalized, and perform semantic review. Matrix multiplication alone is insufficient. |
| `QFMT-COHFM-001` | In the frozen ordered integral exterior-algebra model, fiber integration against \(K_F=(1+e_1\wedge\widehat e_1)(1+e_2\wedge\widehat e_2)\) sends \(r+d\omega\) to \(d-r\widehat\omega\). | **Lean-verified** | `QFMT.PoincareCohomology.transform_one`, `transform_omega`, `transform_sourceEvenClass`, and `transform_eq_numericalPoincareMatrix` in `formal/QFMT/PoincareCohomology.lean`; focused pinned build and standard-axiom audit | none; it is an invariant-cohomology precursor | **Falsify/downgrade:** a focused or full pinned build fails, a forbidden dependency appears, or the determinant-minor/fiber-integration definitions no longer imply the stated sign. This exact model theorem cannot by itself upgrade `QFMT-FM-001`: the geometric Poincaré bundle, GRR/Chern-character comparison, derived transform, and numerical \(K\)-group remain unconstructed. |
| `QFMT-SCAFFOLD-001` | For the coordinate structures and maps defined in `formal/QFMT/Specification.lean`, reduction modulo every \(n\) commutes with the defined formula \((r,d)\mapsto(d,-r)\). | **Lean-verified** | `QFMT.reduceCharge_numericalPoincareAction` in `formal/QFMT/Specification.lean`; direct Lean 4.28/Mathlib v4.28 compile passes; axiom audit: `[propext, Quot.sound]` | none; this is about defined coordinates only | **Falsify/downgrade:** the exact file fails the pinned build, gains a forbidden admission, or its statement changes. This claim cannot upgrade `QFMT-FM-001` or `QFMT-FIN-001` without a separate geometric/numerical bridge theorem. |
| `QFMT-TOOL-001` | The exact lock resolution, selected tool versions, and named reproducibility/build checks recorded for rung 0 produced the results stated in the toolchain audit and gate. | **Verified computation** | `TOOLCHAIN.md`, lockfiles, and `reviews/rung-0-gate.md`; deterministic version, lock, document-build, Lean-build/source-audit, and structural-check outputs recorded there | the exact audited files, hashes, commands, and host/tool versions named by those artifacts | **Falsify/downgrade:** a recorded command/output is inaccurate, the locks or hashes differ, or the checks fail to reproduce under the stated environment. Re-run the full audit after every pin change. This claim cannot upgrade any mathematical, compiler-semantic, physical, or experimental claim. |
| `QFMT-FIN-001` | The numerical action induced by the selected geometric transform descends to \(\overline N_2(E)\to\overline N_2(\widehat E)\) and is exactly \((\bar r,\bar d)\mapsto(\bar d,\bar r)\). | **Conjecture** | `formal/QFMT/EllipticFiniteDescent.lean` verifies descent only for the explicitly defined coordinate map; the missing `QFMT-FM-001` bridge is recorded in `spec/RUNG1_GEOMETRY_AUDIT.md` | `QFMT-FM-001` | **Falsify:** quotient descent fails or any truth-table row differs. **Upgrade:** construct the geometric induced action, identify it with the verified coordinate map, and rerun the Lean and semantic gates. |
| `QFMT-FINCALC-001` | For every Mathlib modulus \(n\), the defined modular action \((r,d)\mapsto(d,-r)\) has the proved inverse and fourth-power laws, preserves the reduced alternating form, and is compatible with integral reduction; `n=0` is infinite and `n=1` is trivial. | **Lean-verified** | `formal/QFMT/EllipticCharge.lean`, `formal/QFMT/EllipticFiniteDescent.lean`, and `formal/QFMT/EllipticChargeExamples.lean`; axiom audit in `formal/AXIOM_AUDIT.md` | `QFMT-SCAFFOLD-001`, `QFMT-MAT-001` | **Falsify/downgrade:** a pinned Lean theorem or edge case fails, or finite operational semantics is attributed to `n=0` or `n=1`. This coordinate claim does not upgrade `QFMT-FIN-001`. |
| `QFMT-CHECK-001` | The independent exact Python implementation agrees with the frozen vectors and passes the recorded exhaustive modular and reduction checks for the selected coordinate action. | **Verified computation** | `models/elliptic/reference.py`, `reference_vectors.json`, tests, and reproduction instructions in `models/elliptic/CHECKS.md`; gate output in `reviews/rung-1-gate.md` | exact checked files and pinned Python environment | **Falsify/downgrade:** a frozen vector, exhaustive law, lock, source hash, or recorded output fails to reproduce. This computation cannot establish Fourier--Mukai provenance. |
| `QFMT-ODD-001` | For every nonzero \(n\), \(q_n(e,m)=\zeta_n^{em}\) and \(S_n(e,m)=(m,-e)\) satisfy \(q_n(S_nx)=q_n(x)^{-1}\); for every \(n>2\), \(x=(1,1)\) witnesses failure of \(q_n\)-preservation. | **Lean-verified** | `QFMT.quantumDoubleQuarterTurn_twist` and `quantumDoubleQuarterTurn_does_not_preserve_twist` in `formal/QFMT/QuantumDoubleLabels.lean`; exact-exponent corroboration in `models/quantum_double/enumerate_labels.py` | `QFMT-QDMODDATA-001` | **Falsify/downgrade:** the inverse-twist theorem, quantified \(n>2\) witness, focused build, axiom audit, or frozen convention fails. This algebra does not select the categorical semantics in `QFMT-ODDSEM-001`. |
| `QFMT-ODDSEM-001` | The inverse-twist odd-\(n\) action has a correct categorical interpretation as an anti-braided, orientation-reversing, opposite-theory, or other precisely selected target. | **Speculation** | Semantic alternatives only: `QFMT-SPEC.md §§2.4,8`; no category, functor, or compatibility statement selected | `QFMT-ODD-001` plus future categorical input | **Falsify:** a proposed interpretation is ill-typed or fails its declared coherence/twist law. Upgrade to `Conjecture`: freeze one exact source category, target category, functor/defect, variance, and compatibility theorem. The algebraic claim alone does not upgrade this status. |
| `QFMT-QDLABEL-001` | For every nonzero \(n\), replacing the first modular coordinate by Mathlib's positive-exponent additive character gives an additive equivalence `FiniteCharge n ≃+ QuantumDoubleLabel n`; the label space has \(n^2\) elements, and the transported quarter-turn preserves vacuum, fusion, and duals, squares to negation, and has fourth power one. | **Lean-verified** | `QFMT.electricCharacterEquiv_apply`, `finiteChargeToQuantumDoubleLabel`, `quantumDoubleLabel_card`, `quantumDoubleQuarterTurn_vacuum`, `quantumDoubleQuarterTurn_fusion`, `quantumDoubleQuarterTurn_dual`, `quantumDoubleQuarterTurn_sq`, and `quantumDoubleQuarterTurn_fourth` in `formal/QFMT/QuantumDoubleLabels.lean` | `QFMT-FINCALC-001` for the transported coordinate action | **Falsify/downgrade:** the actual-character equivalence, cardinality, additive law, order law, focused build, or axiom audit fails. This label algebra does not construct a representation category, geometric quotient, wall, or Hilbert-space encoding. |
| `QFMT-QDMODDATA-001` | For the frozen character convention, the transported quarter-turn sends the ordered scalar to the swapped inverse and inverts twist and mutual monodromy; at \(n=2\) it is involutive and preserves twist and mutual monodromy, while every \(n>2\) has explicit twist and monodromy nonpreservation witnesses. | **Lean-verified** | `QFMT.quantumDoubleQuarterTurn_orderedPhase`, `quantumDoubleQuarterTurn_twist`, `quantumDoubleQuarterTurn_monodromy`, the modulus-two preservation theorems, and the all-\(n>2\) obstruction theorems in `formal/QFMT/QuantumDoubleLabels.lean`; semantic review in `reviews/quantum-double-label-prepass-gate.md` | `QFMT-QDLABEL-001` | **Falsify/downgrade:** a phase convention, inverse law, boundary theorem, witness, focused build, or axiom audit fails. Mutual monodromy is a scalar double-braiding table, not a constructed categorical braiding. |
| `QFMT-QDCOORD-001` | The explicitly defined modular coordinate action commutes with the actual-character label equivalence, and its Weyl-intertwining coefficient \(\chi(em)\) equals the twist scalar of the corresponding operator-index label. | **Lean-verified** | `QFMT.finiteChargeToQuantumDoubleLabel_poincare` and `finiteFourierWeylPhase_eq_quantumDoubleTwist` in `formal/QFMT/QuantumDoubleLabels.lean` | `QFMT-FINCALC-001`, `QFMT-FINDFT-001`, `QFMT-QDLABEL-001` | **Falsify/downgrade:** the coordinate square or scalar identity fails. This is not `QFMT-CMP-001`: no geometric transform or numerical-\(K\) quotient occurs. It is not a state/register equivalence because the Fourier Hilbert space has dimension \(n\) while the label inventory has \(n^2\) elements. |
| `QFMT-QDCHECK-001` | The exact exponent checker reproduces the retained modulus-two fusion, dual, rotation, twist, and mutual-monodromy tables and exhaustively verifies the declared laws for moduli 1 through 8, including all recorded boundary witnesses. | **Verified computation** | `models/quantum_double/enumerate_labels.py`, tests, and `reference_tables/quantum_double_n2.json` with SHA-256 `a152f9c082515886a5c684ed7905d4c0b154f075f2f55a6bca933bf87a684372`; reproduction report in `reviews/quantum-double-label-prepass-gate.md` | exact retained checker source, table, and pinned Python environment | **Falsify/downgrade:** the hash, canonical table, exact checker, tests, or recorded counts fail. Exact exponent enumeration cannot establish categorical or geometric provenance. |
| `QFMT-ANY-001` | At \(n=2\), the transported map \(W_{\mathrm{EM}}(\chi_e,m)=(j(m),j^{-1}(\chi_e))\) is an involutive fusion-label automorphism fixing vacuum and composite, exchanging electric and magnetic labels, and preserving the frozen twist and mutual-monodromy scalar tables. | **Lean-verified** | Modulus-two theorems in `formal/QFMT/QuantumDoubleLabels.lean` plus the retained four-label table and exact checker in `models/quantum_double/` | `QFMT-QDLABEL-001`, `QFMT-QDMODDATA-001`, `QFMT-QDCHECK-001` | **Falsify/downgrade:** failure on any label, fusion pair, twist value, or mutual-monodromy pair. This claim is label-level modular data, not a braided tensor autoequivalence or domain wall. |
| `QFMT-CMP-001` | The finite Fourier--Mukai shadow and electric--magnetic label permutation satisfy \(\iota_{\widehat E}\circ\overline\Phi_{\mathcal P}=W_{\mathrm{EM}}\circ\iota_E\). | **Conjecture** | The coordinate-to-label analogue and four-label table are checked by `QFMT-QDCOORD-001` and `QFMT-QDCHECK-001`; the geometric map \(\overline\Phi_{\mathcal P}\) is still absent | `QFMT-FIN-001`, `QFMT-ANY-001` | **Falsify:** one side is ill-typed or any truth-table row differs. **Upgrade:** construct the geometric finite action, identify it with the verified coordinate map, prove the extensional square, and retain the deterministic table. The coordinate square alone is insufficient. |
| `QFMT-LAB-001` | The linear extension of \(W_{\mathrm{EM}}\) is a unitary permutation on the formal label Hilbert space \(\ell^2(A_2)\). | **Conjecture** | Theorem card only: `QFMT-SPEC.md §8` | `QFMT-ANY-001` | **Falsify:** the matrix is not a bijective permutation or fails \(U^\dagger U=I\). **Upgrade:** Lean-verified finite-dimensional theorem or deterministic exact matrix certificate. The result must retain “label-register” scope. |
| `QFMT-REAL-001` | The finite label comparison admits an explicit operational encoding and a unitary, isometric, or CPTP process satisfying the frozen operational square or channel equation. | **Speculation** | Operational contracts only: `QFMT-SPEC.md §§6.1,8,9`; no encoding or process | `QFMT-CMP-001`, `QFMT-LAB-001` | **Falsify:** no type-correct encoding exists, the process is not of its declared unitary/isometric/CPTP type, or the operational square/bound fails. Upgrade to `Conjecture`: freeze exact Hilbert spaces, encoding maps, process, input domain, equality/norm, and theorem. This claim has no topological-wall content. |
| `QFMT-DEFECT-001` | The selected \(D(\mathbb Z_2)\) phase admits a genuine invertible categorical/topological defect whose coherent action on simple labels is \(W_{\mathrm{EM}}\). | **Speculation** | Categorical-defect contract only: `QFMT-SPEC.md §§6.2,8`; no defect category, wall object, or coherence theorem | `QFMT-CMP-001`, `QFMT-ANY-001` plus a precise \(D(\mathbb Z_2)\) categorical phase | **Falsify:** no such typed defect exists or its fusion/coherence/braiding/twist action differs. Upgrade to `Conjecture`: freeze the phase/category, defect hom-category, wall object, invertibility data, and induced-action theorem. An operational circuit or label permutation is insufficient. |
| `QFMT-STDEF-001` | A selected worldsheet line defect constructed from frozen correspondence-space and line-bundle data satisfies the required sigma-model topological-defect equations and implements the selected T-duality. | **Speculation** | Research contract and initial primary-source boundary in `spec/STRING_T_DUALITY_BRANCH.md`; exact local sigma-model types and the planned source audit are not yet frozen | future completed string-theory source audit | **Falsify:** the source hypotheses fail, the defect equations are ill-typed, or the interface does not implement the selected duality. Upgrade to `Conjecture`: freeze one exact source, target, correspondence, defect object, regularity hypotheses, equations, and proposition. This is not the anyon-wall claim `QFMT-DEFECT-001`. |
| `QFMT-RRFM-001` | The selected sigma-model defect induces a precisely typed RR-field pull--kernel--push Fourier--Mukai transformation with frozen twist, grading, orientation, signs, and normalization. | **Speculation** | Intended shape and initial source boundary in `spec/STRING_T_DUALITY_BRANCH.md`; the exact RR source and target complexes and planned source audit are not yet frozen | `QFMT-STDEF-001` plus future completed source audit | **Falsify:** the twisted differential, degree, pushforward, sign, or normalization comparison fails. Upgrade to `Conjecture`: freeze the exact RR objects and equality. The cited differential-form result does not establish a K-theoretic/derived lift or a quantum gate. |
| `QFMT-CMCMDEF-001` | A defect-decorated extension of the pinned CMCM cobordism source admits a packaged theory in which the selected T-duality defect has the declared cohomological or RR-field action. | **Speculation** | Integration contract only in `spec/STRING_T_DUALITY_BRANCH.md`; the pinned CMCM source provides tangent-orientation, topological-boundary, chosen-collar compatibility, and a compact Hausdorff second-countable `TopCat` seam pushout with exact identification/descent laws, but no defect decorations, collar-existence theorem, local-Euclidean/smooth structure on the pushout, smooth composition, or geometric cobordism category | `QFMT-STDEF-001` or `QFMT-RRFM-001`, plus a newly defined decorated source | **Falsify:** required region/line/junction data, gluing, or comparison cannot be typed. Upgrade to `Conjecture`: pin CMCM and define the decorated source, target, defect label, functor, and charge-action proposition. A regular topological pushout and existing `TQFT2d` packaging are insufficient. |
| `QFMT-QTORUS-ALG-001` | For a commutative ring \(R\) and a unit \(q\), the project-local finite-support twisted Laurent algebra on \(\mathbb Z^2\), with \(e_{(a,b)}e_{(c,d)}=q^{-bc}e_{(a+c,b+d)}\), has an \(R\)-algebra automorphism \(e_{(a,b)}\mapsto q^{ab}e_{(b,-a)}\); it sends \(U\) to \(e_{(0,-1)}\), sends \(V\) to \(U\), and its fourth power is the identity. | **Lean-verified** | `QFMT.QuantumTorus.U_mul_V`, `quantumFourier`, `quantumFourier_monomial`, `quantumFourier_U`, `quantumFourier_V`, and `quantumFourier_fourth` in `formal/QFMT/QuantumTorus.lean`; focused pinned build and standard-axiom audit | none; this is the explicitly defined project-local algebra | **Falsify/downgrade:** associativity, cocycle compatibility, invertibility, a generator image, or the fourth-power theorem fails under the pins. This claim does not identify the algebra with a Brochier--Jordan elliptic double, a factorization-homology value, a finite-dimensional Hilbert-space QFT, or a physical process. |
| `QFMT-FINDFT-001` | For every nonzero modulus \(n\), Mathlib's algebraically normalized positive-exponent inverse DFT on complex functions over \(\mathbb Z/n\mathbb Z\) satisfies \(F(U_aV_b)F^{-1}=\chi(ab)U_bV_{-a}\); the generator laws hold at \(n=2,3\), and a coefficient \(c\) with \(2c=-1\) exists for odd \(n\) but not for even \(n\). | **Lean-verified** | `QFMT.finiteFourier_weyl_intertwining`, `finiteFourier_conj_weyl`, `finiteFourier_conj_U`, `finiteFourier_conj_V`, the modulus-two/three benchmarks, `oddPhaseCoefficient_spec`, and `even_no_phaseCoefficient` in `formal/QFMT/FiniteFourier.lean`; focused pinned build | `QFMT-FINCALC-001` for the shared coordinate action | **Falsify/downgrade:** the character phase, conjugated exponents, benchmark signs, or odd/even arithmetic fails under the pins. This is an exact finite linear-algebra result; no unitary normalization, physical encoding, circuit, defect, or hardware implementation is claimed. |
| `QFMT-FINQFT-001` | For every nonzero modulus \(n\), the positive-exponent \(1/\sqrt n\) Fourier matrix on `EuclideanSpace ℂ (ZMod n)` is unitary; its bundled linear-isometry equivalence preserves norms and inner products and conjugates the transported ordered Weyl maps by \(F(U_aV_b)F^{-1}=\chi(ab)U_bV_{-a}\). | **Lean-verified** | `QFMT.normalizedFiniteFourierMatrix_conjTranspose_mul`, `normalizedFiniteFourierMatrix_mem_unitaryGroup`, `unitaryFiniteFourier_norm`, `unitaryFiniteFourier_inner`, and `unitaryFiniteFourier_conj_weyl` in `formal/QFMT/FiniteFourierUnitary.lean`; focused pinned build and standard-axiom audit | `QFMT-FINDFT-001` for the established algebraic Weyl law and `QFMT-FINCALC-001` for the charge action | **Falsify/downgrade:** the normalization, unitary identity, norm/inner-product law, central phase, or conjugated exponents fail under the pins. This is a narrow finite-cyclic-register operational certificate; it does not construct the selected \(D(\mathbb Z_2)\) label register, label-to-state encoding, comparison square, compiled circuit, hardware process, physical defect, topological protection, or geometric Fourier--Mukai provenance, and it does not upgrade `QFMT-REAL-001`. |
| `QFMT-FINEIG-001` | For every nonzero modulus \(n\), the normalized Fourier image of the delta state at \(a\) is a nonzero state with value \(n^{-1/2}\chi(ak)\) at \(k\), and every pure translation `finiteHilbertWeyl b 0` acts on it by the eigenvalue \(\chi(ba)\). | **Lean-verified** | `QFMT.finiteFourierCharacterState_apply`, `finiteFourierCharacterState_ne_zero`, and `finiteFourierCharacterState_translation_eigenstate` in `formal/QFMT/FiniteFourierEigenstates.lean`; the proof transports the already verified Weyl intertwining law | `QFMT-FINQFT-001` | **Falsify/downgrade:** the state is zero, the positive-exponent eigenvalue or translation convention changes, a focused build or axiom audit fails, or the result is advertised as a Hecke/Frobenius/Fourier--Mukai eigenobject or Hilbert--Pólya eigenstate. |
| `QFMT-FINSPEC-001` | For every nonzero modulus and every complex kernel \(\kappa\) on `ZMod n`, the normalized Fourier matrix diagonalizes \(C_\kappa(x,y)=\kappa(x-y)\) with explicit symbol \(\widehat\kappa(k)=\sum_a\kappa(a)\chi(ak)\), and the associated continuous operator has the corresponding nonzero character eigenvectors; if \(\kappa(-a)=\overline{\kappa(a)}\), then the operator is self-adjoint and every symbol is real. | **Lean-verified** | `QFMT.unitaryFourier_diagonalizes_cyclicConvolution`, `cyclicConvolutionOperator_hasEigenvector`, `cyclicConvolutionOperator_isSelfAdjoint`, `cyclicFourierSymbol_star_eq`, and `cyclicFourierSymbol_im_eq_zero` in `formal/QFMT/FiniteConvolutionSpectrum.lean`; focused pinned build and standard-axiom audit | `QFMT-FINQFT-001` | **Falsify/downgrade:** the diagonalization sign, operator eigenvector, adjoint convention, self-adjointness condition, or reality theorem fails. This is a bounded finite-dimensional continuous operator from an arbitrary kernel, with no arithmetic provenance, unbounded-domain problem, compact-resolvent limit, or analytic Hilbert--Pólya identification. |
| `QFMT-FINTRACE-001` | For every nonzero modulus, cyclic kernel \(\kappa\), scalar \(z\), and natural \(m\), the convolution characteristic polynomial and \(\det(zI-C_\kappa)\) factor over the explicit Fourier symbols, while \(\operatorname{Tr}(C_\kappa^m)=n\kappa^{*m}(0)=\sum_k\widehat\kappa(k)^m\). | **Lean-verified** | `QFMT.cyclicConvolution_charpoly_factorization`, `cyclicConvolution_spectralDeterminant`, `cyclicConvolution_trace_power_return`, `cyclicConvolution_trace_power_spectral`, and `cyclicConvolution_trace_formula` in `formal/QFMT/FiniteConvolutionSpectrum.lean`; focused pinned build and standard-axiom audit | `QFMT-FINSPEC-001` and the project-local cyclic convolution definitions | **Falsify/downgrade:** the factorization, return-amplitude identity, spectral sum, focused build, or axiom audit fails. This ordinary finite determinant/trace identity is not a Fredholm or zeta-regularized determinant, Weil's explicit formula, an Euler factor, or a zero theorem. |
| `QFMT-FINSEW-001` | For every nonzero modulus, cyclic convolution is associative with the delta kernel as a two-sided unit; its translation-invariant matrix and continuous operator send convolution to multiplication and composition, its Fourier symbol sends convolution to pointwise multiplication, and closing a two-kernel composite equals both the sewn return amplitude and the Fourier-symbol pairing. | **Lean-verified** | `QFMT.cyclicConvolution_assoc`, `cyclicDeltaKernel_convolution`, `cyclicConvolution_deltaKernel`, `cyclicConvolutionOperator_convolution`, `cyclicConvolutionOperator_delta`, `cyclicFourierSymbol_convolution`, `cyclicConvolution_trace_composition_return`, and `cyclicConvolution_trace_composition_spectral` in `formal/QFMT/FiniteConvolutionSewing.lean`; focused pinned build and standard-axiom audit | `QFMT-FINSPEC-001`, `QFMT-FINTRACE-001`, and the project-local cyclic convolution definitions | **Falsify/downgrade:** associativity, a unit law, operator order, Fourier multiplication, a closure formula, focused build, or axiom audit fails. This is finite algebraic operator sewing on the `n`-dimensional cyclic state, not sewing of the `n^2`-element finite-charge label space, CMCM's topological seam pushout, a TQFT state assignment, factorization homology, or geometric excision. |
| `QFMT-WEYLCOCYCLE-001` | For every nonzero modulus, the ordered Weyl maps on `FiniteHilbertState n` obey the projective composition law \(W_{a,b}W_{c,d}=\chi(-bc)W_{a+c,b+d}\) with the frozen sign convention. | **Lean-verified** | `QFMT.finiteHilbertWeyl_comp` in `formal/QFMT/FiniteWeylSewing.lean`; focused pinned build and standard-axiom audit | `QFMT-FINDFT-001` and `QFMT-FINQFT-001` | **Falsify/downgrade:** the order, exponent, phase sign, focused build, or axiom audit fails. This theorem only freezes the cocycle prerequisite; it does not construct a Weyl-operator basis, twisted convolution on `FiniteCharge n`, a quantization equivalence, a categorical state assignment, or geometric sewing. |
| `QFMT-WEYLQUANT-001` | For every nonzero modulus, the ordered Weyl maps bundle as complex-linear endomorphisms with the exact cocycle composition law; the linear map `finiteWeylQuantization n : (FiniteCharge n → ℂ) →ₗ[ℂ] Module.End ℂ (FiniteHilbertState n)` sends a delta coefficient to its labeled Weyl endomorphism and sends the defined cocycle-twisted convolution to endomorphism composition. | **Lean-verified** | `QFMT.finiteHilbertWeylLinear_comp`, `finiteWeylQuantization_delta`, and `finiteWeylQuantization_twistedConvolution` in `formal/QFMT/FiniteWeylQuantization.lean`; focused pinned build and standard-axiom audit | `QFMT-FINQFT-001` and `QFMT-WEYLCOCYCLE-001` | **Falsify/downgrade:** linearity, operator order, cocycle phase, delta synthesis, twisted-convolution formula, multiplicativity, focused build, or axiom audit fails. This claim alone is not the later Weyl-basis result `QFMT-WEYLBASIS-001`, and neither claim proves a bundled algebra isomorphism, Hilbert-state encoding of `FiniteCharge n`, circuit/gate semantics, CMCM state assignment, geometric excision, Fourier--Mukai provenance, or arithmetic/Hilbert--Pólya interpretation. |
| `QFMT-WEYLBASIS-001` | For every nonzero modulus, matrix-entry Fourier inversion recovers every phase-space coefficient from its synthesized endomorphism; `finiteWeylQuantization n` is injective and surjective, gives a complex-linear equivalence from `FiniteCharge n → ℂ` to the full endomorphism space, and the ordered Weyl maps form its `FiniteCharge n`-indexed basis. The defined cocycle-twisted convolution is associative with zero-label delta as a two-sided unit. | **Lean-verified** | `QFMT.finiteWeylQuantization_coefficientRecovery`, `finiteWeylQuantization_injective`, `finiteWeylQuantization_surjective`, `finiteWeylQuantizationEquiv`, `finiteWeylBasis`, `finiteWeylBasis_apply`, and the twisted-convolution associativity/unit theorems in `formal/QFMT/FiniteWeylBasis.lean`; focused pinned build and standard-axiom audit | `QFMT-WEYLQUANT-001` and additive-character orthogonality from `QFMT-FINQFT-001` | **Falsify/downgrade:** coefficient recovery, dimension equality, bijectivity, basis value, associativity, a unit law, focused build, or axiom audit fails. This is a finite complex-linear equivalence, not a bundled algebra equivalence, star-algebra/positivity theorem, Hilbert-state encoding of the label set, physical quantization/gate, CMCM state assignment, geometric excision, Fourier--Mukai transform, or arithmetic/Hilbert--Pólya identification. |
| `QFMT-CMARITH-001` | For every odd prime \(p\), the finite-field equation \(y^2=x^3-x\) defines \(a_p=p+1-\#E(\mathbb F_p)\); every unit scaling \((x,y)\mapsto(u^2x,u^3y)\) preserves the affine count and \(a_p\). The integral local companion matrix \(\left(\begin{smallmatrix}0&-p\\1&a_p\end{smallmatrix}\right)\) has trace \(a_p\), determinant \(p\), characteristic polynomial \(X^2-a_pX+p\), and complex determinant \(1-a_pT+pT^2\). Its action on `FiniteHilbertState 2` is exactly the synthesis of the explicit Weyl coefficients \(\tfrac12(a_p,-a_p,1-p,p+1)\), and equivalent scaled presentations produce the same kernel and operator. The exact examples are \(a_3=0,a_5=-2,a_{13}=6\). | **Lean-verified** | `formal/QFMT/SelectedCMArithmetic.lean`, especially `selectedCMScaledAffinePoints_card`, `selectedCMLocalCompanionMatrix_charpoly`, `selectedCMLocalCompanionMatrix_eulerFactor`, `selectedCMLocalCompanionOperator_eq_weylQuantization`, and `selectedCMScaledLocalCompanionOperator_eq`; source card and independent 14-prime exact checker in `models/selected_cm_arithmetic/`; focused/full builds and standard-axiom audit | `QFMT-WEYLBASIS-001` for the reusable Weyl synthesis API; frozen equation/source conventions precede operator construction | **Falsify/downgrade:** presentation invariance, a matrix/local-factor identity, Weyl coefficient, retained example, source fingerprint, independent checker, focused/full build, or axiom audit fails. LMFDB labels, conductor, CM and bad-reduction metadata are source-backed inputs. The bad local factor and completed normalization are frozen conventions. This is neither a cohomological Frobenius or Hecke operator nor a global Euler product, explicit formula, self-adjoint limit, Hilbert--Pólya operator, or zero theorem. |
| `QFMT-CMCMFIN-001` | For every nonzero modulus \(n\), the finite charge rotation relabels the delta basis of CMCM's diagonal Frobenius datum, induces its interpreted algebraic symmetric-theory automorphism, and every connected genus word evaluates to \(n^2\) times the unit identity; the checked \(n=2\) and \(n=3\) values are \(4\) and \(9\). | **Lean-verified** | `QFMT.reduceLattice_quantumFourierRotate`, `finitePoincareFrobeniusIso`, `finitePoincareInterpretedIso`, `finitePoincare_relabel_basis`, `finiteFrobeniusShadow_Z_genus_eq_smul_id`, and the modulus-two/three theorems in `formal/QFMT/FiniteFrobeniusShadow.lean`; CMCM is imported through the QFMT Lake dependency, whose revision pin is authoritative in the integrated tree | `QFMT-FINCALC-001`, `QFMT-QTORUS-ALG-001`, and CMCM's finite diagonal Frobenius API | **Falsify/downgrade:** the cross-repository pinned build fails, basis relabeling differs from the modular charge action, or a genus evaluation differs. This ordinary algebraic TQFT shadow forgets the central quantum phase and does not prove a higher categorical, geometric-bordism, defect, or operational comparison. |
| `QFMT-CMCMGLUE-001` | For every modulus \(n\), including \(n=0\), continuous maps from CMCM's topological seam pushout to the discrete charge space \((\mathbb Z/n\mathbb Z)^2\) are equivalent to seam-compatible maps on the two pieces; this equivalence commutes with the finite Poincaré quarter-turn, and the discrete integral-to-modular reduction square remains compatible after sewing. | **Lean-verified** | `QFMT.cmcmTopologicalGluingRegularity`, `finiteChargeFieldGluingEquiv`, `finiteChargeFieldGluingEquiv_poincare`, `numericalPoincareTopHom_reduceCharge`, and `finiteChargeFieldGluingEquiv_reduce_poincare` in `formal/QFMT/TopologicalChargeGluing.lean`; CMCM revision `7fd53c60217c271436168e42e56bfb594efc0064`; focused/full build and standard-axiom audit | `QFMT-SCAFFOLD-001`, `QFMT-FINCALC-001`, and the pinned CMCM topological gluing API | **Falsify/downgrade:** the pinned dependency, focused/full build, axiom audit, restriction/gluing equivalence, equivariance, or reduction square fails, or the result is advertised beyond its discrete-field scope. This claim cannot upgrade `QFMT-FM-001`, `QFMT-CATDEC-001`, `QFMT-CMCMDEF-001`, Rung 1, or Rung 2 and supplies no local-Euclidean, smooth, factorization-homology, defect, state-space, or geometric-transform theorem. |
| `QFMT-QTORUS-001` | For a frozen quasitriangular Hopf algebra, elliptic double, punctured-torus mapping-class lift, and invariant extraction, the Brochier--Jordan quantum Fourier automorphism induces the selected QFMT matrix or a precisely stated deformation of it. | **Speculation** | Initial literature/type boundary in `spec/CATEGORIFIED_LANGLANDS_HORIZON.md`; the exact LG-0 audit, algebra, extraction, and comparison are not selected locally | future completed exact LG-0 source/type audit | **Falsify:** the induced action is ill-typed or differs from the stated matrix/deformation. Upgrade to `Conjecture`: fix the ground ring, Hopf/ribbon/factorizability hypotheses, exact automorphism, invariant, bases, \(q\)-specialization, and equality. A shared modular-\(S\) symbol and the phrase “quantum Fourier” are insufficient. |
| `QFMT-CATDEC-001` | A selected higher character-stack or quantum-character-stack theory admits an explicit one-categorical codimension/truncation sector, induced ordinary functor, and symmetric-monoidal invariant-extraction functor whose gluing maps compare, through a monoidal natural isomorphism, with the ordinary CMCM algebraic surface theory generated by the extracted commutative Frobenius datum. | **Speculation** | Typed theorem template and strict nonclaims in `spec/CATEGORIFIED_LANGLANDS_HORIZON.md`; no higher theory, one-categorical sector, induced functor, shadow, source comparison, or common target is constructed locally | a pinned CMCM source plus selected higher theory and completed exact LG-0 audit | **Falsify:** no such sector/functor exists, gluing is not preserved, or the comparison is ill-typed. Upgrade to `Conjecture`: fix \(Z\), the codimension/hom-category truncation or dimensional reduction, \(Z_1\), symmetric-monoidal shadow, source comparison, target, extracted datum, and natural-isomorphism proposition. CMCM's universal property classifies an ordinary shadow but cannot construct these inputs. |
| `QFMT-COMP-001` | A typed compiler can lower a declared label, operational, or defect input to diagrams and circuits while preserving that declared scope's semantics through checked certificates. | **Speculation** | Architecture only: `QFMT_Project_Plan.tex`; no QFMT IR or certificate checker | `QFMT-LAB-001` for label scope; `QFMT-REAL-001` for operational scope; `QFMT-DEFECT-001` for defect scope | **Falsify:** an untyped boundary, scope inflation, unchecked rewrite, or endpoint-only comparison. Upgrade to `Conjecture`: freeze IR syntax, scope-indexed denotation, lowering relation, and checker theorem. |
| `QFMT-EXP-001` | A future preregistered implementation may realize the four-row label transition within a threshold and controls that have not yet been frozen. | **Speculation** | Observable/falsifier protocol skeleton: `QFMT-SPEC.md §9`; no immutable preregistration, threshold, or data | `QFMT-REAL-001`, `QFMT-COMP-001` | **Falsify:** after preregistration, any registered rejection branch fires. Upgrade to `Conjecture`: freeze the complete prediction, threshold, shots, controls, and analysis. Upgrade a separately versioned result to `Experimental` only with raw counts, circuits, layouts, seeds, calibration, job IDs, hashes, uncertainty analysis, controls, and a decision-rule pass. |
| `QFMT-COND-001` | A condensed or liquid enhancement will add a proved continuity, exactness, convergence, or realization result relevant to QFMT. | **Speculation** | Long-term program only: `QFMT_Project_Plan.tex`; no bridge artifact | future finite realization | **Falsify:** proposed condensed structure adds no theorem or observable distinction. Upgrade to `Conjecture`: state a precise typed enhancement and theorem/obstruction target. |
| `QFMT-DBRANE-001` | The verified finite pipeline may eventually support a D-brane realization or device interpretation. | **Speculation** | Motivation only: `QFMT_Project_Plan.tex`; explicit nonclaim in `QFMT-SPEC.md §10` | `QFMT-DEFECT-001`, `QFMT-REAL-001`, and an HMS/string-theory bridge as required by the exact future claim | **Falsify:** the selected categorical or operational model has no derived/D-brane semantics. Upgrade to `Conjecture`: provide an explicit finite realization functor and expert-reviewed theorem statement without conflating categorical and device claims. |
| `QFMT-LANG-001` | The kernel and proof-carrying infrastructure may later contribute to a deliberately developed geometric-Langlands program. | **Speculation** | `LANGLANDS_AND_IUT_BRIDGES.md`; no Langlands object or functor implemented | substantial new curve/group/dual-group and categorical infrastructure | **Falsify:** no Hecke/eigensheaf/spectral compatibility target can be typed. Upgrade to `Conjecture`: freeze a selected \(C,G,\check G\), categories, functor, and a genuinely Langlands theorem target. |
| `QFMT-IUT-001` | QFMT's proof-engineering discipline and limited elliptic/theta prerequisites may be useful in a separate IUT-literacy track. | **Speculation** | `LANGLANDS_AND_IUT_BRIDGES.md`; explicit nonclaim in `QFMT-SPEC.md §10` | none | **Falsify:** the proposed exercise does not faithfully model even the stated prerequisite/interface. **Upgrade:** requires an IUT-specific typed dependency and expert-reviewed theorem target; no QFMT result alone upgrades this claim. |

## Dependency spine

The first benchmark's scientific dependency order is:

```text
QFMT-MAT-001 ------------------------------> QFMT-FM-002
                                                   ^
                                                   |
QFMT-GEO-001 --> QFMT-NUM-001 --> QFMT-FM-001 ----+
                                          |
                                          v
                                  QFMT-FIN-001
                                          |
                                          v
QFMT-ANY-001 ----------------------> QFMT-CMP-001
      |                              /           \
      v                             v             v
QFMT-LAB-001 ----------------> QFMT-REAL-001   QFMT-DEFECT-001
      \                             |             /
       +----------------------------+------------+
                                    |
                                    v
                             QFMT-COMP-001 --> QFMT-EXP-001

QFMT-ODD-001 ----------------------> QFMT-ODDSEM-001

QFMT-SCAFFOLD-001  [independent coordinate-arithmetic lemma; it may be
                     reused only after the geometric bridge is proved]
QFMT-NUMBRIDGE-001 [conditional proof tool: supplied coordinates, transform,
                     and two generator images imply the integral and finite
                     triangles; it does not construct those inputs]
QFMT-TOOL-001      [independent reproducibility audit; no scientific edge]
```

The parallel string-theory branch is:

```text
QFMT-COHFM-001  [kernel-derived cohomological precursor]

source audit --> QFMT-STDEF-001 --> QFMT-RRFM-001 --> selected Rung-9 input
                                      |
                                      v
                              QFMT-CMCMDEF-001
```

`QFMT-COHFM-001` may inform the convention audit for `QFMT-FM-001`, but it
does not prove the missing derived/numerical-\(K\) bridge. The string-theory
nodes have no dependency edge to `QFMT-FIN-001`, `QFMT-CMP-001`,
`QFMT-REAL-001`, or `QFMT-DEFECT-001`. A worldsheet defect, an anyon wall,
and an operational quantum process remain different types until a separate
comparison theorem is constructed.

The categorified-Langlands horizon is:

```text
QFMT-QTORUS-ALG-001 ---- exponent rotation ----+
                                               |
QFMT-FINCALC-001 -------- finite reduction ----+--> QFMT-CMCMFIN-001
            |
            +--------------> QFMT-FINDFT-001 --> QFMT-FINQFT-001
            |
            +--------------> QFMT-QDLABEL-001 --> QFMT-QDMODDATA-001
                                      \              |
QFMT-FINDFT-001 -----------------------+--> QFMT-QDCOORD-001

exact exponent tables --------------------> QFMT-QDCHECK-001

CMCM compact/T2/second-countable seam pushout --+
QFMT-SCAFFOLD-001 integral reduction square -----+--> QFMT-CMCMGLUE-001
QFMT-FINCALC-001 finite quarter-turn -------------+

source/type audit --> QFMT-QTORUS-001 --> selected invariant comparison
        |
        +----------> QFMT-CATDEC-001 --> higher CMCM-compatible shadow
```

The first two rows form the Abelian QFM Corridor's narrow algebraic shadow;
the `QFMT-CMCMFIN-001` edge forgets the quantum coefficient phase. It is not
the higher comparison requested by `QFMT-CATDEC-001`. `QFMT-FINQFT-001`
supplies a unitary on its explicit cyclic Hilbert space. `QFMT-QDCOORD-001`
now compares its Weyl coefficient with the twist of the corresponding
operator-index label, but supplies no Hilbert-space encoding into the
\(n^2\)-element label register and no edge to a geometric transform,
compiler, defect, or hardware process. Those edges still require
selected elliptic doubles or higher categories, source comparisons, and
invariant-extraction functors. In particular, neither a quantum Fourier
automorphism nor a 2-Fourier--Mukai equivalence becomes a finite
quantum-computing QFT without its own explicit encoding and
unitarity/isometry/CPTP theorem.

The finite spectral branch is:

```text
QFMT-FINQFT-001
   |--> QFMT-FINEIG-001
   +--> QFMT-FINSPEC-001 --> QFMT-FINTRACE-001 --> QFMT-FINSEW-001
   +--> QFMT-WEYLCOCYCLE-001 --> QFMT-WEYLQUANT-001 --> QFMT-WEYLBASIS-001
                                                       - -> bundled algebra equivalence

independently arithmetic kernel - -> Euler factors - -> explicit formula
   - -> self-adjoint analytic limit - -> complete zero-spectrum theorem
```

Only the solid finite arrows are established. The dashed research direction
is gated in `spec/FINITE_SPECTRAL_HILBERT_POLYA_BRANCH.md`. In particular,
`QFMT-FINTRACE-001` and `QFMT-FINSEW-001` start from arbitrary finite kernels;
they supply no
arithmetic identification, no analytic limit, and no Hilbert--Pólya or
\(L\)-function-zero claim. `QFMT-WEYLBASIS-001` proves the finite
complex-linear Weyl basis and synthesis equivalence. The dashed bundled
algebra-equivalence edge remains unconstructed, as do all arithmetic and
analytic-limit edges.

`QFMT-CMCMGLUE-001` is an independent ordinary-topological branch. It has no
edge to `QFMT-CATDEC-001`, `QFMT-CMCMDEF-001`, or `QFMT-FM-001`: sewing maps
to a discrete charge space does not construct a higher theory, defect
decoration, smooth bordism composition, or geometric transform.

`QFMT-LAB-001` can be completed as a formal label-register result without
upgrading `QFMT-REAL-001` or `QFMT-DEFECT-001`. Operational realization and
categorical-defect realization are separate branches; neither automatically
upgrades the other. Likewise, a verified finite comparison does not
automatically upgrade any physical, D-brane, Langlands, IUT, or condensed
claim.

## Status-change record

| Date | Claim ID | Old status | New status | Evidence artifact and reviewer |
|---|---|---|---|---|
| 2026-07-25 | `QFMT-SCAFFOLD-001` | unregistered | **Lean-verified** | `formal/QFMT/Specification.lean`; direct compile and axiom audit |
| 2026-07-25 | `QFMT-TOOL-001` | unregistered | **Verified computation** | `TOOLCHAIN.md`, lockfiles, and `reviews/rung-0-gate.md`; reproducibility audit only |
| 2026-07-25 | all other listed claims | unregistered | status shown above | Rung-0 specification registration; no evidence upgrade |
| 2026-07-25 | `QFMT-GEOMODEL-001` | unregistered | **Lean-verified** | selected complex Weierstrass coefficients, discriminant, and ellipticity in `formal/QFMT/EllipticGeometry.lean` |
| 2026-07-25 | `QFMT-MAT-001` | **Conjecture** | **Lean-verified** | integral action, matrix, inverse, order-four, determinant, and alternating-form proofs |
| 2026-07-25 | `QFMT-FINCALC-001` | unregistered | **Lean-verified** | modular action/descent proofs and edge cases |
| 2026-07-25 | `QFMT-CHECK-001` | unregistered | **Verified computation** | exact reference vectors, exhaustive checks, and tests |
| 2026-07-25 | Rung-1 geometric claims | **Conjecture** | **Conjecture** | `spec/RUNG1_GEOMETRY_AUDIT.md`; missing formal Poincaré/Fourier--Mukai/numerical-\(K\) bridge forces `RECLASSIFY` |
| 2026-07-27 | `QFMT-COHFM-001` | unregistered | **Conjecture** | exact integral exterior-algebra kernel target in `spec/STRING_T_DUALITY_BRANCH.md`; no proof claimed |
| 2026-07-27 | `QFMT-STDEF-001`, `QFMT-RRFM-001`, `QFMT-CMCMDEF-001` | unregistered | **Speculation** | scoped string-theory/CMCM branch registered from primary-source inspiration; exact local types remain to be frozen |
| 2026-07-27 | `QFMT-QTORUS-001`, `QFMT-CATDEC-001` | unregistered | **Speculation** | `spec/CATEGORIFIED_LANGLANDS_HORIZON.md`; initial literature/type boundary registered, exact LG-0 audit pending, and no local algebraic or higher-categorical comparison constructed |
| 2026-07-28 | `QFMT-COHFM-001` | **Conjecture** | **Lean-verified** | `formal/QFMT/PoincareCohomology.lean`; determinant-minor fiber integration proves the exact frozen exterior-model formula; no geometric-derived upgrade |
| 2026-07-28 | `QFMT-QTORUS-ALG-001` | unregistered | **Lean-verified** | `formal/QFMT/QuantumTorus.lean`; exact twisted-Laurent algebra automorphism, generator images, and fourth-power law |
| 2026-07-28 | `QFMT-FINDFT-001` | unregistered | **Lean-verified** | `formal/QFMT/FiniteFourier.lean`; exact algebraically normalized DFT/Weyl conjugation, \(n=2,3\) benchmarks, and odd/even phase-coefficient boundary |
| 2026-07-28 | `QFMT-CMCMFIN-001` | unregistered | **Lean-verified** | `formal/QFMT/FiniteFrobeniusShadow.lean`; pinned cross-repository finite diagonal basis relabeling and genus-word evaluations; phase-forgetting ordinary shadow only |
| 2026-07-29 | `QFMT-FINQFT-001` | unregistered | **Lean-verified** | `formal/QFMT/FiniteFourierUnitary.lean`; exact \(1/\sqrt n\)-normalized unitary cyclic-register Fourier transform, norm/inner-product preservation, and phased Weyl conjugation |
| 2026-07-29 | `QFMT-QDLABEL-001`, `QFMT-QDMODDATA-001`, `QFMT-QDCOORD-001` | unregistered | **Lean-verified** | `formal/QFMT/QuantumDoubleLabels.lean`; actual-character label equivalence, fusion/order laws, inverse modular-data laws, boundary theorems, coordinate square, and scalar comparison |
| 2026-07-29 | `QFMT-QDCHECK-001` | unregistered | **Verified computation** | exact-exponent checker and retained modulus-two table under `models/quantum_double/`; semantic review in `reviews/quantum-double-label-prepass-gate.md` |
| 2026-07-29 | `QFMT-ODD-001` | **Conjecture** | **Lean-verified** | generic inverse-twist law and explicit all-\(n>2\) witness in `formal/QFMT/QuantumDoubleLabels.lean` |
| 2026-07-29 | `QFMT-ANY-001` | **Conjecture** | **Lean-verified** | modulus-two involution, electric--magnetic swap, fusion/dual, twist, and mutual-monodromy theorems plus exact four-label table; categorical braiding and wall claims excluded |
| 2026-07-29 | `QFMT-NUMBRIDGE-001` | unregistered | **Lean-verified** | `formal/QFMT/ConditionalNumericalBridge.lean`; supplied coordinates/transform plus two generator images determine the full integral and finite triangles; no geometric-input construction or Rung-1 promotion |
| 2026-08-01 | `QFMT-CMCMGLUE-001` | unregistered | **Lean-verified** | `formal/QFMT/TopologicalChargeGluing.lean` at CMCM revision `7fd53c60217c271436168e42e56bfb594efc0064`; discrete modular-charge restriction/gluing equivalence, finite-quarter-turn equivariance, and sewn integral-reduction square on the compact Hausdorff second-countable carrier; no smooth, higher, defect, state-space, geometric-transform, or rung promotion |
| 2026-08-08 | `QFMT-FINEIG-001`, `QFMT-FINSPEC-001`, `QFMT-FINTRACE-001` | unregistered | **Lean-verified** | `formal/QFMT/FiniteFourierEigenstates.lean` and `formal/QFMT/FiniteConvolutionSpectrum.lean`; exact finite eigenstates, cyclic-convolution diagonalization/Hermitian reality, and characteristic-polynomial/determinant/trace identities; no arithmetic-kernel, explicit-formula, analytic-limit, Hilbert--Pólya, or rung-promotion claim |
| 2026-08-09 | `QFMT-FINSEW-001`, `QFMT-WEYLCOCYCLE-001` | unregistered | **Lean-verified** | `formal/QFMT/FiniteConvolutionSewing.lean` and `formal/QFMT/FiniteWeylSewing.lean`; associative/unital cyclic operator sewing with exact closure traces and the projective Weyl cocycle; cyclic state and finite-charge label space remain distinct, and no geometric excision or quantization-equivalence claim is made |
| 2026-08-09 | `QFMT-WEYLQUANT-001` | unregistered | **Lean-verified** | `formal/QFMT/FiniteWeylQuantization.lean`; bundled linear Weyl endomorphisms, delta synthesis, and exact cocycle-twisted-convolution multiplicativity; no Weyl basis/equivalence, geometric, physical, or arithmetic promotion |
| 2026-08-10 | `QFMT-WEYLBASIS-001` | unregistered | **Lean-verified** | `formal/QFMT/FiniteWeylBasis.lean`; coefficient recovery, bijective complex-linear Weyl synthesis, full endomorphism basis, and associative/unital twisted convolution; no bundled algebra equivalence, geometric, physical, arithmetic, Hilbert--Pólya, or rung promotion |
| 2026-08-11 | `QFMT-CMARITH-001` | unregistered | **Lean-verified** | `formal/QFMT/SelectedCMArithmetic.lean` plus the frozen source card and independent exact checker under `models/selected_cm_arithmetic/`; equation-derived good-prime counts, unit-scaling invariance, companion/local-factor identities, and explicit two-state Weyl synthesis; no cohomological, global, explicit-formula, Hilbert--Pólya, zero, or rung promotion |

Future rows are append-only. If a claim changes materially, allocate a new
stable ID or version the exact statement rather than silently rewriting its
meaning.
