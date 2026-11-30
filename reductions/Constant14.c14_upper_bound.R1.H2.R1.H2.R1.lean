import OMAReductions.R_Constant14_c14_upper_bound_R1_H2_R1
import Mathlib.Tactic

/-!
# Reduction `Constant14.c14_upper_bound.R1.H2.R1.H2.R1`

Reduces `R_Constant14_c14_upper_bound_R1_H2_R1.H2` — machine existence: there are a 230-state
binary Turing machine `M` and a sentence transformer `P` such that

  (1) `M` halts only if `𝗭𝗙` proves a contradiction;
  (2) `P` proves every `𝗭𝗙` theorem;
  (3) `P` distributes over implication;
  (4) `P` idempotently closes over itself;
  (5) `P` admits a Gödel sentence (`G ↔ ∼P G` is `𝗭𝗙`-provable);
  (6) `𝗭𝗙` proves `∼halts M → ∼P ⊥`

— into two independent, fleet-parallelizable pillars:

* `H1` (the Glazer machine port, plus the bridge): there is a 230-state machine `M` with
  (a) `(1)` and (b) the *uniform* bridge statement — for every transformer `P` satisfying the
  four definability conditions `(2)–(4)`, `𝗭𝗙` proves `(6)`.  This is the content of the
  verified Rocq development `elliotglazer/k230-rocq` (2026): port its 230-state table
  (`coq/tm/Table230.v`) and its soundness/completeness bridge (`coq/logic/*230.v`) to Lean 4.
  Uniformity over `(2)–(4)`-satisfying `P` is the standard Hilbert–Bernays–Löb form of the
  second-incompleteness argument: it is uniform over any predicate satisfying the derivability
  conditions.

* `H2` (the definability pillar): there exists a transformer `P` satisfying `(2)–(4)` and `(5)`.
  The intended `P` is the `𝗭𝗙`-formalized provability predicate, and the four conditions are the
  Hilbert–Bernays derivability conditions plus the diagonal lemma for it — provable in `𝗭𝗙` from
  the syntax of `𝗭𝗙` itself.  This is the P-side content that the deep upstream reduction chain
  `R1.H2.R1.H1.R1.H1.*` builds the machinery for.

`main` composes the two pillars with no glue work: take the machine from `H1` and the predicate
from `H2`, apply `H1`'s uniform bridge clause at that predicate to discharge `(6)`, and lift the
remaining conjuncts verbatim from each pillar.
-/

namespace OMA.R_Constant14_c14_upper_bound_R1_H2_R1_H2_R1

open FFL FFL.FirstOrder Turing BusyBeaver FFL.FirstOrder.SetTheory Constant14

def H1 : Prop :=
  ∃ (M : Machine (Fin 2) (Fin 230)),
    (M.IsHalting → FFL.Entailment.Provable 𝗭𝗙 ⊥) ∧
    (∀ P : SetTheorySentence → SetTheorySentence,
      ((∀ φ, FFL.Entailment.Provable 𝗭𝗙 φ → FFL.Entailment.Provable 𝗭𝗙 (P φ)) ∧
       (∀ φ ψ, FFL.Entailment.Provable 𝗭𝗙 (P (φ 🡒 ψ) 🡒 (P φ 🡒 P ψ))) ∧
       (∀ φ, FFL.Entailment.Provable 𝗭𝗙 (P φ 🡒 P (P φ)))) →
       FFL.Entailment.Provable 𝗭𝗙 (∼Constant14.halts M 🡒 ∼P ⊥))

def H2 : Prop :=
  ∃ P : SetTheorySentence → SetTheorySentence,
    ((∀ φ, FFL.Entailment.Provable 𝗭𝗙 φ → FFL.Entailment.Provable 𝗭𝗙 (P φ)) ∧
     (∀ φ ψ, FFL.Entailment.Provable 𝗭𝗙 (P (φ 🡒 ψ) 🡒 (P φ 🡒 P ψ))) ∧
     (∀ φ, FFL.Entailment.Provable 𝗭𝗙 (P φ 🡒 P (P φ)))) ∧
    (∃ G, FFL.Entailment.Provable 𝗭𝗙 (G 🡘 ∼P G))

theorem main : H1 → H2 → OMA.R_Constant14_c14_upper_bound_R1_H2_R1.H2 := by
  intro ⟨M, hHalt, hBridge⟩ ⟨P, hD, hG⟩
  obtain ⟨hSub, hImp, hSelf⟩ := hD
  refine ⟨M, P, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact hHalt                                    -- (1) from H1
  · exact hSub                                     -- (2) from H2
  · exact hImp                                     -- (3) from H2
  · exact hSelf                                    -- (4) from H2
  · exact hG                                       -- (5) from H2
  · exact hBridge P ⟨hSub, hImp, hSelf⟩            -- (6) from H1's uniform clause at P

end OMA.R_Constant14_c14_upper_bound_R1_H2_R1_H2_R1

-- USAGE:
--   tools/oma.sh check Constant14.c14_upper_bound.R1.H2.R1.H2.R1
--   tools/oma.sh submit Constant14.c14_upper_bound.R1.H2.R1.H2.R1
--   (then each pillar is claimable: H1 = the k230-rocq port; H2 = the definability construction)