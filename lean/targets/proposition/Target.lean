import Mathlib

/-- Li–Tsai–Wang–Wong, Problem 1.1, second question. -/
def wishpool_target_prop : Prop :=
  ∀ (A B : Type) [NonUnitalCStarAlgebra A] [NonUnitalCStarAlgebra B]
    (T : A →ₗ[ℂ] B),
    Function.Bijective T →
    (∀ a b : A, ‖a + b‖ = ‖a‖ + ‖b‖ ↔
      ‖T a + T b‖ = ‖T a‖ + ‖T b‖) →
    ∃ (γ : ℂ) (U : A ≃ₗᵢ[ℂ] B), γ ≠ 0 ∧ ∀ a : A, T a = γ • U a
