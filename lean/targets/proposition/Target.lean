import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Combinatorics.SimpleGraph.Clique

def wishpool_target_prop : Prop :=
  let Vertex := Fin 8
  let Space := fun d : ℕ => EuclideanSpace ℝ (Fin d)
  let fromEdges := fun (edges : Finset (Vertex × Vertex)) =>
    SimpleGraph.fromRel (fun i j => (i, j) ∈ edges)
  let wagner := fromEdges
    {(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (6, 7), (7, 0),
     (0, 4), (1, 5), (2, 6), (3, 7)}
  let rankFive := fromEdges
    {(0, 3), (0, 5), (1, 4), (1, 5), (1, 6), (2, 5), (2, 6), (2, 7),
     (3, 6), (3, 7), (4, 7), (5, 7)}
  let realizes := fun (d : ℕ) (G : SimpleGraph Vertex) (v : Vertex → Space d) =>
    (∀ i, ‖v i‖ = 1) ∧
    (∀ i j, G.Adj i j → @Inner.inner ℝ (Space d) inferInstance (v i) (v j) = 0)
  let score := fun (d : ℕ) (v : Vertex → Space d) (ψ : Space d) =>
    Finset.sum (Finset.univ : Finset Vertex)
      (fun i => (@Inner.inner ℝ (Space d) inferInstance ψ (v i)) ^ 2)
  let unitScores := fun (G : SimpleGraph Vertex) (d : ℕ) =>
    {t : ℝ | ∃ v : Vertex → Space d, realizes d G v ∧
      ∃ ψ : Space d, ‖ψ‖ = 1 ∧ score d v ψ = t}
  let eta := fun (G : SimpleGraph Vertex) (d : ℕ) => sSup (unitScores G d)
  let hasViolation := fun (G : SimpleGraph Vertex) (d : ℕ) =>
    ∃ v : Vertex → Space d, realizes d G v ∧
      ∃ ψ : Space d, ‖ψ‖ = 1 ∧ (G.indepNum : ℝ) < score d v ψ
  let settled := fun G : SimpleGraph Vertex =>
    G.indepNum = 3 ∧
    (∀ d : ℕ, d ≤ 3 → ∀ v : Vertex → Space d, realizes d G v →
      ∀ ψ : Space d, score d v ψ ≤ 3 * ‖ψ‖ ^ 2) ∧
    IsGreatest (unitScores G 3) 3 ∧ eta G 3 = 3 ∧ 3 < eta G 4 ∧
    IsLeast {d : ℕ | hasViolation G d} 4
  settled wagner ∧ settled rankFive
