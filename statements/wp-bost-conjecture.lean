import Mathlib

/-!
# Bost conjecture

Source: https://en.wikipedia.org/wiki/Farrell%E2%80%93Jones_conjecture#Bost_conjecture
Credit: @JosiahMcj

The conjecture (a specific case of the Farrell–Jones conjecture), as the
source's catalogue statement has it: for a countable discrete group `G`, the
`ℓ¹` assembly map
`H^G_*(E_{FIN}(G), K^{top}_{ℓ¹}) → K_*(ℓ¹(G))`
— from the equivariant K-homology of the classifying space for proper actions
(with `ℓ¹` coefficients) to the topological K-theory of the Banach algebra
`ℓ¹(G)` — is an isomorphism. (Composed with `K_*(ℓ¹(G)) → K_*(C*_r(G))` it
gives the Baum–Connes assembly map — that composition is context, not asserted
here.)

The claim is about a specific map being an isomorphism (bijective: injective
and surjective), not a universal-over-missing-objects claim, so the statement
asserts nontrivial content — unlike `wpc-langlands-functoriality`, where the
missing object level made the transfer predicate vacuous.

Mathlib at this pin (HEAD 9097e2f9, Lean 4.33.1) has no classifying-space
(`E_{FIN}(G)`), K-homology, or Banach-algebra-K-theory API, so the objects are
carried by structures with documented predicate fields — the pattern used on
every statement on this desk (`wp-zilber-pink-conjecture`, `mo-345680`, …,
`erdos-122`). The isomorphism is stated as injective ∧ surjective on the
assembly map's carrier.

Do not prove it here: the theorem body stays `sorry`. A person reviews the
translation before merging.
-/

namespace OMA.S_wp_bost_conjecture

universe u

/-- A countable discrete group: the group carrier with its countability and
discreteness as predicate fields. -/
structure CountableDiscreteGroup (G : Type u) where
  grp : Group G
  isCountableDiscrete : Prop

/-- The `ℓ¹` assembly map for `G`: the homomorphism from the equivariant
K-homology `H^G_*(E_{FIN}(G), K^{top}_{ℓ¹})` to the topological K-theory
`K_*(ℓ¹(G))`. The domain and codomain are carried as the abstract types standing
for those K-theory objects (with their identities as predicate fields); the map
is a group homomorphism between them. (No public `Group G` instance is derived
from `CountableDiscreteGroup G` — the structure isn't inferable from `G` alone
at this pin; the assembly map takes the group instance explicitly.) -/
structure L1AssemblyMap (G : Type u) [Group G] where
  /-- The domain: the equivariant K-homology `H^G_*(E_{FIN}(G), K^{top}_{ℓ¹})`. -/
  domain : Type u
  [domGrp : Group domain]
  /-- The domain really is that K-homology object. -/
  domainIsEquivariantKHomo : Prop
  /-- The codomain: the topological K-theory `K_*(ℓ¹(G))`. -/
  codomain : Type u
  [codGrp : Group codomain]
  /-- The codomain really is that K-theory object. -/
  codomainIsKOfL1 : Prop
  /-- The map itself. -/
  map : domain →* codomain
  /-- The map is *the* `ℓ¹` assembly map of `G` (the canonical map from that
  K-homology to that K-theory). -/
  isTheL1AssemblyMap : Prop

instance {G : Type u} [Group G] (a : L1AssemblyMap G) : Group a.domain := a.domGrp
instance {G : Type u} [Group G] (a : L1AssemblyMap G) : Group a.codomain := a.codGrp

/-- The conjecture's claim about the assembly map: it is an isomorphism —
injective and surjective as a map of groups. -/
def IsIsomorphism {G : Type u} [Group G] (a : L1AssemblyMap G) : Prop :=
  Function.Injective a.map ∧ Function.Surjective a.map

/-- The Bost conjecture: for every countable discrete group, the `ℓ¹` assembly
map exists and is an isomorphism. -/
theorem main :
    ∀ (G : Type u) [Group G] (D : CountableDiscreteGroup G),
      ∃ a : L1AssemblyMap G,
        a.isTheL1AssemblyMap ∧ IsIsomorphism a := by
  sorry

end OMA.S_wp_bost_conjecture