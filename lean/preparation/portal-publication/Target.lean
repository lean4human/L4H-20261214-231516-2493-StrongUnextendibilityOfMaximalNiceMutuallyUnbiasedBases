import Mathlib

def niceMubInner {d : ℕ} (v w : Fin d → ℂ) : ℂ :=
  Finset.univ.sum (fun x : Fin d => star (v x) * w x)

def niceMubOrthonormal {d : ℕ} (basis : Fin d → Fin d → ℂ) : Prop :=
  ∀ i j : Fin d,
    niceMubInner (basis i) (basis j) = if i = j then (1 : ℂ) else 0

def niceMubErrorBasis {d : ℕ} {G : Type} [Group G] [Fintype G]
    (operators : G → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  Fintype.card G = d ^ 2 ∧
  operators 1 = 1 ∧
  (∀ g : G, niceMubOrthonormal (fun i x => operators g x i)) ∧
  (∀ g : G, g ≠ 1 → Matrix.trace (operators g) = 0) ∧
  (∀ g h : G, ∃ phase : ℂ, Complex.normSq phase = 1 ∧
    operators g * operators h = phase • operators (g * h))

def niceMubClass {d : ℕ} {G : Type} [One G] [DecidableEq G]
    (operators : G → Matrix (Fin d) (Fin d) ℂ)
    (indices : Finset G) (basis : Fin d → Fin d → ℂ) : Prop :=
  indices.card = d ∧
  (1 : G) ∈ indices ∧
  (∀ g ∈ indices, ∀ h ∈ indices,
    operators g * operators h = operators h * operators g) ∧
  (∀ g ∈ indices, ∀ i : Fin d, ∃ eigenvalue : ℂ,
    Matrix.mulVec (operators g) (basis i) = eigenvalue • basis i)

def wishpool_target_prop : Prop :=
  ∀ (r : ℕ) (p n : Fin r → ℕ) (count : ℕ),
    2 ≤ r → Function.Injective p → (∀ i, Nat.Prime (p i) ∧ 0 < n i) →
    (∀ i, count ≤ p i ^ n i + 1) → (∃ i, count = p i ^ n i + 1) →
    let d := Finset.univ.prod (fun i : Fin r => p i ^ n i)
    ∀ (G : Type) [Group G] [Fintype G] [DecidableEq G],
    ∀ (operators : G → Matrix (Fin d) (Fin d) ℂ)
      (classes : Fin count → Finset G)
      (bases : Fin count → Fin d → Fin d → ℂ),
      niceMubErrorBasis operators →
      (∀ b, niceMubClass operators (classes b) (bases b)) →
      (∀ b c, b ≠ c → ∀ g, g ∈ classes b → g ∈ classes c → g = 1) →
      (∀ b, niceMubOrthonormal (bases b)) →
      (∀ b c, b ≠ c → ∀ i j,
        Complex.normSq (niceMubInner (bases b i) (bases c j)) = (1 : ℝ) / d) →
      ¬ ∃ v : Fin d → ℂ, niceMubInner v v = 1 ∧
        ∀ b i, Complex.normSq (niceMubInner (bases b i) v) = (1 : ℝ) / d
