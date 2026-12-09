import Mathlib

/-- Vertex scattering in the order (a₁₂, b₁₂, …, a₁ₙ, b₁ₙ). -/
noncomputable def AndradeSeveriniClaim1.scatteringMatrix {n : ℕ}
    (r : Fin (n - 1) → ℂ) (r1 t1 : ℂ) :
    Matrix (Fin (n - 1) × Fin 2) (Fin (n - 1) × Fin 2) ℂ :=
  fun p q =>
    if p.2 = 0 then
      if q.1 = p.1 ∧ q.2 = 1 then r p.1 else 0
    else if q.2 = 1 then 0 else if q.1 = p.1 then r1 else t1

/-- Both amplitude coordinates on an edge acquire the same propagation phase. -/
noncomputable def AndradeSeveriniClaim1.propagationMatrix {n : ℕ}
    (k : ℝ) (ℓ : Fin (n - 1) → ℝ) :
    Matrix (Fin (n - 1) × Fin 2) (Fin (n - 1) × Fin 2) ℂ :=
  Matrix.diagonal fun p => Complex.exp (Complex.I * k * ℓ p.1)

/-- Andrade–Severini, arXiv:1808.01154v2, Claim 1 in the quantum star-graph setting. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ (r : Fin (n - 1) → ℂ) (r1 t1 : ℂ) (k : ℝ)
    (ℓ : Fin (n - 1) → ℝ),
    0 < k →
    (∀ i, 0 < ℓ i) →
    AndradeSeveriniClaim1.scatteringMatrix r r1 t1 ∈
      Matrix.unitaryGroup (Fin (n - 1) × Fin 2) ℂ →
    ∃ w ∈ Matrix.unitaryGroup (Fin (n - 1) × Fin 2) ℂ,
      w * (AndradeSeveriniClaim1.scatteringMatrix r r1 t1 *
        AndradeSeveriniClaim1.propagationMatrix k ℓ) * star w =
        AndradeSeveriniClaim1.propagationMatrix k ℓ *
          AndradeSeveriniClaim1.scatteringMatrix r r1 t1
