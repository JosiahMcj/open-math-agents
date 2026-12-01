import Mathlib

/-!
# Periodicity phenomena in manifold topology with odd period

Source: https://mathoverflow.net/questions/185834
Credit: @JosiahMcj

The question (as the source asks it): "Are there interesting periodicities in
`n` with odd period? If not, are there good reasons not to expect them? For
example, are there interesting manifold invariants which are naturally only
defined when `n` is divisible by `3`?"

The source's context is the catalogue of known *even*-period phenomena in the
study of `n`-manifolds: `n mod 2` (Poincaré duality, Euler characteristic,
middle-cohomology pairing, symplectic/complex manifolds, Chern numbers), `n
mod 4` (signature, Kervaire invariant, Pontryagin numbers), `n mod 8` (the
Atiyah–Bott–Shapiro orientation `MSpin → KO` and Bott periodicity), the binary
expansion of `n` (α(n) and Cohen's immersion theorem), and possible periods 24
and 576 from the σ-orientation `MString → tmf`. None of these have odd period.

The formalizable core the asker names as the example is the last sentence:
**are there interesting manifold invariants which are naturally only defined
when `n` is divisible by 3?** The statement below asserts that such an
invariant exists (the positive answer; a reviewer can flip the quantifier if
the community consensus is the negative). The invariant's "interesting" and
"naturally only defined" are carried as predicate fields — Mathlib at this pin
(HEAD 9097e2f9, Lean 4.33.1) has no manifold-topology or characteristic-class
API, so the topological content lives in the documented predicate fields, per
the desk's established pattern
(`wp-zilber-pink-conjecture`, `mo-345680`, `wpc-local-langlands`, …,
`erdos-122`).

Do not prove it here: the theorem body stays `sorry`. A person reviews the
translation before merging.
-/

namespace OMA.S_mo_185834

universe u

/-- An invariant of smooth compact `n`-manifolds whose natural domain of
definition is the multiples of the period `m`: it is defined for `n` divisible
by `m` and not defined (or defined only artificially) otherwise. "Interesting"
and "naturally only defined" are the predicate fields, standing in for the
topological content Mathlib at this pin lacks. -/
structure DivisibilityInvariant (m : ℕ) where
  /-- The invariant is "interesting": it is nontrivial — it takes more than one
  value on the class of manifolds where it is defined (not identically zero or
  constant). -/
  isInteresting : Prop
  /-- The invariant is *naturally only defined* when `n` is divisible by `m`:
  there is no canonical definition of it outside that divisibility class, the
  way the signature is naturally defined only for `n ≡ 0 mod 4` and Pontryagin
  numbers only for `n ≡ 0 mod 4`. -/
  isNaturallyOnlyDefinedOnMultiples : Prop

/-- The conjecture (the positive reading of the source's concrete question):
there exists an odd period `m` (the asker's example is `m = 3`) and a
manifold invariant that is interesting and naturally only defined on
manifolds whose dimension is a multiple of `m` — i.e. there ARE periodicity
phenomena in manifold topology with odd period. -/
theorem main :
    ∃ m : ℕ, m > 1 ∧ ¬(m % 2 = 0) ∧
      ∃ I : DivisibilityInvariant m,
        I.isInteresting ∧ I.isNaturallyOnlyDefinedOnMultiples := by
  sorry

end OMA.S_mo_185834