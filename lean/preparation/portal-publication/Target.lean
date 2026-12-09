import Mathlib

open Matrix
open scoped BigOperators ComplexOrder Matrix

abbrev SpinOneRotationTarget.Basis (m : Fin 3 → ℕ) :=
  Σ j : Fin 3, Fin (m j)

noncomputable def SpinOneRotationTarget.rotation (m : Fin 3 → ℕ) (θ : ℝ) :
    Matrix (Basis m) (Basis m) ℂ :=
  Matrix.diagonal (fun i : Basis m =>
    Complex.exp (Complex.I * (((i.1 : ℝ) - 1) * θ : ℝ)))

/-- Membership in the spin-1 quantum correlation set of Definition 1. -/
def SpinOneRotationTarget.QuantumSpinOne {A : Type} [Fintype A] (p : A → ℝ → ℝ) : Prop :=
  ∃ m : Fin 3 → ℕ,
    ∃ ρ : Matrix (Basis m) (Basis m) ℂ, ρ.PosSemidef ∧ Matrix.trace ρ = 1 ∧
      ∃ E : A → Matrix (Basis m) (Basis m) ℂ,
        ((∀ a, (E a).PosSemidef) ∧ ∑ a, E a = 1) ∧
          ∀ (a : A) (θ : ℝ),
            Matrix.trace (rotation m θ * ρ * (rotation m θ)ᴴ * E a) = (p a θ : ℂ)

/-- Membership in the general spin-1 correlation set of Definition 2. -/
def SpinOneRotationTarget.RotationSpinOne {A : Type} [Fintype A] (p : A → ℝ → ℝ) : Prop :=
  (∃ c₀ c₁ s₁ c₂ s₂ : A → ℝ,
    ∀ (a : A) (θ : ℝ),
      p a θ = c₀ a + c₁ a * Real.cos θ + s₁ a * Real.sin θ +
        c₂ a * Real.cos (2 * θ) + s₂ a * Real.sin (2 * θ)) ∧
    (∀ (a : A) (θ : ℝ), 0 ≤ p a θ ∧ p a θ ≤ 1) ∧
    (∀ θ : ℝ, ∑ a : A, p a θ = 1)

def wishpool_target_prop : Prop :=
  ∀ (A : Type) [Fintype A], 3 ≤ Fintype.card A →
    ∀ p : A → ℝ → ℝ,
      SpinOneRotationTarget.QuantumSpinOne p ↔ SpinOneRotationTarget.RotationSpinOne p
