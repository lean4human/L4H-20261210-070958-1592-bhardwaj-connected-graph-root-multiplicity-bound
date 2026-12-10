import Mathlib

open Polynomial

/-- Sum one monomial per independent subset of the given vertices. -/
noncomputable def Bhardwaj58.independencePolynomial {V : Type} [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (vertices : Finset V) : Polynomial ℤ := by
  classical
  exact Finset.sum (vertices.powerset.filter (fun S : Finset V => G.IsIndepSet (S : Set V)))
    (fun S => Finset.prod S (fun _v => (Polynomial.X : Polynomial ℤ)))

def wishpool_target_prop : Prop := by
  classical
  exact ∀ (V : Type) [Fintype V] (G : SimpleGraph V),
    2 ≤ Fintype.card V → G.Connected →
      (rootMultiplicity (-1 : ℤ) (Bhardwaj58.independencePolynomial G Finset.univ) : ℤ) ≤
        ⌈(Fintype.card V : ℚ) / 2⌉ - 1
