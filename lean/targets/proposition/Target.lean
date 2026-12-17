import Mathlib

private def erdos589AtMostOnLine (k : ℕ)
    (S : Finset (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∀ T : Finset (EuclideanSpace ℝ (Fin 2)),
    T ⊆ S → T.card = k + 1 → ¬ Collinear ℝ (T : Set (EuclideanSpace ℝ (Fin 2)))

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧
    ∃ N : ℕ, ∀ S : Finset (EuclideanSpace ℝ (Fin 2)),
      N ≤ S.card → erdos589AtMostOnLine 3 S →
        ∃ T : Finset (EuclideanSpace ℝ (Fin 2)),
          T ⊆ S ∧ erdos589AtMostOnLine 2 T ∧ c * (S.card : ℝ) < (T.card : ℝ)
