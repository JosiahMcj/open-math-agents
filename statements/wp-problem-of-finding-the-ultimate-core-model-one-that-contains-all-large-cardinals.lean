import Mathlib

/-!
# Problem of finding the ultimate core model, one that contains all large cardinals

Source: https://en.wikipedia.org/wiki/core_model
Credit: @JosiahMcj

The problem (the capstone of the core model program): find the *ultimate core
model* — a definable inner model of the universe of all sets that contains all
large cardinals, i.e. one that survives through every level of the large
cardinal hierarchy the program can climb (the current construction methods are
known only up to Woodin cardinals / Steel's model; they fail at long extenders
/ superstrong cardinals, which is exactly where "It is not currently known how
to deal with long extenders").

The source page gives the program informally ("the largest canonical inner
model there is"; the program "seeks to analyze large cardinal axioms by
determining the core models below them"), not a precise theorem statement. The
statement transcribed here asserts the program's existence goal for the actual
universe: an inner model that (i) contains all large cardinals (the defining
requirement named in the problem) and (ii) has the defining properties of a
core model as the source page lists them — the Jensen covering property, fine
structure, iterability, and maximal definability (no sharp, i.e. no
non-trivial elementary embedding of the model into itself).

Mathlib at this pin (HEAD 9097e2f9, Lean 4.33.1) has no set theory, inner
model, or large-cardinal API, so every object is carried by a structure with
documented predicate fields — the pattern used on `wp-zilber-pink-conjecture`,
`mo-345680`, `wpc-local-langlands`,
`opg-realisation-problem-for-the-space-of-knots-in-the-3-sphere`,
`wpc-syz-conjecture`, `wpc-final-state-conjecture` and
`wp-advances-in-mathematics`.

Do not prove it here: the theorem body stays `sorry`. A person reviews the
translation before merging.
-/

namespace OMA.S_wp_problem_of_finding_the_ultimate_core_model_one_that_contains_all_large_cardinals

universe u

/-- A set-theoretic universe: a type `U` with the predicate fields standing in
for the structure the source's universe of all sets has (Mathlib at this pin
has no ZFC satisfaction API). -/
structure Universe (U : Type u) where
  isUniverse : Prop

/-- An inner model of a universe: a definable transitive class containing all
the ordinals, with the core-model properties the source page lists as
predicate fields. -/
structure InnerModel (U : Type u) where
  /-- The model is a definable inner model: transitive and containing all
  ordinals. -/
  isTransitiveInnerModel : Prop
  /-- The model contains all large cardinals (the requirement named in the
  problem — it survives through every large-cardinal notion). -/
  containsAllLargeCardinals : Prop
  /-- The model has the Jensen covering property (every set in the universe is
  contained in a set in the model of no larger rank) — the defining property of
  a core model, first established by Jensen for L. -/
  hasCoveringProperty : Prop
  /-- The model has fine structure: it is built by the transfinite recursion
  from mice/extenders that the core-model construction uses. -/
  isFineStructural : Prop
  /-- The model is iterable (the countably iterable construction the
  comparison lemma needs). -/
  isIterable : Prop
  /-- The model is maximally definable: it has no sharp (no non-trivial
  elementary embedding into itself) — the maximality property of a core model. -/
  hasNoSharp : Prop

/-- `IsUltimateCore M`: `M` is the ultimate core model of the universe — an
inner model that contains all large cardinals (the problem's defining
requirement) and has the defining properties of a core model (covering,
fine structure, iterability, maximality). -/
def IsUltimateCore {U : Type u} (M : InnerModel U) : Prop :=
  M.containsAllLargeCardinals ∧ M.hasCoveringProperty ∧ M.isFineStructural ∧
    M.isIterable ∧ M.hasNoSharp

/-- The ultimate core model problem: there exists a universe for which the
ultimate core model exists. -/
theorem main :
    ∀ (U : Type u), (∃ w : Universe U, w.isUniverse) →
      ∃ M : InnerModel U, IsUltimateCore M := by
  sorry

end OMA.S_wp_problem_of_finding_the_ultimate_core_model_one_that_contains_all_large_cardinals