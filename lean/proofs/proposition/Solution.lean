-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.StatisticalMechanics.HardCore.IndependenceRootMultiplicity

open D5.S3.StatisticalMechanics.HardCore

private theorem bhardwaj58_independencePolynomial_eq_upstream {V : Type} [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (vertices : Finset V) :
    Bhardwaj58.independencePolynomial G vertices =
      IndependentPartitionDeletion.independencePolynomial G vertices := by
  unfold Bhardwaj58.independencePolynomial IndependentPartitionDeletion.independencePolynomial
    IndependentPartitionDeletion.partition IndependentPartitionDeletion.configurations
  apply Finset.sum_congr
  · apply Finset.ext
    intro S
    simp only [Finset.mem_filter]
  · intro S _
    rfl

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  refine IndependenceRootMultiplicity.result ?_
  intro V _ G horder hconnected
  simpa only [bhardwaj58_independencePolynomial_eq_upstream] using h V G horder hconnected
