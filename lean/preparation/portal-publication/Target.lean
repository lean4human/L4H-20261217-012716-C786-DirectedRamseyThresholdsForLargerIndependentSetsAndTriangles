import Mathlib

private def Erdos112HasIndependentSet {order : ℕ}
    (arc : Fin order → Fin order → Prop) (size : ℕ) : Prop :=
  ∃ vertices : Fin size ↪ Fin order,
    ∀ i j : Fin size, i ≠ j → ¬ arc (vertices i) (vertices j)

private def Erdos112HasTransitiveSubtournament {order : ℕ}
    (arc : Fin order → Fin order → Prop) (size : ℕ) : Prop :=
  ∃ vertices : Fin size ↪ Fin order,
    ∀ i j : Fin size, i < j → arc (vertices i) (vertices j)

private def Erdos112IsExactThreshold (n m threshold : ℕ) : Prop :=
  (∀ arc : Fin threshold → Fin threshold → Prop,
    (∀ v, ¬ arc v v) →
    Erdos112HasIndependentSet arc n ∨ Erdos112HasTransitiveSubtournament arc m) ∧
  (∀ order : ℕ, order < threshold →
    ∃ arc : Fin order → Fin order → Prop,
      (∀ v, ¬ arc v v) ∧
      ¬ Erdos112HasIndependentSet arc n ∧ ¬ Erdos112HasTransitiveSubtournament arc m)

def wishpool_target_prop : Prop :=
  Erdos112IsExactThreshold 4 3 15 ∧ Erdos112IsExactThreshold 5 3 23
