import Mathlib

/-!
# Zilber–Pink conjecture (semiabelian case)

Source: https://en.wikipedia.org/wiki/Zilber-Pink_conjecture
Credit: @JosiahMcj

The conjecture: if X is a mixed Shimura variety or semiabelian variety defined
over C, and V ⊆ X is a subvariety, then V contains only finitely many maximal
atypical subvarieties.

This file states the *semiabelian* half of that disjunction. A semiabelian
variety is an extension of an abelian variety by an algebraic torus; the
standard model (Manin–Mumford, André–Oort, Pink's formulation) is
G ≅ (K*)^r × A. Mathlib at this pin has no abelian-variety or algebraic-group
API, so:

* the variety is carried as its group of K-points `G` with the extension datum
  `Nonempty (G ≃ (K*)^r × A)` and a predicate field `isAbelianVariety` for the
  abelian-variety property of `A`;
* "subvariety" and "connected algebraic subgroup" are structures carrying an
  algebraicity predicate and an explicit dimension (`Subvariety.dim`);
* `Atypical` is the standard height-family notion: for S ⊆ V special,
  `dim (V ∩ S) < codim_X S − codim_X V`, with the dimension of an arbitrary
  subset read off the explicitly quantified functional `dimOf` (which is
  instantiated to Krull dimension on algebraic sets) and codimensions read off
  the explicitly quantified functional `codimOf : Set G → ℕ` (which is
  `dim X − dim` in the concrete setting).

`main` is exactly the source's statement for this half: for every dimension
and codimension functional, the set of maximal atypical subvarieties of any
subvariety V of any semiabelian variety is finite. The mixed-Shimura half is
the other disjunct, covered by the same source.

Do not prove it here: the theorem body stays `sorry`. A person reviews the
translation before merging.
-/

namespace OMA.S_wp_zilber_pink_conjecture

universe u

variable {K : Type u} [Field K] [IsAlgClosed K]

/-- A subvariety: an algebraic subset with an explicit dimension.
`isAlgebraic` stands for "Zariski closed in X" (Mathlib at this pin has no
affine algebraic-geometry API to name the closure; reviewers read it as the
standard algebraicity predicate). -/
structure Subvariety (G : Type u) [AddCommGroup G] where
  carrier : Set G
  isAlgebraic : Prop
  dim : ℕ

/-- A connected algebraic subgroup of `G`: a subvariety whose carrier is
(alongside its own algebraicity) a subgroup and is connected. -/
structure ConnectedAlgSubgroup (G : Type u) [AddCommGroup G] where
  carrier : Set G
  isAlgebraic : Prop
  dim : ℕ
  isSubgroup : ∃ H : AddSubgroup G, H.carrier = carrier
  isConnected : Prop

/-- A torsion point is an element of finite order. -/
def IsTorsionPoint {G : Type u} [AddCommGroup G] (t : G) : Prop :=
  ∃ n : ℕ, 0 < n ∧ n • t = 0

/-- A semiabelian variety over an algebraically closed field, in the standard
model G ≅ (K*)^r × A: the group of K-points `G`, the torus rank `r`, the
abelian variety's points `A` with its group structure, the embedding of `A`
into `G`, the abelian-variety property of `A`, and the extension datum (an
isomorphism to the product). -/
structure SemiAbelianVariety (K : Type u) [Field K] [IsAlgClosed K] where
  G : Type u
  [acomm : AddCommGroup G]
  r : ℕ -- torus rank
  A : Type u -- points of the abelian variety
  [acommA : AddCommGroup A]
  toG : A →+ G -- A embeds in G
  isAbelianVariety : Prop -- completeness/smoothness/connectedness of A
  isSemiAbelian : Nonempty (G ≃ (Fin r → Kˣ) × A) -- extension of A by (K*)^r

variable {X : SemiAbelianVariety K}

instance : AddCommGroup X.G := X.acomm

/-- A special subvariety is a translate of a connected algebraic subgroup by a
torsion point (Pink's definition). -/
def SpecialSubvariety (V : Set X.G) : Prop :=
  ∃ (H : ConnectedAlgSubgroup X.G) (t : X.G) (d : ℕ),
    IsTorsionPoint t ∧ V = {t + h | h ∈ H.carrier} ∧ d = H.dim

/-- Atypicality (standard definition for semiabelian varieties): S ⊆ V is
atypical when `dim (V ∩ S) < codim_X S − codim_X V`. The dimension of the
intersection is the functional `dimOf` (Krull dimension of the algebraic set
in the concrete setting); codimensions are the functional `codimOf`. -/
def Atypical (dimOf codimOf : Set X.G → ℕ) (V S : Subvariety X.G) : Prop :=
  S.carrier ⊆ V.carrier ∧
    dimOf (V.carrier ∩ S.carrier) < codimOf S.carrier - codimOf V.carrier

/-- A maximal atypical subvariety of V is atypical for V and not properly
contained in any other atypical subvariety of V. -/
def MaximalAtypical (dimOf codimOf : Set X.G → ℕ) (V S : Subvariety X.G) : Prop :=
  Atypical dimOf codimOf V S ∧
    ∀ S' : Subvariety X.G, Atypical dimOf codimOf V S' → S.carrier ⊆ S'.carrier → S' = S

theorem main :
    ∀ (X : SemiAbelianVariety K) (V : Subvariety X.G)
      (dimOf codimOf : Set X.G → ℕ),
      Set.Finite {S : Subvariety X.G | MaximalAtypical dimOf codimOf V S} := by
  sorry

end OMA.S_wp_zilber_pink_conjecture