import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    ∀ omega : ℝ, 0 < omega →
      ∀ (charge : Fin n → ℤ) (x y : Fin n → ℝ),
        (∀ j, charge j ≠ 0) →
        Function.Injective (fun j => (x j, y j)) →
        let distanceSquared (j k : Fin n) : ℝ := (x j - x k) ^ 2 + (y j - y k) ^ 2
        (∀ j : Fin n,
          (-(charge j : ℝ) * omega * y j -
            (Finset.univ.erase j).sum (fun k =>
              (charge k : ℝ) * (y j - y k) / distanceSquared j k) = 0) ∧
          ((charge j : ℝ) * omega * x j +
            (Finset.univ.erase j).sum (fun k =>
              (charge k : ℝ) * (x j - x k) / distanceSquared j k) = 0)) →
        ∀ j : Fin n, ∃ k : Fin n, x k = -x j ∧ y k = -y j
