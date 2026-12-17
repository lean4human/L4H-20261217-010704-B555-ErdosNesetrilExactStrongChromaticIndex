import Mathlib

private def erdos934Bound (d : ℕ) : ℕ :=
  if d % 2 = 0 then (5 * d ^ 2) / 4 else (5 * d ^ 2 - 2 * d + 1) / 4

private def erdos934Far {n : ℕ} (G : SimpleGraph (Fin n))
    (u v x y : Fin n) : Prop :=
  u ≠ x ∧ u ≠ y ∧ v ≠ x ∧ v ≠ y ∧
    ¬ G.Adj u x ∧ ¬ G.Adj u y ∧ ¬ G.Adj v x ∧ ¬ G.Adj v y

private def erdos934DegreeAtMost {n : ℕ} (G : SimpleGraph (Fin n)) (d : ℕ) : Prop :=
  ∀ v, (G.neighborSet v).ncard ≤ d

private def erdos934HasStrongColoring {n : ℕ} (G : SimpleGraph (Fin n)) (k : ℕ) : Prop :=
  let Edge := {e : Fin n × Fin n // e.1 < e.2 ∧ G.Adj e.1 e.2}
  ∃ color : Edge → Fin k,
    ∀ e f : Edge, e ≠ f → color e = color f →
      erdos934Far G e.val.1 e.val.2 f.val.1 f.val.2

def wishpool_target_prop : Prop :=
  ∀ d : ℕ,
    (∀ (n : ℕ) (G : SimpleGraph (Fin n)),
      erdos934DegreeAtMost G d → erdos934HasStrongColoring G (erdos934Bound d)) ∧
    (∃ (n : ℕ) (G : SimpleGraph (Fin n)),
      erdos934DegreeAtMost G d ∧
        ∀ k : ℕ, k < erdos934Bound d → ¬ erdos934HasStrongColoring G k)
