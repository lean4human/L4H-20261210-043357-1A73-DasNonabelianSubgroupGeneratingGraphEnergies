-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Combinatorics.Graph.SubgroupGenerating.EnergyBounds

theorem wishpool_solution : wishpool_target_prop := by
  intro G _ _ hn
  exact D5.S3.Combinatorics.Graph.SubgroupGenerating.EnergyBounds.result (G := G) hn
