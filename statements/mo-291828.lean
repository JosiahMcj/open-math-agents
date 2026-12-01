import Mathlib

/-!
# If A is normal and Omega^1_{B/A} = 0 then B is normal

Source: https://mathoverflow.net/questions/291828
Credit: @JosiahMcj

The question (MO 291828): let A subset B be noetherian domains with fraction
fields k and L; assume A is normal, B is finite as an A-module, and
Omega^1_{B/A} = 0. Is B also normal? The answer is yes: a finite unramified
extension of a normal noetherian domain is normal (the classical result the
MO question targets — the asker's argument reduces mod p to a finite k-algebra
B' = B/pB with vanishing differentials, which is a finite product of finite
separable field extensions, and works from there).

The Lean statement is the registry's LEAN TARGET, verbatim, using core Mathlib
primitives (CommRing, IsDomain, IsNoetherianRing, IsIntegrallyClosed,
Module.Finite, KaehlerDifferential — all present at this pin).

Do not prove it here: the theorem body stays `sorry`. A person reviews the
translation before merging.
-/

namespace OMA.S_mo_291828

theorem main : ∀ (A B : Type*) [CommRing A] [CommRing B] [IsDomain A] [IsDomain B]
    [IsNoetherianRing A] [IsNoetherianRing B] [Algebra A B],
    Function.Injective (algebraMap A B) →
    ∀ [IsIntegrallyClosed A] [Module.Finite A B]
    [Subsingleton (KaehlerDifferential A B)],
    IsIntegrallyClosed B := by
  sorry

end OMA.S_mo_291828
