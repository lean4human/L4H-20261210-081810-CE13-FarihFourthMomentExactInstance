import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open MeasureTheory
open scoped ENNReal

noncomputable def rawMoment (μ : Measure ℝ) (k : ℕ) : ℝ :=
  ∫ x, x ^ k ∂μ

def HasRawMoment (μ : Measure ℝ) (k : ℕ) (m : ℝ) : Prop :=
  Integrable (fun x : ℝ => x ^ k) μ ∧ rawMoment μ k = m

structure FirstThreeMoments (μ : Measure ℝ) : Prop where
  probability : IsProbabilityMeasure μ
  nonnegative : ∀ᵐ x ∂μ, 0 ≤ x
  first : HasRawMoment μ 1 1
  second : HasRawMoment μ 2 (5 / 3)
  third : HasRawMoment μ 3 3

def FirstFourMoments (μ : Measure ℝ) : Prop :=
  FirstThreeMoments μ ∧ HasRawMoment μ 4 (17 / 3)

def efficiency (x : ℝ) : ℝ := (1 + x)⁻¹

noncomputable def meanEfficiency (μ : Measure ℝ) : ℝ :=
  ∫ x, efficiency x ∂μ

noncomputable def uniform012 : Measure ℝ :=
  ENNReal.ofReal (1 / 3) • Measure.dirac 0 +
    ENNReal.ofReal (1 / 3) • Measure.dirac 1 +
    ENNReal.ofReal (1 / 3) • Measure.dirac 2

noncomputable def threeMomentWitness : Measure ℝ :=
  ENNReal.ofReal (10 / 27) • Measure.dirac 0 +
    ENNReal.ofReal (16 / 27) • Measure.dirac (3 / 2) +
    ENNReal.ofReal (1 / 27) • Measure.dirac 3

def wishpool_target_prop : Prop :=
  FirstFourMoments uniform012 ∧ meanEfficiency uniform012 = 11 / 18 ∧
    (∀ μ : Measure ℝ, FirstFourMoments μ → meanEfficiency μ ≤ 11 / 18) ∧
    (∀ μ : Measure ℝ, FirstFourMoments μ → ∀ a b : ℝ,
      ¬(∀ᵐ x ∂μ, x = a ∨ x = b)) ∧
    FirstThreeMoments threeMomentWitness ∧
    meanEfficiency threeMomentWitness = 37 / 60 ∧
    (∀ ν : Measure ℝ, FirstFourMoments ν →
      meanEfficiency ν < meanEfficiency threeMomentWitness)
