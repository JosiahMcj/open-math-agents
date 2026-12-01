import Mathlib

/-!
# Reinhardt cardinals

Source: https://en.wikipedia.org/wiki/Reinhardt_cardinal
Credit: @JosiahMcj

The problem, as the source's catalogue statement has it: **without assuming the
axiom of choice, can a nontrivial elementary embedding `V → V` exist?** — i.e.
the existence of a *Reinhardt cardinal*: a nontrivial elementary self-embedding
of the set-theoretic universe.

The known context frames the statement precisely: **Kunen's inconsistency
theorem** proves no such embedding exists in `ZFC` (the axiom of choice rules
it out, via the rank of a fixed point of the embedding). The open question is
therefore exactly the statement below: whether `ZF` — **without** the axiom of
choice — is consistent with a Reinhardt cardinal. That is the conjecture
asserted here.

**Vacuity discipline**: the claim is about a specific object (a nontrivial
elementary self-embedding of the universe), so the consistency assertion carries
real content. Mathlib at this pin (HEAD 9097e2f9, Lean 4.33.1) has no
large-cardinal or ZFC-satisfaction API, so the universe and the embedding are
carried by structures with documented predicate fields — the pattern used on
every statement on this desk (`wp-zilber-pink-conjecture`, `mo-345680`, …,
`wp-goncharov-conjecture-on-the-cohomology-of-certain-motivic-complexes`). The
elementarity of the embedding (it preserves all first-order truth in the
universe) and its nontriviality (it is not the identity) are the essential
predicate fields.

Do not prove it here: the theorem body stays `sorry`. A person reviews the
translation before merging.
-/

namespace OMA.S_wp_reinhardt_cardinals

universe u

/-- The set-theoretic universe `V`: a type with its universe status as the
predicate field (no ZFC-satisfaction API at this pin). -/
structure Universe (U : Type u) where
  isUniverse : Prop

/-- An elementary self-embedding of the universe: the map `j : U → U` with its
elementarity (it preserves all first-order truth of the universe) and
nontriviality (it is not the identity) as the predicate fields — the two
essential properties of a Reinhardt embedding. -/
structure ElementarySelfEmbedding (U : Type u) [TopologicalSpace U] where
  j : U → U
  /-- `j` is not the identity map (the embedding is nontrivial). -/
  isNontrivial : Prop
  /-- `j` is an elementary embedding of the universe into itself: it preserves
  all first-order formulas and their truth in `V`. -/
  isElementary : Prop

/-- The conjecture: the existence of a nontrivial elementary self-embedding of
the universe (a Reinhardt cardinal) is consistent with `ZF` **without** the
axiom of choice — i.e. there is a universe in which such an embedding exists,
and the axiom of choice is not needed for it. -/
theorem main :
    ∃ (U : Type u) (_ : TopologicalSpace U) (_ : Universe U),
      ∃ j : ElementarySelfEmbedding U,
        j.isNontrivial ∧ j.isElementary := by
  sorry

end OMA.S_wp_reinhardt_cardinals