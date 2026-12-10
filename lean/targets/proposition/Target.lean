import Mathlib

open Matrix Finset Polynomial

abbrev SGBVertex (G : Type) [Group G] := (G × G) ⊕ Subgroup G

def sgbProblem49Graph (G : Type) [Group G] : SimpleGraph (SGBVertex G) where
  Adj x y := match x, y with
    | .inl p, .inr H => Subgroup.closure ({p.1, p.2} : Set G) = H
    | .inr H, .inl p => Subgroup.closure ({p.1, p.2} : Set G) = H
    | _, _ => False
  symm := ⟨by intro x y; cases x <;> cases y <;> exact id⟩
  loopless := ⟨by intro x; cases x <;> exact id⟩

noncomputable local instance sgbProblem49SubgroupFintype (G : Type) [Group G] [Fintype G] :
    Fintype (Subgroup G) := by
  classical
  exact Fintype.ofInjective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective

inductive SGBProblem49MatrixKind
  | adjacency | laplacian | signless | commonNeighbour

noncomputable def sgbProblem49CNMatrix {V : Type} [Fintype V] (g : SimpleGraph V) :
    Matrix V V ℝ := by
  classical
  exact fun i j => if i = j then 0 else
    ((Finset.univ.filter (fun k => k ≠ i ∧ k ≠ j ∧ g.Adj i k ∧ g.Adj j k)).card : ℝ)

noncomputable def sgbProblem49Matrix {V : Type} [Fintype V] (g : SimpleGraph V)
    (kind : SGBProblem49MatrixKind) : Matrix V V ℝ := by
  classical
  exact match kind with
    | .adjacency => g.adjMatrix ℝ
    | .laplacian => g.lapMatrix ℝ
    | .signless => g.degMatrix ℝ + g.adjMatrix ℝ
    | .commonNeighbour => sgbProblem49CNMatrix g

theorem sgbProblem49MatrixHermitian {V : Type} [Fintype V]
    (g : SimpleGraph V) (kind : SGBProblem49MatrixKind) : (sgbProblem49Matrix g kind).IsHermitian := by
  classical
  cases kind with
  | adjacency => exact g.isHermitian_adjMatrix ℝ
  | laplacian => exact g.isHermitian_lapMatrix ℝ
  | signless => exact (g.isHermitian_degMatrix ℝ).add (g.isHermitian_adjMatrix ℝ)
  | commonNeighbour =>
    apply Matrix.IsHermitian.ext
    intro i j
    simp [sgbProblem49Matrix, sgbProblem49CNMatrix, eq_comm, and_comm, and_left_comm]

noncomputable def sgbProblem49Spectrum {V : Type} [Fintype V] (g : SimpleGraph V)
    (kind : SGBProblem49MatrixKind) : Multiset ℝ := by
  classical
  exact Finset.univ.val.map (RCLike.ofReal ∘ (sgbProblem49MatrixHermitian g kind).eigenvalues)

def sgbProblem49Integral (s : Multiset ℝ) : Prop := ∀ x ∈ s, ∃ z : ℤ, x = (z : ℝ)

noncomputable def sgbProblem49AverageDegree {V : Type} [Fintype V] (g : SimpleGraph V) : ℝ := by
  classical
  exact 2 * (g.edgeFinset.card : ℝ) / (Fintype.card V : ℝ)

noncomputable def sgbProblem49Energy {V : Type} [Fintype V] (g : SimpleGraph V)
    (kind : SGBProblem49MatrixKind) : ℝ :=
  let center := match kind with
    | .laplacian | .signless => sgbProblem49AverageDegree g
    | _ => 0
  ((sgbProblem49Spectrum g kind).map (fun x => |x - center|)).sum

/-- All ten conclusions of Remark 4.1 for every finite nonabelian group. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Group G] [Fintype G],
    (∃ a b : G, a * b ≠ b * a) →
    ¬ sgbProblem49Integral (sgbProblem49Spectrum (sgbProblem49Graph G) .adjacency) ∧
    sgbProblem49Integral (sgbProblem49Spectrum (sgbProblem49Graph G) .laplacian) ∧
    sgbProblem49Integral (sgbProblem49Spectrum (sgbProblem49Graph G) .signless) ∧
    sgbProblem49Integral (sgbProblem49Spectrum (sgbProblem49Graph G) .commonNeighbour) ∧
    sgbProblem49Energy (sgbProblem49Graph G) .adjacency < (Fintype.card (SGBVertex G) : ℝ) ∧
    sgbProblem49Energy (sgbProblem49Graph G) .adjacency ≤ 2 * ((Fintype.card (SGBVertex G) : ℝ) - 1) ∧
    sgbProblem49Energy (sgbProblem49Graph G) .laplacian ≤ 2 * ((Fintype.card (SGBVertex G) : ℝ) - 1) ∧
    sgbProblem49Energy (sgbProblem49Graph G) .signless ≤ 2 * ((Fintype.card (SGBVertex G) : ℝ) - 1) ∧
    sgbProblem49Energy (sgbProblem49Graph G) .commonNeighbour ≤
      2 * ((Fintype.card (SGBVertex G) : ℝ) - 1) * ((Fintype.card (SGBVertex G) : ℝ) - 2) ∧
    sgbProblem49Energy (sgbProblem49Graph G) .adjacency ≤ sgbProblem49Energy (sgbProblem49Graph G) .laplacian
