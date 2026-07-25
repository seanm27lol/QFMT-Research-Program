# Typed intermediate representation

This directory will hold the typed kernel/defect/diagram IR beginning at the
encoding rung. Nothing in rung 0 asserts that a Fourier--Mukai functor has a
diagrammatic or circuit realization.

Every future lowering pass must name its source and target types, preserve an
explicit semantic map, and emit a deterministic certificate or proof object.
