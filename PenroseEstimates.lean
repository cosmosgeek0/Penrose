import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.LineDeriv.IntegrationByParts
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Supporting estimates for the spacetime Penrose argument

Checked with Lean 4.34.1 and mathlib at d13f23b723b8a846827a245b89c10fc7d3f11612.
In a mathlib environment at that revision, use
`lake env lean -DwarningAsError=true /path/to/PenroseEstimates.lean`.

The graph estimates use the positive-square identity from the October 2026
OpenAI manuscript *The spacetime Penrose inequality with charge and
original-data rigidity*. The stationary calculation raises a two-form with
the lapse-shift metric, proves positivity for every spatial shift, and
derives a vanishing twist from a flux budget and a horizon collar integral.
The geometric Stokes balance and collar bound are explicit hypotheses of
`stationaryTwistFromFlux`. Its conclusion is the spatial Frobenius equation.
-/

namespace Penrose

/-- A finite penalty suffices simultaneously for every member of a compact family. -/
theorem compactFrontierPenalty {X : Type*} [TopologicalSpace X] [CompactSpace X]
    (f q : X → ℝ) (x₀ : X) (c : ℝ) (hf : Continuous f) (hq : Continuous q)
    (hq0 : ∀ x, 0 ≤ q x) (hz : ∀ x, q x = 0 ↔ x = x₀) (hc : c < f x₀) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ x : X, c < f x + (n : ℝ) * q x := by
  let K : Set X := {x | f x ≤ c}
  have hK : IsCompact K := (isClosed_le hf continuous_const).isCompact
  have hpos : ∀ x ∈ K, (0 : ℝ) < q x := by
    intro x hx
    apply lt_of_le_of_ne (hq0 x)
    intro heq
    have hxc : f x ≤ c := hx
    rw [(hz x).mp heq.symm] at hxc
    exact (not_le_of_gt hc) hxc
  obtain ⟨d, hd, hfloor⟩ := hK.exists_forall_le' hq.continuousOn hpos
  obtain ⟨b, hb⟩ := hK.bddBelow_image hf.continuousOn
  obtain ⟨N, hN⟩ := exists_nat_gt ((c - b) / d)
  refine ⟨N, ?_⟩
  intro n hn x
  by_cases hx : x ∈ K
  · have hfx : b ≤ f x := hb ⟨x, hx, rfl⟩
    have hcast : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    have hmul : (N : ℝ) * d ≤ (n : ℝ) * q x :=
      (mul_le_mul_of_nonneg_right hcast hd.le).trans
        (mul_le_mul_of_nonneg_left (hfloor x hx) (Nat.cast_nonneg n))
    have hstrict := (div_lt_iff₀ hd).mp hN
    linarith
  · have hgt : c < f x := lt_of_not_ge (show ¬ f x ≤ c from hx)
    exact hgt.trans_le (le_add_of_nonneg_right (mul_nonneg (Nat.cast_nonneg n) (hq0 x)))

/-- A uniform first-order gain on the near-minimizers gives a finite-time
gain over the whole cut class. The competitors may have unbounded area. -/
theorem noncompactAreaEnvelope {X : Type*} (A L : X → ℝ) (P : ℝ → X → ℝ)
    (A₀ d c K : ℝ) (hA₀ : 0 ≤ A₀) (hd : 0 < d) (hc : 0 < c)
    (hA : ∀ x, A₀ ≤ A x) (hL : ∀ x, -K * A x ≤ L x)
    (hnear : ∀ x, A x < A₀ + d → c ≤ L x)
    (hP : ∀ t : ℝ, 0 < t → t < 1 → ∀ x,
      A x + t * L x - K * t ^ 2 * A x ≤ P t x) :
    ∃ ε : ℝ, 0 < ε ∧
      ∀ t : ℝ, 0 < t → t < ε → ∀ x, A₀ + (c / 2) * t ≤ P t x := by
  let B : ℝ := max 1 K
  let U : ℝ := A₀ + d
  have hB : 0 < B := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
  have hKB : K ≤ B := le_max_right _ _
  have hU : 0 < U := add_pos_of_nonneg_of_pos hA₀ hd
  have hUeq : U = A₀ + d := rfl
  refine ⟨min 1 (min (1 / (2 * B))
      (min ((c / 2) / (B * U)) (d / (2 * B * U + c / 2)))),
    lt_min zero_lt_one
      (lt_min (by positivity) (lt_min (by positivity) (by positivity))), ?_⟩
  intro t ht hε x
  rcases lt_min_iff.mp hε with ⟨ht1, hε⟩
  rcases lt_min_iff.mp hε with ⟨htB, hε⟩
  rcases lt_min_iff.mp hε with ⟨htU, htD⟩
  have htB' := (lt_div_iff₀ (by positivity : 0 < 2 * B)).mp htB
  have htU' := (lt_div_iff₀ (mul_pos hB hU)).mp htU
  have htD' := (lt_div_iff₀ (by positivity : 0 < 2 * B * U + c / 2)).mp htD
  have hAx : 0 ≤ A x := hA₀.trans (hA x)
  have hErr := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right hKB (sq_nonneg t)) hAx
  have hbase : A x + t * L x - B * t ^ 2 * A x ≤ P t x :=
    (sub_le_sub_left hErr _).trans (hP t ht ht1 x)
  by_cases hx : A x < U
  · have hsmall := mul_le_mul_of_nonneg_left hx.le (mul_nonneg hB.le (sq_nonneg t))
    have hpen := mul_le_mul_of_nonneg_left htU'.le ht.le
    have hlin := mul_le_mul_of_nonneg_left (hnear x hx) ht.le
    nlinarith only [hbase, hsmall, hpen, hlin, hA x]
  · have hcoef : 0 ≤ 1 - 2 * B * t := by nlinarith only [htB']
    have hgap := mul_le_mul_of_nonneg_left (le_of_not_gt hx) hcoef
    have hKx := mul_le_mul_of_nonneg_right hKB hAx
    have hLB : -(B * A x) ≤ L x := by nlinarith only [hKx, hL x]
    have hlin := mul_le_mul_of_nonneg_left hLB ht.le
    have htSquare : t ^ 2 ≤ t := by
      nlinarith only [mul_le_mul_of_nonneg_left ht1.le ht.le]
    have hquad := mul_le_mul_of_nonneg_left htSquare (mul_nonneg hB.le hAx)
    nlinarith only [hbase, hgap, hlin, hquad, htD', hUeq]

section ArbitraryShift

open Matrix
open scoped Matrix

abbrev Chart3 := Fin 3 → ℝ
abbrev Mat4 := Matrix (Fin 4) (Fin 4) ℝ

def squareSum (p : Chart3) : ℝ := ∑ i, p i ^ 2

def frameMetric (w : ℝ) (X : Chart3) : Mat4 :=
  !![-w, X 0, X 1, X 2; X 0, 1, 0, 0; X 1, 0, 1, 0; X 2, 0, 0, 1]

def scaledInverse (w : ℝ) (X : Chart3) : Mat4 :=
  let q := w + squareSum X
  !![-1, X 0, X 1, X 2;
     X 0, q - X 0 ^ 2, -(X 0 * X 1), -(X 0 * X 2);
     X 1, -(X 1 * X 0), q - X 1 ^ 2, -(X 1 * X 2);
     X 2, -(X 2 * X 0), -(X 2 * X 1), q - X 2 ^ 2]

/-- Components of a two-form in a spatial orthonormal frame and stationary
time coordinate. Its purely spatial part has spatial Hodge dual b. -/
def frameForm (p b : Chart3) : Mat4 :=
  !![0, p 0, p 1, p 2;
     -p 0, 0, b 2, -b 1;
     -p 1, -b 2, 0, b 0;
     -p 2, b 1, -b 0, 0]

def pairForms (f g : Mat4) : ℝ :=
  f 0 1 * g 0 1 + f 0 2 * g 0 2 + f 0 3 * g 0 3 +
    f 1 2 * g 1 2 + f 1 3 * g 1 3 + f 2 3 * g 2 3

theorem arbitraryShiftMetricProduct (w : ℝ) (X : Chart3) :
    scaledInverse w X * frameMetric w X = (w + squareSum X) • (1 : Mat4) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [scaledInverse, frameMetric, squareSum, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

/-- Twice antisymmetrizing is unnecessary when only the upper triangle is
paired. The positive denominator that was cleared is u⁴(W+δ)². -/
noncomputable def maxwellFluxNumerator (w δ : ℝ) (X p b : Chart3) : ℝ :=
  let g := scaledInverse w X
  pairForms (g * frameForm p b * g.transpose) (frameForm ((-δ) • p) ((w + δ) • b - p ⨯₃ X))

set_option maxHeartbeats 4000000 in
/-- Exact sum of squares for an arbitrary spatial shift, including X = 0
and W = 0. Here p represents dW and b represents the spatial dual of dα. -/
theorem maxwellFluxSquares (w δ : ℝ) (X p b : Chart3) :
    maxwellFluxNumerator w δ X p b =
      (w + squareSum X) * (squareSum (w • b - p ⨯₃ X) +
        (w + δ) * (X ⬝ᵥ b) ^ 2 + δ * w * squareSum b + δ * squareSum p) := by
  simp [maxwellFluxNumerator, scaledInverse, frameForm, pairForms, squareSum,
    Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_succ, vec3_dotProduct,
    cross_apply, Pi.smul_apply]
  ring

theorem maxwellFluxNonneg {w δ : ℝ} (hw : 0 ≤ w) (hδ : 0 ≤ δ) (X p b : Chart3) :
    0 ≤ maxwellFluxNumerator w δ X p b := by
  rw [maxwellFluxSquares]
  have hsum (x : Chart3) : 0 ≤ squareSum x := Finset.sum_nonneg (fun i _ => sq_nonneg (x i))
  exact mul_nonneg (add_nonneg hw (hsum X))
    (add_nonneg (add_nonneg (add_nonneg (hsum _)
      (mul_nonneg (add_nonneg hw hδ) (sq_nonneg _)))
      (mul_nonneg (mul_nonneg hδ hw) (hsum b))) (mul_nonneg hδ (hsum p)))

/-- Spatial density of the paired currents per unit stationary time,
after division by the lapse and regularization factors. -/
noncomputable def maxwellDensity (u w δ : ℝ) (X p b : Chart3) : ℝ :=
  maxwellFluxNumerator w δ X p b / (u * (w + squareSum X) * (w + δ) ^ 2)

noncomputable def twistLowerDensity (u w : ℝ) (X p b : Chart3) : ℝ :=
  squareSum (w • b - p ⨯₃ X) / (u * (w + 1) ^ 2)

noncomputable def collarElectricDensity (u w δ : ℝ) (p : Chart3) : ℝ :=
  δ * squareSum p / (u * (w + δ) ^ 2)

theorem squareSumNonneg (x : Chart3) : 0 ≤ squareSum x :=
  Finset.sum_nonneg fun i _ => sq_nonneg (x i)

/-- A single fixed nonnegative twist density works at all smaller
regularization parameters. This estimate also holds at interior null points. -/
theorem maxwellDensityLower {u w δ : ℝ} (X p b : Chart3) (hu : 0 < u)
    (hw : 0 ≤ w) (hδ : 0 < δ) (hδ₁ : δ ≤ 1) (hlapse : w + squareSum X = u ^ 2) :
    twistLowerDensity u w X p b + collarElectricDensity u w δ p ≤
      maxwellDensity u w δ X p b := by
  have hD : 0 < w + δ := add_pos_of_nonneg_of_pos hw hδ
  have hden : 0 < u * (w + δ) ^ 2 := mul_pos hu (sq_pos_of_pos hD)
  have hq : w + squareSum X ≠ 0 := by rw [hlapse]; positivity
  have heq : maxwellDensity u w δ X p b =
      (squareSum (w • b - p ⨯₃ X) + (w + δ) * (X ⬝ᵥ b) ^ 2 +
          δ * w * squareSum b + δ * squareSum p) / (u * (w + δ) ^ 2) := by
    rw [maxwellDensity, maxwellFluxSquares]
    field_simp [hq, hu.ne', hD.ne']
  have hmono : twistLowerDensity u w X p b ≤
      squareSum (w • b - p ⨯₃ X) / (u * (w + δ) ^ 2) := by
    apply div_le_div_of_nonneg_left (squareSumNonneg _) hden
    apply mul_le_mul_of_nonneg_left _ hu.le
    exact pow_le_pow_left₀ hD.le (add_le_add le_rfl hδ₁) 2
  rw [heq]
  calc
    _ ≤ squareSum (w • b - p ⨯₃ X) / (u * (w + δ) ^ 2) +
          collarElectricDensity u w δ p := add_le_add hmono le_rfl
    _ ≤ _ := by
      rw [collarElectricDensity, ← add_div]
      apply div_le_div_of_nonneg_right _ hden.le
      linarith only [mul_nonneg hD.le (sq_nonneg (X ⬝ᵥ b)),
        mul_nonneg (mul_nonneg hδ.le hw) (squareSumNonneg b)]

/-- The mixed time column survives across an interior zero of the Killing
norm. Its construction uses the same raised two-form as the spatial test. -/
theorem timeCurrentColumn (w : ℝ) (X p b : Chart3) :
    (fun i : Fin 3 =>
      (scaledInverse w X * frameForm p b * (scaledInverse w X).transpose) i.succ 0) =
      (w + squareSum X) • (p + X ⨯₃ b) := by
  funext i
  fin_cases i <;>
    simp [scaledInverse, frameForm, squareSum, Matrix.mul_apply, Matrix.transpose_apply,
      Fin.sum_univ_succ, cross_apply, Pi.smul_apply, vecHead, vecTail] <;> ring

/-- After the spatial Frobenius equation has been proved, the time
column has strictly positive outward flux on every positive regular
level of W. The contraction is written before division by the lapse. -/
theorem timeCurrentPairing (w : ℝ) (X p b : Chart3) (hF : w • b = p ⨯₃ X) :
    (p + X ⨯₃ b) ⬝ᵥ p = squareSum p + w * squareSum b := by
  rw [add_dotProduct, dotProduct_comm (X ⨯₃ b) p, triple_product_permutation p X b,
    triple_product_permutation X b p, ← hF, dotProduct_smul]
  simp only [squareSum, dotProduct, pow_two, smul_eq_mul]

end ArbitraryShift

section LocalFlux

open MeasureTheory

noncomputable def coordinateDerivative (i : Fin 3) (f : Chart3 → ℝ) (x : Chart3) : ℝ :=
  fderiv ℝ f x (Pi.single i (1 : ℝ))

set_option maxHeartbeats 1600000 in
/-- Weak integration of a divergence-free current density in a local
three-dimensional chart. A cutoff extension of Q away from the support
of the test can have arbitrary divergence. -/
theorem weakCurrentInChart (Q : Fin 3 → Chart3 → ℝ) (b : Chart3 → ℝ)
    (hQ : ∀ i, ContDiff ℝ 1 (Q i)) (hb : ContDiff ℝ 1 b) (hbc : HasCompactSupport b)
    (hdiv : ∀ x, b x ≠ 0 → (∑ i, coordinateDerivative i (Q i) x) = 0) :
    (∫ x, ∑ i, Q i x * coordinateDerivative i b x) = 0 := by
  classical
  have cD {f : Chart3 → ℝ} (hf : ContDiff ℝ 1 f) (i : Fin 3) :
      Continuous (coordinateDerivative i f) :=
    (contDiff_one_iff_fderiv.mp hf).2.clm_apply continuous_const
  have sD (i : Fin 3) : HasCompactSupport (coordinateDerivative i b) :=
    HasCompactSupport.fderiv_apply ℝ hbc (Pi.single i (1 : ℝ))
  have I₁ (i : Fin 3) : Integrable (fun x => coordinateDerivative i (Q i) x * b x) :=
    ((cD (hQ i) i).mul hb.continuous).integrable_of_hasCompactSupport
      (hbc.mul_left (f := coordinateDerivative i (Q i)))
  have I₂ (i : Fin 3) : Integrable (fun x => Q i x * coordinateDerivative i b x) :=
    ((hQ i).continuous.mul (cD hb i)).integrable_of_hasCompactSupport
      ((sD i).mul_left (f := Q i))
  have I₀ (i : Fin 3) : Integrable (fun x => Q i x * b x) :=
    ((hQ i).continuous.mul hb.continuous).integrable_of_hasCompactSupport
      (hbc.mul_left (f := Q i))
  have ibp (i : Fin 3) : (∫ x, Q i x * coordinateDerivative i b x) =
      -(∫ x, coordinateDerivative i (Q i) x * b x) := by
    unfold coordinateDerivative
    exact integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable
      (f := Q i) (g := b) (μ := (volume : Measure Chart3))
      (v := (Pi.single i (1 : ℝ) : Chart3)) (I₁ i) (I₂ i) (I₀ i)
      (fun x _ => (contDiff_one_iff_fderiv.mp (hQ i)).1 x)
      (fun x _ => (contDiff_one_iff_fderiv.mp hb).1 x)
  have hz (x : Chart3) : (∑ i, coordinateDerivative i (Q i) x) * b x = 0 := by
    by_cases hx : b x = 0
    · simp [hx]
    · rw [hdiv x hx, zero_mul]
  calc
    _ = ∑ i, ∫ x, Q i x * coordinateDerivative i b x :=
      integral_finsetSum Finset.univ (fun i _ => I₂ i)
    _ = ∑ i, -(∫ x, coordinateDerivative i (Q i) x * b x) :=
      Finset.sum_congr rfl (fun i _ => ibp i)
    _ = -(∫ x, ∑ i, coordinateDerivative i (Q i) x * b x) := by
      rw [Finset.sum_neg_distrib, integral_finsetSum Finset.univ (fun i _ => I₁ i)]
    _ = 0 := by simp only [← Finset.sum_mul, hz, integral_zero, neg_zero]

end LocalFlux

/-- The two trace squares in the graph scalar-curvature identity bound the
square of the prescribed height. Here z is the longitudinal tensor entry
divided by the warp coefficient. -/
theorem traceCoercivity (F z d v : ℝ) (hd : 0 ≤ d) (hd₁ : d ≤ 1) (hv : 0 ≤ v) :
    2 / 3 * F ^ 2 ≤ 3 / 4 * (F - 2 * d * z / 3) ^ 2 + d * (8 + v) / 3 * z ^ 2 := by
  have hcoeff : 0 ≤ 8 + v - 8 * d := by linarith
  have hrem := mul_nonneg (mul_nonneg hd hcoeff) (sq_nonneg z)
  nlinarith only [sq_nonneg (3 * d * z - F / 2), hrem]

/-- Axial and transverse derivative terms in the same curvature identity.
The longitudinal gradient is x, the transverse gradient has squared norm Y,
and a is the magnitude of the tilt. -/
theorem gradientCoercivity (p d a x z Y : ℝ)
    (hp : 0 ≤ p) (hd : 0 ≤ d) (ha : a ^ 2 ≤ 1) (hY : 0 ≤ Y) :
    3 / 4 * (Y + d * x ^ 2) ≤
      (2 * p + 1 - a ^ 2 / 4) * Y +
      (2 * p + 1) * d * (x + a * z) ^ 2 + d * (8 + a ^ 2) / 3 * z ^ 2 := by
  have ht : 0 ≤ (2 * p + (1 - a ^ 2) / 4) * Y :=
    mul_nonneg (by linarith) hY
  have hwarp := mul_nonneg (mul_nonneg hp hd) (sq_nonneg (x + a * z))
  have hax := mul_nonneg hd (sq_nonneg (x / 2 + 2 * a * z))
  have hrem := mul_nonneg (mul_nonneg hd (sub_nonneg.mpr ha)) (sq_nonneg z)
  nlinarith only [ht, hwarp, hax, hrem]

/-- Saturation of the two causal cones aligns their spatial parts and
annihilates the matter term wherever the lapse-shift pair is timelike. -/
theorem causalDustAlignment {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (u μ : ℝ) (X J : H) (hu : 0 ≤ u) (hX : ‖X‖ ≤ u) (hJ : ‖J‖ ≤ μ)
    (hactive : u * μ + inner ℝ J X = 0) :
    u • J + μ • X = 0 ∧ μ ^ 2 * (u ^ 2 - ‖X‖ ^ 2) = 0 := by
  have hμ : 0 ≤ μ := (norm_nonneg J).trans hJ
  have hJgap : 0 ≤ μ ^ 2 - ‖J‖ ^ 2 := by
    nlinarith only [mul_nonneg (sub_nonneg.mpr hJ) (add_nonneg hμ (norm_nonneg J))]
  have hXgap : 0 ≤ u ^ 2 - ‖X‖ ^ 2 := by
    nlinarith only [mul_nonneg (sub_nonneg.mpr hX) (add_nonneg hu (norm_nonneg X))]
  have h₁ := mul_nonneg (sq_nonneg u) hJgap
  have h₂ := mul_nonneg (sq_nonneg μ) hXgap
  have h₃ := sq_nonneg ‖u • J + μ • X‖
  have hsum : u ^ 2 * (μ ^ 2 - ‖J‖ ^ 2) +
      μ ^ 2 * (u ^ 2 - ‖X‖ ^ 2) + ‖u • J + μ • X‖ ^ 2 = 0 := by
    calc
      _ = 2 * u * μ * (u * μ + inner ℝ J X) := by
        rw [norm_add_sq_real]
        simp only [norm_smul, Real.norm_eq_abs, abs_of_nonneg hu,
          abs_of_nonneg hμ, real_inner_smul_left, real_inner_smul_right]
        ring
      _ = 0 := by rw [hactive, mul_zero]
  have hnormsq : ‖u • J + μ • X‖ ^ 2 = 0 := by linarith only [hsum, h₁, h₂, h₃]
  have hprod : ‖u • J + μ • X‖ * ‖u • J + μ • X‖ = 0 := by
    simpa only [pow_two] using hnormsq
  exact ⟨norm_eq_zero.mp ((mul_eq_zero.mp hprod).elim id id),
    by linarith only [hsum, h₁, h₂, h₃]⟩

private theorem inverseRoots {x y ell Γ : ℝ}
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hl : 0 < ell) (hΓ : 0 ≤ Γ)
    (h : ell * x ^ 5 ≤ y ^ 5 + Γ * y * x ^ 4) :
    ell ^ 5 * x ^ 5 ≤ (ell + 1 + Γ) ^ 5 * y ^ 5 := by
  have hlin : ell * x ≤ (ell + 1 + Γ) * y := by
    by_cases hxy : x ≤ y
    · exact (mul_le_mul_of_nonneg_left hxy hl.le).trans
        (mul_le_mul_of_nonneg_right (by linarith : ell ≤ ell + 1 + Γ) hy)
    · have hyx : y < x := lt_of_not_ge hxy
      have hxpos : 0 < x := lt_of_le_of_lt hy hyx
      have h4 := pow_le_pow_left₀ hy hyx.le 4
      have h5 : y ^ 5 ≤ y * x ^ 4 := by
        calc
          y ^ 5 = y * y ^ 4 := by ring
          _ ≤ y * x ^ 4 := mul_le_mul_of_nonneg_left h4 hy
      have hprod : (ell * x) * x ^ 4 ≤ ((1 + Γ) * y) * x ^ 4 := by
        nlinarith only [h, h5]
      have hcut : ell * x ≤ (1 + Γ) * y := by
        by_contra! hlt
        exact (not_lt_of_ge hprod) (mul_lt_mul_of_pos_right hlt (pow_pos hxpos 4))
      exact hcut.trans (mul_le_mul_of_nonneg_right (by linarith : 1 + Γ ≤ ell + 1 + Γ) hy)
  simpa only [mul_pow] using (pow_le_pow_left₀ (mul_nonneg hl.le hx) hlin 5)

/-- Absorbing the sublinear error in the scalar inverse estimate. -/
theorem normalizedInverse {X e ell Γ : ℝ}
    (hX : 0 ≤ X) (he : 0 ≤ e) (hl : 0 < ell) (hΓ : 0 ≤ Γ)
    (h : ell * X ≤ e + Γ * e ^ (1 / 5 : ℝ) * X ^ (4 / 5 : ℝ)) :
    X ≤ ((ell + 1 + Γ) / ell) ^ 5 * e := by
  let x := X ^ (1 / 5 : ℝ)
  let y := e ^ (1 / 5 : ℝ)
  have hx5 : x ^ 5 = X := by
    change (X ^ (1 / 5 : ℝ)) ^ (5 : ℕ) = X
    rw [← Real.rpow_mul_natCast hX]
    norm_num
  have hy5 : y ^ 5 = e := by
    change (e ^ (1 / 5 : ℝ)) ^ (5 : ℕ) = e
    rw [← Real.rpow_mul_natCast he]
    norm_num
  have hx4 : x ^ 4 = X ^ (4 / 5 : ℝ) := by
    change (X ^ (1 / 5 : ℝ)) ^ (4 : ℕ) = X ^ (4 / 5 : ℝ)
    rw [← Real.rpow_mul_natCast hX]
    norm_num
  have hroot : ell * x ^ 5 ≤ y ^ 5 + Γ * y * x ^ 4 := by
    rw [hx5, hy5, hx4]
    exact h
  have hpow := inverseRoots (Real.rpow_nonneg hX _) (Real.rpow_nonneg he _) hl hΓ hroot
  change ell ^ 5 * x ^ 5 ≤ (ell + 1 + Γ) ^ 5 * y ^ 5 at hpow
  rw [hx5, hy5] at hpow
  calc
    X ≤ ((ell + 1 + Γ) ^ 5 * e) / ell ^ 5 :=
      (le_div_iff₀ (pow_pos hl 5)).2 (by nlinarith only [hpow])
    _ = ((ell + 1 + Γ) / ell) ^ 5 * e := by
      rw [div_pow]
      ring

/-- The implicit conformal time is uniquely determined, also on plateaus
of the warp and at zero height gradient. The equation is written to the
fourth power so only the ordinary real exponential is needed. -/
theorem implicitTimeUnique (l : ℝ → ℝ) (hlc : Continuous l)
    (hlm : Monotone l) (hl : ∀ t, 0 ≤ l t ∧ l t ≤ 1)
    {r η Y : ℝ} (hr : 0 ≤ r) (hη : 0 < η) (hY : 0 < Y) :
    ∃! t : ℝ, Real.exp (4 * t) * (1 + (r * l t / η) ^ 2) = Y ^ 4 := by
  let D : ℝ → ℝ := fun t => 1 + (r * l t / η) ^ 2
  let B : ℝ := 1 + (r / η) ^ 2
  let Z : ℝ := Y ^ 4
  let a := Real.log (Z / B) / 4
  let b := Real.log Z / 4
  let F : ℝ → ℝ := fun t => Real.exp (4 * t) * D t
  have hZ : 0 < Z := pow_pos hY 4
  have hB1 : 1 ≤ B := by
    dsimp only [B]
    linarith [sq_nonneg (r / η)]
  have hB : 0 < B := by linarith
  have hq : 0 < Z / B := div_pos hZ hB
  have hqZ : Z / B ≤ Z := (div_le_iff₀ hB).2 (by
    nlinarith only [mul_nonneg hZ.le (sub_nonneg.mpr hB1)])
  have hab : a ≤ b := div_le_div_of_nonneg_right (Real.log_le_log hq hqZ) (by norm_num)
  have hpos (t : ℝ) : 0 ≤ r * l t / η := div_nonneg (mul_nonneg hr (hl t).1) hη.le
  have hD1 (t : ℝ) : 1 ≤ D t := by
    dsimp only [D]
    linarith [sq_nonneg (r * l t / η)]
  have hDB (t : ℝ) : D t ≤ B := by
    have hmul : r * l t ≤ r := by
      simpa only [mul_one] using mul_le_mul_of_nonneg_left (hl t).2 hr
    exact add_le_add le_rfl (pow_le_pow_left₀ (hpos t)
      (div_le_div_of_nonneg_right hmul hη.le) 2)
  have hDm : Monotone D := by
    intro s t hst
    exact add_le_add le_rfl (pow_le_pow_left₀ (hpos s)
      (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (hlm hst) hr) hη.le) 2)
  have hf : Continuous F := by
    dsimp only [F, D]
    fun_prop
  have hstrict : StrictMono F := by
    intro s t hst
    calc
      F s < Real.exp (4 * t) * D s :=
        mul_lt_mul_of_pos_right (Real.exp_lt_exp.mpr (by linarith)) (by linarith [hD1 s])
      _ ≤ F t := mul_le_mul_of_nonneg_left (hDm hst.le) (Real.exp_pos _).le
  have ea : Real.exp (4 * a) = Z / B := by
    rw [show 4 * a = Real.log (Z / B) by dsimp only [a]; ring, Real.exp_log hq]
  have eb : Real.exp (4 * b) = Z := by
    rw [show 4 * b = Real.log Z by dsimp only [b]; ring, Real.exp_log hZ]
  have hleft : F a ≤ Z := by
    change Real.exp (4 * a) * D a ≤ Z
    rw [ea]
    calc
      (Z / B) * D a ≤ (Z / B) * B := mul_le_mul_of_nonneg_left (hDB a) hq.le
      _ = Z := div_mul_cancel₀ Z hB.ne'
  have hright : Z ≤ F b := by
    change Z ≤ Real.exp (4 * b) * D b
    rw [eb]
    simpa only [mul_one] using mul_le_mul_of_nonneg_left (hD1 b) hZ.le
  obtain ⟨t, _, ht⟩ := intermediate_value_Icc hab hf.continuousOn
    (show Z ∈ Set.Icc (F a) (F b) from ⟨hleft, hright⟩)
  refine ⟨t, ht, ?_⟩
  intro s hs
  exact hstrict.injective (show F s = F t from hs.trans ht.symm)

section HorizonCollar

open Set Filter MeasureTheory
open scoped Topology Interval Matrix

private noncomputable def collarKernel (δ t : ℝ) : ℝ := δ / (t + δ) ^ 2

private lemma collarKernel_cont {a δ : ℝ} (hδ : 0 < δ) :
    ContinuousOn (collarKernel δ) (Icc (0 : ℝ) a) := by
  unfold collarKernel
  apply ContinuousOn.div continuousOn_const ((continuousOn_id.add continuousOn_const).pow 2)
  intro x hx
  exact pow_ne_zero 2 (ne_of_gt (add_pos_of_nonneg_of_pos hx.1 hδ))

private lemma collarKernel_mass {a δ : ℝ} (ha : 0 < a) (hδ : 0 < δ) :
    (∫ t in (0 : ℝ)..a, collarKernel δ t) = a / (a + δ) := by
  have hD : ∀ x ∈ uIcc (0 : ℝ) a,
      HasDerivAt (fun y : ℝ => y / (y + δ)) (collarKernel δ x) x := by
    intro x hx
    rw [uIcc_of_le ha.le] at hx
    have hn : x + δ ≠ 0 := ne_of_gt (add_pos_of_nonneg_of_pos hx.1 hδ)
    convert (hasDerivAt_id x).fun_div ((hasDerivAt_id x).add_const δ) hn using 1 <;>
      simp [collarKernel, id_eq]
  simpa using intervalIntegral.integral_eq_sub_of_hasDerivAt hD
    ((collarKernel_cont hδ).intervalIntegrable_of_Icc ha.le)

private lemma centeredCollar {a : ℝ} (ha : 0 < a) {f : ℝ → ℝ}
    (hf : ContinuousOn f (Icc 0 a)) (hz : f 0 = 0) :
    Tendsto (fun δ : ℝ => ∫ t in (0 : ℝ)..a, collarKernel δ t * f t) (𝓝[>] 0) (𝓝 0) := by
  have h0 : (0 : ℝ) ∈ Icc 0 a := ⟨le_rfl, ha.le⟩
  obtain ⟨u, _, hu⟩ := isCompact_Icc.exists_isMaxOn ⟨0, h0⟩ hf.abs
  rw [Metric.tendsto_nhdsWithin_nhds]
  intro e he
  obtain ⟨r, hr, hrsmall⟩ :=
    (Metric.continuousWithinAt_iff.mp (hf 0 h0)) (e / 2) (by positivity)
  let C : ℝ := |f u| / r ^ 2
  have hC : 0 ≤ C := div_nonneg (abs_nonneg _) (sq_nonneg _)
  have hpos : 0 < 2 * (a * C + 1) := by positivity
  refine ⟨e / (2 * (a * C + 1)), div_pos he hpos, ?_⟩
  intro δ hδ hsmall
  change 0 < δ at hδ
  have hsmall' : δ * (2 * (a * C + 1)) < e := (lt_div_iff₀ hpos).mp (by
    simpa [Real.dist_eq, abs_of_pos hδ] using hsmall)
  have hk := collarKernel_cont (a := a) hδ
  have hk0 (t : ℝ) : 0 ≤ collarKernel δ t := div_nonneg hδ.le (sq_nonneg _)
  have maj (t : ℝ) (ht : t ∈ Icc 0 a) :
      |collarKernel δ t * f t| ≤ collarKernel δ t * (e / 2) + δ * C := by
    rw [abs_mul, abs_of_nonneg (hk0 t)]
    by_cases htr : t < r
    · have hft : |f t| < e / 2 := by
        simpa [Real.dist_eq, hz] using
          hrsmall ht (by simpa [Real.dist_eq, abs_of_nonneg ht.1] using htr)
      exact (mul_le_mul_of_nonneg_left hft.le (hk0 t)).trans
        (le_add_of_nonneg_right (mul_nonneg hδ.le hC))
    · have hrd : r ≤ t + δ := by linarith [le_of_not_gt htr]
      have hsq : r ^ 2 ≤ (t + δ) ^ 2 := by nlinarith [mul_self_le_mul_self hr.le hrd]
      have hrat : |f t| / (t + δ) ^ 2 ≤ C := by
        exact (div_le_div_of_nonneg_right (hu ht) (sq_nonneg _)).trans
          (div_le_div_of_nonneg_left (abs_nonneg _) (sq_pos_of_pos hr) hsq)
      calc
        collarKernel δ t * |f t| = δ * (|f t| / (t + δ) ^ 2) := by
          unfold collarKernel
          ring
        _ ≤ δ * C := mul_le_mul_of_nonneg_left hrat hδ.le
        _ ≤ _ := le_add_of_nonneg_left (mul_nonneg (hk0 t) (by positivity))
  have hconst : ContinuousOn (fun _ : ℝ => δ * C) (Icc 0 a) := continuousOn_const
  have hkhalf : ContinuousOn (fun t : ℝ => collarKernel δ t * (e / 2)) (Icc 0 a) :=
    hk.mul continuousOn_const
  have hmassle : a / (a + δ) ≤ 1 := (div_le_iff₀ (add_pos ha hδ)).mpr (by linarith)
  have hbound : |∫ t in (0 : ℝ)..a, collarKernel δ t * f t| ≤ e / 2 + a * (δ * C) := by
    calc
      _ ≤ ∫ t in (0 : ℝ)..a, |collarKernel δ t * f t| :=
        intervalIntegral.abs_integral_le_integral_abs ha.le
      _ ≤ ∫ t in (0 : ℝ)..a, collarKernel δ t * (e / 2) + δ * C :=
        intervalIntegral.integral_mono_on ha.le
          ((hk.mul hf).abs.intervalIntegrable_of_Icc ha.le)
          ((hkhalf.add hconst).intervalIntegrable_of_Icc ha.le) maj
      _ = (a / (a + δ)) * (e / 2) + a * (δ * C) := by
        rw [intervalIntegral.integral_add (hkhalf.intervalIntegrable_of_Icc ha.le)
          (hconst.intervalIntegrable_of_Icc ha.le), intervalIntegral.integral_mul_const,
          collarKernel_mass ha hδ, intervalIntegral.integral_const]
        simp [smul_eq_mul]
      _ ≤ _ := by nlinarith [mul_le_mul_of_nonneg_right hmassle (by positivity : 0 ≤ e / 2)]
  rw [Real.dist_eq, sub_zero]
  exact hbound.trans_lt (by nlinarith [hsmall'])

/-- Concentration in the horizon level coordinate for the stationary flux. -/
theorem collarConcentration {a : ℝ} (ha : 0 < a) {f : ℝ → ℝ}
    (hf : ContinuousOn f (Icc 0 a)) :
    Tendsto (fun δ : ℝ => ∫ t in (0 : ℝ)..a, δ / (t + δ) ^ 2 * f t)
      (𝓝[>] 0) (𝓝 (f 0)) := by
  let g : ℝ → ℝ := fun t => f t - f 0
  have hg : ContinuousOn g (Icc 0 a) := hf.sub continuousOn_const
  have hcen := centeredCollar ha hg (show g 0 = 0 by simp [g])
  have hrat : ContinuousAt (fun δ : ℝ => a / (a + δ)) 0 :=
    continuousAt_const.div (continuousAt_const.add continuousAt_id) (by simpa using ha.ne')
  have hm : Tendsto (fun δ : ℝ => a / (a + δ)) (𝓝[>] 0) (𝓝 1) := by
    simpa [ha.ne'] using hrat.tendsto.mono_left (nhdsWithin_le_nhds : 𝓝[>] (0 : ℝ) ≤ 𝓝 0)
  have hsum : Tendsto (fun δ : ℝ => (∫ t in (0 : ℝ)..a, collarKernel δ t * g t) +
      (a / (a + δ)) * f 0) (𝓝[>] 0) (𝓝 (f 0)) := by
    simpa using hcen.add (hm.mul_const (f 0))
  apply hsum.congr'
  filter_upwards [self_mem_nhdsWithin] with δ hδ
  change 0 < δ at hδ
  have hk := collarKernel_cont (a := a) hδ
  change (∫ t in (0 : ℝ)..a, collarKernel δ t * g t) + a / (a + δ) * f 0 =
    ∫ t in (0 : ℝ)..a, collarKernel δ t * f t
  rw [← collarKernel_mass ha hδ, ← intervalIntegral.integral_mul_const,
    ← intervalIntegral.integral_add (f := fun t => collarKernel δ t * g t)
      (g := fun t => collarKernel δ t * f 0) ((hk.mul hg).intervalIntegrable_of_Icc ha.le)
      ((hk.mul (continuousOn_const : ContinuousOn (fun _ : ℝ => f 0) (Icc 0 a))).intervalIntegrable_of_Icc ha.le)]
  apply intervalIntegral.integral_congr
  intro t _
  dsimp [g]
  ring

/-- A nonnegative interior contribution must vanish when the integrated
horizon collar exhausts the limiting boundary flux. -/
theorem collarExhaustsFlux {a w interior : ℝ} {f : ℝ → ℝ}
    (ha : 0 < a) (hw : 0 < w) (hf : ContinuousOn f (Icc 0 a))
    (hinterior : 0 ≤ interior)
    (hflux : ∀ᶠ δ : ℝ in 𝓝[>] 0,
      interior + (∫ t in (0 : ℝ)..a, δ / (t + δ) ^ 2 * f t) ≤
        f 0 * (w / (w + δ))) : interior = 0 := by
  have hleft := (tendsto_const_nhds (x := interior) (f := 𝓝[>] (0 : ℝ))).add
    (collarConcentration ha hf)
  have hcont : ContinuousAt (fun δ : ℝ => w / (w + δ)) 0 :=
    continuousAt_const.div (continuousAt_const.add continuousAt_id) (by simpa using hw.ne')
  have hrat : Tendsto (fun δ : ℝ => w / (w + δ)) (𝓝[>] 0) (𝓝 1) := by
    simpa [hw.ne'] using hcont.tendsto.mono_left (nhdsWithin_le_nhds : 𝓝[>] (0 : ℝ) ≤ 𝓝 0)
  have hright : Tendsto (fun δ : ℝ => f 0 * (w / (w + δ))) (𝓝[>] 0) (𝓝 (f 0)) := by
    simpa using hrat.const_mul (f 0)
  have hlim := le_of_tendsto_of_tendsto hleft hright hflux
  linarith

/-- In the integrated stationary identity the twist receives the weight
`W³ / (W + δ)²`. One fixed integrable weight suffices to recover its
vanishing wherever W is positive, even on a space of infinite volume. -/
theorem twistVanishesOfCollarFlux {X : Type*} [MeasurableSpace X] (ν : Measure X)
    (W T : X → ℝ) {a w : ℝ} {f : ℝ → ℝ} (ha : 0 < a) (hw : 0 < w)
    (hf : ContinuousOn f (Icc 0 a)) (hW : ∀ x, 0 ≤ W x) (hT : ∀ x, 0 ≤ T x)
    (hint : ∀ δ : ℝ, 0 < δ → Integrable (fun x => W x ^ 3 / (W x + δ) ^ 2 * T x) ν)
    (hflux : ∀ᶠ δ : ℝ in 𝓝[>] 0,
      (∫ x, W x ^ 3 / (W x + δ) ^ 2 * T x ∂ν) +
      (∫ t in (0 : ℝ)..a, δ / (t + δ) ^ 2 * f t) ≤ f 0 * (w / (w + δ))) :
    ∀ᵐ x ∂ν, 0 < W x → T x = 0 := by
  let density (δ : ℝ) (x : X) := W x ^ 3 / (W x + δ) ^ 2 * T x
  have hnonneg (x : X) : 0 ≤ density 1 x :=
    mul_nonneg (div_nonneg (pow_nonneg (hW x) _) (sq_nonneg _)) (hT x)
  have hsmall : ∀ᶠ δ : ℝ in 𝓝[>] 0, δ < 1 :=
    mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (by norm_num : (0 : ℝ) < 1))
  have hzero : (∫ x, density 1 x ∂ν) = 0 := by
    apply collarExhaustsFlux ha hw hf (integral_nonneg hnonneg)
    filter_upwards [hflux, self_mem_nhdsWithin, hsmall] with δ hbudget hδ hδ₁
    change 0 < δ at hδ
    have hmono (x : X) : density 1 x ≤ density δ x := by
      apply mul_le_mul_of_nonneg_right _ (hT x)
      apply div_le_div_of_nonneg_left (pow_nonneg (hW x) 3) (sq_pos_of_pos (add_pos_of_nonneg_of_pos (hW x) hδ))
      exact pow_le_pow_left₀ (add_nonneg (hW x) hδ.le)
        (by linarith only [hδ₁.le] : W x + δ ≤ W x + 1) 2
    exact (add_le_add_left (integral_mono (hint 1 one_pos) (hint δ hδ) hmono) _).trans hbudget
  have hae := (integral_eq_zero_iff_of_nonneg hnonneg (hint 1 one_pos)).mp hzero
  filter_upwards [hae] with x hx
  intro hxpos
  change W x ^ 3 / (W x + 1) ^ 2 * T x = 0 at hx
  exact (mul_eq_zero.mp hx).resolve_left (ne_of_gt (div_pos (pow_pos hxpos 3)
    (sq_pos_of_pos (add_pos hxpos one_pos))))

/-- The regularized flux balance and its horizon level integral force the
spatial Frobenius equation W b = dW × X. Vector b is the spatial Hodge
dual of dα. The statement uses the actual raised-matrix pairing and allows
an arbitrary measurable interior null set. -/
theorem stationaryTwistFromFlux {M : Type*} [MeasurableSpace M] (ν : Measure M)
    (u W : M → ℝ) (X p b : M → Chart3) {a w : ℝ} {f : ℝ → ℝ}
    (ha : 0 < a) (hw : 0 < w) (hf : ContinuousOn f (Icc 0 a))
    (hu : ∀ x, 0 < u x) (hW : ∀ x, 0 ≤ W x)
    (hlapse : ∀ x, W x + squareSum (X x) = u x ^ 2)
    (hRm : AEStronglyMeasurable (fun x => twistLowerDensity (u x) (W x) (X x) (p x) (b x)) ν)
    (hEm : ∀ δ : ℝ, 0 < δ →
      AEStronglyMeasurable (fun x => collarElectricDensity (u x) (W x) δ (p x)) ν)
    (hI : ∀ δ : ℝ, 0 < δ →
      Integrable (fun x => maxwellDensity (u x) (W x) δ (X x) (p x) (b x)) ν)
    (hcollar : ∀ᶠ δ : ℝ in 𝓝[>] 0,
      (∫ t in (0 : ℝ)..a, δ / (t + δ) ^ 2 * f t) ≤
        ∫ x, collarElectricDensity (u x) (W x) δ (p x) ∂ν)
    (hstokes : ∀ᶠ δ : ℝ in 𝓝[>] 0,
      (∫ x, maxwellDensity (u x) (W x) δ (X x) (p x) (b x) ∂ν) ≤
        f 0 * (w / (w + δ))) :
    ∀ᵐ x ∂ν, W x • b x = p x ⨯₃ X x := by
  let R := fun x => twistLowerDensity (u x) (W x) (X x) (p x) (b x)
  let E := fun δ x => collarElectricDensity (u x) (W x) δ (p x)
  let I := fun δ x => maxwellDensity (u x) (W x) δ (X x) (p x) (b x)
  have hRpos (x) : 0 ≤ R x :=
    div_nonneg (squareSumNonneg _) (mul_nonneg (hu x).le (sq_nonneg _))
  have hEpos (δ) (hδ : 0 < δ) (x) : 0 ≤ E δ x :=
    div_nonneg (mul_nonneg hδ.le (squareSumNonneg _)) (mul_nonneg (hu x).le (sq_nonneg _))
  have hpair (δ) (hδ : 0 < δ) (hδ₁ : δ ≤ 1) (x) : R x + E δ x ≤ I δ x :=
    maxwellDensityLower (X x) (p x) (b x) (hu x) (hW x) hδ hδ₁ (hlapse x)
  have hRint : Integrable R ν := (hI 1 one_pos).mono' hRm (Eventually.of_forall (fun x => by
    rw [Real.norm_eq_abs, abs_of_nonneg (hRpos x)]
    exact (le_add_of_nonneg_right (hEpos 1 one_pos x)).trans (hpair 1 one_pos le_rfl x)))
  have hsmall : ∀ᶠ δ : ℝ in 𝓝[>] 0, δ < 1 :=
    mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds (by norm_num : (0 : ℝ) < 1))
  have hzero : (∫ x, R x ∂ν) = 0 := by
    apply collarExhaustsFlux ha hw hf (integral_nonneg hRpos)
    filter_upwards [hstokes, hcollar, self_mem_nhdsWithin, hsmall] with δ hs hc hδ hδ₁
    change 0 < δ at hδ
    have hEint : Integrable (E δ) ν := (hI δ hδ).mono' (hEm δ hδ) (Eventually.of_forall (fun x => by
      rw [Real.norm_eq_abs, abs_of_nonneg (hEpos δ hδ x)]
      exact (le_add_of_nonneg_left (hRpos x)).trans (hpair δ hδ hδ₁.le x)))
    calc
      _ ≤ (∫ x, R x ∂ν) + ∫ x, E δ x ∂ν := add_le_add le_rfl hc
      _ = ∫ x, R x + E δ x ∂ν := (integral_add hRint hEint).symm
      _ ≤ ∫ x, I δ x ∂ν := integral_mono (hRint.add hEint) (hI δ hδ) (hpair δ hδ hδ₁.le)
      _ ≤ _ := hs
  filter_upwards [(integral_eq_zero_iff_of_nonneg hRpos hRint).mp hzero] with x hx
  have hden : 0 < u x * (W x + 1) ^ 2 :=
    mul_pos (hu x) (sq_pos_of_pos (add_pos_of_nonneg_of_pos (hW x) one_pos))
  change squareSum (W x • b x - p x ⨯₃ X x) / (u x * (W x + 1) ^ 2) = 0 at hx
  have hsum := ((div_eq_zero_iff).mp hx).resolve_right hden.ne'
  apply sub_eq_zero.mp
  funext i
  have hi : (W x • b x - p x ⨯₃ X x) i ^ 2 ≤ squareSum (W x • b x - p x ⨯₃ X x) :=
    Finset.single_le_sum (f := fun j => (W x • b x - p x ⨯₃ X x) j ^ 2)
      (fun j _ => sq_nonneg _) (Finset.mem_univ i)
  rw [hsum] at hi
  exact sq_eq_zero_iff.mp (le_antisymm hi (sq_nonneg _))

end HorizonCollar


section CutoffChartIntegration

open MeasureTheory

private theorem cutoffIntegrable (Q : Fin 3 → Chart3 → ℝ) (a b : Chart3 → ℝ)
    (hQ : ∀ i, ContDiff ℝ 1 (Q i)) (ha : ContDiff ℝ 1 a) (hb : ContDiff ℝ 1 b)
    (hs : HasCompactSupport a ∨ HasCompactSupport b) :
    Integrable (fun x => a x * ∑ i, Q i x * coordinateDerivative i b x) := by
  classical
  simp only [Finset.mul_sum]
  apply integrable_finsetSum
  intro i _
  have cd : Continuous (coordinateDerivative i b) :=
    (contDiff_one_iff_fderiv.mp hb).2.clm_apply continuous_const
  apply (ha.continuous.mul ((hQ i).continuous.mul cd)).integrable_of_hasCompactSupport
  rcases hs with h | h
  · exact h.mul_right (f' := fun x => Q i x * coordinateDerivative i b x)
  · have hc : HasCompactSupport (coordinateDerivative i b) :=
      HasCompactSupport.fderiv_apply ℝ h (Pi.single i (1 : ℝ))
    exact (hc.mul_left (f := Q i)).mul_left (f := a)

/-- A compact cutoff transfers the chart derivative from a scalar test to
the cutoff. The test itself need not have compact support. -/
theorem cutoffGreenInChart (Q : Fin 3 → Chart3 → ℝ) (χ β : Chart3 → ℝ)
    (hQ : ∀ i, ContDiff ℝ 1 (Q i)) (hχ : ContDiff ℝ 1 χ) (hβ : ContDiff ℝ 1 β)
    (hc : HasCompactSupport χ)
    (hdiv : ∀ x, χ x ≠ 0 → (∑ i, coordinateDerivative i (Q i) x) = 0) :
    (∫ x, χ x * ∑ i, Q i x * coordinateDerivative i β x) =
      -(∫ x, β x * ∑ i, Q i x * coordinateDerivative i χ x) := by
  classical
  have hz := weakCurrentInChart Q (χ * β) hQ (hχ.mul hβ) (hc.mul_right (f' := β))
    (by
      intro x hx
      apply hdiv x
      intro h
      exact hx (by simp [Pi.mul_apply, h]))
  have hprod (x : Chart3) (i : Fin 3) : coordinateDerivative i (χ * β) x =
      χ x * coordinateDerivative i β x + β x * coordinateDerivative i χ x := by
    simp only [coordinateDerivative,
      fderiv_mul ((contDiff_one_iff_fderiv.mp hχ).1 x) ((contDiff_one_iff_fderiv.mp hβ).1 x),
      add_apply, smul_apply, smul_eq_mul]
  have hsplit (x : Chart3) : (∑ i, Q i x * coordinateDerivative i (χ * β) x) =
      χ x * (∑ i, Q i x * coordinateDerivative i β x) +
      β x * (∑ i, Q i x * coordinateDerivative i χ x) := by
    simp only [Finset.mul_sum]
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [hprod]
    ring
  simp_rw [hsplit] at hz
  rw [integral_add (cutoffIntegrable Q χ β hQ hχ hβ (.inl hc))
        (cutoffIntegrable Q β χ hQ hβ hχ (.inr hc))] at hz
  linarith only [hz]

/-- The three spatial components of a covector test are paired with the
three divergence-free current rows and integrated with one common cutoff. -/
theorem spatialCutoffGreenInChart
    (Q : Fin 3 → Fin 3 → Chart3 → ℝ) (χ : Chart3 → ℝ) (β : Fin 3 → Chart3 → ℝ)
    (hQ : ∀ j i, ContDiff ℝ 1 (Q j i)) (hχ : ContDiff ℝ 1 χ)
    (hβ : ∀ j, ContDiff ℝ 1 (β j)) (hc : HasCompactSupport χ)
    (hdiv : ∀ j x, χ x ≠ 0 → (∑ i, coordinateDerivative i (Q j i) x) = 0) :
    (∫ x, χ x * ∑ j, ∑ i, Q j i x * coordinateDerivative i (β j) x) =
      -(∫ x, ∑ j, β j x * ∑ i, Q j i x * coordinateDerivative i χ x) := by
  classical
  let L (j : Fin 3) (x : Chart3) := χ x * ∑ i, Q j i x * coordinateDerivative i (β j) x
  let R (j : Fin 3) (x : Chart3) := β j x * ∑ i, Q j i x * coordinateDerivative i χ x
  have hL (j : Fin 3) : Integrable (L j) :=
    cutoffIntegrable (Q j) χ (β j) (hQ j) hχ (hβ j) (.inl hc)
  have hR (j : Fin 3) : Integrable (R j) :=
    cutoffIntegrable (Q j) (β j) χ (hQ j) (hβ j) hχ (.inr hc)
  have hrow (j : Fin 3) : (∫ x, L j x) = -(∫ x, R j x) :=
    cutoffGreenInChart (Q j) χ (β j) (hQ j) hχ (hβ j) hc (hdiv j)
  have expand (x : Chart3) :
      χ x * (∑ j, ∑ i, Q j i x * coordinateDerivative i (β j) x) = ∑ j, L j x := by
    rw [Finset.mul_sum]
  simp_rw [expand]
  change (∫ x, ∑ j, L j x) = -(∫ x, ∑ j, R j x)
  rw [integral_finsetSum Finset.univ (fun j _ => hL j),
      integral_finsetSum Finset.univ (fun j _ => hR j)]
  simp only [hrow, Finset.sum_neg_distrib]

end CutoffChartIntegration

section RemovingCutoffs

open Filter MeasureTheory Set
open scoped Topology
/-- Remove a sequence of compact tests at one fixed field regularization.
The inner error lives in a shrinking collar, and the outer error has
the asymptotically flat annulus exponent. -/
theorem uncutIntegralEqZero {X : Type*} [MeasurableSpace X] (μ : Measure X)
    (I G s : X → ℝ) (χ J : ℕ → X → ℝ) (e : ℕ → ℝ) (C q : ℝ)
    (hI : Integrable I μ) (hG : Integrable G μ)
    (hχm : ∀ n, AEStronglyMeasurable (χ n) μ)
    (hJm : ∀ n, AEStronglyMeasurable (J n) μ)
    (hχb : ∀ n, ∀ᵐ x ∂μ, 0 ≤ χ n x ∧ χ n x ≤ 1)
    (hχlim : ∀ᵐ x ∂μ, Tendsto (fun n => χ n x) atTop (𝓝 1))
    (hJb : ∀ n, ∀ᵐ x ∂μ, ‖J n x‖ ≤ G x)
    (hsupp : ∀ n : ℕ, ∀ᵐ x ∂μ, J n x ≠ 0 →
      0 < s x ∧ s x ≤ 1 / ((n : ℝ) + 1))
    (hq : (1 / 2 : ℝ) < q)
    (he : ∀ n : ℕ, |e n| ≤ C * ((n : ℝ) + 1) ^ (1 - 2 * q))
    (htest : ∀ n, (∫ x, χ n x * I x ∂μ) + (∫ x, J n x ∂μ) + e n = 0) :
    (∫ x, I x ∂μ) = 0 := by
  have hN : Tendsto (fun n : ℕ => (n : ℝ) + 1) atTop atTop :=
    tendsto_atTop_mono
      (fun n : ℕ => (show (n : ℝ) ≤ (n : ℝ) + 1 by linarith))
      tendsto_natCast_atTop_atTop
  have hwidth : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) atTop (𝓝 0) := by
    simpa only [one_div, Function.comp_def] using tendsto_inv_atTop_zero.comp hN
  have hJs : ∀ᵐ x ∂μ, ∀ n : ℕ, J n x ≠ 0 →
      0 < s x ∧ s x ≤ 1 / ((n : ℝ) + 1) := ae_all_iff.mpr hsupp
  have hJlim : ∀ᵐ x ∂μ, Tendsto (fun n => J n x) atTop (𝓝 0) := by
    filter_upwards [hJs] with x hx
    have hzero : (fun n => J n x) =ᶠ[atTop] (fun _ : ℕ => (0 : ℝ)) := by
      by_cases hpos : 0 < s x
      · have hsmall : ∀ᶠ n : ℕ in atTop, 1 / ((n : ℝ) + 1) < s x :=
          hwidth.eventually (Iio_mem_nhds hpos)
        filter_upwards [hsmall] with n hn
        by_contra hne
        exact (not_le_of_gt hn) ((hx n hne).2)
      · filter_upwards with n
        by_contra hne
        exact hpos ((hx n hne).1)
    exact (tendsto_const_nhds :
      Tendsto (fun _ : ℕ => (0 : ℝ)) atTop (𝓝 0)).congr' hzero.symm
  have hInner : Tendsto (fun n => ∫ x, J n x ∂μ) atTop (𝓝 0) := by
    simpa using (tendsto_integral_of_dominated_convergence (F := J)
      (f := fun _ : X => (0 : ℝ)) G hJm hG hJb hJlim)
  have hCut : Tendsto (fun n => ∫ x, χ n x * I x ∂μ) atTop (𝓝 (∫ x, I x ∂μ)) := by
    apply tendsto_integral_of_dominated_convergence (fun x => ‖I x‖)
      (fun n => (hχm n).mul hI.aestronglyMeasurable) hI.norm
    · intro n
      filter_upwards [hχb n] with x hx
      change ‖χ n x * I x‖ ≤ ‖I x‖
      rw [norm_mul, Real.norm_eq_abs (χ n x), abs_of_nonneg hx.1]
      simpa only [one_mul] using mul_le_mul_of_nonneg_right hx.2 (norm_nonneg (I x))
    · filter_upwards [hχlim] with x hx
      simpa using hx.mul (tendsto_const_nhds (x := I x))
  have hpow : Tendsto (fun n : ℕ => ((n : ℝ) + 1) ^ (1 - 2 * q)) atTop (𝓝 0) := by
    simpa only [Function.comp_def, neg_sub] using
      (tendsto_rpow_neg_atTop (show 0 < 2 * q - 1 by linarith)).comp hN
  have hbound : Tendsto (fun n : ℕ => C * ((n : ℝ) + 1) ^ (1 - 2 * q))
      atTop (𝓝 0) := by
    simpa only [mul_zero] using (tendsto_const_nhds (x := C)).mul hpow
  have hOuter : Tendsto e atTop (𝓝 0) :=
    squeeze_zero_norm (fun n => by simpa only [Real.norm_eq_abs] using he n) hbound
  have hsum : Tendsto
      (fun n : ℕ => (∫ x, χ n x * I x ∂μ) + (∫ x, J n x ∂μ) + e n)
      atTop (𝓝 (∫ x, I x ∂μ)) := by
    simpa only [add_zero] using (hCut.add hInner).add hOuter
  simp only [htest] at hsum
  exact tendsto_nhds_unique hsum tendsto_const_nhds

end RemovingCutoffs

section SignedFluxLimit

open Filter MeasureTheory
open scoped Topology
/-- If an integrable majorant controls the positive deficits and they eventually vanish
almost everywhere, nonpositive total flux forces the nonnegative density to vanish. -/
theorem vanishingOfSpatialDeficits {α : Type*} [MeasurableSpace α] (ν : Measure α)
    (R G : α → ℝ) (I : ℕ → α → ℝ)
    (hR : AEStronglyMeasurable R ν) (hR0 : ∀ᵐ x ∂ν, 0 ≤ R x)
    (hG : Integrable G ν) (hI : ∀ n, Integrable (I n) ν)
    (hflux : ∀ n, (∫ x, I n x ∂ν) ≤ 0)
    (hdom : ∀ n, ∀ᵐ x ∂ν, max (R x - I n x) 0 ≤ G x)
    (hevent : ∀ᵐ x ∂ν, ∀ᶠ n in atTop, R x ≤ I n x) :
    Integrable R ν ∧ R =ᵐ[ν] 0 := by
  let J (n : ℕ) (x : α) : ℝ := max (R x - I n x) 0
  have hclip : Continuous (fun z : ℝ => max z 0) := continuous_id.max continuous_const
  have hJm (n : ℕ) : AEStronglyMeasurable (J n) ν :=
    hclip.comp_aestronglyMeasurable (hR.sub (hI n).aestronglyMeasurable)
  have hJb (n : ℕ) : ∀ᵐ x ∂ν, ‖J n x‖ ≤ G x := by
    filter_upwards [hdom n] with x hx
    change ‖max (R x - I n x) 0‖ ≤ G x
    rwa [Real.norm_eq_abs, abs_of_nonneg (le_max_right (R x - I n x) 0)]
  have hJi (n : ℕ) : Integrable (J n) ν := hG.mono' (hJm n) (hJb n)
  have hgap (n : ℕ) (x : α) : R x ≤ I n x + J n x :=
    sub_le_iff_le_add'.mp (le_max_left (R x - I n x) 0)
  have hRi : Integrable R ν := ((hI 0).add (hJi 0)).mono_nonneg hR hR0
    (Eventually.of_forall (hgap 0))
  have hJlim : ∀ᵐ x ∂ν, Tendsto (fun n => J n x) atTop (𝓝 0) := by
    filter_upwards [hevent] with x hx
    apply (tendsto_congr' (f₂ := fun _ : ℕ => (0 : ℝ)) ?_).mpr tendsto_const_nhds
    filter_upwards [hx] with n hn
    exact max_eq_right (sub_nonpos.mpr hn)
  have hintlim : Tendsto (fun n => ∫ x, J n x ∂ν) atTop (𝓝 0) := by
    simpa using tendsto_integral_of_dominated_convergence
      (f := fun _ : α => (0 : ℝ)) G hJm hG hJb hJlim
  have hbound (n : ℕ) : (∫ x, R x ∂ν) ≤ ∫ x, J n x ∂ν := by
    calc
      (∫ x, R x ∂ν) ≤ ∫ x, I n x + J n x ∂ν :=
        integral_mono_ae hRi ((hI n).add (hJi n)) (Eventually.of_forall (hgap n))
      _ = (∫ x, I n x ∂ν) + ∫ x, J n x ∂ν := integral_add (hI n) (hJi n)
      _ ≤ _ := add_le_of_nonpos_left (hflux n)
  exact ⟨hRi, (integral_eq_zero_iff_of_nonneg_ae hR0 hRi).mp
    (le_antisymm (ge_of_tendsto' hintlim hbound) (integral_nonneg_of_ae hR0))⟩

end SignedFluxLimit

section SpatialRegularization

open Matrix Filter Set
open scoped Matrix Topology

noncomputable def spatialFluxNumerator (w δ : ℝ) (X p b : Chart3) : ℝ :=
  let g := scaledInverse w X
  pairForms (g * frameForm p b * g.transpose) (frameForm 0 ((w + δ) • b - p ⨯₃ X))

noncomputable def spatialFluxDensity (u w δ : ℝ) (X p b : Chart3) : ℝ :=
  spatialFluxNumerator w δ X p b / (u * (w + squareSum X) * (w + δ) ^ 2)

set_option maxHeartbeats 4000000 in
theorem spatialFluxNumeratorExpansion (w δ : ℝ) (X p b : Chart3) :
    spatialFluxNumerator w δ X p b = (w + squareSum X) *
      (squareSum (w • b - p ⨯₃ X) + δ * (b ⬝ᵥ (w • b - p ⨯₃ X)) +
        (w + δ) * (X ⬝ᵥ b) ^ 2) := by
  simp [spatialFluxNumerator, scaledInverse, frameForm, pairForms, squareSum,
    Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_succ, vec3_dotProduct,
    cross_apply, Pi.smul_apply, vecHead, vecTail]
  ring

theorem spatialFluxDensityExpansion {u w δ : ℝ} (X p b : Chart3) (hu : 0 < u)
    (hlapse : w + squareSum X = u ^ 2) :
    spatialFluxDensity u w δ X p b =
      (squareSum (w • b - p ⨯₃ X) + δ * (b ⬝ᵥ (w • b - p ⨯₃ X)) +
       (w + δ) * (X ⬝ᵥ b) ^ 2) / (u * (w + δ) ^ 2) := by
  have hq : w + squareSum X ≠ 0 := by rw [hlapse]; positivity
  rw [spatialFluxDensity, spatialFluxNumeratorExpansion]
  rw [show u * (w + squareSum X) * (w + δ) ^ 2 =
      (w + squareSum X) * (u * (w + δ) ^ 2) by ring, mul_div_mul_left _ _ hq]

private theorem spatialTwistComparison {u w δ : ℝ} (X p b : Chart3) (hu : 0 < u)
    (hw : 0 ≤ w) (hδ : 0 < δ) (hδ₁ : δ ≤ 1) :
    twistLowerDensity u w X p b ≤ squareSum (w • b - p ⨯₃ X) / (u * (w + δ) ^ 2) := by
  have hd := add_pos_of_nonneg_of_pos hw hδ
  apply div_le_div_of_nonneg_left (squareSumNonneg _) (mul_pos hu (sq_pos_of_pos hd))
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hd.le (add_le_add le_rfl hδ₁) 2) hu.le

private theorem spatialSquareExpansion (r b : Chart3) (δ : ℝ) :
    squareSum (r + δ • b) = squareSum r + 2 * δ * (b ⬝ᵥ r) + δ ^ 2 * squareSum b := by
  simp [squareSum, vec3_dotProduct, Fin.sum_univ_succ, Pi.smul_apply]
  ring

theorem spatialFluxDeficitBound {u w δ : ℝ} (X p b : Chart3) (hu : 0 < u)
    (hw : 0 ≤ w) (hδ : 0 < δ) (hδ₁ : δ ≤ 1) (hlapse : w + squareSum X = u ^ 2) :
    twistLowerDensity u w X p b / 2 - spatialFluxDensity u w δ X p b ≤
      squareSum b / (2 * u) := by
  let r := w • b - p ⨯₃ X
  let N := squareSum r + δ * (b ⬝ᵥ r) + (w + δ) * (X ⬝ᵥ b) ^ 2
  let d := u * (w + δ) ^ 2
  have hd := add_pos_of_nonneg_of_pos hw hδ
  have hdpos : 0 < d := mul_pos hu (sq_pos_of_pos hd)
  have he := spatialFluxDensityExpansion (δ := δ) X p b hu hlapse
  change spatialFluxDensity u w δ X p b = N / d at he
  have hm := spatialTwistComparison X p b hu hw hδ hδ₁
  change twistLowerDensity u w X p b ≤ squareSum r / d at hm
  have hs := squareSumNonneg (r + δ • b)
  rw [spatialSquareExpansion] at hs
  have hscale : δ ^ 2 ≤ (w + δ) ^ 2 :=
    pow_le_pow_left₀ hδ.le (le_add_of_nonneg_left hw) 2
  have hnum : squareSum r / 2 - N ≤ squareSum b * (w + δ) ^ 2 / 2 := by
    dsimp only [N]
    linarith only [hs, mul_nonneg hd.le (sq_nonneg (X ⬝ᵥ b)),
      mul_le_mul_of_nonneg_left hscale (squareSumNonneg b)]
  rw [he]
  calc
    _ ≤ squareSum r / d / 2 - N / d :=
      sub_le_sub_right (div_le_div_of_nonneg_right hm (by norm_num)) _
    _ = (squareSum r / 2 - N) / d := by ring
    _ ≤ (squareSum b * (w + δ) ^ 2 / 2) / d :=
      div_le_div_of_nonneg_right hnum hdpos.le
    _ = _ := by
      dsimp only [d]
      field_simp [hu.ne', hd.ne']

theorem spatialFluxDeficitEventually {u w : ℝ} (X p b : Chart3) (hu : 0 < u)
    (hw : 0 ≤ w) (hlapse : w + squareSum X = u ^ 2) :
    ∀ᶠ δ : ℝ in 𝓝[>] 0, twistLowerDensity u w X p b / 2 - spatialFluxDensity u w δ X p b ≤ 0 := by
  let r := w • b - p ⨯₃ X
  have hlinear : ∀ᶠ δ : ℝ in 𝓝[>] 0, 0 ≤ squareSum r / 2 + δ * (b ⬝ᵥ r) := by
    by_cases hr : r = 0
    · simp [hr, squareSum]
    · have hpos : 0 < squareSum r := by
        by_contra! h
        apply hr
        funext i
        have hi : r i ^ 2 ≤ squareSum r := Finset.single_le_sum (f := fun j => r j ^ 2)
          (fun j _ => sq_nonneg _) (Finset.mem_univ i)
        exact sq_eq_zero_iff.mp (le_antisymm (hi.trans h) (sq_nonneg _))
      have hc : ContinuousAt (fun t : ℝ => squareSum r / 2 + t * (b ⬝ᵥ r)) 0 :=
        continuousAt_const.add (continuousAt_id.mul continuousAt_const)
      have h0 : 0 < squareSum r / 2 + 0 * (b ⬝ᵥ r) := by simp [half_pos hpos]
      have hnear := hc.tendsto.eventually (Ioi_mem_nhds h0)
      exact (hnear.filter_mono nhdsWithin_le_nhds).mono fun _ ht => le_of_lt ht
  have hsmall : ∀ᶠ δ : ℝ in 𝓝[>] 0, δ < 1 :=
    mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds zero_lt_one)
  filter_upwards [self_mem_nhdsWithin, hsmall, hlinear] with δ hδ hδ₁ hlin
  change 0 < δ at hδ
  have hd := add_pos_of_nonneg_of_pos hw hδ
  have hm := spatialTwistComparison X p b hu hw hδ hδ₁.le
  have hnum : squareSum r / 2 ≤ squareSum r + δ * (b ⬝ᵥ r) + (w + δ) * (X ⬝ᵥ b) ^ 2 := by
    linarith only [hlin, mul_nonneg hd.le (sq_nonneg (X ⬝ᵥ b))]
  rw [sub_nonpos, spatialFluxDensityExpansion X p b hu hlapse]
  calc
    _ ≤ squareSum r / (u * (w + δ) ^ 2) / 2 :=
      div_le_div_of_nonneg_right hm (by norm_num)
    _ = (squareSum r / 2) / (u * (w + δ) ^ 2) := by ring
    _ ≤ _ := div_le_div_of_nonneg_right hnum (mul_nonneg hu.le (sq_nonneg _))

end SpatialRegularization

section ChartBarriers

open MeasureTheory
open scoped BigOperators

private noncomputable def superlevelPrimitive (a s : ℝ) : ℝ :=
  ∫ t in a..s, max (t - a) 0

private theorem superlevelPrimitive_deriv (a s : ℝ) :
    HasDerivAt (superlevelPrimitive a) (max (s - a) 0) s := by
  have hc : Continuous (fun t : ℝ => max (t - a) 0) :=
    (continuous_id.sub continuous_const).max continuous_const
  exact intervalIntegral.integral_hasDerivAt_right (hc.intervalIntegrable _ _)
    hc.aestronglyMeasurable.stronglyMeasurableAtFilter hc.continuousAt

private theorem superlevelPrimitive_contDiff (a : ℝ) : ContDiff ℝ 1 (superlevelPrimitive a) := by
  refine contDiff_one_iff_deriv.mpr ⟨fun s => (superlevelPrimitive_deriv a s).differentiableAt, ?_⟩
  have h : deriv (superlevelPrimitive a) = fun s => max (s - a) 0 :=
    funext fun s => (superlevelPrimitive_deriv a s).deriv
  rw [h]
  exact (continuous_id.sub continuous_const).max continuous_const

private theorem superlevelPrimitive_zero {a s : ℝ} (hs : s ≤ a) :
    superlevelPrimitive a s = 0 := by
  unfold superlevelPrimitive
  calc
    _ = ∫ _ in a..s, (0 : ℝ) := intervalIntegral.integral_congr (fun x hx => by
      rw [Set.uIcc_of_ge hs] at hx
      exact max_eq_right (sub_nonpos.mpr hx.2))
    _ = 0 := by simp

private theorem superlevelPrimitive_pos {a s : ℝ} (hs : a < s) :
    0 < superlevelPrimitive a s := by
  apply intervalIntegral.integral_pos hs
  · exact ((continuous_id.sub continuous_const).max continuous_const).continuousOn
  · exact fun _ _ => le_max_right _ _
  · exact ⟨s, ⟨hs.le, le_rfl⟩, lt_of_lt_of_le (sub_pos.mpr hs) (le_max_left _ _)⟩

/-- A divergence-free current density prevents a compact positive excursion of W.
Only on the open superlevel are divergence and coercivity required. -/
theorem chartNoCompactSuperlevel (W : Chart3 → ℝ) (Q : Fin 3 → Chart3 → ℝ) (a : ℝ)
    (hW : ContDiff ℝ 1 W) (hQ : ∀ i, ContDiff ℝ 1 (Q i))
    (K : Set Chart3) (hK : IsCompact K) (houtside : ∀ x ∉ K, W x ≤ a)
    (hdiv : ∀ x, a < W x → (∑ i, coordinateDerivative i (Q i) x) = 0)
    (hcoerce : ∀ x, a < W x → ∃ c : ℝ, 0 < c ∧
      c * ‖fderiv ℝ W x‖ ^ 2 ≤ ∑ i, Q i x * coordinateDerivative i W x) :
    ∀ x, W x ≤ a := by
  classical
  let b := fun x => superlevelPrimitive a (W x)
  have hb : ContDiff ℝ 1 b := (superlevelPrimitive_contDiff a).comp hW
  have hbc : HasCompactSupport b := HasCompactSupport.of_support_subset_isCompact hK (by
    intro x hx
    by_contra h
    exact hx (superlevelPrimitive_zero (houtside x h)))
  have hDb (x : Chart3) : fderiv ℝ b x = max (W x - a) 0 • fderiv ℝ W x :=
    ((superlevelPrimitive_deriv a (W x)).comp_hasFDerivAt x
      ((contDiff_one_iff_fderiv.mp hW).1 x).hasFDerivAt).fderiv
  let G := fun x => ∑ i, Q i x * coordinateDerivative i b x
  have Gfactor (x : Chart3) : G x =
      max (W x - a) 0 * ∑ i, Q i x * coordinateDerivative i W x := by
    dsimp [G, coordinateDerivative]
    rw [hDb, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    simp only [smul_apply, smul_eq_mul]
    ring
  have Gnonneg : 0 ≤ G := by
    intro x
    rw [Gfactor]
    by_cases h : a < W x
    · obtain ⟨c, hc, hbound⟩ := hcoerce x h
      exact mul_nonneg (le_max_right _ _) ((mul_nonneg hc.le (sq_nonneg _)).trans hbound)
    · simp [max_eq_right (sub_nonpos.mpr (le_of_not_gt h))]
  have Gcontinuous : Continuous G := by
    apply continuous_finsetSum
    intro i _
    exact (hQ i).continuous.mul
      ((contDiff_one_iff_fderiv.mp hb).2.clm_apply continuous_const)
  have Gcompact : HasCompactSupport G := by
    apply HasCompactSupport.of_support_subset_isCompact hbc
    intro x hx
    by_contra hn
    apply hx
    dsimp [G, coordinateDerivative]
    simp [fderiv_of_notMem_tsupport ℝ hn]
  have Gint : (∫ x, G x) = 0 := weakCurrentInChart Q b hQ hb hbc (fun x hx =>
    hdiv x (lt_of_not_ge (fun h => hx (superlevelPrimitive_zero h))))
  have Gzero : G = 0 := Measure.eq_of_ae_eq
    ((integral_eq_zero_iff_of_nonneg Gnonneg
      (Gcontinuous.integrable_of_hasCompactSupport Gcompact)).mp Gint)
    Gcontinuous continuous_const
  have hdbzero (x : Chart3) : fderiv ℝ b x = 0 := by
    rw [hDb]
    by_cases h : a < W x
    · obtain ⟨c,hc,hle⟩ := hcoerce x h
      have hz := congrFun Gzero x
      rw [Gfactor] at hz
      have hmul : 0 < max (W x - a) 0 := (sub_pos.mpr h).trans_le (le_max_left _ _)
      have hscalar := (mul_eq_zero.mp hz).resolve_left hmul.ne'
      rw [hscalar] at hle
      have : fderiv ℝ W x = 0 := by
        by_contra ne
        exact (not_lt_of_ge hle) (mul_pos hc (sq_pos_of_pos (norm_pos_iff.mpr ne)))
      simp [this]
    · simp [max_eq_right (sub_nonpos.mpr (le_of_not_gt h))]
  have hconst := isLocallyConstant_of_fderiv_eq_zero (contDiff_one_iff_fderiv.mp hb).1 hdbzero
  obtain ⟨y, hy⟩ := (Set.ne_univ_iff_exists_notMem K).mp hK.ne_univ
  intro x
  by_contra! h
  have hz := hconst.apply_eq_of_preconnectedSpace x y
  exact (superlevelPrimitive_pos h).ne' (hz.trans (superlevelPrimitive_zero (houtside y hy)))

/-- The corresponding lower barrier follows by reversing the signs of W and Q. -/
theorem chartNoCompactSublevel (W : Chart3 → ℝ) (Q : Fin 3 → Chart3 → ℝ) (a : ℝ)
    (hW : ContDiff ℝ 1 W) (hQ : ∀ i, ContDiff ℝ 1 (Q i))
    (K : Set Chart3) (hK : IsCompact K) (houtside : ∀ x ∉ K, a ≤ W x)
    (hdiv : ∀ x, W x < a → (∑ i, coordinateDerivative i (Q i) x) = 0)
    (hcoerce : ∀ x, W x < a → ∃ c : ℝ, 0 < c ∧
      c * ‖fderiv ℝ W x‖ ^ 2 ≤ ∑ i, Q i x * coordinateDerivative i W x) :
    ∀ x, a ≤ W x := by
  classical
  have negD (f : Chart3 → ℝ) (i : Fin 3) (x : Chart3) :
      coordinateDerivative i (-f) x = -(coordinateDerivative i f x) := by
    simp [coordinateDerivative, fderiv_neg]
  have H := chartNoCompactSuperlevel (-W) (fun i => -Q i) (-a) hW.neg
    (fun i => (hQ i).neg) K hK (fun x hx => neg_le_neg (houtside x hx))
    (fun x hx => by
      simp_rw [negD, Finset.sum_neg_distrib, hdiv x (neg_lt_neg_iff.mp hx), neg_zero])
    (fun x hx => by
      obtain ⟨c, hc, h⟩ := hcoerce x (neg_lt_neg_iff.mp hx)
      exact ⟨c, hc, by simpa only [fderiv_neg, norm_neg, negD, Pi.neg_apply, neg_mul_neg] using! h⟩)
  exact fun x => neg_le_neg_iff.mp (H x)

end ChartBarriers

section SpatialExhaustion

open Filter MeasureTheory
open scoped Topology Matrix

/-- Data from compact tests of a single regularized current. The cutoff
index controls both the width of the deleted collar and the radius of the
outer annulus. Its error constants may depend on the current regularization. -/
structure CompactFluxTests {M : Type*} [MeasurableSpace M] [TopologicalSpace M]
    (ν : Measure M) (I : M → ℝ) (q : ℝ) where
  cutoff : ℕ → M → ℝ
  collarDistance : M → ℝ
  collarError : ℕ → M → ℝ
  collarMajorant : M → ℝ
  endError : ℕ → ℝ
  endConstant : ℝ
  integrable : Integrable I ν
  majorantIntegrable : Integrable collarMajorant ν
  compact : ∀ k, HasCompactSupport (cutoff k)
  cutoffMeasurable : ∀ k, AEStronglyMeasurable (cutoff k) ν
  errorMeasurable : ∀ k, AEStronglyMeasurable (collarError k) ν
  cutoffBounds : ∀ k, ∀ᵐ x ∂ν, 0 ≤ cutoff k x ∧ cutoff k x ≤ 1
  cutoffLimit : ∀ᵐ x ∂ν, Tendsto (fun k => cutoff k x) atTop (𝓝 1)
  errorBound : ∀ k, ∀ᵐ x ∂ν, ‖collarError k x‖ ≤ collarMajorant x
  collarSupport : ∀ k : ℕ, ∀ᵐ x ∂ν, collarError k x ≠ 0 →
    0 < collarDistance x ∧ collarDistance x ≤ 1 / ((k : ℝ) + 1)
  endBound : ∀ k : ℕ, |endError k| ≤ endConstant * ((k : ℝ) + 1) ^ (1 - 2 * q)
  compactIdentity : ∀ k,
    (∫ x, cutoff k x * I x ∂ν) + (∫ x, collarError k x ∂ν) + endError k = 0

theorem CompactFluxTests.integral_eq_zero {M : Type*} [MeasurableSpace M] [TopologicalSpace M]
    {ν : Measure M} {I : M → ℝ} {q : ℝ} (h : CompactFluxTests ν I q) (hq : 1 / 2 < q) :
    (∫ x, I x ∂ν) = 0 :=
  uncutIntegralEqZero ν I h.collarMajorant h.collarDistance h.cutoff h.collarError
    h.endError h.endConstant q h.integrable h.majorantIntegrable h.cutoffMeasurable
    h.errorMeasurable h.cutoffBounds h.cutoffLimit h.errorBound h.collarSupport hq
    h.endBound h.compactIdentity

/-- Positive parameters approaching zero used after exhausting the physical
domain at each fixed parameter. -/
noncomputable def spatialScale (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- Compact spatial testing forces the Frobenius equation. The estimate uses
an integrable spatial two-form and the asymptotic exponent q > 1/2, with
no prescribed size for the collar flux and no limit of the Killing norm in
the hypotheses. Each regularization has its own cutoff estimates. -/
theorem stationaryTwistFromCompactTests {M : Type*} [MeasurableSpace M] [TopologicalSpace M]
    (ν : Measure M) (u W : M → ℝ) (X p b : M → Chart3) {q : ℝ} (hq : 1 / 2 < q)
    (hu : ∀ x, 0 < u x) (hW : ∀ x, 0 ≤ W x)
    (hlapse : ∀ x, W x + squareSum (X x) = u x ^ 2)
    (hRm : AEStronglyMeasurable
      (fun x => twistLowerDensity (u x) (W x) (X x) (p x) (b x) / 2) ν)
    (henergy : Integrable (fun x => squareSum (b x) / (2 * u x)) ν)
    (tests : ∀ n, CompactFluxTests ν
      (fun x => spatialFluxDensity (u x) (W x) (spatialScale n) (X x) (p x) (b x)) q) :
    ∀ᵐ x ∂ν, W x • b x = p x ⨯₃ X x := by
  let R := fun x => twistLowerDensity (u x) (W x) (X x) (p x) (b x) / 2
  let G := fun x => squareSum (b x) / (2 * u x)
  let I := fun n x => spatialFluxDensity (u x) (W x) (spatialScale n) (X x) (p x) (b x)
  have hpos (n) : 0 < spatialScale n := by unfold spatialScale; positivity
  have hle (n) : spatialScale n ≤ 1 := by
    unfold spatialScale
    apply (div_le_iff₀ (by positivity)).mpr
    simp
  have hscale : Tendsto spatialScale atTop (𝓝[>] (0 : ℝ)) :=
    tendsto_nhdsWithin_iff.mpr ⟨tendsto_one_div_add_atTop_nhds_zero_nat,
      Eventually.of_forall hpos⟩
  have hR (x) : 0 ≤ R x := div_nonneg
    (div_nonneg (squareSumNonneg _) (mul_nonneg (hu x).le (sq_nonneg _))) (by norm_num)
  have hG (x) : 0 ≤ G x := div_nonneg (squareSumNonneg _) (mul_nonneg (by norm_num) (hu x).le)
  have hdom (n) : ∀ᵐ x ∂ν, max (R x - I n x) 0 ≤ G x :=
    Eventually.of_forall fun x => max_le
      (spatialFluxDeficitBound (X x) (p x) (b x) (hu x) (hW x) (hpos n) (hle n) (hlapse x))
      (hG x)
  have hev : ∀ᵐ x ∂ν, ∀ᶠ n in atTop, R x ≤ I n x :=
    Eventually.of_forall fun x =>
      (hscale.eventually (spatialFluxDeficitEventually (X x) (p x) (b x) (hu x)
        (hW x) (hlapse x))).mono fun _ ht => sub_nonpos.mp ht
  obtain ⟨_, hzero⟩ := vanishingOfSpatialDeficits ν R G I hRm (Eventually.of_forall hR)
    henergy (fun n => (tests n).integrable) (fun n => ((tests n).integral_eq_zero hq).le) hdom hev
  filter_upwards [hzero] with x hx
  have hden : 0 < u x * (W x + 1) ^ 2 :=
    mul_pos (hu x) (sq_pos_of_pos (add_pos_of_nonneg_of_pos (hW x) one_pos))
  change squareSum (W x • b x - p x ⨯₃ X x) / (u x * (W x + 1) ^ 2) / 2 = 0 at hx
  have hfirst := (div_eq_zero_iff.mp hx).resolve_right (by norm_num)
  have hsum := (div_eq_zero_iff.mp hfirst).resolve_right hden.ne'
  apply sub_eq_zero.mp
  funext i
  have hi : (W x • b x - p x ⨯₃ X x) i ^ 2 ≤ squareSum (W x • b x - p x ⨯₃ X x) :=
    Finset.single_le_sum (f := fun j => (W x • b x - p x ⨯₃ X x) j ^ 2)
      (fun j _ => sq_nonneg _) (Finset.mem_univ i)
  rw [hsum] at hi
  exact sq_eq_zero_iff.mp (le_antisymm hi (sq_nonneg _))

end SpatialExhaustion

end Penrose
