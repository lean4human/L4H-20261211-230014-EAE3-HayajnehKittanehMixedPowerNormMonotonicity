import Mathlib

open scoped ComplexOrder MatrixOrder

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (A B : Matrix (Fin n) (Fin n) ℂ), A.PosSemidef → B.IsHermitian →
    ∀ s t : ℝ, 1 / 2 ≤ s → s ≤ t → t ≤ 1 →
      ∀ (N : Matrix (Fin n) (Fin n) ℂ → ℝ),
        (∀ X, 0 ≤ N X) →
        (∀ X, N X = 0 ↔ X = 0) →
        (∀ X Y, N (X + Y) ≤ N X + N Y) →
        (∀ (c : ℂ) X, N (c • X) = ‖c‖ * N X) →
        (∀ (U V X : Matrix (Fin n) (Fin n) ℂ),
          U ∈ Matrix.unitaryGroup (Fin n) ℂ →
          V ∈ Matrix.unitaryGroup (Fin n) ℂ → N (U * X * V) = N X) →
        N (cfc (fun x : ℝ => x ^ s) A * B + B * cfc (fun x : ℝ => x ^ (1 - s)) A) ≤
          N (cfc (fun x : ℝ => x ^ t) A * B + B * cfc (fun x : ℝ => x ^ (1 - t)) A)
