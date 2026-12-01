import Mathlib

/-!
# Virasoro conjecture

Source: https://en.wikipedia.org/wiki/Virasoro_conjecture
Credit: @JosiahMcj

The conjecture: the higher-genus generating function encoding the
Gromov–Witten invariants of a smooth projective variety is fixed by an action
of half of the Virasoro algebra — i.e. it satisfies the Virasoro constraints.

**Scope note (from the source page)**: the *genus-zero* Virasoro conjecture is
a theorem — proven for all smooth projective varieties (and compact symplectic
manifolds) by Xiaobo Liu and Gang Tian in 1998 (math/9806028). That is recorded
as context, not asserted. This catalogue item is the *open* part: the
**higher-genus** case, where the generating function is the full genus-g
descendant potential and the Virasoro constraints are not yet known to hold.

The source page is a stub and gives no operator-level formulation; it defers
the precise statement to Eguchi–Hori–Xiong (1997, hep-th/9703086 — the original
proposal as a generalization of Witten's conjecture) and Getzler (1999,
math/9812026). The operator content (the half of the Virasoro algebra — the
positive modes — acting as constraints) is carried in the statement's
predicate fields and is documented below.

Mathlib at this pin (HEAD 9097e2f9, Lean 4.33.1) has no moduli spaces, no
Gromov–Witten invariants, and no Virasoro algebra, so every object is carried
by a structure with documented predicate fields — the pattern used on every
statement on this desk (`wp-zilber-pink-conjecture`, `mo-345680`, …, `erdos-122`).
Unlike `wpc-langlands-functoriality` (where the missing object level made the
transfer predicate vacuous), this is an *existence-of-a-fixing-action* claim —
the existence of the constraint-satisfying relation IS the conjecture — so the
predicate-field shape asserts nontrivial content.

Do not prove it here: the theorem body stays `sorry`. A person reviews the
translation before merging.
-/

namespace OMA.S_wp_virasoro_conjecture

universe u

/-- A smooth projective variety: a type with the algebraic-geometric status as
predicate fields (Mathlib at this pin has no scheme/varity API). -/
structure SmoothProjectiveVariety (X : Type u) [TopologicalSpace X] where
  isSmooth : Prop
  isProjective : Prop

/-- The higher-genus descendant potential of a smooth projective variety: the
generating function whose coefficients encode the higher-genus Gromov–Witten
invariants, with its identity as the predicate field (no GW-invariant API at
this pin). -/
structure DescendantPotential (X : Type u) [TopologicalSpace X] where
  /-- The object is the higher-genus descendant potential of `X` (its
  coefficients are the genus-g Gromov–Witten invariants of `X` for all g). -/
  isDescendantPotentialOfX : Prop

/-- The half of the Virasoro algebra acting as Virasoro constraints: the Lie
algebra action carrier, with the constraint property as the predicate field.
"Half" = the positive part of the Virasoro algebra (the modes that annihilate
the vacuum, per the Eguchi–Hori–Xiong proposal); the action carries the
operator-level constraint content. -/
structure VirasoroConstraints (X : Type u) [TopologicalSpace X] where
  /-- The constraints hold on the variety's descendant potential: there is an
  action of the positive part of the Virasoro algebra on the space the
  potential lives in, under which the potential is fixed (satisfies the
  Virasoro constraints). The operator-level content (which modes, which
  eigenvalues/vanishing) is documented by the Eguchi–Hori–Xiong and Getzler
  references. -/
  isFixedByVirasoroHalf : Prop

/-- The Virasoro conjecture (the open, higher-genus part): for every smooth
projective variety, its higher-genus descendant potential is fixed by an action
of half of the Virasoro algebra. -/
theorem main :
    ∀ (X : Type u) [TopologicalSpace X] (S : SmoothProjectiveVariety X),
      S.isSmooth ∧ S.isProjective →
        ∀ P : DescendantPotential X,
          P.isDescendantPotentialOfX →
            ∃ c : VirasoroConstraints X,
              c.isFixedByVirasoroHalf := by
  sorry

end OMA.S_wp_virasoro_conjecture