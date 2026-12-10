import Mathlib

open Polynomial
open scoped BigOperators

/-- Sum one monomial per independent subset of the given vertices. -/
noncomputable def Bhardwaj58.independencePolynomial {V : Type} [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (vertices : Finset V) : Polynomial ℤ :=
  ∑ S ∈ vertices.powerset.filter (fun S => G.IsIndepSet (S : Set V)),
    ∏ _v ∈ S, Polynomial.X

def wishpool_target_prop : Prop := by
  classical
  exact ∀ (V : Type) [Fintype V] (G : SimpleGraph V),
    2 ≤ Fintype.card V → G.Connected →
      (rootMultiplicity (-1 : ℤ) (Bhardwaj58.independencePolynomial G Finset.univ) : ℤ) ≤
        ⌈(Fintype.card V : ℚ) / 2⌉ - 1
