module

public import Mathlib.Analysis.Calculus.ContDiff.Defs

@[expose] public section

namespace Mathoverflow312270

open scoped Topology ContDiff Matrix Real

/-- Pointwise contact condition `dz = sum_i y_i dx_i` on `R^n x R^n x R` at `p`. -/
def IsContactMapAt {n k : ℕ} (f : (Fin k → ℝ) → (Fin n → ℝ) × (Fin n → ℝ) × ℝ)
    (p : Fin k → ℝ) : Prop :=
  ∀ v : Fin k → ℝ, fderiv ℝ (fun q => (f q).2.2) p v =
    ∑ i, (f p).2.1 i * fderiv ℝ (fun q => (f q).1 i) p v

/-- Local uniform approximability of `f : R^k -> R^{2n+1}` by `C^infinity` contact maps. -/
def IsLocallySmoothContactApproximable {n k : ℕ}
    (f : (Fin k → ℝ) → (Fin n → ℝ) × (Fin n → ℝ) × ℝ) : Prop :=
  ∀ p : Fin k → ℝ, ∃ U : Set (Fin k → ℝ), IsOpen U ∧ p ∈ U ∧
    ∀ ε : ℝ, 0 < ε → ∃ g : (Fin k → ℝ) → (Fin n → ℝ) × (Fin n → ℝ) × ℝ,
      ContDiffOn ℝ (⊤ : ℕ∞) g U ∧ (∀ q ∈ U, IsContactMapAt g q) ∧ ∀ q ∈ U, ‖f q - g q‖ < ε

/-- Resolution of MathOverflow #312270 (Piotr Hajlasz, Question 2): a `C^1` contact map
`R^9 -> R^{11}` (`n = 5`, `k = 9`) not locally uniformly approximable by smooth contact maps. -/
theorem mathoverflow_312270 :
    ∃ f : (Fin 9 → ℝ) → (Fin 5 → ℝ) × (Fin 5 → ℝ) × ℝ,
      ContDiff ℝ 1 f ∧ (∀ p, IsContactMapAt f p) ∧ ¬IsLocallySmoothContactApproximable f := by
  sorry

/-- For every `k >= 9`, some `C^1` contact map `R^k -> R^{11}` has no local smooth contact
approximation. -/
theorem exists_nonapproximable_contact_of_ge_nine {k : ℕ} (hk : 9 ≤ k) :
    ∃ f : (Fin k → ℝ) → (Fin 5 → ℝ) × (Fin 5 → ℝ) × ℝ,
      ContDiff ℝ 1 f ∧ (∀ p, IsContactMapAt f p) ∧ ¬IsLocallySmoothContactApproximable f := by
  sorry

/-- Degenerate target `n = 0`: every `C^1` contact map `R^k -> R` is constant and hence locally
uniformly approximable by smooth contact maps. -/
theorem locallySmoothContactApproximable_of_target_zero {k : ℕ}
    (f : (Fin k → ℝ) → (Fin 0 → ℝ) × (Fin 0 → ℝ) × ℝ)
    (hf : ContDiff ℝ 1 f) (hc : ∀ p, IsContactMapAt f p) :
    IsLocallySmoothContactApproximable f := by
  sorry

end Mathoverflow312270

end
