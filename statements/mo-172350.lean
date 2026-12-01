import Mathlib

/-!
# A proof of dim(R[T]) = dim(R)+1 without prime ideals (via Coquand–Lombardi)

Source: https://mathoverflow.net/questions/172350
Credit: @JosiahMcj

The question asks for a proof of the dimension formula for **Noetherian
commutative rings** `R`, that `dim(R[T]) = dim(R) + 1`, using **only** the
Coquand–Lombardi first-order characterization of Krull dimension — not the
prime-ideal characterization. The background context (not asserted): `dim(R[T])
≥ dim(R)+1` is easy for any commutative ring, equality holds for Noetherian
rings, and known proofs use non-trivial commutative algebra (e.g. Krull's
intersection theorem). The point of the C–L characterization is that it
eliminates prime ideals entirely.

**The Coquand–Lombardi characterization** (T. Coquand, H. Lombardi, *A Short
Proof for the Krull Dimension of a Polynomial Ring*, Amer. Math. Monthly 112
(2005), 826–829): for `k ∈ ℕ`, `dim(R) ≤ k` holds **if and only if** for all
`x_0, …, x_k ∈ R` there exist `a_0, …, a_k ∈ R` and `m_0, …, m_k ∈ ℕ` such that
`x_0^{m_0} (x_1^{m_1} ( ⋯ (x_k^{m_k} (1 + a_k·x_k) + a_{k-1}·x_{k-1}) ⋯ ) +
a_0·x_0) = 0`.

**This statement**: the C–L condition is implemented directly as a Lean
definition (it is explicit arithmetic over the ring — no prime ideals anywhere).
The theorem asserts the dimension formula in the C–L terms: for a Noetherian
commutative ring `R`, the polynomial ring `R[T]` satisfies the C–L condition at
`k+1` exactly when `R` satisfies it at `k` — which is the C–L translation of
`dim(R[T]) = dim(R) + 1`. (For non-Noetherian rings the equality can fail —
the Noetherian hypothesis is essential and part of the statement.)

The nested expression is realized as a fold over the reversed index list
`[k, k-1, …, 0]` starting from the ring's `1`: each stage maps an accumulator
`acc` and index `i` to `x i ^ (m i) * (acc + a i * x i)`. Unfolding for
`k = 0` gives `x 0 ^ (m 0) * (1 + a 0 * x 0)` — the source's `k = 0` case.

Do not prove it here: the theorem body stays `sorry`. A person reviews the
translation before merging. (The "no prime ideals" requirement is a constraint
on the accepted *proof*, recorded here as the translation note.)
-/

namespace OMA.S_mo_172350

universe u

/-- The Coquand–Lombardi nested expression for the sequences `x`, `a` and
`m`: the fold over the reversed index list `[k, k-1, …, 0]`, starting from
`1 : R`, mapping each stage `(acc, i) ↦ x i ^ (m i) * (acc + a i * x i)`. -/
def clExpr {R : Type u} [CommRing R] (k : ℕ) (x a : Fin (k + 1) → R)
    (m : Fin (k + 1) → ℕ) : R :=
  (List.finRange (k + 1)).reverse.foldl
    (fun acc i => x i ^ (m i) * (acc + a i * x i)) (1 : R)

/-- The Coquand–Lombardi condition: `dim(R) ≤ k`. Holds iff for all
`x_0, …, x_k ∈ R` there exist `a_0, …, a_k ∈ R` and `m_0, …, m_k ∈ ℕ` with the
nested expression equal to `0`. This is the prime-ideal-free definition of
Krull dimension boundedness. -/
def DimLe (R : Type u) [CommRing R] (k : ℕ) : Prop :=
  ∀ x : Fin (k + 1) → R,
    ∃ a : Fin (k + 1) → R,
    ∃ m : Fin (k + 1) → ℕ,
      clExpr k x a m = 0

/-- The dimension formula, in C–L terms: for a Noetherian commutative ring
`R`, the polynomial ring `R[T]` satisfies the C–L condition at `k + 1` exactly
when `R` satisfies it at `k` — the translation of `dim(R[T]) = dim(R) + 1`
without any use of prime ideals. -/
theorem main :
    ∀ (R : Type u) [CommRing R] [IsNoetherianRing R] (k : ℕ),
      (DimLe R k ↔ DimLe (Polynomial R) (k + 1)) := by
  sorry

end OMA.S_mo_172350