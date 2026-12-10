import Mathlib

abbrev DucciCorner : Type := ZMod 4

abbrev DucciPosition (n : ℕ) : Type := DucciCorner → ZMod n

def ducciStep {n : ℕ} (u : DucciPosition n) : DucciPosition n :=
  fun i => u i * u (i + 1)

def ducciPeriodic {n : ℕ} (u : DucciPosition n) : Prop :=
  ∃ L : ℕ, 0 < L ∧ ducciStep^[L] u = u

def ducciDiagonal {n : ℕ} (a : ZMod n) : DucciPosition n :=
  fun _ => a

def ducciInDiagonalCycle {n : ℕ} (u : DucciPosition n) : Prop :=
  ducciPeriodic u ∧ ∀ m : ℕ, ∃ a : ZMod n, ducciStep^[m] u = ducciDiagonal a

def ducciGenerator {n : ℕ} (x : (ZMod n)ˣ) : DucciPosition n :=
  fun i => if i = 1 then (x : ZMod n) else if i = 3 then ((x⁻¹ : (ZMod n)ˣ) : ZMod n) else 1

def ducciInGeneratorCycle {n : ℕ} (u : DucciPosition n) : Prop :=
  ducciPeriodic u ∧ ∃ (m : ℕ) (x : (ZMod n)ˣ), ducciStep^[m] u = ducciGenerator x

def ducciProduct {n : ℕ} (A B C : DucciPosition n) : DucciPosition n :=
  fun i => A i * B i * C i

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ u : DucciPosition n, ducciPeriodic u →
    (∀ i : DucciCorner, ¬ IsUnit (u i)) →
    ∃ A B C : DucciPosition n,
      ducciInDiagonalCycle A ∧ ducciInGeneratorCycle B ∧ ducciInGeneratorCycle C ∧
        u = ducciProduct A B C
