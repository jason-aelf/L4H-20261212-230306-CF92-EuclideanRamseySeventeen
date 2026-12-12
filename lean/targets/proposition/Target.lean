import Mathlib

def euclideanRamseyAvoidance (redLength blueLength : ℕ) (blueSpacing : ℝ) : Prop :=
  ∀ n : ℕ, 0 < n →
    ∃ color : EuclideanSpace ℝ (Fin n) → Bool,
      (∀ a d, ‖d‖ = 1 → ∃ j : Fin redLength, color (a + j.val • d) = false) ∧
      (∀ a d, ‖d‖ = blueSpacing → ∃ j : Fin blueLength, color (a + j.val • d) = true)

def ramseySeventeenScope (q : ℝ) : Prop :=
  Irrational q ∨
    (∃ a b : ℕ, 0 < a ∧ 0 < b ∧ a.Coprime b ∧
      q = (a : ℝ) / b ∧ (37 : ℝ) ≤ a + (b : ℝ) / 50) ∨
    ((7 : ℝ) / 152 ≤ q ∧ q ≤ (179 : ℝ) / 3600)

def ramseySeventeen : Prop :=
  (∀ α : ℝ, 0 < α → ramseySeventeenScope (α^2) → euclideanRamseyAvoidance 3 17 α) ∧
  {α : ℝ | 0 < α ∧ ¬euclideanRamseyAvoidance 3 17 α}.Finite

def wishpool_target_prop : Prop :=
  ramseySeventeen
