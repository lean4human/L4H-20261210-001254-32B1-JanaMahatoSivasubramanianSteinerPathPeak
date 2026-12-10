import Mathlib

/-
Definitions adapted from TrureTuring at b253d330cf4d798996da941c53ba792e34f46e40.
See arXiv:2407.03309v1, Remark 23 and Conjecture 29.
-/

/-- A containing subpath on vertices from `a` to `b` has `b - a` edges. -/
noncomputable def JanaMahatoSivasubramanianSteinerPeak.steiner (n : ℕ) (S : Finset ℕ) : ℕ :=
  sInf {k | ∃ a b : ℕ, 1 ≤ a ∧ a ≤ b ∧ b ≤ n ∧ b - a = k ∧ ∀ v ∈ S, a ≤ v ∧ v ≤ b}

/-- The ordered row-space basis alternates `eᵢ = {i, i+1}` and `fᵢ = {i, i+2}`,
with `eₙ₋₁` last. -/
def JanaMahatoSivasubramanianSteinerPeak.basis (n : ℕ) (t : Fin (2 * n - 3)) : Finset ℕ :=
  if t.val % 2 = 0 then {t.val / 2 + 1, t.val / 2 + 2} else {t.val / 2 + 1, t.val / 2 + 3}

/-- The principal submatrix indexed by the ordered basis in both dimensions. -/
noncomputable def JanaMahatoSivasubramanianSteinerPeak.D (n : ℕ) :
    Matrix (Fin (2 * n - 3)) (Fin (2 * n - 3)) ℤ :=
  fun t u =>
    (JanaMahatoSivasubramanianSteinerPeak.steiner n
      (JanaMahatoSivasubramanianSteinerPeak.basis n t ∪ JanaMahatoSivasubramanianSteinerPeak.basis n u) : ℤ)

/-- Conjecture 29 says that every maximizing index among the nonleading coefficients is `n - 1`. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 5 < n → ∀ ℓ : ℕ, ℓ ≤ 2 * n - 4 →
    (∀ i : ℕ, i ≤ 2 * n - 4 →
      |(JanaMahatoSivasubramanianSteinerPeak.D n).charpoly.coeff i| ≤
        |(JanaMahatoSivasubramanianSteinerPeak.D n).charpoly.coeff ℓ|) → ℓ = n - 1
