

import Mathlib.MeasureTheory.Covering.DensityTheorem
import Mathlib.MeasureTheory.Integral.Average
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.Analysis.Normed.Module.HahnBanach






import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Compactness.Compact
import Mathlib.Analysis.FunctionalSpaces.SobolevInequality
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.MetricSpace.Cauchy
import Mathlib.MeasureTheory.Function.LpSpace.Complete
import Mathlib.MeasureTheory.Function.ConvergenceInMeasure
import Mathlib.MeasureTheory.Function.LpSpace.Basic
import Mathlib.MeasureTheory.Function.Holder
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Analysis.InnerProductSpace.ProdL2
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Topology.MetricSpace.Pseudo.Real
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Set.Finite.Range
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Tactic.NormNum
import Mathlib.Analysis.Convex.TotallyBounded
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.Normed.Operator.Compact.Basic
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Prod.Lex
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Analysis.Convex.StdSimplex
import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Topology.Sequences
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Topology.MetricSpace.Pseudo.Constructions
import Mathlib.Topology.MetricSpace.Lipschitz
import Mathlib.Analysis.Normed.Operator.Compact.FredholmAlternative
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
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.OpenPos
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Basic.Real.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Topology.Instances.Matrix
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.FDeriv.Add

/-!
# Supporting estimates for the spacetime Penrose argument

Checked with Lean 4.34.1 and mathlib at d13f23b723b8a846827a245b89c10fc7d3f11612.
In a mathlib environment at that revision, use
`lake env lean -DwarningAsError=true /path/to/PenroseEstimates.lean`.

The graph estimates use the positive-square identity from the October 2026
OpenAI manuscript *The spacetime Penrose inequality with charge and
original-data rigidity*.

* `stationaryTwistFromFlux` uses an integrated flux and a collar bound.
* `stationaryTwistFromCompactTests` derives the Frobenius equation almost
  everywhere using a spatial test, an energy bound and a family of cutoff
  identities. The precise geometric inputs are listed in `CompactFluxTests`.
* `Penrose.KillingMetric.stationaryMetricGreenInChart` proves the local
  cutoff identity from a stationary metric with zero time row of its Ricci
  tensor. A C¹ representative of the current is supplied on the chart.

* `Penrose.KillingMetric.staticityFromStationaryCharts` combines local
  Ricci identities, a finite chart partition, a cutoff exhaustion and
  the temporal current argument. It derives the spatial Frobenius equation
  and strict interior positivity of the Killing norm. No global integral
  identity is an input. The chart representations, pointwise cutoff bounds,
  energy integrability and compactness of the zero set are hypotheses.

* `Penrose.FixedPoint.schauder` proves the compact convex fixed-point
  theorem using finite dominance and simplex approximation. The finite
  dominance argument counts pairs modulo two and uses the combinatorial
  setting of Scarf, Petri–Voorneveld and Ivanov. The scalar and height
  solvers state the operator estimates required at the frozen step.

* `Penrose.FixedPoint.coupledSolve` constructs a scalar and a height
  simultaneously. Clipping tests and an interpolation bound provide the
  scalar inverse. The graph operator is represented by a fiberwise flux.
  Local compact observations and weak exterior tests give uniform control
  at infinity. The proof derives the continuous compact iteration before
  invoking the compact convex theorem. The lemmas below instantiate this
  framework on energy spaces with local coefficient fields.

* `Penrose.Rellich.coupledFromCharts` replaces the compact-operator
  inputs by a dense smooth core, one positive scalar weight, coordinate
  volume and gradient comparisons, and the height inclusion. Its proof
  derives local L² nets by convolution and finite sampling and transfers
  the weighted estimate to the drift and truncated observations.

* `Penrose.Sobolev.coupledOnCompletion` constructs the homogeneous
  energy and height spaces from a compact C¹ gradient graph, given the
  scalar Sobolev bound on its core. It proves the clipped weak chain rule,
  cutoff tests, weighted embedding and height jet identities. It derives
  simultaneous weak equations from frozen forms, chart and end data, and
  a pointwise height flux. The next construction derives the
  underlying inequality for a manifold with a controlled Euclidean end.

* `Penrose.Sobolev.geometricSobolev` and `coupledOnEuclideanEnd`
  derive the global critical Sobolev estimate and a positive observation
  weight using a connected manifold with local density and covector
  comparisons, and a controlled Euclidean end. The coupled result
  retains explicit field, continuity, monotonicity and tail assumptions.

* `Penrose.Sobolev.coupledFromEndSymbols` builds the frozen operators
  and the load from pointwise fields by weighted multiplication and
  Hilbert adjoints. The scalar residual is integrable and has integral
  zero with the original unit shift. The hypothesis on height forcing
  is a controlled trace minus a bounded row on the new gradient.
  Field bounds, local dependence, cutoff geometry, and height flux
  conditions are explicit assumptions. The specific compressed symbols
  and the passage to a smooth, uncapped geometric solution still need
  verification for the spacetime theorem.

* `Penrose.Sobolev.Compression.coupledWithRadialFlux` generates the
  height flux from positive warp bounds, the implicit time and a
  continuous axial cutoff. The radial derivative is bounded between
  explicit positive constants. `Compression.uncut_flux` identifies the
  flux below the cap given the logarithmic derivative of the warp.
  This identification is pointwise, not a bound on the solution gradient.
  The scalar and graph source fields remain subject to the hypotheses
  of the preceding construction.

* `Penrose.Sobolev.FilledFields.cappedPair` proves existence of a
  simultaneous weak pair with the actual coefficient formulas on a
  filled manifold. The right side of the height equation evaluates
  the row of the original flux at the truncated trial slope. The slope
  cutoff and the radial cutoff agree with their unmodified formulas
  on the inner ball. See `Compression.rowFactor_hasDerivAt` and
  `Compression.uncut_flux` for the scalar derivative and flux there.
  `FilledFields` takes a measurable representation of the second form
  and its trace, the fixed reaction and load, their support and size
  bounds, and the switch. The geometric hypotheses on the filling,
  the construction of these inputs, regularity, and removal of the
  slope cap are separate from this weak existence result.

* `Penrose.Sobolev.FilledFields.nonnegativeCappedPair` proves
  nonnegativity of the unit-shifted scalar before regularity.
  The sign argument uses two smooth saturating tests, the reaction
  margin on the drift support, and nonnegativity of the forcing.

* `Penrose.Sobolev.FilledFields.boundedCappedPair` proves an essential
  upper bound for the scalar as well as nonnegativity and both weak
  equations. `FilledFields.uniformScalar` obtains a bound common to
  all weak scalar solutions at fixed data and slope cap, using the
  Riesz residual identity and an explicit superlevel iteration.
  Uniformity across changing fillings or compression parameters is
  not asserted by these declarations.

* `Penrose.TwoPoint.uniformUncapping` gives a slope constant fixed
  before the cap and the approximation parameter. The proof attains
  a maximizing pair and derives the endpoint derivative and second
  derivative inequalities. It takes the smooth path data, the distance
  variation bounds, height decay and the subcritical trace equation
  in `PairFrame` as inputs. It does not infer these from weak regularity.

* `Penrose.Plateau.Jet.divergence` derives the critical-point
  cancellation from the differentiated height law and curvature
  commutator in an adapted frame. `Penrose.Plateau.lowerBound`
  excludes the full lower plateau, using compactness of its sublevel
  set and the local hypotheses of `MinimumData`. The area comparison
  `planeArea` uses the rank-one determinant ratios.

* `Penrose.Sobolev.FilledFields.boundedChartPair` obtains the local
  distributional equations for both unknowns on every chart from
  the same global pair. The coordinate gradients are identified by
  compact dual tests and recover the frame gradients almost everywhere.
  `ChartFrame.coordinateCoercivity` transfers the scalar and graph
  lower bounds to coordinate covectors. The geometric input includes
  locally bounded measurable encoders and coordinate directions
  compatible with the covector frame. These weak equations still
  require local regularity before any pointwise comparison.

* `Penrose.Flat.boundedSecondChartPair` produces the bounded weak pair
  and L² mixed second derivatives of the height on every compact chart
  subdomain. Localization to a flat closed graph allows a double
  difference to be tested without differentiating the source. The
  physical metric enters via a C¹ density and a smooth local frame
  with the same Gram form as the measurable frame. The compression
  has a logarithmic slope and a C¹ nonincreasing radial cutoff.
  Higher regularity and a pointwise solution remain to be derived.

* `Penrose.Decay.holderFromHomogeneous` transfers an energy decay
  estimate for homogeneous replacements and a power bound on the
  local forcing to the inhomogeneous equation. The proof constructs
  replacements in the closed test space and builds the representative
  from actual ball means and Lebesgue differentiation. The homogeneous
  estimate and the local Poincaré bound in this criterion are
  supplied below for the scalar chart equation.

* `Penrose.Decay.pairWithScalarDecay` applies cube Poincaré,
  compact tests, chart ellipticity and the actual scalar load to the
  weak pair. Its last conclusion takes the homogeneous Euclidean
  interior estimate `HomogeneousInput` explicitly. The cube radius
  can be chosen inside an arbitrary chart. Higher regularity for the
  differentiated height equation still has to be established.

* `Penrose.Osc.regularWeakPair` discharges the homogeneous
  interior estimate by a smooth level iteration and a comparison
  of two logarithmic means. It produces a local Hölder scalar
  representative and local scalar gradient decay for the solution
  on every chart, along with the weak height Hessian. This does not
  yet prove Hölder regularity of the height gradient.

Application to the prize requires the comparison exterior, the derivation
of the stationary data at equality, the geometric realization of these
hypotheses, and the Schwarzschild identification of the original slice.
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

section Atlas

open Function Filter Set
open scoped Topology Manifold ContDiff BigOperators

namespace Penrose

/-- A compactly supported C¹ test is a finite sum of C¹ tests whose topological
supports are compact and contained in individual chart domains. The factors
are a smooth partition of unity on the topological support of the test. -/
theorem compactTest_finite_chart_partition
    {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
    [TopologicalSpace M] [ChartedSpace H M] [T2Space M] [IsManifold I ∞ M]
    (b : M → ℝ) (hb : ContMDiff I 𝓘(ℝ) 1 b) (hc : HasCompactSupport b) :
    ∃ (t : Finset (tsupport b)) (ρ : SmoothPartitionOfUnity (↥t) I M (tsupport b)),
      ρ.IsSubordinate (fun i => (chartAt H (i.1.1 : M)).source) ∧
      (∀ i : ↥t, ContMDiff I 𝓘(ℝ) 1 (fun x => ρ i x * b x) ∧
        HasCompactSupport (fun x => ρ i x * b x) ∧
        tsupport (fun x => ρ i x * b x) ⊆ (chartAt H (i.1.1 : M)).source) ∧
      ∀ x, ∑ i : ↥t, ρ i x * b x = b x := by
  classical
  let f (x : tsupport b) : SmoothBumpFunction I (x : M) := Classical.choice inferInstance
  let U (x : tsupport b) : Set M := interior {y | f x y = 1}
  have cover : tsupport b ⊆ ⋃ i, U i := by
    intro x hx
    exact mem_iUnion_of_mem ⟨x, hx⟩ (mem_interior_iff_mem_nhds.2 (f ⟨x, hx⟩).eventuallyEq_one)
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U (fun _ => isOpen_interior) cover
  let χ : SmoothBumpCovering (↥t) I M (tsupport b) := {
    c := fun i => i.1.1
    toFun := fun i => f i.1
    c_mem' := fun i => i.1.2
    locallyFinite' := locallyFinite_of_finite _
    eventuallyEq_one' := by
      intro x hx
      obtain ⟨i, hi, hix⟩ := mem_iUnion₂.1 (ht hx)
      exact ⟨⟨i, hi⟩, mem_interior_iff_mem_nhds.1 hix⟩ }
  let ρ := χ.toSmoothPartitionOfUnity
  have hχ : χ.IsSubordinate (fun x : M => (chartAt H x).source) :=
    fun i => (f i.1).tsupport_subset_chartAt_source
  have hρ : ρ.IsSubordinate (fun i => (chartAt H (i.1.1 : M)).source) :=
    hχ.toSmoothPartitionOfUnity
  refine ⟨t, ρ, hρ, ?_, ?_⟩
  · intro i
    exact ⟨((ρ i).contMDiff.of_le (by simp)).mul hb, hc.mul_left,
      tsupport_mul_subset_left.trans (hρ i)⟩
  · intro x
    by_cases hx : x ∈ tsupport b
    · have hsum : ∑ i : ↥t, ρ i x = 1 := by
        simpa only [finsum_eq_sum_of_fintype] using ρ.sum_eq_one hx
      rw [← Finset.sum_mul, hsum, one_mul]
    · simp [image_eq_zero_of_notMem_tsupport hx]

end Penrose

end Atlas

section Change

namespace Penrose

open MeasureTheory
open scoped Topology

/-- Evaluation on a chart vector is its pairing with the three coordinate derivatives. -/
theorem chartDerivativeOnVector (b : Chart3 → ℝ) (x v : Chart3) :
    fderiv ℝ b x v = ∑ i, v i * coordinateDerivative i b x := by
  classical
  have hv : (∑ i : Fin 3, v i • (Pi.single i (1 : ℝ) : Chart3)) = v := by
    funext j
    simp [Finset.sum_apply, Pi.single_apply]
  calc
    fderiv ℝ b x v =
        fderiv ℝ b x (∑ i : Fin 3, v i • (Pi.single i (1 : ℝ) : Chart3)) := by rw [hv]
    _ = _ := by simp [coordinateDerivative, map_sum, map_smul]

/-- Push a contravariant density through a chart transition.
Only its restriction to the target is used. -/
noncomputable def pushChartDensity (φ : OpenPartialHomeomorph Chart3 Chart3)
    (Q : Chart3 → Chart3) (y : Chart3) : Chart3 :=
  let x := φ.symm y
  let L := fderiv ℝ φ x
  |L.det|⁻¹ • L (Q x)

private theorem chartDerivativeDetNeZero (φ : OpenPartialHomeomorph Chart3 Chart3)
    (hφ : ∀ x ∈ φ.source, DifferentiableAt ℝ φ x)
    (hψ : ∀ y ∈ φ.target, DifferentiableAt ℝ φ.symm y)
    (x : Chart3) (hx : x ∈ φ.source) : (fderiv ℝ φ x).det ≠ 0 := by
  have hloc : (φ.symm ∘ φ : Chart3 → Chart3) =ᶠ[𝓝 x] id := by
    filter_upwards [φ.open_source.mem_nhds hx] with z hz using φ.left_inv hz
  have hcomp : (fderiv ℝ φ.symm (φ x)).comp (fderiv ℝ φ x) =
      ContinuousLinearMap.id ℝ Chart3 := by
    rw [← fderiv_comp x (hψ _ (φ.map_source hx)) (hφ x hx), hloc.fderiv_eq, fderiv_id]
  have hlin : (fderiv ℝ φ.symm (φ x)).toLinearMap.comp (fderiv ℝ φ x).toLinearMap =
      LinearMap.id := congrArg ContinuousLinearMap.toLinearMap hcomp
  have hdet := congrArg (fun L : Chart3 →ₗ[ℝ] Chart3 => L.det) hlin
  change ((fderiv ℝ φ.symm (φ x)).toLinearMap.comp (fderiv ℝ φ x).toLinearMap).det =
    (LinearMap.id : Chart3 →ₗ[ℝ] Chart3).det at hdet
  rw [LinearMap.det_comp, LinearMap.det_id] at hdet
  intro hz
  change (fderiv ℝ φ x).toLinearMap.det = 0 at hz
  rw [hz, mul_zero] at hdet
  exact zero_ne_one hdet

private theorem scaledChartTest (φ : OpenPartialHomeomorph Chart3 Chart3)
    (Q : Chart3 → Chart3) (b : Chart3 → ℝ)
    (hφ : ∀ x ∈ φ.source, DifferentiableAt ℝ φ x)
    (hψ : ∀ y ∈ φ.target, DifferentiableAt ℝ φ.symm y)
    (hb : ∀ y ∈ φ.target, DifferentiableAt ℝ b y) (x : Chart3) (hx : x ∈ φ.source) :
    |(fderiv ℝ φ x).det| • fderiv ℝ b (φ x) (pushChartDensity φ Q (φ x)) =
      fderiv ℝ (b ∘ φ) x (Q x) := by
  simp only [pushChartDensity, φ.left_inv hx, fderiv_comp x (hb _ (φ.map_source hx)) (hφ x hx),
    ContinuousLinearMap.comp_apply, map_smul, smul_eq_mul]
  field_simp [abs_ne_zero.mpr (chartDerivativeDetNeZero φ hφ hψ x hx)]

/-- The target density-test pairing is integrable exactly when its pullback is. -/
theorem currentDensityChartIntegrable (φ : OpenPartialHomeomorph Chart3 Chart3)
    (Q : Chart3 → Chart3) (b : Chart3 → ℝ)
    (hφ : ∀ x ∈ φ.source, DifferentiableAt ℝ φ x)
    (hψ : ∀ y ∈ φ.target, DifferentiableAt ℝ φ.symm y)
    (hb : ∀ y ∈ φ.target, DifferentiableAt ℝ b y) :
    IntegrableOn (fun y => ∑ i, pushChartDensity φ Q y i * coordinateDerivative i b y) φ.target ↔
      IntegrableOn (fun x => ∑ i, Q x i * coordinateDerivative i (b ∘ φ) x) φ.source := by
  simp_rw [← chartDerivativeOnVector]
  have hst : φ '' φ.source = φ.target := PartialEquiv.image_source_eq_target φ.toPartialEquiv
  rw [← hst, integrableOn_image_iff_integrableOn_abs_det_fderiv_smul volume
    φ.open_source.measurableSet (fun x hx => (hφ x hx).hasFDerivAt.hasFDerivWithinAt) φ.injOn]
  exact integrableOn_congr_fun (fun x hx => scaledChartTest φ Q b hφ hψ hb x hx)
    φ.open_source.measurableSet

/-- Change variables in the test pairing. The field may be an arbitrary density
and only the scalar test and the transition are differentiated. -/
theorem currentDensityChartChange (φ : OpenPartialHomeomorph Chart3 Chart3)
    (Q : Chart3 → Chart3) (b : Chart3 → ℝ)
    (hφ : ∀ x ∈ φ.source, DifferentiableAt ℝ φ x)
    (hψ : ∀ y ∈ φ.target, DifferentiableAt ℝ φ.symm y)
    (hb : ∀ y ∈ φ.target, DifferentiableAt ℝ b y) :
    (∫ y in φ.target, ∑ i, pushChartDensity φ Q y i * coordinateDerivative i b y) =
      ∫ x in φ.source, ∑ i, Q x i * coordinateDerivative i (b ∘ φ) x := by
  simp_rw [← chartDerivativeOnVector]
  rw [integral_target_eq_integral_abs_det_fderiv_smul volume
    (fun x hx => (hφ x hx).hasFDerivAt)]
  apply setIntegral_congr_fun φ.open_source.measurableSet
  exact fun x hx => scaledChartTest φ Q b hφ hψ hb x hx

end Penrose

end Change

section FormChange

namespace Penrose

open MeasureTheory
open scoped Topology

abbrev ChartOneForm := Chart3 → Chart3 [⋀^Fin 1]→L[ℝ] ℝ
abbrev ChartTwoForm := Chart3 → Chart3 [⋀^Fin 2]→L[ℝ] ℝ

noncomputable def chartAxis (i : Fin 3) : Chart3 := Pi.single i (1 : ℝ)

/-- Spatial covector component on the coordinate axis. -/
noncomputable def chartCovectorComponent (β : ChartOneForm) (j : Fin 3) (x : Chart3) : ℝ :=
  β x (fun _ : Fin 1 => chartAxis j)

theorem chartExteriorDerivativeComponent (β : ChartOneForm) {x : Chart3}
    (hβ : DifferentiableAt ℝ β x) (i j : Fin 3) :
    extDeriv β x ![chartAxis i, chartAxis j] =
      coordinateDerivative i (chartCovectorComponent β j) x -
      coordinateDerivative j (chartCovectorComponent β i) x := by
  let v : Fin 2 → Chart3 := ![chartAxis i, chartAxis j]
  have h0 : (0 : Fin 2).removeNth v = (fun _ : Fin 1 => chartAxis j) := by
    funext k
    fin_cases k
    rfl
  have h1 : (1 : Fin 2).removeNth v = (fun _ : Fin 1 => chartAxis i) := by
    funext k
    fin_cases k
    rfl
  change extDeriv β x v = _
  rw [extDeriv_apply hβ v, Fin.sum_univ_two, h0, h1]
  simp [v, coordinateDerivative, chartAxis, sub_eq_add_neg]
  rfl

/-- Full contraction of a skew density with the two-form is twice its pairing
with the unsymmetrized first derivatives used in the weak chart identity. -/
theorem chartSkewCurrentPairing (Q : Fin 3 → Fin 3 → ℝ) (β : ChartOneForm) {x : Chart3}
    (hQ : ∀ i j, Q i j = -Q j i) (hβ : DifferentiableAt ℝ β x) :
    (∑ j, ∑ i, Q j i * extDeriv β x ![chartAxis i, chartAxis j]) =
      2 * ∑ j, ∑ i, Q j i * coordinateDerivative i (chartCovectorComponent β j) x := by
  let D (i j : Fin 3) := coordinateDerivative i (chartCovectorComponent β j) x
  have hswap : (∑ j, ∑ i, Q j i * D j i) = -(∑ j, ∑ i, Q j i * D i j) := calc
    _ = ∑ j, ∑ i, Q i j * D i j := Finset.sum_comm
    _ = ∑ j, ∑ i, -(Q j i * D i j) := by
      apply Finset.sum_congr rfl
      intro j _
      apply Finset.sum_congr rfl
      intro i _
      rw [hQ i j, neg_mul]
    _ = _ := by simp only [Finset.sum_neg_distrib]
  simp_rw [chartExteriorDerivativeComponent β hβ, mul_sub]
  change (∑ j, ∑ i, (Q j i * D i j - Q j i * D j i)) = 2 * ∑ j, ∑ i, Q j i * D i j
  simp only [Finset.sum_sub_distrib, hswap]
  ring

/-- Pull a one-form back on the source of a chart transition. -/
noncomputable def pullChartOneForm (φ : OpenPartialHomeomorph Chart3 Chart3)
    (β : ChartOneForm) : ChartOneForm :=
  fun x => (β (φ x)).compContinuousLinearMap (fderiv ℝ φ x)

/-- Pair a target two-form with the pushforward of the ordered simple two-vector
V₀ ∧ V₁, including one inverse absolute Jacobian for its density weight. -/
noncomputable def pushedBivectorTest (φ : OpenPartialHomeomorph Chart3 Chart3)
    (ω : ChartTwoForm) (V : Chart3 → Fin 2 → Chart3) (y : Chart3) : ℝ :=
  let x := φ.symm y
  let L := fderiv ℝ φ x
  ω y (fun j => L (V x j)) / |L.det|

/-- The Hessian terms of a nonlinear transition cancel in the exterior derivative. -/
theorem extDerivPullChartOneForm (φ : OpenPartialHomeomorph Chart3 Chart3) (β : ChartOneForm)
    {x : Chart3} (hφ : ContDiffAt ℝ 2 φ x) (hβ : DifferentiableAt ℝ β (φ x))
    (v : Fin 2 → Chart3) :
    extDeriv (pullChartOneForm φ β) x v =
      extDeriv β (φ x) (fun j => fderiv ℝ φ x (v j)) := by
  unfold pullChartOneForm
  rw [extDeriv_pullback hβ hφ (by simp)]
  rfl

private theorem formChartDetNeZero (φ : OpenPartialHomeomorph Chart3 Chart3)
    {x : Chart3} (hx : x ∈ φ.source) (hφ : DifferentiableAt ℝ φ x)
    (hψ : DifferentiableAt ℝ φ.symm (φ x)) : (fderiv ℝ φ x).det ≠ 0 := by
  have hloc : (φ.symm ∘ φ : Chart3 → Chart3) =ᶠ[𝓝 x] id := by
    filter_upwards [φ.open_source.mem_nhds hx] with z hz using φ.left_inv hz
  have hcomp : (fderiv ℝ φ.symm (φ x)).comp (fderiv ℝ φ x) =
      ContinuousLinearMap.id ℝ Chart3 := by
    rw [← fderiv_comp x hψ hφ, hloc.fderiv_eq, fderiv_id]
  have hlin : (fderiv ℝ φ.symm (φ x)).toLinearMap.comp (fderiv ℝ φ x).toLinearMap =
      LinearMap.id := congrArg ContinuousLinearMap.toLinearMap hcomp
  have hd := congrArg (fun L : Chart3 →ₗ[ℝ] Chart3 => L.det) hlin
  change ((fderiv ℝ φ.symm (φ x)).toLinearMap.comp (fderiv ℝ φ x).toLinearMap).det =
      (LinearMap.id : Chart3 →ₗ[ℝ] Chart3).det at hd
  rw [LinearMap.det_comp, LinearMap.det_id] at hd
  intro hz
  change (fderiv ℝ φ x).toLinearMap.det = 0 at hz
  rw [hz, mul_zero] at hd
  exact zero_ne_one hd

private theorem scaledPushedBivectorTest (φ : OpenPartialHomeomorph Chart3 Chart3)
    (β : ChartOneForm) (V : Chart3 → Fin 2 → Chart3) {x : Chart3} (hx : x ∈ φ.source)
    (hφ : ContDiffAt ℝ 2 φ x) (hψ : DifferentiableAt ℝ φ.symm (φ x))
    (hβ : DifferentiableAt ℝ β (φ x)) :
    |(fderiv ℝ φ x).det| • pushedBivectorTest φ (extDeriv β) V (φ x) =
      extDeriv (pullChartOneForm φ β) x (V x) := by
  rw [extDerivPullChartOneForm φ β hφ hβ]
  simp only [pushedBivectorTest, φ.left_inv hx, smul_eq_mul]
  field_simp [abs_ne_zero.mpr (formChartDetNeZero φ hx (hφ.differentiableAt (by decide)) hψ)]

/-- Chart invariance of the integrated exterior-derivative test against a finite
sum of simple two-vector densities. The entries of V may vary with the point. -/
theorem bivectorDensityChartChange {ι : Type*} [Fintype ι]
    (φ : OpenPartialHomeomorph Chart3 Chart3) (β : ChartOneForm)
    (V : ι → Chart3 → Fin 2 → Chart3)
    (hφ : ∀ x ∈ φ.source, ContDiffAt ℝ 2 φ x)
    (hψ : ∀ y ∈ φ.target, DifferentiableAt ℝ φ.symm y)
    (hβ : ∀ y ∈ φ.target, DifferentiableAt ℝ β y) :
    (∫ y in φ.target, ∑ k, pushedBivectorTest φ (extDeriv β) (V k) y) =
      ∫ x in φ.source, ∑ k, extDeriv (pullChartOneForm φ β) x (V k x) := by
  rw [integral_target_eq_integral_abs_det_fderiv_smul volume
    (fun x hx => ((hφ x hx).differentiableAt (by decide)).hasFDerivAt)]
  apply setIntegral_congr_fun φ.open_source.measurableSet
  intro x hx
  change |(fderiv ℝ φ x).det| * (∑ k, pushedBivectorTest φ (extDeriv β) (V k) (φ x)) = _
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl (fun k _ =>
    scaledPushedBivectorTest φ β (V k) hx (hφ x hx) (hψ _ (φ.map_source hx)) (hβ _ (φ.map_source hx)))

end Penrose

end FormChange

section EndRate

open MeasureTheory Set
open scoped BigOperators

namespace Penrose

def afEndCube (R : ℝ) : Set (Fin 3 → ℝ) :=
  Icc (fun _ => -2 * R) (fun _ => 2 * R)

theorem afEndCubeVolume {R : ℝ} (hR : 0 < R) :
    volume.real (afEndCube R) = 64 * R ^ (3 : ℕ) := by
  have hord : (fun _ : Fin 3 => -2 * R) ≤ (fun _ => 2 * R) := by
    intro i
    dsimp
    linarith
  change (volume (Icc (fun _ : Fin 3 => -2 * R) (fun _ => 2 * R))).toReal = _
  rw [Real.volume_Icc_pi_toReal hord]
  simp
  ring

theorem afCubeIntegralBound {R q C : ℝ} (hR : 0 < R)
    (F : (Fin 3 → ℝ) → ℝ)
    (hsupp : ∀ x, x ∉ afEndCube R → F x = 0)
    (hpt : ∀ x ∈ afEndCube R, |F x| ≤ C * R ^ (-2 - 2 * q)) :
    |∫ x, F x| ≤ 64 * C * R ^ (1 - 2 * q) := by
  have hfin : volume (afEndCube R) < ⊤ := isCompact_Icc.measure_lt_top
  have hbound := norm_setIntegral_le_of_norm_le_const (f := F) hfin
    (fun x hx => (Real.norm_eq_abs _).trans_le (hpt x hx))
  rw [setIntegral_eq_integral_of_forall_compl_eq_zero hsupp, Real.norm_eq_abs,
    afEndCubeVolume hR] at hbound
  calc
    |∫ x, F x| ≤ C * R ^ (-2 - 2 * q) * (64 * R ^ (3 : ℕ)) := hbound
    _ = 64 * C * (R ^ (-2 - 2 * q) * R ^ (3 : ℝ)) := by norm_num; ring
    _ = 64 * C * R ^ (1 - 2 * q) := by
      rw [← Real.rpow_add hR]
      ring_nf

theorem afFluxContractionBound {R q A B L D : ℝ} (hR : 0 < R)
    (hA : 0 ≤ A) (hB : 0 ≤ B)
    (Q : Fin 3 → Fin 3 → ℝ) (β dχ : Fin 3 → ℝ) (jac : ℝ)
    (hJac : |jac| ≤ D)
    (hQ : ∀ i j, |Q i j| ≤ A * R ^ (-1 - q))
    (hβ : ∀ j, |β j| ≤ B * R ^ (-q))
    (hχ : ∀ i, |dχ i| ≤ L / R) :
    |jac * ∑ i, ∑ j, Q i j * β j * dχ i| ≤ (9 * D * A * B * L) * R ^ (-2 - 2*q) := by
  let T := (A * R ^ (-1 - q)) * (B * R ^ (-q)) * (L / R)
  have hD : 0 ≤ D := (abs_nonneg _).trans hJac
  have hterm (i j : Fin 3) : |Q i j * β j * dχ i| ≤ T := by
    rw [abs_mul, abs_mul]
    exact mul_le_mul (mul_le_mul (hQ i j) (hβ j) (abs_nonneg _) (by positivity))
      (hχ i) (abs_nonneg _) (by positivity)
  have hsum (i : Fin 3) : |∑ j, Q i j * β j * dχ i| ≤ 3*T := by
    refine (Finset.abs_sum_le_sum_abs _ Finset.univ).trans ?_
    simpa [nsmul_eq_mul] using Finset.sum_le_sum (s := (Finset.univ : Finset (Fin 3)))
      (fun j _ => hterm i j)
  have hsum2 : |∑ i, ∑ j, Q i j * β j * dχ i| ≤ 9*T := by
    refine (Finset.abs_sum_le_sum_abs _ Finset.univ).trans ?_
    calc
      _ ≤ ∑ _i : Fin 3, 3*T := Finset.sum_le_sum (fun i _ => hsum i)
      _ = _ := by simp [nsmul_eq_mul]; ring
  have hexp : R ^ (-1 - q) * R ^ (-q) * R⁻¹ = R ^ (-2 - 2*q) := by
    rw [← Real.rpow_neg_one, ← Real.rpow_add hR, ← Real.rpow_add hR]
    ring_nf
  rw [abs_mul]
  calc
    _ ≤ D * (9*T) := mul_le_mul hJac hsum2 (abs_nonneg _) hD
    _ = (9 * D * A * B * L) * (R ^ (-1 - q) * R ^ (-q) * R⁻¹) := by
      dsimp [T]
      rw [div_eq_mul_inv]
      ring
    _ = _ := by rw [hexp]

theorem afIntegratedFluxBound {R q A B L D : ℝ} (hR : 0 < R)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hL : 0 ≤ L) (hD : 0 ≤ D)
    (Q : (Fin 3 → ℝ) → Fin 3 → Fin 3 → ℝ)
    (β dχ : (Fin 3 → ℝ) → Fin 3 → ℝ) (jac F : (Fin 3 → ℝ) → ℝ)
    (hFm : AEStronglyMeasurable F volume)
    (hsupp : ∀ x, x ∉ afEndCube R → F x = 0)
    (hform : ∀ x ∈ afEndCube R, F x ≠ 0 →
      F x = jac x * ∑ i, ∑ j, Q x i j * β x j * dχ x i)
    (hJac : ∀ x ∈ afEndCube R, F x ≠ 0 → |jac x| ≤ D)
    (hQ : ∀ x ∈ afEndCube R, F x ≠ 0 → ∀ i j, |Q x i j| ≤ A * R ^ (-1 - q))
    (hβ : ∀ x ∈ afEndCube R, F x ≠ 0 → ∀ j, |β x j| ≤ B * R ^ (-q))
    (hχ : ∀ x ∈ afEndCube R, F x ≠ 0 → ∀ i, |dχ x i| ≤ L / R) :
    Integrable F volume ∧ |∫ x, F x| ≤ 64 * (9 * D * A * B * L) * R ^ (1 - 2*q) := by
  let C := 9 * D * A * B * L
  have hpt (x) (hx : x ∈ afEndCube R) : |F x| ≤ C * R ^ (-2 - 2*q) := by
    by_cases hzero : F x = 0
    · rw [hzero, abs_zero]
      dsimp [C]
      positivity
    · rw [hform x hx hzero]
      exact afFluxContractionBound hR hA hB (Q x) (β x) (dχ x) (jac x) (hJac x hx hzero)
        (hQ x hx hzero) (hβ x hx hzero) (hχ x hx hzero)
  refine ⟨?_, afCubeIntegralBound hR F hsupp hpt⟩
  have hfin : volume (afEndCube R) < ⊤ := isCompact_Icc.measure_lt_top
  have hmeas : MeasurableSet (afEndCube R) := measurableSet_Icc
  have hdom : IntegrableOn (fun _ : Fin 3 → ℝ => C * R ^ (-2 - 2*q)) (afEndCube R) volume :=
    integrableOn_const hfin.ne
  refine (hdom.integrable_indicator hmeas).mono' hFm (Filter.Eventually.of_forall ?_)
  intro x
  by_cases hx : x ∈ afEndCube R
  · simpa only [Set.indicator_of_mem hx, Real.norm_eq_abs] using hpt x hx
  · simp [Set.indicator_of_notMem hx, hsupp x hx]

end Penrose

end EndRate

section CollarRate

namespace Penrose

open Matrix WithLp Set MeasureTheory
open scoped Matrix RealInnerProductSpace Interval

/-- Euclidean L² norm in a spatial orthonormal frame. -/
noncomputable def spatialFrameNorm (a : Chart3) : ℝ :=
  ‖(toLp 2 a : EuclideanSpace ℝ (Fin 3))‖

private theorem spatialFrameNorm_nonneg (a : Chart3) : 0 ≤ spatialFrameNorm a := norm_nonneg _

private theorem spatialFrameNorm_sq (a : Chart3) : spatialFrameNorm a ^ 2 = a ⬝ᵥ a := by
  rw [spatialFrameNorm, ← real_inner_self_eq_norm_sq, EuclideanSpace.inner_toLp_toLp,
    star_trivial]

theorem spatialFrameCrossBound (a b : Chart3) :
    spatialFrameNorm (a ⨯₃ b) ≤ spatialFrameNorm a * spatialFrameNorm b := by
  apply (sq_le_sq₀ (spatialFrameNorm_nonneg _) (mul_nonneg
    (spatialFrameNorm_nonneg _) (spatialFrameNorm_nonneg _))).mp
  rw [mul_pow, spatialFrameNorm_sq, spatialFrameNorm_sq, spatialFrameNorm_sq,
    cross_dot_cross, dotProduct_comm b a]
  nlinarith only [sq_nonneg (a ⬝ᵥ b)]

private theorem spatialFrameDotBound (a b : Chart3) :
    |a ⬝ᵥ b| ≤ spatialFrameNorm a * spatialFrameNorm b := by
  simpa only [spatialFrameNorm, EuclideanSpace.inner_toLp_toLp, star_trivial, mul_comm]
    using abs_real_inner_le_norm (toLp 2 b : EuclideanSpace ℝ (Fin 3)) (toLp 2 a)

set_option maxHeartbeats 4000000 in
/-- Pairing the raised two-form with the purely spatial collar test in an arbitrary shift. -/
theorem spatialCollarPairExpansion (w : ℝ) (X p b n : Chart3) :
    pairForms (scaledInverse w X * frameForm p b * (scaledInverse w X).transpose)
        (frameForm 0 (n ⨯₃ X)) =
      (w + squareSum X) * ((w • b - p ⨯₃ X) ⬝ᵥ (n ⨯₃ X)) := by
  simp [scaledInverse, frameForm, pairForms, squareSum, Matrix.mul_apply,
    Matrix.transpose_apply, Fin.sum_univ_succ, cross_apply, Pi.smul_apply,
    vecHead, vecTail]
  ring

theorem spatialCollarContractionBound {w u δ K L s : ℝ} (X p b n : Chart3)
    (hw : 0 ≤ w) (hwU : w ≤ u ^ 2) (hδ : 0 < δ)
    (hb : spatialFrameNorm b ≤ K) (hp : spatialFrameNorm p ≤ K * u)
    (hX : spatialFrameNorm X ≤ u) (htan : spatialFrameNorm (n ⨯₃ X) ≤ L * s) :
    |(w • b - p ⨯₃ X) ⬝ᵥ (n ⨯₃ X)| / (u * (w + δ)) ≤ 2 * K * u * L * s / δ := by
  have hu0 := (spatialFrameNorm_nonneg X).trans hX
  have hK := (spatialFrameNorm_nonneg b).trans hb
  rcases hu0.eq_or_lt with hzero | hu
  · simp [← hzero]
  have hR : spatialFrameNorm (w • b - p ⨯₃ X) ≤ 2 * K * u ^ 2 := by
    calc
      _ ≤ w * spatialFrameNorm b + spatialFrameNorm (p ⨯₃ X) := by
        simpa only [spatialFrameNorm, toLp_sub, toLp_smul, norm_smul, Real.norm_eq_abs,
          abs_of_nonneg hw] using norm_sub_le (w • (toLp 2 b : EuclideanSpace ℝ (Fin 3)))
            (toLp 2 (p ⨯₃ X))
      _ ≤ w * K + (K * u) * u := add_le_add (mul_le_mul_of_nonneg_left hb hw)
        ((spatialFrameCrossBound p X).trans (mul_le_mul hp hX (spatialFrameNorm_nonneg X)
          (mul_nonneg hK hu.le)))
      _ ≤ u ^ 2 * K + (K * u) * u := add_le_add_left (mul_le_mul_of_nonneg_right hwU hK) _
      _ = _ := by ring
  have hdot := (spatialFrameDotBound (w • b - p ⨯₃ X) (n ⨯₃ X)).trans
    (mul_le_mul hR htan (spatialFrameNorm_nonneg _) (by positivity))
  calc
    _ ≤ |(w • b - p ⨯₃ X) ⬝ᵥ (n ⨯₃ X)| / (u * δ) :=
      div_le_div_of_nonneg_left (abs_nonneg _) (mul_pos hu hδ)
        (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left hw) hu.le)
    _ ≤ (2 * K * u ^ 2 * (L * s)) / (u * δ) :=
      div_le_div_of_nonneg_right hdot (mul_pos hu hδ).le
    _ = _ := by field_simp [hu.ne', hδ.ne']

theorem spatialCollarNormalizedPairBound {w u δ K L s : ℝ} (X p b n : Chart3)
    (hu : 0 < u) (hlapse : w + squareSum X = u ^ 2)
    (hw : 0 ≤ w) (hwU : w ≤ u ^ 2) (hδ : 0 < δ)
    (hb : spatialFrameNorm b ≤ K) (hp : spatialFrameNorm p ≤ K * u)
    (hX : spatialFrameNorm X ≤ u) (htan : spatialFrameNorm (n ⨯₃ X) ≤ L * s) :
    |pairForms (scaledInverse w X * frameForm p b * (scaledInverse w X).transpose)
        (frameForm 0 (n ⨯₃ X))| / (u * (w + squareSum X) * (w + δ)) ≤
      2 * K * u * L * s / δ := by
  have hq : 0 < w + squareSum X := hlapse.symm ▸ sq_pos_of_pos hu
  rw [spatialCollarPairExpansion, abs_mul, abs_of_pos hq,
    show u * (w + squareSum X) * (w + δ) = (w + squareSum X) * (u * (w + δ)) by ring,
    mul_div_mul_left _ _ hq.ne']
  exact spatialCollarContractionBound X p b n hw hwU hδ hb hp hX htan

theorem spatialCollarDerivativeBound {w u δ K L s ε C U d : ℝ} (X p b n : Chart3)
    (hw : 0 ≤ w) (hwU : w ≤ u ^ 2) (hδ : 0 < δ)
    (hb : spatialFrameNorm b ≤ K) (hp : spatialFrameNorm p ≤ K * u)
    (hX : spatialFrameNorm X ≤ u) (htan : spatialFrameNorm (n ⨯₃ X) ≤ L * s)
    (hL : 0 ≤ L) (hC : 0 ≤ C) (hε : 0 < ε) (hs : 0 < s) (hsε : s ≤ 2 * ε)
    (hU : u ≤ U) (hd : |d| ≤ C / ε) :
    |d| * (|(w • b - p ⨯₃ X) ⬝ᵥ (n ⨯₃ X)| / (u * (w + δ))) ≤ 4 * C * K * U * L / δ := by
  have hu := (spatialFrameNorm_nonneg X).trans hX
  have hK := (spatialFrameNorm_nonneg b).trans hb
  have hbase := spatialCollarContractionBound X p b n hw hwU hδ hb hp hX htan
  have hus := mul_le_mul hU hsε hs.le (hu.trans hU)
  have hscaled := mul_le_mul_of_nonneg_left hus (by positivity : 0 ≤ 2 * K * L)
  have hbigger : 2 * K * u * L * s / δ ≤ 2 * K * U * L * (2 * ε) / δ := by
    apply div_le_div_of_nonneg_right _ hδ.le
    linarith only [hscaled]
  calc
    _ ≤ (C / ε) * (2 * K * U * L * (2 * ε) / δ) :=
      mul_le_mul hd (hbase.trans hbigger)
        (div_nonneg (abs_nonneg _) (mul_nonneg hu (add_nonneg hw hδ.le))) (div_nonneg hC hε.le)
    _ = _ := by field_simp [hε.ne', hδ.ne']; ring

/-- The derivative bound costs no inverse power of the collar width after integration. -/
theorem spatialCollarIntervalRate {ε M : ℝ} (hε : 0 < ε) (f : ℝ → ℝ)
    (hf : ∀ s, 0 < s → s ≤ 2 * ε → |f s| ≤ M) :
    |∫ s in (0 : ℝ)..2 * ε, f s| ≤ 2 * M * ε := by
  have hv : (0 : ℝ) ≤ 2 * ε := by positivity
  have h := intervalIntegral.norm_integral_le_of_norm_le_const (a := (0 : ℝ)) (b := 2 * ε)
    (C := M) (f := f) (by
      intro s hs
      rw [uIoc_of_le hv] at hs
      exact_mod_cast hf s hs.1 hs.2)
  simpa only [Real.norm_eq_abs, sub_zero, abs_of_nonneg hv, mul_left_comm, mul_assoc] using h

/-- The pointwise majorant gives ordinary integrability on the normal interval as soon as
the integrand is measurable there. -/
theorem spatialCollarIntervalIntegrable {ε M : ℝ} (hε : 0 < ε) (f : ℝ → ℝ)
    (hmeas : AEStronglyMeasurable f (volume.restrict (Ioc 0 (2 * ε))))
    (hf : ∀ s, 0 < s → s ≤ 2 * ε → |f s| ≤ M) :
    IntervalIntegrable f volume 0 (2 * ε) := by
  apply (intervalIntegrable_iff_integrableOn_Ioc_of_le (by positivity)).mpr
  have hM : IntegrableOn (fun _ : ℝ => M) (Ioc 0 (2 * ε)) volume :=
    integrableOn_const (by rw [Real.volume_Ioc]; exact ENNReal.ofReal_ne_top)
  exact hM.mono' hmeas ((ae_restrict_mem measurableSet_Ioc).mono fun x hx => hf x hx.1 hx.2)

/-- The actual signed derivative term integrated along a collar normal. -/
theorem spatialCollarNormalIntegralRate {ε δ K L C U : ℝ} (w u d : ℝ → ℝ)
    (X p b n : ℝ → Chart3) (hε : 0 < ε) (hδ : 0 < δ) (hC : 0 ≤ C) (hL : 0 ≤ L)
    (hdata : ∀ s, 0 < s → s ≤ 2 * ε → 0 ≤ w s ∧ w s ≤ (u s) ^ 2 ∧
      spatialFrameNorm (b s) ≤ K ∧ spatialFrameNorm (p s) ≤ K * u s ∧
      spatialFrameNorm (X s) ≤ u s ∧ spatialFrameNorm (n s ⨯₃ X s) ≤ L * s ∧
      u s ≤ U ∧ |d s| ≤ C / ε) :
    |∫ s in (0 : ℝ)..2 * ε, d s *
      (((w s • b s - p s ⨯₃ X s) ⬝ᵥ (n s ⨯₃ X s)) / (u s * (w s + δ)))| ≤
      8 * C * K * U * L * ε / δ := by
  calc
    _ ≤ 2 * (4 * C * K * U * L / δ) * ε := spatialCollarIntervalRate hε _ (by
      intro s hs htop
      obtain ⟨hw, hwU, hb, hp, hX, htan, hU, hd⟩ := hdata s hs htop
      have hu := (spatialFrameNorm_nonneg (X s)).trans hX
      rw [abs_mul, abs_div, abs_of_nonneg (mul_nonneg hu (add_nonneg hw hδ.le))]
      exact spatialCollarDerivativeBound (X s) (p s) (b s) (n s) hw hwU hδ hb hp hX htan
        hL hC hε hs htop hU hd)
    _ = _ := by ring

end Penrose

end CollarRate

section ManifoldNull

open Set Function Filter MeasureTheory
open scoped Topology Manifold ContDiff

namespace Penrose

section
variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H} [I.Boundaryless]
  [TopologicalSpace M] [ChartedSpace H M] [IsManifold I 1 M]

set_option backward.isDefEq.respectTransparency false in
/-- Vanishing of the intrinsic differential makes a real function locally
constant, with no global chart or topological hypothesis on the manifold. -/
theorem locallyConstant_of_mfderiv_zero (f : M → ℝ)
    (hf : MDifferentiable I 𝓘(ℝ) f) (hz : ∀ x, mfderiv I 𝓘(ℝ) f x = 0) :
    IsLocallyConstant f := by
  apply (IsLocallyConstant.iff_eventually_eq f).2
  intro x
  let e := extChartAt I x
  have he : IsOpen e.target := isOpen_extChartAt_target x
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp he (e x) (mem_extChartAt_target x)
  let V := Metric.ball (e x) r
  have hinv {y : E} (hy : y ∈ V) : MDifferentiableAt 𝓘(ℝ, E) I e.symm y :=
    (mdifferentiableOn_extChartAt_symm (I := I) (x := x) y (hball hy)).mdifferentiableAt
      (he.mem_nhds (hball hy))
  have hd {y : E} (hy : y ∈ V) : DifferentiableAt ℝ (f ∘ e.symm) y :=
    mdifferentiableAt_iff_differentiableAt.mp ((hf (e.symm y)).comp y (hinv hy))
  have hzero {y : E} (hy : y ∈ V) : fderiv ℝ (f ∘ e.symm) y = 0 := by
    have hmd : HasMFDerivAt 𝓘(ℝ, E) 𝓘(ℝ) (f ∘ e.symm) y 0 := by
      simpa only [hz, ContinuousLinearMap.zero_comp] using
        ((hf (e.symm y)).hasMFDerivAt.comp y (hinv hy).hasMFDerivAt)
    exact (show HasFDerivAt (f ∘ e.symm) 0 y from hmd.hasFDerivAt).fderiv
  have hlocal {y : E} (hy : y ∈ V) : (f ∘ e.symm) y = (f ∘ e.symm) (e x) :=
    Metric.isOpen_ball.is_const_of_fderiv_eq_zero (convex_ball _ _).isPreconnected
      (fun z hz' => (hd hz').differentiableWithinAt) (fun z hz' => hzero hz') hy
      (Metric.mem_ball_self hr)
  have hpre : e ⁻¹' V ∈ 𝓝 x := (continuousAt_extChartAt (I := I) x).preimage_mem_nhds
    (Metric.ball_mem_nhds _ hr)
  filter_upwards [hpre, extChartAt_source_mem_nhds (I := I) x] with y hby hsy
  simpa only [comp_apply, e.left_inv hsy, e.left_inv (mem_extChartAt_source x)]
    using hlocal hby

theorem eq_of_mfderiv_zero [PreconnectedSpace M] (f : M → ℝ)
    (hf : MDifferentiable I 𝓘(ℝ) f) (hz : ∀ x, mfderiv I 𝓘(ℝ) f x = 0)
    (x y : M) : f x = f y :=
  (locallyConstant_of_mfderiv_zero f hf hz).apply_eq_of_preconnectedSpace x y

private noncomputable def excursionCut (a : ℝ) (s : ℝ) := expNegInvGlue (s - a)

private theorem excursionCut_smooth (a : ℝ) : ContDiff ℝ 1 (excursionCut a) :=
  expNegInvGlue.contDiff.comp (contDiff_id.sub contDiff_const)

set_option backward.isDefEq.respectTransparency false in
private theorem excursionCut_deriv (a s : ℝ) :
    HasDerivAt (excursionCut a) ((s - a)⁻¹ ^ 2 * expNegInvGlue (s - a)) s := by
  have h : HasDerivAt expNegInvGlue ((s - a)⁻¹ ^ 2 * expNegInvGlue (s - a)) (s - a) := by
    simpa using expNegInvGlue.hasDerivAt_polynomial_eval_inv_mul 1 (s - a)
  change HasDerivAt (fun t : ℝ => expNegInvGlue (t - a)) _ s
  simpa only [Function.comp_def, id_eq, mul_one] using h.comp s ((hasDerivAt_id s).sub_const a)

/-- Evaluation of the differential of a real scalar, with its one-dimensional
target tangent space identified with the real line. -/
noncomputable def scalarDifferential (I : ModelWithCorners ℝ E H) (f : M → ℝ)
    (x : M) (v : TangentSpace I x) : ℝ := (mfderiv I 𝓘(ℝ) f x) v

set_option backward.isDefEq.respectTransparency false in
/-- The divergence identity and a pointwise coercivity condition on the open
superlevel exclude compact positive excursions of a C¹ scalar on a manifold.
The anchor permits compact connected manifolds as well as noncompact ones. -/
theorem manifold_no_compact_superlevel [T2Space M] [PreconnectedSpace M] [MeasurableSpace M] [BorelSpace M]
    (μ : Measure M) [μ.IsOpenPosMeasure] [IsFiniteMeasureOnCompacts μ]
    (W : M → ℝ) (J : (x : M) → TangentSpace I x) (a : ℝ)
    (hW : ContMDiff I 𝓘(ℝ) 1 W)
    (hpair : Continuous (fun x => scalarDifferential I W x (J x)))
    (hweak : ∀ b : M → ℝ, ContMDiff I 𝓘(ℝ) 1 b → HasCompactSupport b →
      (∫ x, scalarDifferential I b x (J x) ∂μ) = 0)
    (K : Set M) (hK : IsCompact K) (houtside : ∀ x ∉ K, W x ≤ a)
    (hanchor : ∃ y, W y ≤ a)
    (hpositive : ∀ x, a < W x → 0 ≤ scalarDifferential I W x (J x) ∧
      (scalarDifferential I W x (J x) = 0 → mfderiv I 𝓘(ℝ) W x = 0)) :
    ∀ x, W x ≤ a := by
  classical
  let b := excursionCut a ∘ W
  have hcut := excursionCut_smooth a
  have hb : ContMDiff I 𝓘(ℝ) 1 b := hcut.contMDiff.comp hW
  have hbzero {x : M} (hle : W x ≤ a) : b x = 0 :=
    expNegInvGlue.zero_of_nonpos (sub_nonpos.mpr hle)
  have hbc : HasCompactSupport b := HasCompactSupport.of_support_subset_isCompact hK (by
    intro x hx
    by_contra h
    exact hx (hbzero (houtside x h)))
  let d := fun x => deriv (excursionCut a) (W x)
  have hdcont : Continuous d := (contDiff_one_iff_deriv.mp hcut).2.comp hW.continuous
  have hd (x : M) : d x = (W x - a)⁻¹ ^ 2 * expNegInvGlue (W x - a) :=
    (excursionCut_deriv a (W x)).deriv
  have hdpos {x : M} (hx : a < W x) : 0 < d x := by
    rw [hd]
    exact mul_pos (sq_pos_of_pos (inv_pos.mpr (sub_pos.mpr hx)))
      (expNegInvGlue.pos_of_pos (sub_pos.mpr hx))
  have hd0 {x : M} (hx : W x ≤ a) : d x = 0 := by
    rw [hd, expNegInvGlue.zero_of_nonpos (sub_nonpos.mpr hx), mul_zero]
  have hchain (x : M) (v : TangentSpace I x) :
      scalarDifferential I b x v = d x * scalarDifferential I W x v := by
    have h1 := (hcut.differentiable (by simp) (W x)).hasDerivAt.hasFDerivAt.hasMFDerivAt
    have h2 := ((hW.mdifferentiable (by simp)) x).hasMFDerivAt
    change (mfderiv I 𝓘(ℝ) (excursionCut a ∘ W) x) v = _
    rw [(h1.comp x h2).mfderiv]
    change scalarDifferential I W x v * d x = d x * scalarDifferential I W x v
    exact mul_comm _ _
  let G := fun x => d x * scalarDifferential I W x (J x)
  have hG : Continuous G := hdcont.mul hpair
  have hGcomp : HasCompactSupport G := HasCompactSupport.of_support_subset_isCompact hK (by
    intro x hx
    by_contra h
    exact hx (by simp [G, hd0 (houtside x h)]))
  have hGnonneg : 0 ≤ G := by
    intro x
    by_cases hx : a < W x
    · exact mul_nonneg (hdpos hx).le (hpositive x hx).1
    · simp [G, hd0 (le_of_not_gt hx)]
  have hi := hweak b hb hbc
  simp_rw [hchain] at hi
  have hG0 : G = 0 := Measure.eq_of_ae_eq
    ((integral_eq_zero_iff_of_nonneg hGnonneg (hG.integrable_of_hasCompactSupport hGcomp)).mp hi)
    hG continuous_const
  have hDb (x : M) : mfderiv I 𝓘(ℝ) b x = 0 := by
    ext v
    change scalarDifferential I b x v = 0
    rw [hchain]
    by_cases hx : a < W x
    · have hflux := (mul_eq_zero.mp (congrFun hG0 x)).resolve_left (hdpos hx).ne'
      simp [scalarDifferential, (hpositive x hx).2 hflux]
    · simp [hd0 (le_of_not_gt hx)]
  obtain ⟨y, hy⟩ := hanchor
  intro x
  by_contra! hx
  have hconst := eq_of_mfderiv_zero b (hb.mdifferentiable (by simp)) hDb x y
  exact (expNegInvGlue.pos_of_pos (sub_pos.mpr hx)).ne' (hconst.trans (hbzero hy))

set_option backward.isDefEq.respectTransparency false in
/-- A low pocket isolated inside an open set is excluded even if W has other
low values elsewhere. The current is tested on the whole manifold, including
points where W vanishes. -/
theorem manifold_no_local_sublevel [T2Space M] [PreconnectedSpace M]
    [MeasurableSpace M] [BorelSpace M] (μ : Measure M) [μ.IsOpenPosMeasure]
    [IsFiniteMeasureOnCompacts μ] (W : M → ℝ) (J : (x : M) → TangentSpace I x)
    (a : ℝ) (hW : ContMDiff I 𝓘(ℝ) 1 W)
    (hpair : Continuous (fun x => scalarDifferential I W x (J x)))
    (hweak : ∀ b : M → ℝ, ContMDiff I 𝓘(ℝ) 1 b → HasCompactSupport b →
      (∫ x, scalarDifferential I b x (J x) ∂μ) = 0)
    (U K : Set M) (ho : IsOpen U) (hc : IsCompact K) (hKU : K ⊆ U)
    (hcollar : ∀ x ∈ U, x ∉ K → a ≤ W x) (hanchor : ∃ y, y ∉ K)
    (hpositive : ∀ x ∈ U, W x < a → 0 ≤ scalarDifferential I W x (J x) ∧
      (scalarDifferential I W x (J x) = 0 → mfderiv I 𝓘(ℝ) W x = 0)) :
    ∀ x ∈ U, a ≤ W x := by
  classical
  let T : ℝ → ℝ := fun s => -expNegInvGlue (a - s)
  have hT : ContDiff ℝ 1 T :=
    (expNegInvGlue.contDiff.comp (contDiff_const.sub contDiff_id)).neg
  have hTmono : Monotone T := fun _ _ h => neg_le_neg (expNegInvGlue.monotone (sub_le_sub_left h a))
  have hT0 {s : ℝ} (hs : a ≤ s) : T s = 0 := by
    simp [T, expNegInvGlue.zero_of_nonpos (sub_nonpos.mpr hs)]
  have hTderiv0 {s : ℝ} (hs : a ≤ s) : deriv T s = 0 := by
    have h : HasDerivAt expNegInvGlue ((a - s)⁻¹ ^ 2 * expNegInvGlue (a - s)) (a - s) := by
      simpa using expNegInvGlue.hasDerivAt_polynomial_eval_inv_mul 1 (a-s)
    have h' : HasDerivAt T 0 s := by
      change HasDerivAt (-(fun t : ℝ => expNegInvGlue (a - t))) 0 s
      simpa only [comp_def, id_eq, expNegInvGlue.zero_of_nonpos (sub_nonpos.mpr hs),
        mul_zero, zero_mul, neg_zero] using
        (h.comp s ((hasDerivAt_const s a).sub (hasDerivAt_id s))).neg
    exact h'.deriv
  let f := T ∘ W
  let b := U.indicator f
  have hf : ContMDiff I 𝓘(ℝ) 1 f := hT.contMDiff.comp hW
  have hD (x : M) (v : TangentSpace I x) :
      scalarDifferential I f x v = deriv T (W x) * scalarDifferential I W x v := by
    have h1 := (hT.differentiable (by simp) (W x)).hasDerivAt.hasFDerivAt.hasMFDerivAt
    have h2 := ((hW.mdifferentiable (by simp)) x).hasMFDerivAt
    change (mfderiv I 𝓘(ℝ) (T ∘ W) x) v = _
    rw [(h1.comp x h2).mfderiv]
    change scalarDifferential I W x v * deriv T (W x) = _
    exact mul_comm _ _
  have hin {x : M} (hx : x ∈ U) : b =ᶠ[𝓝 x] f := by
    filter_upwards [ho.mem_nhds hx] with y hy
    exact Set.indicator_of_mem hy _
  have bout {x : M} (hx : x ∉ K) : b x = 0 := by
    by_cases hu : x ∈ U
    · exact ((hin hu).eq_of_nhds).trans (hT0 (hcollar x hu hx))
    · exact Set.indicator_of_notMem hu _
  have hout {x : M} (hx : x ∉ K) : b =ᶠ[𝓝 x] (fun _ => (0 : ℝ)) := by
    filter_upwards [hc.isClosed.isOpen_compl.mem_nhds hx] with y hy using bout hy
  have hb : ContMDiff I 𝓘(ℝ) 1 b := fun x => by
    by_cases hx : x ∈ K
    · exact (hf x).congr_of_eventuallyEq (hin (hKU hx))
    · exact contMDiffAt_const.congr_of_eventuallyEq (hout hx)
  have hbc : HasCompactSupport b :=
    HasCompactSupport.of_support_subset_isCompact hc (fun x hx => by
      by_contra h
      exact hx (bout h))
  have dIn {x : M} (hx : x ∈ U) (v : TangentSpace I x) :
      scalarDifferential I b x v = deriv T (W x) * scalarDifferential I W x v := by
    unfold scalarDifferential
    rw [(hin hx).mfderiv_eq]
    exact hD x v
  have dOut {x : M} (hx : x ∉ K) : mfderiv I 𝓘(ℝ) b x = 0 := by
    rw [(hout hx).mfderiv_eq, mfderiv_const]
    simp
  let G := fun x => scalarDifferential I b x (J x)
  have Gout {x : M} (hx : x ∉ K) : G x = 0 := by
    simp [G, scalarDifferential, dOut hx]
  have hG : Continuous G := continuous_iff_continuousAt.mpr fun x => by
    by_cases hx : x ∈ K
    · apply (((contDiff_one_iff_deriv.mp hT).2.comp hW.continuous).mul hpair).continuousAt.congr_of_eventuallyEq
      filter_upwards [ho.mem_nhds (hKU hx)] with y hy using dIn hy (J y)
    · apply continuousAt_const.congr_of_eventuallyEq
      filter_upwards [hc.isClosed.isOpen_compl.mem_nhds hx] with y hy using Gout hy
  have hGcomp : HasCompactSupport G :=
    HasCompactSupport.of_support_subset_isCompact hc (fun x hx => by
      by_contra h
      exact hx (Gout h))
  have hGnonneg : 0 ≤ G := fun x => by
    by_cases hx : x ∈ K
    · change 0 ≤ scalarDifferential I b x (J x)
      rw [dIn (hKU hx)]
      by_cases hw : W x < a
      · exact mul_nonneg hTmono.deriv_nonneg (hpositive x (hKU hx) hw).1
      · simp [hTderiv0 (le_of_not_gt hw)]
    · simp [Gout hx]
  have hG0 : G = 0 := Measure.eq_of_ae_eq
    ((integral_eq_zero_iff_of_nonneg hGnonneg
      (hG.integrable_of_hasCompactSupport hGcomp)).mp (hweak b hb hbc)) hG continuous_const
  have hDb (x : M) : mfderiv I 𝓘(ℝ) b x = 0 := by
    by_cases hx : x ∈ K
    · ext v
      change scalarDifferential I b x v = 0
      rw [dIn (hKU hx)]
      by_cases hw : W x < a
      · have hprod : deriv T (W x) * scalarDifferential I W x (J x) = 0 :=
          (dIn (hKU hx) (J x)).symm.trans (congrFun hG0 x)
        rcases mul_eq_zero.mp hprod with h | h
        · simp [h]
        · simp [scalarDifferential, (hpositive x (hKU hx) hw).2 h]
      · simp [hTderiv0 (le_of_not_gt hw)]
    · exact dOut hx
  obtain ⟨y, hy⟩ := hanchor
  intro x hx
  by_contra! hw
  have hconst := eq_of_mfderiv_zero b (hb.mdifferentiable (by simp)) hDb x y
  have hzero : T (W x) = 0 := ((hin hx).eq_of_nhds).symm.trans (hconst.trans (bout hy))
  exact (neg_lt_zero.mpr (expNegInvGlue.pos_of_pos (sub_pos.mpr hw))).ne hzero

end

end Penrose

end ManifoldNull

section ConnectionTrace

/-! Pointwise coordinate identities for a real metric of any signature.
`dG k i j` is the derivative of the metric entry `G i j` in direction `k`. -/

namespace Penrose.ConnectionTrace

noncomputable section

open Matrix
open scoped BigOperators

variable {ι : Type*} [Fintype ι]

/-- The Koszul formula with the output index lowered. -/
def firstKind (dG : ι → Matrix ι ι ℝ) (l i k : ι) : ℝ :=
  (dG i l k + dG k l i - dG l i k) / 2

/-- Raise the first index using the inverse metric. -/
def secondKind (A : Matrix ι ι ℝ) (dG : ι → Matrix ι ι ℝ) (j i k : ι) : ℝ :=
  ∑ l, A j l * firstKind dG l i k

omit [Fintype ι] in
theorem firstKind_symm (dG : ι → Matrix ι ι ℝ)
    (hs : ∀ l i k, dG l i k = dG l k i) (l i k : ι) :
    firstKind dG l i k = firstKind dG l k i := by
  unfold firstKind
  rw [hs l i k]
  ring

theorem secondKind_symm (A : Matrix ι ι ℝ) (dG : ι → Matrix ι ι ℝ)
    (hs : ∀ l i k, dG l i k = dG l k i) (j i k : ι) :
    secondKind A dG j i k = secondKind A dG j k i := by
  unfold secondKind
  simp_rw [firstKind_symm dG hs _ i k]

/-- The two off-trace contributions cancel after interchanging the summed
indices. Symmetry of the inverse metric suffices for this choice of Koszul formula. -/
theorem secondKind_trace (A : Matrix ι ι ℝ) (dG : ι → Matrix ι ι ℝ)
    (hs : ∀ i l, A i l = A l i) (k : ι) :
    ∑ i, secondKind A dG i i k = (A * dG k).trace / 2 := by
  classical
  have swap : (∑ i, ∑ l, A i l * dG i l k) = ∑ i, ∑ l, A i l * dG l i k := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun i _ => by rw [hs i l]
  have expand (i l : ι) :
      A i l * firstKind dG l i k =
        (A i l * dG i l k + A i l * dG k l i - A i l * dG l i k) / 2 := by
    unfold firstKind
    ring
  simp only [secondKind, expand, div_eq_mul_inv, ← Finset.sum_mul, Finset.sum_sub_distrib,
    Finset.sum_add_distrib, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply]
  rw [swap]
  ring

/-- A supplied right inverse of a symmetric square metric has the symmetry
required by the trace cancellation. This applies to indefinite metrics. -/
theorem secondKind_trace_of_metric [DecidableEq ι]
    (G A : Matrix ι ι ℝ) (hG : G.IsSymm) (hinv : G * A = 1)
    (dG : ι → Matrix ι ι ℝ) (k : ι) :
    ∑ i, secondKind A dG i i k = (A * dG k).trace / 2 := by
  have hA : A.IsSymm := (Matrix.inv_eq_right_inv hinv) ▸ hG.inv
  exact secondKind_trace A dG (fun i l => hA.apply l i) k

end
end Penrose.ConnectionTrace

end ConnectionTrace

section Volume

open Matrix Filter
open scoped Topology

namespace PenroseVolume

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

private noncomputable def rowDet :
    ContinuousMultilinearMap ℝ (fun _ : ι => ι → ℝ) ℝ :=
  { Matrix.detRowAlternating.toMultilinearMap with
    cont := (continuous_id : Continuous (id : Matrix ι ι ℝ → Matrix ι ι ℝ)).matrix_det }

private lemma rowDet_linearDeriv (A B : Matrix ι ι ℝ) (hA : A.det ≠ 0) :
    (rowDet (ι := ι)).linearDeriv A B = A.det * (A⁻¹ * B).trace := by
  classical
  rw [(rowDet (ι := ι)).linearDeriv_apply A B, Matrix.trace_mul_comm A⁻¹ B,
    Matrix.trace, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  change (A.updateRow i (B i)).det = A.det * (B * A⁻¹).diag i
  have hBA : (B * A⁻¹) * A = B := A.nonsing_inv_mul_cancel_right B (isUnit_iff_ne_zero.mpr hA)
  have hrow : B i = ∑ j, (B * A⁻¹) i j • A j := by
    ext k
    simpa [Matrix.mul_apply, Finset.sum_apply] using (congrArg (fun T : Matrix ι ι ℝ => T i k) hBA).symm
  rw [hrow, Matrix.det_updateRow_sum]
  simp [mul_comm]


private lemma hasDerivAt_sqrtAbs {d : ℝ} (hd : d ≠ 0) :
    HasDerivAt (fun t : ℝ => Real.sqrt |t|) (Real.sqrt |d| / (2*d)) d := by
  have ha : HasDerivAt (fun t : ℝ => |t|) (|d|/d) d := by
    rcases hd.lt_or_gt with hn | hp
    · rw [abs_of_neg hn, neg_div, div_self hd]
      apply ((hasDerivAt_id' d).neg).congr_of_eventuallyEq
      filter_upwards [Iio_mem_nhds hn] with y hy using abs_of_neg hy
    · rw [abs_of_pos hp, div_self hd]
      apply (hasDerivAt_id' d).congr_of_eventuallyEq
      filter_upwards [Ioi_mem_nhds hp] with y hy using abs_of_pos hy
  have hs := ha.sqrt (abs_ne_zero.mpr hd)
  have hpos := Real.sqrt_pos.2 (abs_pos.mpr hd)
  convert hs using 1
  apply (div_eq_div_iff (mul_ne_zero (by norm_num) hd) (mul_ne_zero (by norm_num) hpos.ne')).mpr
  field_simp [hd]
  nlinarith [Real.sq_sqrt (abs_nonneg d)]

/-- Directional Jacobian formula. The coefficient arrays use the standard finite product norm. -/
theorem det_fderiv_apply {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {G : V → ι → ι → ℝ} {G' : V →L[ℝ] (ι → ι → ℝ)} {x : V}
    (hG : HasFDerivAt G G' x) (hinv : (Matrix.of (G x)).det ≠ 0) (v : V) :
    fderiv ℝ (fun y => (Matrix.of (G y)).det) x v =
      (Matrix.of (G x)).det * ((Matrix.of (G x))⁻¹ * Matrix.of (G' v)).trace := by
  have hD : HasFDerivAt (fun y => (Matrix.of (G y)).det)
      (((rowDet (ι := ι)).linearDeriv (G x)).comp G') x :=
    ((rowDet (ι := ι)).hasFDerivAt (G x)).comp x hG
  rw [hD.fderiv]
  exact rowDet_linearDeriv (Matrix.of (G x)) (Matrix.of (G' v)) hinv

/-- The volume density is differentiable wherever the metric is differentiable and invertible. -/
theorem differentiableAt_sqrt_abs_det {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {G : V → ι → ι → ℝ} {x : V} (hG : DifferentiableAt ℝ G x)
    (hinv : (Matrix.of (G x)).det ≠ 0) :
    DifferentiableAt ℝ (fun y => Real.sqrt |(Matrix.of (G y)).det|) x := by
  have hD : DifferentiableAt ℝ (fun y => (Matrix.of (G y)).det) x :=
    ((rowDet (ι := ι)).hasFDerivAt (G x)).differentiableAt.comp x hG
  change DifferentiableAt ℝ ((fun t : ℝ => Real.sqrt |t|) ∘ (fun y => (Matrix.of (G y)).det)) x
  exact (hasDerivAt_sqrtAbs hinv).differentiableAt.comp x hD

/-- Directional derivative of the Lorentzian volume factor, for either determinant sign. -/
theorem sqrt_abs_det_fderiv_apply {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {G : V → ι → ι → ℝ} {G' : V →L[ℝ] (ι → ι → ℝ)} {x : V}
    (hG : HasFDerivAt G G' x) (hinv : (Matrix.of (G x)).det ≠ 0) (v : V) :
    fderiv ℝ (fun y => Real.sqrt |(Matrix.of (G y)).det|) x v =
      (1/2 : ℝ) * Real.sqrt |(Matrix.of (G x)).det| *
        ((Matrix.of (G x))⁻¹ * Matrix.of (G' v)).trace := by
  have hD : HasFDerivAt (fun y => (Matrix.of (G y)).det)
      (((rowDet (ι := ι)).linearDeriv (G x)).comp G') x :=
    ((rowDet (ι := ι)).hasFDerivAt (G x)).comp x hG
  have hV := (hasDerivAt_sqrtAbs hinv).comp_hasFDerivAt x hD
  change fderiv ℝ ((fun t : ℝ => Real.sqrt |t|) ∘ (fun y => (Matrix.of (G y)).det)) x v = _
  rw [hV.fderiv]
  change Real.sqrt |(Matrix.of (G x)).det| / (2 * (Matrix.of (G x)).det) *
    ((rowDet (ι := ι)).linearDeriv (G x) (G' v)) = _
  have hj : (rowDet (ι := ι)).linearDeriv (G x) (G' v) =
      (Matrix.of (G x)).det * ((Matrix.of (G x))⁻¹ * Matrix.of (G' v)).trace :=
    rowDet_linearDeriv _ _ hinv
  rw [hj]
  field_simp [hinv]

end PenroseVolume

end Volume

section Density

/-! Coordinate divergence of a skew contravariant two-tensor. -/

namespace Penrose.Density

open scoped BigOperators

abbrev Chart (n : ℕ) := Fin n → ℝ

/-- The Fréchet derivative evaluated on the indicated coordinate vector. -/
noncomputable def partialD {n : ℕ} (f : Chart n → ℝ) (x : Chart n) (i : Fin n) : ℝ :=
  fderiv ℝ f x (Pi.single i 1)

private theorem partialD_mul {n : ℕ} {f g : Chart n → ℝ} {x : Chart n}
    (hf : DifferentiableAt ℝ f x) (hg : DifferentiableAt ℝ g x) (i : Fin n) :
    partialD (fun y => f y * g y) x i =
      f x * partialD g x i + g x * partialD f x i := by
  unfold partialD
  rw [fderiv_fun_mul hf hg]
  rfl

/-- A symmetric coefficient contracts to zero against a skew coefficient. -/
theorem symmetric_skew_contraction {n : ℕ} (G A : Fin n → Fin n → ℝ)
    (hs : ∀ i k, G k i = G i k) (ha : ∀ i k, A k i = -A i k) :
    ∑ i, ∑ k, G i k * A i k = 0 := by
  have h : (∑ i, ∑ k, G i k * A i k) = -(∑ i, ∑ k, G i k * A i k) := by
    calc
      _ = ∑ i, ∑ k, G k i * A k i := Finset.sum_comm
      _ = ∑ i, ∑ k, -(G i k * A i k) := by
        apply Finset.sum_congr rfl
        intro i _
        apply Finset.sum_congr rfl
        intro k _
        rw [hs i k, ha i k, mul_neg]
      _ = _ := by simp only [Finset.sum_neg_distrib]
  linarith

/-- Components are ordered as Γᵃ_bc and Fᵃᵇ. Only their values at x enter
the connection correction. -/
noncomputable def covariantDivergence {n : ℕ}
    (Γ : Fin n → Fin n → Fin n → Chart n → ℝ)
    (F : Fin n → Fin n → Chart n → ℝ) (x : Chart n) (j : Fin n) : ℝ :=
  ∑ i, (partialD (F i j) x i +
    (∑ k, Γ i i k x * F k j x) + (∑ k, Γ j i k x * F i k x))

/-- The connection trace is the logarithmic derivative of the coordinate
density. The product rule and torsion-free/skew cancellation then give the
divergence formula at the specified chart point. -/
theorem density_divergence {n : ℕ} (V : Chart n → ℝ)
    (Γ : Fin n → Fin n → Fin n → Chart n → ℝ)
    (F : Fin n → Fin n → Chart n → ℝ) (x : Chart n) (j : Fin n)
    (hV : ContDiffAt ℝ 1 V x) (hF : ∀ i k, ContDiffAt ℝ 1 (F i k) x)
    (htrace : ∀ k, partialD V x k = V x * ∑ i, Γ i i k x)
    (htorsion : ∀ a i k, Γ a k i x = Γ a i k x)
    (hskew : ∀ i k, F k i x = -F i k x) :
    ∑ i, partialD (fun y => V y * F i j y) x i =
      V x * covariantDivergence Γ F x j := by
  have hproduct (i : Fin n) :
      partialD (fun y => V y * F i j y) x i =
        V x * (partialD (F i j) x i + F i j x * ∑ k, Γ k k i x) := by
    rw [partialD_mul (hV.differentiableAt (by norm_num))
      ((hF i j).differentiableAt (by norm_num)), htrace]
    ring
  have hswap : (∑ i, F i j x * ∑ k, Γ k k i x) =
      ∑ i, ∑ k, Γ i i k x * F k j x := by
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro k _
    exact mul_comm _ _
  have hzero : (∑ i, ∑ k, Γ j i k x * F i k x) = 0 :=
    symmetric_skew_contraction (fun i k => Γ j i k x) (fun i k => F i k x)
      (htorsion j) hskew
  simp_rw [hproduct]
  rw [← Finset.mul_sum]
  simp only [covariantDivergence, Finset.sum_add_distrib, hswap, hzero, add_zero]

/-- In a positive coordinate density, vanishing of either divergence is
equivalent to vanishing of the other. -/
theorem density_divergence_eq_zero_iff {n : ℕ} (V : Chart n → ℝ)
    (Γ : Fin n → Fin n → Fin n → Chart n → ℝ)
    (F : Fin n → Fin n → Chart n → ℝ) (x : Chart n) (j : Fin n)
    (hpos : 0 < V x)
    (hV : ContDiffAt ℝ 1 V x) (hF : ∀ i k, ContDiffAt ℝ 1 (F i k) x)
    (htrace : ∀ k, partialD V x k = V x * ∑ i, Γ i i k x)
    (htorsion : ∀ a i k, Γ a k i x = Γ a i k x)
    (hskew : ∀ i k, F k i x = -F i k x) :
    (∑ i, partialD (fun y => V y * F i j y) x i) = 0 ↔
      covariantDivergence Γ F x j = 0 := by
  rw [density_divergence V Γ F x j hV hF htrace htorsion hskew,
    mul_eq_zero, or_iff_right (ne_of_gt hpos)]

end Penrose.Density

end Density

section MetricDensity

/-! The coordinate divergence identity with the Levi-Civita symbols and volume
density determined by the same nondegenerate symmetric metric. -/
namespace Penrose.MetricDensity

open Filter Matrix Penrose.Density Penrose.ConnectionTrace
open scoped Topology

abbrev MetricField (n : ℕ) := Chart n → Fin n → Fin n → ℝ

noncomputable def density {n : ℕ} (G : MetricField n) (y : Chart n) : ℝ :=
  Real.sqrt |(Matrix.of (G y)).det|

noncomputable def metricDerivative {n : ℕ} (G : MetricField n)
    (y : Chart n) (k : Fin n) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.of (fderiv ℝ G y (Pi.single k 1))

noncomputable def christoffel {n : ℕ} (G : MetricField n)
    (j i k : Fin n) (y : Chart n) : ℝ :=
  secondKind (Matrix.of (G y))⁻¹ (metricDerivative G y) j i k

private lemma determinant_contDiffAt {n : ℕ} {G : MetricField n} {x : Chart n}
    (hG : ContDiffAt ℝ 1 G x) :
    ContDiffAt ℝ 1 (fun y => (Matrix.of (G y)).det) x := by
  classical
  simp only [Matrix.det_apply']
  apply ContDiffAt.sum
  intro σ _
  apply ContDiffAt.mul contDiffAt_const
  apply contDiffAt_prod
  intro i _
  exact contDiffAt_pi.mp (contDiffAt_pi.mp hG (σ i)) i

theorem density_contDiffAt {n : ℕ} {G : MetricField n} {x : Chart n}
    (hG : ContDiffAt ℝ 1 G x) (hinv : (Matrix.of (G x)).det ≠ 0) :
    ContDiffAt ℝ 1 (density G) x := by
  have hdet := determinant_contDiffAt hG
  have hAbs : ContDiffAt ℝ 1 (fun y => |(Matrix.of (G y)).det|) x := by
    rcases hinv.lt_or_gt with hn | hp
    · apply hdet.neg.congr_of_eventuallyEq
      filter_upwards [hdet.continuousAt.eventually (Iio_mem_nhds hn)] with y hy
      exact abs_of_neg hy
    · apply hdet.congr_of_eventuallyEq
      filter_upwards [hdet.continuousAt.eventually (Ioi_mem_nhds hp)] with y hy
      exact abs_of_pos hy
  exact hAbs.sqrt (abs_ne_zero.mpr hinv)

/-- Differentiating the local symmetry of the metric gives symmetry of each
directional coefficient array. -/
theorem metricDerivative_symm {n : ℕ} {G : MetricField n} {x : Chart n}
    (hG : DifferentiableAt ℝ G x)
    (hs : ∀ᶠ y in 𝓝 x, (Matrix.of (G y)).IsSymm) (k i j : Fin n) :
    metricDerivative G x k i j = metricDerivative G x k j i := by
  have heq : (fun y => G y i j) =ᶠ[𝓝 x] (fun y => G y j i) :=
    hs.mono fun y h => h.apply j i
  have he := congrArg (fun L : Chart n →L[ℝ] ℝ => L (Pi.single k 1)) (heq.fderiv_eq (𝕜 := ℝ))
  rw [fderiv_apply (differentiableAt_pi.mp hG i) j, fderiv_apply hG i,
    fderiv_apply (differentiableAt_pi.mp hG j) i, fderiv_apply hG j] at he
  exact he

theorem partialD_density {n : ℕ} {G : MetricField n} {x : Chart n}
    (hG : DifferentiableAt ℝ G x) (hx : (Matrix.of (G x)).IsSymm)
    (hinv : (Matrix.of (G x)).det ≠ 0) (k : Fin n) :
    partialD (density G) x k = density G x * ∑ i, christoffel G i i k x := by
  have ht := secondKind_trace_of_metric (Matrix.of (G x)) (Matrix.of (G x))⁻¹ hx
    ((Matrix.of (G x)).mul_nonsing_inv (isUnit_iff_ne_zero.mpr hinv)) (metricDerivative G x) k
  unfold partialD density christoffel
  rw [PenroseVolume.sqrt_abs_det_fderiv_apply hG.hasFDerivAt hinv, ht]
  unfold metricDerivative
  ring

/-- For every C¹, locally symmetric metric of arbitrary signature that is
invertible at the given point, the coordinate density turns covariant
divergence of a skew contravariant 2-tensor into ordinary divergence. -/
theorem metric_density_divergence {n : ℕ} (G : MetricField n)
    (F : Fin n → Fin n → Chart n → ℝ) (x : Chart n) (j : Fin n)
    (hG : ContDiffAt ℝ 1 G x) (hs : ∀ᶠ y in 𝓝 x, (Matrix.of (G y)).IsSymm)
    (hinv : (Matrix.of (G x)).det ≠ 0) (hF : ∀ i k, ContDiffAt ℝ 1 (F i k) x)
    (hskew : ∀ i k, F k i x = -F i k x) :
    ∑ i, partialD (fun y => density G y * F i j y) x i =
      density G x * covariantDivergence (christoffel G) F x j := by
  have hd := hG.differentiableAt (by norm_num)
  apply density_divergence _ _ _ _ _ (density_contDiffAt hG hinv) hF
    (partialD_density hd hs.self_of_nhds hinv) _ hskew
  intro a i k
  exact secondKind_symm _ _ (metricDerivative_symm hd hs) a k i

/-- For the same metric the vanishing of the two divergences is equivalent. -/
theorem metric_density_divergence_eq_zero_iff {n : ℕ} (G : MetricField n)
    (F : Fin n → Fin n → Chart n → ℝ) (x : Chart n) (j : Fin n)
    (hG : ContDiffAt ℝ 1 G x) (hs : ∀ᶠ y in 𝓝 x, (Matrix.of (G y)).IsSymm)
    (hinv : (Matrix.of (G x)).det ≠ 0) (hF : ∀ i k, ContDiffAt ℝ 1 (F i k) x)
    (hskew : ∀ i k, F k i x = -F i k x) :
    (∑ i, partialD (fun y => density G y * F i j y) x i) = 0 ↔
      covariantDivergence (christoffel G) F x j = 0 := by
  have hp : 0 < density G x := Real.sqrt_pos.mpr (abs_pos.mpr hinv)
  rw [metric_density_divergence G F x j hG hs hinv hF hskew, mul_eq_zero,
    or_iff_right hp.ne']

end Penrose.MetricDensity

end MetricDensity

section InverseConnection

/-! Pointwise inverse-metric compatibility and the raised exterior derivative
of a stationary coordinate Killing field. -/

namespace Penrose.InverseConnection

open Matrix Penrose.ConnectionTrace
open scoped BigOperators

noncomputable section

variable {ι : Type*}

theorem firstKind_metric_compat (dG : ι → Matrix ι ι ℝ)
    (hs : ∀ r a b, dG r a b = dG r b a) (k a b : ι) :
    firstKind dG a k b + firstKind dG b k a = dG k a b := by
  unfold firstKind
  rw [hs k b a, hs a k b, hs b k a]
  ring

variable [Fintype ι]

/-- The first derivative of a two-sided inverse is `-A (dG) A`. -/
def inverseJet (A : Matrix ι ι ℝ) (dG : ι → Matrix ι ι ℝ) (k : ι) :
    Matrix ι ι ℝ := -(A * dG k * A)

/-- The differentiated identity `G * A = 1` forces this inverse jet. -/
theorem eq_inverseJet_of_product_rule [DecidableEq ι] (G A : Matrix ι ι ℝ)
    (hinv : G * A = 1) (dG : ι → Matrix ι ι ℝ) (k : ι) (dA : Matrix ι ι ℝ)
    (hprod : dG k * A + G * dA = 0) : dA = inverseJet A dG k := by
  have hleft : A * G = 1 := mul_eq_one_comm.mp hinv
  have hh := congrArg (A * ·) hprod
  rw [mul_add, ← mul_assoc, ← mul_assoc, hleft, one_mul, mul_zero] at hh
  exact eq_neg_of_add_eq_zero_right hh

theorem inverse_metric_compat_of_symm
    (A : Matrix ι ι ℝ) (hA : A.IsSymm) (dG : ι → Matrix ι ι ℝ)
    (hs : ∀ r a b, dG r a b = dG r b a) (k i j : ι) :
    inverseJet A dG k i j +
      ∑ l, (secondKind A dG i k l * A l j + secondKind A dG j k l * A i l) = 0 := by
  have contract :
      (∑ l, (secondKind A dG i k l * A l j + secondKind A dG j k l * A i l)) =
        (A * dG k * A) i j := by
    simp only [Finset.sum_add_distrib, secondKind, Matrix.mul_apply, Finset.sum_mul]
    rw [Finset.sum_comm (f := fun l m => A j m * firstKind dG m k l * A i l)]
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro b _
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro a _
    rw [hA.apply b j, ← firstKind_metric_compat dG hs k a b]
    ring
  rw [contract, inverseJet]
  exact neg_add_cancel _

theorem inverse_metric_compat [DecidableEq ι]
    (G A : Matrix ι ι ℝ) (hG : G.IsSymm) (hinv : G * A = 1)
    (dG : ι → Matrix ι ι ℝ) (hs : ∀ r a b, dG r a b = dG r b a) (k i j : ι) :
    inverseJet A dG k i j +
      ∑ l, (secondKind A dG i k l * A l j + secondKind A dG j k l * A i l) = 0 := by
  have hA : A.IsSymm := (Matrix.inv_eq_right_inv hinv) ▸ hG.inv
  exact inverse_metric_compat_of_symm A hA dG hs k i j

/-- Coordinate exterior derivative of the metric dual of the constant time field. -/
def killingForm (dG : ι → Matrix ι ι ℝ) (time : ι) : Matrix ι ι ℝ :=
  fun a b => dG a time b - dG b time a

def raiseBoth (A F : Matrix ι ι ℝ) (a ν : ι) : ℝ :=
  ∑ b, A ν b * ∑ l, A a l * F l b

theorem raiseBoth_eq_matrix (A F : Matrix ι ι ℝ) (a ν : ι) :
    raiseBoth A F a ν = (A * F * Aᵀ) a ν := by
  simp only [raiseBoth, Matrix.mul_apply, Matrix.transpose_apply]
  exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

theorem raise_killingForm (A : Matrix ι ι ℝ) (dG : ι → Matrix ι ι ℝ)
    (hs : ∀ r i j, dG r i j = dG r j i) (time : ι) (ht : dG time = 0) (a ν : ι) :
    raiseBoth A (killingForm dG time) a ν =
      -2 * ∑ b, A ν b * secondKind A dG a b time := by
  have one_entry (l b : ι) : killingForm dG time l b = -2 * firstKind dG l b time := by
    unfold killingForm firstKind
    rw [ht, Matrix.zero_apply, hs b l time, hs l b time]
    ring
  unfold raiseBoth secondKind
  simp only [one_entry]
  have hterm (b : ι) :
      (∑ l, A a l * (-2 * firstKind dG l b time)) =
        -2 * ∑ l, A a l * firstKind dG l b time := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun l _ => by ring
  simp_rw [hterm]
  exact (Finset.sum_congr rfl fun b _ => mul_left_comm (A ν b) (-2) _).trans
    (Finset.mul_sum _ _ _).symm

end
end Penrose.InverseConnection

end InverseConnection

section InverseDerivative

/-! The actual Fréchet derivative of the inverse metric and metric compatibility.
Finite product norms on the coefficient arrays suffice in any signature. -/
namespace Penrose.InverseDerivative

open Matrix Filter Penrose.InverseConnection Penrose.MetricDensity Penrose.ConnectionTrace
open scoped Topology

noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The inverse entries, regarded as a finite product of real lines. -/
def inverseEntries (m : ι → ι → ℝ) : ι → ι → ℝ := fun i j => ((Matrix.of m)⁻¹ : Matrix ι ι ℝ) i j

private lemma det_smooth {m : WithTop ℕ∞} {G : V → ι → ι → ℝ} {x : V}
    (hG : ContDiffAt ℝ m G x) :
    ContDiffAt ℝ m (fun y => (Matrix.of (G y)).det) x := by
  classical
  simp only [Matrix.det_apply']
  apply ContDiffAt.sum
  intro σ _
  apply ContDiffAt.mul contDiffAt_const
  apply contDiffAt_prod
  intro i _
  exact contDiffAt_pi.mp (contDiffAt_pi.mp hG (σ i)) i

/-- Matrix inversion preserves the smoothness order wherever the determinant is nonzero. -/
theorem inverse_contDiffAt {m : WithTop ℕ∞} {G : V → ι → ι → ℝ} {x : V}
    (hG : ContDiffAt ℝ m G x) (hinv : (Matrix.of (G x)).det ≠ 0) :
    ContDiffAt ℝ m (fun y => inverseEntries (G y)) x := by
  apply contDiffAt_pi.mpr
  intro i
  apply contDiffAt_pi.mpr
  intro j
  simp only [inverseEntries, Matrix.inv_def, Ring.inverse_eq_inv, Matrix.smul_apply,
    smul_eq_mul, Matrix.adjugate_apply]
  apply (det_smooth hG).inv hinv |>.mul
  apply det_smooth (G := fun y => ((Matrix.of (G y)).updateRow j (Pi.single i 1)))
  apply contDiffAt_pi.mpr
  intro k
  apply contDiffAt_pi.mpr
  intro l
  by_cases h : k = j
  · simp only [Matrix.updateRow_apply, h, ite_true]
    exact contDiffAt_const
  · simp only [Matrix.updateRow_apply, h, ite_false, Matrix.of_apply]
    exact contDiffAt_pi.mp (contDiffAt_pi.mp hG k) l

/-- Differentiability at a single point suffices for the inverse derivative. -/
theorem inverse_differentiableAt {G : V → ι → ι → ℝ} {x : V}
    (hG : DifferentiableAt ℝ G x) (hinv : (Matrix.of (G x)).det ≠ 0) :
    DifferentiableAt ℝ (fun y => inverseEntries (G y)) x := by
  have ht : ContDiffAt ℝ 1 inverseEntries (G x) :=
    inverse_contDiffAt (G := id) contDiffAt_id hinv
  exact (ht.differentiableAt (by norm_num)).comp x hG

omit [DecidableEq ι] in
private lemma fderiv_entry {H : V → ι → ι → ℝ} {x : V}
    (hH : DifferentiableAt ℝ H x) (v : V) (i j : ι) :
    fderiv ℝ (fun y => H y i j) x v = fderiv ℝ H x v i j := by
  rw [fderiv_apply (differentiableAt_pi.mp hH i) j, fderiv_apply hH i]
  rfl

/-- For every chart direction v the genuine Fréchet differential is −A·(dG v)·A. -/
theorem inverse_fderiv_apply {G : V → ι → ι → ℝ} {x : V}
    (hG : DifferentiableAt ℝ G x) (hinv : (Matrix.of (G x)).det ≠ 0) (v : V) :
    Matrix.of (fderiv ℝ (fun y => inverseEntries (G y)) x v) =
      -((Matrix.of (G x))⁻¹ * Matrix.of (fderiv ℝ G x v) * (Matrix.of (G x))⁻¹) := by
  let A : V → ι → ι → ℝ := fun y => inverseEntries (G y)
  have hA : DifferentiableAt ℝ A x := inverse_differentiableAt hG hinv
  have hcont : ContinuousAt (fun y => (Matrix.of (G y)).det) x := by
    have hc : Continuous (fun z : ι → ι → ℝ => (Matrix.of z).det) :=
      (continuous_id : Continuous (id : Matrix ι ι ℝ → Matrix ι ι ℝ)).matrix_det
    exact hc.continuousAt.comp hG.continuousAt
  have hprod : Matrix.of (fderiv ℝ G x v) * Matrix.of (A x) +
      Matrix.of (G x) * Matrix.of (fderiv ℝ A x v) = 0 := by
    ext i j
    have hdG (l : ι) := differentiableAt_pi.mp (differentiableAt_pi.mp hG i) l
    have hdA (l : ι) := differentiableAt_pi.mp (differentiableAt_pi.mp hA l) j
    have heq : (fun y => ∑ l, G y i l * A y l j) =ᶠ[𝓝 x]
        (fun _ => (1 : Matrix ι ι ℝ) i j) := by
      filter_upwards [hcont.eventually_ne hinv] with y hy
      exact congrArg (fun M : Matrix ι ι ℝ => M i j)
        ((Matrix.of (G y)).mul_nonsing_inv (isUnit_iff_ne_zero.mpr hy))
    have he := congrArg (fun D : V →L[ℝ] ℝ => D v) (heq.fderiv_eq (𝕜 := ℝ))
    rw [fderiv_fun_sum (u := Finset.univ) (A := fun l y => G y i l * A y l j) (fun l _ => (hdG l).mul (hdA l)), (hasFDerivAt_const (𝕜 := ℝ) ((1 : Matrix ι ι ℝ) i j) x).fderiv] at he
    simp only [_root_.sum_apply, _root_.zero_apply,
      fderiv_fun_mul (hdG _) (hdA _), _root_.add_apply,
      _root_.smul_apply, smul_eq_mul, fderiv_entry hG, fderiv_entry hA,
      Finset.sum_add_distrib] at he
    simp only [Matrix.add_apply, Matrix.mul_apply, Matrix.of_apply, Matrix.zero_apply]
    convert he using 1; simp [add_comm, mul_comm]
  have left := congrArg ((Matrix.of (G x))⁻¹ * ·) hprod
  rw [mul_add, ← mul_assoc, ← mul_assoc, (Matrix.of (G x)).nonsing_inv_mul (isUnit_iff_ne_zero.mpr hinv),
    one_mul, mul_zero] at left
  exact eq_neg_of_add_eq_zero_right left


/-- The Levi-Civita connection annihilates the actual contravariant metric in chart
coordinates. Metric symmetry on a neighborhood implies symmetry of the first derivatives. -/
theorem inverse_metric_compatibility {n : ℕ} {G : MetricField n} {x : Density.Chart n}
    (hG : DifferentiableAt ℝ G x) (hs : ∀ᶠ y in 𝓝 x, (Matrix.of (G y)).IsSymm)
    (hinv : (Matrix.of (G x)).det ≠ 0) (k i j : Fin n) :
    Density.partialD (fun y => inverseEntries (G y) i j) x k +
      ∑ l, (christoffel G i k l x * inverseEntries (G x) l j +
        christoffel G j k l x * inverseEntries (G x) i l) = 0 := by
  have hjet := inverse_fderiv_apply hG hinv (Pi.single k 1)
  have hentry := congrArg (fun M : Matrix (Fin n) (Fin n) ℝ => M i j) hjet
  have hcov := inverse_metric_compat (Matrix.of (G x)) (Matrix.of (G x))⁻¹ hs.self_of_nhds
    ((Matrix.of (G x)).mul_nonsing_inv (isUnit_iff_ne_zero.mpr hinv))
    (metricDerivative G x) (metricDerivative_symm hG hs) k i j
  unfold Density.partialD
  rw [fderiv_entry (inverse_differentiableAt hG hinv)]
  change fderiv ℝ (fun y => inverseEntries (G y)) x (Pi.single k 1) i j =
    inverseJet (Matrix.of (G x))⁻¹ (metricDerivative G x) k i j at hentry
  rw [hentry]
  exact hcov

end
end Penrose.InverseDerivative

end InverseDerivative

section StationaryRicci

/-! Finite coordinate contractions of a stationary connection, with the
curvature sign fixed by the explicit definition of `ricciTime`. -/

namespace Penrose.StationaryRicci

open Penrose.ConnectionTrace Penrose.InverseConnection
open scoped BigOperators

noncomputable section

variable {ι : Type*} [Fintype ι]

def connTrace (Γ : ι → ι → ι → ℝ) (i : ι) : ℝ := ∑ l, Γ l l i

def raisedConnection (A : Matrix ι ι ℝ) (Γ : ι → ι → ι → ℝ)
    (time a j : ι) : ℝ := ∑ b, A j b * Γ a b time

def raisedConnectionJet (A : Matrix ι ι ℝ) (dA : ι → Matrix ι ι ℝ)
    (Γ : ι → ι → ι → ℝ) (dΓ : ι → ι → ι → ι → ℝ) (time i a j : ι) : ℝ :=
  ∑ b, (dA i j b * Γ a b time + A j b * dΓ i a b time)

/-- The `(b,time)` component after the time derivative vanishes. -/
def ricciTime (Γ : ι → ι → ι → ℝ) (dΓ : ι → ι → ι → ι → ℝ) (time b : ι) : ℝ :=
  ∑ a, (dΓ a a b time + connTrace Γ a * Γ a b time - ∑ d, Γ d a b * Γ a d time)

private theorem symmetric_skew_contraction (S T : ι → ι → ℝ)
    (hS : ∀ i j, S i j = S j i) (hT : ∀ i j, T i j = -T j i) :
    (∑ i, ∑ j, S i j * T i j) = 0 := by
  have h : (∑ i, ∑ j, S i j * T i j) = -(∑ i, ∑ j, S i j * T i j) := by
    calc
      _ = ∑ j, ∑ i, S i j * T i j := Finset.sum_comm
      _ = ∑ j, ∑ i, -(S j i * T j i) := by
        exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => by
          rw [hS i j, hT i j, mul_neg]
      _ = _ := by simp only [Finset.sum_neg_distrib]
  linarith only [h]

theorem stationary_divergence_eq_ricci (A : Matrix ι ι ℝ) (dA : ι → Matrix ι ι ℝ)
    (Γ : ι → ι → ι → ℝ) (dΓ : ι → ι → ι → ι → ℝ) (time j : ι)
    (compat : ∀ k i l, dA k i l + ∑ d, (Γ i k d * A d l + Γ l k d * A i d) = 0)
    (torsionFree : ∀ i a d, Γ i a d = Γ i d a)
    (skew : ∀ a d, raisedConnection A Γ time a d = -raisedConnection A Γ time d a) :
    (∑ a, (raisedConnectionJet A dA Γ dΓ time a a j +
        connTrace Γ a * raisedConnection A Γ time a j)) =
      ∑ b, A j b * ricciTime Γ dΓ time b := by
  have dA_eq (a b : ι) : dA a j b = -∑ d, (Γ j a d * A d b + Γ b a d * A j d) :=
    eq_neg_of_add_eq_zero_left (compat a j b)
  have invTerm (a : ι) : (∑ b, dA a j b * Γ a b time) =
      -(∑ d, Γ j a d * raisedConnection A Γ time a d) -
        ∑ b, A j b * ∑ d, Γ d a b * Γ a d time := by
    have h₁ : (∑ b, ∑ d, Γ j a d * A d b * Γ a b time) =
        ∑ d, Γ j a d * raisedConnection A Γ time a d := by
      rw [Finset.sum_comm]
      simp only [raisedConnection, Finset.mul_sum, mul_assoc]
    have h₂ : (∑ b, ∑ d, Γ b a d * A j d * Γ a b time) =
        ∑ b, A j b * ∑ d, Γ d a b * Γ a d time := by
      rw [Finset.sum_comm]
      simp only [Finset.mul_sum]
      exact Finset.sum_congr rfl fun d _ => Finset.sum_congr rfl fun b _ => by ring
    simp only [dA_eq, neg_mul, Finset.sum_neg_distrib, Finset.sum_mul, add_mul,
      Finset.sum_add_distrib, h₁, h₂]
    ring
  have pointwise (a : ι) :
      raisedConnectionJet A dA Γ dΓ time a a j + connTrace Γ a * raisedConnection A Γ time a j =
        (∑ b, A j b * (dΓ a a b time + connTrace Γ a * Γ a b time -
          ∑ d, Γ d a b * Γ a d time)) - ∑ d, Γ j a d * raisedConnection A Γ time a d := by
    have trTerm : connTrace Γ a * raisedConnection A Γ time a j =
        ∑ b, A j b * (connTrace Γ a * Γ a b time) := by
      unfold raisedConnection
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun b _ => mul_left_comm _ _ _
    simp only [raisedConnectionJet, Finset.sum_add_distrib, trTerm, invTerm, mul_sub, mul_add,
      Finset.sum_sub_distrib]
    ring
  have cancel := symmetric_skew_contraction (Γ j) (raisedConnection A Γ time) (torsionFree j) skew
  simp only [pointwise, Finset.sum_sub_distrib, cancel, sub_zero]
  rw [Finset.sum_comm]
  simp only [ricciTime, Finset.mul_sum]

/-- For a stationary metric jet the raised connection is automatically skew. -/
theorem raisedConnection_metric_skew (A : Matrix ι ι ℝ) (dG : ι → Matrix ι ι ℝ)
    (hs : ∀ k i j, dG k i j = dG k j i) (time : ι) (ht : dG time = 0) (a j : ι) :
    raisedConnection A (secondKind A dG) time a j =
      -raisedConnection A (secondKind A dG) time j a := by
  let F := killingForm dG time
  have hF (l b : ι) : F l b = -F b l := by
    unfold F killingForm
    ring
  have hraised : raiseBoth A F a j = -raiseBoth A F j a := by
    unfold raiseBoth
    simp only [Finset.mul_sum]
    rw [Finset.sum_comm (f := fun b l => A j b * (A a l * F l b))]
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro l _
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun b _ => by rw [hF l b]; ring
  unfold F at hraised
  rw [raise_killingForm A dG hs time ht a j, raise_killingForm A dG hs time ht j a] at hraised
  unfold raisedConnection
  linarith only [hraised]

/-- All algebraic compatibility, symmetry and skewness hypotheses in the
contraction follow from the stationary metric data. -/
theorem stationary_metric_divergence_eq_ricci [DecidableEq ι]
    (G A : Matrix ι ι ℝ) (hG : G.IsSymm) (hinv : G * A = 1)
    (dG : ι → Matrix ι ι ℝ) (hs : ∀ k i j, dG k i j = dG k j i)
    (dΓ : ι → ι → ι → ι → ℝ) (time j : ι) (ht : dG time = 0) :
    (∑ a, (raisedConnectionJet A (inverseJet A dG) (secondKind A dG) dΓ time a a j +
        connTrace (secondKind A dG) a * raisedConnection A (secondKind A dG) time a j)) =
      ∑ b, A j b * ricciTime (secondKind A dG) dΓ time b :=
  stationary_divergence_eq_ricci A (inverseJet A dG) (secondKind A dG) dΓ time j
    (inverse_metric_compat G A hG hinv dG hs) (secondKind_symm A dG hs)
    (raisedConnection_metric_skew A dG hs time ht)

end
end Penrose.StationaryRicci

end StationaryRicci

section RaisedFieldProduct

namespace Penrose.Density

open Filter Matrix Penrose.ConnectionTrace Penrose.InverseConnection
open scoped Topology

noncomputable section

variable {n : ℕ}

/-- A coordinate derivative depends only on the germ of its scalar field. -/
theorem partialD_congr_germ {f g : Chart n → ℝ} {x : Chart n}
    (h : f =ᶠ[𝓝 x] g) (i : Fin n) : partialD f x i = partialD g x i := by
  unfold partialD
  rw [h.fderiv_eq]

private theorem partialD_product_at {f g : Chart n → ℝ} {x : Chart n}
    (hf : DifferentiableAt ℝ f x) (hg : DifferentiableAt ℝ g x) (i : Fin n) :
    partialD (fun y => f y * g y) x i =
      partialD f x i * g x + f x * partialD g x i := by
  calc
    _ = f x * partialD g x i + g x * partialD f x i := by
      unfold partialD
      rw [fderiv_fun_mul hf hg]
      rfl
    _ = _ := by ring

variable (A : Chart n → Matrix (Fin n) (Fin n) ℝ)
    (Γ : Fin n → Fin n → Fin n → Chart n → ℝ)

/-- Differentiate the raised connection component; each displayed jet is
evaluated as a Fréchet derivative on a chart coordinate vector. -/
theorem partialD_raisedConnection_sum (x : Chart n) (t i a ν : Fin n)
    (hA : ∀ b, DifferentiableAt ℝ (fun y => A y ν b) x)
    (hΓ : ∀ b, DifferentiableAt ℝ (Γ a b t) x) :
    partialD (fun y => ∑ b, A y ν b * Γ a b t y) x i =
      ∑ b, (partialD (fun y => A y ν b) x i * Γ a b t x +
        A x ν b * partialD (Γ a b t) x i) := by
  calc
    _ = ∑ b, partialD (fun y => A y ν b * Γ a b t y) x i := by
      unfold partialD
      rw [fderiv_fun_sum (u := Finset.univ)
        (A := fun b y => A y ν b * Γ a b t y) (fun b _ => (hA b).mul (hΓ b))]
      simp only [_root_.sum_apply]
    _ = _ := Finset.sum_congr rfl fun b _ => partialD_product_at (hA b) (hΓ b) i

/-- The weight and both fields in the stationary raised-form expression
are differentiated; the component identity is used on a neighborhood. -/
theorem partialD_weighted_raisedField (V F : Chart n → ℝ) (x : Chart n)
    (t i a ν : Fin n) (hV : DifferentiableAt ℝ V x)
    (hA : ∀ b, DifferentiableAt ℝ (fun y => A y ν b) x)
    (hΓ : ∀ b, DifferentiableAt ℝ (Γ a b t) x)
    (hlocal : F =ᶠ[𝓝 x] fun y => -2 * ∑ b, A y ν b * Γ a b t y) :
    partialD (fun y => V y * F y) x i =
      -2 * (partialD V x i * (∑ b, A x ν b * Γ a b t x) +
        V x * ∑ b, (partialD (fun y => A y ν b) x i * Γ a b t x +
          A x ν b * partialD (Γ a b t) x i)) := by
  let K : Chart n → ℝ := fun y => ∑ b, A y ν b * Γ a b t y
  have hK : DifferentiableAt ℝ K x :=
    DifferentiableAt.fun_sum fun b _ => (hA b).mul (hΓ b)
  have hVF : (fun y => V y * F y) =ᶠ[𝓝 x] fun y => V y * ((-2 : ℝ) * K y) :=
    hlocal.mono fun y hy => congrArg (V y * ·) hy
  have hc : DifferentiableAt ℝ (fun _ : Chart n => (-2 : ℝ)) x := differentiableAt_const _
  have hz : partialD (fun _ : Chart n => (-2 : ℝ)) x i = 0 := by simp [partialD]
  rw [partialD_congr_germ hVF,
    partialD_product_at (f := V) (g := fun y => -2 * K y) hV (hc.mul hK) i,
    partialD_product_at (f := fun _ => -2) (g := K) hc hK i, hz, zero_mul, zero_add]
  dsimp only [K]
  rw [partialD_raisedConnection_sum A Γ x t i a ν hA hΓ]
  ring

/-- Inverse-metric and connection component fields remain explicit. The
stationary identity for the raised Killing form follows from the metric's
actual coordinate derivatives on a neighborhood of the evaluation point. -/
def metricPartialMatrix (G : Chart n → Matrix (Fin n) (Fin n) ℝ)
    (y : Chart n) (r : Fin n) : Matrix (Fin n) (Fin n) ℝ :=
  fun j k => partialD (fun z => G z j k) y r

theorem partialD_stationary_raisedKillingForm
    (G A : Chart n → Matrix (Fin n) (Fin n) ℝ) (V : Chart n → ℝ) (x : Chart n)
    (t i a ν : Fin n) (hV : DifferentiableAt ℝ V x)
    (hA : ∀ b, DifferentiableAt ℝ (fun y => A y ν b) x)
    (hΓ : ∀ b, DifferentiableAt ℝ (fun y => secondKind (A y) (metricPartialMatrix G y) a b t) x)
    (hs : ∀ᶠ y in 𝓝 x, (G y).IsSymm)
    (ht : ∀ᶠ y in 𝓝 x, metricPartialMatrix G y t = 0) :
    let Γ := fun j k l y => secondKind (A y) (metricPartialMatrix G y) j k l
    partialD (fun y => V y * raiseBoth (A y) (killingForm (metricPartialMatrix G y) t) a ν) x i =
      -2 * (partialD V x i * (∑ b, A x ν b * Γ a b t x) +
        V x * ∑ b, (partialD (fun y => A y ν b) x i * Γ a b t x +
          A x ν b * partialD (Γ a b t) x i)) := by
  dsimp only
  apply partialD_weighted_raisedField A
    (fun j k l y => secondKind (A y) (metricPartialMatrix G y) j k l) V _ x t i a ν hV hA hΓ
  filter_upwards [eventually_eventually_nhds.mpr hs, ht] with y hsym htime
  apply raise_killingForm (A y) (metricPartialMatrix G y) _ t htime a ν
  intro r j k
  apply partialD_congr_germ (i := r)
  exact hsym.mono fun z h => h.apply k j

end
end Penrose.Density

end RaisedFieldProduct

section RicciReduction

/-! Stationary reduction of the coordinate Ricci tensor for a metric of
arbitrary signature. The distinguished direction is a coordinate vector. -/

namespace Penrose.RicciReduction

open Filter Matrix Penrose.Density Penrose.ConnectionTrace Penrose.MetricDensity
open scoped Topology BigOperators

variable {n : ℕ}

private theorem det_contDiffAt_of_entries {A : Chart n → Matrix (Fin n) (Fin n) ℝ}
    {x : Chart n} (h : ∀ i j, ContDiffAt ℝ 1 (fun y => A y i j) x) :
    ContDiffAt ℝ 1 (fun y => (A y).det) x := by
  classical
  simp only [Matrix.det_apply']
  apply ContDiffAt.sum
  intro σ _
  apply ContDiffAt.mul contDiffAt_const
  apply contDiffAt_prod
  intro i _
  exact h (σ i) i

/-- C² regularity of the metric and pointwise nondegeneracy imply C¹
regularity of its actual coordinate Christoffel functions. -/
theorem christoffel_contDiffAt {G : MetricField n} {x : Chart n}
    (hG : ContDiffAt ℝ 2 G x) (hinv : (Matrix.of (G x)).det ≠ 0) (a i k : Fin n) :
    ContDiffAt ℝ 1 (christoffel G a i k) x := by
  classical
  have entries (l m : Fin n) : ContDiffAt ℝ 1 (fun y => G y l m) x :=
    (contDiffAt_pi.mp (contDiffAt_pi.mp hG l) m).of_le (by norm_num)
  have hd : ContDiffAt ℝ 1 (fun y => (Matrix.of (G y)).det) x :=
    det_contDiffAt_of_entries entries
  have inverseEntry (l m : Fin n) :
      ContDiffAt ℝ 1 (fun y => (Matrix.of (G y))⁻¹ l m) x := by
    simp only [Matrix.inv_def, Ring.inverse_eq_inv, Matrix.smul_apply, smul_eq_mul,
      Matrix.adjugate_apply]
    apply (hd.inv hinv).mul
    apply det_contDiffAt_of_entries
    intro i j
    by_cases he : i = m
    · subst i
      simp only [Matrix.updateRow_self]
      exact contDiffAt_const
    · simpa only [Matrix.updateRow_ne he, Matrix.of_apply] using entries i j
  have derivativeEntry (r l m : Fin n) :
      ContDiffAt ℝ 1 (fun y => metricDerivative G y r l m) x := by
    have hL : ContDiffAt ℝ 1 (fderiv ℝ G) x := hG.fderiv_right (by norm_num)
    have heval : ContDiffAt ℝ 1 (fun y => fderiv ℝ G y (Pi.single r 1)) x :=
      hL.clm_apply contDiffAt_const
    exact contDiffAt_pi.mp (contDiffAt_pi.mp heval l) m
  unfold christoffel secondKind firstKind
  apply ContDiffAt.sum
  intro l _
  exact (inverseEntry a l).mul
    ((((derivativeEntry i l k).add (derivativeEntry k l i)).sub
      (derivativeEntry l i k)).div_const 2)

/-- Stationarity kills the Fréchet derivative of the traced Christoffel
function in every direction, by an identity on a neighborhood. -/
theorem stationary_trace_fderiv {G : MetricField n} {x : Chart n} (t : Fin n)
    (hs : ∀ᶠ y in 𝓝 x, (Matrix.of (G y)).IsSymm)
    (hstat : ∀ᶠ y in 𝓝 x, metricDerivative G y t = 0) :
    fderiv ℝ (fun y => ∑ a, christoffel G a a t y) x = 0 := by
  have hloc : (fun y => ∑ a, christoffel G a a t y) =ᶠ[𝓝 x]
      (fun _ : Chart n => (0 : ℝ)) := by
    filter_upwards [hs, hstat] with y hsym hzero
    change (∑ a, secondKind _ (metricDerivative G y) a a t) = 0
    rw [secondKind_trace _ _ (fun i l => hsym.inv.apply l i) t, hzero]
    simp
  simpa using hloc.fderiv_eq (𝕜 := ℝ)

/-- This is the sum of the derivatives of the individual symbols, as
it occurs in the coordinate curvature formula. -/
theorem stationary_trace_partial_sum {G : MetricField n} {x : Chart n} (t b : Fin n)
    (hG : ContDiffAt ℝ 2 G x) (hinv : (Matrix.of (G x)).det ≠ 0)
    (hs : ∀ᶠ y in 𝓝 x, (Matrix.of (G y)).IsSymm)
    (hstat : ∀ᶠ y in 𝓝 x, metricDerivative G y t = 0) :
    ∑ a, partialD (christoffel G a a t) x b = 0 := by
  have he := congrArg (fun L : Chart n →L[ℝ] ℝ => L (Pi.single b 1))
    (stationary_trace_fderiv t hs hstat)
  rw [fderiv_fun_sum (fun i _ => (christoffel_contDiffAt hG hinv i i t).differentiableAt
    (by norm_num))] at he
  simpa only [_root_.sum_apply, _root_.zero_apply, partialD] using he

/-- Coordinate Ricci convention with the differentiated connection in the
first two terms and the two quadratic connection terms. -/
noncomputable def coordinateRicci (G : MetricField n) (x : Chart n) (t b : Fin n) : ℝ :=
  ∑ a, (partialD (christoffel G a b t) x a - partialD (christoffel G a a t) x b +
    ∑ d, (christoffel G a a d x * christoffel G d b t x -
      christoffel G a b d x * christoffel G d a t x))

theorem stationary_coordinateRicci {G : MetricField n} {x : Chart n} (t b : Fin n)
    (hG : ContDiffAt ℝ 2 G x) (hinv : (Matrix.of (G x)).det ≠ 0)
    (hs : ∀ᶠ y in 𝓝 x, (Matrix.of (G y)).IsSymm)
    (hstat : ∀ᶠ y in 𝓝 x, metricDerivative G y t = 0) :
    coordinateRicci G x t b =
      ∑ a, (partialD (christoffel G a b t) x a +
        (∑ d, christoffel G d d a x) * christoffel G a b t x -
        ∑ d, christoffel G d a b x * christoffel G a d t x) := by
  have htrace := stationary_trace_partial_sum t b hG hinv hs hstat
  have hsym (d a k : Fin n) : christoffel G d a k x = christoffel G d k a x :=
    secondKind_symm _ _ (metricDerivative_symm (hG.differentiableAt (by norm_num)) hs) d a k
  have traceProd : (∑ a, ∑ d, christoffel G a a d x * christoffel G d b t x) =
      ∑ a, (∑ d, christoffel G d d a x) * christoffel G a b t x := by
    simp_rw [Finset.sum_mul]
    exact Finset.sum_comm
  have crossProd : (∑ a, ∑ d, christoffel G a b d x * christoffel G d a t x) =
      ∑ a, ∑ d, christoffel G d a b x * christoffel G a d t x := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun d _ => by rw [hsym d b a]
  simp only [coordinateRicci, Finset.sum_add_distrib, Finset.sum_sub_distrib, htrace,
    sub_zero, traceProd, crossProd]
  ring

end Penrose.RicciReduction

end RicciReduction

section KillingMetric

/-! The divergence of the metric Killing two-form on a stationary coordinate chart. -/
namespace Penrose.KillingMetric

open Matrix Filter Penrose.Density Penrose.MetricDensity Penrose.InverseDerivative
  Penrose.InverseConnection Penrose.ConnectionTrace Penrose.StationaryRicci Penrose.RicciReduction
open scoped Topology

noncomputable section

variable {n : ℕ}

/-- Both indices of the exterior derivative of the time covector are raised by the metric. -/
def raisedKilling (G : MetricField n) (time : Fin n) (y : Chart n) :
    Matrix (Fin n) (Fin n) ℝ :=
  let A := (Matrix.of (G y))⁻¹
  A * killingForm (metricDerivative G y) time * Aᵀ

/-- The two-form used in the theorem consists of the actual coordinate
partial derivatives of the entries of the metric dual of the time field. -/
theorem killingForm_eq_partials (G : MetricField n) (time a b : Fin n) (x : Chart n)
    (hd : DifferentiableAt ℝ G x) :
    killingForm (metricDerivative G x) time a b =
      partialD (fun y => G y time b) x a - partialD (fun y => G y time a) x b := by
  unfold partialD
  rw [fderiv_apply (differentiableAt_pi.mp hd time) b,
    fderiv_apply (differentiableAt_pi.mp hd time) a, fderiv_apply hd time]
  rfl

private def K (G : MetricField n) (time a j : Fin n) (y : Chart n) : ℝ :=
  raisedConnection (Matrix.of (G y))⁻¹ (fun r b l => christoffel G r b l y) time a j

private theorem raisedKilling_eq (G : MetricField n) (time a j : Fin n) (y : Chart n)
    (hG : DifferentiableAt ℝ G y) (hs : ∀ᶠ z in 𝓝 y, (Matrix.of (G z)).IsSymm)
    (ht : metricDerivative G y time = 0) :
    raisedKilling G time y a j = -2 * K G time a j y := by
  unfold raisedKilling
  rw [← raiseBoth_eq_matrix, raise_killingForm _ _ (metricDerivative_symm hG hs) time ht]
  rfl

/-- For a C² nondegenerate symmetric metric on an open chart, coordinate
stationarity gives the divergence of the actual raised Killing two-form. -/
theorem stationary_metric_killing_divergence {U : Set (Chart n)} (hU : IsOpen U)
    (G : MetricField n) (hG : ContDiffOn ℝ 2 G U)
    (hs : ∀ y ∈ U, (Matrix.of (G y)).IsSymm)
    (hn : ∀ y ∈ U, (Matrix.of (G y)).det ≠ 0)
    (time : Fin n) (ht : ∀ y ∈ U, metricDerivative G y time = 0)
    {x : Chart n} (hx : x ∈ U) (j : Fin n) :
    (∑ i, partialD (fun y => density G y * raisedKilling G time y i j) x i) =
      (-2 * density G x) * ∑ b, (Matrix.of (G x))⁻¹ j b * coordinateRicci G x time b := by
  let A : Chart n → Matrix (Fin n) (Fin n) ℝ := fun y => (Matrix.of (G y))⁻¹
  let Γ := christoffel G
  let Γx := fun r b l => Γ r b l x
  let dA := fun k => Matrix.of (fun i l => partialD (fun y => A y i l) x k)
  let dΓ := fun k i l b => partialD (Γ i l b) x k
  have hreg (y : Chart n) (hy : y ∈ U) : ContDiffAt ℝ 2 G y :=
    (hG y hy).contDiffAt (hU.mem_nhds hy)
  have hreg₁ : ContDiffAt ℝ 1 G x := (hreg x hx).of_le (by norm_num)
  have hdG := hreg₁.differentiableAt (by norm_num)
  have hsym (y : Chart n) (hy : y ∈ U) : ∀ᶠ z in 𝓝 y, (Matrix.of (G z)).IsSymm :=
    Filter.Eventually.mono (hU.mem_nhds hy) fun z hz => hs z hz
  have hstat : ∀ᶠ z in 𝓝 x, metricDerivative G z time = 0 :=
    Filter.Eventually.mono (hU.mem_nhds hx) fun z hz => ht z hz
  have hAd := inverse_differentiableAt hdG (hn x hx)
  have hAe (i b : Fin n) : DifferentiableAt ℝ (fun y => A y i b) x :=
    differentiableAt_pi.mp (differentiableAt_pi.mp hAd i) b
  have hΓ (i b l : Fin n) : DifferentiableAt ℝ (Γ i b l) x :=
    (christoffel_contDiffAt (hreg x hx) (hn x hx) i b l).differentiableAt (by norm_num)
  have hdens := (density_contDiffAt hreg₁ (hn x hx)).differentiableAt (by norm_num)
  have one (a : Fin n) : partialD (fun y => density G y * raisedKilling G time y a j) x a =
      (-2 * density G x) * (raisedConnectionJet (A x) dA Γx dΓ time a a j +
        connTrace Γx a * raisedConnection (A x) Γx time a j) := by
    have heq : (fun y => raisedKilling G time y a j) =ᶠ[𝓝 x]
        (fun y => -2 * ∑ b, A y j b * Γ a b time y) := by
      filter_upwards [hU.mem_nhds hx] with y hy
      exact raisedKilling_eq G time a j y ((hreg y hy).differentiableAt (by norm_num))
        (hsym y hy) (ht y hy)
    rw [partialD_weighted_raisedField A Γ (density G) _ x time a a j hdens (hAe j)
      (fun b => hΓ a b time) heq, partialD_density hdG (hs x hx) (hn x hx)]
    unfold connTrace raisedConnection raisedConnectionJet
    dsimp only [Γx, dA, dΓ, Matrix.of_apply, Γ]
    ring
  have hcontract := stationary_divergence_eq_ricci (A x) dA Γx dΓ time j
    (inverse_metric_compatibility hdG (hsym x hx) (hn x hx))
    (secondKind_symm _ _ (metricDerivative_symm hdG (hsym x hx)))
    (raisedConnection_metric_skew _ _ (metricDerivative_symm hdG (hsym x hx)) time (ht x hx))
  have reduced (b : Fin n) : ricciTime Γx dΓ time b = coordinateRicci G x time b :=
    (stationary_coordinateRicci time b (hreg x hx) (hn x hx) (hsym x hx) hstat).symm
  simp_rw [one]
  rw [← Finset.mul_sum, hcontract]
  simp_rw [reduced]
  rfl

end
end Penrose.KillingMetric

end KillingMetric

namespace Penrose.KillingMetric

open Filter Matrix MeasureTheory Penrose.Density Penrose.MetricDensity Penrose.RicciReduction
open scoped Topology

noncomputable section

/-- Projection from stationary spacetime coordinates to their spatial part. -/
def spatialProjection : Chart 4 →L[ℝ] Chart3 :=
  ContinuousLinearMap.pi fun i : Fin 3 => ContinuousLinearMap.proj i.succ

abbrev SliceMetric := Chart3 → Fin 4 → Fin 4 → ℝ

def stationaryLift (g : SliceMetric) : MetricField 4 := g ∘ spatialProjection

private theorem projection_time : spatialProjection (Pi.single 0 1) = 0 := by
  funext i
  change (Pi.single 0 1 : Chart 4) i.succ = 0
  simp

private theorem projection_space (i : Fin 3) :
    spatialProjection (Pi.single i.succ 1) = Pi.single i 1 := by
  funext j
  change (Pi.single i.succ 1 : Chart 4) j.succ = (Pi.single i 1 : Chart3) j
  simp [Pi.single_apply]

/-- Coefficients of the spacetime current written using only the spatial
coordinate derivatives of the metric. The time index is zero. -/
def sliceCurrent (g : SliceMetric) (i j : Fin 4) (x : Chart3) : ℝ :=
  let inv := (Matrix.of (g x))⁻¹
  let dg := fun k : Fin 4 =>
    Matrix.of (fderiv ℝ g x (spatialProjection (Pi.single k 1)))
  Real.sqrt |(Matrix.of (g x)).det| *
    (inv * Penrose.InverseConnection.killingForm dg 0 * invᵀ) i j

private theorem lift_derivative (g : SliceMetric) (y : Chart 4)
    (hd : DifferentiableAt ℝ g (spatialProjection y)) (k : Fin 4) :
    metricDerivative (stationaryLift g) y k =
      Matrix.of (fderiv ℝ g (spatialProjection y) (spatialProjection (Pi.single k 1))) := by
  unfold metricDerivative stationaryLift
  rw [(hd.hasFDerivAt.comp y spatialProjection.hasFDerivAt).fderiv]
  rfl

/-- A C¹ representative Q of the density on an open spatial chart has
zero spatial divergence wherever the stationary Ricci row vanishes.
The values of the representative outside the chart are arbitrary. -/
theorem stationarySliceDivergence {D : Set Chart3} (hD : IsOpen D)
    (g : SliceMetric) (hg : ContDiffOn ℝ 2 g D)
    (hs : ∀ x ∈ D, (Matrix.of (g x)).IsSymm)
    (hn : ∀ x ∈ D, (Matrix.of (g x)).det ≠ 0)
    (Q : Fin 4 → Chart3 → ℝ) (j : Fin 4)
    (hQ : ∀ i, ContDiff ℝ 1 (Q i))
    (hrep : ∀ i x, x ∈ D → Q i x = sliceCurrent g i j x)
    {x : Chart3} (hx : x ∈ D)
    (hric : ∀ b, coordinateRicci (stationaryLift g) (Fin.cons 0 x) 0 b = 0) :
    ∑ i : Fin 3, coordinateDerivative i (Q i.succ) x = 0 := by
  let U := spatialProjection ⁻¹' D
  let y : Chart 4 := Fin.cons 0 x
  have hy : spatialProjection y = x := by
    funext i
    exact Fin.cons_succ (α := fun _ => ℝ) 0 x i
  have hyU : y ∈ U := show spatialProjection y ∈ D from hy.symm ▸ hx
  have hu : IsOpen U := hD.preimage spatialProjection.continuous
  have hgd (z : Chart 4) (hz : z ∈ U) : DifferentiableAt ℝ g (spatialProjection z) :=
    ((hg _ hz).contDiffAt (hD.mem_nhds hz)).differentiableAt (by norm_num)
  have ht (z : Chart 4) (hz : z ∈ U) : metricDerivative (stationaryLift g) z 0 = 0 := by
    rw [lift_derivative g z (hgd z hz), projection_time, map_zero]
    rfl
  have hG : ContDiffOn ℝ 2 (stationaryLift g) U :=
    hg.comp spatialProjection.contDiff.contDiffOn (fun _ hz => hz)
  have hv := stationary_metric_killing_divergence hu (stationaryLift g) hG
    (fun z hz => hs _ hz) (fun z hz => hn _ hz) 0 ht hyU j
  have hpart (i : Fin 4) :
      partialD (fun z => density (stationaryLift g) z *
        raisedKilling (stationaryLift g) 0 z i j) y i =
      fderiv ℝ (Q i) x (spatialProjection (Pi.single i 1)) := by
    have he : (fun z => density (stationaryLift g) z *
        raisedKilling (stationaryLift g) 0 z i j) =ᶠ[𝓝 y] Q i ∘ spatialProjection := by
      filter_upwards [hu.mem_nhds hyU] with z hz
      rw [Function.comp_apply, hrep i _ hz]
      unfold raisedKilling
      rw [show metricDerivative (stationaryLift g) z = _ from funext (lift_derivative g z (hgd z hz))]
      rfl
    have hd := ((hQ i).differentiable (by norm_num) (spatialProjection y)).hasFDerivAt
    unfold partialD
    rw [he.fderiv_eq, (hd.comp y spatialProjection.hasFDerivAt).fderiv]
    simp only [ContinuousLinearMap.comp_apply, hy]
  have hr (b : Fin 4) : coordinateRicci (stationaryLift g) y 0 b = 0 := hric b
  simp only [hpart, hr, mul_zero, Finset.sum_const_zero] at hv
  rw [Fin.sum_univ_succ, projection_time, map_zero, zero_add] at hv
  simp_rw [projection_space] at hv
  exact hv

/-- Green's formula for the three spatial columns of a stationary metric
current, with Ricci contraction required only where the cutoff is nonzero. -/
theorem stationaryMetricGreenInChart {D : Set Chart3} (hD : IsOpen D)
    (g : SliceMetric) (hg : ContDiffOn ℝ 2 g D)
    (hs : ∀ x ∈ D, (Matrix.of (g x)).IsSymm)
    (hn : ∀ x ∈ D, (Matrix.of (g x)).det ≠ 0)
    (Q : Fin 3 → Fin 4 → Chart3 → ℝ) (χ : Chart3 → ℝ) (β : Fin 3 → Chart3 → ℝ)
    (hQ : ∀ j i, ContDiff ℝ 1 (Q j i))
    (hrep : ∀ j i x, x ∈ D → Q j i x = sliceCurrent g i j.succ x)
    (hχ : ContDiff ℝ 1 χ) (hβ : ∀ j, ContDiff ℝ 1 (β j)) (hc : HasCompactSupport χ)
    (hinside : ∀ x, χ x ≠ 0 → x ∈ D)
    (hric : ∀ x, χ x ≠ 0 → ∀ b, coordinateRicci (stationaryLift g) (Fin.cons 0 x) 0 b = 0) :
    (∫ x, χ x * ∑ j, ∑ i : Fin 3, Q j i.succ x * coordinateDerivative i (β j) x) =
      -(∫ x, ∑ j, β j x * ∑ i : Fin 3, Q j i.succ x * coordinateDerivative i χ x) :=
  spatialCutoffGreenInChart (fun j i => Q j i.succ) χ β
    (fun j i => hQ j i.succ) hχ hβ hc (fun j x hx =>
      stationarySliceDivergence hD g hg hs hn (Q j) j.succ (hQ j) (hrep j)
        (hinside x hx) (hric x hx))

end
end Penrose.KillingMetric

namespace Penrose.KillingMetric

open Set MeasureTheory Filter Function
open scoped Manifold ContDiff Topology

noncomputable section

local notation "I₃" => 𝓘(ℝ, Chart3)

variable {M : Type*} [TopologicalSpace M] [ChartedSpace Chart3 M]

/-- The scalar and vector terms of a first order test in the spatial metric. -/
def greenValue (F : M → ℝ) (J : (x : M) → TangentSpace I₃ x)
    (b : M → ℝ) (x : M) : ℝ :=
  b x * F x + scalarDifferential I₃ b x (J x)

set_option backward.isDefEq.respectTransparency false in
private theorem greenValue_off_support (F : M → ℝ) (J : (x : M) → TangentSpace I₃ x)
    (b : M → ℝ) {x : M} (hx : x ∉ tsupport b) : greenValue F J b x = 0 := by
  have he : b =ᶠ[𝓝 x] (fun _ => (0 : ℝ)) := notMem_tsupport_iff_eventuallyEq.mp hx
  unfold greenValue scalarDifferential
  rw [he.eq_of_nhds, he.mfderiv_eq, mfderiv_const, ContinuousLinearMap.comp_zero]
  simp

set_option backward.isDefEq.respectTransparency false in
private theorem greenValue_sum {ι : Type*} (s : Finset ι)
    (F : M → ℝ) (J : (x : M) → TangentSpace I₃ x) (u : ι → M → ℝ)
    (hu : ∀ i, ContMDiff I₃ 𝓘(ℝ) 1 (u i)) (x : M) :
    greenValue F J (∑ i ∈ s, u i) x = ∑ i ∈ s, greenValue F J (u i) x := by
  classical
  have hd (t : Finset ι) : MDifferentiableAt I₃ 𝓘(ℝ) (∑ i ∈ t, u i) x := by
    induction t using Finset.induction_on with
    | empty =>
      rw [Finset.sum_empty]
      exact (hasMFDerivAt_const (I := I₃) (I' := 𝓘(ℝ)) (0 : ℝ) x).mdifferentiableAt
    | @insert a t ha ih =>
      rw [Finset.sum_insert ha]
      exact ((hu a).mdifferentiable (by simp) x).add ih
  induction s using Finset.induction_on with
  | empty =>
    rw [Finset.sum_empty, Finset.sum_empty]
    change greenValue F J (fun _ => 0) x = 0
    simp [greenValue, scalarDifferential, mfderiv_const]
  | @insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha, ← ih]
    unfold greenValue scalarDifferential
    rw [mfderiv_add ((hu a).mdifferentiable (by simp) x) (hd s)]
    change (u a x + (∑ i ∈ s, u i) x) * F x +
      (scalarDifferential I₃ (u a) x (J x) + scalarDifferential I₃ (∑ i ∈ s, u i) x (J x)) =
      (u a x * F x + scalarDifferential I₃ (u a) x (J x)) +
      ((∑ i ∈ s, u i) x * F x + scalarDifferential I₃ (∑ i ∈ s, u i) x (J x))
    ring

variable [IsManifold I₃ ∞ M] [T2Space M] [MeasurableSpace M] [BorelSpace M]

/-- Compact scalar tests can be checked chart by chart. Summing the
differentials of the partitioned tests recovers the original differential. -/
theorem greenFromChartTests (μ : Measure M) [IsFiniteMeasureOnCompacts μ]
    (F : M → ℝ) (J : (x : M) → TangentSpace I₃ x)
    (hcont : ∀ b, ContMDiff I₃ 𝓘(ℝ) 1 b → Continuous (greenValue F J b))
    (hlocal : ∀ (c : M) (b : M → ℝ), ContMDiff I₃ 𝓘(ℝ) 1 b → HasCompactSupport b →
      tsupport b ⊆ (chartAt Chart3 c).source → (∫ x, greenValue F J b x ∂μ) = 0)
    (b : M → ℝ) (hb : ContMDiff I₃ 𝓘(ℝ) 1 b) (hc : HasCompactSupport b) :
    (∫ x, greenValue F J b x ∂μ) = 0 := by
  classical
  obtain ⟨t, ρ, _, hp, hsum⟩ := compactTest_finite_chart_partition I₃ b hb hc
  let u (i : ↥t) (x : M) := ρ i x * b x
  have hu (i : ↥t) : ContMDiff I₃ 𝓘(ℝ) 1 (u i) := (hp i).1
  have hv (i : ↥t) : Integrable (greenValue F J (u i)) μ :=
    (hcont _ (hu i)).integrable_of_hasCompactSupport
      (HasCompactSupport.intro (hp i).2.1 (fun _ hx => greenValue_off_support F J _ hx))
  have ht : (∑ i : ↥t, u i) = b := by
    funext x
    rw [Finset.sum_apply]
    exact hsum x
  have hsplit (x : M) : greenValue F J b x = ∑ i : ↥t, greenValue F J (u i) x := by
    rw [← greenValue_sum Finset.univ F J u hu x, ht]
  simp_rw [hsplit]
  rw [integral_finsetSum _ (fun i _ => hv i)]
  exact Finset.sum_eq_zero fun i _ => hlocal i.1.1 _ (hu i) (hp i).2.1 (hp i).2.2


omit [T2Space M] [MeasurableSpace M] [BorelSpace M] in
set_option backward.isDefEq.respectTransparency false in
/-- Extend a test by zero beyond the target of its supporting coordinate chart. -/
theorem compactChartTest (c : M) (b : M → ℝ) (hb : ContMDiff I₃ 𝓘(ℝ) 1 b)
    (hc : HasCompactSupport b) (hs : tsupport b ⊆ (chartAt Chart3 c).source) :
    ∃ χ : Chart3 → ℝ, ContDiff ℝ 1 χ ∧ HasCompactSupport χ ∧
      tsupport χ ⊆ (chartAt Chart3 c) '' tsupport b ∧
      ∀ x ∈ (chartAt Chart3 c).source,
        χ (chartAt Chart3 c x) = b x ∧
        ∀ v : TangentSpace I₃ x, scalarDifferential I₃ b x v =
          fderiv ℝ χ (chartAt Chart3 c x) (mfderiv I₃ I₃ (chartAt Chart3 c) x v) := by
  classical
  let e := chartAt Chart3 c
  let χ := e.target.indicator (b ∘ e.symm)
  have hK : IsCompact (e '' tsupport b) := hc.image_of_continuousOn (e.continuousOn.mono hs)
  have hsup : tsupport χ ⊆ e '' tsupport b := by
    apply closure_minimal _ hK.isClosed
    intro y hy
    by_cases ht : y ∈ e.target
    · refine ⟨e.symm y, subset_tsupport b ?_, e.right_inv ht⟩
      simpa [mem_support, χ, ht] using hy
    · exact (hy (indicator_of_notMem ht _)).elim
  have hreg : ContDiff ℝ 1 χ := by
    apply contDiff_iff_contDiffAt.mpr
    intro y
    by_cases hyt : y ∈ e.target
    · have he : ContMDiffAt I₃ I₃ 1 e.symm y :=
        (contMDiffOn_chart_symm (I := I₃) (x := c)).contMDiffAt (e.open_target.mem_nhds hyt)
      apply (contMDiffAt_iff_contDiffAt.mp ((hb _).comp y he)).congr_of_eventuallyEq
      filter_upwards [e.open_target.mem_nhds hyt] with z hz
      exact indicator_of_mem hz _
    · have hnot : y ∉ tsupport χ := by
        intro hy
        obtain ⟨x, hx, rfl⟩ := hsup hy
        exact hyt (e.map_source (hs hx))
      exact (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
        (notMem_tsupport_iff_eventuallyEq.mp hnot)
  refine ⟨χ, hreg, hK.of_isClosed_subset (isClosed_tsupport _) hsup, hsup, ?_⟩
  intro x hx
  have heq : b =ᶠ[𝓝 x] χ ∘ e := by
    filter_upwards [e.open_source.mem_nhds hx] with z hz
    simp [χ, e.map_source hz, e.left_inv hz]
  refine ⟨heq.eq_of_nhds.symm, ?_⟩
  intro v
  have he : ContMDiffAt I₃ I₃ 1 e x :=
    (contMDiffOn_chart (I := I₃) (x := c)).contMDiffAt (e.open_source.mem_nhds hx)
  have hχ := ((hreg.differentiable (by norm_num)) (e x)).hasFDerivAt.hasMFDerivAt
  have hd := hχ.comp x (he.mdifferentiableAt (by simp)).hasMFDerivAt
  unfold scalarDifferential
  rw [(hd.congr_of_eventuallyEq heq).mfderiv]
  rfl


/-- Coordinate data of a scalar density and a vector density. The two pointwise
equalities are needed only near the support of the test. -/
structure ChartDensities (μ : Measure M) (F : M → ℝ)
    (J : (x : M) → TangentSpace I₃ x) (c : M) (D : Set Chart3)
    (f : Chart3 → ℝ) (q : Fin 3 → Chart3 → ℝ) where
  σ : Chart3 → ℝ
  measurable : Measurable σ
  nonneg : ∀ y, 0 ≤ σ y
  volumeChart : μ.restrict (chartAt Chart3 c).source =
    Measure.map (chartAt Chart3 c).symm
      ((volume.restrict (chartAt Chart3 c).target).withDensity (fun y => ENNReal.ofReal (σ y)))
  scalar : ∀ x ∈ (chartAt Chart3 c).source, chartAt Chart3 c x ∈ D →
    σ (chartAt Chart3 c x) * F x = f (chartAt Chart3 c x)
  vector : ∀ x ∈ (chartAt Chart3 c).source, chartAt Chart3 c x ∈ D → ∀ i,
    σ (chartAt Chart3 c x) * (mfderiv I₃ I₃ (chartAt Chart3 c) x (J x) : Chart3) i =
      q i (chartAt Chart3 c x)

private theorem zeroChartJet (χ : Chart3 → ℝ) {y : Chart3} (hy : y ∉ tsupport χ) :
    χ y = 0 ∧ ∀ i, coordinateDerivative i χ y = 0 := by
  have he : χ =ᶠ[𝓝 y] fun _ => (0 : ℝ) := notMem_tsupport_iff_eventuallyEq.mp hy
  refine ⟨he.eq_of_nhds, fun i => ?_⟩
  unfold coordinateDerivative
  rw [he.fderiv_eq, fderiv_const_apply]
  rfl

omit [T2Space M] in
set_option backward.isDefEq.respectTransparency false in
/-- Transport the complete first order test to one chart with its volume
density. This uses the pushforward of the volume and pointwise coefficients. -/
theorem greenValue_chart_integral {μ : Measure M} {F : M → ℝ}
    {J : (x : M) → TangentSpace I₃ x} {c : M} {D : Set Chart3}
    {f : Chart3 → ℝ} {q : Fin 3 → Chart3 → ℝ}
    (data : ChartDensities μ F J c D f q)
    (b : M → ℝ) (hb : ContMDiff I₃ 𝓘(ℝ) 1 b)
    (hc : HasCompactSupport b) (hs : tsupport b ⊆ (chartAt Chart3 c).source)
    (hD : (chartAt Chart3 c) '' tsupport b ⊆ D)
    (hcont : Continuous (greenValue F J b)) :
    ∃ χ : Chart3 → ℝ, ContDiff ℝ 1 χ ∧ HasCompactSupport χ ∧ tsupport χ ⊆ D ∧
      (∫ x, greenValue F J b x ∂μ) =
        ∫ y, χ y * f y + ∑ i, q i y * coordinateDerivative i χ y := by
  classical
  let e := chartAt Chart3 c
  obtain ⟨χ, hχ, hcompact, hsup, heq⟩ := compactChartTest c b hb hc hs
  refine ⟨χ, hχ, hcompact, hsup.trans hD, ?_⟩
  let T (y : Chart3) := χ y * f y + ∑ i, q i y * coordinateDerivative i χ y
  have htarget : tsupport χ ⊆ e.target := by
    rintro y hy
    obtain ⟨x, hx, rfl⟩ := hsup hy
    exact e.map_source (hs hx)
  have hT (y : Chart3) (hy : y ∉ tsupport χ) : T y = 0 := by
    obtain ⟨hz, hd⟩ := zeroChartJet χ hy
    simp [T, hz, hd]
  have hpoint (x : M) (hx : x ∈ e.source) :
      data.σ (e x) * greenValue F J b x = T (e x) := by
    by_cases hxb : x ∈ tsupport b
    · have hxe : e x ∈ D := hD ⟨x, hxb, rfl⟩
      obtain ⟨he, hd⟩ := heq x hx
      unfold T greenValue
      rw [← data.scalar x hx hxe, he, hd, chartDerivativeOnVector, mul_add, Finset.mul_sum]
      congr 1
      · ring
      · apply Finset.sum_congr rfl
        intro i _
        rw [← mul_assoc, data.vector x hx hxe i]
    · have hnot : e x ∉ tsupport χ := by
        intro h
        obtain ⟨z, hz, hzx⟩ := hsup h
        exact hxb ((e.injOn (hs hz) hx hzx) ▸ hz)
      rw [greenValue_off_support F J b hxb, mul_zero, hT _ hnot]
  have hm : AEMeasurable e.symm
      ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (data.σ y))) :=
    (e.continuousOn_symm.aemeasurable e.open_target.measurableSet).mono_ac
      (withDensity_absolutelyContinuous _ _)
  calc
    _ = ∫ x in e.source, greenValue F J b x ∂μ :=
      (setIntegral_eq_integral_of_forall_compl_eq_zero fun x hx =>
        greenValue_off_support F J b (fun h => hx (hs h))).symm
    _ = ∫ y in e.target, (ENNReal.ofReal (data.σ y)).toReal • greenValue F J b (e.symm y) := by
      rw [show μ.restrict e.source = _ from data.volumeChart, integral_map hm hcont.aestronglyMeasurable]
      exact integral_withDensity_eq_integral_toReal_smul data.measurable.ennreal_ofReal
        (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top) _
    _ = ∫ y in e.target, T y := by
      apply setIntegral_congr_fun e.open_target.measurableSet
      intro y hy
      change (ENNReal.ofReal (data.σ y)).toReal • greenValue F J b (e.symm y) = T y
      rw [ENNReal.toReal_ofReal (data.nonneg y), smul_eq_mul]
      simpa only [e.right_inv hy] using hpoint (e.symm y) (e.map_target hy)
    _ = ∫ y, T y := setIntegral_eq_integral_of_forall_compl_eq_zero fun y hy =>
      hT y (fun h => hy (htarget h))


/-- A stationary metric and a covector in one coordinate neighborhood.
Only their restrictions to D are geometrically relevant. The functions Q
and β may be extended by cutoffs outside D for Euclidean integration. -/
structure StationaryPatch (D : Set Chart3) where
  g : SliceMetric
  smooth : ContDiffOn ℝ 2 g D
  symmetric : ∀ x ∈ D, (Matrix.of (g x)).IsSymm
  regular : ∀ x ∈ D, (Matrix.of (g x)).det ≠ 0
  ricci : ∀ x ∈ D, ∀ b, RicciReduction.coordinateRicci (stationaryLift g) (Fin.cons 0 x) 0 b = 0
  Q : Fin 4 → Fin 4 → Chart3 → ℝ
  β : Fin 4 → Chart3 → ℝ
  smoothQ : ∀ j i, ContDiff ℝ 1 (Q j i)
  smoothβ : ∀ j, ContDiff ℝ 1 (β j)
  represents : ∀ j i x, x ∈ D → Q j i x = sliceCurrent g i j x

namespace StationaryPatch

variable {D : Set Chart3}

def scalar (p : StationaryPatch D) (x : Chart3) : ℝ :=
  ∑ j, ∑ i : Fin 3, p.Q j i.succ x * coordinateDerivative i (p.β j) x

def vector (p : StationaryPatch D) (i : Fin 3) (x : Chart3) : ℝ :=
  ∑ j, p.Q j i.succ x * p.β j x

/-- Integration by parts for all four columns at once. The term with
column zero also gives the temporal current identity by a constant test. -/
theorem test (p : StationaryPatch D) (ho : IsOpen D)
    (χ : Chart3 → ℝ) (hχ : ContDiff ℝ 1 χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ D) :
    (∫ y, χ y * p.scalar y + ∑ i, p.vector i y * coordinateDerivative i χ y) = 0 := by
  classical
  let V (j : Fin 4) (y : Chart3) :=
    ∑ i : Fin 3, p.Q j i.succ y * coordinateDerivative i (χ * p.β j) y
  have hd (j) : ContDiff ℝ 1 (χ * p.β j) := hχ.mul (p.smoothβ j)
  have hcomp (j) : HasCompactSupport (χ * p.β j) := hc.mul_right
  have hv (j : Fin 4) : Integrable (V j) := by
    apply integrable_finsetSum
    intro i _
    have hder : Continuous (coordinateDerivative i (χ * p.β j)) :=
      (contDiff_one_iff_fderiv.mp (hd j)).2.clm_apply continuous_const
    have hsup : HasCompactSupport (coordinateDerivative i (χ * p.β j)) :=
      HasCompactSupport.fderiv_apply ℝ (hcomp j) (Pi.single i (1 : ℝ))
    exact ((p.smoothQ j i.succ).continuous.mul hder).integrable_of_hasCompactSupport
      (hsup.mul_left (f := p.Q j i.succ))
  have hz (j : Fin 4) : (∫ y, V j y) = 0 := by
    apply weakCurrentInChart (fun i => p.Q j i.succ) (χ * p.β j)
      (fun i => p.smoothQ j i.succ) (hd j) (hcomp j)
    intro x hx
    have hxD := hs (subset_tsupport χ (show χ x ≠ 0 from
      fun h => hx (by simp [Pi.mul_apply, h])))
    exact stationarySliceDivergence ho p.g p.smooth p.symmetric p.regular (p.Q j) j
      (p.smoothQ j) (p.represents j) hxD (p.ricci x hxD)
  have hproduct (j i) (y : Chart3) :
      coordinateDerivative i (χ * p.β j) y =
        χ y * coordinateDerivative i (p.β j) y + p.β j y * coordinateDerivative i χ y := by
    simp only [coordinateDerivative, fderiv_mul
      ((contDiff_one_iff_fderiv.mp hχ).1 y) ((contDiff_one_iff_fderiv.mp (p.smoothβ j)).1 y),
      add_apply, smul_apply, smul_eq_mul]
  have hexpand (y : Chart3) :
      χ y * p.scalar y + ∑ i, p.vector i y * coordinateDerivative i χ y = ∑ j, V j y := by
    unfold scalar vector V
    simp only [Finset.mul_sum, Finset.sum_mul, hproduct]
    rw [Finset.sum_comm (f := fun i : Fin 3 => fun j : Fin 4 =>
      p.Q j i.succ y * p.β j y * coordinateDerivative i χ y), ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j _
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring
  simp_rw [hexpand]
  rw [integral_finsetSum _ (fun j _ => hv j)]
  exact Finset.sum_eq_zero fun j _ => hz j

end StationaryPatch

/-- On each compact part of each chart the two densities are the local
contractions of a stationary metric current. This requires only the chart
volume and pointwise tensor representations, with no integrated identities. -/
def HasStationaryCharts (μ : Measure M) (F : M → ℝ) (J : (x : M) → TangentSpace I₃ x) : Prop :=
  ∀ (c : M) (K : Set Chart3), IsCompact K → K ⊆ (chartAt Chart3 c).target →
    ∃ (D : Set Chart3) (p : StationaryPatch D), IsOpen D ∧ K ⊆ D ∧
      Nonempty (ChartDensities μ F J c D p.scalar p.vector)

/-- Global weak testing on the entire manifold from stationary coordinate
data. No orientation or single chart covering the support is required. -/
theorem stationaryMetricGreen (μ : Measure M) [IsFiniteMeasureOnCompacts μ]
    (F : M → ℝ) (J : (x : M) → TangentSpace I₃ x)
    (hcont : ∀ b, ContMDiff I₃ 𝓘(ℝ) 1 b → Continuous (greenValue F J b))
    (hcharts : HasStationaryCharts μ F J)
    (b : M → ℝ) (hb : ContMDiff I₃ 𝓘(ℝ) 1 b) (hc : HasCompactSupport b) :
    (∫ x, greenValue F J b x ∂μ) = 0 := by
  refine greenFromChartTests μ F J hcont ?_ b hb hc
  intro c a ha hca hsa
  let e := chartAt Chart3 c
  have hK : IsCompact (e '' tsupport a) :=
    hca.image_of_continuousOn (e.continuousOn.mono hsa)
  have ht : e '' tsupport a ⊆ e.target := image_subset_iff.mpr fun _ hx => e.map_source (hsa hx)
  obtain ⟨D, p, ho, hsub, ⟨data⟩⟩ := hcharts c _ hK ht
  obtain ⟨χ, hχ, hχc, hχs, he⟩ :=
    greenValue_chart_integral data a ha hca hsa hsub (hcont a ha)
  exact he.trans (p.test ho χ hχ hχc hχs)

end
end Penrose.KillingMetric

namespace Penrose.KillingMetric

open Set MeasureTheory Filter Function Matrix
open scoped Manifold ContDiff Topology

noncomputable section

local notation "I₃" => 𝓘(ℝ, Chart3)

/-- The time-independent current formed from a C² metric is C¹ on its
nondegenerate locus, even though its definition uses the metric inverse. -/
theorem sliceCurrent_contDiffAt {g : SliceMetric} {x : Chart3}
    (hg : ContDiffAt ℝ 2 g x) (hn : (Matrix.of (g x)).det ≠ 0) (i j : Fin 4) :
    ContDiffAt ℝ 1 (sliceCurrent g i j) x := by
  have hg₁ : ContDiffAt ℝ 1 g x := hg.of_le (by norm_num)
  have ha := InverseDerivative.inverse_contDiffAt hg₁ hn
  have hi (s t : Fin 4) : ContDiffAt ℝ 1 (fun y => (Matrix.of (g y))⁻¹ s t) x :=
    contDiffAt_pi.mp (contDiffAt_pi.mp ha s) t
  have he (k s t : Fin 4) : ContDiffAt ℝ 1
      (fun y => fderiv ℝ g y (spatialProjection (Pi.single k 1)) s t) x := by
    have hL : ContDiffAt ℝ 1 (fderiv ℝ g) x := hg.fderiv_right (by norm_num)
    have h := hL.clm_apply (contDiffAt_const (c := spatialProjection (Pi.single k 1)))
    exact contDiffAt_pi.mp (contDiffAt_pi.mp h s) t
  have hdet : ContDiffAt ℝ 1 (fun y => (Matrix.of (g y)).det) x := by
    simp only [Matrix.det_apply']
    apply ContDiffAt.sum
    intro σ _
    apply ContDiffAt.mul contDiffAt_const
    apply contDiffAt_prod
    intro s _
    exact contDiffAt_pi.mp (contDiffAt_pi.mp hg₁ (σ s)) s
  have hvol : ContDiffAt ℝ 1 (fun y => Real.sqrt |(Matrix.of (g y)).det|) x := by
    have habs : ContDiffAt ℝ 1 (fun y => |(Matrix.of (g y)).det|) x := by
      rcases hn.lt_or_gt with h | h
      · apply hdet.neg.congr_of_eventuallyEq
        filter_upwards [hdet.continuousAt.eventually (gt_mem_nhds h)] with y hy
        exact abs_of_neg hy
      · apply hdet.congr_of_eventuallyEq
        filter_upwards [hdet.continuousAt.eventually (lt_mem_nhds h)] with y hy
        exact abs_of_pos hy
    exact habs.sqrt (abs_ne_zero.mpr hn)
  unfold sliceCurrent
  apply hvol.mul
  simp only [Matrix.mul_apply, Matrix.transpose_apply, InverseConnection.killingForm, of_apply]
  apply ContDiffAt.sum
  intro r _
  refine ContDiffAt.mul ?_ (hi j r)
  apply ContDiffAt.sum
  intro s _
  exact (hi i s).mul ((he s 0 r).sub (he r 0 s))

private theorem simultaneousChartCutoff {U K : Set Chart3}
    (ho : IsOpen U) (hc : IsCompact K) (hs : K ⊆ U) :
    ∃ (D : Set Chart3) (η : Chart3 → ℝ), IsOpen D ∧ K ⊆ D ∧ D ⊆ U ∧
      (∀ x ∈ D, η x = 1) ∧
      ∀ f : Chart3 → ℝ, ContDiffOn ℝ 1 f U → ContDiff ℝ 1 (η * f) := by
  have hdisj : Disjoint Uᶜ K := Set.disjoint_left.mpr fun _ hx hy => hx (hs hy)
  obtain ⟨η, h₀, h₁, _⟩ := exists_contMDiffMap_zero_one_nhds_of_isClosed
    (n := 1) I₃ ho.isClosed_compl hc.isClosed hdisj
  obtain ⟨V, hV, hKV, hsub⟩ := mem_nhdsSet_iff_exists.mp h₁
  refine ⟨U ∩ V, η, ho.inter hV, subset_inter hs hKV, inter_subset_left,
    fun x hx => hsub hx.2, ?_⟩
  intro f hf
  apply contDiff_iff_contDiffAt.mpr
  intro x
  by_cases hx : x ∈ U
  · exact (η.contMDiff.contDiff.contDiffAt).mul ((hf x hx).contDiffAt (ho.mem_nhds hx))
  · apply (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
    have hz : ∀ᶠ y in 𝓝 x, η y = 0 := h₀.filter_mono (nhds_le_nhdsSet (show x ∈ Uᶜ from hx))
    filter_upwards [hz] with y hy
    simp [hy]

variable {M : Type*} [TopologicalSpace M] [ChartedSpace Chart3 M] [MeasurableSpace M]

/-- Chart expressions for the physical volume, the stationary metric, and
a covector. All smoothness assumptions are local to the chart target. -/
structure StationaryCoordinates (μ : Measure M) (F : M → ℝ)
    (J : (x : M) → TangentSpace I₃ x) (c : M) where
  g : SliceMetric
  β : Fin 4 → Chart3 → ℝ
  smooth : ContDiffOn ℝ 2 g (chartAt Chart3 c).target
  smoothβ : ∀ j, ContDiffOn ℝ 1 (β j) (chartAt Chart3 c).target
  symmetric : ∀ x ∈ (chartAt Chart3 c).target, (Matrix.of (g x)).IsSymm
  regular : ∀ x ∈ (chartAt Chart3 c).target, (Matrix.of (g x)).det ≠ 0
  ricci : ∀ x ∈ (chartAt Chart3 c).target, ∀ b,
    RicciReduction.coordinateRicci (stationaryLift g) (Fin.cons 0 x) 0 b = 0
  components : ChartDensities μ F J c (chartAt Chart3 c).target
    (fun y => ∑ j, ∑ i : Fin 3, sliceCurrent g i.succ j y * coordinateDerivative i (β j) y)
    (fun i y => ∑ j, sliceCurrent g i.succ j y * β j y)

/-- Construct the C¹ extensions needed for compact integration directly
from the local metric. Both contractions are preserved on an open
neighborhood of each compact, including the derivatives of the test form. -/
theorem hasStationaryChartsOfCoordinates {μ : Measure M} {F : M → ℝ}
    {J : (x : M) → TangentSpace I₃ x} (d : ∀ c, StationaryCoordinates μ F J c) :
    HasStationaryCharts μ F J := by
  intro c K hK hsub
  let a := d c
  let U := (chartAt Chart3 c).target
  have ho : IsOpen U := (chartAt Chart3 c).open_target
  obtain ⟨D, η, hd, hkd, hdu, hone, hcut⟩ := simultaneousChartCutoff ho hK hsub
  have hQ (i j : Fin 4) : ContDiffOn ℝ 1 (sliceCurrent a.g i j) U := by
    intro x hx
    exact (sliceCurrent_contDiffAt ((a.smooth x hx).contDiffAt (ho.mem_nhds hx))
      (a.regular x hx) i j).contDiffWithinAt
  let p : StationaryPatch D := {
    g := a.g
    smooth := a.smooth.mono hdu
    symmetric := fun x hx => a.symmetric x (hdu hx)
    regular := fun x hx => a.regular x (hdu hx)
    ricci := fun x hx => a.ricci x (hdu hx)
    Q := fun j i => η * sliceCurrent a.g i j
    β := fun j => η * a.β j
    smoothQ := fun j i => hcut _ (hQ i j)
    smoothβ := fun j => hcut _ (a.smoothβ j)
    represents := fun j i x hx => by simp [hone x hx] }
  have he (j : Fin 4) (y : Chart3) (hy : y ∈ D) :
      p.β j =ᶠ[𝓝 y] a.β j := by
    filter_upwards [hd.mem_nhds hy] with z hz
    change η z * a.β j z = a.β j z
    rw [hone z hz, one_mul]
  refine ⟨D, p, hd, hkd, ⟨{
    σ := a.components.σ
    measurable := a.components.measurable
    nonneg := a.components.nonneg
    volumeChart := a.components.volumeChart
    scalar := ?_
    vector := ?_ }⟩⟩
  · intro x hx hy
    rw [a.components.scalar x hx (hdu hy)]
    unfold StationaryPatch.scalar
    apply Finset.sum_congr rfl
    intro j _
    apply Finset.sum_congr rfl
    intro i _
    rw [p.represents j i.succ _ hy]
    unfold coordinateDerivative
    rw [(he j _ hy).fderiv_eq]
  · intro x hx hy i
    rw [a.components.vector x hx (hdu hy) i]
    unfold StationaryPatch.vector
    apply Finset.sum_congr rfl
    intro j _
    rw [p.represents j i.succ _ hy, (he j _ hy).eq_of_nhds]

variable [IsManifold I₃ ∞ M] [T2Space M] [BorelSpace M]

/-- An exhaustion described by volume growth and pointwise estimates on
the derivative of its cutoffs. The two constants may depend on the fixed
regularization of the spatial covector. -/
structure StationaryExhaustion (μ : Measure M) (F : M → ℝ) (q : ℝ) where
  J : (x : M) → TangentSpace I₃ x
  coordinates : ∀ c, StationaryCoordinates μ F J c
  continuousTest : ∀ b, ContMDiff I₃ 𝓘(ℝ) 1 b → Continuous (greenValue F J b)
  integrable : Integrable F μ
  cutoff : ℕ → M → ℝ
  smooth : ∀ k, ContMDiff I₃ 𝓘(ℝ) 1 (cutoff k)
  compact : ∀ k, HasCompactSupport (cutoff k)
  bounds : ∀ k x, 0 ≤ cutoff k x ∧ cutoff k x ≤ 1
  limit : ∀ᵐ x ∂μ, Tendsto (fun k => cutoff k x) atTop (𝓝 1)
  distance : M → ℝ
  collar : M → ℝ
  collarIntegrable : Integrable collar μ
  collarNonneg : ∀ x, 0 ≤ collar x
  annulus : ℕ → Set M
  measurable : ∀ k, MeasurableSet (annulus k)
  finite : ∀ k, μ (annulus k) < ⊤
  C : ℝ
  Cpos : 0 ≤ C
  growth : ∀ k, μ.real (annulus k) ≤ C * ((k : ℝ) + 1) ^ (3 : ℕ)
  decay : ∀ k x, x ∈ annulus k →
    ‖scalarDifferential I₃ (cutoff k) x (J x)‖ ≤ C * ((k : ℝ) + 1) ^ (-2 - 2*q)
  near : ∀ k x, x ∉ annulus k →
    ‖scalarDifferential I₃ (cutoff k) x (J x)‖ ≤ collar x
  support : ∀ k x, x ∉ annulus k → scalarDifferential I₃ (cutoff k) x (J x) ≠ 0 →
    0 < distance x ∧ distance x ≤ 1 / ((k : ℝ) + 1)

/-- The global Green identity and both error terms follow from the local
metric equations and the geometry of the exhaustion. -/
def StationaryExhaustion.toCompactTests {μ : Measure M} [IsFiniteMeasureOnCompacts μ]
    {F : M → ℝ} {q : ℝ} (d : StationaryExhaustion μ F q) : CompactFluxTests μ F q := by
  classical
  let L (k : ℕ) (x : M) := scalarDifferential I₃ (d.cutoff k) x (d.J x)
  let inner (k : ℕ) := (d.annulus k)ᶜ.indicator (L k)
  have hi (k : ℕ) : Integrable (fun x => d.cutoff k x * F x) μ := by
    apply d.integrable.bdd_mul (c := 1) (d.smooth k).continuous.aestronglyMeasurable
    filter_upwards with x
    rw [Real.norm_eq_abs, abs_of_nonneg (d.bounds k x).1]
    exact (d.bounds k x).2
  have hL (k : ℕ) : Integrable (L k) μ := by
    have ht : Integrable (greenValue F d.J (d.cutoff k)) μ :=
      (d.continuousTest _ (d.smooth k)).integrable_of_hasCompactSupport
        (HasCompactSupport.intro (d.compact k) (fun _ hx => greenValue_off_support F d.J _ hx))
    apply (ht.sub (hi k)).congr
    filter_upwards with x
    simp [greenValue, L]
  refine {
    cutoff := d.cutoff, collarDistance := d.distance, collarError := inner,
    collarMajorant := d.collar, endError := fun k => ∫ x in d.annulus k, L k x ∂μ,
    endConstant := d.C * d.C, integrable := d.integrable, majorantIntegrable := d.collarIntegrable,
    compact := d.compact,
    cutoffMeasurable := fun k => (d.smooth k).continuous.aestronglyMeasurable,
    errorMeasurable := fun k => ((hL k).indicator (d.measurable k).compl).aestronglyMeasurable,
    cutoffBounds := fun k => Eventually.of_forall (d.bounds k), cutoffLimit := d.limit,
    errorBound := ?_, collarSupport := ?_, endBound := ?_, compactIdentity := ?_ }
  · intro k
    filter_upwards with x
    by_cases hx : x ∈ d.annulus k
    · simpa [inner, hx] using d.collarNonneg x
    · simpa [inner, L, hx] using d.near k x hx
  · intro k
    filter_upwards with x
    by_cases hx : x ∈ d.annulus k
    · simp [inner, hx]
    · simpa [inner, L, hx] using d.support k x hx
  · intro k
    let R : ℝ := (k : ℝ) + 1
    have hr : 0 < R := by unfold R; positivity
    have hC := d.Cpos
    have h := norm_setIntegral_le_of_norm_le_const (f := L k) (d.finite k) (d.decay k)
    rw [Real.norm_eq_abs] at h
    refine h.trans ((mul_le_mul_of_nonneg_left (d.growth k) (by positivity)).trans ?_)
    change d.C * R ^ (-2 - 2*q) * (d.C * R ^ (3 : ℕ)) ≤ d.C * d.C * R ^ (1 - 2*q)
    apply le_of_eq
    calc
      _ = d.C * d.C * (R ^ (-2 - 2*q) * R ^ (3 : ℝ)) := by norm_num; ring
      _ = _ := by rw [← Real.rpow_add hr]; ring_nf
  · intro k
    have h := stationaryMetricGreen μ F d.J d.continuousTest (hasStationaryChartsOfCoordinates d.coordinates)
      (d.cutoff k) (d.smooth k) (d.compact k)
    unfold greenValue at h
    rw [integral_add (hi k) (hL k)] at h
    have hs := integral_add_compl (d.measurable k) (hL k)
    unfold inner
    rw [integral_indicator (d.measurable k).compl]
    change (∫ x, d.cutoff k x * F x ∂μ) + (∫ x, L k x ∂μ) = 0 at h
    linarith only [h, hs]


open scoped Matrix

/-- In a stationary exterior, the local Ricci equations, representations of
the currents and cutoff estimates force the Frobenius equation everywhere.
The frame used to express the vectors may be chosen separately at each point.
Only the squared norm of the obstruction needs to be continuous. -/
theorem twistFromStationaryCharts (μ : Measure M) [μ.IsOpenPosMeasure]
    [IsFiniteMeasureOnCompacts μ] (u W : M → ℝ) (X p b : M → Chart3)
    {q : ℝ} (hq : 1 / 2 < q) (hu : ∀ x, 0 < u x) (hW : ∀ x, 0 ≤ W x)
    (hlapse : ∀ x, W x + squareSum (X x) = u x ^ 2)
    (hR : Continuous (fun x => twistLowerDensity (u x) (W x) (X x) (p x) (b x)))
    (henergy : Integrable (fun x => squareSum (b x) / (2 * u x)) μ)
    (geom : ∀ n, StationaryExhaustion μ
      (fun x => spatialFluxDensity (u x) (W x) (spatialScale n) (X x) (p x) (b x)) q) :
    ∀ x, W x • b x = p x ⨯₃ X x := by
  have hae := stationaryTwistFromCompactTests μ u W X p b hq hu hW hlapse
    (hR.div_const 2).aestronglyMeasurable henergy (fun n => (geom n).toCompactTests)
  have hzero : (fun x => twistLowerDensity (u x) (W x) (X x) (p x) (b x)) =ᵐ[μ]
      (fun _ => (0 : ℝ)) := by
    filter_upwards [hae] with x hx
    simp [twistLowerDensity, hx, squareSum]
  intro x
  have hx := congrFun (Measure.eq_of_ae_eq hzero hR continuous_const) x
  have hd : 0 < u x * (W x + 1) ^ 2 :=
    mul_pos (hu x) (sq_pos_of_pos (add_pos_of_nonneg_of_pos (hW x) one_pos))
  have hs := (div_eq_zero_iff.mp hx).resolve_right hd.ne'
  apply sub_eq_zero.mp
  funext i
  have hi : (W x • b x - p x ⨯₃ X x) i ^ 2 ≤ squareSum (W x • b x - p x ⨯₃ X x) :=
    Finset.single_le_sum (f := fun j => (W x • b x - p x ⨯₃ X x) j ^ 2)
      (fun j _ => sq_nonneg _) (Finset.mem_univ i)
  rw [hs] at hi
  exact sq_eq_zero_iff.mp (le_antisymm hi (sq_nonneg _))

/-- The smooth temporal column rules out every interior zero of W once a
positive horizon collar and a positive end confine the possible zero set.
No division by W or regularity of its zero set enters the proof. -/
theorem stationaryNormPositive [PreconnectedSpace M] (μ : Measure M)
    [μ.IsOpenPosMeasure] [IsFiniteMeasureOnCompacts μ]
    (u W : M → ℝ) (X p b : M → Chart3)
    (hu : ∀ x, 0 < u x) (hW : ∀ x, 0 ≤ W x) (hd : ContMDiff I₃ 𝓘(ℝ) 1 W)
    (htwist : ∀ x, W x • b x = p x ⨯₃ X x)
    (J : (x : M) → TangentSpace I₃ x)
    (hcont : ∀ a, ContMDiff I₃ 𝓘(ℝ) 1 a → Continuous (greenValue (fun _ => 0) J a))
    (coordinates : ∀ c, StationaryCoordinates μ (fun _ => 0) J c)
    (hp : ∀ x, squareSum (p x) = 0 → mfderiv I₃ 𝓘(ℝ) W x = 0)
    (hcurrent : ∀ x, scalarDifferential I₃ W x (J x) =
      ((p x + X x ⨯₃ b x) ⬝ᵥ p x) / u x)
    (U K : Set M) (ho : IsOpen U) (hc : IsCompact K) (hKU : K ⊆ U)
    (a : ℝ) (ha : 0 < a) (hcollar : ∀ x ∈ U, x ∉ K → a ≤ W x)
    (hanchor : ∃ y, y ∉ K) (hout : ∀ x ∉ U, 0 < W x) :
    ∀ x, 0 < W x := by
  have hpair : Continuous (fun x => scalarDifferential I₃ W x (J x)) := by
    have hzero : greenValue (fun _ => 0) J W =
        (fun x => scalarDifferential I₃ W x (J x)) := by
      funext x
      simp [greenValue]
    rw [← hzero]
    exact hcont W hd
  have weak (f : M → ℝ) (hf : ContMDiff I₃ 𝓘(ℝ) 1 f) (hfc : HasCompactSupport f) :
      (∫ x, scalarDifferential I₃ f x (J x) ∂μ) = 0 := by
    simpa only [greenValue, mul_zero, zero_add] using
      stationaryMetricGreen μ _ J hcont (hasStationaryChartsOfCoordinates coordinates) f hf hfc
  have hpos (x : M) (_ : x ∈ U) (_ : W x < a) :
      0 ≤ scalarDifferential I₃ W x (J x) ∧
      (scalarDifferential I₃ W x (J x) = 0 → mfderiv I₃ 𝓘(ℝ) W x = 0) := by
    rw [hcurrent, timeCurrentPairing _ _ _ _ (htwist x)]
    have hb := mul_nonneg (hW x) (squareSumNonneg (b x))
    refine ⟨div_nonneg (add_nonneg (squareSumNonneg _) hb) (hu x).le, ?_⟩
    intro he
    have hsum := (div_eq_zero_iff.mp he).resolve_right (hu x).ne'
    exact hp x (le_antisymm (by linarith only [hsum, hb]) (squareSumNonneg _))
  intro x
  by_cases hx : x ∈ U
  · exact ha.trans_le (manifold_no_local_sublevel μ W J a hd hpair weak U K
      ho hc hKU hcollar hanchor hpos x hx)
  · exact hout x hx


/-- Neither a connected null frontier nor any differentiability of that
frontier is required. A single positive point and compactness of the zero
set suffice to apply the local sublevel argument to the temporal column. -/
theorem staticityFromStationaryCharts [PreconnectedSpace M] [LocallyCompactSpace M]
    (μ : Measure M) [μ.IsOpenPosMeasure] [IsFiniteMeasureOnCompacts μ]
    (u W : M → ℝ) (X p b : M → Chart3) {q : ℝ} (hq : 1 / 2 < q)
    (hu : ∀ x, 0 < u x) (hW : ∀ x, 0 ≤ W x) (hd : ContMDiff I₃ 𝓘(ℝ) 1 W)
    (hlapse : ∀ x, W x + squareSum (X x) = u x ^ 2)
    (hR : Continuous (fun x => twistLowerDensity (u x) (W x) (X x) (p x) (b x)))
    (henergy : Integrable (fun x => squareSum (b x) / (2 * u x)) μ)
    (geom : ∀ n, StationaryExhaustion μ
      (fun x => spatialFluxDensity (u x) (W x) (spatialScale n) (X x) (p x) (b x)) q)
    (J : (x : M) → TangentSpace I₃ x)
    (hcont : ∀ a, ContMDiff I₃ 𝓘(ℝ) 1 a → Continuous (greenValue (fun _ => 0) J a))
    (coordinates : ∀ c, StationaryCoordinates μ (fun _ => 0) J c)
    (hp : ∀ x, squareSum (p x) = 0 → mfderiv I₃ 𝓘(ℝ) W x = 0)
    (hcurrent : ∀ x, scalarDifferential I₃ W x (J x) =
      ((p x + X x ⨯₃ b x) ⬝ᵥ p x) / u x)
    (hzero : IsCompact {x | W x = 0}) (hanchor : ∃ y, 0 < W y) :
    (∀ x, W x • b x = p x ⨯₃ X x) ∧ ∀ x, 0 < W x := by
  have htwist := twistFromStationaryCharts μ u W X p b hq hu hW hlapse hR henergy geom
  refine ⟨htwist, ?_⟩
  obtain ⟨y, hy⟩ := hanchor
  have hyz : {x | W x = 0} ⊆ ({y} : Set M)ᶜ := by
    intro x hx he
    have hxy : x = y := he
    exact hy.ne' (hxy ▸ (show W x = 0 from hx))
  obtain ⟨U, ho, hzU, hcl, hcompact⟩ :=
    exists_open_between_and_isCompact_closure hzero isClosed_singleton.isOpen_compl hyz
  have hout (x : M) (hx : x ∉ U) : 0 < W x :=
    lt_of_le_of_ne (hW x) (fun he => hx (hzU he.symm))
  have ha : ∃ a : ℝ, 0 < a ∧ ∀ x ∈ closure U \ U, a < W x := by
    by_cases he : (closure U \ U).Nonempty
    · obtain ⟨x, hx, hmin⟩ := (hcompact.diff ho).exists_isMinOn he hd.continuous.continuousOn
      obtain ⟨a, hap, hax⟩ := exists_between (hout x hx.2)
      exact ⟨a, hap, fun z hz => hax.trans_le (hmin hz)⟩
    · exact ⟨1, one_pos, fun x hx => (he ⟨x, hx⟩).elim⟩
  obtain ⟨a, hap, hab⟩ := ha
  let K := closure U ∩ {x | W x ≤ a}
  have hK : IsCompact K := hcompact.inter_right (isClosed_le hd.continuous continuous_const)
  have hKU : K ⊆ U := by
    intro x hx
    by_contra h
    exact (hab x ⟨hx.1, h⟩).not_ge hx.2
  have hsmall (x : M) (hx : x ∈ U) (hn : x ∉ K) : a ≤ W x :=
    le_of_not_gt fun h => hn ⟨subset_closure hx, h.le⟩
  have hyK : y ∉ K := fun h => (hcl h.1) (mem_singleton y)
  exact stationaryNormPositive μ u W X p b hu hW hd htwist J hcont coordinates hp hcurrent
    U K ho hK hKU a hap hsmall ⟨y, hyK⟩ hout


end
end Penrose.KillingMetric

namespace Penrose.FixedPoint

open Finset

/-- A least-cardinality nonempty forward-closed set containing every invariant
set is itself invariant. The restriction of the map to this set is a permutation. -/
private theorem invariantCore {I : Type} [Fintype I] [Nonempty I] [DecidableEq I]
    (f : I → I) :
    ∃ D : Finset I, D.Nonempty ∧ D.image f = D ∧ ∀ C : Finset I, C.image f = C → C ⊆ D := by
  classical
  let P (D : Finset I) := D.Nonempty ∧ D.image f ⊆ D ∧
    ∀ C : Finset I, C.image f = C → C ⊆ D
  have hU : P univ := ⟨univ_nonempty, subset_univ _, fun C _ => subset_univ C⟩
  obtain ⟨D, hD, hmin⟩ := (univ.filter P).exists_min_image Finset.card
    ⟨univ, mem_filter.mpr ⟨mem_univ _, hU⟩⟩
  obtain ⟨hne, hclosed, hall⟩ := (mem_filter.mp hD).2
  have himage : P (D.image f) := by
    refine ⟨hne.image f, image_mono f hclosed, ?_⟩
    intro C hC
    exact hC ▸ image_mono f (hall C hC)
  exact ⟨D, hne, eq_of_subset_of_card_le hclosed
    (hmin _ (mem_filter.mpr ⟨mem_univ _, himage⟩)), hall⟩

/-- Every self-map of a nonempty finite type has an odd number of nonempty
invariant subsets. Complement inside the invariant core pairs all invariant
subsets, including the empty set, without a fixed point. -/
theorem invariantParity {I : Type} [Fintype I] [Nonempty I] [DecidableEq I] (f : I → I) :
    (∑ C : Finset I, if C.Nonempty ∧ C.image f = C then (1 : ZMod 2) else 0) = 1 := by
  obtain ⟨D, ⟨x, hx⟩, hd, hall⟩ := invariantCore f
  have hinj : Set.InjOn f D := card_image_iff.mp (congrArg Finset.card hd)
  have htwo : (1 : ZMod 2) + 1 = 0 := by decide
  have htotal : (∑ C : Finset I, if C.image f = C then (1 : ZMod 2) else 0) = 0 := by
    rw [← sum_filter]
    apply sum_involution (fun C _ => D \ C)
    · exact fun _ _ => htwo
    · intro C _ _ heq
      have he : x ∈ D \ C ↔ x ∈ C := by rw [heq]
      simp [hx] at he
    · intro C hC
      have hc := (mem_filter.mp hC).2
      apply mem_filter.mpr
      refine ⟨mem_univ _, ?_⟩
      rw [image_sdiff_of_injOn hinj (hall C hc), hd, hc]
    · intro C hC
      exact Finset.sdiff_sdiff_eq_self (hall C (mem_filter.mp hC).2)
  have split (C : Finset I) :
      (if C.image f = C then (1 : ZMod 2) else 0) =
        (if C.Nonempty ∧ C.image f = C then 1 else 0) + (if C = ∅ then 1 else 0) := by
    rcases C.eq_empty_or_nonempty with rfl | h
    · simp
    · simp [h, h.ne_empty]
  simp_rw [split, sum_add_distrib] at htotal
  simp only [sum_ite_eq', mem_univ, ite_true] at htotal
  exact add_right_cancel (htotal.trans htwo.symm)

end Penrose.FixedPoint

namespace Penrose.FixedPoint

/-- Break ties by a fixed enumeration of the whole finite space. Toggling
a point strictly above the minimum cannot change the selected minimizer. -/
theorem stableMin {T : Type} [Fintype T] [Nonempty T] [DecidableEq T] (a : T → ℝ) :
    ∃ m : Finset T → T, (∀ Y : Finset T, Y.Nonempty → m Y ∈ Y) ∧
      (∀ Y : Finset T, ∀ t ∈ Y, a (m Y) ≤ a t) ∧
      ∀ Y : Finset T, Y.Nonempty → ∀ z, a (m Y) < a z →
        m (if z ∈ Y then Y.erase z else insert z Y) = m Y := by
  classical
  let e := Fintype.equivFin T
  let key (x : T) : ℝ ×ₗ Fin (Fintype.card T) := toLex (a x, e x)
  have hinj : Function.Injective key := by
    intro x y h
    exact e.injective (congrArg (fun z => (ofLex z).2) h)
  have pick (Y : Finset T) : ∃ x : T, Y.Nonempty → x ∈ Y ∧ ∀ t ∈ Y, key x ≤ key t := by
    by_cases h : Y.Nonempty
    · obtain ⟨x, hx, hmin⟩ := Y.exists_min_image key h
      exact ⟨x, fun _ => ⟨hx, hmin⟩⟩
    · exact ⟨Classical.arbitrary T, fun hy => (h hy).elim⟩
  let m (Y : Finset T) := Classical.choose (pick Y)
  have hm (Y : Finset T) (hY : Y.Nonempty) :
      m Y ∈ Y ∧ ∀ t ∈ Y, key (m Y) ≤ key t := Classical.choose_spec (pick Y) hY
  refine ⟨m, fun Y hY => (hm Y hY).1, ?_, ?_⟩
  · intro Y t ht
    rcases Prod.Lex.toLex_le_toLex.mp ((hm Y ⟨t, ht⟩).2 t ht) with h | h
    · exact h.le
    · exact h.1.le
  · intro Y hY z hz
    have hk : key (m Y) < key z := Prod.Lex.toLex_lt_toLex.mpr (Or.inl hz)
    let Z := if z ∈ Y then Y.erase z else insert z Y
    have hkeep : m Y ∈ Z := by
      dsimp only [Z]
      split
      · exact Finset.mem_erase.mpr ⟨ne_of_apply_ne key hk.ne, (hm Y hY).1⟩
      · exact Finset.mem_insert_of_mem (hm Y hY).1
    have hZ := hm Z ⟨m Y, hkeep⟩
    have lower (t : T) (ht : t ∈ Z) : key (m Y) ≤ key t := by
      dsimp only [Z] at ht
      split at ht
      · exact (hm Y hY).2 t (Finset.mem_erase.mp ht).2
      · rcases Finset.mem_insert.mp ht with rfl | h
        · exact hk.le
        · exact (hm Y hY).2 t h
    exact hinj (le_antisymm (hZ.2 _ hkeep) (lower _ hZ.1))

/-- The nonempty subsets of a nonempty finite space have odd cardinality. -/
theorem nonemptyParity {T : Type} [Fintype T] [Nonempty T] :
    (∑ Y : Finset T, if Y.Nonempty then (1 : ZMod 2) else 0) = 1 := by
  classical
  have total : (∑ _Y : Finset T, (1 : ZMod 2)) = 0 := by
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one, Fintype.card_finset,
      Nat.cast_pow, ZMod.natCast_self, zero_pow Fintype.card_pos.ne']
  have empty : (∑ Y : Finset T, if Y = ∅ then (1 : ZMod 2) else 0) = 1 := by
    simp
  apply add_right_cancel (b := (1 : ZMod 2))
  calc
    _ = ∑ _Y : Finset T, (1 : ZMod 2) := by
      conv_lhs => rhs; rw [← empty]
      rw [← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro Y _
      by_cases hy : Y = ∅
      · simp [hy]
      · simp [Finset.nonempty_iff_ne_empty.mpr hy, hy]
    _ = (1 : ZMod 2) + 1 := by rw [total]; decide

end Penrose.FixedPoint

namespace Penrose.FixedPoint

/-- For fixed colors, toggle a point strictly above every selected
minimum. Selecting the point from the eligibility predicate alone makes
the choice identical after the toggle, so the subsets cancel in pairs. -/
theorem noDominantSum {T I : Type} [Fintype T] [Nonempty T] [DecidableEq T]
    [Fintype I] [Nonempty I] [DecidableEq I] (a : I → T → ℝ)
    (m : I → Finset T → T)
    (hmem : ∀ i (Y : Finset T), Y.Nonempty → m i Y ∈ Y)
    (htog : ∀ i (Y : Finset T), Y.Nonempty → ∀ z, a i (m i Y) < a i z →
      m i (if z ∈ Y then Y.erase z else insert z Y) = m i Y)
    (c : T → I) (C : Finset I) (hc : C.Nonempty)
    (h : ∀ Y : Finset T, Y.Nonempty → C.image (fun i => c (m i Y)) = C →
      ∃ z, ∀ i ∈ C, a i (m i Y) < a i z) :
    (∑ Y : Finset T, if Y.Nonempty ∧ C.image (fun i => c (m i Y)) = C
      then (1 : ZMod 2) else 0) = 0 := by
  classical
  let good (Y : Finset T) := Y.Nonempty ∧ C.image (fun i => c (m i Y)) = C
  let eligible (Y : Finset T) (z : T) := ∀ i ∈ C, a i (m i Y) < a i z
  let point (Y : Finset T) := Classical.epsilon (eligible Y)
  let toggle (Y : Finset T) := if point Y ∈ Y then Y.erase (point Y) else insert (point Y) Y
  have above (Y : Finset T) (hy : good Y) : eligible Y (point Y) :=
    Classical.epsilon_spec (h Y hy.1 hy.2)
  have stable (Y : Finset T) (hy : good Y) (i : I) (hi : i ∈ C) :
      m i (toggle Y) = m i Y :=
    htog i Y hy.1 (point Y) (above Y hy i hi)
  have preserved (Y : Finset T) (hy : good Y) : good (toggle Y) := by
    constructor
    · obtain ⟨i, hi⟩ := hc
      refine ⟨m i Y, ?_⟩
      dsimp only [toggle]
      split
      · exact Finset.mem_erase.mpr
          ⟨ne_of_apply_ne (a i) (above Y hy i hi).ne, hmem i Y hy.1⟩
      · exact Finset.mem_insert_of_mem (hmem i Y hy.1)
    · exact (Finset.image_congr (s := C) (g := fun i => c (m i Y))
        (fun i hi => congrArg c (stable Y hy i hi))).trans hy.2
  have twice (Y : Finset T) (hy : good Y) : toggle (toggle Y) = Y := by
    have predicates : eligible (toggle Y) = eligible Y := by
      funext z
      apply propext
      constructor
      · intro hz i hi
        rw [← stable Y hy i hi]
        exact hz i hi
      · intro hz i hi
        rw [stable Y hy i hi]
        exact hz i hi
    have same : point (toggle Y) = point Y := congrArg Classical.epsilon predicates
    change (if point (toggle Y) ∈ toggle Y then (toggle Y).erase (point (toggle Y))
      else insert (point (toggle Y)) (toggle Y)) = Y
    rw [same]
    by_cases hp : point Y ∈ Y
    · simp [toggle, hp, Finset.insert_erase hp]
    · simp [toggle, hp, Finset.erase_insert hp]
  have different (Y : Finset T) : toggle Y ≠ Y := by
    intro he
    have flip : point Y ∈ toggle Y ↔ point Y ∉ Y := by
      by_cases hp : point Y ∈ Y <;> simp [toggle, hp]
    rw [he] at flip
    exact not_iff_self flip.symm
  rw [← Finset.sum_filter good (fun _ => (1 : ZMod 2))]
  refine Finset.sum_involution (fun Y _ => toggle Y) ?_ ?_ ?_ ?_
  · intro _ _
    decide
  · exact fun Y _ _ => different Y
  · exact fun Y hY => Finset.mem_filter.mpr
      ⟨Finset.mem_univ _, preserved Y (Finset.mem_filter.mp hY).2⟩
  · exact fun Y hY => twice Y (Finset.mem_filter.mp hY).2

end Penrose.FixedPoint

namespace Penrose.FixedPoint

/-- A dominant family of coordinate minima in a simplex net has small
diameter. Coordinates outside the family carry at most the same error.
The net need only approximate from below, strictly within δ. -/
theorem simplexCluster {T I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]
    (C : Finset I) (hC : C.Nonempty)
    (x : T → I → ℝ) (hx : ∀ t i, 0 ≤ x t i) (hs : ∀ t, ∑ i, x t i = 1)
    {δ : ℝ} (hδ : 0 < δ)
    (net : ∀ z : I → ℝ, (∀ i, 0 ≤ z i) → (∑ i, z i) = 1 →
      ∃ t, ∀ i, z i - δ < x t i)
    (m : I → T)
    (hdom : ¬ ∃ z : T, ∀ i ∈ C, x (m i) i < x z i)
    (hmin : ∀ i ∈ C, ∀ j ∈ C, x (m i) i ≤ x (m j) i) :
    (∀ j ∈ C, ∀ k ∈ C, dist (x (m j)) (x (m k)) ≤ (Fintype.card I : ℝ) * δ) ∧
    (∀ j ∈ C, ∀ i, i ∉ C → x (m j) i ≤ (Fintype.card I : ℝ) * δ) := by
  let a : I → ℝ := fun i => if i ∈ C then x (m i) i else 0
  have ha (i : I) : 0 ≤ a i := by
    by_cases hi : i ∈ C
    · simpa only [a, hi, ↓reduceIte] using hx (m i) i
    · simp [a, hi]
  have hle (j : I) (hj : j ∈ C) (i : I) : a i ≤ x (m j) i := by
    by_cases hi : i ∈ C
    · simpa only [a, hi, ↓reduceIte] using hmin i hi j hj
    · simpa only [a, hi, ↓reduceIte] using hx (m j) i
  have hsum : (∑ i, a i) ≤ 1 := by
    obtain ⟨j, hj⟩ := hC
    exact (Finset.sum_le_sum fun i _ => hle j hj i).trans_eq (hs (m j))
  have hcard : 0 < (Fintype.card I : ℝ) := Nat.cast_pos.mpr Fintype.card_pos
  let d := (1 - ∑ i, a i) / (Fintype.card I : ℝ)
  have hd : 0 ≤ d := div_nonneg (sub_nonneg.mpr hsum) hcard.le
  have hbalance : (Fintype.card I : ℝ) * d = 1 - ∑ i, a i :=
    mul_div_cancel₀ _ hcard.ne'
  have hz : (∑ i, (a i + d)) = 1 := by
    rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, hbalance]
    exact add_sub_cancel _ _
  obtain ⟨t, ht⟩ := net (fun i => a i + d) (fun i => add_nonneg (ha i) hd) hz
  have hsmall : d ≤ δ := by
    by_contra! h
    apply hdom
    refine ⟨t, fun i hi => ?_⟩
    have hti := ht i
    simp only [a, hi, ↓reduceIte] at hti
    linarith only [h, hti]
  have hgap : 1 - (∑ i, a i) ≤ (Fintype.card I : ℝ) * δ :=
    hbalance.symm.trans_le (mul_le_mul_of_nonneg_left hsmall hcard.le)
  have hdeviation (j : I) (hj : j ∈ C) (i : I) :
      x (m j) i - a i ≤ (Fintype.card I : ℝ) * δ := by
    have h := Finset.single_le_sum (f := fun r => x (m j) r - a r)
      (fun r _ => sub_nonneg.mpr (hle j hj r)) (Finset.mem_univ i)
    rw [Finset.sum_sub_distrib, hs] at h
    exact h.trans hgap
  constructor
  · intro j hj k hk
    apply (dist_pi_le_iff (mul_nonneg hcard.le hδ.le)).mpr
    intro i
    rw [Real.dist_eq]
    exact abs_sub_le_iff.mpr
      ⟨(sub_le_sub_left (hle k hk i) _).trans (hdeviation j hj i),
       (sub_le_sub_left (hle j hj i) _).trans (hdeviation k hk i)⟩
  · intro j hj i hi
    simpa [a, hi] using hdeviation j hj i

end Penrose.FixedPoint

namespace Penrose.FixedPoint

set_option linter.deprecated false in
/-- Convert a finite dominance theorem into simultaneous near-witnesses for
all coordinates of a simplex self-map, at any prescribed accuracy. -/
theorem gridCluster
    (hdom : ∀ (T I : Type) [Fintype T] [Nonempty T] [DecidableEq T]
      [Fintype I] [Nonempty I] [DecidableEq I] (a : I → T → ℝ) (c : T → I),
      ∃ (C : Finset I) (m : I → T), C.Nonempty ∧ C.image (fun i => c (m i)) = C ∧
        (¬ ∃ z : T, ∀ i ∈ C, a i (m i) < a i z) ∧
        (∀ i ∈ C, ∀ j ∈ C, a i (m i) ≤ a i (m j)))
    (I : Type) [Fintype I] [Nonempty I] (f : (I → ℝ) → (I → ℝ))
    (hm : Set.MapsTo f (stdSimplex ℝ I) (stdSimplex ℝ I)) (δ : ℝ) (hδ : 0 < δ) :
    ∃ x ∈ stdSimplex ℝ I, ∀ i, x i ≤ δ ∨
      ∃ y ∈ stdSimplex ℝ I, dist x y ≤ δ ∧ y i ≤ f y i := by
  classical
  have hn : 0 < (Fintype.card I : ℝ) := Nat.cast_pos.mpr Fintype.card_pos
  let ε := δ / (Fintype.card I : ℝ)
  have hε : 0 < ε := div_pos hδ hn
  have heq : (Fintype.card I : ℝ) * ε = δ := mul_div_cancel₀ _ hn.ne'
  obtain ⟨T, ht, hfin, hcover⟩ := (isCompact_stdSimplex ℝ I).finite_cover_balls hε
  let _ : Fintype T := hfin.fintype
  let _ : Nonempty T := by
    obtain ⟨y, hy, _⟩ := Set.mem_iUnion₂.mp
      (hcover (single_mem_stdSimplex ℝ (Classical.arbitrary I)))
    exact ⟨⟨y, hy⟩⟩
  let x : T → I → ℝ := fun t => t.1
  have hx (t : T) : x t ∈ stdSimplex ℝ I := ht t.2
  have net (z : I → ℝ) (hz : ∀ i, 0 ≤ z i) (hs : ∑ i, z i = 1) :
      ∃ t : T, ∀ i, z i - ε < x t i := by
    obtain ⟨y, hy, hd⟩ := Set.mem_iUnion₂.mp (hcover (show z ∈ stdSimplex ℝ I from ⟨hz, hs⟩))
    refine ⟨⟨y, hy⟩, fun i => ?_⟩
    have hl := (dist_le_pi_dist z y i).trans_lt (Metric.mem_ball.mp hd)
    rw [Real.dist_eq] at hl
    change z i - ε < y i
    linarith only [(abs_lt.mp hl).2]
  have color (t : T) : ∃ i, x t i ≤ f (x t) i := by
    by_contra! h
    have hlt : ∑ i, f (x t) i < ∑ i, x t i :=
      Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty (fun i _ => h i)
    rw [(hm (hx t)).2, (hx t).2] at hlt
    exact lt_irrefl _ hlt
  choose c hc using color
  obtain ⟨C, m, hC, himage, hd, hmin⟩ := hdom T I (fun i t => x t i) c
  obtain ⟨hneighbors, hsmall⟩ := simplexCluster C hC x (fun t => (hx t).1)
    (fun t => (hx t).2) hε net m hd hmin
  obtain ⟨j, hj⟩ := hC
  refine ⟨x (m j), hx _, fun i => ?_⟩
  by_cases hi : i ∈ C
  · have hcol : i ∈ C.image (fun r => c (m r)) := himage.symm ▸ hi
    obtain ⟨k, hk, hki⟩ := Finset.mem_image.mp hcol
    right
    refine ⟨x (m k), hx _, (hneighbors j hj k hk).trans_eq heq, ?_⟩
    rw [← hki]
    exact hc (m k)
  · exact Or.inl ((hsmall j hj i hi).trans_eq heq)

end Penrose.FixedPoint

namespace Penrose.FixedPoint

open Filter Set
open scoped Topology

set_option linter.deprecated false in
/-- Small coordinates need no witness since the image remains in the simplex.
Every other coordinate has a nearby witness, and uniform continuity transfers
its inequality to the common point. -/
theorem clusterApprox (I : Type) [Fintype I] [Nonempty I] (f : (I → ℝ) → (I → ℝ))
    (hf : ContinuousOn f (stdSimplex ℝ I))
    (hm : Set.MapsTo f (stdSimplex ℝ I) (stdSimplex ℝ I))
    (hcluster : ∀ δ : ℝ, 0 < δ → ∃ x ∈ stdSimplex ℝ I, ∀ i,
      x i ≤ δ ∨ ∃ y ∈ stdSimplex ℝ I, dist x y ≤ δ ∧ y i ≤ f y i)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ x ∈ stdSimplex ℝ I, ∀ i, x i ≤ f x i + ε := by
  have hu := (isCompact_stdSimplex ℝ I).uniformContinuousOn_of_continuous hf
  obtain ⟨r, hr, hclose⟩ := Metric.uniformContinuousOn_iff.mp hu (ε / 2) (half_pos hε)
  obtain ⟨x, hx, hw⟩ := hcluster (min (ε / 2) (r / 2)) (lt_min (half_pos hε) (half_pos hr))
  refine ⟨x, hx, fun i => ?_⟩
  rcases hw i with hsmall | ⟨y, hy, hdist, hi⟩
  · have hxi := hsmall.trans (min_le_left _ _)
    linarith only [hxi, (hm hx).1 i, hε]
  · have hxy := hdist.trans (min_le_left _ _)
    have hxr := (hdist.trans (min_le_right _ _)).trans_lt (half_lt_self hr)
    have hcoord := (dist_le_pi_dist x y i).trans hxy
    have hmap := (dist_le_pi_dist (f x) (f y) i).trans_lt (hclose x hx y hy hxr)
    rw [Real.dist_eq, abs_le] at hcoord
    rw [Real.dist_eq, abs_lt] at hmap
    linarith only [hi, hcoord.2, hmap.1]

set_option linter.deprecated false in
/-- Passing to a compact limit preserves all the one-sided coordinate
inequalities. Equality of the two total masses then forces a fixed point. -/
theorem simplexOfCluster (I : Type) [Fintype I] [Nonempty I] (f : (I → ℝ) → (I → ℝ))
    (hf : ContinuousOn f (stdSimplex ℝ I))
    (hm : Set.MapsTo f (stdSimplex ℝ I) (stdSimplex ℝ I))
    (ha : ∀ ε : ℝ, 0 < ε → ∃ x ∈ stdSimplex ℝ I, ∀ i, x i ≤ f x i + ε) :
    ∃ x ∈ stdSimplex ℝ I, f x = x := by
  let ε (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)
  have hpos (n : ℕ) : 0 < ε n := by unfold ε; positivity
  choose x hx hcoord using fun n => ha (ε n) (hpos n)
  obtain ⟨a, haS, φ, hφ, hlim⟩ := (isCompact_stdSimplex ℝ I).tendsto_subseq hx
  have hwithin : Tendsto (x ∘ φ) atTop (𝓝[stdSimplex ℝ I] a) :=
    tendsto_nhdsWithin_iff.mpr ⟨hlim, Eventually.of_forall fun n => hx (φ n)⟩
  have hmap := (hf a haS).tendsto.comp hwithin
  have hε : Tendsto (ε ∘ φ) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.comp hφ.tendsto_atTop
  have hle (i : I) : a i ≤ f a i := by
    have hsum := (tendsto_pi_nhds.mp hmap i).add hε
    rw [add_zero] at hsum
    exact le_of_tendsto_of_tendsto' (tendsto_pi_nhds.mp hlim i) hsum
      (fun n => hcoord (φ n) i)
  refine ⟨a, haS, ?_⟩
  funext i
  apply le_antisymm _ (hle i)
  by_contra! hlt
  have hs : (∑ j, a j) < ∑ j, f a j :=
    Finset.sum_lt_sum (fun j _ => hle j) ⟨i, Finset.mem_univ i, hlt⟩
  rw [haS.2, (hm haS).2] at hs
  exact (lt_irrefl _ hs)

end Penrose.FixedPoint

namespace Penrose.FixedPoint

open Set Metric

set_option linter.deprecated false in
/-- Finite simplex fixed points imply the compact convex fixed point theorem.
Minimize the displacement and use an internal net of that radius. The
nonzero normalized weights are supported strictly inside the open ball. -/
theorem schauderOfSimplex
    (hB : ∀ (I : Type) [Fintype I] [Nonempty I] (f : (I → ℝ) → (I → ℝ)),
      ContinuousOn f (stdSimplex ℝ I) → Set.MapsTo f (stdSimplex ℝ I) (stdSimplex ℝ I) →
      ∃ x ∈ stdSimplex ℝ I, f x = x)
    {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {K : Set E}
    (hne : K.Nonempty) (hc : IsCompact K) (hv : Convex ℝ K)
    (f : E → E) (hf : ContinuousOn f K) (hm : Set.MapsTo f K K) :
    ∃ x ∈ K, f x = x := by
  classical
  have hd : ContinuousOn (fun x => dist x (f x)) K :=
    continuous_dist.comp_continuousOn (continuousOn_id.prodMk hf)
  obtain ⟨x, hx, hmin⟩ := hc.exists_isMinOn hne hd
  refine ⟨x, hx, ?_⟩
  by_contra hfx
  let ε := dist x (f x)
  have hε : 0 < ε := dist_pos.mpr (Ne.symm hfx)
  obtain ⟨T, hTK, hfin, hcov⟩ := hc.finite_cover_balls hε
  let _ : Fintype ↥T := hfin.fintype
  obtain ⟨t, ht, _⟩ := mem_iUnion₂.mp (hcov hx)
  let _ : Nonempty ↥T := ⟨⟨t, ht⟩⟩
  let w (i : ↥T) (y : E) := max 0 (ε - dist y i.val)
  let total (y : E) := ∑ i, w i y
  have hw (i : ↥T) : Continuous (w i) :=
    continuous_const.max (continuous_const.sub (continuous_id.dist continuous_const))
  have htcont : Continuous total := continuous_finsetSum _ (fun i _ => hw i)
  have htpos (y : E) (hy : y ∈ K) : 0 < total y := by
    obtain ⟨c, hcT, hcy⟩ := mem_iUnion₂.mp (hcov hy)
    refine Finset.sum_pos' (fun i _ => le_max_left _ _) ⟨⟨c, hcT⟩, Finset.mem_univ _, ?_⟩
    exact (sub_pos.mpr (mem_ball.mp hcy)).trans_le (le_max_right _ _)
  let weights (y : E) (i : ↥T) := w i y / total y
  have hwcont : ContinuousOn weights K :=
    continuousOn_pi.mpr fun i =>
      (hw i).continuousOn.div htcont.continuousOn (fun y hy => (htpos y hy).ne')
  have hwmap : MapsTo weights K (stdSimplex ℝ ↥T) := by
    intro y hy
    refine ⟨fun i => div_nonneg (le_max_left _ _) (htpos y hy).le, ?_⟩
    unfold weights
    rw [← Finset.sum_div]
    exact div_self (htpos y hy).ne'
  let B (a : ↥T → ℝ) := ∑ i, a i • i.val
  have hBc : Continuous B := continuous_finsetSum _ (fun i _ =>
    (continuous_apply i).smul continuous_const)
  have hBm : MapsTo B (stdSimplex ℝ ↥T) K := by
    intro a ha
    exact hv.sum_mem (fun i _ => ha.1 i) ha.2 (fun i _ => hTK i.property)
  obtain ⟨a, ha, he⟩ := hB ↥T (weights ∘ f ∘ B)
    (hwcont.comp (hf.comp hBc.continuousOn hBm) (hm.comp hBm))
    (hwmap.comp (hm.comp hBm))
  have happ (i : ↥T) (h : a i ≠ 0) : i.val ∈ ball (f (B a)) ε := by
    rw [mem_ball, dist_comm]
    by_contra! hle
    have hz : w i (f (B a)) = 0 := max_eq_left (sub_nonpos.mpr hle)
    have heq : w i (f (B a)) / total (f (B a)) = a i := congrFun he i
    exact h (heq.symm.trans (by rw [hz, zero_div]))
  have hs : ∑ᶠ i, a i = 1 := by rw [finsum_eq_sum_of_fintype]; exact ha.2
  have hclose := (convex_ball (f (B a)) ε).finsum_mem ha.1 hs happ
  rw [finsum_eq_sum_of_fintype] at hclose
  exact (not_lt_of_ge (hmin (hBm ha))) (mem_ball.mp hclose)

end Penrose.FixedPoint

namespace Penrose.FixedPoint

/-- Count pairs of nonempty sets of points and colors for which the colors
of the selected minima permute the color set. Summing over colors gives an
odd count. If every such pair admitted a point strictly above all selected
minima, then summing over points would give an even count. -/
theorem finiteDominance (T I : Type) [Fintype T] [Nonempty T] [DecidableEq T]
    [Fintype I] [Nonempty I] [DecidableEq I] (a : I → T → ℝ) (c : T → I) :
    ∃ (C : Finset I) (m : I → T), C.Nonempty ∧ C.image (fun i => c (m i)) = C ∧
      (¬ ∃ z : T, ∀ i ∈ C, a i (m i) < a i z) ∧
      (∀ i ∈ C, ∀ j ∈ C, a i (m i) ≤ a i (m j)) := by
  classical
  choose m hmem hmin htog using fun i => stableMin (a i)
  let weight (Y : Finset T) (C : Finset I) : ZMod 2 :=
    if Y.Nonempty ∧ C.Nonempty ∧ C.image (fun i => c (m i Y)) = C then 1 else 0
  have row (Y : Finset T) :
      (∑ C : Finset I, weight Y C) = if Y.Nonempty then 1 else 0 := by
    by_cases hy : Y.Nonempty
    · simpa only [weight, hy, true_and, ↓reduceIte] using
        invariantParity (fun i => c (m i Y))
    · simp [weight, hy]
  by_contra absent
  have column (C : Finset I) : (∑ Y : Finset T, weight Y C) = 0 := by
    by_cases hc : C.Nonempty
    · have above (Y : Finset T) (hy : Y.Nonempty)
          (he : C.image (fun i => c (m i Y)) = C) :
          ∃ z : T, ∀ i ∈ C, a i (m i Y) < a i z := by
        by_contra hn
        exact absent ⟨C, fun i => m i Y, hc, he, hn,
          fun i _ j _ => hmin i Y _ (hmem j Y hy)⟩
      simpa only [weight, hc, true_and] using noDominantSum a m hmem htog c C hc above
    · simp [weight, hc]
  have htotal : (∑ Y : Finset T, ∑ C : Finset I, weight Y C) = 1 := by
    simp_rw [row]
    exact nonemptyParity (T := T)
  rw [Finset.sum_comm] at htotal
  simp_rw [column] at htotal
  simp at htotal

/-- Every continuous self-map of a nonempty compact convex subset of a real
normed space has a fixed point. Completeness of the ambient space is unnecessary. -/
theorem schauder {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {K : Set E}
    (hne : K.Nonempty) (hc : IsCompact K) (hv : Convex ℝ K)
    (f : E → E) (hf : ContinuousOn f K) (hm : Set.MapsTo f K K) :
    ∃ x ∈ K, f x = x :=
  schauderOfSimplex (fun I _ _ g hg hmap =>
    simplexOfCluster I g hg hmap
      (clusterApprox I g hg hmap (gridCluster finiteDominance I g hmap))) hne hc hv f hf hm

end Penrose.FixedPoint

namespace Penrose.FixedPoint

open Filter
open scoped Topology NNReal

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- A common monotonicity constant bounds the distance to a solution by the
residual at an arbitrary comparison height. -/
theorem heightResidualBound (A : H → H) {m : ℝ} (hm : 0 < m)
    (hmono : ∀ x y, m * ‖x - y‖ ^ 2 ≤ inner ℝ (A x - A y) (x - y))
    (x y : H) : ‖x - y‖ ≤ ‖A x - A y‖ / m := by
  by_cases he : x = y
  · simp [he]
  have hd := norm_pos_iff.mpr (sub_ne_zero.mpr he)
  rw [le_div_iff₀ hm, mul_comm]
  apply le_of_mul_le_mul_right _ hd
  rw [mul_assoc, ← pow_two]
  exact (hmono x y).trans (real_inner_le_norm _ _)

omit [InnerProductSpace ℝ H] in
/-- Geometric decay of successive increments gives a fixed point in the
complete space of heights. -/
private theorem heightIteration [CompleteSpace H] (T : H → H) {r : ℝ}
    (hr : 0 ≤ r) (hlt : r < 1)
    (hT : ∀ x y, dist (T x) (T y) ≤ r * dist x y) : ∃ x, T x = x := by
  let u : ℕ → H := fun n => T^[n] 0
  have hstep (n : ℕ) : u (n + 1) = T (u n) := Function.iterate_succ_apply' T n 0
  have hgeom (n : ℕ) : dist (u n) (u (n + 1)) ≤ dist (u 0) (u 1) * r ^ n := by
    induction n with
    | zero => simp
    | succ n ih =>
      calc
        dist (u (n + 1)) (u (n + 1 + 1)) = dist (T (u n)) (T (u (n + 1))) := by
          rw [hstep (n + 1), hstep n]
        _ ≤ r * dist (u n) (u (n + 1)) := hT _ _
        _ ≤ r * (dist (u 0) (u 1) * r ^ n) := mul_le_mul_of_nonneg_left ih hr
        _ = dist (u 0) (u 1) * r ^ (n + 1) := by rw [pow_succ]; ring
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric r _ hlt hgeom)
  have hLip : LipschitzWith (⟨r, hr⟩ : ℝ≥0) T := lipschitzWith_iff_dist_le_mul.mpr hT
  have hnext : Tendsto (fun n => T (u n)) atTop (𝓝 x) := by
    simpa only [Function.comp_def, hstep] using hx.comp (tendsto_add_atTop_nat 1)
  exact ⟨x, tendsto_nhds_unique ((hLip.continuous.tendsto x).comp hx) hnext⟩

/-- Solvability of the Riesz-represented height equation. The frozen operator
may be nonlinear. The relaxation step m/(m²+L²) also works in a zero space. -/
theorem heightSolve [CompleteSpace H] (A : H → H) {m L : ℝ} (hm : 0 < m) (hL : 0 < L)
    (hmono : ∀ x y, m * ‖x - y‖ ^ 2 ≤ inner ℝ (A x - A y) (x - y))
    (hlip : ∀ x y, ‖A x - A y‖ ≤ L * ‖x - y‖)
    (rhs : H) : ∃! x, A x = rhs := by
  let a := m / (m ^ 2 + L ^ 2)
  have ha : 0 < a := by unfold a; positivity
  have hbalance : a * (m ^ 2 + L ^ 2) = m := div_mul_cancel₀ m (by positivity)
  have hscale : a * m ≤ 1 := by
    unfold a
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
    nlinarith only [sq_nonneg L]
  have hcoef : a * L ^ 2 ≤ m := by
    rw [mul_add] at hbalance
    linarith only [hbalance, mul_nonneg ha.le (sq_nonneg m)]
  let r := 1 - a * m / 2
  have hr : 0 ≤ r := by unfold r; linarith only [hscale]
  have hlt : r < 1 := sub_lt_self _ (by positivity)
  let T : H → H := fun x => x - a • (A x - rhs)
  have hT (x y : H) : dist (T x) (T y) ≤ r * dist x y := by
    rw [dist_eq_norm, dist_eq_norm]
    apply (sq_le_sq₀ (norm_nonneg _) (mul_nonneg hr (norm_nonneg _))).mp
    have he : T x - T y = (x - y) - a • (A x - A y) := by
      unfold T
      rw [sub_sub_sub_comm, ← smul_sub, sub_sub_sub_cancel_right]
    rw [he, norm_sub_sq_real, real_inner_smul_right, real_inner_comm,
      norm_smul, Real.norm_eq_abs, abs_of_pos ha]
    have hbound := pow_le_pow_left₀ (norm_nonneg _) (hlip x y) 2
    have h₁ := mul_le_mul_of_nonneg_left (hmono x y) ha.le
    have h₂ := mul_le_mul_of_nonneg_left hbound (sq_nonneg a)
    have h₃ := mul_le_mul_of_nonneg_right hcoef (mul_nonneg ha.le (sq_nonneg ‖x - y‖))
    unfold r
    nlinarith only [h₁, h₂, h₃, sq_nonneg (a * m * ‖x - y‖)]
  obtain ⟨x, hx⟩ := heightIteration T hr hlt hT
  have heq : A x = rhs := sub_eq_zero.mp
    ((smul_eq_zero.mp (sub_eq_self.mp (show x - a • (A x - rhs) = x from hx))).resolve_left ha.ne')
  refine ⟨x, heq, fun y hy => ?_⟩
  have hres := heightResidualBound A hm hmono y x
  rw [hy, heq, sub_self, norm_zero, zero_div] at hres
  exact sub_eq_zero.mp (norm_eq_zero.mp (le_antisymm hres (norm_nonneg _)))

/-- A common lower monotonicity bound suffices for convergence of the
solutions. Operator convergence is needed only at the limiting solution. -/
theorem heightSolve_tendsto {ι : Type*} {l : Filter ι}
    (A : ι → H → H) (B : H → H) {m : ℝ} (hm : 0 < m)
    (hmono : ∀ i x y, m * ‖x - y‖ ^ 2 ≤ inner ℝ (A i x - A i y) (x - y))
    {rhs x : ι → H} {b y : H}
    (hx : ∀ i, A i (x i) = rhs i) (hy : B y = b)
    (hA : Tendsto (fun i => A i y) l (𝓝 (B y))) (hf : Tendsto rhs l (𝓝 b)) :
    Tendsto x l (𝓝 y) := by
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  have hlim : Tendsto (fun i => ‖rhs i - A i y‖ / m) l (𝓝 0) := by
    simpa only [hy, sub_self, norm_zero, zero_div] using (hf.sub hA).norm.div_const m
  refine squeeze_zero (fun _ => norm_nonneg _) (fun i => ?_) hlim
  simpa only [hx i] using heightResidualBound (A i) hm (hmono i) (x i) y

end Penrose.FixedPoint

namespace Penrose.FixedPoint

variable {H F : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H] [CompleteSpace H]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The principal part can map a real Banach space to its dual. Conjugating
the compact drift by the inverse principal part brings the equation back
to the original space, where the Fredholm alternative applies. -/
theorem scalarSolve (B : H ≃L[ℝ] F) (K : H →L[ℝ] F) (hK : IsCompactOperator K)
    {ell Γ : ℝ} (hell : 0 < ell) (hΓ : 0 ≤ Γ)
    (hres : ∀ z : H, ell * ‖z‖ ≤ ‖B z + K z‖ +
      Γ * ‖B z + K z‖ ^ (1 / 5 : ℝ) * ‖z‖ ^ (4 / 5 : ℝ)) :
    (∀ rhs : F, ∃! z : H, B z + K z = rhs) ∧
      ∀ (rhs : F) (z : H), B z + K z = rhs →
        ‖z‖ ≤ ((ell + 1 + Γ) / ell) ^ 5 * ‖rhs‖ := by
  have bound (z : H) : ‖z‖ ≤ ((ell + 1 + Γ) / ell) ^ 5 * ‖B z + K z‖ :=
    Penrose.normalizedInverse (norm_nonneg z) (norm_nonneg _) hell hΓ (hres z)
  have kernel (z : H) (hz : B z + K z = 0) : z = 0 := by
    have h := bound z
    rw [hz, norm_zero, mul_zero] at h
    exact norm_eq_zero.mp (le_antisymm h (norm_nonneg z))
  let T : H →L[ℝ] H := -(B.symm.toContinuousLinearMap.comp K)
  have compact : IsCompactOperator T := (hK.clm_comp B.symm.toContinuousLinearMap).neg
  have factor (z : H) : (1 - T) z = B.symm (B z + K z) := by
    simp [T, sub_eq_add_neg]
  refine ⟨?_, fun rhs z hz => hz ▸ bound z⟩
  rcases compact.hasEigenvalue_or_mem_resolventSet (one_ne_zero : (1 : ℝ) ≠ 0) with he | hr
  · obtain ⟨z, hz⟩ := he.exists_hasEigenvector
    have hfix : T z = z := by simpa using hz.apply_eq_smul
    have hzero : B z + K z = 0 := by
      apply B.symm.injective
      rw [← factor, map_zero]
      simp only [sub_apply, one_apply_eq_self, hfix, sub_self]
    exact (hz.2 (kernel z hzero)).elim
  · rw [spectrum.mem_resolventSet_iff, map_one, ContinuousLinearMap.isUnit_iff_bijective] at hr
    intro rhs
    obtain ⟨z, hz⟩ := hr.surjective (B.symm rhs)
    refine ⟨z, B.symm.injective ((factor z).symm.trans hz), ?_⟩
    intro w hw
    exact hr.injective ((factor w).trans ((congrArg B.symm hw).trans hz.symm))

end Penrose.FixedPoint

namespace Penrose.FixedPoint

/-- A common residual bound gives continuous dependence of the solution.
At a base point x, the only operator limit needed is its action on u x. -/
theorem scalarContinuous {S F X : Type*} [NormedAddCommGroup S] [NormedSpace ℝ S]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace X]
    (A : X → S →L[ℝ] F) (b : X → F) (u : X → S) (hsolve : ∀ x, A x (u x) = b x)
    (hA : ∀ z, Continuous (fun x => A x z)) (hb : Continuous b)
    {C : ℝ} (hbound : ∀ x z, ‖z‖ ≤ C * ‖A x z‖) : Continuous u := by
  apply continuous_iff_continuousAt.mpr
  intro x
  have upper (y : X) : ‖u y - u x‖ ≤ C * ‖b y - A y (u x)‖ := by
    simpa only [map_sub, hsolve y] using hbound y (u y - u x)
  have hres : Continuous (fun y => C * ‖b y - A y (u x)‖) :=
    continuous_const.mul (hb.sub (hA (u x))).norm
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  apply squeeze_zero (fun _ => norm_nonneg _) upper
  simpa only [hsolve x, sub_self, norm_zero, mul_zero] using hres.tendsto x

end Penrose.FixedPoint

namespace Penrose.FixedPoint

variable {S : Type*} [NormedAddCommGroup S] [InnerProductSpace ℝ S]

private theorem coerciveMono (B : S →L[ℝ] S) {ell : ℝ}
    (hb : ∀ z, ell * ‖z‖ ^ 2 ≤ inner ℝ (B z) z) (x y : S) :
    ell * ‖x - y‖ ^ 2 ≤ inner ℝ (B x - B y) (x - y) := by
  simpa only [map_sub] using hb (x - y)

/-- The weak coercivity inequality yields a continuous linear inverse for
the principal scalar operator, including on the zero space. -/
theorem coerciveEquiv [CompleteSpace S] (B : S →L[ℝ] S) {ell : ℝ} (he : 0 < ell)
    (hb : ∀ z, ell * ‖z‖ ^ 2 ≤ inner ℝ (B z) z) :
    ∃ L : S ≃L[ℝ] S, ∀ z, L z = B z := by
  have lip (x y : S) : ‖B x - B y‖ ≤ (‖B‖ + 1) * ‖x - y‖ := by
    rw [← map_sub]
    exact (B.le_opNorm (x - y)).trans
      (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) (norm_nonneg _))
  have bij : Function.Bijective B :=
    (Function.bijective_iff_existsUnique B).mpr (heightSolve B he (by positivity) (coerciveMono B hb) lip)
  exact ⟨ContinuousLinearEquiv.ofBijective B (LinearMap.ker_eq_bot.mpr bij.1)
    (LinearMap.range_eq_top.mpr bij.2), fun _ => rfl⟩

/-- Split off the drift before applying the scalar interpolation estimate. -/
theorem coerciveResidual (B K : S →L[ℝ] S) {ell : ℝ} (he : 0 < ell)
    (hb : ∀ z, ell * ‖z‖ ^ 2 ≤ inner ℝ (B z) z) (z : S) :
    ell * ‖z‖ ≤ ‖B z + K z‖ + ‖K z‖ := by
  have hz := heightResidualBound B he (coerciveMono B hb) z 0
  rw [map_zero, sub_zero, sub_zero, le_div_iff₀ he, mul_comm] at hz
  exact hz.trans (by simpa only [add_sub_cancel_right] using norm_sub_le (B z + K z) (K z))

end Penrose.FixedPoint

namespace Penrose.FixedPoint

open scoped Topology

/-- The frozen height solution depends continuously on its coefficient
parameter and its forcing. In particular it maps a compact set of such
pairs into a compact set of heights. -/
theorem heightSelection {E H : Type*} [NormedAddCommGroup E]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    (A : E → H → H) {m L : ℝ} (hm : 0 < m) (hL : 0 < L)
    (hmono : ∀ e x y, m * ‖x - y‖ ^ 2 ≤ inner ℝ (A e x - A e y) (x - y))
    (hlip : ∀ e x y, ‖A e x - A e y‖ ≤ L * ‖x - y‖)
    (hcont : ∀ y, Continuous fun e => A e y) :
    ∃ S : E × H → H, Continuous S ∧ ∀ z : E × H, A z.1 (S z) = z.2 := by
  have hsol (z : E × H) : ∃ x, A z.1 x = z.2 :=
    (heightSolve (A z.1) hm hL (hmono z.1) (hlip z.1) z.2).exists
  obtain ⟨S, hS⟩ := Classical.axiomOfChoice hsol
  refine ⟨S, continuous_iff_continuousAt.mpr ?_, hS⟩
  intro z
  exact heightSolve_tendsto (l := 𝓝 z) (fun w : E × H => A w.1) (A z.1) hm
    (fun w => hmono w.1) hS (hS z)
    (((hcont (S z)).comp continuous_fst).tendsto z) (continuous_snd.tendsto z)

end Penrose.FixedPoint

namespace Penrose.FixedPoint

/-- A continuous map with totally bounded range fixes a point in the closed
convex hull of its range. Completeness makes that hull compact. -/
theorem schauderCompactRange {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] (f : E → E) (hf : Continuous f)
    (ht : TotallyBounded (Set.range f)) : ∃ x, f x = x := by
  let K := closure (convexHull ℝ (Set.range f))
  have hsub : Set.range f ⊆ K := (subset_convexHull ℝ _).trans subset_closure
  have hcomp : IsCompact K :=
    isCompact_iff_totallyBounded_isComplete.mpr
      ⟨ht.convexHull.closure, isClosed_closure.isComplete⟩
  have hconv : Convex ℝ K := (convex_convexHull ℝ _).closure
  have hmap : Set.MapsTo f K K := fun x _ => hsub (Set.mem_range_self x)
  obtain ⟨x, _, hx⟩ := schauder ((Set.range_nonempty f).mono hsub) hcomp hconv
    f hf.continuousOn hmap
  exact ⟨x, hx⟩

/-- Uniformly bounded outputs in the stronger space have totally bounded
range after applying a compact linear operator. -/
theorem compactOperatorRange {X E S : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup S] [NormedSpace ℝ S] (e : S →L[ℝ] E)
    (he : IsCompactOperator e) (u : X → S) {R : ℝ} (hu : ∀ x, ‖u x‖ ≤ R) :
    TotallyBounded (Set.range (fun x => e (u x))) := by
  obtain ⟨K, hK, hsub⟩ := IsCompactOperator.image_closedBall_subset_compact
    (f := e.toLinearMap) he R
  apply hK.totallyBounded.subset
  rintro _ ⟨x, rfl⟩
  exact hsub ⟨u x, by simpa only [Metric.mem_closedBall, dist_zero_right] using hu x, rfl⟩

end Penrose.FixedPoint

namespace Penrose.FixedPoint

/-- Optimize the clipping scale before interpolating the drift norm.
Here M bounds the reaction-weighted L¹ mass and X is the energy norm.
When the energy-residual product is zero, every positive scale is available. -/
theorem clippedDrift {X e B M A D : ℝ}
    (hX : 0 ≤ X) (he : 0 ≤ e) (hB : 0 ≤ B) (hM : 0 ≤ M)
    (hA : 0 ≤ A) (hD : 0 ≤ D)
    (hclip : ∀ δ : ℝ, 0 < δ → M ≤ A * δ + e * X / δ)
    (hinterp : B ≤ D * M ^ (2/5 : ℝ) * X ^ (3/5 : ℝ)) :
    B ≤ D * (A + 1) ^ (2/5 : ℝ) * e ^ (1/5 : ℝ) * X ^ (4/5 : ℝ) := by
  rcases hB.eq_or_lt with hzero | _
  · rw [← hzero]
    positivity
  have hprod := mul_nonneg he hX
  have hmass : M ≤ (A + 1) * Real.sqrt (e * X) := by
    rcases hprod.eq_or_lt with hzero | hpos
    · rw [← hzero, Real.sqrt_zero, mul_zero]
      refine le_of_forall_pos_le_add fun ε hε => ?_
      have hd : 0 < ε / (A + 1) := by positivity
      have h := hclip _ hd
      rw [← hzero, zero_div, add_zero] at h
      calc
        M ≤ A * (ε / (A + 1)) := h
        _ ≤ (A + 1) * (ε / (A + 1)) :=
          mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) hd.le
        _ = 0 + ε := by rw [zero_add, mul_div_cancel₀ _ (by positivity : A + 1 ≠ 0)]
    · have hs := Real.sqrt_pos.mpr hpos
      have hsquare : e * X / Real.sqrt (e * X) = Real.sqrt (e * X) :=
        div_eq_of_eq_mul hs.ne' (by rw [← sq, Real.sq_sqrt hprod])
      simpa only [hsquare, add_mul, one_mul] using hclip _ hs
  have hexp : Real.sqrt (e * X) ^ (2/5 : ℝ) = e ^ (1/5 : ℝ) * X ^ (1/5 : ℝ) := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_mul hprod,
      show (1/2 : ℝ) * (2/5) = 1/5 by norm_num, Real.mul_rpow he hX]
  have hxpow : X ^ (1/5 : ℝ) * X ^ (3/5 : ℝ) = X ^ (4/5 : ℝ) := by
    rw [← Real.rpow_add_of_nonneg hX (by norm_num : (0 : ℝ) ≤ 1/5)
      (by norm_num : (0 : ℝ) ≤ 3/5)]
    norm_num
  calc
    B ≤ D * M ^ (2/5 : ℝ) * X ^ (3/5 : ℝ) := hinterp
    _ ≤ D * ((A + 1) * Real.sqrt (e * X)) ^ (2/5 : ℝ) * X ^ (3/5 : ℝ) :=
      mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hM hmass (by norm_num)) hD)
        (Real.rpow_nonneg hX _)
    _ = D * (A + 1) ^ (2/5 : ℝ) * e ^ (1/5 : ℝ) * X ^ (4/5 : ℝ) := by
      rw [Real.mul_rpow (by positivity : 0 ≤ A + 1) (Real.sqrt_nonneg _), hexp, ← hxpow]
      ring

end Penrose.FixedPoint

namespace Penrose.FixedPoint

open Set Metric ContinuousLinearMap

/-- A compact observation of the height space gives a compact forcing map
after Riesz representation. Approximate the observation uniformly on the
unit ball by orthogonal projection onto the span of a finite net. -/
theorem compactAdjoint {H G : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G]
    (A : H →L[ℝ] G) (hc : IsCompactOperator A) : IsCompactOperator A.adjoint := by
  have hclosed : IsClosed {B : G →L[ℝ] H | IsCompactOperator B} :=
    isClosed_setOfPred_isCompactOperator
  apply hclosed.closure_subset
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨K, hK, hAK⟩ := IsCompactOperator.image_closedBall_subset_compact
    (f := A.toLinearMap) hc 1
  obtain ⟨s, _, hs, hcover⟩ := hK.finite_cover_balls (half_pos hε)
  let V := Submodule.span ℝ s
  let : FiniteDimensional ℝ V := FiniteDimensional.span_of_finite ℝ hs
  let : CompleteSpace V := FiniteDimensional.complete ℝ V
  let : LocallyCompactSpace V := LocallyCompactSpace.of_finiteDimensional_of_complete ℝ V
  let B := V.orthogonalProjectionOnto.comp A
  let P := V.subtypeL.comp B
  refine ⟨P.adjoint, ?_, ?_⟩
  · change IsCompactOperator (adjoint (V.subtypeL.comp B))
    rw [adjoint_comp]
    exact (isCompactOperator_of_locallyCompactSpace_dom V.subtypeL.adjoint).clm_comp B.adjoint
  · rw [adjoint.isometry.dist_eq, dist_eq_norm]
    refine lt_of_le_of_lt (opNorm_le_of_unit_norm (half_pos hε).le ?_) (half_lt_self hε)
    intro x hx
    have hxK : A x ∈ K := hAK ⟨x, by rw [mem_closedBall, dist_zero_right, hx], rfl⟩
    obtain ⟨z, hz, hdist⟩ := mem_iUnion₂.mp (hcover hxK)
    have hv : z ∈ V := Submodule.subset_span hz
    change ‖A x - V.starProjection (A x)‖ ≤ ε / 2
    rw [Submodule.starProjection_minimal]
    have hbelow : BddBelow (range (fun w : V => ‖A x - (w : G)‖)) := by
      refine ⟨0, ?_⟩
      rintro _ ⟨w, rfl⟩
      exact norm_nonneg _
    refine (ciInf_le hbelow ⟨z, hv⟩).trans ?_
    rw [mem_ball, dist_eq_norm] at hdist
    exact hdist.le

end Penrose.FixedPoint

namespace Penrose.FixedPoint

open Filter Metric Set
open scoped Topology

/-- Transfer a finite net from a uniformly close approximation to the full
forcing. No topology is needed on the space of trial fields. -/
theorem totallyBoundedOfApproximations {X H : Type*} [NormedAddCommGroup H]
    (R : X → H)
    (happrox : ∀ ε : ℝ, 0 < ε → ∃ f : X → H, TotallyBounded (Set.range f) ∧
      ∀ x, ‖R x - f x‖ < ε) :
    TotallyBounded (Set.range R) := by
  apply Metric.totallyBounded_iff.mpr
  intro ε hε
  obtain ⟨f, hf, hclose⟩ := happrox (ε / 2) (half_pos hε)
  obtain ⟨t, ht, hnet⟩ := Metric.totallyBounded_iff.mp hf (ε / 2) (half_pos hε)
  refine ⟨t, ht, Set.range_subset_iff.mpr ?_⟩
  intro x
  obtain ⟨y, hy, hfy⟩ := Set.mem_iUnion₂.mp (hnet (Set.mem_range_self x))
  refine Set.mem_iUnion₂.mpr ⟨y, hy, Metric.mem_ball.mpr ?_⟩
  have hRf : dist (R x) (f x) < ε / 2 := by
    rw [dist_eq_norm]
    exact hclose x
  exact (dist_triangle (R x) (f x) y).trans_lt
    ((add_lt_add hRf (Metric.mem_ball.mp hfy)).trans_eq (add_halves ε))

/-- The cutoff operators and their domain spaces may depend on the radius.
At each radius only the input norm has to be bounded uniformly over trials.
The error bound tends to zero independently of the trial. -/
theorem totallyBoundedOfCompactTruncations {X H : Type*}
    [NormedAddCommGroup H] [NormedSpace ℝ H]
    {E : ℕ → Type*} [∀ n, NormedAddCommGroup (E n)] [∀ n, NormedSpace ℝ (E n)]
    (R : X → H) (A : ∀ n, E n →L[ℝ] H) (u : ∀ n, X → E n)
    (hA : ∀ n, IsCompactOperator (A n))
    (hu : ∀ n, ∃ B : ℝ, ∀ x, ‖u n x‖ ≤ B)
    (err : ℕ → ℝ) (hlim : Tendsto err atTop (𝓝 0))
    (herr : ∀ n x, ‖R x - A n (u n x)‖ ≤ err n) :
    TotallyBounded (Set.range R) := by
  apply totallyBoundedOfApproximations R
  intro ε hε
  obtain ⟨n, hn⟩ := (hlim.eventually_lt_const hε).exists
  obtain ⟨B, hB⟩ := hu n
  have hop : IsCompactOperator (A n).toLinearMap := hA n
  obtain ⟨K, hK, hsub⟩ := hop.image_closedBall_subset_compact B
  refine ⟨fun x => A n (u n x), ?_, fun x => (herr n x).trans_lt hn⟩
  apply TotallyBounded.subset _ hK.totallyBounded
  apply Set.range_subset_iff.mpr
  intro x
  apply hsub
  refine ⟨u n x, Metric.mem_closedBall.mpr ?_, rfl⟩
  rw [dist_zero_right]
  exact hB x

/-- In a complete target the previous truncation estimates give a compact
closure, as required for the graph solve. -/
theorem compactClosureOfCompactTruncations {X H : Type*}
    [NormedAddCommGroup H] [NormedSpace ℝ H] [CompleteSpace H]
    {E : ℕ → Type*} [∀ n, NormedAddCommGroup (E n)] [∀ n, NormedSpace ℝ (E n)]
    (R : X → H) (A : ∀ n, E n →L[ℝ] H) (u : ∀ n, X → E n)
    (hA : ∀ n, IsCompactOperator (A n))
    (hu : ∀ n, ∃ B : ℝ, ∀ x, ‖u n x‖ ≤ B)
    (err : ℕ → ℝ) (hlim : Tendsto err atTop (𝓝 0))
    (herr : ∀ n x, ‖R x - A n (u n x)‖ ≤ err n) :
    IsCompact (closure (Set.range R)) :=
  isCompact_iff_totallyBounded_isComplete.mpr
    ⟨(totallyBoundedOfCompactTruncations R A u hA hu err hlim herr).closure,
      isClosed_closure.isComplete⟩

end Penrose.FixedPoint

namespace Penrose.FixedPoint

open Filter
open scoped Topology

/-- A uniform bound on all partial sums forces a small annulus in every
sufficiently long block. The position of that annulus may depend on x. -/
private theorem smallAnnulusInBlock {X : Type*} (b : X → ℕ → ℝ) {B : ℝ}
    (hb : ∀ x n, 0 ≤ b x n)
    (hsum : ∀ x N, (∑ i ∈ Finset.range N, b x i) ≤ B)
    {δ : ℝ} (hδ : 0 < δ) {k : ℕ} (hk : B < (k : ℝ) * δ ^ 3)
    (m : ℕ) (x : X) :
    ∃ j < k, b x (m + j) ^ (1 / 3 : ℝ) < δ := by
  by_contra! h
  have hlower (j : ℕ) (hj : j ∈ Finset.range k) : δ ^ 3 ≤ b x (m + j) := by
    have hcube := pow_le_pow_left₀ hδ.le (h j (Finset.mem_range.mp hj)) 3
    rw [← Real.rpow_mul_natCast (hb x (m + j))] at hcube
    norm_num at hcube
    exact hcube
  have hblock : (k : ℝ) * δ ^ 3 ≤ ∑ j ∈ Finset.range k, b x (m + j) := by
    simpa only [Finset.sum_const, Finset.card_range, nsmul_eq_mul] using
      Finset.sum_le_sum hlower
  have hprefix : 0 ≤ ∑ j ∈ Finset.range m, b x j :=
    Finset.sum_nonneg fun j _ => hb x j
  have htotal := hsum x (m + k)
  rw [Finset.sum_range_add] at htotal
  exact hk.not_ge (hblock.trans ((le_add_of_nonneg_left hprefix).trans htotal))

/-- Caccioppoli on a sequence of dyadic annuli gives a single tail cutoff
valid for every member of a family. The energy tail is decreasing and the
L⁶ masses of the disjoint annuli have uniformly bounded partial sums. -/
theorem uniformDyadicTail {X : Type*} (a b : X → ℕ → ℝ) (t : ℕ → ℝ)
    {B C : ℝ} (hC : 0 < C) (ha : ∀ x, Antitone (a x))
    (hb : ∀ x n, 0 ≤ b x n)
    (hsum : ∀ x N, (∑ i ∈ Finset.range N, b x i) ≤ B)
    (ht : Tendsto t atTop (𝓝 0))
    (hest : ∀ x n, a x (n + 1) ≤ C * (b x n ^ (1 / 3 : ℝ) + t n)) :
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ x, a x N < ε := by
  intro ε hε
  let δ := ε / (2 * C)
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨m, hm⟩ := eventually_atTop.mp (ht.eventually (gt_mem_nhds hδ))
  obtain ⟨k, hk⟩ := exists_nat_gt (B / δ ^ 3)
  have hbound := (div_lt_iff₀ (pow_pos hδ 3)).mp hk
  refine ⟨m + k, fun x => ?_⟩
  obtain ⟨j, hj, hjb⟩ := smallAnnulusInBlock b hb hsum hδ hbound m x
  have hindex : m + j + 1 ≤ m + k := by
    rw [Nat.add_assoc]
    exact Nat.add_le_add_left hj m
  calc
    a x (m + k) ≤ a x (m + j + 1) := ha x hindex
    _ ≤ C * (b x (m + j) ^ (1 / 3 : ℝ) + t (m + j)) := hest x (m + j)
    _ < C * (δ + δ) := mul_lt_mul_of_pos_left
      (add_lt_add hjb (hm (m + j) (Nat.le_add_right m j))) hC
    _ = ε := by unfold δ; field_simp; ring

end Penrose.FixedPoint

namespace Penrose.FixedPoint

open MeasureTheory Filter
open scoped RealInnerProductSpace

/-- The mixed gradient-cutoff term is absorbed pointwise before integration,
so integrability of an additional product is unnecessary. -/
private theorem annulusYoung {a b r ell Λ : ℝ} (hell : 0 < ell)
    (h : ell * a ^ 2 ≤ r + 2 * Λ * |a| * |b|) :
    ell ^ 2 * a ^ 2 ≤ (2 * ell) * r + (4 * Λ ^ 2) * b ^ 2 := by
  have hs := sq_nonneg (ell * |a| - 2 * Λ * |b|)
  simp only [sub_sq, mul_pow, sq_abs] at hs
  have hp := mul_le_mul_of_nonneg_left h hell.le
  nlinarith only [hs, hp]

/-- Exterior Caccioppoli estimate. The cutoff derivative contributes Z,
and F bounds the weak equation tested against the cutoff square times v. -/
theorem annulusEnergy {M : Type*} [MeasurableSpace M] (μ : Measure M)
    (a b r : M → ℝ) {ell Λ F Z : ℝ} (hell : 0 < ell)
    (ha : Integrable (fun x => a x ^ 2) μ) (hb : Integrable (fun x => b x ^ 2) μ)
    (hr : Integrable r μ)
    (h : ∀ᵐ x ∂μ, ell * a x ^ 2 ≤ r x + 2 * Λ * |a x| * |b x|)
    (hflux : (∫ x, r x ∂μ) ≤ F) (hcut : (∫ x, b x ^ 2 ∂μ) ≤ Z) :
    (∫ x, a x ^ 2 ∂μ) ≤ 2 * F / ell + 4 * Λ ^ 2 / ell ^ 2 * Z := by
  have hp : (fun x => ell ^ 2 * a x ^ 2) ≤ᵐ[μ]
      (fun x => (2 * ell) * r x + (4 * Λ ^ 2) * b x ^ 2) := by
    filter_upwards [h] with x hx
    exact annulusYoung hell hx
  have hi := integral_mono_ae (ha.const_mul (ell ^ 2))
    ((hr.const_mul (2 * ell)).add (hb.const_mul (4 * Λ ^ 2))) hp
  simp only [Pi.add_apply] at hi
  simp only [integral_add (hr.const_mul (2 * ell)) (hb.const_mul (4 * Λ ^ 2)),
    integral_const_mul] at hi
  apply le_of_mul_le_mul_left _ (pow_pos hell 2)
  calc
    _ ≤ _ := hi
    _ ≤ 2 * ell * F + 4 * Λ ^ 2 * Z :=
      add_le_add (mul_le_mul_of_nonneg_left hflux (by positivity))
        (mul_le_mul_of_nonneg_left hcut (by positivity))
    _ = ell ^ 2 * (2 * F / ell + 4 * Λ ^ 2 / ell ^ 2 * Z) := by
      field_simp

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Ellipticity and the operator norm control the cutoff cross term, even
without symmetry of B or sign assumptions on the cutoff. -/
theorem cutoffEllipticPoint (B : E →L[ℝ] E) (dv dθ : E) (θ v : ℝ)
    {ell Λ : ℝ} (hcoercive : ell * ‖dv‖ ^ 2 ≤ ⟪B dv, dv⟫) (hB : ‖B‖ ≤ Λ) :
    ell * (θ * ‖dv‖) ^ 2 ≤
      ⟪B dv, θ ^ 2 • dv + (2 * θ * v) • dθ⟫ +
        2 * Λ * |θ * ‖dv‖| * |(|v| * ‖dθ‖)| := by
  have hnorm : ‖B dv‖ ≤ Λ * ‖dv‖ :=
    (B.le_opNorm dv).trans (mul_le_mul_of_nonneg_right hB (norm_nonneg _))
  have hcross : |(2 * θ * v) * ⟪B dv, dθ⟫| ≤ 2 * Λ * |θ * ‖dv‖| * |(|v| * ‖dθ‖)| := by
    rw [abs_mul]
    calc
      _ ≤ |2 * θ * v| * (Λ * ‖dv‖ * ‖dθ‖) :=
        mul_le_mul_of_nonneg_left
          ((abs_real_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_right hnorm (norm_nonneg _)))
          (abs_nonneg _)
      _ = _ := by
        simp only [abs_mul, abs_abs, abs_of_nonneg (norm_nonneg _),
          abs_of_pos (by norm_num : (0 : ℝ) < 2)]
        ring
  rw [inner_add_right, real_inner_smul_right, real_inner_smul_right, mul_pow]
  linarith only [mul_le_mul_of_nonneg_left hcoercive (sq_nonneg θ), (abs_le.mp hcross).1]

/-- Directional derivative of the actual smooth test θ²v in the flux direction.
The two Riesz representatives are the gradients in this chart. -/
theorem cutoffSquareDerivative {v θ : E → ℝ} {x : E} (dv dθ flux : E)
    (hv : DifferentiableAt ℝ v x) (hθ : DifferentiableAt ℝ θ x)
    (hdv : ∀ w, fderiv ℝ v x w = ⟪w, dv⟫)
    (hdθ : ∀ w, fderiv ℝ θ x w = ⟪w, dθ⟫) :
    fderiv ℝ (fun y => θ y ^ 2 * v y) x flux =
      ⟪flux, θ x ^ 2 • dv + (2 * θ x * v x) • dθ⟫ := by
  rw [show (fun y => θ y ^ 2 * v y) = (θ * θ) * v by funext y; simp [sq]]
  have hθ₂ : DifferentiableAt ℝ (θ * θ) x := hθ.mul hθ
  rw [fderiv_mul hθ₂ hv, fderiv_mul hθ hθ]
  simp only [Pi.mul_apply, add_apply, smul_apply, smul_eq_mul, hdv, hdθ, inner_add_right, real_inner_smul_right]
  ring

/-- Integrated exterior estimate with the weak flux written directly as
the directional derivative of θ²v. All geometric bounds may hold a.e. -/
theorem annulusEnergyOfCutoff [MeasurableSpace E] (μ : Measure E) (v θ : E → ℝ)
    (dv dθ : E → E) (B : E → E →L[ℝ] E) {ell Λ F Z : ℝ} (hell : 0 < ell)
    (hv : ∀ᵐ x ∂μ, DifferentiableAt ℝ v x ∧ ∀ w, fderiv ℝ v x w = ⟪w, dv x⟫)
    (hθ : ∀ᵐ x ∂μ, DifferentiableAt ℝ θ x ∧ ∀ w, fderiv ℝ θ x w = ⟪w, dθ x⟫)
    (hcoercive : ∀ᵐ x ∂μ, ell * ‖dv x‖ ^ 2 ≤ ⟪B x (dv x), dv x⟫)
    (hB : ∀ᵐ x ∂μ, ‖B x‖ ≤ Λ)
    (ha : Integrable (fun x => (θ x * ‖dv x‖) ^ 2) μ)
    (hb : Integrable (fun x => (|v x| * ‖dθ x‖) ^ 2) μ)
    (hr : Integrable (fun x => fderiv ℝ (fun y => θ y ^ 2 * v y) x (B x (dv x))) μ)
    (hflux : (∫ x, fderiv ℝ (fun y => θ y ^ 2 * v y) x (B x (dv x)) ∂μ) ≤ F)
    (hcut : (∫ x, (|v x| * ‖dθ x‖) ^ 2 ∂μ) ≤ Z) :
    (∫ x, (θ x * ‖dv x‖) ^ 2 ∂μ) ≤ 2 * F / ell + 4 * Λ ^ 2 / ell ^ 2 * Z := by
  refine annulusEnergy μ (fun x => θ x * ‖dv x‖) (fun x => |v x| * ‖dθ x‖)
    _ hell ha hb hr ?_ hflux hcut
  filter_upwards [hv, hθ, hcoercive, hB] with x hx hy hc hnorm
  rw [cutoffSquareDerivative (dv x) (dθ x) _ hx.1 hy.1 hx.2 hy.2]
  exact cutoffEllipticPoint (B x) (dv x) (dθ x) (θ x) (v x) hc hnorm

end Penrose.FixedPoint

namespace Penrose.FixedPoint

open MeasureTheory Filter
open scoped ENNReal

variable {M : Type*} [MeasurableSpace M]

private theorem annulusSquareMemLp {μ : Measure M} {s : Set M} {z : M → ℝ}
    (hz : Measurable z) (h6 : IntegrableOn (fun x => |z x| ^ 6) s μ) :
    MemLp (fun x => |z x| ^ 2) (ENNReal.ofReal 3) (μ.restrict s) := by
  have hm : Measurable (fun x => |z x| ^ 2) := by
    simpa only [Real.norm_eq_abs] using hz.norm.pow_const (2 : ℕ)
  refine (integrable_norm_rpow_iff hm.aestronglyMeasurable (by norm_num)
    (by norm_num)).mp ?_
  have he (x : M) : ‖|z x| ^ 2‖ ^ (ENNReal.ofReal 3).toReal = |z x| ^ 6 := by
    rw [Real.norm_of_nonneg (sq_nonneg _), ENNReal.toReal_ofReal (by norm_num)]
    norm_cast
    ring
  simp_rw [he]
  exact h6

/-- The six-power mass controls the two-power integral with the precise
volume exponent used for a three-dimensional annulus. -/
theorem annulusHolder (μ : Measure M) (s : Set M) (z : M → ℝ)
    (hfin : μ s < ⊤) (hz : Measurable z)
    (h6 : IntegrableOn (fun x => |z x| ^ 6) s μ) :
    (∫ x in s, |z x| ^ 2 ∂μ) ≤ (μ.real s) ^ (2 / 3 : ℝ) *
      (∫ x in s, |z x| ^ 6 ∂μ) ^ (1 / 3 : ℝ) := by
  let _ : IsFiniteMeasure (μ.restrict s) := isFiniteMeasure_restrict.mpr hfin.ne
  have hpq : (3 / 2 : ℝ).HolderConjugate 3 := by
    rw [Real.holderConjugate_iff]
    norm_num
  have h := integral_mul_le_Lp_mul_Lq_of_nonneg (μ := μ.restrict s)
    (f := fun _ => (1 : ℝ)) (g := fun x => |z x| ^ 2) hpq
    (Eventually.of_forall fun _ => zero_le_one)
    (Eventually.of_forall fun _ => sq_nonneg _)
    (memLp_const 1) (annulusSquareMemLp hz h6)
  have he (x : M) : (|z x| ^ 2) ^ (3 : ℝ) = |z x| ^ 6 := by
    norm_cast
    ring
  simpa only [one_mul, Real.one_rpow, setIntegral_const, smul_eq_mul, mul_one, he,
    show (1 : ℝ) / (3 / 2) = 2 / 3 by norm_num] using h

/-- The radius cancels when the cutoff derivative decays as R⁻¹ and
annular volume grows at most cubically. -/
theorem annulusCutoffHolder (μ : Measure M) (s : Set M) (z dθ : M → ℝ)
    {R C V : ℝ} (hR : 0 < R) (hV : 0 ≤ V)
    (hs : MeasurableSet s) (hfin : μ s < ⊤) (hvol : μ.real s ≤ V * R ^ 3)
    (hz : Measurable z) (h6 : IntegrableOn (fun x => |z x| ^ 6) s μ)
    (hθ : Measurable dθ) (hgrad : ∀ x ∈ s, |dθ x| ≤ C / R) :
    IntegrableOn (fun x => |z x| ^ 2 * |dθ x| ^ 2) s μ ∧
      (∫ x in s, |z x| ^ 2 * |dθ x| ^ 2 ∂μ) ≤
        C ^ 2 * V ^ (2 / 3 : ℝ) * (∫ x in s, |z x| ^ 6 ∂μ) ^ (1 / 3 : ℝ) := by
  let _ : IsFiniteMeasure (μ.restrict s) := isFiniteMeasure_restrict.mpr hfin.ne
  have h2 := (annulusSquareMemLp hz h6).integrable (by norm_num)
  have hmajor := h2.mul_const ((C / R) ^ 2)
  have hle : (fun x => |z x| ^ 2 * |dθ x| ^ 2) ≤ᵐ[μ.restrict s]
      (fun x => |z x| ^ 2 * (C / R) ^ 2) := by
    filter_upwards [ae_restrict_mem hs] with x hx
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) (hgrad x hx) 2)
      (sq_nonneg _)
  have hint : IntegrableOn (fun x => |z x| ^ 2 * |dθ x| ^ 2) s μ := by
    have hm : Measurable (fun x => |z x| ^ 2 * |dθ x| ^ 2) := by
      change Measurable ((fun x => |z x| ^ 2) * fun x => |dθ x| ^ 2)
      simpa only [Real.norm_eq_abs] using
        (hz.norm.pow_const (2 : ℕ)).mul (hθ.norm.pow_const (2 : ℕ))
    refine hmajor.mono' hm.aestronglyMeasurable ?_
    filter_upwards [hle] with x hx
    rw [Real.norm_of_nonneg (mul_nonneg (sq_nonneg _) (sq_nonneg _))]
    exact hx
  refine ⟨hint, ?_⟩
  have hcancel : (μ.real s) ^ (2 / 3 : ℝ) * (C / R) ^ 2 ≤
      C ^ 2 * V ^ (2 / 3 : ℝ) := by
    have hr : (R ^ (3 : ℕ)) ^ (2 / 3 : ℝ) = R ^ 2 := by
      rw [← Real.rpow_natCast_mul hR.le]
      norm_num
    calc
      _ ≤ (V * R ^ 3) ^ (2 / 3 : ℝ) * (C / R) ^ 2 :=
        mul_le_mul_of_nonneg_right (Real.rpow_le_rpow measureReal_nonneg hvol
          (by norm_num)) (sq_nonneg _)
      _ = _ := by
        rw [Real.mul_rpow hV (pow_nonneg hR.le 3), hr]
        field_simp
  calc
    _ ≤ ∫ x in s, |z x| ^ 2 * (C / R) ^ 2 ∂μ := integral_mono_ae hint hmajor hle
    _ = (∫ x in s, |z x| ^ 2 ∂μ) * (C / R) ^ 2 := integral_mul_const _ _
    _ ≤ ((μ.real s) ^ (2 / 3 : ℝ) * (∫ x in s, |z x| ^ 6 ∂μ) ^ (1 / 3 : ℝ)) *
        (C / R) ^ 2 :=
      mul_le_mul_of_nonneg_right (annulusHolder μ s z hfin hz h6) (sq_nonneg _)
    _ ≤ _ := by
      rw [mul_right_comm]
      exact mul_le_mul_of_nonneg_right hcancel
        (Real.rpow_nonneg (integral_nonneg fun _ => by positivity) _)

end Penrose.FixedPoint

namespace Penrose.FixedPoint

open MeasureTheory

variable {M V H : Type*} [MeasurableSpace M]
  [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- Test an integral pairing by its own Riesz representative. The norm of
the representative is controlled by any integrable majorant of the squared
norm of the pointwise field. -/
theorem rieszFieldEnergy (μ : Measure M) (G : H → M → V) (x : H)
    (f : M → V) (B : M → ℝ) (hB : Integrable B μ)
    (hbound : ∀ᵐ t ∂μ, ‖f t‖ ^ 2 ≤ B t)
    (hG : Integrable (fun t => ‖G x t‖ ^ 2) μ)
    (henergy : (∫ t, ‖G x t‖ ^ 2 ∂μ) = ‖x‖ ^ 2)
    (hint : Integrable (fun t => inner ℝ (f t) (G x t)) μ)
    (hpair : inner ℝ x x = ∫ t, inner ℝ (f t) (G x t) ∂μ) :
    ‖x‖ ^ 2 ≤ ∫ t, B t ∂μ := by
  have hpoint : ∀ᵐ t ∂μ, 2 * inner ℝ (f t) (G x t) ≤ B t + ‖G x t‖ ^ 2 := by
    filter_upwards [hbound] with t ht
    nlinarith only [real_inner_le_norm (f t) (G x t), ht,
      sq_nonneg (‖f t‖ - ‖G x t‖)]
  have hle := integral_mono_ae (hint.const_mul 2) (hB.add hG) hpoint
  simp only [Pi.add_apply, integral_const_mul, integral_add hB hG, henergy, ← hpair,
    real_inner_self_eq_norm_sq] at hle
  linarith only [hle]

/-- The graph variable G can record both the height and its spatial
gradient. The fiberwise flux bounds pass to the Riesz operator with the
same constants. Only pairings and squared norms need to be integrable. -/
theorem graphOperatorBounds (μ : Measure M) (G : H → M → V)
    (W : M → V → V) (A : H → H) {m L : ℝ} (hL : 0 ≤ L)
    (hsub : ∀ x y, ∀ᵐ t ∂μ, G (x - y) t = G x t - G y t)
    (hG : ∀ x, Integrable (fun t => ‖G x t‖ ^ 2) μ)
    (henergy : ∀ x, (∫ t, ‖G x t‖ ^ 2 ∂μ) = ‖x‖ ^ 2)
    (hint : ∀ x z, Integrable (fun t => inner ℝ (W t (G x t)) (G z t)) μ)
    (hpair : ∀ x z, inner ℝ (A x) z = ∫ t, inner ℝ (W t (G x t)) (G z t) ∂μ)
    (hmono : ∀ᵐ t ∂μ, ∀ u v, m * ‖u - v‖ ^ 2 ≤ inner ℝ (W t u - W t v) (u - v))
    (hlip : ∀ᵐ t ∂μ, ∀ u v, ‖W t u - W t v‖ ≤ L * ‖u - v‖) :
    (∀ x y, m * ‖x - y‖ ^ 2 ≤ inner ℝ (A x - A y) (x - y)) ∧
    (∀ x y, ‖A x - A y‖ ≤ L * ‖x - y‖) := by
  let D (x y : H) (t : M) := W t (G x t) - W t (G y t)
  have hI (x y z : H) : Integrable (fun t => inner ℝ (D x y t) (G z t)) μ := by
    simpa only [D, inner_sub_left, Pi.sub_def] using (hint x z).sub (hint y z)
  have hA (x y z : H) : inner ℝ (A x - A y) z = ∫ t, inner ℝ (D x y t) (G z t) ∂μ := by
    simp only [D, inner_sub_left, integral_sub (hint x z) (hint y z), hpair]
  constructor
  · intro x y
    rw [hA, ← henergy, ← integral_const_mul]
    refine integral_mono_ae ((hG (x - y)).const_mul m) (hI x y (x - y)) ?_
    filter_upwards [hmono, hsub x y] with t ht hs
    change m * ‖G (x - y) t‖ ^ 2 ≤ inner ℝ (D x y t) (G (x - y) t)
    rw [hs]
    exact ht _ _
  · intro x y
    have hbound : ∀ᵐ t ∂μ, ‖D x y t‖ ^ 2 ≤ L ^ 2 * ‖G (x - y) t‖ ^ 2 := by
      filter_upwards [hlip, hsub x y] with t ht hs
      rw [hs, ← mul_pow]
      exact pow_le_pow_left₀ (norm_nonneg _) (ht _ _) 2
    have hle := rieszFieldEnergy μ G (A x - A y) (D x y)
      (fun t => L ^ 2 * ‖G (x - y) t‖ ^ 2) ((hG _).const_mul _) hbound
      (hG _) (henergy _) (hI x y _) (hA x y _)
    rw [integral_const_mul, henergy, ← mul_pow] at hle
    exact (sq_le_sq₀ (norm_nonneg _) (mul_nonneg hL (norm_nonneg _))).mp hle

end Penrose.FixedPoint

namespace Penrose.FixedPoint

open MeasureTheory Filter
open scoped Topology

/-- Strong continuity of the Riesz operator at each fixed height. Along any
convergent sequence of parameters it suffices to extract a subsequence on
which the fluxes converge almost everywhere. The growth estimate produces
one integrable majorant independent of the parameter. -/
theorem graphParameterContinuous {E M V H : Type*} [MetricSpace E] [MeasurableSpace M]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (μ : Measure M) (G : H → M → V) (W : E → M → V → V) (A : E → H → H)
    (x : H) {L : ℝ}
    (hG : ∀ z, Integrable (fun t => ‖G z t‖ ^ 2) μ)
    (henergy : ∀ z, (∫ t, ‖G z t‖ ^ 2 ∂μ) = ‖z‖ ^ 2)
    (hint : ∀ e z, Integrable (fun t => inner ℝ (W e t (G x t)) (G z t)) μ)
    (hpair : ∀ e z, inner ℝ (A e x) z = ∫ t, inner ℝ (W e t (G x t)) (G z t) ∂μ)
    (hmeas : ∀ e, AEStronglyMeasurable (fun t => W e t (G x t)) μ)
    (hgrowth : ∀ᵐ t ∂μ, ∀ e v, ‖W e t v‖ ≤ L * ‖v‖)
    (hsubseq : ∀ {e : E} {s : ℕ → E}, Tendsto s atTop (𝓝 e) →
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ᵐ t ∂μ,
        Tendsto (fun n => W (s (φ n)) t (G x t)) atTop (𝓝 (W e t (G x t)))) :
    Continuous (fun e => A e x) := by
  apply continuous_iff_continuousAt.mpr
  intro e
  apply tendsto_of_subseq_tendsto
  intro s hs
  obtain ⟨φ, _, hφ⟩ := hsubseq hs
  refine ⟨φ, ?_⟩
  let D (n : ℕ) (t : M) := W (s (φ n)) t (G x t) - W e t (G x t)
  let B (n : ℕ) (t : M) := ‖D n t‖ ^ 2
  let C (t : M) := (L + L) ^ 2 * ‖G x t‖ ^ 2
  have hC : Integrable C μ := (hG x).const_mul _
  have hB (n : ℕ) : AEStronglyMeasurable (B n) μ := by
    have hnorm : AEStronglyMeasurable (fun t => ‖D n t‖) μ :=
      ((hmeas (s (φ n))).sub (hmeas e)).norm
    simpa only [B, pow_two, Pi.mul_def] using hnorm.mul hnorm
  have hbound (n : ℕ) : ∀ᵐ t ∂μ, ‖B n t‖ ≤ C t := by
    filter_upwards [hgrowth] with t ht
    have hd : ‖D n t‖ ≤ (L + L) * ‖G x t‖ := by
      rw [add_mul]
      exact (norm_sub_le _ _).trans (add_le_add (ht _ _) (ht _ _))
    unfold B C
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _), ← mul_pow]
    exact pow_le_pow_left₀ (norm_nonneg _) hd 2
  have hlim : ∀ᵐ t ∂μ, Tendsto (fun n => B n t) atTop (𝓝 0) := by
    filter_upwards [hφ] with t ht
    simpa only [B, D, sub_self, norm_zero, zero_pow (by decide : (2 : ℕ) ≠ 0)] using
      ((ht.sub_const (W e t (G x t))).norm.pow 2)
  have hconv : Tendsto (fun n => ∫ t, B n t ∂μ) atTop (𝓝 0) := by
    simpa only [integral_zero] using
      tendsto_integral_of_dominated_convergence (f := fun _ => (0 : ℝ)) C hB hC hbound hlim
  have hcontrol (n : ℕ) : ‖A (s (φ n)) x - A e x‖ ^ 2 ≤ ∫ t, B n t ∂μ := by
    let z := A (s (φ n)) x - A e x
    apply rieszFieldEnergy μ G z (D n) (B n) (hC.mono' (hB n) (hbound n))
      (Eventually.of_forall fun _ => le_rfl) (hG z) (henergy z)
    · simpa only [D, inner_sub_left, Pi.sub_def] using (hint (s (φ n)) z).sub (hint e z)
    · change inner ℝ (A (s (φ n)) x - A e x) z = ∫ t, inner ℝ (D n t) (G z t) ∂μ
      simp only [D, inner_sub_left, integral_sub (hint (s (φ n)) z) (hint e z), hpair]
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  have hroot := hconv.sqrt
  rw [Real.sqrt_zero] at hroot
  refine squeeze_zero (fun n => norm_nonneg _) (fun n => ?_) hroot
  simpa only [Real.sqrt_sq (norm_nonneg _)] using Real.sqrt_le_sqrt (hcontrol n)

end Penrose.FixedPoint

namespace Penrose.FixedPoint

open Filter MeasureTheory

variable {M : Type*} [MeasurableSpace M]

private theorem driftRootMemLp {μ : Measure M} {F : M → ℝ} {r p : ℝ}
    (hF : Integrable F μ) (hpos : ∀ᵐ x ∂μ, 0 ≤ F x)
    (hp : 0 < p) (hrp : r * p = 1) :
    MemLp (fun x => F x ^ r) (ENNReal.ofReal p) μ ∧
      (∫ x, (F x ^ r) ^ p ∂μ) = ∫ x, F x ∂μ := by
  have he (x : M) (hx : 0 ≤ F x) : (F x ^ r) ^ p = F x := by
    rw [← Real.rpow_mul hx, hrp, Real.rpow_one]
  constructor
  · have hm := (hF.aestronglyMeasurable.aemeasurable.pow_const r).aestronglyMeasurable
    refine (integrable_norm_rpow_iff hm (ENNReal.ofReal_ne_zero_iff.mpr hp)
      ENNReal.ofReal_ne_top).mp (hF.congr ?_)
    filter_upwards [hpos] with x hx
    rw [Real.norm_of_nonneg (Real.rpow_nonneg hx r), ENNReal.toReal_ofReal hp.le, he x hx]
  · exact integral_congr_ae (hpos.mono he)

private theorem driftPointwise {b c bmax cmin : ℝ} (v : ℝ)
    (hb : 0 ≤ b) (hbmax : b ≤ bmax) (hc : 0 ≤ c)
    (hsupp : b = 0 ∨ cmin ≤ c) (hmin : 0 < cmin) :
    (b * v) ^ 2 ≤ bmax ^ 2 * (1 / cmin) ^ (4 / 5 : ℝ) *
      ((c * |v|) ^ (4 / 5 : ℝ) * (|v| ^ 6) ^ (1 / 5 : ℝ)) := by
  rcases hsupp with hz | h
  · rw [hz, zero_mul, zero_pow (by decide : (2 : ℕ) ≠ 0)]
    positivity
  have hcv : |v| ≤ 1 / cmin * (c * |v|) := by
    rw [← mul_assoc, one_div, ← div_eq_inv_mul]
    exact le_mul_of_one_le_left (abs_nonneg v) ((one_le_div hmin).mpr h)
  have hv : v ^ 2 = |v| ^ (4 / 5 : ℝ) * (|v| ^ 6) ^ (1 / 5 : ℝ) := by
    rw [← Real.rpow_natCast_mul (abs_nonneg v), ← Real.rpow_add_of_nonneg
      (abs_nonneg v) (by norm_num) (by norm_num)]
    norm_num
  calc
    _ = b ^ 2 * (|v| ^ (4 / 5 : ℝ) * (|v| ^ 6) ^ (1 / 5 : ℝ)) := by
      rw [mul_pow, ← hv]
    _ ≤ bmax ^ 2 * ((1 / cmin * (c * |v|)) ^ (4 / 5 : ℝ) * (|v| ^ 6) ^ (1 / 5 : ℝ)) :=
      mul_le_mul (pow_le_pow_left₀ hb hbmax 2)
        (mul_le_mul_of_nonneg_right (Real.rpow_le_rpow (abs_nonneg _) hcv (by norm_num))
          (by positivity)) (by positivity) (by positivity)
    _ = _ := by
      rw [Real.mul_rpow (by positivity : 0 ≤ 1 / cmin) (by positivity : 0 ≤ c * |v|)]
      ring

/-- A positive reaction on the drift support and a six-power Sobolev bound
control the drift in L². No lower bound on the reaction is needed elsewhere. -/
theorem driftInterpolation (μ : Measure M) (v b c : M → ℝ)
    {bmax cmin S X : ℝ} (hmax : 0 ≤ bmax) (hmin : 0 < cmin)
    (hS : 0 ≤ S) (hX : 0 ≤ X)
    (hb : ∀ᵐ x ∂μ, 0 ≤ b x ∧ b x ≤ bmax)
    (hc : ∀ᵐ x ∂μ, 0 ≤ c x)
    (hsupp : ∀ᵐ x ∂μ, b x = 0 ∨ cmin ≤ c x)
    (hmeas : AEStronglyMeasurable (fun x => b x * v x) μ)
    (hm : Integrable (fun x => c x * |v x|) μ)
    (h6 : Integrable (fun x => |v x| ^ 6) μ)
    (hsob : (∫ x, |v x| ^ 6 ∂μ) ≤ (S * X) ^ 6) :
    Integrable (fun x => (b x * v x) ^ 2) μ ∧
      Real.sqrt (∫ x, (b x * v x) ^ 2 ∂μ) ≤
        bmax * (1 / cmin) ^ (2 / 5 : ℝ) * S ^ (3 / 5 : ℝ) *
          (∫ x, c x * |v x| ∂μ) ^ (2 / 5 : ℝ) * X ^ (3 / 5 : ℝ) := by
  let F (x : M) := c x * |v x|
  let G (x : M) := |v x| ^ 6
  let B := bmax ^ 2 * (1 / cmin) ^ (4 / 5 : ℝ)
  have hB : 0 ≤ B := by unfold B; positivity
  have hF : ∀ᵐ x ∂μ, 0 ≤ F x := hc.mono fun x hx => mul_nonneg hx (abs_nonneg _)
  have hG : ∀ᵐ x ∂μ, 0 ≤ G x := Eventually.of_forall fun x => by unfold G; positivity
  have hm0 : 0 ≤ ∫ x, F x ∂μ := integral_nonneg_of_ae hF
  have h60 : 0 ≤ ∫ x, G x ∂μ := integral_nonneg_of_ae hG
  have hpq : (5 / 4 : ℝ).HolderConjugate 5 := by rw [Real.holderConjugate_iff]; norm_num
  obtain ⟨hU, hUeq⟩ := driftRootMemLp (F := F) (r := 4 / 5) (p := 5 / 4)
    hm hF (by norm_num) (by norm_num)
  obtain ⟨hV, hVeq⟩ := driftRootMemLp (F := G) (r := 1 / 5) (p := 5)
    h6 hG (by norm_num) (by norm_num)
  have hholder := integral_mul_le_Lp_mul_Lq_of_nonneg hpq
    (hF.mono fun _ h => Real.rpow_nonneg h _) (hG.mono fun _ h => Real.rpow_nonneg h _)
    hU hV
  rw [hUeq, hVeq, show (1 : ℝ) / (5 / 4) = 4 / 5 by norm_num] at hholder
  let _ := hpq.ennrealOfReal
  have hint : Integrable (fun x => B * (F x ^ (4 / 5 : ℝ) * G x ^ (1 / 5 : ℝ))) μ :=
    (hU.integrable_mul hV).const_mul B
  have hbound : (fun x => (b x * v x) ^ 2) ≤ᵐ[μ]
      (fun x => B * (F x ^ (4 / 5 : ℝ) * G x ^ (1 / 5 : ℝ))) := by
    filter_upwards [hb, hc, hsupp] with x hbx hcx hsx
    exact driftPointwise (v x) hbx.1 hbx.2 hcx hsx hmin
  have hsq : Integrable (fun x => (b x * v x) ^ 2) μ := by
    refine hint.mono' (hmeas.pow 2) ?_
    filter_upwards [hbound] with x hx
    rw [Real.norm_of_nonneg (sq_nonneg _)]
    exact hx
  refine ⟨hsq, Real.sqrt_le_iff.mpr ⟨?_, ?_⟩⟩
  · change 0 ≤ _ * (∫ x, F x ∂μ) ^ (2 / 5 : ℝ) * _
    positivity
  calc
    _ ≤ ∫ x, B * (F x ^ (4 / 5 : ℝ) * G x ^ (1 / 5 : ℝ)) ∂μ :=
      integral_mono_ae hsq hint hbound
    _ = B * ∫ x, F x ^ (4 / 5 : ℝ) * G x ^ (1 / 5 : ℝ) ∂μ := integral_const_mul _ _
    _ ≤ B * ((∫ x, F x ∂μ) ^ (4 / 5 : ℝ) * (∫ x, G x ∂μ) ^ (1 / 5 : ℝ)) :=
      mul_le_mul_of_nonneg_left hholder hB
    _ ≤ B * ((∫ x, F x ∂μ) ^ (4 / 5 : ℝ) * ((S * X) ^ 6) ^ (1 / 5 : ℝ)) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow h60 hsob (by norm_num)) (by positivity)) hB
    _ = _ := by
      change B * ((∫ x, F x ∂μ) ^ (4 / 5 : ℝ) * ((S * X) ^ 6) ^ (1 / 5 : ℝ)) =
        (bmax * (1 / cmin) ^ (2 / 5 : ℝ) * S ^ (3 / 5 : ℝ) *
          (∫ x, F x ∂μ) ^ (2 / 5 : ℝ) * X ^ (3 / 5 : ℝ)) ^ 2
      unfold B
      rw [← Real.rpow_natCast_mul (mul_nonneg hS hX), Real.mul_rpow hS hX]
      simp only [mul_pow]
      rw [← Real.rpow_mul_natCast (by positivity : 0 ≤ 1 / cmin),
          ← Real.rpow_mul_natCast hS, ← Real.rpow_mul_natCast hm0,
          ← Real.rpow_mul_natCast hX]
      norm_num
      ring

end Penrose.FixedPoint

namespace Penrose.FixedPoint

open MeasureTheory Filter
open scoped RealInnerProductSpace

noncomputable section

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Scalar cutoff used as a weak test for the divergence-form equation. -/
def clipTest (δ z : ℝ) : ℝ := max (-1) (min 1 (z / δ))

/-- The truncation gradient, taking the zero representative on both
threshold level sets. -/
def clipDifferential (δ z : ℝ) (dz : V) : V :=
  if |z| < δ then (1 / δ) • dz else 0

/-- Diffusion, drift and reaction paired with the clipped scalar. -/
def clipPairing (δ z : ℝ) (dz : V) (B : V →L[ℝ] V) (b : V) (c : ℝ) : ℝ :=
  ⟪B dz + z • b, clipDifferential δ z dz⟫ + c * z * clipTest δ z

/-- A pointwise estimate for the scalar reaction. In the linear region
ellipticity absorbs the drift. Outside that region the reaction is exact. -/
theorem weakClipPoint (z : ℝ) (dz : V) (B : V →L[ℝ] V) (b : V)
    {c ell δ : ℝ} (hc : 0 ≤ c) (hell : 0 < ell) (hδ : 0 < δ)
    (hB : ell * ‖dz‖ ^ 2 ≤ ⟪B dz, dz⟫) :
    c * |z| ≤ clipPairing δ z dz B b c + δ * (c + ‖b‖ ^ 2 / (2 * ell)) := by
  unfold clipPairing clipDifferential clipTest
  by_cases hz : |z| < δ
  · have h₁ : z / δ ≤ 1 := (div_le_iff₀ hδ).mpr (by simpa using (abs_lt.mp hz).2.le)
    have h₂ : -1 ≤ z / δ := (le_div_iff₀ hδ).mpr (by simpa using (abs_lt.mp hz).1.le)
    simp only [hz, ↓reduceIte]
    rw [min_eq_right h₁, max_eq_right h₂, real_inner_smul_right,
      one_div_mul_eq_div, inner_add_left, real_inner_smul_left]
    have hcross : |z * ⟪b, dz⟫| ≤ δ * (‖b‖ * ‖dz‖) := by
      rw [abs_mul]
      exact mul_le_mul hz.le (abs_real_inner_le_norm b dz) (abs_nonneg _) hδ.le
    have henergy : ell * ‖dz‖ ^ 2 - δ * (‖b‖ * ‖dz‖) ≤
        ⟪B dz, dz⟫ + z * ⟪b, dz⟫ := by linarith only [hB, (abs_le.mp hcross).1]
    have hcost : -(δ * (‖b‖ ^ 2 / (2 * ell))) ≤
        (ell * ‖dz‖ ^ 2 - δ * (‖b‖ * ‖dz‖)) / δ := by
      field_simp
      nlinarith only [sq_nonneg (ell * ‖dz‖ - δ * ‖b‖), sq_nonneg (ell * ‖dz‖)]
    have hd := hcost.trans (div_le_div_of_nonneg_right henergy hδ.le)
    have hreact : 0 ≤ c * z * (z / δ) := by
      rw [← mul_div_assoc, mul_assoc, ← sq]
      positivity
    linarith only [hd, hreact, mul_le_mul_of_nonneg_left hz.le hc]
  · have hs : z * max (-1) (min 1 (z / δ)) = |z| := by
      rcases le_total 0 z with hp | hn
      · rw [abs_of_nonneg hp] at hz ⊢
        have h₁ : 1 ≤ z / δ := (le_div_iff₀ hδ).mpr (by simpa using le_of_not_gt hz)
        rw [min_eq_left h₁, max_eq_right (by norm_num : (-1 : ℝ) ≤ 1), mul_one]
      · rw [abs_of_nonpos hn] at hz ⊢
        have h₂ : z / δ ≤ -1 := (div_le_iff₀ hδ).mpr (by linarith only [le_of_not_gt hz])
        rw [max_eq_left ((min_le_right _ _).trans h₂), mul_neg_one]
    simp only [hz, ↓reduceIte]
    rw [inner_zero_right, zero_add, mul_assoc c z, hs]
    exact le_add_of_nonneg_right (by positivity)

/-- The reaction estimate obtained by integrating a clipped weak test.
The upper bound on the test pairing is the only input from the weak equation. -/
theorem weakClipIntegral {M : Type*} [MeasurableSpace M] (μ : Measure M)
    (z : M → ℝ) (dz : M → V) (B : M → V →L[ℝ] V) (b : M → V) (c : M → ℝ)
    {ell δ e X : ℝ} (hell : 0 < ell) (hδ : 0 < δ)
    (hc : ∀ᵐ x ∂μ, 0 ≤ c x)
    (hB : ∀ᵐ x ∂μ, ell * ‖dz x‖ ^ 2 ≤ ⟪B x (dz x), dz x⟫)
    (hm : Integrable (fun x => c x * |z x|) μ)
    (ha : Integrable (fun x => c x + ‖b x‖ ^ 2 / (2 * ell)) μ)
    (ht : Integrable (fun x => clipPairing δ (z x) (dz x) (B x) (b x) (c x)) μ)
    (hweak : (∫ x, clipPairing δ (z x) (dz x) (B x) (b x) (c x) ∂μ) ≤ e * X / δ) :
    (∫ x, c x * |z x| ∂μ) ≤ δ * (∫ x, c x + ‖b x‖ ^ 2 / (2 * ell) ∂μ) + e * X / δ := by
  have hi := integral_mono_ae hm (ht.add (ha.const_mul δ)) (by
    filter_upwards [hc, hB] with x hx hBx
    exact weakClipPoint (z x) (dz x) (B x) (b x) hx hell hδ hBx)
  simp only [Pi.add_apply] at hi
  rw [integral_add ht (ha.const_mul δ), integral_const_mul] at hi
  exact hi.trans ((add_le_add_left hweak _).trans_eq (add_comm _ _))

/-- The truncation contracts the energy norm by the reciprocal of its
scale. The statement concerns the explicit gradient representative. -/
theorem clipDifferentialEnergy {M : Type*} [MeasurableSpace M] (μ : Measure M)
    (z : M → ℝ) (dz : M → V) {δ : ℝ} (hδ : 0 < δ)
    (hz : Measurable z) (hdz : Integrable (fun x => ‖dz x‖ ^ 2) μ) :
    Real.sqrt (∫ x, ‖clipDifferential δ (z x) (dz x)‖ ^ 2 ∂μ) ≤
      Real.sqrt (∫ x, ‖dz x‖ ^ 2 ∂μ) / δ := by
  let S := {x | |z x| < δ}
  let G (x : M) := (1 / δ) ^ 2 * ‖dz x‖ ^ 2
  have hS : MeasurableSet S := measurableSet_lt (continuous_abs.measurable.comp hz) measurable_const
  have hG : Integrable G μ := hdz.const_mul _
  have hrep : (fun x => ‖clipDifferential δ (z x) (dz x)‖ ^ 2) = S.indicator G := by
    funext x
    by_cases h : |z x| < δ
    · rw [Set.indicator_of_mem (show x ∈ S from h)]
      simp [clipDifferential, h, norm_smul, mul_pow, G]
    · rw [Set.indicator_of_notMem (show x ∉ S from h)]
      simp [clipDifferential, h]
  have hle : S.indicator G ≤ G := by
    intro x
    by_cases hx : x ∈ S
    · rw [Set.indicator_of_mem hx]
    · rw [Set.indicator_of_notMem hx]
      unfold G
      positivity
  have hi := Real.sqrt_le_sqrt (integral_mono (hG.indicator hS) hG hle)
  rw [hrep]
  unfold G at hi
  rw [integral_const_mul, Real.sqrt_mul (sq_nonneg _),
    Real.sqrt_sq (by positivity : (0 : ℝ) ≤ 1 / δ), one_div_mul_eq_div] at hi
  exact hi

/-- Apply the dual residual estimate to the clipped gradient explicitly. -/
theorem clipPairingBound {M : Type*} [MeasurableSpace M] (μ : Measure M)
    (z : M → ℝ) (dz : M → V) (B : M → V →L[ℝ] V) (b : M → V) (c : M → ℝ)
    {δ e : ℝ} (hδ : 0 < δ) (he : 0 ≤ e)
    (hz : Measurable z) (hdz : Integrable (fun x => ‖dz x‖ ^ 2) μ)
    (hdual : |∫ x, clipPairing δ (z x) (dz x) (B x) (b x) (c x) ∂μ| ≤
      e * Real.sqrt (∫ x, ‖clipDifferential δ (z x) (dz x)‖ ^ 2 ∂μ)) :
    (∫ x, clipPairing δ (z x) (dz x) (B x) (b x) (c x) ∂μ) ≤
      e * Real.sqrt (∫ x, ‖dz x‖ ^ 2 ∂μ) / δ := by
  rw [mul_div_assoc]
  exact (le_abs_self _).trans (hdual.trans
    (mul_le_mul_of_nonneg_left (clipDifferentialEnergy μ z dz hδ hz hdz) he))

end
end Penrose.FixedPoint

namespace Penrose.FixedPoint

open Set Filter
open scoped Topology

/-- A family of elliptic operators with compact drift. Uniformity of the
residual estimate and continuity on fixed test vectors give a bounded
continuous solution map on the entire space of trials. -/
theorem scalarFamily {X S F : Type} [TopologicalSpace X]
    [NormedAddCommGroup S] [NormedSpace ℝ S] [CompleteSpace S]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (B : X → S ≃L[ℝ] F) (K : X → S →L[ℝ] F) (f : X → F)
    (hk : ∀ x, IsCompactOperator (K x))
    (hc : ∀ z, Continuous (fun x => B x z + K x z))
    (hf : Continuous f) {R : ℝ} (hb : ∀ x, ‖f x‖ ≤ R)
    {ell Γ : ℝ} (he : 0 < ell) (hg : 0 ≤ Γ)
    (hres : ∀ x z, ell * ‖z‖ ≤ ‖B x z + K x z‖ +
      Γ * ‖B x z + K x z‖ ^ (1 / 5 : ℝ) * ‖z‖ ^ (4 / 5 : ℝ)) :
    ∃ z : X → S, Continuous z ∧ (∀ x, B x (z x) + K x (z x) = f x) ∧
      ∀ x, ‖z x‖ ≤ ((ell + 1 + Γ) / ell) ^ 5 * R := by
  have hlin (x : X) := scalarSolve (B x) (K x) (hk x) he hg (hres x)
  have hx (x : X) : ∃ y, B x y + K x y = f x := ((hlin x).1 (f x)).exists
  obtain ⟨z, hz⟩ := Classical.axiomOfChoice hx
  let L (x : X) : S →L[ℝ] F := (B x).toContinuousLinearMap + K x
  have heq (x) : L x (z x) = f x := hz x
  have hbound (x : X) (s : S) : ‖s‖ ≤ ((ell + 1 + Γ) / ell) ^ 5 * ‖L x s‖ :=
    (hlin x).2 (L x s) s rfl
  refine ⟨z, scalarContinuous L f z heq hc hf hbound, hz, fun x => ?_⟩
  exact ((hlin x).2 _ _ (hz x)).trans (mul_le_mul_of_nonneg_left (hb x) (by positivity))

/-- A Caccioppoli estimate on exterior annuli makes the entire family
of graph loads compact in the dual norm. Only the core truncations of
the load operator are required to be compact. -/
theorem graphLoadCompact {X H D : Type}
    [NormedAddCommGroup H] [NormedSpace ℝ H]
    [NormedAddCommGroup D] [NormedSpace ℝ D]
    (r : X → H) (source : X → D)
    (cut : ℕ → D →L[ℝ] H) (hcut : ∀ j, IsCompactOperator (cut j))
    {L : ℝ} (hs : ∀ x, ‖source x‖ ≤ L)
    (tail shell : X → ℕ → ℝ) (t : ℕ → ℝ) {B C : ℝ} (hC : 0 < C)
    (hdecr : ∀ x, Antitone (tail x)) (hshell : ∀ x j, 0 ≤ shell x j)
    (hbudget : ∀ x N, (∑ j ∈ Finset.range N, shell x j) ≤ B)
    (ht : Tendsto t atTop (𝓝 0))
    (hcacc : ∀ x j, tail x (j+1) ≤ C * (shell x j ^ (1/3 : ℝ) + t j))
    (htrunc : ∀ x j, ‖r x - cut j (source x)‖ ^ 2 ≤ tail x j) :
    TotallyBounded (range r) := by
  apply totallyBoundedOfApproximations
  intro ε hε
  obtain ⟨j, hj⟩ := uniformDyadicTail tail shell t hC hdecr hshell hbudget ht hcacc
    (ε ^ 2) (sq_pos_of_pos hε)
  refine ⟨fun x => cut j (source x), compactOperatorRange (cut j) (hcut j) source hs, ?_⟩
  intro x
  exact (sq_lt_sq₀ (norm_nonneg _) hε.le).mp ((htrunc x j).trans_lt (hj x))

/-- Compact families of scalar values and graph loads determine a
compact family of heights, even for nonlinear graph equations. -/
private theorem compactResponse {X E H : Type}
    [NormedAddCommGroup E] [CompleteSpace E] [NormedAddCommGroup H] [CompleteSpace H]
    (z : X → E) (r : X → H) (G : E × H → H)
    (hz : TotallyBounded (range z)) (hr : TotallyBounded (range r))
    (hG : Continuous G) : TotallyBounded (range (fun x => (z x, G (z x, r x)))) := by
  have h₁ : IsCompact (closure (range z)) :=
    isCompact_iff_totallyBounded_isComplete.mpr ⟨hz.closure, isClosed_closure.isComplete⟩
  have h₂ : IsCompact (closure (range r)) :=
    isCompact_iff_totallyBounded_isComplete.mpr ⟨hr.closure, isClosed_closure.isComplete⟩
  have h := (h₁.prod h₂).image (continuous_fst.prodMk hG)
  apply h.totallyBounded.subset
  rintro _ ⟨x, rfl⟩
  exact ⟨(z x, r x), ⟨subset_closure (mem_range_self x), subset_closure (mem_range_self x)⟩, rfl⟩


section WeakEnd

open MeasureTheory
open scoped ENNReal

variable {M V : Type*} [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The estimate is for a weak gradient dv. The only equation input is the
pairing against θ²v, whose derivative is written out on the left. -/
theorem weakEndEstimate (μ : Measure M) (shell outer : Set M)
    (v θ : M → ℝ) (dv dθ : M → V) (B : M → V →L[ℝ] V)
    {ell Λ F R C V₀ : ℝ} (hell : 0 < ell)
    (hR : 0 < R) (hV : 0 ≤ V₀) (hs : MeasurableSet shell) (ho : MeasurableSet outer)
    (hfinite : μ shell < ⊤) (hvol : μ.real shell ≤ V₀ * R ^ 3)
    (hv : Measurable v) (h6 : Integrable (fun t => |v t| ^ 6) μ)
    (hgrad : Measurable (fun t => ‖dθ t‖))
    (hdecay : ∀ t ∈ shell, ‖dθ t‖ ≤ C / R)
    (hsupp : ∀ t ∉ shell, dθ t = 0) (hone : ∀ t ∈ outer, θ t = 1)
    (hc : ∀ᵐ t ∂μ, ell * ‖dv t‖ ^ 2 ≤ inner ℝ (B t (dv t)) (dv t))
    (hB : ∀ᵐ t ∂μ, ‖B t‖ ≤ Λ)
    (ha : Integrable (fun t => (θ t * ‖dv t‖) ^ 2) μ)
    (hr : Integrable (fun t => inner ℝ (B t (dv t))
       ((θ t)^2 • dv t + (2 * θ t * v t) • dθ t)) μ)
    (hweak : (∫ t, inner ℝ (B t (dv t))
       ((θ t)^2 • dv t + (2 * θ t * v t) • dθ t) ∂μ) ≤ F) :
    (∫ t in outer, ‖dv t‖ ^ 2 ∂μ) ≤ 2 * F / ell +
      4 * Λ ^ 2 / ell ^ 2 * (C ^ 2 * V₀ ^ (2/3 : ℝ) *
        (∫ t in shell, |v t| ^ 6 ∂μ) ^ (1/3 : ℝ)) := by
  obtain ⟨hi, hcut⟩ := annulusCutoffHolder μ shell v (fun t => ‖dθ t‖)
    hR hV hs hfinite hvol hv h6.integrableOn hgrad
    (fun t ht => by simpa only [abs_of_nonneg (norm_nonneg _)] using hdecay t ht)
  let b (t : M) := |v t| * ‖dθ t‖
  have hsq : (fun t => |v t| ^ 2 * |‖dθ t‖| ^ 2) = fun t => (b t)^2 := by
    funext t
    simp [b, mul_pow]
  rw [hsq] at hi hcut
  have hbzero (t) (ht : t ∉ shell) : b t ^ 2 = 0 := by simp [b, hsupp t ht]
  have hball : Integrable (fun t => (b t) ^ 2) μ := by
    have hid : shell.indicator (fun t => b t ^ 2) = fun t => b t ^ 2 :=
      Set.indicator_eq_self.mpr fun t ht => by
        by_contra hn
        exact ht (hbzero t hn)
    rw [← hid]
    exact hi.integrable_indicator hs
  rw [setIntegral_eq_integral_of_forall_compl_eq_zero hbzero] at hcut
  have henergy := annulusEnergy μ (fun t => θ t * ‖dv t‖) b _ hell ha hball hr
    (by
      filter_upwards [hc, hB] with t h₁ h₂
      exact cutoffEllipticPoint (B t) (dv t) (dθ t) (θ t) (v t) h₁ h₂) hweak hcut
  calc
    _ = ∫ t in outer, (θ t * ‖dv t‖) ^ 2 ∂μ := by
      apply setIntegral_congr_fun ho
      intro t ht
      simp [hone t ht]
    _ ≤ ∫ t, (θ t * ‖dv t‖) ^ 2 ∂μ :=
      setIntegral_le_integral ha (Eventually.of_forall fun _ => sq_nonneg _)
    _ ≤ _ := henergy

/-- The sixth-power masses on successive shells telescope. -/
theorem shellMassBudget (μ : Measure M) (U : ℕ → Set M)
    (ho : ∀ j, MeasurableSet (U j)) (hn : Antitone U)
    (v : M → ℝ) (hv : Integrable (fun t => |v t| ^ 6) μ) (N : ℕ) :
    (∑ j ∈ Finset.range N, ∫ t in U j \ U (j+1), |v t| ^ 6 ∂μ) ≤
      ∫ t, |v t| ^ 6 ∂μ := by
  let w (j : ℕ) := ∫ t in U j, |v t| ^ 6 ∂μ
  have hz (j : ℕ) : (∫ t in U j \ U (j+1), |v t| ^ 6 ∂μ) = w j - w (j+1) :=
    setIntegral_sdiff (ho (j+1)) hv.integrableOn (hn (Nat.le_succ j))
  simp_rw [hz]
  rw [Finset.sum_range_sub']
  exact (sub_le_self _ (integral_nonneg fun _ => by positivity)).trans
    (setIntegral_le_integral hv (Eventually.of_forall fun _ => by positivity))

end WeakEnd


/-- M is the reaction-weighted absolute mass. The first test varies over
all positive truncation thresholds. The second estimate interpolates the
drift on its compact support with the scalar energy bound. -/
structure ClippingEstimates {X S : Type} [NormedAddCommGroup S] [InnerProductSpace ℝ S]
    (B K : X → S →L[ℝ] S) (ell : ℝ) where
  coercive : ∀ x z, ell * ‖z‖ ^ 2 ≤ inner ℝ (B x z) z
  mass : X → S → ℝ
  nonneg : ∀ x z, 0 ≤ mass x z
  cost : ℝ
  factor : ℝ
  costNonneg : 0 ≤ cost
  factorNonneg : 0 ≤ factor
  clip : ∀ x z, ∀ δ : ℝ, 0 < δ →
    mass x z ≤ cost * δ + ‖B x z + K x z‖ * ‖z‖ / δ
  interpolate : ∀ x z,
    ‖K x z‖ ≤ factor * mass x z ^ (2/5 : ℝ) * ‖z‖ ^ (3/5 : ℝ)

noncomputable def ClippingEstimates.constant {X S : Type}
    [NormedAddCommGroup S] [InnerProductSpace ℝ S]
    {B K : X → S →L[ℝ] S} {ell : ℝ} (c : ClippingEstimates B K ell) : ℝ :=
  c.factor * (c.cost + 1) ^ (2/5 : ℝ)

/-- Obtain a continuous family of solutions and a common inverse bound
without assuming invertibility of either of the input operators. -/
theorem clippedScalarFamily {X S : Type} [TopologicalSpace X]
    [NormedAddCommGroup S] [InnerProductSpace ℝ S] [CompleteSpace S]
    (B K : X → S →L[ℝ] S) (f : X → S)
    (hk : ∀ x, IsCompactOperator (K x))
    (hc : ∀ z, Continuous (fun x => B x z + K x z))
    (hf : Continuous f) {R : ℝ} (hb : ∀ x, ‖f x‖ ≤ R)
    {ell : ℝ} (hell : 0 < ell) (c : ClippingEstimates B K ell) :
    ∃ z : X → S, Continuous z ∧ (∀ x, B x (z x) + K x (z x) = f x) ∧
      ∀ x, ‖z x‖ ≤ ((ell + 1 + c.constant) / ell) ^ 5 * R := by
  choose L hL using fun x => coerciveEquiv (B x) hell (c.coercive x)
  have hΓ : 0 ≤ c.constant :=
    mul_nonneg c.factorNonneg (Real.rpow_nonneg (add_nonneg c.costNonneg zero_le_one) _)
  have hcont (z : S) : Continuous (fun x => L x z + K x z) := by
    simp_rw [hL]
    exact hc z
  have hres (x : X) (z : S) :
      ell * ‖z‖ ≤ ‖L x z + K x z‖ +
        c.constant * ‖L x z + K x z‖ ^ (1 / 5 : ℝ) * ‖z‖ ^ (4 / 5 : ℝ) := by
    rw [hL]
    refine (coerciveResidual (B x) (K x) hell (c.coercive x) z).trans ?_
    exact add_le_add le_rfl (clippedDrift (norm_nonneg _) (norm_nonneg _) (norm_nonneg _)
      (c.nonneg x z) c.costNonneg c.factorNonneg (c.clip x z) (c.interpolate x z))
  obtain ⟨z, hz, hsol, hbound⟩ := scalarFamily L K f hk hcont hf hb hell hΓ hres
  simp_rw [hL] at hsol
  exact ⟨z, hz, hsol, hbound⟩


section ScalarFields

open MeasureTheory

/-- A realization of the principal and drift forms on a scalar energy
space. The truncation is specified by its value and weak gradient only.
Coercivity, clipping and the interpolation estimate are derived below. -/
structure ScalarFields {X S M : Type} [MeasurableSpace M]
    [NormedAddCommGroup S] [InnerProductSpace ℝ S]
    (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (μ : Measure M) (B K : X → S →L[ℝ] S) (ell : ℝ) where
  v : S → M → ℝ
  dv : S → M → V
  diffusion : X → M → V →L[ℝ] V
  drift : X → M → V
  reaction : X → M → ℝ
  sob : ℝ
  upper : ℝ
  lower : ℝ
  C : ℝ
  sobNonneg : 0 ≤ sob
  upperNonneg : 0 ≤ upper
  lowerPos : 0 < lower
  costNonneg : 0 ≤ C
  vMeas : ∀ z, Measurable (v z)
  energyInt : ∀ z, Integrable (fun t => ‖dv z t‖ ^ 2) μ
  energy : ∀ z, (∫ t, ‖dv z t‖ ^ 2 ∂μ) = ‖z‖ ^ 2
  sixth : ∀ z, Integrable (fun t => |v z t| ^ 6) μ
  sobolev : ∀ z, (∫ t, |v z t| ^ 6 ∂μ) ≤ (sob * ‖z‖) ^ 6
  elliptic : ∀ x z, ∀ᵐ t ∂μ, ell * ‖dv z t‖ ^ 2 ≤ inner ℝ (diffusion x t (dv z t)) (dv z t)
  nonneg : ∀ x, ∀ᵐ t ∂μ, 0 ≤ reaction x t
  driftBound : ∀ x, ∀ᵐ t ∂μ, ‖drift x t‖ ≤ upper
  support : ∀ x, ∀ᵐ t ∂μ, ‖drift x t‖ = 0 ∨ lower ≤ reaction x t
  measurable : ∀ x z, AEStronglyMeasurable (fun t => ‖drift x t‖ * v z t) μ
  mass : ∀ x z, Integrable (fun t => reaction x t * |v z t|) μ
  costInt : ∀ x, Integrable (fun t => reaction x t + ‖drift x t‖ ^ 2 / (2 * ell)) μ
  cost : ∀ x, (∫ t, reaction x t + ‖drift x t‖ ^ 2 / (2 * ell) ∂μ) ≤ C
  principalInt : ∀ x z y, Integrable (fun t =>
    inner ℝ (diffusion x t (dv z t)) (dv y t) + reaction x t * v z t * v y t) μ
  principal : ∀ x z y, inner ℝ (B x z) y =
    ∫ t, inner ℝ (diffusion x t (dv z t)) (dv y t) + reaction x t * v z t * v y t ∂μ
  driftInt : ∀ x z y, Integrable (fun t => inner ℝ (v z t • drift x t) (dv y t)) μ
  lowerOrder : ∀ x z y, inner ℝ (K x z) y =
    ∫ t, inner ℝ (v z t • drift x t) (dv y t) ∂μ
  truncate : ∀ z, ∀ δ : ℝ, 0 < δ → ∃ y : S,
    (∀ᵐ t ∂μ, v y t = clipTest δ (v z t)) ∧
    (∀ᵐ t ∂μ, dv y t = clipDifferential δ (v z t) (dv z t))

variable {X S M V : Type} [MeasurableSpace M] [NormedAddCommGroup S] [InnerProductSpace ℝ S]
  [NormedAddCommGroup V] [InnerProductSpace ℝ V] {μ : Measure M}
  {B K : X → S →L[ℝ] S} {ell : ℝ}

private theorem ScalarFields.coercive (d : ScalarFields V μ B K ell) (x : X) (z : S) :
    ell * ‖z‖ ^ 2 ≤ inner ℝ (B x z) z := by
  rw [d.principal, ← d.energy z, ← integral_const_mul]
  apply integral_mono_ae ((d.energyInt z).const_mul _) (d.principalInt x z z)
  filter_upwards [d.elliptic x z, d.nonneg x] with t he hc
  exact he.trans (le_add_of_nonneg_right (by rw [mul_assoc, ← sq]; exact mul_nonneg hc (sq_nonneg _)))

private theorem ScalarFields.interpolate (d : ScalarFields V μ B K ell) (x : X) (z : S) :
    ‖K x z‖ ≤ d.upper * (1 / d.lower) ^ (2/5 : ℝ) * d.sob ^ (3/5 : ℝ) *
      (∫ t, d.reaction x t * |d.v z t| ∂μ) ^ (2/5 : ℝ) * ‖z‖ ^ (3/5 : ℝ) := by
  obtain ⟨hi, h⟩ := driftInterpolation μ (d.v z) (fun t => ‖d.drift x t‖) (d.reaction x)
    d.upperNonneg d.lowerPos d.sobNonneg (norm_nonneg z)
    ((d.driftBound x).mono fun _ ht => ⟨norm_nonneg _, ht⟩) (d.nonneg x) (d.support x)
    (d.measurable x z) (d.mass x z) (d.sixth z) (d.sobolev z)
  refine le_trans ?_ h
  have hsq := rieszFieldEnergy μ d.dv (K x z) (fun t => d.v z t • d.drift x t) _ hi
    (by
      filter_upwards with t
      simp only [norm_smul, Real.norm_eq_abs, mul_pow, sq_abs]
      exact le_of_eq (mul_comm _ _))
    (d.energyInt _) (d.energy _) (d.driftInt x z _) (d.lowerOrder x z _)
  simpa only [Real.sqrt_sq (norm_nonneg _)] using Real.sqrt_le_sqrt hsq


private theorem ScalarFields.clip (d : ScalarFields V μ B K ell) (hell : 0 < ell)
    (x : X) (z : S) (δ : ℝ) (hδ : 0 < δ) :
    (∫ t, d.reaction x t * |d.v z t| ∂μ) ≤
      d.C * δ + ‖B x z + K x z‖ * ‖z‖ / δ := by
  obtain ⟨y, hy, hdy⟩ := d.truncate z δ hδ
  let g (t : M) := clipPairing δ (d.v z t) (d.dv z t) (d.diffusion x t)
    (d.drift x t) (d.reaction x t)
  have hrep : g =ᵐ[μ] fun t =>
      (inner ℝ (d.diffusion x t (d.dv z t)) (d.dv y t) + d.reaction x t * d.v z t * d.v y t)
      + inner ℝ (d.v z t • d.drift x t) (d.dv y t) := by
    filter_upwards [hy, hdy] with t he hd
    simp only [g, clipPairing, he, hd, inner_add_left]
    ring
  have hi : Integrable g μ :=
    ((d.principalInt x z y).add (d.driftInt x z y)).congr hrep.symm
  have hp : (∫ t, g t ∂μ) = inner ℝ (B x z + K x z) y := by
    rw [integral_congr_ae hrep, integral_add (d.principalInt x z y) (d.driftInt x z y),
      inner_add_left, d.principal, d.lowerOrder]
  have hn : (∫ t, ‖clipDifferential δ (d.v z t) (d.dv z t)‖ ^ 2 ∂μ) = ‖y‖ ^ 2 := by
    rw [← d.energy y]
    exact integral_congr_ae (hdy.mono fun _ h => by simp only [h])
  have htest := clipPairingBound μ (d.v z) (d.dv z) (d.diffusion x) (d.drift x)
    (d.reaction x) hδ (norm_nonneg (B x z + K x z)) (d.vMeas z) (d.energyInt z)
    (by
      change |∫ t, g t ∂μ| ≤ _
      rw [hp, hn, Real.sqrt_sq (norm_nonneg _)]
      exact abs_real_inner_le_norm _ _)
  rw [d.energy z, Real.sqrt_sq (norm_nonneg _)] at htest
  have hclip := weakClipIntegral μ (d.v z) (d.dv z) (d.diffusion x) (d.drift x)
    (d.reaction x) hell hδ (d.nonneg x) (d.elliptic x z) (d.mass x z) (d.costInt x) hi htest
  refine hclip.trans (add_le_add ?_ le_rfl)
  rw [mul_comm d.C]
  exact mul_le_mul_of_nonneg_left (d.cost x) hδ.le

/-- Realize all scalar inverse hypotheses by the weak form, a Sobolev
bound and admissibility of the truncation in the scalar energy space. -/
noncomputable def ScalarFields.estimates (d : ScalarFields V μ B K ell) (hell : 0 < ell) :
    ClippingEstimates B K ell where
  coercive := d.coercive
  mass x z := ∫ t, d.reaction x t * |d.v z t| ∂μ
  nonneg x z := integral_nonneg_of_ae ((d.nonneg x).mono fun _ h =>
    mul_nonneg h (abs_nonneg _))
  cost := d.C
  factor := d.upper * (1 / d.lower) ^ (2/5 : ℝ) * d.sob ^ (3/5 : ℝ)
  costNonneg := d.costNonneg
  factorNonneg := by
    have hu := d.upperNonneg
    have hl := d.lowerPos
    have hs := d.sobNonneg
    positivity
  clip := d.clip hell
  interpolate := d.interpolate


end ScalarFields


open MeasureTheory

/-- Pointwise realization of the Riesz operator. G records a height and
its weak gradient in a measurable orthonormal frame. W transforms the
gradient and keeps the height component. -/
structure HeightForm {E H M V : Type} [NormedAddCommGroup E]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (μ : Measure M) (G : H → M → V) (W : E → M → V → V) (A : E → H → H) where
  m : ℝ
  L : ℝ
  mpos : 0 < m
  Lpos : 0 < L
  sub : ∀ x y, ∀ᵐ t ∂μ, G (x-y) t = G x t - G y t
  integrable : ∀ x, Integrable (fun t => ‖G x t‖ ^ 2) μ
  energy : ∀ x, (∫ t, ‖G x t‖ ^ 2 ∂μ) = ‖x‖ ^ 2
  pairIntegrable : ∀ e x z, Integrable (fun t => inner ℝ (W e t (G x t)) (G z t)) μ
  represents : ∀ e x z, inner ℝ (A e x) z = ∫ t, inner ℝ (W e t (G x t)) (G z t) ∂μ
  measurable : ∀ e x, AEStronglyMeasurable (fun t => W e t (G x t)) μ
  vanishes : ∀ᵐ t ∂μ, ∀ e, W e t 0 = 0
  monotone : ∀ᵐ t ∂μ, ∀ e u v, m * ‖u-v‖ ^ 2 ≤ inner ℝ (W e t u - W e t v) (u-v)
  lipschitz : ∀ᵐ t ∂μ, ∀ e u v, ‖W e t u - W e t v‖ ≤ L * ‖u-v‖
  pointwise : ∀ x, ∀ {e : E} {s : ℕ → E}, Tendsto s atTop (𝓝 e) →
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ᵐ t ∂μ,
      Tendsto (fun n => W (s (φ n)) t (G x t)) atTop (𝓝 (W e t (G x t)))

/-- The nonlinear inverse used by the coupled map is obtained from
pointwise inequalities and subsequential convergence of the flux. -/
theorem heightFormSelection {E H M V : Type} [NormedAddCommGroup E]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} {G : H → M → V} {W : E → M → V → V} {A : E → H → H}
    (a : HeightForm μ G W A) :
    ∃ solver : E × H → H, Continuous solver ∧ ∀ p, A p.1 (solver p) = p.2 := by
  have bounds (e : E) := graphOperatorBounds μ G (W e) (A e) a.Lpos.le a.sub
    a.integrable a.energy (a.pairIntegrable e) (a.represents e)
    (a.monotone.mono fun _ h => h e) (a.lipschitz.mono fun _ h => h e)
  have growth : ∀ᵐ t ∂μ, ∀ e v, ‖W e t v‖ ≤ a.L * ‖v‖ := by
    filter_upwards [a.lipschitz, a.vanishes] with t h hz
    intro e v
    simpa only [hz e, sub_zero] using h e v 0
  refine heightSelection A a.mpos a.Lpos (fun e => (bounds e).1) (fun e => (bounds e).2) ?_
  intro x
  exact graphParameterContinuous μ G W A x a.integrable a.energy
    (fun e => a.pairIntegrable e x) (fun e => a.represents e x)
    (fun e => a.measurable e x) growth (a.pointwise x)


/-- The estimates used to remove the spatial truncation of the load.
They are imposed only for pairs (trial, scalar) solving the frozen
linear equation. No assertion about fixed points occurs here. -/
structure ExteriorEstimates {X S H D : Type}
    [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [NormedAddCommGroup D] [InnerProductSpace ℝ D] [CompleteSpace D]
    (solves : X → S → Prop) (source : X × S → D) (obs : H →L[ℝ] D) where
  projection : ℕ → D →L[ℝ] D
  symmetric : ∀ j, (projection j).adjoint = projection j
  compact : ∀ j, IsCompactOperator ((projection j).comp obs)
  contraction : ‖obs‖ ≤ 1
  bound : ℝ
  bounded : ∀ x z, solves x z → ‖source (x, z)‖ ≤ bound
  tail : S → ℕ → ℝ
  shell : S → ℕ → ℝ
  error : ℕ → ℝ
  cost : ℝ
  budget : ℝ
  positive : 0 < cost
  vanishes : Tendsto error atTop (𝓝 0)
  decreasing : ∀ z, Antitone (tail z)
  nonneg : ∀ z j, 0 ≤ shell z j
  summable : ∀ x z, solves x z → ∀ N, (∑ j ∈ Finset.range N, shell z j) ≤ budget
  caccioppoli : ∀ x z, solves x z → ∀ j,
    tail z (j+1) ≤ cost * (shell z j ^ (1/3 : ℝ) + error j)
  truncation : ∀ x z, solves x z → ∀ j,
    ‖source (x, z) - projection j (source (x, z))‖ ^ 2 ≤ tail z j



section ExteriorFields

open scoped ENNReal

/-- Weak tests supported past the compact drift and reaction terms.
The observation is restriction of the height to its value. Multiplying
that observation by each core projection is the local Rellich input. -/
structure EndGeometry {X S H D M V : Type} [MeasurableSpace M]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [NormedAddCommGroup S] [InnerProductSpace ℝ S]
    [NormedAddCommGroup D] [InnerProductSpace ℝ D] [CompleteSpace D]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} {B K : X → S →L[ℝ] S} {ell : ℝ}
    (d : ScalarFields V μ B K ell) (f : X → S) (source : X × S → D) (obs : H →L[ℝ] D) where
  projection : ℕ → D →L[ℝ] D
  symmetric : ∀ j, (projection j).adjoint = projection j
  contraction : ‖obs‖ ≤ 1
  bound : ℝ
  boundNonneg : 0 ≤ bound
  bounded : ∀ x z, ‖source (x, z)‖ ≤ bound * (1 + ‖z‖)
  U : ℕ → Set M
  measurable : ∀ j, MeasurableSet (U j)
  nested : Antitone U
  radius : ℕ → ℝ
  radPos : ∀ j, 0 < radius j
  volumeFactor : ℝ
  volNonneg : 0 ≤ volumeFactor
  finite : ∀ j, μ (U j \ U (j+1)) < ⊤
  volumeGrowth : ∀ j, μ.real (U j \ U (j+1)) ≤ volumeFactor * radius j ^ 3
  θ : ℕ → M → ℝ
  dθ : ℕ → M → V
  slope : ℝ
  dθMeas : ∀ j, Measurable (fun t => ‖dθ j t‖)
  decay : ∀ j t, t ∈ U j \ U (j+1) → ‖dθ j t‖ ≤ slope / radius j
  support : ∀ j t, t ∉ U j \ U (j+1) → dθ j t = 0
  one : ∀ j t, t ∈ U (j+1) → θ j t = 1
  Λ : ℝ
  upper : ∀ x, ∀ᵐ t ∂μ, ‖d.diffusion x t‖ ≤ Λ
  cutoffEnergy : ∀ z j, Integrable (fun t => (θ j t * ‖d.dv z t‖) ^ 2) μ
  error : ℕ → ℝ
  errorNonneg : ∀ j, 0 ≤ error j
  vanishes : Tendsto error atTop (𝓝 0)
  disjoint : ∀ x j, ∀ᵐ t ∂μ, (θ j t = 0 ∧ dθ j t = 0) ∨
    (d.reaction x t = 0 ∧ d.drift x t = 0)
  test : ∀ x z j, ∃ y : S, (∀ᵐ t ∂μ, d.v y t = θ j t ^ 2 * d.v z t) ∧
    (∀ᵐ t ∂μ, d.dv y t = (θ j t)^2 • d.dv z t + (2 * θ j t * d.v z t) • dθ j t) ∧
    inner ℝ (f x) y ≤ error j * ‖z‖
  weight : ℝ
  weightNonneg : 0 ≤ weight
  sourceTail : ∀ x z j, ‖source (x, z) - projection j (source (x, z))‖ ^ 2 ≤
      weight * ∫ t in U j, ‖d.dv z t‖ ^ 2 ∂μ

/-- End geometry with the compactness of the core observations established. -/
structure EndFields {X S H D M V : Type} [MeasurableSpace M]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [NormedAddCommGroup S] [InnerProductSpace ℝ S]
    [NormedAddCommGroup D] [InnerProductSpace ℝ D] [CompleteSpace D]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} {B K : X → S →L[ℝ] S} {ell : ℝ}
    (d : ScalarFields V μ B K ell) (f : X → S) (source : X × S → D) (obs : H →L[ℝ] D)
    extends EndGeometry d f source obs where
  compact : ∀ j, IsCompactOperator ((projection j).comp obs)

variable {X S H D M V : Type} [MeasurableSpace M]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [NormedAddCommGroup S] [InnerProductSpace ℝ S]
    [NormedAddCommGroup D] [InnerProductSpace ℝ D] [CompleteSpace D]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} {B K : X → S →L[ℝ] S} {ell : ℝ}
    {d : ScalarFields V μ B K ell} {f : X → S}
    {source : X × S → D} {obs : H →L[ℝ] D}

private theorem EndFields.pairing (a : EndFields d f source obs)
    (x : X) (z : S) (hx : B x z + K x z = f x) (j : ℕ) :
    let r := fun t => inner ℝ (d.diffusion x t (d.dv z t))
      ((a.θ j t)^2 • d.dv z t + (2 * a.θ j t * d.v z t) • a.dθ j t)
    Integrable r μ ∧ (∫ t, r t ∂μ) ≤ a.error j * ‖z‖ := by
  intro r
  obtain ⟨y, hval, hgrad, hrhs⟩ := a.test x z j
  have heq : r =ᵐ[μ] fun t =>
      (inner ℝ (d.diffusion x t (d.dv z t)) (d.dv y t) + d.reaction x t * d.v z t * d.v y t)
      + inner ℝ (d.v z t • d.drift x t) (d.dv y t) := by
    filter_upwards [hval, hgrad, a.disjoint x j] with t hv hg hs
    rcases hs with ⟨ht, hd⟩ | ⟨hc, hb⟩
    · simp [r, hv, hg, ht, hd]
    · simp [r, hg, hc, hb]
  refine ⟨((d.principalInt x z y).add (d.driftInt x z y)).congr heq.symm, ?_⟩
  rw [integral_congr_ae heq, integral_add (d.principalInt x z y) (d.driftInt x z y),
    ← d.principal, ← d.lowerOrder, ← inner_add_left, hx]
  exact hrhs

/-- The only uniform scalar bound required here is supplied by the
clipped inverse. The annulus crossing index can vary with the trial. -/
noncomputable def EndFields.estimates (a : EndFields d f source obs)
    (hell : 0 < ell) {Z : ℝ} (hZ : 0 ≤ Z) :
    ExteriorEstimates (fun x z => B x z + K x z = f x ∧ ‖z‖ ≤ Z) source obs := by
  let L := a.weight * (2 / ell)
  let R := a.weight * (4 * a.Λ ^ 2 / ell ^ 2 * (a.slope ^ 2 * a.volumeFactor ^ (2/3 : ℝ)))
  have hvol := a.volNonneg
  have hw := a.weightNonneg
  have hL : 0 ≤ L := by unfold L; positivity
  have hR : 0 ≤ R := by unfold R; positivity
  refine {
    projection := a.projection, symmetric := a.symmetric, compact := a.compact,
    contraction := a.contraction, bound := a.bound * (1+Z),
    bounded := fun x z hx => (a.bounded x z).trans
      (mul_le_mul_of_nonneg_left (add_le_add le_rfl hx.2) a.boundNonneg)
    tail := fun z j => a.weight * ∫ t in a.U j, ‖d.dv z t‖ ^ 2 ∂μ
    shell := fun z j => ∫ t in a.U j \ a.U (j+1), |d.v z t| ^ 6 ∂μ
    error := fun j => a.error j * Z
    cost := 1 + L + R
    budget := (d.sob * Z)^6
    positive := by positivity
    vanishes := by simpa only [zero_mul] using a.vanishes.mul_const Z
    decreasing := ?_, nonneg := ?_, summable := ?_, caccioppoli := ?_
    truncation := fun x z _ => a.sourceTail x z }
  · intro z i j hij
    apply mul_le_mul_of_nonneg_left _ hw
    exact setIntegral_mono_set (d.energyInt z).integrableOn
      (Eventually.of_forall fun _ => sq_nonneg _)
      (Eventually.of_forall fun _ hx => a.nested hij hx)
  · intro z j
    exact integral_nonneg fun _ => by positivity
  · intro x z hx N
    refine (shellMassBudget μ a.U a.measurable a.nested (d.v z) (d.sixth z) N).trans
      ((d.sobolev z).trans ?_)
    exact pow_le_pow_left₀ (mul_nonneg d.sobNonneg (norm_nonneg _))
      (mul_le_mul_of_nonneg_left hx.2 d.sobNonneg) _
  · intro x z hx j
    obtain ⟨hi, hwk⟩ := a.pairing x z hx.1 j
    have h := weakEndEstimate μ (a.U j \ a.U (j+1)) (a.U (j+1))
      (d.v z) (a.θ j) (d.dv z) (a.dθ j) (d.diffusion x) hell (a.radPos j) hvol
      (MeasurableSet.diff (a.measurable j) (a.measurable (j+1))) (a.measurable (j+1)) (a.finite j)
      (a.volumeGrowth j) (d.vMeas z) (d.sixth z) (a.dθMeas j) (a.decay j)
      (a.support j) (a.one j) (d.elliptic x z) (a.upper x) (a.cutoffEnergy z j)
      hi (hwk.trans (mul_le_mul_of_nonneg_left hx.2 (a.errorNonneg j)))
    let s := (∫ t in a.U j \ a.U (j+1), |d.v z t| ^ 6 ∂μ) ^ (1/3 : ℝ)
    have hs : 0 ≤ s := Real.rpow_nonneg (integral_nonneg fun _ => by positivity) _
    refine (mul_le_mul_of_nonneg_left h hw).trans ?_
    calc
      _ = R * s + L * (a.error j * Z) := by unfold R L s; ring
      _ ≤ (1 + L + R) * s + (1 + L + R) * (a.error j * Z) :=
        add_le_add (mul_le_mul_of_nonneg_right (by linarith) hs)
          (mul_le_mul_of_nonneg_right (by linarith) (mul_nonneg (a.errorNonneg j) hZ))
      _ = _ := (mul_add _ _ _).symm

end ExteriorFields

/-- Existence of a simultaneous scalar and height solution. The scalar
operator acts on S and the trial scalar is stored in a weaker space E.
The load receives the new scalar in S. The nonlinear height operator
uses only its image in E. Compactness and continuity of the resulting
iteration are conclusions of the proof. -/
theorem coupledSolve {S E H D M V V₀ : Type}
    [NormedAddCommGroup V₀] [InnerProductSpace ℝ V₀]
    [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    [NormedAddCommGroup S] [InnerProductSpace ℝ S] [CompleteSpace S]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    [NormedAddCommGroup D] [InnerProductSpace ℝ D] [CompleteSpace D]
    (e : S →L[ℝ] E) (he : IsCompactOperator e)
    (B K : E × H → S →L[ℝ] S) (f : E × H → S)
    (hk : ∀ x, IsCompactOperator (K x))
    (hc : ∀ z, Continuous (fun x => B x z + K x z))
    (hf : Continuous f) {R : ℝ} (hb : ∀ x, ‖f x‖ ≤ R)
    {ell : ℝ} (hell : 0 < ell) {μ : Measure M} (scalar : ScalarFields V₀ μ B K ell)
    {G : H → M → V} {W : E → M → V → V}
    (A : E → H → H) (form : HeightForm μ G W A)
    (source : (E × H) × S → D) (hs : Continuous source)
    (obs : H →L[ℝ] D)
    (fields : EndFields scalar f source obs) :
    ∃ z : S, ∃ h : H, B (e z, h) z + K (e z, h) z = f (e z, h) ∧
      A (e z) h = obs.adjoint (source ((e z, h), z)) ∧
      ‖z‖ ≤ ((ell + 1 + (scalar.estimates hell).constant) / ell) ^ 5 * R := by
  let clip := scalar.estimates hell
  obtain ⟨u, hu, hsol, hub⟩ := clippedScalarFamily B K f hk hc hf hb hell clip
  have hbound := (norm_nonneg _).trans (hub 0)
  let d := fields.estimates hell hbound
  have huPair (x) := And.intro (hsol x) (hub x)
  obtain ⟨G, hG, hresp⟩ := heightFormSelection form
  let y (x : E × H) := e (u x)
  let load (x : E × H) := source (x, u x)
  let r (x : E × H) := obs.adjoint (load x)
  have hy : Continuous y := e.continuous.comp hu
  have hr : Continuous r := obs.adjoint.continuous.comp (hs.comp (continuous_id.prodMk hu))
  have cy : TotallyBounded (range y) := compactOperatorRange e he u hub
  let cut (j : ℕ) := ((d.projection j).comp obs).adjoint
  have htrunc (x : E × H) (j : ℕ) :
      ‖r x - cut j (load x)‖ ^ 2 ≤ d.tail (u x) j := by
    unfold r cut
    rw [ContinuousLinearMap.adjoint_comp, d.symmetric j, ContinuousLinearMap.comp_apply,
        ← map_sub]
    have hj : ‖obs.adjoint‖ ≤ 1 := by
      rw [ContinuousLinearMap.adjoint.norm_map]
      exact d.contraction
    have hn (w : D) : ‖obs.adjoint w‖ ≤ ‖w‖ :=
      (obs.adjoint.le_opNorm w).trans (mul_le_of_le_one_left (norm_nonneg w) hj)
    exact (pow_le_pow_left₀ (norm_nonneg _) (hn _) 2).trans (d.truncation x _ (huPair x) j)
  have cr : TotallyBounded (range r) :=
    graphLoadCompact r load cut (fun j => compactAdjoint _ (d.compact j))
      (fun x => d.bounded x _ (huPair x))
      (fun x => d.tail (u x)) (fun x => d.shell (u x)) d.error d.positive
      (fun x => d.decreasing (u x)) (fun x => d.nonneg (u x))
      (fun x => d.summable x _ (huPair x)) d.vanishes
      (fun x => d.caccioppoli x _ (huPair x)) htrunc
  let T (x : E × H) := (y x, G (y x, r x))
  have hT : Continuous T := hy.prodMk (hG.comp (hy.prodMk hr))
  obtain ⟨x, hx⟩ := schauderCompactRange T hT (compactResponse y r G cy cr hG)
  have hx1 := congrArg Prod.fst hx
  have hp : (e (u x), x.2) = x := Prod.ext hx1 rfl
  have hh : G (e (u x), r x) = x.2 := congrArg Prod.snd hx
  refine ⟨u x, x.2, ?_, ?_, hub x⟩
  · rw [hp]
    exact hsol x
  · rw [hp]
    have hs' : A (e (u x)) (G (e (u x), r x)) = r x := hresp (e (u x), r x)
    rw [hh] at hs'
    exact hs'


end Penrose.FixedPoint

namespace Penrose.Rellich

open MeasureTheory

/-- A normalized nonnegative kernel with arbitrarily small spatial support.
The mass of the unnormalized cone is positive because it is positive at 0. -/
theorem localKernel (r : ℝ) (hr : 0 < r) :
    ∃ (φ : Chart3 → ℝ) (L : ℝ), Continuous φ ∧ HasCompactSupport φ ∧
      (∀ x, 0 ≤ φ x) ∧ (∫ x, φ x) = 1 ∧ (∀ x, r ≤ ‖x‖ → φ x = 0) ∧ 0 < L ∧
      (∀ x y, |φ x - φ y| ≤ L * dist x y) := by
  let k (x : Chart3) := max (r - ‖x‖) 0
  have hk : Continuous k := (continuous_const.sub continuous_norm).max continuous_const
  have hnonneg : 0 ≤ k := fun _ => le_max_right _ _
  have hzero (x : Chart3) (hx : r ≤ ‖x‖) : k x = 0 :=
    max_eq_right (sub_nonpos.mpr hx)
  have hcomp : HasCompactSupport k := by
    apply HasCompactSupport.intro (isCompact_closedBall (0 : Chart3) r)
    intro x hx
    rw [Metric.mem_closedBall, dist_zero_right] at hx
    exact hzero x (le_of_not_ge hx)
  have hcenter : k 0 ≠ 0 := by
    simpa [k, max_eq_left hr.le] using hr.ne'
  let m : ℝ := ∫ x, k x
  have hm : 0 < m := hk.integral_pos_of_hasCompactSupport_nonneg_nonzero hcomp hnonneg hcenter
  have hL : 0 < m⁻¹ := inv_pos.mpr hm
  refine ⟨fun x => m⁻¹ * k x, m⁻¹, continuous_const.mul hk,
    hcomp.mul_left (f := fun _ => m⁻¹), fun x => mul_nonneg hL.le (hnonneg x),
    ?_, ?_, hL, ?_⟩
  · rw [integral_const_mul]
    exact inv_mul_cancel₀ hm.ne'
  · intro x hx
    change m⁻¹ * k x = 0
    rw [hzero x hx, mul_zero]
  · intro x y
    rw [← mul_sub, abs_mul, abs_of_pos hL]
    apply mul_le_mul_of_nonneg_left _ hL.le
    calc
      |k x - k y| ≤ |(r - ‖x‖) - (r - ‖y‖)| := abs_max_sub_max_le_abs _ _ _
      _ = |‖y‖ - ‖x‖| := by rw [sub_sub_sub_cancel_left]
      _ ≤ ‖y - x‖ := abs_norm_sub_norm_le y x
      _ = dist x y := by rw [← dist_eq_norm, dist_comm]

end Penrose.Rellich

namespace Penrose.Rellich

open MeasureTheory Set Filter

/-- Integrate the derivative along the entire translated segment. Young's
inequality against the total increment gives the unit-interval square bound. -/
private theorem translateSegment (f : Chart3 → ℝ) (hf : ContDiff ℝ 1 f) (x z : Chart3) :
    (f (x + z) - f x) ^ 2 ≤
      ‖z‖ ^ 2 * ∫ t in Ioc (0 : ℝ) 1, ‖fderiv ℝ f (x + t • z)‖ ^ 2 := by
  let a := f (x + z) - f x
  let u (t : ℝ) := x + t • z
  let J (t : ℝ) := fderiv ℝ f (u t) z
  let E (t : ℝ) := ‖fderiv ℝ f (u t)‖ ^ 2
  have hu (t : ℝ) : HasDerivAt u z t := by
    simpa only [u, one_smul] using ((hasDerivAt_id' t).smul_const z).const_add x
  have huc : Continuous u := continuous_iff_continuousAt.mpr fun t => (hu t).continuousAt
  have hF := (contDiff_one_iff_fderiv.mp hf).2.comp huc
  have hJ : Continuous J := hF.clm_apply continuous_const
  have hE : Continuous E := hF.norm.pow 2
  have hd (t : ℝ) : HasDerivAt (f ∘ u) (J t) t :=
    ((contDiff_one_iff_fderiv.mp hf).1 (u t)).hasFDerivAt.comp_hasDerivAt t (hu t)
  have hi : (∫ t in (0 : ℝ)..1, J t) = a := by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := f ∘ u)
      (fun t _ => hd t) (hJ.intervalIntegrable _ _)]
    simp [u, a]
  have hleft : Continuous (fun t => 2 * a * J t) := continuous_const.mul hJ
  have hright : Continuous (fun t => a ^ 2 + ‖z‖ ^ 2 * E t) :=
    continuous_const.add (continuous_const.mul hE)
  have hpoint (t : ℝ) : 2 * a * J t ≤ a ^ 2 + ‖z‖ ^ 2 * E t := by
    have h := pow_le_pow_left₀ (norm_nonneg _) ((fderiv ℝ f (u t)).le_opNorm z) 2
    rw [Real.norm_eq_abs, sq_abs, mul_pow, mul_comm] at h
    change J t ^ 2 ≤ ‖z‖ ^ 2 * E t at h
    nlinarith only [h, sq_nonneg (a - J t)]
  have h := intervalIntegral.integral_mono (μ := volume) zero_le_one
    (hleft.intervalIntegrable _ _) (hright.intervalIntegrable _ _) hpoint
  rw [intervalIntegral.integral_const_mul, hi,
    intervalIntegral.integral_add (f := fun _ => a ^ 2) (g := fun t => ‖z‖ ^ 2 * E t)
      intervalIntegrable_const
      ((continuous_const.mul hE).intervalIntegrable _ _),
    intervalIntegral.integral_const, sub_zero, one_smul,
    intervalIntegral.integral_const_mul, intervalIntegral.integral_of_le zero_le_one] at h
  change a ^ 2 ≤ ‖z‖ ^ 2 * ∫ t in Ioc (0 : ℝ) 1, E t
  linarith only [h]

/-- The squared L² translation modulus of a compactly supported C¹ function
is bounded by its full derivative energy times the squared displacement. -/
theorem translateEnergy (f : Chart3 → ℝ) (hf : ContDiff ℝ 1 f)
    (hc : HasCompactSupport f) (z : Chart3) :
    (∫ x, (f (x + z) - f x) ^ 2) ≤ ‖z‖ ^ 2 * ∫ x, ‖fderiv ℝ f x‖ ^ 2 := by
  let E (x : Chart3) := ‖fderiv ℝ f x‖ ^ 2
  let B (x : Chart3) (t : ℝ) := E (x + t • z)
  let s := Ioc (0 : ℝ) 1
  have hE : Continuous E := (contDiff_one_iff_fderiv.mp hf).2.norm.pow 2
  have hEc : HasCompactSupport E :=
    (hc.fderiv ℝ).norm.comp_left (g := fun y : ℝ => y ^ 2) (by norm_num)
  have hi : Integrable E volume := hE.integrable_of_hasCompactSupport hEc
  have hB : Continuous (Function.uncurry B) :=
    hE.comp (continuous_fst.add (continuous_snd.smul continuous_const))
  have hprod : Integrable (Function.uncurry B) (volume.prod (volume.restrict s)) := by
    apply (integrable_prod_iff' hB.aestronglyMeasurable).mpr
    constructor
    · exact Eventually.of_forall fun t =>
        (measurePreserving_add_right volume (t • z)).integrable_comp_of_integrable hi
    · have he (t : ℝ) : (∫ x, ‖B x t‖) = ∫ x, ‖E x‖ :=
        integral_add_right_eq_self (fun x => ‖E x‖) (t • z)
      simp only [Function.uncurry_apply_pair, he]
      exact integrableOn_const (by simp [s, Real.volume_Ioc])
  calc
    _ ≤ ∫ x, ‖z‖ ^ 2 * ∫ t in s, B x t :=
      integral_mono_of_nonneg (Eventually.of_forall fun _ => sq_nonneg _)
        (hprod.integral_prod_left.const_mul _) (Eventually.of_forall fun x =>
          translateSegment f hf x z)
    _ = ‖z‖ ^ 2 * ∫ t in s, ∫ x, B x t := by
      rw [integral_const_mul, integral_integral_swap hprod]
    _ = ‖z‖ ^ 2 * ∫ x, E x := by
      have he (t : ℝ) : (∫ x, B x t) = ∫ x, E x := integral_add_right_eq_self E (t • z)
      simp_rw [he]
      rw [setIntegral_const]
      simp [s, Real.volume_real_Ioc]

end Penrose.Rellich

namespace Penrose.Rellich

open MeasureTheory

/-- A common L¹ bound on the inputs gives both a uniform Lipschitz constant
and a uniform bound for the regularized functions on the whole chart. -/
theorem kernelRegularity (f φ : Chart3 → ℝ) (hf : Continuous f) (hφ : Continuous φ)
    (hfc : HasCompactSupport f) (hφc : HasCompactSupport φ)
    {L B A : ℝ} (hL : 0 ≤ L) (hB : 0 ≤ B)
    (hlip : ∀ x y, |φ x - φ y| ≤ L * dist x y) (hmax : ∀ x, |φ x| ≤ B)
    (hA : (∫ x, |f x|) ≤ A) :
    (∀ x y : Chart3, |(∫ z, φ z * f (x + z)) - (∫ z, φ z * f (y + z))| ≤
      L * A * dist x y) ∧
      ∀ x : Chart3, |∫ z, φ z * f (x + z)| ≤ B * A := by
  have hfi : Integrable f := hf.integrable_of_hasCompactSupport hfc
  have shifted (x : Chart3) :
      (∫ z, φ z * f (x + z)) = ∫ u, φ (u - x) * f u := by
    simpa only [add_sub_cancel_left] using
      (integral_add_left_eq_self (μ := volume) (fun u => φ (u - x) * f u) x)
  have hi (x : Chart3) : Integrable (fun u => φ (u - x) * f u) :=
    ((hφ.comp (continuous_id.sub continuous_const)).mul hf).integrable_of_hasCompactSupport
      (hfc.mul_left (f := fun u => φ (u - x)))
  constructor
  · intro x y
    rw [shifted x, shifted y, ← integral_sub (hi x) (hi y)]
    calc
      _ ≤ ∫ u, |φ (u - x) * f u - φ (u - y) * f u| := abs_integral_le_integral_abs
      _ ≤ ∫ u, (L * dist x y) * |f u| := by
        refine integral_mono ((hi x).sub (hi y)).abs (hfi.abs.const_mul _) ?_
        intro u
        dsimp only
        rw [← sub_mul, abs_mul]
        exact mul_le_mul_of_nonneg_right
          (by simpa only [dist_sub_left] using hlip (u - x) (u - y)) (abs_nonneg _)
      _ ≤ L * A * dist x y := by
        rw [integral_const_mul, mul_right_comm L A]
        exact mul_le_mul_of_nonneg_left hA (mul_nonneg hL dist_nonneg)
  · intro x
    have hp : Integrable (fun z => φ z * f (x + z)) :=
      (hφ.mul (hf.comp (continuous_const.add continuous_id))).integrable_of_hasCompactSupport
        (hφc.mul_right (f' := fun z => f (x + z)))
    calc
      _ ≤ ∫ z, |φ z * f (x + z)| := abs_integral_le_integral_abs
      _ ≤ ∫ z, B * |f (x + z)| := by
        refine integral_mono hp.abs ((hfi.abs.comp_add_left x).const_mul B) ?_
        intro z
        dsimp only
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_right (hmax z) (abs_nonneg _)
      _ ≤ B * A := by
        rw [integral_const_mul, integral_add_left_eq_self (fun u => |f u|) x]
        exact mul_le_mul_of_nonneg_left hA hB

/-- A compactly supported continuous kernel is bounded on the whole chart. -/
theorem kernelUniformBound (φ : Chart3 → ℝ) (hφ : Continuous φ)
    (hφc : HasCompactSupport φ) : ∃ B : ℝ, 0 ≤ B ∧ ∀ x, |φ x| ≤ B := by
  obtain ⟨C, hC⟩ := hφc.exists_bound_of_continuousOn hφ.continuousOn
  refine ⟨max 0 C, le_max_left _ _, fun x => ?_⟩
  by_cases hx : x ∈ tsupport φ
  · exact (Real.norm_eq_abs _).symm.le.trans ((hC x hx).trans (le_max_right _ _))
  · rw [image_eq_zero_of_notMem_tsupport hx, abs_zero]
    exact le_max_left _ _

/-- Continuity of the smoothed function follows from its global
Lipschitz estimate using the actual L¹ mass of the input. -/
theorem kernelContinuous (f φ : Chart3 → ℝ) (hf : Continuous f) (hφ : Continuous φ)
    (hfc : HasCompactSupport f) (hφc : HasCompactSupport φ)
    {L : ℝ} (hL : 0 ≤ L) (hlip : ∀ x y, |φ x - φ y| ≤ L * dist x y) :
    Continuous (fun x : Chart3 => ∫ z, φ z * f (x + z)) := by
  obtain ⟨B, hB, hmax⟩ := kernelUniformBound φ hφ hφc
  let A : ℝ := ∫ x, |f x|
  have hA : 0 ≤ A := integral_nonneg (fun x => abs_nonneg (f x))
  have h := (kernelRegularity f φ hf hφ hfc hφc hL hB hlip hmax (A := A) le_rfl).1
  apply LipschitzWith.continuous (K := ⟨L * A, mul_nonneg hL hA⟩)
  apply LipschitzWith.of_dist_le_mul
  intro x y
  rw [Real.dist_eq]
  exact h x y

end Penrose.Rellich

namespace Penrose.Rellich

open MeasureTheory Set Filter

private theorem tangentSquare (b t y w : ℝ) (hw : 0 ≤ w) :
    2 * (b - y) * (w * t) + (y ^ 2 - b ^ 2) * w ≤ w * (t - y) ^ 2 := by
  have hs := mul_nonneg hw (sq_nonneg (t - b))
  linarith only [hs]

private theorem weightedVariance {M : Type*} [MeasurableSpace M] (μ : Measure M)
    (g φ : M → ℝ) (y : ℝ) (hn : ∀ z, 0 ≤ φ z)
    (hunit : (∫ z, φ z ∂μ) = 1)
    (hi : Integrable φ μ) (hgi : Integrable (fun z => φ z * g z) μ)
    (hsqi : Integrable (fun z => φ z * (g z - y) ^ 2) μ) :
    (y - ∫ z, φ z * g z ∂μ) ^ 2 ≤ ∫ z, φ z * (g z - y) ^ 2 ∂μ := by
  let b := ∫ z, φ z * g z ∂μ
  have h1 := hgi.const_mul (2 * (b - y))
  have h2 := hi.const_mul (y ^ 2 - b ^ 2)
  have hle : (∫ z, 2 * (b - y) * (φ z * g z) + (y ^ 2 - b ^ 2) * φ z ∂μ) ≤
      ∫ z, φ z * (g z - y) ^ 2 ∂μ :=
    integral_mono (h1.add h2) hsqi (fun z => tangentSquare b (g z) y (φ z) (hn z))
  rw [integral_add h1 h2, integral_const_mul, integral_const_mul, hunit] at hle
  change (y - b) ^ 2 ≤ _
  exact (show (y - b) ^ 2 = 2 * (b - y) * b + (y ^ 2 - b ^ 2) * 1 by ring).trans_le hle

/-- A unit-mass nonnegative kernel bounds the pointwise approximation
error by the weighted mean of the squared translation errors. -/
private theorem kernelPointwiseError (f φ : Chart3 → ℝ)
    (hf : Continuous f) (hφ : Continuous φ) (hcφ : HasCompactSupport φ)
    (hn : ∀ z, 0 ≤ φ z) (hunit : (∫ z, φ z) = 1) (x : Chart3) :
    (f x - ∫ z, φ z * f (x + z)) ^ 2 ≤ ∫ z, φ z * (f (x + z) - f x) ^ 2 := by
  have ht : Continuous (fun z => f (x + z)) := hf.comp (continuous_const.add continuous_id)
  have hd : Continuous (fun z => (f (x + z) - f x) ^ 2) := (ht.sub continuous_const).pow 2
  apply weightedVariance volume (fun z => f (x + z)) φ (f x) hn hunit
  · exact hφ.integrable_of_hasCompactSupport hcφ
  · exact (hφ.mul ht).integrable_of_hasCompactSupport
      (hcφ.mul_right (f' := fun z => f (x + z)))
  · exact (hφ.mul hd).integrable_of_hasCompactSupport
      (hcφ.mul_right (f' := fun z => (f (x + z) - f x) ^ 2))

/-- Compactness in the two variables follows since a nonzero difference
requires x or x + z to lie in the support of f and z in that of φ. -/
private theorem kernelJointIntegrable (f φ : Chart3 → ℝ)
    (hf : Continuous f) (hcf : HasCompactSupport f)
    (hφ : Continuous φ) (hcφ : HasCompactSupport φ) :
    Integrable (Function.uncurry (fun x z => φ z * (f (x + z) - f x) ^ 2))
      ((volume : Measure Chart3).prod (volume : Measure Chart3)) := by
  let shift : Chart3 × Chart3 → Chart3 := fun p => p.1 - p.2
  let K := shift '' (tsupport f ×ˢ tsupport φ)
  have hK : IsCompact K := (hcf.prod hcφ).image (continuous_fst.sub continuous_snd)
  have hcont : Continuous (Function.uncurry (fun x z => φ z * (f (x + z) - f x) ^ 2)) :=
    (hφ.comp continuous_snd).mul
      (((hf.comp (continuous_fst.add continuous_snd)).sub (hf.comp continuous_fst)).pow 2)
  apply hcont.integrable_of_hasCompactSupport
  apply HasCompactSupport.intro ((hcf.union hK).prod hcφ)
  rintro ⟨x, z⟩ hxz
  change φ z * (f (x + z) - f x) ^ 2 = 0
  by_cases hz : z ∈ tsupport φ
  · have hx : x ∉ tsupport f := fun h => hxz ⟨Or.inl h, hz⟩
    have hsum : x + z ∉ tsupport f := by
      intro h
      have hxK : x ∈ K := ⟨(x + z, z), ⟨h, hz⟩, add_sub_cancel_right x z⟩
      exact hxz ⟨Or.inr hxK, hz⟩
    simp [image_eq_zero_of_notMem_tsupport hx, image_eq_zero_of_notMem_tsupport hsum]
  · rw [image_eq_zero_of_notMem_tsupport hz, zero_mul]

/-- The squared error is integrable on the entire chart, so a compact
restriction has mass bounded by its full-space integral. -/
theorem kernelErrorIntegrable (f φ : Chart3 → ℝ)
    (hf : Continuous f) (hcf : HasCompactSupport f)
    (hφ : Continuous φ) (hcφ : HasCompactSupport φ)
    (hn : ∀ z, 0 ≤ φ z) (hunit : (∫ z, φ z) = 1) :
    Integrable (fun x => (f x - ∫ z, φ z * f (x + z)) ^ 2) := by
  have hcont : Continuous (Function.uncurry (fun x z => φ z * f (x + z))) :=
    (hφ.comp continuous_snd).mul (hf.comp (continuous_fst.add continuous_snd))
  have hmean : StronglyMeasurable (fun x => ∫ z, φ z * f (x + z)) :=
    hcont.stronglyMeasurable.integral_prod_right
  have hmeas : AEStronglyMeasurable (fun x => (f x - ∫ z, φ z * f (x + z)) ^ 2) volume :=
    ((hf.stronglyMeasurable.sub hmean).pow 2).aestronglyMeasurable
  have hj := kernelJointIntegrable f φ hf hcf hφ hcφ
  apply hj.integral_prod_left.mono' hmeas
  filter_upwards with x
  rw [Real.norm_of_nonneg (sq_nonneg _)]
  exact kernelPointwiseError f φ hf hφ hcφ hn hunit x

/-- A nonnegative kernel of unit mass supported at distance at most r
has squared L² approximation error at most r² times the translation
energy constant. -/
theorem kernelError (f φ : Chart3 → ℝ)
    (hf : Continuous f) (hcf : HasCompactSupport f)
    (hφ : Continuous φ) (hcφ : HasCompactSupport φ)
    (hn : ∀ z, 0 ≤ φ z) (hunit : (∫ z, φ z) = 1)
    {r C : ℝ} (hr : 0 < r) (hC : 0 ≤ C)
    (hsupp : ∀ z, r ≤ ‖z‖ → φ z = 0)
    (htrans : ∀ z : Chart3, (∫ x, (f (x + z) - f x) ^ 2) ≤ ‖z‖ ^ 2 * C) :
    (∫ x, (f x - ∫ z, φ z * f (x + z)) ^ 2) ≤ r ^ 2 * C := by
  have hj := kernelJointIntegrable f φ hf hcf hφ hcφ
  have hφi : Integrable φ := hφ.integrable_of_hasCompactSupport hcφ
  have herr := kernelErrorIntegrable f φ hf hcf hφ hcφ hn hunit
  calc
    _ ≤ ∫ x, ∫ z, φ z * (f (x + z) - f x) ^ 2 :=
      integral_mono herr hj.integral_prod_left (kernelPointwiseError f φ hf hφ hcφ hn hunit)
    _ = ∫ z, ∫ x, φ z * (f (x + z) - f x) ^ 2 := integral_integral_swap hj
    _ ≤ ∫ z, φ z * (r ^ 2 * C) := by
      apply integral_mono hj.integral_prod_right (hφi.mul_const (r ^ 2 * C))
      intro z
      change (∫ x, φ z * (f (x + z) - f x) ^ 2) ≤ φ z * (r ^ 2 * C)
      rw [integral_const_mul]
      by_cases hz : r ≤ ‖z‖
      · simp [hsupp z hz]
      · have hsq : ‖z‖ ^ 2 ≤ r ^ 2 := by
          rw [sq_le_sq, abs_of_nonneg (norm_nonneg _), abs_of_pos hr]
          exact (lt_of_not_ge hz).le
        exact mul_le_mul_of_nonneg_left
          ((htrans z).trans (mul_le_mul_of_nonneg_right hsq hC)) (hn z)
    _ = r ^ 2 * C := by rw [integral_mul_const, hunit, one_mul]

end Penrose.Rellich

namespace Penrose.Rellich

open Metric Set

/-- On a compact set, uniformly bounded functions with a common Lipschitz
constant have a finite uniform net drawn from the family itself. -/
theorem sampleNet {X Y : Type} [MetricSpace Y] (K : Set Y) (hc : IsCompact K)
    (g : X → Y → ℝ) {L B : ℝ} (hL : 0 < L)
    (hLip : ∀ i x y, |g i x - g i y| ≤ L * dist x y)
    (hb : ∀ i, ∀ x ∈ K, |g i x| ≤ B) (ε : ℝ) (hε : 0 < ε) :
    ∃ s : Set X, s.Finite ∧ ∀ i, ∃ j ∈ s, ∀ x ∈ K, |g i x - g j x| < ε := by
  classical
  have hδ : 0 < ε / 3 := by linarith
  obtain ⟨T, hTK, hT, hcover⟩ := hc.finite_cover_balls (div_pos hδ hL)
  let _ : Fintype ↥T := hT.fintype
  let samples (i : X) (t : ↥T) := g i t.val
  have hbox : Set.range samples ⊆ Icc (fun _ : ↥T => -B) (fun _ => B) := by
    rintro _ ⟨i, rfl⟩
    exact ⟨fun t => (abs_le.mp (hb i _ (hTK t.property))).1,
      fun t => (abs_le.mp (hb i _ (hTK t.property))).2⟩
  have htot : TotallyBounded (Set.range samples) := isCompact_Icc.totallyBounded.subset hbox
  obtain ⟨U, hUr, hU, hnet⟩ := finite_approx_of_totallyBounded htot _ hδ
  let _ : Fintype ↥U := hU.fintype
  have hrep (w : ↥U) : ∃ i, samples i = w.val := hUr w.property
  choose rep hrep using hrep
  refine ⟨Set.range rep, Set.finite_range rep, ?_⟩
  intro i
  obtain ⟨v, hv, hiv⟩ := mem_iUnion₂.mp (hnet (Set.mem_range_self i))
  let w : ↥U := ⟨v, hv⟩
  let j := rep w
  have hclose : dist (samples i) (samples j) < ε / 3 := by
    rw [show samples j = v from hrep w]
    exact mem_ball.mp hiv
  refine ⟨j, Set.mem_range_self w, ?_⟩
  intro x hx
  obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.mp (hcover hx)
  have hscale : L * dist x t < ε / 3 := by
    rw [mul_comm]
    exact (lt_div_iff₀ hL).mp (mem_ball.mp hxt)
  have hsample : dist (g i t) (g j t) < ε / 3 :=
    (dist_le_pi_dist (samples i) (samples j) ⟨t, ht⟩).trans_lt hclose
  have hlocal (k : X) : dist (g k x) (g k t) < ε / 3 := by
    rw [Real.dist_eq]
    exact (hLip k x t).trans_lt hscale
  rw [← Real.dist_eq]
  refine (dist_triangle4_right (g i x) (g j x) (g i t) (g j t)).trans_lt ?_
  linarith only [hlocal i, hlocal j, hsample]

end Penrose.Rellich

namespace Penrose.Rellich

/-- Choose one representative for each attained tuple of approximants.
The factor two in the triangle bound allows squared distances. -/
theorem commonNet {I X : Type} [Fintype I] (d : I → X → X → ℝ)
    (hs : ∀ i x y, d i x y = d i y x)
    (ht : ∀ i x y z, d i x z ≤ 2 * (d i x y + d i y z))
    (hnet : ∀ i, ∀ ε : ℝ, 0 < ε → ∃ s : Set X, s.Finite ∧ ∀ x, ∃ y ∈ s, d i x y < ε)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ s : Set X, s.Finite ∧ ∀ x, ∃ y ∈ s, ∀ i, d i x y < ε := by
  classical
  have hsmall : 0 < ε / 4 := by linarith
  let S (i : I) := Classical.choose (hnet i (ε / 4) hsmall)
  have hS (i : I) : (S i).Finite ∧ ∀ x, ∃ y ∈ S i, d i x y < ε / 4 :=
    Classical.choose_spec (hnet i (ε / 4) hsmall)
  let _ : ∀ i, Fintype ↥(S i) := fun i => (hS i).1.fintype
  have close (x : X) (i : I) : ∃ y : S i, d i x y < ε / 4 := by
    obtain ⟨y, hy, hd⟩ := (hS i).2 x
    exact ⟨⟨y, hy⟩, hd⟩
  let code (x : X) (i : I) : S i := Classical.choose (close x i)
  have approx (x : X) (i : I) : d i x (code x i) < ε / 4 :=
    Classical.choose_spec (close x i)
  let rep (z : Set.range code) : X := Classical.choose z.property
  have realizes (z : Set.range code) : code (rep z) = z.val :=
    Classical.choose_spec z.property
  refine ⟨Set.range rep, Set.finite_range rep, ?_⟩
  intro x
  let z : Set.range code := ⟨code x, x, rfl⟩
  refine ⟨rep z, ⟨z, rfl⟩, ?_⟩
  intro i
  have same : code (rep z) i = code x i := congrFun (realizes z) i
  have hy := approx (rep z) i
  rw [same, hs i (rep z)] at hy
  exact (ht i x (code x i) (rep z)).trans_lt (by linarith only [approx x i, hy])

end Penrose.Rellich

namespace Penrose.Rellich

open MeasureTheory Filter Set
open scoped Topology

variable {M : Type*} [MeasurableSpace M] {μ : Measure M}

private theorem tailExponents : Real.HolderConjugate (3 / 2) 3 := by
  rw [Real.holderConjugate_iff]
  norm_num

private theorem squareRpowThree (x : ℝ) : (x ^ 2) ^ (3 : ℝ) = |x| ^ 6 := by
  rw [← sq_abs x, show (3 : ℝ) = ((3 : ℕ) : ℝ) by norm_num, Real.rpow_natCast, ← pow_mul]

private theorem weightedPairLp {ω z : M → ℝ} (hz : Measurable z)
    (h6 : Integrable (fun t => |z t| ^ 6) μ)
    (hw : Measurable ω) (hn : ∀ t, 0 ≤ ω t)
    (hω : Integrable (fun t => ω t ^ (3 / 2 : ℝ)) μ) :
    MemLp ω (ENNReal.ofReal (3 / 2)) μ ∧
      MemLp (fun t => z t ^ 2) (ENNReal.ofReal 3) μ := by
  constructor
  · apply (integrable_norm_rpow_iff hw.aestronglyMeasurable
      (ENNReal.ofReal_ne_zero_iff.mpr (by norm_num : (0 : ℝ) < 3 / 2))
      ENNReal.ofReal_ne_top).mp
    simp only [Real.norm_of_nonneg (hn _), ENNReal.toReal_ofReal (by norm_num : (0 : ℝ) ≤ 3 / 2)]
    exact hω
  · apply (integrable_norm_rpow_iff (hz.pow_const (2 : ℕ)).aestronglyMeasurable
      (ENNReal.ofReal_ne_zero_iff.mpr (by norm_num : (0 : ℝ) < 3))
      ENNReal.ofReal_ne_top).mp
    simp only [Real.norm_of_nonneg (sq_nonneg _),
      ENNReal.toReal_ofReal (by norm_num : (0 : ℝ) ≤ 3), squareRpowThree]
    exact h6

/-- A weight in L^(3/2) gives a finite weighted square integral
for every function in L⁶, on a measure space of arbitrary volume. -/
theorem weightedSquareIntegrable {ω z : M → ℝ} (hz : Measurable z)
    (h6 : Integrable (fun t => |z t| ^ 6) μ)
    (hw : Measurable ω) (hn : ∀ t, 0 ≤ ω t)
    (hω : Integrable (fun t => ω t ^ (3 / 2 : ℝ)) μ) :
    Integrable (fun t => ω t * z t ^ 2) μ := by
  obtain ⟨h₁, h₂⟩ := weightedPairLp hz h6 hw hn hω
  let _ := tailExponents.ennrealOfReal
  exact h₁.integrable_mul h₂

/-- The full L⁶ norm controls the weighted L² error on each exterior.
Only the weight is restricted on the right hand side. -/
theorem weightedTailBound {ω z : M → ℝ} (hz : Measurable z)
    (h6 : Integrable (fun t => |z t| ^ 6) μ)
    (hw : Measurable ω) (hn : ∀ t, 0 ≤ ω t)
    (hω : Integrable (fun t => ω t ^ (3 / 2 : ℝ)) μ) (s : Set M) :
    (∫ t in s, ω t * z t ^ 2 ∂μ) ≤
      (∫ t in s, ω t ^ (3 / 2 : ℝ) ∂μ) ^ (2 / 3 : ℝ) *
        (∫ t, |z t| ^ 6 ∂μ) ^ (1 / 3 : ℝ) := by
  obtain ⟨h₁, h₂⟩ := weightedPairLp hz h6 hw hn hω
  have hh := integral_mul_le_Lp_mul_Lq_of_nonneg tailExponents
    (Eventually.of_forall hn) (Eventually.of_forall fun t => sq_nonneg (z t))
    (h₁.restrict s) (h₂.restrict s)
  simp only [squareRpowThree, show (1 : ℝ) / (3 / 2) = 2 / 3 by norm_num] at hh
  have h6pos : ∀ t, 0 ≤ |z t| ^ 6 := fun t => pow_nonneg (abs_nonneg _) _
  have htail := setIntegral_le_integral (s := s) h6 (Eventually.of_forall h6pos)
  exact hh.trans (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (integral_nonneg h6pos) htail (by norm_num))
    (Real.rpow_nonneg (integral_nonneg fun t => Real.rpow_nonneg (hn t) _) _))

/-- On decreasing measurable exteriors which eventually miss almost every
point, the weight factor in the L⁶ to weighted L² estimate tends to zero. -/
theorem tailWeightTendsto {ω : M → ℝ} (hω : Integrable (fun t => ω t ^ (3 / 2 : ℝ)) μ)
    (s : ℕ → Set M) (hs : ∀ n, MeasurableSet (s n)) (ha : Antitone s)
    (he : ∀ᵐ t ∂μ, ∃ n, t ∉ s n) :
    Tendsto (fun n => (∫ t in s n, ω t ^ (3 / 2 : ℝ) ∂μ) ^ (2 / 3 : ℝ)) atTop (𝓝 0) := by
  let f (t : M) := ω t ^ (3 / 2 : ℝ)
  have hlim : ∀ᵐ t ∂μ, Tendsto (fun n => (s n).indicator f t) atTop (𝓝 0) := by
    filter_upwards [he] with t ht
    obtain ⟨k, hk⟩ := ht
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop k] with n hnk
    exact (indicator_of_notMem (fun hn => hk (ha hnk hn)) f).symm
  have hbound (n : ℕ) : ∀ᵐ t ∂μ, ‖(s n).indicator f t‖ ≤ ‖f t‖ := by
    filter_upwards with t
    by_cases h : t ∈ s n <;> simp [h]
  have h := tendsto_integral_of_dominated_convergence (μ := μ)
    (F := fun n => (s n).indicator f) (f := fun _ => (0 : ℝ)) (fun t => ‖f t‖)
    (fun n => (hω.indicator (hs n)).aestronglyMeasurable) hω.norm hbound hlim
  simp only [integral_indicator (hs _), integral_zero] at h
  exact h.rpow_const_nhds_zero (by norm_num : (0 : ℝ) < 2 / 3)

end Penrose.Rellich

namespace Penrose.Rellich

/-- A dense family remains dense inside the open unit ball when restricted
to members of norm strictly less than one. -/
theorem denseSmoothBall {S X : Type} [NormedAddCommGroup S] (core : X → S)
    (hd : DenseRange core) :
    Metric.ball (0 : S) 1 ⊆ closure (Set.range (fun x : { x : X // ‖core x‖ < 1 } =>
      core x.1)) := by
  have hs : Metric.ball (0 : S) 1 ∩ Set.range core ⊆
      Set.range (fun x : { x : X // ‖core x‖ < 1 } => core x.1) := by
    rintro _ ⟨hx, x, rfl⟩
    exact ⟨⟨x, by simpa only [Metric.mem_ball, dist_zero_right] using hx⟩, rfl⟩
  intro y hy
  exact closure_mono hs (Metric.isOpen_ball.inter_closure ⟨hy, hd y⟩)

/-- Total boundedness of the image on a dense core of the open unit ball
suffices for compactness on the whole normed domain. -/
theorem compactOnDenseBall {S E X : Type} [NormedAddCommGroup S] [NormedSpace ℝ S]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (T : S →L[ℝ] E) (core : X → S) (hd : DenseRange core)
    (ht : TotallyBounded (Set.range (fun x : { x : X // ‖core x‖ < 1 } => T (core x.1)))) :
    IsCompactOperator T := by
  let A := Set.range (fun x : { x : X // ‖core x‖ < 1 } => core x.1)
  have hA : TotallyBounded (T '' A) := by
    apply ht.subset
    rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    exact ⟨x, rfl⟩
  have hsub : T '' Metric.ball (0 : S) 1 ⊆ closure (T '' A) :=
    (Set.image_mono (denseSmoothBall core hd)).trans
      (image_closure_subset_closure_image T.continuous)
  apply (isCompactOperator_iff_isCompact_closure_image_ball T.toLinearMap one_pos).mpr
  exact isCompact_iff_totallyBounded_isComplete.mpr
    ⟨(hA.closure.subset hsub).closure, isClosed_closure.isComplete⟩

end Penrose.Rellich

namespace Penrose.Rellich

open MeasureTheory Filter Set
open scoped Topology

variable {M X : Type*} [MeasurableSpace M] {μ : Measure M} {ω : M → ℝ}

private theorem weightedDifferenceMajorant {w : ℝ} (hw : 0 ≤ w) (a b : ℝ) :
    w * (a - b) ^ 2 ≤ 2 * (w * a ^ 2 + w * b ^ 2) := by
  nlinarith only [mul_nonneg hw (sq_nonneg (a + b))]

/-- Integrability of the weighted squared distance between any two
members of an L⁶ family. A uniform norm bound is unnecessary here. -/
theorem weightedDifferenceIntegrable (z : X → M → ℝ)
    (hz : ∀ x, Measurable (z x)) (h6 : ∀ x, Integrable (fun t => |z x t| ^ 6) μ)
    (hw : Measurable ω) (hn : ∀ t, 0 ≤ ω t)
    (hω : Integrable (fun t => ω t ^ (3 / 2 : ℝ)) μ) (x y : X) :
    Integrable (fun t => ω t * (z x t - z y t) ^ 2) μ := by
  have hi (u : X) := weightedSquareIntegrable (hz u) (h6 u) hw hn hω
  apply (((hi x).add (hi y)).const_mul 2).mono'
    (hw.mul (((hz x).sub (hz y)).pow_const (2 : ℕ))).aestronglyMeasurable
  filter_upwards with t
  change ‖ω t * (z x t - z y t) ^ 2‖ ≤ 2 * (ω t * z x t ^ 2 + ω t * z y t ^ 2)
  rw [Real.norm_of_nonneg (mul_nonneg (hn t) (sq_nonneg _))]
  exact weightedDifferenceMajorant (hn t) (z x t) (z y t)

/-- A single exterior makes every pairwise weighted square integral small.
The uniform bound is on sixth moments with respect to the original measure. -/
theorem uniformWeightedTail (z : X → M → ℝ) {B : ℝ}
    (hz : ∀ x, Measurable (z x)) (h6 : ∀ x, Integrable (fun t => |z x t| ^ 6) μ)
    (hB : ∀ x, (∫ t, |z x t| ^ 6 ∂μ) ≤ B)
    (hw : Measurable ω) (hn : ∀ t, 0 ≤ ω t)
    (hω : Integrable (fun t => ω t ^ (3 / 2 : ℝ)) μ)
    (U : ℕ → Set M) (hs : ∀ n, MeasurableSet (U n)) (ha : Antitone U)
    (he : ∀ᵐ t ∂μ, ∃ n, t ∉ U n) :
    ∀ ε : ℝ, 0 < ε → ∃ n : ℕ, ∀ x y : X,
      (∫ t in U n, ω t * (z x t - z y t) ^ 2 ∂μ) ≤ ε := by
  intro ε hε
  let R (n : ℕ) :=
    (∫ t in U n, ω t ^ (3 / 2 : ℝ) ∂μ) ^ (2 / 3 : ℝ) * B ^ (1 / 3 : ℝ)
  have hlim : Tendsto (fun n => 4 * R n) atTop (𝓝 0) := by
    simpa only [R, zero_mul, mul_zero] using
      ((tailWeightTendsto hω U hs ha he).mul_const (B ^ (1 / 3 : ℝ))).const_mul 4
  obtain ⟨n, hsmall⟩ := (hlim.eventually_lt_const hε).exists
  have hbound (x : X) : (∫ t in U n, ω t * z x t ^ 2 ∂μ) ≤ R n := by
    apply (weightedTailBound (hz x) (h6 x) hw hn hω (U n)).trans
    exact mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow (integral_nonneg fun _ => pow_nonneg (abs_nonneg _) _) (hB x)
        (by norm_num))
      (Real.rpow_nonneg (integral_nonneg fun t => Real.rpow_nonneg (hn t) _) _)
  refine ⟨n, fun x y => ?_⟩
  have hi (u : X) : IntegrableOn (fun t => ω t * z u t ^ 2) (U n) μ :=
    (weightedSquareIntegrable (hz u) (h6 u) hw hn hω).integrableOn
  have hdiff := (weightedDifferenceIntegrable z hz h6 hw hn hω x y).integrableOn (s := U n)
  calc
    _ ≤ ∫ t in U n, 2 * (ω t * z x t ^ 2 + ω t * z y t ^ 2) ∂μ :=
      integral_mono hdiff (((hi x).add (hi y)).const_mul 2)
        (fun t => weightedDifferenceMajorant (hn t) (z x t) (z y t))
    _ ≤ ε := by
      rw [integral_const_mul, integral_add (hi x) (hi y)]
      linarith only [hbound x, hbound y, hsmall]

end Penrose.Rellich

namespace Penrose.Rellich

open MeasureTheory Set

/-- Localizing a function to a chart gives global mass and energy bounds.
The values of f outside the compact chart region are unrestricted. -/
theorem localCutoffEnergy (J : Set Chart3) (χ f : Chart3 → ℝ)
    (hJ : IsCompact J) (hχ : ContDiff ℝ 1 χ) (hs : tsupport χ ⊆ J)
    (hf : ∀ x ∈ J, ContDiffAt ℝ 1 f x) {C A B : ℝ}
    (hχ₀ : ∀ x ∈ J, |χ x| ≤ 1) (hχ₁ : ∀ x ∈ J, ‖fderiv ℝ χ x‖ ≤ C)
    (hA : (∫ x in J, f x ^ 2) ≤ A)
    (hB : (∫ x in J, ‖fderiv ℝ f x‖ ^ 2) ≤ B) :
    HasCompactSupport (χ * f) ∧ ContDiff ℝ 1 (χ * f) ∧
    (∫ x, |(χ * f) x|) ≤ volume.real J + A ∧
    (∫ x, ‖fderiv ℝ (χ * f) x‖ ^ 2) ≤ 2 * (B + C ^ 2 * A) := by
  have hsub : tsupport (χ * f) ⊆ J := tsupport_mul_subset_left.trans hs
  have hc : HasCompactSupport (χ * f) := hJ.of_isClosed_subset (isClosed_tsupport _) hsub
  have hd : ContDiff ℝ 1 (χ * f) := by
    apply contDiff_iff_contDiffAt.mpr
    intro x
    by_cases hx : x ∈ J
    · exact (hχ.contDiffAt).mul (hf x hx)
    · exact (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
        (notMem_tsupport_iff_eventuallyEq.mp (fun h => hx (hsub h)))
  have hf₀ : ContinuousOn f J :=
    fun x hx => (hf x hx).continuousAt.continuousWithinAt
  have hf₁ : ContinuousOn (fderiv ℝ f) J :=
    fun x hx => ((hf x hx).continuousAt_fderiv one_ne_zero).continuousWithinAt
  have hfi : Integrable (fun x => f x ^ 2) (volume.restrict J) :=
    ContinuousOn.integrableOn_compact hJ (hf₀.pow 2)
  have hdi : Integrable (fun x => ‖fderiv ℝ f x‖ ^ 2) (volume.restrict J) :=
    ContinuousOn.integrableOn_compact hJ (hf₁.norm.pow 2)
  refine ⟨hc, hd, ?_, ?_⟩
  · have hconst : Integrable (fun _ : Chart3 => (1 : ℝ)) (volume.restrict J) :=
      integrableOn_const hJ.measure_ne_top
    have hu : IntegrableOn (fun x => |(χ * f) x|) J volume :=
      ContinuousOn.integrableOn_compact hJ hd.continuous.abs.continuousOn
    calc
      _ = ∫ x in J, |(χ * f) x| := by
        refine (setIntegral_eq_integral_of_forall_compl_eq_zero ?_).symm
        intro x hx
        rw [image_eq_zero_of_notMem_tsupport (show x ∉ tsupport (χ * f) from
          fun h => hx (hsub h)), abs_zero]
      _ ≤ ∫ x in J, 1 + f x ^ 2 := by
        refine setIntegral_mono_on hu (hconst.add hfi) hJ.measurableSet ?_
        intro x hx
        change |χ x * f x| ≤ 1 + f x ^ 2
        rw [abs_mul]
        have key := mul_le_mul_of_nonneg_right (hχ₀ x hx) (abs_nonneg (f x))
        nlinarith only [key, sq_nonneg (|f x| - 1), sq_abs (f x), sq_nonneg (f x)]
      _ ≤ volume.real J + A := by
        rw [integral_add hconst hfi, setIntegral_const, smul_eq_mul, mul_one]
        exact add_le_add_right hA _
  · have hu : IntegrableOn (fun x => ‖fderiv ℝ (χ * f) x‖ ^ 2) J volume :=
      ContinuousOn.integrableOn_compact hJ
        (((hd.continuous_fderiv one_ne_zero).norm.pow 2).continuousOn)
    have ht := hfi.const_mul (C ^ 2)
    calc
      _ = ∫ x in J, ‖fderiv ℝ (χ * f) x‖ ^ 2 := by
        refine (setIntegral_eq_integral_of_forall_compl_eq_zero ?_).symm
        intro x hx
        rw [fderiv_of_notMem_tsupport ℝ (show x ∉ tsupport (χ * f) from
          fun h => hx (hsub h)), norm_zero]
        norm_num
      _ ≤ ∫ x in J, 2 * (‖fderiv ℝ f x‖ ^ 2 + C ^ 2 * f x ^ 2) := by
        refine setIntegral_mono_on hu ((hdi.add ht).const_mul 2) hJ.measurableSet ?_
        intro x hx
        have hn : ‖fderiv ℝ (χ * f) x‖ ≤ ‖fderiv ℝ f x‖ + |f x| * C := by
          rw [fderiv_mul (hχ.differentiable one_ne_zero x) ((hf x hx).differentiableAt one_ne_zero)]
          refine (norm_add_le _ _).trans ?_
          rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs]
          exact add_le_add (mul_le_of_le_one_left (norm_nonneg _) (hχ₀ x hx))
            (mul_le_mul_of_nonneg_left (hχ₁ x hx) (abs_nonneg _))
        refine (pow_le_pow_left₀ (norm_nonneg _) hn 2).trans ?_
        have hsq : (|f x| * C) ^ 2 = C ^ 2 * f x ^ 2 := by
          rw [mul_pow, sq_abs, mul_comm]
        rw [← hsq]
        nlinarith only [sq_nonneg (‖fderiv ℝ f x‖ - |f x| * C)]
      _ ≤ 2 * (B + C ^ 2 * A) := by
        rw [integral_const_mul, integral_add hdi ht, integral_const_mul]
        exact mul_le_mul_of_nonneg_left
          (add_le_add hB (mul_le_mul_of_nonneg_left hA (sq_nonneg C))) (by norm_num)

end Penrose.Rellich

namespace Penrose.Rellich

open MeasureTheory Set Filter

/-- Control a weighted square integral on a compact chart patch by the
Euclidean square integral of its representatives. The two upper bounds
on density and weight are only needed on the given compact set. -/
theorem patchIntegral {M : Type*} [TopologicalSpace M] [T2Space M]
    [MeasurableSpace M] [BorelSpace M]
    (μ : Measure M) (e : OpenPartialHomeomorph M Chart3) (K : Set Chart3)
    (σ : Chart3 → ℝ) (ω u v : M → ℝ) (f g : Chart3 → ℝ) {D C : ℝ}
    (hK : IsCompact K) (hsub : K ⊆ e.target)
    (hvol : μ.restrict e.source = Measure.map e.symm
      ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y))))
    (hσ : Measurable σ) (hσ0 : ∀ y, 0 ≤ σ y) (hD : ∀ y ∈ K, σ y ≤ D)
    (hω : ∀ x, 0 ≤ ω x) (hC : ∀ y ∈ K, ω (e.symm y) ≤ C)
    (hint : IntegrableOn (fun x => ω x * (u x - v x) ^ 2) (e.source ∩ e ⁻¹' K) μ)
    (hf : Continuous f) (hg : Continuous g)
    (hfu : ∀ y ∈ K, f y = u (e.symm y)) (hgv : ∀ y ∈ K, g y = v (e.symm y)) :
    (∫ x in e.source ∩ e ⁻¹' K, ω x * (u x - v x) ^ 2 ∂μ) ≤
      D * C * (∫ y in K, (f y - g y) ^ 2) := by
  classical
  let S := e.source ∩ e ⁻¹' K
  let F (x : M) := ω x * (u x - v x) ^ 2
  let G (y : Chart3) := σ y * F (e.symm y)
  have hS : MeasurableSet S := by
    rw [show S = e.symm '' K from (e.symm_image_eq_source_inter_preimage hsub).symm]
    exact (hK.image_of_continuousOn (e.continuousOn_symm.mono hsub)).measurableSet
  have hm : AEMeasurable e.symm
      ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y))) :=
    (e.continuousOn_symm.aemeasurable e.open_target.measurableSet).mono_ac
      (withDensity_absolutelyContinuous _ _)
  have ha : AEStronglyMeasurable (S.indicator F) (μ.restrict e.source) :=
    (hint.integrable_indicator hS).aestronglyMeasurable.mono_measure Measure.restrict_le_self
  have hpoint (y : Chart3) (hy : y ∈ e.target) :
      (ENNReal.ofReal (σ y)).toReal • S.indicator F (e.symm y) = K.indicator G y := by
    rw [ENNReal.toReal_ofReal (hσ0 y), smul_eq_mul]
    have hmem : e.symm y ∈ S ↔ y ∈ K := by
      simp [S, e.map_target hy, e.right_inv hy]
    by_cases hk : y ∈ K
    · rw [indicator_of_mem (hmem.mpr hk), indicator_of_mem hk]
    · rw [indicator_of_notMem (mt hmem.mp hk), indicator_of_notMem hk, mul_zero]
  have hcomp : IntegrableOn (fun y => D * C * (f y - g y) ^ 2) K volume :=
    ContinuousOn.integrableOn_compact hK
      (continuous_const.mul ((hf.sub hg).pow 2)).continuousOn
  calc
    _ = ∫ x in e.source, S.indicator F x ∂μ := by
      rw [setIntegral_indicator hS, inter_eq_self_of_subset_right
        (show S ⊆ e.source from inter_subset_left)]
    _ = ∫ y in e.target, (ENNReal.ofReal (σ y)).toReal • S.indicator F (e.symm y) := by
      rw [hvol] at ha ⊢
      rw [integral_map hm ha]
      exact integral_withDensity_eq_integral_toReal_smul hσ.ennreal_ofReal
        (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top) _
    _ = ∫ y in e.target, K.indicator G y :=
      setIntegral_congr_fun e.open_target.measurableSet hpoint
    _ = ∫ y in K, G y := by
      rw [setIntegral_indicator hK.measurableSet, inter_eq_self_of_subset_right hsub]
    _ ≤ ∫ y in K, D * C * (f y - g y) ^ 2 := by
      apply setIntegral_mono_of_nonneg _ _ hcomp
      · intro y _
        exact mul_nonneg (hσ0 y) (mul_nonneg (hω _) (sq_nonneg _))
      · intro y hy
        change σ y * (ω (e.symm y) * (u (e.symm y) - v (e.symm y)) ^ 2) ≤
          D * C * (f y - g y) ^ 2
        rw [hfu y hy, hgv y hy, ← mul_assoc]
        exact mul_le_mul_of_nonneg_right
          (mul_le_mul (hD y hy) (hC y hy) (hω _) ((hσ0 y).trans (hD y hy))) (sq_nonneg _)
    _ = _ := integral_const_mul _ _

end Penrose.Rellich

namespace Penrose.Rellich

open Set Filter
open scoped Topology Manifold ContDiff

/-- Localize inside the target of a chart with a cutoff that is constant
on a compact neighborhood and has bounded first derivative. -/
theorem patchCutoff {M : Type*} [TopologicalSpace M]
    (e : OpenPartialHomeomorph M Chart3) (t : M) (ht : t ∈ e.source) :
    ∃ (K J : Set Chart3) (χ : Chart3 → ℝ) (L : ℝ),
      IsCompact K ∧ IsCompact J ∧ K ⊆ J ∧ J ⊆ e.target ∧
      t ∈ interior (e.source ∩ e ⁻¹' K) ∧ ContDiff ℝ 1 χ ∧ tsupport χ ⊆ J ∧
      (∀ y ∈ K, χ y = 1) ∧ (∀ y ∈ J, |χ y| ≤ 1) ∧
      (∀ y ∈ J, ‖fderiv ℝ χ y‖ ≤ L) := by
  obtain ⟨U, hoU, hU, hu, hK⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton e.open_target (singleton_subset_iff.mpr (e.map_source ht))
  obtain ⟨V, hoV, hV, hv, hJ⟩ :=
    exists_open_between_and_isCompact_closure hK e.open_target hu
  have hsep : Disjoint Vᶜ (closure U) := disjoint_left.mpr fun _ hx hy => hx (hV hy)
  obtain ⟨χ, hzero, hone, hrange⟩ := exists_contMDiffMap_zero_one_nhds_of_isClosed
    (n := 1) 𝓘(ℝ, Chart3) hoV.isClosed_compl hK.isClosed hsep
  have hχ : ContDiff ℝ 1 (χ : Chart3 → ℝ) := χ.contMDiff.contDiff
  obtain ⟨L, hL⟩ := hJ.exists_bound_of_continuousOn
    (contDiff_one_iff_fderiv.mp hχ).2.continuousOn
  refine ⟨closure U, closure V, χ, L, hK, hJ, hV.trans subset_closure, hv, ?_, hχ,
    ?_, ?_, ?_, hL⟩
  · have hn : closure U ∈ 𝓝 (e t) :=
      mem_of_superset (hoU.mem_nhds (singleton_subset_iff.mp hU)) subset_closure
    exact mem_interior_iff_mem_nhds.mpr
      (inter_mem (e.open_source.mem_nhds ht) ((e.continuousAt ht).preimage_mem_nhds hn))
  · intro y hy
    apply subset_closure
    by_contra hn
    have hlocal : ∀ᶠ x in 𝓝 y, χ x = 0 := hzero.filter_mono (nhds_le_nhdsSet hn)
    exact (notMem_tsupport_iff_eventuallyEq.mpr hlocal) hy
  · intro y hy
    exact (hone.filter_mono (nhds_le_nhdsSet hy)).self_of_nhds
  · intro y _
    exact (abs_of_nonneg (hrange y).1).trans_le (hrange y).2

end Penrose.Rellich

namespace Penrose.Rellich

open MeasureTheory Set Filter

/-- Transfer an upper bound from a compact coordinate patch back to the
whole manifold. The integrability of the density times the pullback is a
consequence of integrability on the manifold and the chart volume law. -/
theorem reversePatch {M : Type*} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]
    (μ : Measure M) (e : OpenPartialHomeomorph M Chart3) (J : Set Chart3)
    (σ : Chart3 → ℝ) (F : M → ℝ) (g : Chart3 → ℝ) {C : ℝ}
    (hJ : IsCompact J) (hsub : J ⊆ e.target)
    (hvol : μ.restrict e.source = Measure.map e.symm
      ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y))))
    (hσ : Measurable σ) (hσ0 : ∀ y, 0 ≤ σ y) (hF : Integrable F μ)
    (hn : ∀ t, 0 ≤ F t) (hc : 0 ≤ C) (hg : ContinuousOn g J)
    (hle : ∀ y ∈ J, g y ≤ C * (σ y * F (e.symm y))) :
    (∫ y in J, g y) ≤ C * ∫ t, F t ∂μ := by
  let G (y : Chart3) := σ y * F (e.symm y)
  let ν := (volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y))
  have hm : AEMeasurable e.symm ν :=
    (e.continuousOn_symm.aemeasurable e.open_target.measurableSet).mono_ac
      (withDensity_absolutelyContinuous _ _)
  have hmap : Integrable F (Measure.map e.symm ν) := by
    rw [← show μ.restrict e.source = Measure.map e.symm ν from hvol]
    exact hF.integrableOn
  have ht : ∀ᵐ y ∂volume.restrict e.target, ENNReal.ofReal (σ y) < ⊤ :=
    Eventually.of_forall fun _ => ENNReal.ofReal_lt_top
  have hG : IntegrableOn G e.target volume := by
    have hi := (integrable_withDensity_iff_integrable_smul' hσ.ennreal_ofReal ht).mp
      (hmap.comp_aemeasurable hm)
    simpa only [IntegrableOn, G, Function.comp_apply, ENNReal.toReal_ofReal (hσ0 _),
      smul_eq_mul] using hi
  have htotal : (∫ y in e.target, G y) = ∫ t in e.source, F t ∂μ := by
    rw [show μ.restrict e.source = Measure.map e.symm ν from hvol,
      integral_map hm hmap.aestronglyMeasurable]
    unfold ν
    rw [integral_withDensity_eq_integral_toReal_smul hσ.ennreal_ofReal ht]
    simp only [G, ENNReal.toReal_ofReal (hσ0 _), smul_eq_mul]
  have hmajor : Integrable (fun y => C * G y) (volume.restrict J) :=
    Integrable.const_mul (hG.mono_set hsub) C
  calc
    _ ≤ ∫ y in J, C * G y :=
      setIntegral_mono_on (hg.integrableOn_compact hJ) hmajor hJ.measurableSet hle
    _ = C * ∫ y in J, G y := integral_const_mul _ _
    _ ≤ C * ∫ y in e.target, G y := by
      apply mul_le_mul_of_nonneg_left _ hc
      exact integral_mono_measure (Measure.restrict_mono hsub le_rfl)
        (Eventually.of_forall fun y => mul_nonneg (hσ0 y) (hn _)) hG
    _ = C * ∫ t in e.source, F t ∂μ := by rw [htotal]
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (setIntegral_le_integral hF (Eventually.of_forall hn)) hc

end Penrose.Rellich

namespace Penrose.Rellich

open MeasureTheory Set Filter Metric
open scoped Topology

noncomputable section

/-- Squared distance of two chart representatives restricted to K. -/
def localSq (K : Set Chart3) (u v : Chart3 → ℝ) : ℝ :=
  ∫ x in K, (u x - v x) ^ 2

theorem localSq_symm (K : Set Chart3) (u v : Chart3 → ℝ) :
    localSq K u v = localSq K v u := by
  unfold localSq
  exact integral_congr_ae (Eventually.of_forall fun x => by dsimp; ring)

theorem localSq_triangle {K : Set Chart3} (hK : IsCompact K)
    {u v w : Chart3 → ℝ} (hu : Continuous u) (hv : Continuous v) (hw : Continuous w) :
    localSq K u w ≤ 2 * (localSq K u v + localSq K v w) := by
  have i₁ : IntegrableOn (fun t => (u t - v t)^2) K volume := ((hu.sub hv).pow 2).continuousOn.integrableOn_compact (μ := volume) hK
  have i₂ : IntegrableOn (fun t => (v t - w t)^2) K volume := ((hv.sub hw).pow 2).continuousOn.integrableOn_compact (μ := volume) hK
  have i₃ : IntegrableOn (fun t => (u t - w t)^2) K volume := ((hu.sub hw).pow 2).continuousOn.integrableOn_compact (μ := volume) hK
  unfold localSq
  rw [← integral_add i₁ i₂, ← integral_const_mul]
  refine integral_mono i₃ ((i₁.add i₂).const_mul 2) ?_
  intro x
  change (u x - w x)^2 ≤ 2 * ((u x - v x)^2 + (v x - w x)^2)
  nlinarith only [sq_nonneg (u x - 2 * v x + w x)]

/-- A common approximation bound over all of Euclidean space and a
uniform comparison of the smoothed functions on K yield a local L² net. -/
private theorem localSq_approx {K : Set Chart3} (hK : IsCompact K)
    {u v g h : Chart3 → ℝ} (hu : Continuous u) (hv : Continuous v)
    (hg : Continuous g) (hh : Continuous h) {δ D : ℝ}
    (h₁ : Integrable (fun x => (u x - g x)^2))
    (h₂ : Integrable (fun x => (v x - h x)^2))
    (he₁ : (∫ x, (u x - g x)^2) ≤ δ^2 * D)
    (he₂ : (∫ x, (v x - h x)^2) ≤ δ^2 * D)
    (hclose : ∀ x ∈ K, |g x - h x| < δ) :
    localSq K u v ≤ δ^2 * (6 * D + 4 * volume.real K) := by
  have ha : localSq K u g ≤ δ^2 * D :=
    (setIntegral_le_integral h₁ (Eventually.of_forall fun _ => sq_nonneg _)).trans he₁
  have hb : localSq K h v ≤ δ^2 * D := by
    rw [localSq_symm]
    exact (setIntegral_le_integral h₂ (Eventually.of_forall fun _ => sq_nonneg _)).trans he₂
  have hc : localSq K g h ≤ δ^2 * volume.real K := by
    unfold localSq
    apply le_trans (le_abs_self _)
    rw [← Real.norm_eq_abs]
    apply norm_setIntegral_le_of_norm_le_const hK.measure_lt_top
    intro x hx
    rw [Real.norm_of_nonneg (sq_nonneg _), ← sq_abs (g x - h x)]
    exact pow_le_pow_left₀ (abs_nonneg _) (hclose x hx).le 2
  have htrip := localSq_triangle hK hu hg hv
  have hpair := localSq_triangle hK hg hh hv
  linarith only [htrip, hpair, ha, hb, hc]

private theorem smallRadius {ε : ℝ} (he : 0 < ε) {B : ℝ} (hb : 0 ≤ B) :
    ∃ δ : ℝ, 0 < δ ∧ δ^2 * B < ε := by
  have hpos : 0 < ε / (B+1) := by positivity
  refine ⟨Real.sqrt (ε / (B+1)), Real.sqrt_pos.mpr hpos, ?_⟩
  rw [Real.sq_sqrt hpos.le, div_mul_eq_mul_div, div_lt_iff₀ (by positivity : 0 < B+1)]
  linarith


/-- Families of compactly supported, continuously differentiable chart
functions with common integral bounds. Only the restriction to K is
used for comparison. The supports may depend on the family member. -/
structure ChartFamily (X : Type) where
  K : Set Chart3
  compact : IsCompact K
  f : X → Chart3 → ℝ
  smooth : ∀ i, ContDiff ℝ 1 (f i)
  support : ∀ i, HasCompactSupport (f i)
  A : ℝ
  D : ℝ
  hA : 0 < A
  hD : 0 ≤ D
  mass : ∀ i, (∫ x, |f i x|) ≤ A
  energy : ∀ i, (∫ x, ‖fderiv ℝ (f i) x‖ ^ 2) ≤ D

/-- Local Rellich estimate from translation energy and finite sampling.
For each squared tolerance we find finitely many original functions
whose restrictions to K approximate the whole family. -/
theorem ChartFamily.net {X : Type} (d : ChartFamily X) (ε : ℝ) (he : 0 < ε) :
    ∃ s : Set X, s.Finite ∧ ∀ i, ∃ j ∈ s, localSq d.K (d.f i) (d.f j) < ε := by
  have hD := d.hD
  obtain ⟨δ, hδ, hsmall⟩ := smallRadius he
    (show 0 ≤ 6 * d.D + 4 * volume.real d.K from
      add_nonneg (by positivity) (mul_nonneg (by norm_num) measureReal_nonneg))
  obtain ⟨φ, L, hp, hpc, hn, hunit, hsupp, hL, hlip⟩ := localKernel δ hδ
  obtain ⟨B, hB, hmax⟩ := kernelUniformBound φ hp hpc
  let g (i : X) (x : Chart3) := ∫ z, φ z * d.f i (x + z)
  have hreg (i : X) := kernelRegularity (d.f i) φ (d.smooth i).continuous hp
    (d.support i) hpc hL.le hB hlip hmax (d.mass i)
  have hg (i : X) : Continuous (g i) :=
    kernelContinuous (d.f i) φ (d.smooth i).continuous hp (d.support i) hpc hL.le hlip
  obtain ⟨s, hs, hnet⟩ := sampleNet d.K d.compact g (mul_pos hL d.hA)
    (fun i => (hreg i).1) (B := B*d.A) (fun i x _ => (hreg i).2 x) δ hδ
  have hi (i : X) : Integrable (fun x => (d.f i x - g i x)^2) :=
    kernelErrorIntegrable _ _ (d.smooth i).continuous (d.support i) hp hpc hn hunit
  have herr (i : X) : (∫ x, (d.f i x - g i x)^2) ≤ δ^2 * d.D := by
    apply kernelError _ φ (d.smooth i).continuous (d.support i) hp hpc hn hunit hδ hD hsupp
    intro z
    exact (translateEnergy _ (d.smooth i) (d.support i) z).trans
      (mul_le_mul_of_nonneg_left (d.energy i) (sq_nonneg _))
  refine ⟨s, hs, fun i => ?_⟩
  obtain ⟨j, hj, hclose⟩ := hnet i
  exact ⟨j, hj, (localSq_approx d.compact (d.smooth i).continuous (d.smooth j).continuous
    (hg i) (hg j) (hi i) (hi j) (herr i) (herr j) hclose).trans_lt hsmall⟩

/-- Patchwise squared-distance nets with a single center index for all
charts. This keeps the centers in the original family. -/
theorem simultaneousChartNet {X I : Type} [Fintype I] (p : I → ChartFamily X)
    (ε : ℝ) (he : 0 < ε) :
    ∃ s : Set X, s.Finite ∧ ∀ i, ∃ j ∈ s, ∀ a,
      localSq (p a).K ((p a).f i) ((p a).f j) < ε := by
  let D (a : I) (i j : X) := localSq (p a).K ((p a).f i) ((p a).f j)
  exact commonNet D (fun _ _ _ => localSq_symm _ _ _)
    (fun a i j k => localSq_triangle (p a).compact ((p a).smooth i).continuous
      ((p a).smooth j).continuous ((p a).smooth k).continuous)
    (fun a => (p a).net) ε he


/-- A compact core covered by finitely many measurable patches may be
estimated by their sum. The patches may overlap arbitrarily. -/
private theorem coverIntegral {M I : Type} [MeasurableSpace M] [Fintype I]
    (μ : Measure M) (g : M → ℝ) (hg : Integrable g μ) (hpos : ∀ x, 0 ≤ g x)
    (U : Set M) (hu : MeasurableSet U) (P : I → Set M)
    (hp : ∀ a, MeasurableSet (P a)) (hcov : Uᶜ ⊆ ⋃ a, P a) :
    (∫ x, g x ∂μ) ≤ (∫ x in U, g x ∂μ) + ∑ a, ∫ x in P a, g x ∂μ := by
  classical
  let F (a : I) := (P a).indicator g
  have hi (a : I) : Integrable (F a) μ := hg.indicator (hp a)
  have hle (x : M) : g x ≤ U.indicator g x + ∑ a, F a x := by
    have hn (a : I) (_ : a ∈ Finset.univ) : 0 ≤ F a x :=
      Set.indicator_nonneg (fun y _ => hpos y) _
    by_cases hx : x ∈ U
    · rw [indicator_of_mem hx]
      exact le_add_of_nonneg_right (Finset.sum_nonneg hn)
    · obtain ⟨a, ha⟩ := Set.mem_iUnion.mp (hcov hx)
      rw [indicator_of_notMem hx, zero_add]
      have hy := Finset.single_le_sum hn (Finset.mem_univ a)
      simpa only [F, indicator_of_mem ha] using hy
  have hsum : Integrable (fun x => ∑ a, F a x) μ :=
    integrable_finsetSum _ fun a _ => hi a
  have h := integral_mono hg ((hg.indicator hu).add hsum) hle
  simp only [Pi.add_apply, integral_add (hg.indicator hu) hsum, integral_indicator hu,
    integral_finsetSum _ (fun a _ => hi a)] at h
  refine h.trans_eq ?_
  congr 1
  exact Finset.sum_congr rfl (fun a _ => integral_indicator (hp a))

/-- A chart where smooth representatives can be cut off with uniformly
bounded local L² and gradient energy. The inner compact K is the part
used for comparison. The larger compact J contains the cutoff support. -/
structure EnergyPatch {M X : Type} [TopologicalSpace M] [MeasurableSpace M]
    (μ : Measure M) (z : X → M → ℝ) (weight : M → ℝ) where
  e : OpenPartialHomeomorph M Chart3
  K : Set Chart3
  J : Set Chart3
  hK : IsCompact K
  hJ : IsCompact J
  inner : K ⊆ J
  inTarget : J ⊆ e.target
  σ : Chart3 → ℝ
  coordinateMeasure : μ.restrict e.source = Measure.map e.symm
    ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y)))
  measurable : Measurable σ
  nonneg : ∀ y, 0 ≤ σ y
  densityMax : ℝ
  weightMax : ℝ
  densityPositive : 0 ≤ densityMax
  weightPositive : 0 ≤ weightMax
  densityBound : ∀ y ∈ K, σ y ≤ densityMax
  weightBound : ∀ y ∈ K, weight (e.symm y) ≤ weightMax
  cutoff : Chart3 → ℝ
  smooth : ContDiff ℝ 1 cutoff
  support : tsupport cutoff ⊆ J
  one : ∀ y ∈ K, cutoff y = 1
  bounded : ∀ y ∈ J, |cutoff y| ≤ 1
  slope : ℝ
  derivative : ∀ y ∈ J, ‖fderiv ℝ cutoff y‖ ≤ slope
  A : ℝ
  B : ℝ
  ha : 0 ≤ A
  hb : 0 ≤ B
  localRegularity : ∀ i, ∀ y ∈ J, ContDiffAt ℝ 1 (z i ∘ e.symm) y
  localMass : ∀ i, (∫ y in J, (z i (e.symm y)) ^ 2) ≤ A
  localEnergy : ∀ i, (∫ y in J, ‖fderiv ℝ (z i ∘ e.symm) y‖ ^ 2) ≤ B

namespace EnergyPatch
variable {M X : Type} [TopologicalSpace M] [MeasurableSpace M]
  {μ : Measure M} {z : X → M → ℝ} {weight : M → ℝ}

def region (p : EnergyPatch μ z weight) := p.e.source ∩ p.e ⁻¹' p.K

def family (p : EnergyPatch μ z weight) : ChartFamily X := by
  have loc (i : X) := localCutoffEnergy p.J p.cutoff (z i ∘ p.e.symm) p.hJ
    p.smooth p.support (p.localRegularity i) p.bounded p.derivative (p.localMass i) (p.localEnergy i)
  have ha := p.ha
  have hb := p.hb
  have hvol : 0 ≤ volume.real p.J := measureReal_nonneg
  exact {
    K := p.K, compact := p.hK, f := fun i => p.cutoff * (z i ∘ p.e.symm)
    smooth := fun i => (loc i).2.1, support := fun i => (loc i).1
    A := volume.real p.J + p.A + 1, D := 2 * (p.B + p.slope ^ 2 * p.A)
    hA := by positivity
    hD := by positivity
    mass := fun i => (loc i).2.2.1.trans (le_add_of_nonneg_right zero_le_one)
    energy := fun i => (loc i).2.2.2 }

theorem regionCompact (p : EnergyPatch μ z weight) : IsCompact p.region := by
  unfold region
  rw [← p.e.symm_image_eq_source_inter_preimage (p.inner.trans p.inTarget)]
  exact p.hK.image_of_continuousOn (p.e.continuousOn_symm.mono (p.inner.trans p.inTarget))

theorem comparison [T2Space M] [BorelSpace M] (p : EnergyPatch μ z weight)
    (i j : X) (hn : ∀ t, 0 ≤ weight t)
    (hi : Integrable (fun t => weight t * (z i t - z j t) ^ 2) μ) :
    (∫ t in p.region, weight t * (z i t - z j t)^2 ∂μ) ≤
      p.densityMax * p.weightMax * localSq p.family.K (p.family.f i) (p.family.f j) := by
  have h (k : X) (y : Chart3) (hy : y ∈ p.K) : p.family.f k y = z k (p.e.symm y) := by
    change p.cutoff y * z k (p.e.symm y) = _
    rw [p.one y hy, one_mul]
  exact patchIntegral μ p.e p.K p.σ weight (z i) (z j) _ _ p.hK (p.inner.trans p.inTarget)
    p.coordinateMeasure p.measurable p.nonneg p.densityBound hn p.weightBound
    hi.integrableOn (p.family.smooth i).continuous (p.family.smooth j).continuous (h i) (h j)

end EnergyPatch


/-- Weighted local energy control on a family, in the original volume.
The local patches need only cover by their interiors. Finite covers are
constructed separately at each tolerance. -/
structure WeightedFamily {M X : Type} [TopologicalSpace M] [MeasurableSpace M]
    (μ : Measure M) (z : X → M → ℝ) (weight : M → ℝ) where
  U : ℕ → Set M
  measurable : ∀ n, MeasurableSet (U n)
  decreasing : Antitone U
  compactCore : ∀ n, IsCompact (U n)ᶜ
  exhaust : ∀ᵐ t ∂μ, ∃ n, t ∉ U n
  hz : ∀ x, Measurable (z x)
  integrable : ∀ x, Integrable (fun t => |z x t| ^ 6) μ
  budget : ℝ
  bound : ∀ x, (∫ t, |z x t| ^ 6 ∂μ) ≤ budget
  hw : Measurable weight
  nonneg : ∀ t, 0 ≤ weight t
  tail : Integrable (fun t => weight t ^ (3/2 : ℝ)) μ
  patch : M → EnergyPatch μ z weight
  covers : ∀ t, t ∈ interior (patch t).region

theorem WeightedFamily.net {M X : Type} [TopologicalSpace M] [MeasurableSpace M]
    [BorelSpace M] [T2Space M] {μ : Measure M} {z : X → M → ℝ} {weight : M → ℝ}
    (a : WeightedFamily μ z weight) (ε : ℝ) (he : 0 < ε) :
    ∃ s : Set X, s.Finite ∧ ∀ i, ∃ j ∈ s,
      (∫ t, weight t * (z i t - z j t) ^ 2 ∂μ) < ε := by
  classical
  obtain ⟨n, hn⟩ := uniformWeightedTail z a.hz a.integrable a.bound a.hw a.nonneg a.tail
    a.U a.measurable a.decreasing a.exhaust (ε/2) (half_pos he)
  obtain ⟨T, hT⟩ := (a.compactCore n).elim_finite_subcover
    (fun t => interior (a.patch t).region) (fun _ => isOpen_interior)
    (fun t _ => mem_iUnion.mpr ⟨t, a.covers t⟩)
  let p (i : ↥T) := a.patch i.1
  have hcov : (a.U n)ᶜ ⊆ ⋃ i : ↥T, (p i).region := by
    intro t ht
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hT ht)
    exact mem_iUnion.mpr ⟨⟨i, hi⟩, interior_subset hm⟩
  let C (i : ↥T) := (p i).densityMax * (p i).weightMax
  have hC (i : ↥T) : 0 ≤ C i :=
    mul_nonneg (p i).densityPositive (p i).weightPositive
  have hsum : 0 ≤ ∑ i, C i := Finset.sum_nonneg fun i _ => hC i
  obtain ⟨δ, hδ, hsmall⟩ := smallRadius (half_pos he) hsum
  obtain ⟨s, hs, hnet⟩ := simultaneousChartNet (fun i => (p i).family)
    (δ^2) (sq_pos_of_pos hδ)
  refine ⟨s, hs, fun i => ?_⟩
  obtain ⟨j, hj, hclose⟩ := hnet i
  refine ⟨j, hj, ?_⟩
  let g (t : M) := weight t * (z i t - z j t)^2
  have hint : Integrable g μ :=
    weightedDifferenceIntegrable z a.hz a.integrable a.hw a.nonneg a.tail i j
  have htotal := coverIntegral μ g hint (fun t => mul_nonneg (a.nonneg t) (sq_nonneg _))
    (a.U n) (a.measurable n) (fun k => (p k).region)
    (fun k => (p k).regionCompact.measurableSet) hcov
  have hcore : (∑ k, ∫ t in (p k).region, g t ∂μ) < ε/2 := by
    refine lt_of_le_of_lt ?_ hsmall
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun k _ => ?_
    rw [mul_comm (δ^2)]
    exact ((p k).comparison i j a.nonneg hint).trans
      (mul_le_mul_of_nonneg_left (hclose k).le (hC k))
  exact htotal.trans_lt ((add_lt_add_of_le_of_lt (hn i j) hcore).trans_eq (add_halves ε))

/-- A linear observation of a Sobolev space that is controlled in a
weighted L² norm on its smooth unit ball is compact in the completed
space. Uniform energy control on charts replaces a Rellich assumption. -/
structure ChartObservation {S E : Type} [NormedAddCommGroup S] [NormedSpace ℝ S]
    [NormedAddCommGroup E] [NormedSpace ℝ E] (T : S →L[ℝ] E) where
  M : Type
  topology : TopologicalSpace M
  measurable : MeasurableSpace M
  borel : @BorelSpace M topology measurable
  separated : @T2Space M topology
  μ : @Measure M measurable
  X : Type
  core : X → S
  dense : DenseRange core
  z : {x : X // ‖core x‖ < 1} → M → ℝ
  weight : M → ℝ
  family : @WeightedFamily M _ topology measurable μ z weight
  controls : ∀ i j : {x : X // ‖core x‖ < 1},
    ‖T (core i.1) - T (core j.1)‖ ^ 2 ≤
      ∫ t, weight t * (z i t - z j t)^2 ∂μ

theorem ChartObservation.compact {S E : Type} [NormedAddCommGroup S] [NormedSpace ℝ S]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] {T : S →L[ℝ] E}
    (a : ChartObservation T) : IsCompactOperator T := by
  classical
  let _ := a.topology
  let _ := a.measurable
  let _ := a.borel
  let _ := a.separated
  apply compactOnDenseBall T a.core a.dense
  apply Metric.totallyBounded_iff.mpr
  intro ε he
  obtain ⟨s, hs, hnet⟩ := a.family.net (ε^2) (sq_pos_of_pos he)
  let f := fun i : {x : a.X // ‖a.core x‖ < 1} => T (a.core i.1)
  refine ⟨f '' s, hs.image f, ?_⟩
  rintro _ ⟨i, rfl⟩
  obtain ⟨j, hj, h⟩ := hnet i
  refine Set.mem_iUnion₂.mpr ⟨f j, Set.mem_image_of_mem f hj, Metric.mem_ball.mpr ?_⟩
  rw [dist_eq_norm]
  exact (sq_lt_sq₀ (norm_nonneg _) he.le).mp ((a.controls i j).trans_lt h)


/-- Compactness passes through a pointwise comparison of norms. The
estimate automatically annihilates the kernel of the compact observation.
No inverse of it is needed. -/
theorem compactDominated {S E F : Type} [NormedAddCommGroup S] [NormedSpace ℝ S]
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
    (e : S →L[ℝ] E) (T : S →L[ℝ] F) (he : IsCompactOperator e)
    {C : ℝ} (hC : 0 < C) (h : ∀ z, ‖T z‖ ≤ C * ‖e z‖) :
    IsCompactOperator T := by
  classical
  let U := Metric.ball (0 : S) 1
  have hs : TotallyBounded (e '' U) :=
    ((isCompactOperator_iff_isCompact_closure_image_ball e.toLinearMap one_pos).mp he
      |>.totallyBounded).subset subset_closure
  have hout : TotallyBounded (T '' U) := by
    apply Metric.totallyBounded_iff.mpr
    intro ε hε
    obtain ⟨s, hsub, hfin, hcover⟩ :=
      Metric.finite_approx_of_totallyBounded hs (ε/C) (div_pos hε hC)
    have hpre (a : s) : ∃ x ∈ U, e x = a.1 := hsub a.2
    choose y _ hy using hpre
    let centers (a : s) := T (y a)
    let _ : Fintype s := hfin.fintype
    refine ⟨range centers, finite_range centers, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨a, ha, hm⟩ := mem_iUnion₂.mp (hcover (mem_image_of_mem e hx))
    let b : s := ⟨a, ha⟩
    refine mem_iUnion₂.mpr ⟨centers b, mem_range_self b, Metric.mem_ball.mpr ?_⟩
    change dist (T x) (T (y b)) < ε
    rw [dist_eq_norm, ← map_sub]
    apply (h (x - y b)).trans_lt
    rw [map_sub, hy b, ← dist_eq_norm, mul_comm, ← lt_div_iff₀ hC]
    exact Metric.mem_ball.mp hm
  exact (isCompactOperator_iff_isCompact_closure_image_ball T.toLinearMap one_pos).mpr
    (isCompact_iff_totallyBounded_isComplete.mpr ⟨hout.closure, isClosed_closure.isComplete⟩)


/-- Geometry of a coordinate neighborhood before compact cutoffs have
been chosen. The factor distorts a squared covector norm by at most
a continuous multiple of the physical energy times the local density. -/
structure CoordinateEnergy {M X : Type} [TopologicalSpace M] [MeasurableSpace M]
    (μ : Measure M) (z energy : X → M → ℝ) (t : M) where
  e : OpenPartialHomeomorph M Chart3
  center : t ∈ e.source
  σ : Chart3 → ℝ
  volumeChart : μ.restrict e.source = Measure.map e.symm
    ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y)))
  meas : Measurable σ
  sign : ∀ y, 0 ≤ σ y
  positive : ∀ y ∈ e.target, 0 < σ y
  cont : ContinuousOn σ e.target
  smooth : ∀ i, ∀ y ∈ e.target, ContDiffAt ℝ 1 (z i ∘ e.symm) y
  factor : Chart3 → ℝ
  contFactor : ContinuousOn factor e.target
  controls : ∀ i, ∀ y ∈ e.target, ‖fderiv ℝ (z i ∘ e.symm) y‖^2 ≤
    factor y * (σ y * energy i (e.symm y))

private theorem localBound {M : Type} [TopologicalSpace M] {K : Set M} (hK : IsCompact K)
    {f : M → ℝ} (hf : ContinuousOn f K) : ∃ L : ℝ, 0 ≤ L ∧ ∀ y ∈ K, f y ≤ L := by
  obtain ⟨B, hB⟩ := hK.exists_bound_of_continuousOn hf
  refine ⟨max 0 B, le_max_left _ _, fun y hy => ?_⟩
  exact (le_abs_self _).trans ((Real.norm_eq_abs _).symm.le.trans ((hB _ hy).trans (le_max_right _ _)))

/-- Obtain a cutoff patch around any prescribed point using geometric
norm comparison alone. Both bounds are uniform over the smooth family. -/
theorem CoordinateEnergy.localize {M X : Type} [MeasurableSpace M] [TopologicalSpace M]
    [BorelSpace M] {μ : Measure M} {z energy : X → M → ℝ} {t : M}
    (p : CoordinateEnergy μ z energy t) {w : M → ℝ} (hw : Continuous w) (hp : ∀ x, 0 < w x)
    (hE : ∀ i, Integrable (energy i) μ) (hEn : ∀ i x, 0 ≤ energy i x)
    (hEt : ∀ i, (∫ x, energy i x ∂μ) ≤ 1)
    (hm : ∀ i, Integrable (fun x => w x * z i x ^ 2) μ)
    {A : ℝ} (hA : 0 ≤ A) (hmass : ∀ i, (∫ x, w x * z i x ^ 2 ∂μ) ≤ A) :
    ∃ q : EnergyPatch μ z w, t ∈ interior q.region := by
  obtain ⟨K, J, χ, L, hK, hJ, hkj, hj, ht, hχ, hs, hone, hb, hd⟩ :=
    patchCutoff p.e t p.center
  have hσ := p.cont.mono hj
  have hwc : ContinuousOn (fun y => w (p.e.symm y)) J :=
    hw.comp_continuousOn (p.e.continuousOn_symm.mono hj)
  obtain ⟨D, hD, hdb⟩ := localBound hJ hσ
  obtain ⟨C, hC, hcb⟩ := localBound hJ hwc
  obtain ⟨R, hR, hrb⟩ := localBound hJ ((hσ.mul hwc).inv₀
    (fun y hy => (mul_pos (p.positive y (hj hy)) (hp _)).ne'))
  obtain ⟨T, hT, htb⟩ := localBound hJ (p.contFactor.mono hj)
  have hreg (i : X) (y : Chart3) (hy : y ∈ J) := p.smooth i y (hj hy)
  have h₁ (i : X) : (∫ y in J, z i (p.e.symm y)^2) ≤ R * A := by
    have hz : ContinuousOn (z i ∘ p.e.symm) J :=
      fun y hy => (hreg i y hy).continuousAt.continuousWithinAt
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (hmass i) hR)
    refine reversePatch μ p.e J p.σ _ _ hJ hj p.volumeChart p.meas p.sign (hm i)
      (fun x => mul_nonneg (hp x).le (sq_nonneg _)) hR (hz.pow 2) ?_
    intro y hy
    have hsd := mul_pos (p.positive y (hj hy)) (hp (p.e.symm y))
    have hinv : (p.σ y * w (p.e.symm y))⁻¹ ≤ R := hrb y hy
    have h1 : 1 ≤ R * (p.σ y * w (p.e.symm y)) := by
      rw [← one_div] at hinv
      exact (div_le_iff₀ hsd).mp hinv
    change (z i (p.e.symm y)) ^ 2 ≤ R * (p.σ y * (w (p.e.symm y) * (z i (p.e.symm y))^2))
    rw [← mul_assoc (p.σ y), ← mul_assoc]
    exact le_mul_of_one_le_left (sq_nonneg _) h1
  have h₂ (i : X) : (∫ y in J, ‖fderiv ℝ (z i ∘ p.e.symm) y‖^2) ≤ T := by
    have hg : ContinuousOn (fderiv ℝ (z i ∘ p.e.symm)) J :=
      fun y hy => ((hreg i y hy).continuousAt_fderiv one_ne_zero).continuousWithinAt
    refine le_trans ?_ (mul_le_of_le_one_right hT (hEt i))
    refine reversePatch μ p.e J p.σ _ _ hJ hj p.volumeChart p.meas p.sign (hE i)
      (hEn i) hT (hg.norm.pow 2) ?_
    intro y hy
    exact (p.controls i y (hj hy)).trans
      (mul_le_mul_of_nonneg_right (htb y hy) (mul_nonneg (p.sign _) (hEn i _)))
  exact ⟨{
    e := p.e, K := K, J := J, hK := hK, hJ := hJ, inner := hkj, inTarget := hj
    σ := p.σ, coordinateMeasure := p.volumeChart, measurable := p.meas, nonneg := p.sign
    densityMax := D, weightMax := C, densityPositive := hD, weightPositive := hC
    densityBound := fun y hy => hdb y (hkj hy), weightBound := fun y hy => hcb y (hkj hy)
    cutoff := χ, smooth := hχ, support := hs, one := hone, bounded := hb
    slope := L, derivative := hd, A := R * A, B := T, ha := mul_nonneg hR hA, hb := hT
    localRegularity := hreg, localMass := h₁, localEnergy := h₂ }, ht⟩


section Sobolev

open Penrose.FixedPoint

/-- Compact sets have a positive lower bound for the scalar weight.
The resulting comparison constant may depend on the chosen core. -/
theorem compactWeightControl {M : Type} [TopologicalSpace M]
    (w : M → ℝ) (hw : Continuous w) (hp : ∀ t, 0 < w t)
    {K : Set M} (hc : IsCompact K) :
    ∃ C : ℝ, 0 < C ∧ ∀ t ∈ K, 1 ≤ C ^ 2 * w t := by
  by_cases hne : K.Nonempty
  · obtain ⟨x, hx, hmin⟩ := hc.exists_isMinOn hne hw.continuousOn
    have h := hp x
    refine ⟨Real.sqrt (1 / w x), Real.sqrt_pos.mpr (by positivity), fun t ht => ?_⟩
    rw [Real.sq_sqrt (by positivity : 0 ≤ 1 / w x), one_div, ← div_eq_inv_mul]
    exact (one_le_div h).mpr (hmin ht)
  · exact ⟨1, one_pos, fun t ht => (hne ⟨t, ht⟩).elim⟩

/-- The scalar, drift and core height maps share one positive weight.
The patch data concern only the dense smooth part of the scalar ball. -/
structure SobolevAtlas {X S E H D M V : Type} [MeasurableSpace M] [TopologicalSpace M]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [NormedAddCommGroup S] [InnerProductSpace ℝ S]
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup D] [InnerProductSpace ℝ D] [CompleteSpace D]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} {B K : X → S →L[ℝ] S} {ell : ℝ}
    {d : ScalarFields V μ B K ell} {f : X → S} {source : X × S → D}
    {obs : H →L[ℝ] D} (e : S →L[ℝ] E) (a : EndGeometry d f source obs) where
  w : M → ℝ
  continuous : Continuous w
  positive : ∀ t, 0 < w t
  tail : Integrable (fun t => w t ^ (3/2 : ℝ)) μ
  norm : ∀ z, ‖e z‖ ^ 2 = ∫ t, w t * (d.v z t) ^ 2 ∂μ
  sub : ∀ z y, ∀ᵐ t ∂μ, d.v (z-y) t = d.v z t - d.v y t
  smooth : Type
  core : smooth → S
  dense : DenseRange core
  value : {x : smooth // ‖core x‖ < 1} → M → ℝ
  measurable : ∀ i, Measurable (value i)
  agrees : ∀ i, value i =ᵐ[μ] d.v (core i.1)
  pointEnergy : {x : smooth // ‖core x‖ < 1} → M → ℝ
  energyNonneg : ∀ i t, 0 ≤ pointEnergy i t
  energyAgrees : ∀ i, pointEnergy i =ᵐ[μ] fun t => ‖d.dv (core i.1) t‖ ^ 2
  charts : ∀ t, CoordinateEnergy μ value pointEnergy t
  compact : ∀ j, IsCompact (a.U j)ᶜ
  exhaust : ∀ᵐ t ∂μ, ∃ j, t ∉ a.U j
  driftSupport : ∀ x, ∀ᵐ t ∂μ, t ∈ a.U 0 → d.drift x t = 0
  includeHeight : H →L[ℝ] S
  restricted : ∀ j h, ‖a.projection j (obs h)‖ ^ 2 =
    ∫ t in (a.U j)ᶜ, (d.v (includeHeight h) t) ^ 2 ∂μ
  localIntegrable : ∀ j h, IntegrableOn
    (fun t => (d.v (includeHeight h) t)^2) (a.U j)ᶜ μ

variable {X S E H D M V : Type} [MeasurableSpace M] [TopologicalSpace M]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [NormedAddCommGroup S] [InnerProductSpace ℝ S]
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup D] [InnerProductSpace ℝ D] [CompleteSpace D]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} {B K : X → S →L[ℝ] S} {ell : ℝ}
    {d : ScalarFields V μ B K ell} {f : X → S} {source : X × S → D}
    {obs : H →L[ℝ] D} {e : S →L[ℝ] E} {a : EndGeometry d f source obs}

theorem SobolevAtlas.scalarCompact [BorelSpace M] [T2Space M] [CompleteSpace E]
    (p : SobolevAtlas e a) : IsCompactOperator e := by
  have hi (i : {x : p.smooth // ‖p.core x‖ < 1}) :
      Integrable (fun t => |p.value i t| ^ 6) μ := by
    refine (d.sixth (p.core i.1)).congr ?_
    filter_upwards [p.agrees i] with t ht
    simp only [ht]
  have hb (i : {x : p.smooth // ‖p.core x‖ < 1}) :
      (∫ t, |p.value i t| ^ 6 ∂μ) ≤ d.sob ^ 6 := by
    have hrep : (fun t => |p.value i t| ^ 6) =ᵐ[μ] fun t => |d.v (p.core i.1) t| ^ 6 :=
      (p.agrees i).mono fun _ ht => by simp only [ht]
    rw [integral_congr_ae hrep]
    exact (d.sobolev _).trans (pow_le_pow_left₀ (mul_nonneg d.sobNonneg (norm_nonneg _))
      (mul_le_of_le_one_right d.sobNonneg i.2.le) 6)
  have hE (i : {x : p.smooth // ‖p.core x‖ < 1}) : Integrable (p.pointEnergy i) μ :=
    (d.energyInt _).congr (p.energyAgrees i).symm
  have hEt (i : {x : p.smooth // ‖p.core x‖ < 1}) : (∫ t, p.pointEnergy i t ∂μ) ≤ 1 := by
    rw [integral_congr_ae (p.energyAgrees i), d.energy]
    simpa only [one_pow] using pow_le_pow_left₀ (norm_nonneg _) i.2.le 2
  have hm (i : {x : p.smooth // ‖p.core x‖ < 1}) :
      Integrable (fun t => p.w t * p.value i t ^ 2) μ :=
    weightedSquareIntegrable (p.measurable i) (hi i) p.continuous.measurable
      (fun t => (p.positive t).le) p.tail
  have hmass (i : {x : p.smooth // ‖p.core x‖ < 1}) :
      (∫ t, p.w t * p.value i t ^ 2 ∂μ) ≤ ‖e‖ ^ 2 := by
    have heq : (fun t => p.w t * p.value i t ^ 2) =ᵐ[μ]
        (fun t => p.w t * d.v (p.core i.1) t ^ 2) :=
      (p.agrees i).mono fun _ h => by simp only [h]
    rw [integral_congr_ae heq, ← p.norm]
    exact pow_le_pow_left₀ (norm_nonneg _) ((e.le_opNorm _).trans
      (mul_le_of_le_one_right (norm_nonneg e) i.2.le)) 2
  choose patches covers using fun t => (p.charts t).localize p.continuous p.positive
    hE p.energyNonneg hEt hm (sq_nonneg ‖e‖) hmass
  let w : WeightedFamily μ p.value p.w := {
    U := a.U, measurable := a.measurable, decreasing := a.nested,
    compactCore := p.compact, exhaust := p.exhaust, hz := p.measurable,
    integrable := hi, budget := d.sob ^ 6, bound := hb,
    hw := p.continuous.measurable, nonneg := fun t => (p.positive t).le,
    tail := p.tail, patch := patches, covers := covers }
  apply ChartObservation.compact
  refine {
    M := M, topology := inferInstance, measurable := inferInstance, borel := inferInstance,
    separated := inferInstance, μ := μ, X := p.smooth, core := p.core, dense := p.dense,
    z := p.value, weight := p.w, family := w, controls := ?_ }
  intro i j
  rw [← map_sub, p.norm]
  apply le_of_eq
  apply integral_congr_ae
  filter_upwards [p.sub (p.core i.1) (p.core j.1), p.agrees i, p.agrees j] with t hs hi' hj'
  simp only [hs, hi', hj']


/-- The same weighted scalar embedding controls the compactly supported
drift. Integrating by duality avoids differentiating any trial coefficient. -/
theorem SobolevAtlas.driftCompact [BorelSpace M] [CompleteSpace S]
    (p : SobolevAtlas e a) (he : IsCompactOperator e) (x : X) :
    IsCompactOperator (K x) := by
  obtain ⟨C, hC, hcore⟩ := compactWeightControl p.w p.continuous p.positive (p.compact 0)
  have hu := d.upperNonneg
  let R := (d.upper + 1) * C
  have hR : 0 < R := mul_pos (by positivity) hC
  apply compactDominated e (K x) he hR
  intro z
  have hi := weightedSquareIntegrable (d.vMeas z) (d.sixth z)
    p.continuous.measurable (fun t => (p.positive t).le) p.tail
  have hpoint : ∀ᵐ t ∂μ, ‖d.v z t • d.drift x t‖ ^ 2 ≤
      R ^ 2 * (p.w t * d.v z t ^ 2) := by
    filter_upwards [d.driftBound x, p.driftSupport x] with t hb hz
    have hw := p.positive t
    by_cases ht : t ∈ a.U 0
    · rw [hz ht, smul_zero, norm_zero]
      rw [zero_pow (by decide : (2 : ℕ) ≠ 0)]
      positivity
    · have hu' : ‖d.drift x t‖ ^ 2 ≤ R ^ 2 * p.w t := by
        calc
          _ ≤ (d.upper + 1) ^ 2 :=
            pow_le_pow_left₀ (norm_nonneg _) (hb.trans (le_add_of_nonneg_right zero_le_one)) 2
          _ ≤ (d.upper + 1) ^ 2 * (C ^ 2 * p.w t) :=
            le_mul_of_one_le_right (sq_nonneg _) (hcore t ht)
          _ = _ := by unfold R; ring
      rw [norm_smul, Real.norm_eq_abs, mul_pow, sq_abs]
      exact (mul_le_mul_of_nonneg_left hu' (sq_nonneg _)).trans_eq (by ring)
  have hsq := rieszFieldEnergy μ d.dv (K x z) (fun t => d.v z t • d.drift x t)
    _ (hi.const_mul (R^2)) hpoint (d.energyInt _) (d.energy _)
      (d.driftInt x z _) (d.lowerOrder x z _)
  rw [integral_const_mul, ← p.norm, ← mul_pow] at hsq
  exact (sq_le_sq₀ (norm_nonneg _) (mul_nonneg hR.le (norm_nonneg _))).mp hsq

/-- Each compact core admits its own lower weight bound. No bound uniform
in the exhaustion radius is assumed or required. -/
theorem SobolevAtlas.heightCompact [BorelSpace M]
    (p : SobolevAtlas e a) (he : IsCompactOperator e) (j : ℕ) :
    IsCompactOperator ((a.projection j).comp obs) := by
  obtain ⟨C, hC, hcore⟩ := compactWeightControl p.w p.continuous p.positive (p.compact j)
  have hi : IsCompactOperator (e.comp p.includeHeight) := he.comp_clm p.includeHeight
  apply compactDominated (e.comp p.includeHeight) _ hi hC
  intro h
  let z := p.includeHeight h
  have hw := weightedSquareIntegrable (d.vMeas z) (d.sixth z)
    p.continuous.measurable (fun t => (p.positive t).le) p.tail
  apply (sq_le_sq₀ (norm_nonneg _) (mul_nonneg hC.le (norm_nonneg _))).mp
  rw [ContinuousLinearMap.comp_apply, p.restricted, mul_pow, ContinuousLinearMap.comp_apply,
    p.norm, ← integral_const_mul]
  have hnonneg : ∀ t, 0 ≤ C ^ 2 * (p.w t * d.v z t ^ 2) :=
    fun t => mul_nonneg (sq_nonneg _) (mul_nonneg (p.positive t).le (sq_nonneg _))
  apply le_trans _ (setIntegral_le_integral (s := (a.U j)ᶜ) (hw.const_mul (C^2))
    (Eventually.of_forall hnonneg))
  apply setIntegral_mono_on (p.localIntegrable j h) (hw.const_mul (C^2)).integrableOn
    (a.measurable j).compl
  intro t ht
  rw [← mul_assoc]
  exact le_mul_of_one_le_left (sq_nonneg _) (hcore t ht)

end Sobolev

open Penrose.FixedPoint

/-- Simultaneous existence using local scalar energy bounds on smooth
functions. Compactness of the embedding, every drift, and every truncated
height observation are derived from one atlas and one scalar weight. -/
theorem coupledFromCharts {S E H D M V V₀ : Type}
    [NormedAddCommGroup V₀] [InnerProductSpace ℝ V₀]
    [MeasurableSpace M] [TopologicalSpace M] [BorelSpace M] [T2Space M]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    [NormedAddCommGroup S] [InnerProductSpace ℝ S] [CompleteSpace S]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
    [NormedAddCommGroup D] [InnerProductSpace ℝ D] [CompleteSpace D]
    (e : S →L[ℝ] E) (B K : E × H → S →L[ℝ] S) (f : E × H → S)
    (hc : ∀ z, Continuous (fun x => B x z + K x z))
    (hf : Continuous f) {R : ℝ} (hb : ∀ x, ‖f x‖ ≤ R)
    {ell : ℝ} (hell : 0 < ell) {μ : Measure M} (scalar : ScalarFields V₀ μ B K ell)
    {G : H → M → V} {W : E → M → V → V}
    (A : E → H → H) (form : HeightForm μ G W A)
    (source : (E × H) × S → D) (hs : Continuous source)
    (obs : H →L[ℝ] D)
    (fields : EndGeometry scalar f source obs)
    (atlas : SobolevAtlas e fields) :
    ∃ z : S, ∃ h : H, B (e z, h) z + K (e z, h) z = f (e z, h) ∧
      A (e z) h = obs.adjoint (source ((e z, h), z)) ∧
      ‖z‖ ≤ ((ell + 1 + (scalar.estimates hell).constant) / ell) ^ 5 * R := by
  have he := atlas.scalarCompact
  let completeFields : EndFields scalar f source obs :=
    { toEndGeometry := fields, compact := atlas.heightCompact he }
  exact coupledSolve e he B K f (atlas.driftCompact he) hc hf hb hell scalar
    A form source hs obs completeFields


end
end Penrose.Rellich

namespace Penrose.Sobolev

open Filter Topology

/-- The same uniform bound holds on the closure of a linear relation. -/
theorem boundOnClosure {A B : Type} [NormedAddCommGroup A] [NormedSpace ℝ A]
    [NormedAddCommGroup B] [NormedSpace ℝ B] [CompleteSpace B]
    (R : Submodule ℝ (A × B)) {C : ℝ} (hc : 0 ≤ C)
    (h : ∀ p ∈ R, ‖p.2‖ ≤ C * ‖p.1‖) :
    ∀ p ∈ R.topologicalClosure, ‖p.2‖ ≤ C * ‖p.1‖ := by
  have hclosed : IsClosed {p : A × B | ‖p.2‖ ≤ |C| * ‖p.1‖} :=
    isClosed_le continuous_snd.norm (continuous_const.mul continuous_fst.norm)
  rw [abs_of_nonneg hc] at hclosed
  intro p hp
  have hsub : (R : Set (A × B)) ⊆ {p : A × B | ‖p.2‖ ≤ C * ‖p.1‖} :=
    fun q hq => h q hq
  exact closure_minimal hsub hclosed hp

/-- A linear relation with a uniform bound extends uniquely over the closure
of its projected domain. Only the space of second coordinates must be complete. -/
theorem closedGraphFibers {A B : Type} [NormedAddCommGroup A] [NormedSpace ℝ A]
    [NormedAddCommGroup B] [NormedSpace ℝ B] [CompleteSpace B]
    (R : Submodule ℝ (A × B)) {C : ℝ} (hc : 0 ≤ C)
    (h : ∀ p ∈ R, ‖p.2‖ ≤ C * ‖p.1‖) (x : A)
    (hx : x ∈ closure (Prod.fst '' (R : Set (A × B)))) :
    ∃! y : B, (x, y) ∈ R.topologicalClosure := by
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.mp hx
  have hv (n : ℕ) : ∃ b : B, (u n, b) ∈ R := by
    obtain ⟨p, hp, hpn⟩ := hu n
    exact ⟨p.2, by rw [← hpn]; exact hp⟩
  choose v hv using hv
  have hdist (m n : ℕ) : dist (v m) (v n) ≤ C * dist (u m) (u n) := by
    rw [dist_eq_norm, dist_eq_norm]
    exact h _ (R.sub_mem (hv m) (hv n))
  have hca : CauchySeq v := by
    apply Metric.cauchySeq_iff.mpr
    intro ε hε
    have hD : 0 < C + 1 := add_pos_of_nonneg_of_pos hc one_pos
    obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hlim.cauchySeq _ (div_pos hε hD)
    refine ⟨N, fun m hm n hn => ?_⟩
    calc
      dist (v m) (v n) ≤ C * dist (u m) (u n) := hdist m n
      _ ≤ (C + 1) * dist (u m) (u n) :=
        mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) dist_nonneg
      _ < ε := by rw [mul_comm]; exact (lt_div_iff₀ hD).mp (hN m hm n hn)
  obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete hca
  have hxy : (x, y) ∈ R.topologicalClosure :=
    R.isClosed_topologicalClosure.mem_of_tendsto (hlim.prodMk_nhds hy)
      (Eventually.of_forall fun n => R.le_topologicalClosure (hv n))
  refine ⟨y, hxy, ?_⟩
  intro z hz
  have hdiff := boundOnClosure R hc h _ (R.topologicalClosure.sub_mem hz hxy)
  simpa only [Prod.fst_sub, Prod.snd_sub, sub_self, norm_zero, mul_zero,
    norm_le_zero_iff, sub_eq_zero] using hdiff

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Filter Set
open scoped Topology

noncomputable section

/-- Continuous slopes vanish at both thresholds, so their limit selects
the zero representative on the two level sets. -/
private def clipSlope (δ : ℝ) (n : ℕ) (t : ℝ) : ℝ :=
  max 0 (min 1 ((n : ℝ) * (δ - |t|))) / δ

private theorem clipSlope_continuous (δ : ℝ) (n : ℕ) : Continuous (clipSlope δ n) :=
  (continuous_const.max (continuous_const.min
    (continuous_const.mul (continuous_const.sub continuous_abs)))).div_const δ

private theorem clipSlope_bound {δ : ℝ} (hd : 0 < δ) (n : ℕ) (t : ℝ) :
    |clipSlope δ n t| ≤ 1 / δ := by
  unfold clipSlope
  rw [abs_of_nonneg (div_nonneg (le_max_left _ _) hd.le)]
  exact div_le_div_of_nonneg_right (max_le zero_le_one (min_le_left _ _)) hd.le

private theorem clipSlope_zero {δ t : ℝ} (ht : δ ≤ |t|) (n : ℕ) :
    clipSlope δ n t = 0 := by
  have h := mul_nonpos_of_nonneg_of_nonpos (Nat.cast_nonneg (α := ℝ) n)
    (sub_nonpos.mpr ht)
  unfold clipSlope
  rw [max_eq_left ((min_le_right _ _).trans h), zero_div]

private theorem clipSlope_limit (δ t : ℝ) :
    Tendsto (fun n => clipSlope δ n t) atTop (𝓝 (if |t| < δ then 1 / δ else 0)) := by
  apply EventuallyEq.tendsto
  by_cases ht : |t| < δ
  · have h := (tendsto_natCast_atTop_atTop (R := ℝ)).atTop_mul_const (sub_pos.mpr ht)
    filter_upwards [h.eventually_ge_atTop 1] with n hn
    simp [clipSlope, min_eq_left hn, ht]
  · filter_upwards with n
    simp [clipSlope_zero (le_of_not_gt ht), ht]

private def clipPrimitive (δ : ℝ) (n : ℕ) (t : ℝ) : ℝ :=
  ∫ s in (0 : ℝ)..t, clipSlope δ n s

private theorem clipPrimitive_deriv (δ : ℝ) (n : ℕ) (t : ℝ) :
    HasDerivAt (clipPrimitive δ n) (clipSlope δ n t) t := by
  have h := clipSlope_continuous δ n
  exact intervalIntegral.integral_hasDerivAt_right (h.intervalIntegrable _ _)
    (h.stronglyMeasurableAtFilter _ _) h.continuousAt

private theorem clipPrimitive_nonneg_limit {δ : ℝ} (hd : 0 < δ) {t : ℝ} (ht : 0 ≤ t) :
    Tendsto (fun n => clipPrimitive δ n t) atTop (𝓝 (min 1 (t / δ))) := by
  let a := min δ t
  have ha : 0 ≤ a := le_min hd.le ht
  have hreduce (n : ℕ) : clipPrimitive δ n t = ∫ s in Ioc 0 a, clipSlope δ n s := by
    have hz : (∫ s in a..t, clipSlope δ n s) = 0 := by
      rcases le_total δ t with h | h
      · have ha' : a = δ := min_eq_left h
        rw [ha']
        refine (intervalIntegral.integral_congr (g := fun _ => (0 : ℝ)) ?_).trans
          intervalIntegral.integral_zero
        intro x hx
        rw [uIcc_of_le h] at hx
        exact clipSlope_zero (hx.1.trans (le_abs_self _)) n
      · rw [show a = t from min_eq_right h, intervalIntegral.integral_same]
    have h := clipSlope_continuous δ n
    unfold clipPrimitive
    rw [← intervalIntegral.integral_add_adjacent_intervals (h.intervalIntegrable 0 a)
      (h.intervalIntegrable a t), hz, add_zero, intervalIntegral.integral_of_le ha]
  have hexcept : ∀ᵐ s ∂(volume : Measure ℝ), s ≠ δ := by
    simp [ae_iff]
  have hlim : ∀ᵐ s ∂volume.restrict (Ioc 0 a),
      Tendsto (fun n => clipSlope δ n s) atTop (𝓝 (1 / δ)) := by
    filter_upwards [ae_restrict_mem measurableSet_Ioc, ae_restrict_of_ae hexcept]
      with s hs hne
    have hlt : |s| < δ := by
      rw [abs_of_pos hs.1]
      exact lt_of_le_of_ne (hs.2.trans (min_le_left _ _)) hne
    simpa only [hlt, ↓reduceIte] using clipSlope_limit δ s
  have hconst : (∫ _s in Ioc 0 a, (1 / δ : ℝ)) = min 1 (t / δ) := by
    rw [← intervalIntegral.integral_of_le ha, intervalIntegral.integral_const, sub_zero,
      smul_eq_mul, ← mul_div_assoc, mul_one]
    unfold a
    rw [← min_div_div_right hd.le, div_self hd.ne']
  simp_rw [hreduce]
  rw [← hconst]
  exact tendsto_integral_of_dominated_convergence (fun _ => 1 / δ)
    (fun n => (clipSlope_continuous δ n).aestronglyMeasurable)
    (integrableOn_const measure_Ioc_lt_top.ne)
    (fun n => Eventually.of_forall fun s =>
      (Real.norm_eq_abs _).trans_le (clipSlope_bound hd n s)) hlim

private theorem clipPrimitive_odd (δ : ℝ) (n : ℕ) (t : ℝ) :
    clipPrimitive δ n (-t) = -clipPrimitive δ n t := by
  have h := intervalIntegral.integral_comp_neg (a := (0 : ℝ)) (b := t) (clipSlope δ n)
  have he (s : ℝ) : clipSlope δ n (-s) = clipSlope δ n s := by simp [clipSlope]
  simp_rw [he, neg_zero] at h
  unfold clipPrimitive
  rw [intervalIntegral.integral_symm, ← h]

/-- C¹ approximations to the weak clipping test, with uniform derivative
control and pointwise convergence of the derivatives even at ±δ. -/
theorem clipProfiles {δ : ℝ} (hd : 0 < δ) :
    ∃ F : ℕ → ℝ → ℝ, (∀ n, ContDiff ℝ 1 (F n)) ∧ (∀ n, F n 0 = 0) ∧
      (∀ n t, |deriv (F n) t| ≤ 1 / δ) ∧
      (∀ t, Tendsto (fun n => F n t) atTop (𝓝 (FixedPoint.clipTest δ t))) ∧
      (∀ t, Tendsto (fun n => deriv (F n) t) atTop
        (𝓝 (if |t| < δ then 1 / δ else 0))) := by
  have hder (n : ℕ) : deriv (clipPrimitive δ n) = clipSlope δ n :=
    funext fun t => (clipPrimitive_deriv δ n t).deriv
  refine ⟨clipPrimitive δ, ?_, ?_, ?_, ?_, ?_⟩
  · intro n
    refine contDiff_one_iff_deriv.mpr ⟨fun t => (clipPrimitive_deriv δ n t).differentiableAt, ?_⟩
    rw [hder]
    exact clipSlope_continuous δ n
  · intro n
    exact intervalIntegral.integral_same
  · intro n t
    rw [hder]
    exact clipSlope_bound hd n t
  · intro t
    unfold FixedPoint.clipTest
    rcases le_total 0 t with ht | ht
    · have hmin : -1 ≤ min 1 (t / δ) :=
        le_trans (by norm_num : (-1 : ℝ) ≤ 0) (le_min zero_le_one (div_nonneg ht hd.le))
      rw [max_eq_right hmin]
      exact clipPrimitive_nonneg_limit hd ht
    · have limit := (clipPrimitive_nonneg_limit hd (neg_nonneg.mpr ht)).neg
      have hlo : t / δ ≤ 1 := (div_nonpos_of_nonpos_of_nonneg ht hd.le).trans zero_le_one
      rw [min_eq_right hlo]
      rw [← max_neg_neg, neg_div, neg_neg] at limit
      simpa only [clipPrimitive_odd, neg_neg] using limit
  · intro t
    simp_rw [hder]
    exact clipSlope_limit δ t

end
end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Filter
open scoped Topology ENNReal

/-- A common Lᵖ majorant and almost everywhere convergence yield actual
convergent Lᵖ representatives, also on spaces of infinite measure. -/
theorem dominatedLp {M V : Type} [MeasurableSpace M] [NormedAddCommGroup V]
    {μ : Measure M} {p : ENNReal} [Fact (1 ≤ p)] (hp : p ≠ ⊤)
    (f : ℕ → M → V) (g : M → V) (B : M → ℝ) (hB : MemLp B p μ)
    (hm : ∀ n, AEStronglyMeasurable (f n) μ)
    (hb : ∀ n, ∀ᵐ t ∂μ, ‖f n t‖ ≤ B t)
    (ht : ∀ᵐ t ∂μ, Tendsto (fun n => f n t) atTop (𝓝 (g t))) :
    ∃ (u : ℕ → Lp V p μ) (w : Lp V p μ), (∀ n, (u n : M → V) =ᵐ[μ] f n) ∧
      (w : M → V) =ᵐ[μ] g ∧ Tendsto u atTop (𝓝 w) := by
  have hp₀ : p ≠ 0 := (zero_lt_one.trans_le (Fact.out : 1 ≤ p)).ne'
  have hr := ENNReal.toReal_pos hp₀ hp
  have hg := aestronglyMeasurable_of_tendsto_ae atTop hm ht
  have hgB : ∀ᵐ t ∂μ, ‖g t‖ ≤ B t := by
    filter_upwards [ht, ae_all_iff.mpr hb] with t hlim hbounds
    exact le_of_tendsto' hlim.norm hbounds
  have hf (n : ℕ) : MemLp (f n) p μ := hB.mono' (hm n) (hb n)
  have hgm : MemLp g p μ := hB.mono' hg hgB
  refine ⟨fun n => (hf n).toLp (f n), hgm.toLp g, fun n => (hf n).coeFn_toLp,
    hgm.coeFn_toLp, ?_⟩
  apply (Lp.tendsto_Lp_iff_tendsto_eLpNorm'' f hf g hgm).mpr
  let F (n : ℕ) (t : M) := ‖(f n - g) t‖ₑ ^ p.toReal
  let D (t : M) := ‖(B + B) t‖ₑ ^ p.toReal
  have hFm (n : ℕ) : AEMeasurable (F n) μ := ((hm n).sub hg).enorm.pow_const _
  have hdom (n : ℕ) : F n ≤ᵐ[μ] D := by
    filter_upwards [hb n, hgB] with t hf₀ hg₀
    apply ENNReal.rpow_le_rpow _ hr.le
    rw [← ofReal_norm, ← ofReal_norm]
    apply ENNReal.ofReal_le_ofReal
    exact (norm_sub_le _ _).trans ((add_le_add hf₀ hg₀).trans (le_abs_self _))
  have hD : (∫⁻ t, D t ∂μ) ≠ ∞ :=
    (lintegral_rpow_enorm_lt_top_of_eLpNorm_lt_top hp₀ hp (hB.add hB).eLpNorm_lt_top).ne
  have hlim : ∀ᵐ t ∂μ, Tendsto (fun n => F n t) atTop (𝓝 0) := by
    filter_upwards [ht] with t h
    simpa only [F, Pi.sub_apply, sub_self, enorm_zero, ENNReal.zero_rpow_of_pos hr] using
      ((h.sub_const (g t)).enorm.ennrpow_const p.toReal)
  have hi : Tendsto (fun n => ∫⁻ t, F n t ∂μ) atTop (𝓝 0) := by
    simpa only [lintegral_zero] using
      tendsto_lintegral_of_dominated_convergence' (f := fun _ => (0 : ENNReal)) D hFm hdom hD hlim
  have he (n : ℕ) : eLpNorm (f n - g) p μ = (∫⁻ t, F n t ∂μ) ^ (1 / p.toReal) :=
    eLpNorm_eq_lintegral_rpow_enorm_toReal hp₀ hp ((hm n).sub hg)
  simp_rw [he]
  simpa only [ENNReal.zero_rpow_of_pos (one_div_pos.mpr hr)] using
    hi.ennrpow_const (1 / p.toReal)

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Filter
open scoped Topology

/-- Every norm-convergent Lᵖ sequence with finite exponent has a strictly
increasing subsequence of representatives converging almost everywhere. -/
theorem lpSubsequence {M V : Type} [MeasurableSpace M] [NormedAddCommGroup V]
    {μ : Measure M} {p : ENNReal} [hp₁ : Fact (1 ≤ p)] (hp : p ≠ ⊤)
    {u : ℕ → Lp V p μ} {v : Lp V p μ} (h : Tendsto u atTop (𝓝 v)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ᵐ t ∂μ, Tendsto (fun n => u (φ n) t) atTop (𝓝 (v t)) := by
  have hm : TendstoInMeasure μ (fun n => ⇑(u n)) atTop ⇑v :=
    tendstoInMeasure_of_tendsto_eLpNorm_of_ne_top (zero_lt_one.trans_le hp₁.elim).ne' hp
      ((Lp.tendsto_Lp_iff_tendsto_eLpNorm' u v).mp h)
  exact hm.exists_seq_tendsto_ae

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Filter
open scoped Topology ENNReal

/-- A uniformly bounded scalar multiplier converging almost everywhere acts
strongly on convergent L² fields. Only the fixed field is subjected to
dominated convergence, so no common pointwise bound on the input sequence
is required. -/
theorem lpMultiplierLimit {M V : Type} [MeasurableSpace M] [NormedAddCommGroup V]
    [NormedSpace ℝ V] {μ : Measure M}
    (u : ℕ → Lp V 2 μ) (v : Lp V 2 μ) (hu : Tendsto u atTop (𝓝 v))
    (a : ℕ → M → ℝ) (b : M → ℝ) {L : ℝ} (hL : 0 ≤ L)
    (hm : ∀ n, AEStronglyMeasurable (a n) μ)
    (hb : ∀ n, ∀ᵐ t ∂μ, |a n t| ≤ L)
    (ht : ∀ᵐ t ∂μ, Tendsto (fun n => a n t) atTop (𝓝 (b t))) :
    ∃ (f : ℕ → Lp V 2 μ) (g : Lp V 2 μ),
      (∀ n, (f n : M → V) =ᵐ[μ] (fun t => a n t • u n t)) ∧
      (g : M → V) =ᵐ[μ] (fun t => b t • v t) ∧ Tendsto f atTop (𝓝 g) := by
  have hmul (n : ℕ) (w : Lp V 2 μ) :
      ∀ᵐ t ∂μ, ‖a n t • w t‖ ≤ L * ‖w t‖ := by
    filter_upwards [hb n] with t hat
    rw [norm_smul, Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_right hat (norm_nonneg _)
  have hB : MemLp (fun t => ‖L • v t‖) 2 μ :=
    ((Lp.memLp v).const_smul L).norm
  have hfix (n : ℕ) : ∀ᵐ t ∂μ, ‖a n t • v t‖ ≤ ‖L • v t‖ := by
    filter_upwards [hmul n v] with t h
    simpa only [norm_smul, Real.norm_eq_abs, abs_of_nonneg hL] using h
  obtain ⟨w, g, hw, hg, hwlim⟩ := dominatedLp (p := 2) (by simp)
    (fun n t => a n t • v t) (fun t => b t • v t) _ hB
    (fun n => (hm n).smul (Lp.aestronglyMeasurable v)) hfix
    (ht.mono fun t h => h.smul_const (v t))
  let d (n : ℕ) (t : M) := a n t • (u n - v) t
  have hd (n : ℕ) : MemLp (d n) 2 μ :=
    (Lp.memLp (u n - v)).of_le_mul
      ((hm n).smul (Lp.aestronglyMeasurable (u n - v))) (hmul n (u n - v))
  let D (n : ℕ) := (hd n).toLp (d n)
  have hD (n : ℕ) : (D n : M → V) =ᵐ[μ] d n := (hd n).coeFn_toLp
  have hbound (n : ℕ) : ‖D n‖ ≤ L * ‖u n - v‖ := by
    apply Lp.norm_le_mul_norm_of_ae_le_mul
    filter_upwards [hD n, hmul n (u n - v)] with t he h
    rw [he]
    exact h
  have hzero : Tendsto D atTop (𝓝 0) := by
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    apply squeeze_zero (fun _ => norm_nonneg _) hbound
    simpa only [mul_zero] using (tendsto_iff_norm_sub_tendsto_zero.mp hu).const_mul L
  refine ⟨fun n => D n + w n, g, ?_, hg, ?_⟩
  · intro n
    filter_upwards [Lp.coeFn_add (D n) (w n), hD n, hw n, Lp.coeFn_sub (u n) v]
      with t hsum he hwt hsub
    rw [hsum, Pi.add_apply, he, hwt]
    unfold d
    rw [hsub, Pi.sub_apply, smul_sub, sub_add_cancel]
  · simpa only [zero_add] using hzero.add hwlim

end Penrose.Sobolev

open MeasureTheory
open scoped ENNReal

namespace Penrose.Sobolev

private theorem lpIntegralPower {M V : Type} [MeasurableSpace M] [NormedAddCommGroup V]
    {μ : Measure M} (n : ℕ) (hn : n ≠ 0) (u : Lp V (n : ℝ≥0∞) μ) :
    Integrable (fun t => ‖u t‖ ^ n) μ ∧ (∫ t, ‖u t‖ ^ n ∂μ) = ‖u‖ ^ n := by
  have hi := (Lp.memLp u).integrable_norm_pow hn
  refine ⟨hi, ?_⟩
  have hpos : 0 ≤ᵐ[μ] fun t => ‖u t‖ ^ n :=
    Filter.Eventually.of_forall fun t => pow_nonneg (norm_nonneg (u t)) n
  have hnorm : eLpNorm u (n : ℝ≥0∞) μ ^ n = ∫⁻ t, ‖u t‖ₑ ^ n ∂μ := by
    have hn' : (n : NNReal) ≠ 0 := Nat.cast_ne_zero.mpr hn
    simpa only [ENNReal.coe_natCast, NNReal.coe_natCast, ENNReal.rpow_natCast] using
      eLpNorm_nnreal_pow_eq_lintegral hn' (Lp.aestronglyMeasurable u)
  rw [integral_eq_lintegral_of_nonneg_ae hpos hi.aestronglyMeasurable,
    Lp.norm_def, ← ENNReal.toReal_pow, hnorm]
  simp only [ENNReal.ofReal_pow (norm_nonneg _), ofReal_norm]

/-- The integral of the pointwise squared norm is the squared L² norm. -/
theorem lpEnergy {M V : Type} [MeasurableSpace M] [NormedAddCommGroup V]
    {μ : Measure M} (u : Lp V 2 μ) :
    Integrable (fun t => ‖u t‖ ^ 2) μ ∧ (∫ t, ‖u t‖ ^ 2 ∂μ) = ‖u‖ ^ 2 :=
  lpIntegralPower 2 (by decide) u

/-- Sixth moment of a scalar L⁶ field. -/
theorem lpSixth {M : Type} [MeasurableSpace M] {μ : Measure M} (u : Lp ℝ 6 μ) :
    Integrable (fun t => |u t| ^ 6) μ ∧ (∫ t, |u t| ^ 6 ∂μ) = ‖u‖ ^ 6 := by
  simpa only [Real.norm_eq_abs] using lpIntegralPower 6 (by decide) u

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory

private theorem lipschitzOfDeriv (F : ℝ → ℝ) {L : ℝ} (hL : 0 ≤ L)
    (hf : ContDiff ℝ 1 F) (hd : ∀ t, |deriv F t| ≤ L) : LipschitzWith ⟨L, hL⟩ F := by
  apply lipschitzWith_of_nnnorm_deriv_le (hf.differentiable one_ne_zero)
  intro t
  apply NNReal.coe_le_coe.mp
  change ‖deriv F t‖ ≤ L
  rw [Real.norm_eq_abs]
  exact hd t

/-- A bounded derivative controls growth relative to the zero value. -/
theorem growthOfDeriv (F : ℝ → ℝ) {L : ℝ} (hL : 0 ≤ L)
    (hf : ContDiff ℝ 1 F) (h0 : F 0 = 0) (hd : ∀ t, |deriv F t| ≤ L) :
    ∀ t, |F t| ≤ L * |t| := by
  intro t
  have ht : dist (F t) (F 0) ≤ L * dist t 0 := (lipschitzOfDeriv F hL hf hd).dist_le_mul t 0
  simpa only [Real.dist_eq, h0, sub_zero] using ht

local instance lpSixAtLeastOne : Fact (1 ≤ (6 : ENNReal)) := ⟨by norm_num⟩

/-- Composition by a scalar function fixing zero acts continuously on L⁶,
and agrees almost everywhere with pointwise composition. -/
theorem liftLipschitz {M : Type} [MeasurableSpace M] (μ : Measure M)
    (F : ℝ → ℝ) {L : ℝ} (hL : 0 ≤ L) (hf : ContDiff ℝ 1 F) (h0 : F 0 = 0)
    (hd : ∀ t, |deriv F t| ≤ L) :
    ∃ T : Lp ℝ 6 μ → Lp ℝ 6 μ, Continuous T ∧
      ∀ z, (T z : M → ℝ) =ᵐ[μ] (fun t => F (z t)) := by
  have h := lipschitzOfDeriv F hL hf hd
  exact ⟨h.compLp h0, h.continuous_compLp h0, fun z => h.coeFn_compLp h0 z⟩

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory

local instance : Fact (1 ≤ (6 : ENNReal)) := ⟨by norm_num⟩

/-- Multiplying by the square root of an L^(3/2) weight realizes the weighted
square integral as the ordinary squared L² norm of a continuous linear image.
This also allows the weight to vanish on sets of positive measure. -/
theorem weightedEmbedding {M : Type} [MeasurableSpace M] (μ : Measure M)
    (w : M → ℝ) (hw : Measurable w) (hn : ∀ x, 0 ≤ w x)
    (hi : Integrable (fun t => w t ^ (3 / 2 : ℝ)) μ) :
    ∃ E : Lp ℝ 6 μ →L[ℝ] Lp ℝ 2 μ,
      (∀ z, (E z : M → ℝ) =ᵐ[μ] fun t => Real.sqrt (w t) * z t) ∧
      ∀ z, ‖E z‖ ^ 2 = ∫ t, w t * (z t) ^ 2 ∂μ := by
  let F (z : Lp ℝ 6 μ) (t : M) := Real.sqrt (w t) * z t
  have hm (z : Lp ℝ 6 μ) : Measurable (F z) :=
    hw.sqrt.mul (Lp.stronglyMeasurable z).measurable
  have hsq (z : Lp ℝ 6 μ) (t : M) : ‖F z t‖ ^ 2 = w t * (z t) ^ 2 := by
    unfold F
    rw [Real.norm_eq_abs, sq_abs, mul_pow, Real.sq_sqrt (hn t)]
  have hlp (z : Lp ℝ 6 μ) : MemLp (F z) 2 μ := by
    apply (integrable_norm_rpow_iff (hm z).aestronglyMeasurable
      (by norm_num : (2 : ENNReal) ≠ 0) (by simp)).mp
    simp only [ENNReal.toReal_ofNat, Real.rpow_two, hsq]
    exact Rellich.weightedSquareIntegrable (Lp.stronglyMeasurable z).measurable
      (lpSixth z).1 hw hn hi
  let L (z : Lp ℝ 6 μ) : Lp ℝ 2 μ := (hlp z).toLp (F z)
  have hL (z : Lp ℝ 6 μ) : (L z : M → ℝ) =ᵐ[μ] F z := (hlp z).coeFn_toLp
  let A : Lp ℝ 6 μ →ₗ[ℝ] Lp ℝ 2 μ := {
    toFun := L
    map_add' := by
      intro x y
      apply Lp.ext
      filter_upwards [hL (x + y), Lp.coeFn_add (L x) (L y), hL x, hL y,
        Lp.coeFn_add x y] with t hxy hab hx hy he
      simp only [hxy, hab, Pi.add_apply, hx, hy, F, he, mul_add]
    map_smul' := by
      intro c x
      change L (c • x) = c • L x
      apply Lp.ext
      filter_upwards [hL (c • x), Lp.coeFn_smul c (L x), hL x,
        Lp.coeFn_smul c x] with t hcx ha hx he
      simp only [hcx, ha, Pi.smul_apply, hx, F, he, smul_eq_mul]
      ring }
  have energy (z : Lp ℝ 6 μ) : ‖A z‖ ^ 2 = ∫ t, w t * (z t) ^ 2 ∂μ := by
    rw [← (lpEnergy (A z)).2]
    change (∫ t, ‖L z t‖ ^ 2 ∂μ) = _
    apply integral_congr_ae
    filter_upwards [hL z] with t ht
    rw [ht, hsq]
  let C := (∫ t, w t ^ (3 / 2 : ℝ) ∂μ) ^ (2 / 3 : ℝ)
  have hC : 0 ≤ C := Real.rpow_nonneg (integral_nonneg fun t => Real.rpow_nonneg (hn t) _) _
  have hbound (z : Lp ℝ 6 μ) : ‖A z‖ ≤ Real.sqrt C * ‖z‖ := by
    have h := Rellich.weightedTailBound (Lp.stronglyMeasurable z).measurable
      (lpSixth z).1 hw hn hi Set.univ
    have hpow : (‖z‖ ^ (6 : ℕ)) ^ (1 / 3 : ℝ) = ‖z‖ ^ (2 : ℕ) := by
      rw [← Real.rpow_natCast_mul (norm_nonneg z)]
      norm_num
    rw [Measure.restrict_univ, (lpSixth z).2, hpow] at h
    apply (sq_le_sq₀ (norm_nonneg _) (mul_nonneg (Real.sqrt_nonneg _) (norm_nonneg _))).mp
    rw [energy, mul_pow, Real.sq_sqrt hC]
    exact h
  exact ⟨A.mkContinuous (Real.sqrt C) hbound, hL, energy⟩

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Filter ContinuousLinearMap
open scoped ENNReal

section

local instance : Fact ((1 : ENNReal) ≤ 6) := ⟨by norm_num⟩

/-- Multiplication by a bounded scalar coefficient with an L³ gradient
is a continuous linear operation on the L² gradient and L⁶ value pair.
The mixed term uses the exact Hölder relation 1/6 + 1/3 = 1/2. -/
theorem productLift {M V : Type} [MeasurableSpace M] [NormedAddCommGroup V]
    [NormedSpace ℝ V] {μ : Measure M} (m : M → ℝ) (g : M → V)
    (hm : MemLp m ⊤ μ) (hg : MemLp g 3 μ) :
    ∃ L : Lp V 2 μ × Lp ℝ 6 μ →L[ℝ] Lp V 2 μ × Lp ℝ 6 μ,
      ∀ (a : Lp V 2 μ) (b : Lp ℝ 6 μ),
        (∀ᵐ t ∂μ, (L (a, b)).1 t = m t • a t + b t • g t) ∧
        (∀ᵐ t ∂μ, (L (a, b)).2 t = m t * b t) := by
  let : Fact ((1 : ENNReal) ≤ 3) := ⟨by norm_num⟩
  let : ENNReal.HolderTriple 6 3 2 := by
    rw [ENNReal.holderTriple_iff]
    apply (ENNReal.toReal_eq_toReal_iff' (by finiteness) (by finiteness)).mp
    rw [ENNReal.toReal_add (by finiteness) (by finiteness)]
    norm_num
  let B : ℝ →L[ℝ] V →L[ℝ] V := lsmul ℝ ℝ
  let C : ℝ →L[ℝ] ℝ →L[ℝ] ℝ := lsmul ℝ ℝ
  let T := B.holderL μ ∞ 2 2 (hm.toLp m)
  let U := (B.holderL μ 6 3 2).flip (hg.toLp g)
  let W := C.holderL μ ∞ 6 6 (hm.toLp m)
  let π₁ := ContinuousLinearMap.fst ℝ (Lp V 2 μ) (Lp ℝ 6 μ)
  let π₂ := ContinuousLinearMap.snd ℝ (Lp V 2 μ) (Lp ℝ 6 μ)
  refine ⟨(T.comp π₁ + U.comp π₂).prod (W.comp π₂), ?_⟩
  intro a b
  constructor
  · change ∀ᵐ t ∂μ, (T a + U b : Lp V 2 μ) t = m t • a t + b t • g t
    have ht : ∀ᵐ t ∂μ, T a t = (hm.toLp m) t • a t :=
      B.coeFn_holder (r := 2) (hm.toLp m) a
    have hu : ∀ᵐ t ∂μ, U b t = b t • (hg.toLp g) t :=
      B.coeFn_holder (r := 2) b (hg.toLp g)
    filter_upwards [Lp.coeFn_add (T a) (U b), ht, hu, hm.coeFn_toLp, hg.coeFn_toLp]
      with t hsum hT hU hm₀ hg₀
    rw [hsum, Pi.add_apply, hT, hU, hm₀, hg₀]
  · change ∀ᵐ t ∂μ, W b t = m t * b t
    have hw : ∀ᵐ t ∂μ, W b t = (hm.toLp m) t * b t :=
      C.coeFn_holder (r := 6) (hm.toLp m) b
    filter_upwards [hw, hm.coeFn_toLp] with t hW hm₀
    rw [hW, hm₀]

end

end Penrose.Sobolev

namespace Penrose.Sobolev

open Filter MeasureTheory
open scoped Topology

noncomputable section

local instance heightSix : Fact (1 ≤ (6 : ENNReal)) := ⟨by norm_num⟩

variable {M S : Type} [MeasurableSpace M] [NormedAddCommGroup S] [InnerProductSpace ℝ S]
  {μ : Measure M} (v : S →L[ℝ] Lp ℝ 6 μ)

/-- The height space adds an L² value to a homogeneous scalar and requires
the two representatives of that value to agree almost everywhere. -/
def heightSpace : Submodule ℝ (WithLp 2 (S × Lp ℝ 2 μ)) where
  carrier := {p | (p.ofLp.2 : M → ℝ) =ᵐ[μ] (v p.ofLp.1 : M → ℝ)}
  zero_mem' := by
    change ((0 : Lp ℝ 2 μ) : M → ℝ) =ᵐ[μ] (v 0 : M → ℝ)
    rw [map_zero]
    exact (Lp.coeFn_zero ℝ 2 μ).trans (Lp.coeFn_zero ℝ 6 μ).symm
  add_mem' := by
    intro a b ha hb
    change (a.snd : M → ℝ) =ᵐ[μ] (v a.fst : M → ℝ) at ha
    change (b.snd : M → ℝ) =ᵐ[μ] (v b.fst : M → ℝ) at hb
    change ((a.snd + b.snd : Lp ℝ 2 μ) : M → ℝ) =ᵐ[μ] (v (a.fst + b.fst) : M → ℝ)
    rw [map_add]
    exact (Lp.coeFn_add _ _).trans ((ha.add hb).trans (Lp.coeFn_add _ _).symm)
  smul_mem' := by
    intro r a ha
    change (a.snd : M → ℝ) =ᵐ[μ] (v a.fst : M → ℝ) at ha
    change ((r • a.snd : Lp ℝ 2 μ) : M → ℝ) =ᵐ[μ] (v (r • a.fst) : M → ℝ)
    rw [map_smul]
    exact (Lp.coeFn_smul r _).trans ((ha.const_smul r).trans (Lp.coeFn_smul r _).symm)

/-- Pass to a subsequence for the L² values, then a further subsequence
for the L⁶ values. Uniqueness of the pointwise limit gives closedness. -/
theorem heightSpaceClosed :
    IsClosed (heightSpace v : Set (WithLp 2 (S × Lp ℝ 2 μ))) := by
  apply isClosed_of_closure_subset
  intro p hp
  obtain ⟨u, hu, h⟩ := mem_closure_iff_seq_limit.mp hp
  have h2 : Tendsto (fun n => (u n).snd) atTop (𝓝 p.snd) :=
    ((WithLp.sndL 2 ℝ S (Lp ℝ 2 μ)).continuous.tendsto p).comp h
  have h6 : Tendsto (fun n => v (u n).fst) atTop (𝓝 (v p.fst)) :=
    ((v.comp (WithLp.fstL 2 ℝ S (Lp ℝ 2 μ))).continuous.tendsto p).comp h
  obtain ⟨φ, hφ, hval⟩ := lpSubsequence ENNReal.ofNat_ne_top h2
  obtain ⟨ψ, hψ, hscalar⟩ := lpSubsequence ENNReal.ofNat_ne_top (h6.comp hφ.tendsto_atTop)
  have heq : ∀ᵐ t ∂μ, ∀ n, (u n).snd t = v (u n).fst t :=
    ae_all_iff.mpr fun n => hu n
  change (p.snd : M → ℝ) =ᵐ[μ] (v p.fst : M → ℝ)
  filter_upwards [heq, hval, hscalar] with t ht ht2 ht6
  have ht2' : Tendsto (fun n => v (u (φ (ψ n))).fst t) atTop (𝓝 (p.snd t)) :=
    (ht2.comp hψ.tendsto_atTop).congr' (Eventually.of_forall fun n => ht (φ (ψ n)))
  exact tendsto_nhds_unique ht2' ht6

instance heightSpaceComplete [CompleteSpace S] : CompleteSpace ↥(heightSpace v) :=
  (heightSpaceClosed v).isComplete.completeSpace_coe

/-- Forget the additional L² control. -/
def heightScalar : ↥(heightSpace v) →L[ℝ] S :=
  (WithLp.fstL 2 ℝ S (Lp ℝ 2 μ)).comp (heightSpace v).subtypeL

/-- The L² observation of a height. -/
def heightObservation : ↥(heightSpace v) →L[ℝ] Lp ℝ 2 μ :=
  (WithLp.sndL 2 ℝ S (Lp ℝ 2 μ)).comp (heightSpace v).subtypeL

theorem heightObservationNorm : ‖heightObservation v‖ ≤ 1 := by
  refine (heightObservation v).opNorm_le_bound zero_le_one (fun x => ?_)
  rw [one_mul]
  exact WithLp.norm_snd_le S x.val

theorem heightAgreement (x : ↥(heightSpace v)) :
    (heightObservation v x : M → ℝ) =ᵐ[μ] (v (heightScalar v x) : M → ℝ) :=
  x.property

theorem heightNormSq (x : ↥(heightSpace v)) :
    ‖x‖ ^ 2 = ‖heightScalar v x‖ ^ 2 + ‖heightObservation v x‖ ^ 2 :=
  WithLp.prod_norm_sq_eq_of_L2 x.val

end

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory

/-- The scalar height and its gradient in the Euclidean product norm. -/
def jetPair {V : Type*} (v : ℝ) (g : V) : WithLp 2 (ℝ × V) :=
  WithLp.toLp 2 (v, g)

theorem jetPair_sq {V : Type*} [NormedAddCommGroup V] (v : ℝ) (g : V) :
    ‖jetPair v g‖ ^ 2 = v ^ 2 + ‖g‖ ^ 2 := by
  rw [WithLp.prod_norm_sq_eq_of_L2]
  change ‖v‖ ^ 2 + ‖g‖ ^ 2 = _
  rw [Real.norm_eq_abs, sq_abs]

theorem jetPair_sub {V : Type*} [NormedAddCommGroup V] (a b : ℝ) (g h : V) :
    jetPair (a - b) (g - h) = jetPair a g - jetPair b h := rfl

variable {M V : Type} [MeasurableSpace M] [NormedAddCommGroup V] {μ : Measure M}

theorem jetPair_measurable (a : Lp ℝ 2 μ) (g : Lp V 2 μ) :
    StronglyMeasurable (fun t => jetPair (a t) (g t)) :=
  (WithLp.prod_continuous_toLp 2 ℝ V).comp_stronglyMeasurable
    ((Lp.stronglyMeasurable a).prodMk (Lp.stronglyMeasurable g))

/-- The integral of the paired field's energy is the sum of the scalar
and gradient energies, with no factor from replacing the product norm. -/
theorem jetPair_integral (a : Lp ℝ 2 μ) (g : Lp V 2 μ) :
    Integrable (fun t => ‖jetPair (a t) (g t)‖ ^ 2) μ ∧
      (∫ t, ‖jetPair (a t) (g t)‖ ^ 2 ∂μ) = ‖a‖ ^ 2 + ‖g‖ ^ 2 := by
  obtain ⟨ha, hea⟩ := lpEnergy a
  obtain ⟨hg, heg⟩ := lpEnergy g
  simp only [Real.norm_eq_abs, sq_abs] at ha hea
  simp only [jetPair_sq]
  refine ⟨ha.add hg, ?_⟩
  rw [integral_add ha hg, hea, heg]

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Set

variable {M : Type} [MeasurableSpace M]

/-- The contraction of L² given by cutting a function down to a measurable
core. The core itself may have infinite measure. -/
noncomputable def coreProjection (μ : Measure M) (s : Set M) (hs : MeasurableSet s) :
    Lp ℝ 2 μ →L[ℝ] Lp ℝ 2 μ := by
  let P (z : Lp ℝ 2 μ) := ((Lp.memLp z).indicator hs).toLp (s.indicator z)
  have hp (z : Lp ℝ 2 μ) : (P z : M → ℝ) =ᵐ[μ] s.indicator z :=
    ((Lp.memLp z).indicator hs).coeFn_toLp
  let L : Lp ℝ 2 μ →ₗ[ℝ] Lp ℝ 2 μ := {
    toFun := P
    map_add' := by
      intro x y
      apply Lp.ext
      filter_upwards [hp (x + y), Lp.coeFn_add (P x) (P y), hp x, hp y,
        Lp.coeFn_add x y] with t hxy hsum hx hy he
      rw [hxy, hsum, Pi.add_apply, hx, hy]
      by_cases ht : t ∈ s
      · rw [indicator_of_mem ht, indicator_of_mem ht, indicator_of_mem ht, he, Pi.add_apply]
      · simp only [indicator_of_notMem ht, add_zero]
    map_smul' := by
      intro c x
      change P (c • x) = c • P x
      apply Lp.ext
      filter_upwards [hp (c • x), Lp.coeFn_smul c (P x), hp x, Lp.coeFn_smul c x]
        with t hcx ha hx he
      rw [hcx, ha, Pi.smul_apply, hx]
      by_cases ht : t ∈ s
      · rw [indicator_of_mem ht, indicator_of_mem ht, he, Pi.smul_apply]
      · simp only [indicator_of_notMem ht, smul_zero] }
  apply L.mkContinuous 1
  intro z
  rw [one_mul]
  apply Lp.norm_le_norm_of_ae_le
  change ∀ᵐ t ∂μ, ‖P z t‖ ≤ ‖z t‖
  filter_upwards [hp z] with t ht
  rw [ht]
  exact norm_indicator_le_norm_self z t

theorem coreProjection_ae (μ : Measure M) (s : Set M) (hs : MeasurableSet s)
    (z : Lp ℝ 2 μ) :
    (coreProjection μ s hs z : M → ℝ) =ᵐ[μ] s.indicator z :=
  ((Lp.memLp z).indicator hs).coeFn_toLp

theorem coreProjection_adjoint (μ : Measure M) (s : Set M) (hs : MeasurableSet s) :
    ContinuousLinearMap.adjoint (coreProjection μ s hs) = coreProjection μ s hs := by
  apply LinearMap.IsSymmetric.clm_adjoint_eq
  intro x y
  change inner ℝ (coreProjection μ s hs x) y = inner ℝ x (coreProjection μ s hs y)
  rw [L2.inner_def, L2.inner_def]
  apply integral_congr_ae
  filter_upwards [coreProjection_ae μ s hs x, coreProjection_ae μ s hs y] with t hx hy
  rw [hx, hy]
  by_cases ht : t ∈ s <;> simp [ht]

theorem coreProjection_idempotent (μ : Measure M) (s : Set M) (hs : MeasurableSet s)
    (z : Lp ℝ 2 μ) :
    coreProjection μ s hs (coreProjection μ s hs z) = coreProjection μ s hs z := by
  apply Lp.ext
  filter_upwards [coreProjection_ae μ s hs (coreProjection μ s hs z),
    coreProjection_ae μ s hs z] with t h₁ h₂
  rw [h₁]
  by_cases ht : t ∈ s <;> simp [ht, h₂]

theorem coreProjection_norm_sq (μ : Measure M) (s : Set M) (hs : MeasurableSet s)
    (z : Lp ℝ 2 μ) :
    ‖coreProjection μ s hs z‖ ^ 2 = ∫ t in s, (z t) ^ 2 ∂μ := by
  rw [← (lpEnergy (coreProjection μ s hs z)).2, ← integral_indicator hs]
  apply integral_congr_ae
  filter_upwards [coreProjection_ae μ s hs z] with t ht
  rw [ht, Real.norm_eq_abs, sq_abs]
  by_cases h : t ∈ s <;> simp [h]

theorem coreProjection_compl_sq (μ : Measure M) (s : Set M) (hs : MeasurableSet s)
    (z : Lp ℝ 2 μ) :
    ‖z - coreProjection μ s hs z‖ ^ 2 = ∫ t in sᶜ, (z t) ^ 2 ∂μ := by
  have hcomp : z - coreProjection μ s hs z = coreProjection μ sᶜ hs.compl z := by
    apply Lp.ext
    filter_upwards [Lp.coeFn_sub z (coreProjection μ s hs z),
      coreProjection_ae μ s hs z, coreProjection_ae μ sᶜ hs.compl z] with t he hz hc
    rw [he, hc, indicator_compl, Pi.sub_apply, Pi.sub_apply, hz]
  rw [hcomp, coreProjection_norm_sq]

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory
attribute [local instance] heightSix

/-- The scalar height and the isometric gradient jointly define a linear
isometric map into the L² space of pointwise Hilbert products. -/
theorem jetOperator {M S V : Type} [MeasurableSpace M] [NormedAddCommGroup S]
    [InnerProductSpace ℝ S] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} (v : S →L[ℝ] Lp ℝ 6 μ) (g : S →L[ℝ] Lp V 2 μ)
    (hg : ∀ x, ‖g x‖ = ‖x‖) :
    ∃ J : ↥(heightSpace v) →L[ℝ] Lp (WithLp 2 (ℝ × V)) 2 μ,
      (∀ h, ‖J h‖ = ‖h‖) ∧ ∀ h, (J h : M → WithLp 2 (ℝ × V)) =ᵐ[μ]
        fun t => jetPair (heightObservation v h t) (g (heightScalar v h) t) := by
  let a := heightObservation v
  let d := g.comp (heightScalar v)
  let F (h : ↥(heightSpace v)) (t : M) := jetPair (a h t) (d h t)
  have hF (h) : MemLp (F h) 2 μ :=
    (memLp_two_iff_integrable_sq_norm
      (jetPair_measurable (a h) (d h)).aestronglyMeasurable).mpr
        (jetPair_integral (a h) (d h)).1
  let J (h : ↥(heightSpace v)) := (hF h).toLp (F h)
  have hJ (h) : (J h : M → WithLp 2 (ℝ × V)) =ᵐ[μ] F h := (hF h).coeFn_toLp
  have hadd (h k) : J (h + k) = J h + J k := by
    apply Lp.ext
    refine (hJ _).trans (Filter.EventuallyEq.trans ?_ (Lp.coeFn_add _ _).symm)
    filter_upwards [hJ h, hJ k, Lp.coeFn_add (a h) (a k), Lp.coeFn_add (d h) (d k)]
      with t ht kt ha hd
    simp only [F, map_add, Pi.add_apply, ht, kt, ha, hd]
    rfl
  have hsmul (r : ℝ) (h) : J (r • h) = r • J h := by
    apply Lp.ext
    refine (hJ _).trans (Filter.EventuallyEq.trans ?_ (Lp.coeFn_smul _ _).symm)
    filter_upwards [hJ h, Lp.coeFn_smul r (a h), Lp.coeFn_smul r (d h)]
      with t ht ha hd
    simp only [F, map_smul, Pi.smul_apply, ht, ha, hd]
    rfl
  have hiso (h) : ‖J h‖ = ‖h‖ := by
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    calc
      ‖J h‖ ^ 2 = ∫ t, ‖J h t‖ ^ 2 ∂μ := (lpEnergy (J h)).2.symm
      _ = ∫ t, ‖F h t‖ ^ 2 ∂μ := by
        apply integral_congr_ae
        filter_upwards [hJ h] with t ht
        rw [ht]
      _ = ‖a h‖ ^ 2 + ‖d h‖ ^ 2 := (jetPair_integral (a h) (d h)).2
      _ = ‖h‖ ^ 2 := by
        change ‖heightObservation v h‖ ^ 2 + ‖g (heightScalar v h)‖ ^ 2 = _
        rw [hg, add_comm, heightNormSq]
  let L : ↥(heightSpace v) →ₗ[ℝ] Lp (WithLp 2 (ℝ × V)) 2 μ :=
    { toFun := J, map_add' := hadd, map_smul' := hsmul }
  exact ⟨(LinearIsometry.mk L hiso).toContinuousLinearMap, hiso, hJ⟩

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Filter
open scoped Topology

/-- Lift the pointwise height flux to L² and pull it back through the
Hilbert adjoint of the isometric value-and-gradient map. -/
theorem rieszHeight {H V M : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [CompleteSpace H] [NormedAddCommGroup V] [InnerProductSpace ℝ V] [CompleteSpace V]
    [MeasurableSpace M] {μ : Measure M}
    (J : H →L[ℝ] Lp V 2 μ) (hJ : ∀ x, ‖J x‖ = ‖x‖)
    (W : M → ℝ → V → V) {m L : ℝ} (hm : 0 < m) (hL : 0 < L)
    (hzero : ∀ t r, W t r 0 = 0)
    (hmono : ∀ t r u v, m * ‖u - v‖ ^ 2 ≤ inner ℝ (W t r u - W t r v) (u - v))
    (hlip : ∀ t r u v, ‖W t r u - W t r v‖ ≤ L * ‖u - v‖)
    (hcont : ∀ t v, Continuous (fun r => W t r v))
    (hmeas : ∀ (e : Lp ℝ 2 μ) (x : H),
      AEStronglyMeasurable (fun t => W t (e t) (J x t)) μ) :
    ∃ A : Lp ℝ 2 μ → H → H, Nonempty (Penrose.FixedPoint.HeightForm μ
      (fun x t => J x t) (fun (e : Lp ℝ 2 μ) t v => W t (e t) v) A) := by
  have hmem (e : Lp ℝ 2 μ) (x : H) : MemLp (fun t => W t (e t) (J x t)) 2 μ := by
    apply (Lp.memLp (J x)).of_le_mul (c := L) (hmeas e x)
    exact Eventually.of_forall fun t => by
      simpa only [hzero, sub_zero] using hlip t (e t) (J x t) 0
  let flux (e : Lp ℝ 2 μ) (x : H) : Lp V 2 μ := (hmem e x).toLp _
  have hpair (e : Lp ℝ 2 μ) (x z : H) :
      (fun t => inner ℝ (flux e x t) (J z t)) =ᵐ[μ]
      (fun t => inner ℝ (W t (e t) (J x t)) (J z t)) := by
    filter_upwards [(hmem e x).coeFn_toLp] with t ht
    exact congrArg (fun v => inner ℝ v (J z t)) ht
  refine ⟨fun e x => J.adjoint (flux e x), ⟨{
    m := m
    L := L
    mpos := hm
    Lpos := hL
    sub := ?_
    integrable := fun x => (lpEnergy (J x)).1
    energy := ?_
    pairIntegrable := fun e x z =>
      (L2.integrable_inner (𝕜 := ℝ) (flux e x) (J z)).congr (hpair e x z)
    represents := ?_
    measurable := hmeas
    vanishes := Eventually.of_forall fun t e => hzero t (e t)
    monotone := Eventually.of_forall fun t e => hmono t (e t)
    lipschitz := Eventually.of_forall fun t e => hlip t (e t)
    pointwise := ?_ }⟩⟩
  · intro x y
    rw [map_sub]
    exact Lp.coeFn_sub (J x) (J y)
  · intro x
    rw [(lpEnergy (J x)).2, hJ]
  · intro e x z
    rw [ContinuousLinearMap.adjoint_inner_left, L2.inner_def]
    exact integral_congr_ae (hpair e x z)
  · intro x e s hs
    obtain ⟨φ, hφ, ht⟩ := lpSubsequence (by simp) hs
    refine ⟨φ, hφ, ?_⟩
    filter_upwards [ht] with t h
    exact ((hcont t (J x t)).tendsto (e t)).comp h

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Set Filter Function
open scoped Topology Manifold ContDiff
open Penrose.FixedPoint

noncomputable section

local notation "I₃" => 𝓘(ℝ, Chart3)

local instance sixFact : Fact (1 ≤ (6 : ENNReal)) := ⟨by norm_num⟩

section GradientGraph

variable {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M]
    [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- A pointwise linear identification of covectors with frame components.
Integrability is imposed by membership in the graph. -/
abbrev CovectorFrame (M V : Type) [TopologicalSpace M] [ChartedSpace Chart3 M]
    [NormedAddCommGroup V] [NormedSpace ℝ V] :=
  (x : M) → (TangentSpace I₃ x →L[ℝ] ℝ) →ₗ[ℝ] V

def frameGrad (P : CovectorFrame M V) (f : M → ℝ) (x : M) : V :=
  P x (mfderiv I₃ 𝓘(ℝ) f x)

omit [MeasurableSpace M] in
set_option backward.isDefEq.respectTransparency false in
theorem frameGrad_comp (P : CovectorFrame M V) (f : M → ℝ)
    (hf : ContMDiff I₃ 𝓘(ℝ) 1 f) (F : ℝ → ℝ) (hF : ContDiff ℝ 1 F) (x : M) :
    frameGrad P (F ∘ f) x = deriv F (f x) • frameGrad P f x := by
  have h₁ := ((hF.differentiable (by norm_num)) (f x)).hasDerivAt.hasFDerivAt.hasMFDerivAt
  have h₂ := ((hf x).mdifferentiableAt (by simp)).hasMFDerivAt
  unfold frameGrad
  rw [(h₁.comp x h₂).mfderiv, ← map_smul]
  congr 1
  ext v
  change scalarDifferential I₃ f x v * deriv F (f x) =
    deriv F (f x) * scalarDifferential I₃ f x v
  exact mul_comm _ _

set_option backward.isDefEq.respectTransparency false in
/-- The generating relation stores derivatives and values of the same
compactly supported C¹ function as equivalence classes modulo null sets. -/
def gradientGraph (μ : Measure M) (P : CovectorFrame M V) :
    Submodule ℝ (Lp V 2 μ × Lp ℝ 6 μ) where
  carrier := {p | ∃ f : M → ℝ, ContMDiff I₃ 𝓘(ℝ) 1 f ∧ HasCompactSupport f ∧
    (p.1 : M → V) =ᵐ[μ] frameGrad P f ∧ (p.2 : M → ℝ) =ᵐ[μ] f}
  zero_mem' := by
    refine ⟨fun _ => 0, contMDiff_const, ?_, ?_, Lp.coeFn_zero ℝ 6 μ⟩
    · change IsCompact (tsupport (fun _ : M => (0 : ℝ)))
      simp
    · change ((0 : Lp V 2 μ) : M → V) =ᵐ[μ] _
      filter_upwards [Lp.coeFn_zero (E := V) (p := 2) (μ := μ)] with x hx
      simp only [frameGrad, mfderiv_const, map_zero]
      exact hx
  add_mem' := by
    rintro u v ⟨f, hf, hc, hg, hv⟩ ⟨g, hf', hc', hg', hv'⟩
    refine ⟨f + g, hf.add hf', hc.add hc', ?_, ?_⟩
    · filter_upwards [Lp.coeFn_add u.1 v.1, hg, hg'] with x hx h₁ h₂
      change (u.1 + v.1) x = _
      rw [hx, Pi.add_apply, h₁, h₂]
      unfold frameGrad
      rw [mfderiv_add ((hf x).mdifferentiableAt (by simp))
        ((hf' x).mdifferentiableAt (by simp)), map_add]
    · filter_upwards [Lp.coeFn_add u.2 v.2, hv, hv'] with x hx h₁ h₂
      exact hx.trans (congrArg₂ (· + ·) h₁ h₂)
  smul_mem' := by
    rintro c u ⟨f, hf, hc, hg, hv⟩
    refine ⟨c • f, (contMDiff_const (c := c)).mul hf, hc.comp_left (g := fun t : ℝ => c • t) (smul_zero c), ?_, ?_⟩
    · filter_upwards [Lp.coeFn_smul c u.1, hg] with x hx h₁
      change (c • u.1) x = _
      rw [hx, Pi.smul_apply, h₁]
      unfold frameGrad
      rw [(((hf x).mdifferentiableAt (by simp)).hasMFDerivAt.const_smul c).mfderiv, map_smul]
    · filter_upwards [Lp.coeFn_smul c u.2, hv] with x hx h₁
      exact hx.trans (congrArg (fun r : ℝ => c • r) h₁)


/-- A C¹ scalar composition preserves membership of an actual graph pair
whenever the two displayed Lᵖ representatives are given. -/
theorem gradientGraph_comp {μ : Measure M} {P : CovectorFrame M V}
    {a : Lp V 2 μ} {b : Lp ℝ 6 μ} (hab : (a,b) ∈ gradientGraph μ P)
    {F : ℝ → ℝ} (hF : ContDiff ℝ 1 F) (hz : F 0 = 0)
    {c : Lp V 2 μ} {d : Lp ℝ 6 μ}
    (hc : (c : M → V) =ᵐ[μ] fun t => deriv F (b t) • a t)
    (hd : (d : M → ℝ) =ᵐ[μ] fun t => F (b t)) :
    (c,d) ∈ gradientGraph μ P := by
  obtain ⟨u, hu, hcomp, h₁, h₂⟩ := hab
  refine ⟨F ∘ u, hF.contMDiff.comp hu, hcomp.comp_left hz, ?_, ?_⟩
  · filter_upwards [hc, h₁, h₂] with x he hax hbx
    change a x = _ at hax
    change b x = _ at hbx
    change c x = _
    rw [he, hax, hbx, frameGrad_comp P u hu F hF]
  · filter_upwards [hd, h₂] with x he hbx
    exact he.trans (congrArg F hbx)

/-- Chain rule on the closed graph. Convergence of the values in L⁶
gives almost everywhere convergence along a subsequence. The multiplier
acting on the strong L² gradient sequence need only be bounded. -/
theorem closedGradient_comp {μ : Measure M} {P : CovectorFrame M V}
    {a : Lp V 2 μ} {b : Lp ℝ 6 μ} (hab : (a,b) ∈ (gradientGraph μ P).topologicalClosure)
    (F : ℝ → ℝ) {L : ℝ} (hL : 0 ≤ L) (hF : ContDiff ℝ 1 F) (hz : F 0 = 0)
    (hbound : ∀ t, |deriv F t| ≤ L) :
    ∃ (c : Lp V 2 μ) (d : Lp ℝ 6 μ), (c,d) ∈ (gradientGraph μ P).topologicalClosure ∧
      ((c : M → V) =ᵐ[μ] fun t => deriv F (b t) • a t) ∧
      ((d : M → ℝ) =ᵐ[μ] fun t => F (b t)) := by
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.mp
    (show (a,b) ∈ closure (gradientGraph μ P : Set (Lp V 2 μ × Lp ℝ 6 μ)) from hab)
  have h₁ : Tendsto (fun n => (u n).1) atTop (𝓝 a) := continuous_fst.continuousAt.tendsto.comp hlim
  have h₂ : Tendsto (fun n => (u n).2) atTop (𝓝 b) := continuous_snd.continuousAt.tendsto.comp hlim
  obtain ⟨φ, hφ, hae⟩ := lpSubsequence (by norm_num : (6 : ENNReal) ≠ ⊤) h₂
  have hder : Continuous (deriv F) := (contDiff_one_iff_deriv.mp hF).2
  let m (n : ℕ) (t : M) := deriv F ((u (φ n)).2 t)
  have hm (n) : AEStronglyMeasurable (m n) μ :=
    (hder.comp_stronglyMeasurable (Lp.stronglyMeasurable (u (φ n)).2)).aestronglyMeasurable
  obtain ⟨g, c, hg, hc, hgc⟩ := lpMultiplierLimit
    (fun n => (u (φ n)).1) a (h₁.comp hφ.tendsto_atTop) m (fun t => deriv F (b t))
    hL hm (fun _ => Eventually.of_forall fun _ => hbound _)
    (hae.mono fun _ ht => (hder.tendsto _).comp ht)
  obtain ⟨T, hT, hval⟩ := liftLipschitz μ F hL hF hz hbound
  refine ⟨c, T b, ?_, hc, hval b⟩
  have hvalues : Tendsto (fun n => T (u (φ n)).2) atTop (𝓝 (T b)) :=
    (hT.tendsto b).comp (h₂.comp hφ.tendsto_atTop)
  apply (gradientGraph μ P).isClosed_topologicalClosure.mem_of_tendsto
    (hgc.prodMk_nhds hvalues)
  refine Eventually.of_forall fun n => (gradientGraph μ P).le_topologicalClosure ?_
  exact gradientGraph_comp (a := (u (φ n)).1) (b := (u (φ n)).2) (hu (φ n)) hF hz
    (hg n) (hval _)


/-- The exact clipped test belongs to the closed graph, with derivative
zero on both threshold sets. First close each C¹ chain, then take the
profile limit. This order avoids applying a discontinuous derivative to
an approximating sequence of values. -/
theorem closedGradient_clip {μ : Measure M} {P : CovectorFrame M V}
    {a : Lp V 2 μ} {b : Lp ℝ 6 μ} (hab : (a,b) ∈ (gradientGraph μ P).topologicalClosure)
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ (c : Lp V 2 μ) (d : Lp ℝ 6 μ), (c,d) ∈ (gradientGraph μ P).topologicalClosure ∧
      ((c : M → V) =ᵐ[μ] fun t => clipDifferential δ (b t) (a t)) ∧
      ((d : M → ℝ) =ᵐ[μ] fun t => clipTest δ (b t)) := by
  obtain ⟨F, hF, hzero, hbound, hval, hder⟩ := clipProfiles hδ
  have hL : 0 ≤ 1/δ := by positivity
  have hgrad (n : ℕ) : AEStronglyMeasurable (fun t => deriv (F n) (b t)) μ :=
    (contDiff_one_iff_deriv.mp (hF n)).2.comp_aestronglyMeasurable (Lp.memLp b).aestronglyMeasurable
  obtain ⟨g, c, hg, hc, hgc⟩ := lpMultiplierLimit (fun _ => a) a tendsto_const_nhds
    (fun n t => deriv (F n) (b t)) (fun t => if |b t| < δ then 1/δ else 0)
    hL hgrad (fun n => Eventually.of_forall fun t => hbound n (b t))
    (Eventually.of_forall fun t => hder (b t))
  have hmaj (n : ℕ) : ∀ᵐ t ∂μ, ‖F n (b t)‖ ≤ (1/δ) * ‖b t‖ := by
    filter_upwards with t
    simpa only [Real.norm_eq_abs] using growthOfDeriv (F n) hL (hF n) (hzero n) (hbound n) (b t)
  obtain ⟨u, d, hu, hd, hud⟩ := dominatedLp (by norm_num : (6 : ENNReal) ≠ ⊤)
    (fun n t => F n (b t)) (fun t => clipTest δ (b t)) _
    ((Lp.memLp b).norm.const_mul (1/δ))
    (fun n => (hF n).continuous.comp_aestronglyMeasurable (Lp.memLp b).aestronglyMeasurable)
    hmaj (Eventually.of_forall fun t => hval (b t))
  refine ⟨c, d, ?_, ?_, hd⟩
  · apply (gradientGraph μ P).isClosed_topologicalClosure.mem_of_tendsto
      (hgc.prodMk_nhds hud)
    apply Eventually.of_forall
    intro n
    obtain ⟨c', d', hmem, hc', hd'⟩ := closedGradient_comp hab (F n) hL (hF n) (hzero n) (hbound n)
    have h₁ : g n = c' := Lp.ext ((hg n).trans hc'.symm)
    have h₂ : u n = d' := Lp.ext ((hu n).trans hd'.symm)
    change (g n, u n) ∈ (gradientGraph μ P).topologicalClosure
    rw [h₁, h₂]
    exact hmem
  · filter_upwards [hc] with t ht
    rw [ht]
    by_cases h : |b t| < δ <;> simp [h, clipDifferential]


/-- The homogeneous energy space is a closed subspace of the actual
L² space of frame components. Its norm is exactly the gradient norm. -/
def energySpace (μ : Measure M) (P : CovectorFrame M V) : Submodule ℝ (Lp V 2 μ) :=
  ((gradientGraph μ P).map (LinearMap.fst ℝ (Lp V 2 μ) (Lp ℝ 6 μ))).topologicalClosure

variable {μ : Measure M} {P : CovectorFrame M V}

instance energyComplete [CompleteSpace V] : CompleteSpace ↥(energySpace μ P) := by
  have hclosed : IsClosed (energySpace μ P : Set (Lp V 2 μ)) :=
    Submodule.isClosed_topologicalClosure _
  exact @IsClosed.completeSpace_coe _ _ _ _ hclosed

private theorem energySpace_mem (a : Lp V 2 μ) :
    a ∈ energySpace μ P ↔
    a ∈ closure (Prod.fst '' (gradientGraph μ P : Set (Lp V 2 μ × Lp ℝ 6 μ))) := Iff.rfl

/-- Each possible weak pair projects into the completed energy space. -/
theorem memEnergyOfPair {a : Lp V 2 μ} {b : Lp ℝ 6 μ}
    (h : (a,b) ∈ (gradientGraph μ P).topologicalClosure) : a ∈ energySpace μ P := by
  rw [energySpace_mem]
  exact image_closure_subset_closure_image continuous_fst (mem_image_of_mem _ h)

def energyCore (μ : Measure M) (P : CovectorFrame M V)
    (p : ↥(gradientGraph μ P)) : ↥(energySpace μ P) :=
  ⟨p.1.1, (energySpace_mem _).mpr (subset_closure ⟨p.1, p.2, rfl⟩)⟩

theorem energyCore_dense (μ : Measure M) (P : CovectorFrame M V) :
    DenseRange (energyCore μ P) := by
  apply Metric.denseRange_iff.mpr
  intro a r hr
  have ha := (energySpace_mem _).mp a.2
  obtain ⟨q, ⟨p, hp, rfl⟩, hd⟩ := Metric.mem_closure_iff.mp ha r hr
  exact ⟨⟨p, hp⟩, hd⟩

/-- Only the gradient inequality on compact C¹ functions is needed
to extend the value map to the completed space. -/
structure CoreBound (μ : Measure M) (P : CovectorFrame M V) where
  C : ℝ
  nonneg : 0 ≤ C
  estimate : ∀ p ∈ gradientGraph μ P, ‖p.2‖ ≤ C * ‖p.1‖

namespace CoreBound

variable (d : CoreBound μ P)

include d in
theorem uniqueValue (x : ↥(energySpace μ P)) :
    ∃! y : Lp ℝ 6 μ, (x.val,y) ∈ (gradientGraph μ P).topologicalClosure :=
  closedGraphFibers _ d.nonneg d.estimate _ ((energySpace_mem _).mp x.2)

def value (x : ↥(energySpace μ P)) : Lp ℝ 6 μ := (d.uniqueValue x).choose

theorem value_mem (x : ↥(energySpace μ P)) :
    (x.val,d.value x) ∈ (gradientGraph μ P).topologicalClosure :=
  (d.uniqueValue x).choose_spec.1

theorem value_eq (x : ↥(energySpace μ P)) (y : Lp ℝ 6 μ)
    (h : (x.val,y) ∈ (gradientGraph μ P).topologicalClosure) :
    d.value x = y := (d.uniqueValue x).unique (d.value_mem x) h

theorem value_bound (x : ↥(energySpace μ P)) : ‖d.value x‖ ≤ d.C * ‖x‖ :=
  boundOnClosure _ d.nonneg d.estimate _ (d.value_mem x)

/-- Value as a bounded linear map from the closed gradient space to L⁶. -/
def values : ↥(energySpace μ P) →L[ℝ] Lp ℝ 6 μ :=
  let T : ↥(energySpace μ P) →ₗ[ℝ] Lp ℝ 6 μ := {
    toFun := d.value
    map_add' := fun x y => d.value_eq _ _
      ((gradientGraph μ P).topologicalClosure.add_mem (d.value_mem x) (d.value_mem y))
    map_smul' := fun r x => d.value_eq _ _
      ((gradientGraph μ P).topologicalClosure.smul_mem r (d.value_mem x)) }
  T.mkContinuous d.C d.value_bound

theorem coreValue (x : ↥(gradientGraph μ P)) : d.values (energyCore μ P x) = x.1.2 :=
  d.value_eq _ _ ((gradientGraph μ P).le_topologicalClosure x.2)

theorem energy_identity (x : ↥(energySpace μ P)) :
    Integrable (fun t => ‖x.val t‖ ^ 2) μ ∧ (∫ t, ‖x.val t‖ ^ 2 ∂μ) = ‖x‖ ^ 2 :=
  lpEnergy x.val

theorem sixth_bound (x : ↥(energySpace μ P)) :
    Integrable (fun t => |d.values x t| ^ 6) μ ∧
    (∫ t, |d.values x t| ^ 6 ∂μ) ≤ (d.C * ‖x‖)^6 := by
  obtain ⟨hi, heq⟩ := lpSixth (d.values x)
  exact ⟨hi, heq.trans_le (pow_le_pow_left₀ (norm_nonneg _) (d.value_bound x) 6)⟩

/-- The scalar truncation now follows from the generating graph. -/
theorem truncate (x : ↥(energySpace μ P)) (δ : ℝ) (hδ : 0 < δ) :
    ∃ y : ↥(energySpace μ P),
      (∀ᵐ t ∂μ, d.values y t = clipTest δ (d.values x t)) ∧
      (∀ᵐ t ∂μ, y.val t = clipDifferential δ (d.values x t) (x.val t)) := by
  obtain ⟨a, b, hab, hg, hv⟩ := closedGradient_clip (d.value_mem x) hδ
  let y : ↥(energySpace μ P) := ⟨a, memEnergyOfPair hab⟩
  have he : d.values y = b := d.value_eq y b hab
  refine ⟨y, ?_, hg⟩
  rw [he]
  exact hv

theorem weightedValues (w : M → ℝ) (hw : Measurable w) (hn : ∀ t, 0 ≤ w t)
    (hi : Integrable (fun t => w t ^ (3/2 : ℝ)) μ) :
    ∃ e : ↥(energySpace μ P) →L[ℝ] Lp ℝ 2 μ,
      (∀ x, (e x : M → ℝ) =ᵐ[μ] fun t => Real.sqrt (w t) * d.values x t) ∧
      ∀ x, ‖e x‖ ^ 2 = ∫ t, w t * (d.values x t)^2 ∂μ := by
  obtain ⟨e, he, hnorm⟩ := weightedEmbedding μ w hw hn hi
  exact ⟨e.comp d.values, fun x => he _, fun x => hnorm _⟩

end CoreBound


omit [MeasurableSpace M] in
set_option backward.isDefEq.respectTransparency false in
theorem frameGrad_mul (P : CovectorFrame M V) {u v : M → ℝ}
    (hu : ContMDiff I₃ 𝓘(ℝ) 1 u) (hv : ContMDiff I₃ 𝓘(ℝ) 1 v) (x : M) :
    frameGrad P (u * v) x = u x • frameGrad P v x + v x • frameGrad P u x := by
  have h₁ := ((hu x).mdifferentiableAt (by simp)).hasMFDerivAt
  have h₂ := ((hv x).mdifferentiableAt (by simp)).hasMFDerivAt
  unfold frameGrad
  rw [(h₁.mul h₂).mfderiv, map_add, map_smul, map_smul]

/-- Multiplication by a bounded C¹ function with L³ gradient preserves
the completed energy graph, even for multipliers equal to one at infinity. -/
theorem CoreBound.multiplier (d : CoreBound μ P)
    (m : M → ℝ) (hm : ContMDiff I₃ 𝓘(ℝ) 1 m)
    (hbounded : MemLp m ⊤ μ) (hg : MemLp (frameGrad P m) 3 μ) (x : ↥(energySpace μ P)) :
    ∃ y : ↥(energySpace μ P), (∀ᵐ t ∂μ, d.values y t = m t * d.values x t) ∧
      (∀ᵐ t ∂μ, y.val t = m t • x.val t + d.values x t • frameGrad P m t) := by
  obtain ⟨L, hL⟩ := productLift m (frameGrad P m) hbounded hg
  let R := gradientGraph μ P
  have him : L '' (R : Set (Lp V 2 μ × Lp ℝ 6 μ)) ⊆ R := by
    rintro _ ⟨⟨a,b⟩, ⟨u, hu, hc, hd, hv⟩, rfl⟩
    refine ⟨m * u, hm.mul hu, hc.mul_left, ?_, ?_⟩
    · filter_upwards [(hL a b).1, hd, hv] with t h₁ h₂ h₃
      change a t = frameGrad P u t at h₂
      change b t = u t at h₃
      change (L (a,b)).1 t = _
      rw [h₁, h₂, h₃, frameGrad_mul P hm hu]
    · filter_upwards [(hL a b).2, hv] with t h₁ h₂
      exact h₁.trans (congrArg (m t * ·) h₂)
  let p := L (x.val, d.values x)
  have hmem : p ∈ R.topologicalClosure :=
    closure_mono him (image_closure_subset_closure_image L.continuous
      (mem_image_of_mem L (d.value_mem x)))
  let y : ↥(energySpace μ P) := ⟨p.1, memEnergyOfPair (b := p.2) hmem⟩
  have hval : d.values y = p.2 := d.value_eq _ _ hmem
  refine ⟨y, ?_, (hL x.val (d.values x)).1⟩
  rw [hval]
  exact (hL x.val (d.values x)).2

theorem CoreBound.squareCutoff (d : CoreBound μ P)
    (θ : M → ℝ) (hθ : ContMDiff I₃ 𝓘(ℝ) 1 θ)
    (hbounded : MemLp θ ⊤ μ) (hg : MemLp (frameGrad P θ) 3 μ) (x : ↥(energySpace μ P)) :
    ∃ y : ↥(energySpace μ P), (∀ᵐ t ∂μ, d.values y t = θ t ^ 2 * d.values x t) ∧
      (∀ᵐ t ∂μ, y.val t = (θ t)^2 • x.val t +
        (2 * θ t * d.values x t) • frameGrad P θ t) := by
  obtain ⟨z, hz, hdz⟩ := d.multiplier θ hθ hbounded hg x
  obtain ⟨y, hy, hdy⟩ := d.multiplier θ hθ hbounded hg z
  refine ⟨y, ?_, ?_⟩
  · filter_upwards [hz, hy] with t h₁ h₂
    rw [h₂, h₁, sq, mul_assoc]
  · filter_upwards [hz, hdz, hdy] with t h₁ h₂ h₃
    rw [h₃, h₂, h₁, smul_add, smul_smul, smul_smul, add_assoc, ← add_smul,
      sq, ← two_mul, mul_assoc]


end GradientGraph


section Realization

variable {M V X : Type} [TopologicalSpace M] [ChartedSpace Chart3 M]
    [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} {P : CovectorFrame M V}

/-- Coefficients and Riesz representations of a frozen scalar equation.
The values and gradients are the canonical representatives in the closed
graph. Truncation, the energy identity and the extended Sobolev bound
are consequences of the construction of the underlying space. -/
structure FrozenForms (d : CoreBound μ P)
    (B K : X → ↥(energySpace μ P) →L[ℝ] ↥(energySpace μ P)) (ell : ℝ) where
  diffusion : X → M → V →L[ℝ] V
  drift : X → M → V
  reaction : X → M → ℝ
  upper : ℝ
  lower : ℝ
  costBound : ℝ
  upperNonneg : 0 ≤ upper
  lowerPos : 0 < lower
  costNonneg : 0 ≤ costBound
  elliptic : ∀ x, ∀ᵐ t ∂μ, ∀ v : V, ell * ‖v‖ ^ 2 ≤ inner ℝ (diffusion x t v) v
  nonneg : ∀ x, ∀ᵐ t ∂μ, 0 ≤ reaction x t
  driftBound : ∀ x, ∀ᵐ t ∂μ, ‖drift x t‖ ≤ upper
  support : ∀ x, ∀ᵐ t ∂μ, ‖drift x t‖ = 0 ∨ lower ≤ reaction x t
  measurable : ∀ x, AEStronglyMeasurable (drift x) μ
  mass : ∀ x z, Integrable (fun t => reaction x t * |d.values z t|) μ
  costInt : ∀ x, Integrable (fun t => reaction x t + ‖drift x t‖ ^ 2 / (2 * ell)) μ
  cost : ∀ x, (∫ t, reaction x t + ‖drift x t‖ ^ 2 / (2 * ell) ∂μ) ≤ costBound
  principalInt : ∀ x (z y : ↥(energySpace μ P)), Integrable (fun t =>
    inner ℝ (diffusion x t (z.val t)) (y.val t) + reaction x t * d.values z t * d.values y t) μ
  principal : ∀ x z y, inner ℝ (B x z) y =
    ∫ t, inner ℝ (diffusion x t (z.val t)) (y.val t) + reaction x t * d.values z t * d.values y t ∂μ
  driftInt : ∀ x (z y : ↥(energySpace μ P)), Integrable
    (fun t => inner ℝ (d.values z t • drift x t) (y.val t)) μ
  lowerOrder : ∀ x z y, inner ℝ (K x z) y =
    ∫ t, inner ℝ (d.values z t • drift x t) (y.val t) ∂μ

variable {d : CoreBound μ P}
  {B K : X → ↥(energySpace μ P) →L[ℝ] ↥(energySpace μ P)} {ell : ℝ}

def FrozenForms.fields (a : FrozenForms d B K ell) : ScalarFields V μ B K ell where
  v z := d.values z
  dv z := z.val
  diffusion := a.diffusion
  drift := a.drift
  reaction := a.reaction
  sob := d.C
  upper := a.upper
  lower := a.lower
  C := a.costBound
  sobNonneg := d.nonneg
  upperNonneg := a.upperNonneg
  lowerPos := a.lowerPos
  costNonneg := a.costNonneg
  vMeas z := (Lp.stronglyMeasurable (d.values z)).measurable
  energyInt z := (CoreBound.energy_identity z).1
  energy z := (CoreBound.energy_identity z).2
  sixth z := (d.sixth_bound z).1
  sobolev z := (d.sixth_bound z).2
  elliptic x z := (a.elliptic x).mono fun t h => h (z.val t)
  nonneg := a.nonneg
  driftBound := a.driftBound
  support := a.support
  measurable x z := (a.measurable x).norm.mul
    (Lp.stronglyMeasurable (d.values z)).aestronglyMeasurable
  mass := a.mass
  costInt := a.costInt
  cost := a.cost
  principalInt := a.principalInt
  principal := a.principal
  driftInt := a.driftInt
  lowerOrder := a.lowerOrder
  truncate := d.truncate

theorem FrozenForms.solve [CompleteSpace V] [TopologicalSpace X]
    (a : FrozenForms d B K ell) (f : X → ↥(energySpace μ P))
    (hk : ∀ x, IsCompactOperator (K x))
    (hc : ∀ z, Continuous (fun x => B x z + K x z))
    (hf : Continuous f) {R : ℝ} (hb : ∀ x, ‖f x‖ ≤ R) (hell : 0 < ell) :
    ∃ z : X → ↥(energySpace μ P), Continuous z ∧ (∀ x, B x (z x) + K x (z x) = f x) ∧
      ∀ x, ‖z x‖ ≤ ((ell + 1 + (a.fields.estimates hell).constant) / ell)^5 * R :=
  clippedScalarFamily B K f hk hc hf hb hell (a.fields.estimates hell)

end Realization


section CompletedSystem

open Penrose.Rellich

variable {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M]
  [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  {μ : Measure M} {P : CovectorFrame M V}

abbrev Heights (d : CoreBound μ P) := ↥(heightSpace d.values)
local instance heightsInner (d : CoreBound μ P) : InnerProductSpace ℝ (Heights d) :=
  @Submodule.innerProductSpace ℝ (WithLp 2 (↥(energySpace μ P) × Lp ℝ 2 μ))
    _ _ (WithLp.instProdInnerProductSpace (𝕜 := ℝ)) (heightSpace d.values)

abbrev Trials (d : CoreBound μ P) := Lp ℝ 2 μ × Heights d

/-- The pointwise first jet of a height, using its L² representative. -/
def heightJet (d : CoreBound μ P) (h : Heights d) (t : M) : WithLp 2 (ℝ × V) :=
  jetPair (heightObservation d.values h t) ((heightScalar d.values h).val t)

private theorem coreRepresentative (p : ↥(gradientGraph μ P)) :
    ∃ f : M → ℝ, ContMDiff I₃ 𝓘(ℝ) 1 f ∧ HasCompactSupport f ∧
    (p.val.1 : M → V) =ᵐ[μ] frameGrad P f ∧ (p.val.2 : M → ℝ) =ᵐ[μ] f := p.property

def coreFunction (p : ↥(gradientGraph μ P)) := (coreRepresentative p).choose

/-- The core bound is assumed only on compact differentiable functions.
The manifold fields below specify volume and covector comparison in each
chart, with a positive scalar weight. -/
structure VolumeAtlas (μ : Measure M) (P : CovectorFrame M V) where
  w : M → ℝ
  continuous : Continuous w
  positive : ∀ t, 0 < w t
  weightInt : Integrable (fun t => w t ^ (3/2 : ℝ)) μ
  σ : M → Chart3 → ℝ
  volume : ∀ x, μ.restrict (chartAt Chart3 x).source =
    Measure.map (chartAt Chart3 x).symm
      ((MeasureTheory.volume.restrict (chartAt Chart3 x).target).withDensity
        (fun y => ENNReal.ofReal (σ x y)))
  meas : ∀ x, Measurable (σ x)
  sign : ∀ x y, 0 ≤ σ x y
  positiveDensity : ∀ x, ∀ y ∈ (chartAt Chart3 x).target, 0 < σ x y
  densityCont : ∀ x, ContinuousOn (σ x) (chartAt Chart3 x).target
  factor : M → Chart3 → ℝ
  factorCont : ∀ x, ContinuousOn (factor x) (chartAt Chart3 x).target
  metric : ∀ x, ∀ y ∈ (chartAt Chart3 x).target,
    ∀ l : TangentSpace I₃ ((chartAt Chart3 x).symm y) →L[ℝ] ℝ,
      ‖(show Chart3 →L[ℝ] ℝ from l.comp (mfderiv I₃ I₃ (chartAt Chart3 x).symm y))‖ ^ 2 ≤
        factor x y * (σ x y * ‖P ((chartAt Chart3 x).symm y) l‖ ^ 2)

abbrev CoreUnit (μ : Measure M) (P : CovectorFrame M V) :=
  {i : ↥(gradientGraph μ P) // ‖energyCore μ P i‖ < 1}

set_option backward.isDefEq.respectTransparency false in
def VolumeAtlas.chart [IsManifold I₃ 1 M] (a : VolumeAtlas μ P) (x : M) :
    CoordinateEnergy μ (fun i : CoreUnit μ P => coreFunction i.val)
      (fun i t => ‖frameGrad P (coreFunction i.val) t‖^2) x := by
  let e := chartAt Chart3 x
  have hinv (y : Chart3) (hy : y ∈ e.target) : ContMDiffAt I₃ I₃ 1 e.symm y :=
    (contMDiffOn_chart_symm (I := I₃) (x := x)).contMDiffAt (e.open_target.mem_nhds hy)
  have hf (i : CoreUnit μ P) : ContMDiff I₃ 𝓘(ℝ) 1 (coreFunction i.val) :=
    (coreRepresentative i.val).choose_spec.1
  refine {
    e := e, center := mem_chart_source _ _, σ := a.σ x, volumeChart := a.volume x,
    meas := a.meas x, sign := a.sign x, positive := a.positiveDensity x, cont := a.densityCont x,
    smooth := fun i y hy => contMDiffAt_iff_contDiffAt.mp (((hf i) _).comp y (hinv y hy))
    factor := a.factor x, contFactor := a.factorCont x, controls := ?_ }
  intro i y hy
  have hc := (((hf i) (e.symm y)).mdifferentiableAt (by simp)).hasMFDerivAt.comp y
    ((hinv y hy).mdifferentiableAt (by simp)).hasMFDerivAt
  have he := hc.hasFDerivAt.fderiv
  change ‖fderiv ℝ (coreFunction i.val ∘ e.symm) y‖ ^ 2 ≤ _
  rw [he]
  exact a.metric x y hy (mfderiv I₃ 𝓘(ℝ) (coreFunction i.val) (e.symm y))


/-- End data on the completed spaces. These express support, smooth
cutoff and forcing estimates. The core projection, its norm, the
admissibility of the exterior test and its gradient are derived below. -/
structure ExteriorData {d : CoreBound μ P}
    {B K : Trials d → ↥(energySpace μ P) →L[ℝ] ↥(energySpace μ P)} {ell : ℝ}
    (a : FrozenForms d B K ell) (f : Trials d → ↥(energySpace μ P))
    (source : Trials d × ↥(energySpace μ P) → Lp ℝ 2 μ) where
  bound : ℝ
  boundNonneg : 0 ≤ bound
  bounded : ∀ x z, ‖source (x, z)‖ ≤ bound * (1 + ‖z‖)
  U : ℕ → Set M
  measurable : ∀ j, MeasurableSet (U j)
  nested : Antitone U
  compact : ∀ j, IsCompact (U j)ᶜ
  exhaust : ∀ᵐ t ∂μ, ∃ j, t ∉ U j
  radius : ℕ → ℝ
  radPos : ∀ j, 0 < radius j
  volumeFactor : ℝ
  volNonneg : 0 ≤ volumeFactor
  finite : ∀ j, μ (U j \ U (j+1)) < ⊤
  volumeGrowth : ∀ j, μ.real (U j \ U (j+1)) ≤ volumeFactor * radius j ^ 3
  θ : ℕ → M → ℝ
  smooth : ∀ j, ContMDiff I₃ 𝓘(ℝ) 1 (θ j)
  boundedCutoff : ∀ j, MemLp (θ j) ⊤ μ
  cutoffRange : ∀ j t, |θ j t| ≤ 1
  off : ∀ j t, t ∉ U j → θ j t = 0
  one : ∀ j t, t ∈ U (j+1) → θ j t = 1
  slope : ℝ
  derivative : ∀ j, MemLp (frameGrad P (θ j)) 3 μ
  dθMeas : ∀ j, Measurable (fun t => ‖frameGrad P (θ j) t‖)
  decay : ∀ j t, t ∈ U j \ U (j+1) → ‖frameGrad P (θ j) t‖ ≤ slope / radius j
  support : ∀ j t, t ∉ U j \ U (j+1) → frameGrad P (θ j) t = 0
  Λ : ℝ
  upper : ∀ x, ∀ᵐ t ∂μ, ‖a.diffusion x t‖ ≤ Λ
  error : ℕ → ℝ
  errorNonneg : ∀ j, 0 ≤ error j
  vanishes : Tendsto error atTop (𝓝 0)
  coreSupport : ∀ x, ∀ᵐ t ∂μ, t ∈ U 0 → a.reaction x t = 0 ∧ a.drift x t = 0
  exteriorLoad : ∀ x j (y : ↥(energySpace μ P)),
    (∀ᵐ t ∂μ, t ∉ U j → d.values y t = 0 ∧ y.val t = 0) →
      inner ℝ (f x) y ≤ error j * ‖d.values y‖
  weight : ℝ
  weightNonneg : 0 ≤ weight
  tail : ∀ x z j, ∀ᵐ t ∂(μ.restrict (U j)),
    (source (x, z) t)^2 ≤ weight * ‖z.val t‖^2

variable {d : CoreBound μ P}
  {B K : Trials d → ↥(energySpace μ P) →L[ℝ] ↥(energySpace μ P)} {ell : ℝ}
  {a : FrozenForms d B K ell} {f : Trials d → ↥(energySpace μ P)}
  {source : Trials d × ↥(energySpace μ P) → Lp ℝ 2 μ}

set_option backward.isDefEq.respectTransparency false in
def ExteriorData.geometry (p : ExteriorData a f source) :
    EndGeometry (H := Heights d) (D := Lp ℝ 2 μ) a.fields f source (heightObservation d.values) where
  projection j := coreProjection μ (p.U j)ᶜ (p.measurable j).compl
  symmetric j := coreProjection_adjoint μ _ _
  contraction := heightObservationNorm _
  bound := p.bound
  boundNonneg := p.boundNonneg
  bounded := p.bounded
  U := p.U
  measurable := p.measurable
  nested := p.nested
  radius := p.radius
  radPos := p.radPos
  volumeFactor := p.volumeFactor
  volNonneg := p.volNonneg
  finite := p.finite
  volumeGrowth := p.volumeGrowth
  θ := p.θ
  dθ j := frameGrad P (p.θ j)
  slope := p.slope
  dθMeas := p.dθMeas
  decay := p.decay
  support := p.support
  one := p.one
  Λ := p.Λ
  upper := p.upper
  cutoffEnergy z j := by
    have ht : AEStronglyMeasurable (fun t => p.θ j t ^ 2) μ :=
      (p.boundedCutoff j).aestronglyMeasurable.pow 2
    have h := (lpEnergy z.val).1.bdd_mul (c := 1) ht (by
      filter_upwards with t
      rw [Real.norm_eq_abs, abs_pow]
      exact pow_le_one₀ (abs_nonneg _) (p.cutoffRange j t))
    simpa only [FrozenForms.fields, mul_pow] using h
  error j := p.error j * d.C
  errorNonneg j := mul_nonneg (p.errorNonneg j) d.nonneg
  vanishes := by simpa only [zero_mul] using p.vanishes.mul_const d.C
  disjoint x j := by
    filter_upwards [p.coreSupport x] with t ht
    by_cases h : t ∈ p.U j
    · exact Or.inr (ht (p.nested (Nat.zero_le _) h))
    · exact Or.inl ⟨p.off j t h, p.support j t (fun hh => h hh.1)⟩
  test x z j := by
    obtain ⟨y, hy, hg⟩ := d.squareCutoff (p.θ j) (p.smooth j)
      (p.boundedCutoff j) (p.derivative j) z
    refine ⟨y, hy, hg, ?_⟩
    have hy0 : ∀ᵐ t ∂μ, t ∉ p.U j → d.values y t = 0 ∧ y.val t = 0 := by
      filter_upwards [hy, hg] with t h₁ h₂
      intro hn
      simp [h₁, h₂, p.off j t hn]
    have hnorm : ‖d.values y‖ ≤ ‖d.values z‖ := by
      apply Lp.norm_le_norm_of_ae_le
      filter_upwards [hy] with t he
      rw [he, norm_mul, Real.norm_eq_abs (p.θ j t ^ 2), abs_pow]
      exact mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (abs_nonneg _) (p.cutoffRange j t))
    rw [mul_assoc]
    exact (p.exteriorLoad x j y hy0).trans
      (mul_le_mul_of_nonneg_left (hnorm.trans (d.value_bound z)) (p.errorNonneg j))
  weight := p.weight
  weightNonneg := p.weightNonneg
  sourceTail x z j := by
    rw [coreProjection_compl_sq, compl_compl, ← integral_const_mul]
    exact setIntegral_mono_ae_restrict (Lp.memLp (source (x,z))).integrable_sq.integrableOn
      (((lpEnergy z.val).1.const_mul p.weight).integrableOn) (p.tail x z j)


set_option backward.isDefEq.respectTransparency false in
/-- Assemble the actual scalar atlas. The core is the graph of compact
C¹ functions, and each compact height observation is multiplication by
the indicator of the corresponding core. -/
def ExteriorData.atlas [BorelSpace M] [IsManifold I₃ 1 M]
    (p : ExteriorData a f source) (geom : VolumeAtlas μ P)
    (e : ↥(energySpace μ P) →L[ℝ] Lp ℝ 2 μ)
    (he : ∀ x, ‖e x‖^2 = ∫ t, geom.w t * (d.values x t)^2 ∂μ) :
    SobolevAtlas (H := Heights d) (D := Lp ℝ 2 μ) e p.geometry where
  w := geom.w
  continuous := geom.continuous
  positive := geom.positive
  tail := geom.weightInt
  norm := he
  sub z y := by
    change (d.values (z - y) : M → ℝ) =ᵐ[μ] _
    rw [map_sub]
    exact Lp.coeFn_sub _ _
  smooth := ↥(gradientGraph μ P)
  core := energyCore μ P
  dense := energyCore_dense μ P
  value i := coreFunction i.val
  measurable i := (coreRepresentative i.val).choose_spec.1.continuous.measurable
  agrees i := by
    change coreFunction i.val =ᵐ[μ] (d.values (energyCore μ P i.val) : M → ℝ)
    rw [d.coreValue]
    exact (coreRepresentative i.val).choose_spec.2.2.2.symm
  pointEnergy i t := ‖frameGrad P (coreFunction i.val) t‖ ^ 2
  energyNonneg _ _ := sq_nonneg _
  energyAgrees i := by
    apply ((coreRepresentative i.val).choose_spec.2.2.1).mono
    intro t ht
    exact congrArg (fun v : V => ‖v‖ ^ 2) ht.symm
  charts := geom.chart
  compact := p.compact
  exhaust := p.exhaust
  driftSupport x := (p.coreSupport x).mono fun _ ht hs => (ht hs).2
  includeHeight := heightScalar d.values
  restricted j h := by
    rw [show p.geometry.projection j = coreProjection μ (p.U j)ᶜ (p.measurable j).compl from rfl,
        coreProjection_norm_sq]
    apply integral_congr_ae
    filter_upwards [ae_restrict_of_ae (heightAgreement d.values h)] with t ht
    exact congrArg (fun r : ℝ => r^2) ht
  localIntegrable j h := by
    have hi := (Lp.memLp (heightObservation d.values h)).integrable_sq
    have hc : Integrable (fun t => d.values (heightScalar d.values h) t ^ 2) μ :=
      hi.congr ((heightAgreement d.values h).mono fun _ heq => congrArg (fun r : ℝ => r^2) heq)
    exact hc.integrableOn

/-- The scalar value read by a chart is the unit shift of the unweighted
L⁶ function, recovered from the weighted L² parameter. -/
def readScalar (geom : VolumeAtlas μ P) (t : M) (r : ℝ) : ℝ :=
  1 + r / Real.sqrt (geom.w t)

theorem readScalar_eq (geom : VolumeAtlas μ P) (v : Lp ℝ 6 μ) (u : Lp ℝ 2 μ)
    (he : (u : M → ℝ) =ᵐ[μ] fun t => Real.sqrt (geom.w t) * v t) :
    ∀ᵐ t ∂μ, readScalar geom t (u t) = 1 + v t := by
  filter_upwards [he] with t ht
  unfold readScalar
  rw [ht, mul_div_cancel_left₀ _ (Real.sqrt_pos.mpr (geom.positive t)).ne']


set_option maxHeartbeats 1800000 in
set_option backward.isDefEq.respectTransparency false in
/-- Weak scalar and height equations on the completed spaces. The scalar
unknown z is the correction Y - 1. The observable q represents sqrt(w) z
in ordinary L². The height test is written with the actual value and
gradient, so the auxiliary Riesz operator does not enter the conclusion. -/
theorem coupledOnCompletion [CompleteSpace V] [T2Space M] [BorelSpace M] [IsManifold I₃ 1 M]
    (geom : VolumeAtlas μ P) (hell : 0 < ell) (p : ExteriorData a f source)
    (hc : ∀ z, Continuous (fun x => B x z + K x z))
    (hf : Continuous f) {R : ℝ} (hb : ∀ x, ‖f x‖ ≤ R) (hs : Continuous source)
    (W : M → ℝ → WithLp 2 (ℝ × V) → WithLp 2 (ℝ × V))
    {m L : ℝ} (hm : 0 < m) (hL : 0 < L)
    (hzero : ∀ t r, W t r 0 = 0)
    (hmono : ∀ t r u v, m * ‖u - v‖ ^ 2 ≤ inner ℝ (W t r u - W t r v) (u - v))
    (hlip : ∀ t r u v, ‖W t r u - W t r v‖ ≤ L * ‖u - v‖)
    (hcont : ∀ t v, Continuous (fun r => W t r v))
    (hmeas : ∀ (q : Lp ℝ 2 μ) (h : Heights d),
      AEStronglyMeasurable (fun t => W t (readScalar geom t (q t)) (heightJet d h t)) μ) :
    ∃ (q : Lp ℝ 2 μ) (z : ↥(energySpace μ P)) (h : Heights d),
      ((q : M → ℝ) =ᵐ[μ] fun t => Real.sqrt (geom.w t) * d.values z t) ∧
      (∀ y : ↥(energySpace μ P),
        (∫ t, inner ℝ (a.diffusion (q,h) t (z.val t) + d.values z t • a.drift (q,h) t)
          (y.val t) + a.reaction (q,h) t * d.values z t * d.values y t ∂μ) =
        inner ℝ (f (q,h)) y) ∧
      (∀ k : Heights d,
        (∫ t, inner ℝ (W t (1 + d.values z t) (heightJet d h t)) (heightJet d k t) ∂μ) =
        ∫ t, source ((q,h),z) t * heightObservation d.values k t ∂μ) ∧
      ‖z‖ ≤ ((ell + 1 + (a.fields.estimates hell).constant) / ell)^5 * R := by
  obtain ⟨e, he, hn⟩ := d.weightedValues geom.w geom.continuous.measurable
    (fun t => (geom.positive t).le) geom.weightInt
  obtain ⟨J, hJ, hjet⟩ := jetOperator d.values (energySpace μ P).subtypeL (fun _ => rfl)
  let W₀ (t : M) (r : ℝ) := W t (readScalar geom t r)
  have hW (t : M) (v : WithLp 2 (ℝ × V)) : Continuous (fun r => W₀ t r v) :=
    (hcont t v).comp (continuous_const.add (continuous_id.div_const _))
  have hme (q : Lp ℝ 2 μ) (h : Heights d) :
      AEStronglyMeasurable (fun t => W₀ t (q t) (J h t)) μ := by
    refine (hmeas q h).congr ?_
    filter_upwards [hjet h] with t ht
    exact congrArg (W₀ t (q t)) ht.symm
  obtain ⟨A, ⟨form⟩⟩ := rieszHeight J hJ W₀ hm hL (fun t r => hzero t _)
    (fun t r => hmono t _) (fun t r => hlip t _) hW hme
  obtain ⟨z, h, hz, hh, hbound⟩ := coupledFromCharts e B K f hc hf hb hell a.fields
    A form source hs (heightObservation d.values) p.geometry (p.atlas geom e hn)
  refine ⟨e z, z, h, he z, ?_, ?_, hbound⟩
  · intro y
    rw [← hz, inner_add_left, a.principal, a.lowerOrder,
      ← integral_add (a.principalInt (e z,h) z y) (a.driftInt (e z,h) z y)]
    apply integral_congr_ae
    filter_upwards with t
    simp only [inner_add_left]
    ring
  · intro k
    have hpair := form.represents (e z) h k
    rw [hh, ContinuousLinearMap.adjoint_inner_left, L2.inner_def] at hpair
    have hrep := readScalar_eq geom (d.values z) (e z) (he z)
    calc
      _ = ∫ t, inner ℝ (W t (readScalar geom t (e z t)) (J h t)) (J k t) ∂μ := by
        apply integral_congr_ae
        filter_upwards [hjet h, hjet k, hrep] with t hu hv ht
        rw [hu, hv, ht]
        rfl
      _ = _ := by
        rw [← hpair]
        apply integral_congr_ae
        filter_upwards with t
        exact Real.inner_apply _ _


end CompletedSystem


end
end Penrose.Sobolev

namespace Penrose.Sobolev

open Set MeasureTheory

/-- The one-dimensional energy estimate uses only regularity along the
closed interval. The length factor comes from Young's inequality applied
to the derivative times the interval length. -/
private theorem affineSegmentEnergy (u : Chart3 → ℝ) (γ : ℝ → Chart3) (v : Chart3)
    {a b : ℝ} (hab : a < b) (hγ : ∀ t, HasDerivAt γ v t)
    (hu : ∀ t ∈ Icc a b, ContDiffAt ℝ 1 u (γ t)) :
    (u (γ b) - u (γ a)) ^ 2 ≤
      (b - a) * ‖v‖ ^ 2 * ∫ t in Icc a b, ‖fderiv ℝ u (γ t)‖ ^ 2 := by
  let d := b - a
  let c := u (γ b) - u (γ a)
  let J (t : ℝ) := fderiv ℝ u (γ t) v
  let E (t : ℝ) := ‖fderiv ℝ u (γ t)‖ ^ 2
  have hd : 0 < d := sub_pos.mpr hab
  have hreg (t : ℝ) (ht : t ∈ uIcc a b) : ContDiffAt ℝ 1 u (γ t) :=
    hu t (by rwa [uIcc_of_le hab.le] at ht)
  have hF : ContinuousOn (fderiv ℝ u ∘ γ) (uIcc a b) := by
    intro t ht
    have h := (hreg t ht).fderiv_right (m := 0) (by norm_num)
    exact (h.continuousAt.comp (hγ t).continuousAt).continuousWithinAt
  have hJ : ContinuousOn J (uIcc a b) := hF.clm_apply continuousOn_const
  have hE : ContinuousOn E (uIcc a b) := hF.norm.pow 2
  have hderiv (t : ℝ) (ht : t ∈ uIcc a b) : HasDerivAt (u ∘ γ) (J t) t :=
    ((hreg t ht).differentiableAt (by norm_num)).hasFDerivAt.comp_hasDerivAt t (hγ t)
  have hi : (∫ t in a..b, J t) = c :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hJ.intervalIntegrable
  have hl : ContinuousOn (fun t => 2 * d * c * J t) (uIcc a b) :=
    continuousOn_const.mul hJ
  have hr : ContinuousOn (fun t => c ^ 2 + (d ^ 2 * ‖v‖ ^ 2) * E t) (uIcc a b) :=
    continuousOn_const.add (continuousOn_const.mul hE)
  have hpoint (t : ℝ) : 2 * d * c * J t ≤ c ^ 2 + (d ^ 2 * ‖v‖ ^ 2) * E t := by
    have h := pow_le_pow_left₀ (norm_nonneg _) ((fderiv ℝ u (γ t)).le_opNorm v) 2
    rw [Real.norm_eq_abs, sq_abs, mul_pow, mul_comm] at h
    change J t ^ 2 ≤ ‖v‖ ^ 2 * E t at h
    nlinarith only [mul_le_mul_of_nonneg_left h (sq_nonneg d), sq_nonneg (c - d * J t)]
  have h := intervalIntegral.integral_mono (μ := volume) hab.le
    hl.intervalIntegrable hr.intervalIntegrable hpoint
  rw [intervalIntegral.integral_const_mul, hi,
    intervalIntegral.integral_add (f := fun _ => c ^ 2) (g := fun t => (d ^ 2 * ‖v‖ ^ 2) * E t)
      intervalIntegrable_const (continuousOn_const.mul hE).intervalIntegrable,
    intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
    intervalIntegral.integral_of_le hab.le, ← integral_Icc_eq_integral_Ioc] at h
  change 2 * d * c * c ≤ d * c ^ 2 + d ^ 2 * ‖v‖ ^ 2 * ∫ t in Icc a b, E t at h
  change c ^ 2 ≤ d * ‖v‖ ^ 2 * ∫ t in Icc a b, E t
  apply le_of_mul_le_mul_left _ hd
  nlinarith only [h]

/-- Translation along a segment on which the original function is C¹. -/
theorem segmentEnergy (u : Chart3 → ℝ) (x a : Chart3)
    (hu : ∀ t ∈ Icc (0 : ℝ) 1, ContDiffAt ℝ 1 u (x + t • a)) :
    (u (x + a) - u x) ^ 2 ≤
      ‖a‖ ^ 2 * ∫ t in Icc (0 : ℝ) 1, ‖fderiv ℝ u (x + t • a)‖ ^ 2 := by
  have hγ (t : ℝ) : HasDerivAt (fun s : ℝ => x + s • a) a t := by
    simpa only [one_smul] using ((hasDerivAt_id' t).smul_const a).const_add x
  simpa only [one_smul, zero_smul, add_zero, sub_zero, one_mul] using
    affineSegmentEnergy u _ a zero_lt_one hγ hu

/-- Radial comparison between a point and its dilate by four. -/
theorem segmentEnergyFour (u : Chart3 → ℝ) (x : Chart3)
    (hu : ∀ t ∈ Icc (1 : ℝ) 4, ContDiffAt ℝ 1 u (t • x)) :
    (u ((4 : ℝ) • x) - u x) ^ 2 ≤
      3 * ‖x‖ ^ 2 * ∫ t in Icc (1 : ℝ) 4, ‖fderiv ℝ u (t • x)‖ ^ 2 := by
  have hγ (t : ℝ) : HasDerivAt (fun s : ℝ => s • x) x t := by
    simpa only [one_smul] using (hasDerivAt_id' t).smul_const x
  simpa only [one_smul, show (4 : ℝ) - 1 = 3 by norm_num] using
    affineSegmentEnergy u _ x (by norm_num : (1 : ℝ) < 4) hγ hu

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Set Filter

private theorem exteriorIndicator (R s : ℝ) (hR : 0 < R) (hs : 1 ≤ s) (g : Chart3 → ℝ) :
    EqOn (fun x => {u : Chart3 | R < ‖u‖}.indicator g (s • x))
      (fun x => g (s • x)) {x : Chart3 | R < ‖x‖} := by
  have hs₀ : 0 < s := zero_lt_one.trans_le hs
  intro x hx
  apply indicator_of_mem
  change R < ‖s • x‖
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos hs₀]
  exact lt_of_le_of_lt (le_mul_of_one_le_left hR.le hs) (mul_lt_mul_of_pos_left hx hs₀)

/-- Dilation by a factor at least one preserves integrability on the
exterior, even if the original function is arbitrary inside the ball. -/
theorem exteriorDilationIntegrable (R s : ℝ) (hR : 0 < R) (hs : 1 ≤ s)
    (g : Chart3 → ℝ) (hi : IntegrableOn g {x | R < ‖x‖} volume) :
    IntegrableOn (fun x => g (s • x)) {x : Chart3 | R < ‖x‖} volume := by
  have hm : MeasurableSet {x : Chart3 | R < ‖x‖} :=
    (isOpen_lt continuous_const continuous_norm).measurableSet
  have h := (hi.integrable_indicator hm).comp_smul (zero_lt_one.trans_le hs).ne'
  exact h.integrableOn.congr_fun (exteriorIndicator R s hR hs g) hm

/-- The volume scaling in three dimensions bounds the dilated exterior
integral by the original mass divided by the cube of the dilation. -/
theorem exteriorDilation (R s : ℝ) (hR : 0 < R) (hs : 1 ≤ s) (g : Chart3 → ℝ)
    (hi : IntegrableOn g {x | R < ‖x‖} volume) (hn : ∀ x, 0 ≤ g x) :
    (∫ x in {x : Chart3 | R < ‖x‖}, g (s • x)) ≤
      (s ^ 3)⁻¹ * ∫ x in {x : Chart3 | R < ‖x‖}, g x := by
  let U := {x : Chart3 | R < ‖x‖}
  have hm : MeasurableSet U := (isOpen_lt continuous_const continuous_norm).measurableSet
  have hs₀ : 0 < s := zero_lt_one.trans_le hs
  have h := (hi.integrable_indicator hm).comp_smul hs₀.ne'
  have hp : ∀ᵐ x ∂volume, 0 ≤ U.indicator g (s • x) :=
    Eventually.of_forall fun _ => indicator_nonneg (fun y _ => hn y) _
  calc
    _ = ∫ x in U, U.indicator g (s • x) :=
      setIntegral_congr_fun hm (exteriorIndicator R s hR hs g).symm
    _ ≤ ∫ x, U.indicator g (s • x) := setIntegral_le_integral h hp
    _ = (s ^ 3)⁻¹ * ∫ x in U, g x := by
      rw [Measure.integral_comp_smul_of_nonneg volume (U.indicator g) s (hR := hs₀.le),
        integral_indicator hm, smul_eq_mul]
      simp only [Chart3, Module.finrank_pi, Fintype.card_fin]

end Penrose.Sobolev

namespace Penrose.Sobolev

open Set MeasureTheory Filter

private theorem outwardRay {x : Chart3} {R t : ℝ} (hx : R < ‖x‖) (ht : 1 ≤ t) :
    R < ‖t • x‖ := by
  rw [norm_smul, Real.norm_of_nonneg (zero_le_one.trans ht)]
  exact hx.trans_le (le_mul_of_one_le_left (norm_nonneg x) ht)

private theorem weightedSegmentSplit {r v w H : ℝ} (hr : 0 < r)
    (h : (w - v) ^ 2 ≤ 3 * r ^ 2 * H) :
    v ^ 2 / r ^ 2 ≤ 32 * (w ^ 2 / (4 * r) ^ 2) + 6 * H := by
  have he : 32 * (w ^ 2 / (4 * r) ^ 2) = 2 * w ^ 2 / r ^ 2 := by
    field_simp
    ring
  rw [he, div_le_iff₀ (sq_pos_of_pos hr), add_mul, div_mul_cancel₀ _ (pow_ne_zero 2 hr.ne')]
  nlinarith only [h, sq_nonneg (2 * w - v)]

/-- Joint integrability on an outward segment family, using only the
restriction of the derivative energy to the exterior. -/
private theorem rayIntegralBound (G : Chart3 → ℝ) (R : ℝ) (hR : 0 < R)
    (hG : IntegrableOn G {x : Chart3 | R < ‖x‖} volume)
    (hn : ∀ x, 0 ≤ G x) (hc : ContinuousOn G {x : Chart3 | R < ‖x‖}) :
    IntegrableOn (fun x : Chart3 => ∫ t in Icc (1 : ℝ) 4, G (t • x))
      {x : Chart3 | R < ‖x‖} volume ∧
    (∫ x in {x : Chart3 | R < ‖x‖}, ∫ t in Icc (1 : ℝ) 4, G (t • x)) ≤
      3 * ∫ x in {x : Chart3 | R < ‖x‖}, G x := by
  let U := {x : Chart3 | R < ‖x‖}
  let T := Icc (1 : ℝ) 4
  let B (t : ℝ) (x : Chart3) := G (t • x)
  let A := ∫ x in U, G x
  have hU : MeasurableSet U := (isOpen_lt continuous_const continuous_norm).measurableSet
  have hnA : 0 ≤ A := integral_nonneg hn
  have hjoint : ContinuousOn (Function.uncurry B) (T ×ˢ U) := by
    have hmap : MapsTo (fun p : ℝ × Chart3 => p.1 • p.2) (T ×ˢ U) U :=
      fun _ hp => outwardRay hp.2 hp.1.1
    exact hc.comp (continuous_fst.smul continuous_snd).continuousOn hmap
  have hm : AEStronglyMeasurable (Function.uncurry B)
      ((volume.restrict T).prod (volume.restrict U)) := by
    rw [Measure.prod_restrict]
    exact hjoint.aestronglyMeasurable (measurableSet_Icc.prod hU)
  have hconst : Integrable (fun _ : ℝ => A) (volume.restrict T) :=
    integrableOn_const (isCompact_Icc.measure_lt_top.ne)
  have hslice (t : ℝ) (ht : t ∈ T) : (∫ x in U, B t x) ≤ A :=
    (exteriorDilation R t hR ht.1 G hG hn).trans
      (mul_le_of_le_one_left hnA (inv_le_one_of_one_le₀ (one_le_pow₀ ht.1)))
  have hi : Integrable (Function.uncurry B) ((volume.restrict T).prod (volume.restrict U)) := by
    apply (integrable_prod_iff hm).mpr
    constructor
    · filter_upwards [ae_restrict_mem (μ := volume) (show MeasurableSet T from measurableSet_Icc)]
        with t ht
      exact exteriorDilationIntegrable R t hR ht.1 G hG
    · refine hconst.mono' hm.norm.integral_prod_right' ?_
      filter_upwards [ae_restrict_mem (μ := volume) (show MeasurableSet T from measurableSet_Icc)]
        with t ht
      have hpos : 0 ≤ ∫ x in U, B t x := integral_nonneg (fun _ => hn _)
      have habs (x : Chart3) : ‖Function.uncurry B (t, x)‖ = B t x :=
        Real.norm_of_nonneg (hn _)
      simp only [habs, Real.norm_of_nonneg hpos]
      exact hslice t ht
  refine ⟨hi.integral_prod_right, ?_⟩
  change (∫ x in U, ∫ t in T, B t x) ≤ 3 * A
  rw [← integral_integral_swap hi]
  calc
    _ ≤ ∫ _t in T, A := by
      apply integral_mono_ae hi.integral_prod_left hconst
      filter_upwards [ae_restrict_mem (μ := volume) (show MeasurableSet T from measurableSet_Icc)]
        with t ht
      exact hslice t ht
    _ = 3 * A := by
      rw [setIntegral_const, smul_eq_mul]
      norm_num [T, Real.volume_real_Icc]

/-- Weighted Hardy estimate on an exterior region of a three-dimensional
chart. The comparison only evaluates u and its derivatives along outward
rays, so no regularity or integrability on the omitted ball is needed. -/
theorem halfAnnulusHardy (u : Chart3 → ℝ) (R : ℝ) (hR : 0 < R)
    (hw : IntegrableOn (fun x => u x ^ 2 / ‖x‖ ^ 2) {x : Chart3 | R < ‖x‖} volume)
    (hg : IntegrableOn (fun x => ‖fderiv ℝ u x‖ ^ 2) {x : Chart3 | R < ‖x‖} volume)
    (hu : ∀ x : Chart3, R < ‖x‖ → ContDiffAt ℝ 1 u x) :
    (∫ x in {x : Chart3 | R < ‖x‖}, u x ^ 2 / ‖x‖ ^ 2) ≤
      36 * ∫ x in {x : Chart3 | R < ‖x‖}, ‖fderiv ℝ u x‖ ^ 2 := by
  let U := {x : Chart3 | R < ‖x‖}
  let W (x : Chart3) := u x ^ 2 / ‖x‖ ^ 2
  let G (x : Chart3) := ‖fderiv ℝ u x‖ ^ 2
  let H (x : Chart3) := ∫ t in Icc (1 : ℝ) 4, G (t • x)
  have hc : ContinuousOn G U := fun x hx =>
    (((hu x hx).continuousAt_fderiv (by norm_num)).norm.pow 2).continuousWithinAt
  obtain ⟨hi, hbound⟩ := rayIntegralBound G R hR hg (fun _ => sq_nonneg _) hc
  have hfour : (1 : ℝ) ≤ 4 := by norm_num
  have hwi := exteriorDilationIntegrable R 4 hR hfour W hw
  have hw4 := exteriorDilation R 4 hR hfour W hw
    (fun _ => div_nonneg (sq_nonneg _) (sq_nonneg _))
  have hpt (x : Chart3) (hx : x ∈ U) :
      W x ≤ 32 * W ((4 : ℝ) • x) + 6 * H x := by
    have hseg := segmentEnergyFour u x (fun t ht => hu _ (outwardRay hx ht.1))
    unfold W
    rw [norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 4)]
    exact weightedSegmentSplit (hR.trans hx) hseg
  have hU : MeasurableSet U := (isOpen_lt continuous_const continuous_norm).measurableSet
  have hi' : Integrable (fun x => 6 * H x) (volume.restrict U) := hi.const_mul _
  have wi' : Integrable (fun x => 32 * W ((4 : ℝ) • x)) (volume.restrict U) :=
    hwi.const_mul _
  have hsum : (∫ x in U, W x) ≤ ∫ x in U, 32 * W ((4 : ℝ) • x) + 6 * H x :=
    integral_mono_ae hw (wi'.add hi') (by
      filter_upwards [ae_restrict_mem hU] with x hx
      exact hpt x hx)
  rw [integral_add wi' hi', integral_const_mul, integral_const_mul] at hsum
  change (∫ x in U, H x) ≤ 3 * ∫ x in U, G x at hbound
  change (∫ x in U, W ((4 : ℝ) • x)) ≤ ((4 : ℝ) ^ 3)⁻¹ * ∫ x in U, W x at hw4
  change (∫ x in U, W x) ≤ 36 * ∫ x in U, G x
  linarith only [hsum, hw4, hbound]

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Set Filter

/-- Coordinate integration on an arbitrary measurable portion of a chart.
The volume identity on the whole chart also gives integrability on every
measurable subset of its target. -/
theorem chartMass {M : Type} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]
    (μ : Measure M) (e : OpenPartialHomeomorph M Chart3) (σ : Chart3 → ℝ)
    (hvol : μ.restrict e.source = Measure.map e.symm
      ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y))))
    (hσ : Measurable σ) (hσ0 : ∀ y, 0 ≤ σ y) (F : M → ℝ) (hF : Integrable F μ)
    (J : Set Chart3) (hm : MeasurableSet J) (hj : J ⊆ e.target) :
    MeasurableSet (e.source ∩ e ⁻¹' J) ∧
    IntegrableOn (fun y => σ y * F (e.symm y)) J volume ∧
    (∫ x in e.source ∩ e ⁻¹' J, F x ∂μ) = ∫ y in J, σ y * F (e.symm y) := by
  let S := e.source ∩ e ⁻¹' J
  have hS : MeasurableSet S := by
    have heq : S = Subtype.val '' ((e.source.domRestrict e) ⁻¹' J) := by
      ext x
      constructor
      · intro hx
        exact ⟨⟨x, hx.1⟩, hx.2, rfl⟩
      · rintro ⟨z, hz, rfl⟩
        exact ⟨z.2, hz⟩
    rw [heq]
    exact e.open_source.measurableSet.subtype_image
      (hm.preimage e.continuousOn.domRestrict.measurable)
  let ν := (volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y))
  have he : AEMeasurable e.symm ν :=
    (e.continuousOn_symm.aemeasurable e.open_target.measurableSet).mono_ac
      (withDensity_absolutelyContinuous _ _)
  let G (y : Chart3) := σ y * F (e.symm y)
  have hmap : Integrable F (Measure.map e.symm ν) := by
    rw [← show μ.restrict e.source = Measure.map e.symm ν from hvol]
    exact hF.integrableOn
  have ht : ∀ᵐ y ∂volume.restrict e.target, ENNReal.ofReal (σ y) < ⊤ :=
    Eventually.of_forall fun _ => ENNReal.ofReal_lt_top
  have hG : IntegrableOn G e.target volume := by
    have hi := (integrable_withDensity_iff_integrable_smul' hσ.ennreal_ofReal ht).mp
      (hmap.comp_aemeasurable he)
    simpa only [IntegrableOn, G, Function.comp_apply, ENNReal.toReal_ofReal (hσ0 _),
      smul_eq_mul] using hi
  refine ⟨hS, hG.mono_set hj, ?_⟩
  have hi : Integrable (S.indicator F) (Measure.map e.symm ν) := hmap.indicator hS
  calc
    _ = ∫ x in e.source, S.indicator F x ∂μ := by
      rw [setIntegral_indicator hS, inter_eq_self_of_subset_right
        (show S ⊆ e.source from inter_subset_left)]
    _ = ∫ y in e.target, (ENNReal.ofReal (σ y)).toReal • S.indicator F (e.symm y) := by
      rw [show μ.restrict e.source = Measure.map e.symm ν from hvol,
        integral_map he hi.aestronglyMeasurable]
      exact integral_withDensity_eq_integral_toReal_smul hσ.ennreal_ofReal ht _
    _ = ∫ y in e.target, J.indicator G y := by
      apply setIntegral_congr_fun e.open_target.measurableSet
      intro y hy
      change (ENNReal.ofReal (σ y)).toReal • S.indicator F (e.symm y) = J.indicator G y
      rw [ENNReal.toReal_ofReal (hσ0 y), smul_eq_mul]
      have hmem : e.symm y ∈ S ↔ y ∈ J := by
        simp [S, e.map_target hy, e.right_inv hy]
      by_cases h : y ∈ J
      · rw [indicator_of_mem (hmem.mpr h), indicator_of_mem h]
      · rw [indicator_of_notMem (mt hmem.mp h), indicator_of_notMem h, mul_zero]
    _ = ∫ y in J, G y := by
      rw [setIntegral_indicator hm, inter_eq_self_of_subset_right hj]

end Penrose.Sobolev

namespace Penrose.Sobolev

open Set Metric MeasureTheory Filter
open scoped Topology Manifold ContDiff

/-- On the exterior chart the weighted function and its gradient have
finite energy. The values of the function inside the omitted ball play
no role in either integral. -/
theorem exteriorSupport (u : Chart3 → ℝ) {R B : ℝ} (hr : 0 < R)
    (hu : ∀ x, R ≤ ‖x‖ → ContDiffAt ℝ 1 u x)
    (hz : ∀ x, B ≤ ‖x‖ → u x = 0) :
    IntegrableOn (fun x => u x ^ 2 / ‖x‖ ^ 2) {x | R < ‖x‖} volume ∧
    IntegrableOn (fun x => ‖fderiv ℝ u x‖ ^ 2) {x | R < ‖x‖} volume := by
  let K := closedBall (0 : Chart3) B ∩ {x | R ≤ ‖x‖}
  let T := {x : Chart3 | B < ‖x‖}
  have hK : IsCompact K :=
    (isCompact_closedBall _ _).inter_right (isClosed_le continuous_const continuous_norm)
  have hT : IsOpen T := isOpen_lt continuous_const continuous_norm
  have hcover : {x : Chart3 | R < ‖x‖} ⊆ K ∪ T := by
    intro x hx
    change R < ‖x‖ at hx
    rcases le_or_gt ‖x‖ B with h | h
    · exact Or.inl ⟨mem_closedBall.mpr ((dist_zero_right x).trans_le h), hx.le⟩
    · exact Or.inr h
  have hzero (x : Chart3) (hx : x ∈ T) : fderiv ℝ u x = 0 := by
    have he : u =ᶠ[𝓝 x] fun _ => (0 : ℝ) := by
      filter_upwards [hT.mem_nhds hx] with y hy
      exact hz y (le_of_lt hy)
    rw [he.fderiv_eq, fderiv_const_apply]
  have hvalue : ContinuousOn (fun x => u x ^ 2 / ‖x‖ ^ 2) K := by
    intro x hx
    have hxn : 0 < ‖x‖ := hr.trans_le hx.2
    exact (((hu x hx.2).continuousAt.pow 2).div
      (continuousAt_id.norm.pow 2) (pow_ne_zero 2 hxn.ne')).continuousWithinAt
  have hgrad : ContinuousOn (fun x => ‖fderiv ℝ u x‖ ^ 2) K := by
    intro x hx
    have hd := (hu x hx.2).fderiv_right (m := 0) (by norm_num)
    exact (hd.continuousAt.norm.pow 2).continuousWithinAt
  constructor
  · refine ((hvalue.integrableOn_compact hK).union ?_).mono_set hcover
    apply integrableOn_zero.congr_fun _ hT.measurableSet
    intro x hx
    simp [hz x (le_of_lt hx)]
  · refine ((hgrad.integrableOn_compact hK).union ?_).mono_set hcover
    apply integrableOn_zero.congr_fun _ hT.measurableSet
    intro x hx
    simp [hzero x hx]

/-- A smooth cutoff equal to zero on a neighborhood of the inner closed
ball and one throughout the distant end. The norm defines the two closed
sets only, so no smoothness of that norm is needed. -/
theorem endTransition (R : ℝ) (hr : 0 < R) :
    ∃ (R₁ L : ℝ) (χ : Chart3 → ℝ), R < R₁ ∧ ContDiff ℝ 1 χ ∧
      (∀ x, |χ x| ≤ 1) ∧ (∀ x, ‖x‖ ≤ R → ∀ᶠ y in 𝓝 x, χ y = 0) ∧
      (∀ x, R₁ ≤ ‖x‖ → χ x = 1) ∧ ∀ x, ‖fderiv ℝ χ x‖ ≤ L := by
  let R₁ := R + R
  have hR : R < R₁ := lt_add_of_pos_right R hr
  have hsep : Disjoint {x : Chart3 | ‖x‖ ≤ R} {x | R₁ ≤ ‖x‖} :=
    disjoint_left.mpr fun _ hx hy => hR.not_ge (le_trans hy hx)
  obtain ⟨χ, hzero, hone, hrange⟩ := exists_contMDiffMap_zero_one_nhds_of_isClosed
    (n := 1) 𝓘(ℝ, Chart3) (isClosed_le continuous_norm continuous_const)
      (isClosed_le continuous_const continuous_norm) hsep
  have hχ : ContDiff ℝ 1 (χ : Chart3 → ℝ) := χ.contMDiff.contDiff
  obtain ⟨L, hL⟩ := (isCompact_closedBall (0 : Chart3) R₁).exists_bound_of_continuousOn
    (contDiff_one_iff_fderiv.mp hχ).2.continuousOn
  refine ⟨R₁, max L 0, χ, hR, hχ, ?_, ?_, ?_, ?_⟩
  · intro x
    exact (abs_of_nonneg (hrange x).1).trans_le (hrange x).2
  · intro x hx
    exact hzero.filter_mono (nhds_le_nhdsSet (show x ∈ {y : Chart3 | ‖y‖ ≤ R} from hx))
  · intro x hx
    exact (hone.filter_mono (nhds_le_nhdsSet (show x ∈ {y : Chart3 | R₁ ≤ ‖y‖} from hx))).self_of_nhds
  · intro x
    rcases le_or_gt ‖x‖ R₁ with h | h
    · exact (hL x (mem_closedBall.mpr ((dist_zero_right x).trans_le h))).trans (le_max_left _ _)
    · have he : (χ : Chart3 → ℝ) =ᶠ[𝓝 x] fun _ => (1 : ℝ) :=
        hone.filter_mono (nhds_le_nhdsSet (show x ∈ {y : Chart3 | R₁ ≤ ‖y‖} from h.le))
      rw [he.fderiv_eq, fderiv_const_apply, norm_zero]
      exact le_max_right _ _

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Set Filter
open scoped Topology

/-- The radial factor is needed only inside the outer edge of the cutoff.
Beyond that edge the cutoff derivative vanishes on an open neighborhood. -/
private theorem endCutoffDerivative {R₁ L : ℝ} (χ : Chart3 → ℝ)
    (houter : ∀ x, R₁ ≤ ‖x‖ → χ x = 1) (hdχ : ∀ x, ‖fderiv ℝ χ x‖ ≤ L)
    (x : Chart3) (hx : 0 < ‖x‖) :
    ‖fderiv ℝ χ x‖ ^ 2 ≤ L ^ 2 * R₁ ^ 2 / ‖x‖ ^ 2 := by
  by_cases h : R₁ < ‖x‖
  · have he : χ =ᶠ[𝓝 x] fun _ => (1 : ℝ) := by
      filter_upwards [(isOpen_lt (continuous_const (y := R₁)) continuous_norm).mem_nhds h]
        with y hy
      exact houter y (le_of_lt hy)
    rw [he.fderiv_eq, fderiv_const_apply, norm_zero, zero_pow (by decide : 2 ≠ 0)]
    exact div_nonneg (mul_nonneg (sq_nonneg _) (sq_nonneg _)) (sq_nonneg _)
  · rw [le_div_iff₀ (sq_pos_of_pos hx)]
    exact mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) (hdχ x) 2)
      (pow_le_pow_left₀ hx.le (le_of_not_gt h) 2) (sq_nonneg _) (sq_nonneg _)

/-- Extending an end function by a cutoff gives a globally C¹ compactly
supported function. Its gradient energy is controlled by the original
gradient and the inverse-square weighted energy on the end. -/
theorem endCutoff {R R₁ Rmax L : ℝ} (hR : 0 ≤ R) (u χ : Chart3 → ℝ)
    (hu : ContDiffOn ℝ 1 u {x | R < ‖x‖}) (hzero : ∀ x, Rmax ≤ ‖x‖ → u x = 0)
    (hχ : ContDiff ℝ 1 χ) (hb : ∀ x, |χ x| ≤ 1)
    (hinner : ∀ x, ‖x‖ ≤ R → ∀ᶠ y in 𝓝 x, χ y = 0)
    (houter : ∀ x, R₁ ≤ ‖x‖ → χ x = 1) (hdχ : ∀ x, ‖fderiv ℝ χ x‖ ≤ L)
    (hd : IntegrableOn (fun x => ‖fderiv ℝ u x‖ ^ 2) {x | R < ‖x‖} volume)
    (hw : IntegrableOn (fun x => u x ^ 2 / ‖x‖ ^ 2) {x | R < ‖x‖} volume) :
    ContDiff ℝ 1 (χ * u) ∧ HasCompactSupport (χ * u) ∧
      (∫ x, ‖fderiv ℝ (χ * u) x‖ ^ 2) ≤
        2 * ((∫ x in {x : Chart3 | R < ‖x‖}, ‖fderiv ℝ u x‖ ^ 2) +
          L ^ 2 * R₁ ^ 2 * ∫ x in {x : Chart3 | R < ‖x‖}, u x ^ 2 / ‖x‖ ^ 2) := by
  let U := {x : Chart3 | R < ‖x‖}
  have ho : IsOpen U := isOpen_lt continuous_const continuous_norm
  have hoff (x : Chart3) (hx : x ∉ U) : χ * u =ᶠ[𝓝 x] fun _ => (0 : ℝ) := by
    filter_upwards [hinner x (le_of_not_gt hx)] with y hy
    simp only [Pi.mul_apply, hy, zero_mul]
  have smooth : ContDiff ℝ 1 (χ * u) := by
    apply contDiff_iff_contDiffAt.mpr
    intro x
    by_cases hx : x ∈ U
    · exact hχ.contDiffAt.mul (hu.contDiffAt (ho.mem_nhds hx))
    · exact (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq (hoff x hx)
  have compact : HasCompactSupport (χ * u) := by
    apply HasCompactSupport.intro (isCompact_closedBall (0 : Chart3) Rmax)
    intro x hx
    have hr : Rmax ≤ ‖x‖ := by
      rw [Metric.mem_closedBall, dist_zero_right] at hx
      exact (lt_of_not_ge hx).le
    simp [hzero x hr]
  refine ⟨smooth, compact, ?_⟩
  let E (x : Chart3) := ‖fderiv ℝ (χ * u) x‖ ^ 2
  have hE : Integrable E volume := by
    have hcont : Continuous E := (contDiff_one_iff_fderiv.mp smooth).2.norm.pow 2
    apply hcont.integrable_of_hasCompactSupport
    apply HasCompactSupport.intro (compact.fderiv ℝ)
    intro x hx
    simp [E, image_eq_zero_of_notMem_tsupport hx]
  have hout (x : Chart3) (hx : x ∉ U) : E x = 0 := by
    unfold E
    rw [(hoff x hx).fderiv_eq, fderiv_const_apply]
    simp
  have hpoint (x : Chart3) (hx : x ∈ U) :
      E x ≤ 2 * (‖fderiv ℝ u x‖ ^ 2 + L ^ 2 * R₁ ^ 2 * (u x ^ 2 / ‖x‖ ^ 2)) := by
    have hd₁ := (hχ.differentiable (by norm_num)) x
    have hd₂ := (hu.contDiffAt (ho.mem_nhds hx)).differentiableAt (by norm_num)
    have hle : ‖fderiv ℝ (χ * u) x‖ ≤ ‖fderiv ℝ u x‖ + |u x| * ‖fderiv ℝ χ x‖ := by
      rw [fderiv_mul hd₁ hd₂]
      refine (norm_add_le _ _).trans ?_
      rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs]
      exact add_le_add_left (mul_le_of_le_one_left (norm_nonneg _) (hb x)) _
    have hsq : (|u x| * ‖fderiv ℝ χ x‖) ^ 2 ≤
        L ^ 2 * R₁ ^ 2 * (u x ^ 2 / ‖x‖ ^ 2) := by
      rw [mul_pow, sq_abs]
      calc
        _ ≤ u x ^ 2 * (L ^ 2 * R₁ ^ 2 / ‖x‖ ^ 2) :=
          mul_le_mul_of_nonneg_left (endCutoffDerivative χ houter hdχ x (hR.trans_lt hx))
            (sq_nonneg _)
        _ = _ := by ring
    apply (pow_le_pow_left₀ (norm_nonneg _) hle 2).trans
    nlinarith only [hsq, sq_nonneg (‖fderiv ℝ u x‖ - |u x| * ‖fderiv ℝ χ x‖)]
  have hwi : Integrable (fun x => L ^ 2 * R₁ ^ 2 * (u x ^ 2 / ‖x‖ ^ 2))
      (volume.restrict U) := Integrable.const_mul hw _
  have hsum : IntegrableOn
      (fun x => 2 * (‖fderiv ℝ u x‖ ^ 2 + L ^ 2 * R₁ ^ 2 * (u x ^ 2 / ‖x‖ ^ 2))) U volume := by
    unfold IntegrableOn
    simpa only [Pi.add_apply] using ((Integrable.add hd hwi).const_mul 2)
  rw [← setIntegral_eq_integral_of_forall_compl_eq_zero (μ := volume) hout]
  calc
    _ ≤ ∫ x in U, 2 * (‖fderiv ℝ u x‖ ^ 2 + L ^ 2 * R₁ ^ 2 * (u x ^ 2 / ‖x‖ ^ 2)) :=
      setIntegral_mono_on hE.integrableOn hsum
        ho.measurableSet hpoint
    _ = _ := by rw [integral_const_mul, integral_add hd hwi, integral_const_mul]

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Set Filter
open scoped Topology

variable {M X : Type} [TopologicalSpace M] [MeasurableSpace M]
  (μ : Measure M) (z : X → M → ℝ) (E : X → ℝ)

/-- A uniform local estimate for the squared L² norm of the trial functions. -/
def Good (x : M) : Prop :=
  ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ ∃ C : ℝ, 0 ≤ C ∧
    ∀ i, (∫ t in U, (z i t) ^ 2 ∂μ) ≤ C * E i

/-- An open set of admissible centers, stable under the local propagation
rule, contains the entire connected space once it contains one point. -/
theorem goodEverywhere [PreconnectedSpace M] (hseed : ∃ x, Good μ z E x)
    (hstep : ∀ x, ∃ U : Set M, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, Good μ z E y → Good μ z E x) :
    ∀ x, Good μ z E x := by
  let G := {x | Good μ z E x}
  have ho : IsOpen G := by
    refine isOpen_iff_forall_mem_open.mpr ?_
    intro x hx
    obtain ⟨U, hU, hxU, hb⟩ := hx
    exact ⟨U, fun y hy => ⟨U, hU, hy, hb⟩, hU, hxU⟩
  have hc : IsClosed G := by
    refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr ?_)
    intro x hx
    obtain ⟨U, hU, hxU, hloc⟩ := hstep x
    exact ⟨U, fun y hy h => hx (hloc y hy h), hU, hxU⟩
  have hfull : G = univ := IsClopen.eq_univ ⟨hc, ho⟩ hseed
  intro x
  exact show x ∈ G from hfull.symm ▸ mem_univ x

/-- A finite subcover adds the local constants. Overlap can only increase
the sum because every squared value is nonnegative. -/
theorem compactEnergyBound [PreconnectedSpace M] [T2Space M] [OpensMeasurableSpace M]
    (hz : ∀ i, Integrable (fun t => (z i t) ^ 2) μ)
    (hseed : ∃ x, Good μ z E x)
    (hstep : ∀ x, ∃ U : Set M, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, Good μ z E y → Good μ z E x)
    (K : Set M) (hK : IsCompact K) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ i, (∫ t in K, (z i t) ^ 2 ∂μ) ≤ C * E i := by
  classical
  have hall := goodEverywhere μ z E hseed hstep
  unfold Good at hall
  choose U hU hxU C hC hb using hall
  have hcov : K ⊆ ⋃ x, U x := fun x _ => mem_iUnion.mpr ⟨x, hxU x⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U hU hcov
  refine ⟨∑ x ∈ s, C x, Finset.sum_nonneg (fun x _ => hC x), ?_⟩
  intro i
  let f (t : M) := (z i t) ^ 2
  let W (x : M) := (U x).indicator f
  have hi (x : M) (_ : x ∈ s) : Integrable (W x) μ :=
    (hz i).indicator (hU x).measurableSet
  have hpt : K.indicator f ≤ fun t => ∑ x ∈ s, W x t := by
    intro t
    have hn (x : M) (_ : x ∈ s) : 0 ≤ W x t :=
      Set.indicator_nonneg (fun _ _ => sq_nonneg _) t
    by_cases ht : t ∈ K
    · obtain ⟨x, hxs, htx⟩ := mem_iUnion₂.mp (hs ht)
      rw [Set.indicator_of_mem ht]
      exact (Set.indicator_of_mem htx f).symm.le.trans (Finset.single_le_sum hn hxs)
    · rw [Set.indicator_of_notMem ht]
      exact Finset.sum_nonneg hn
  rw [← integral_indicator hK.measurableSet, Finset.sum_mul]
  refine (integral_mono ((hz i).indicator hK.measurableSet) (integrable_finsetSum s hi) hpt).trans ?_
  rw [integral_finsetSum s hi]
  refine Finset.sum_le_sum fun x _ => ?_
  rw [show W x = (U x).indicator f from rfl, integral_indicator (hU x).measurableSet]
  exact hb x i

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory
open scoped ENNReal NNReal

/-- The three-dimensional Sobolev inequality in the coordinate norm, with
the sixth moment and cubic energy in the form used on exterior charts. -/
theorem flatSixth : ∃ C : ℝ, 0 < C ∧ ∀ u : Chart3 → ℝ, ContDiff ℝ 1 u →
    HasCompactSupport u → (∫ x, |u x| ^ 6) ≤ C * (∫ x, ‖fderiv ℝ u x‖ ^ 2) ^ 3 := by
  let K := SNormLESNormFDerivOfEqConst ℝ (volume : Measure Chart3) 2
  refine ⟨((K : ℝ) + 1) ^ 6, by positivity, ?_⟩
  intro u hu hc
  have hdim : Module.finrank ℝ Chart3 = 3 := by simp [Chart3]
  have hsob : eLpNorm u 6 volume ≤ (K : ℝ≥0∞) * eLpNorm (fderiv ℝ u) 2 volume := by
    simpa only [ENNReal.coe_ofNat, NNReal.coe_ofNat, K] using
      eLpNorm_le_eLpNorm_fderiv_of_eq volume hu hc (p := 2) (p' := 6)
        (by norm_num) (by rw [hdim]; decide) (by rw [hdim]; norm_num)
  have h6 : MemLp u 6 volume := hu.continuous.memLp_of_hasCompactSupport hc
  have h2 : MemLp (fderiv ℝ u) 2 volume :=
    (hu.continuous_fderiv one_ne_zero).memLp_of_hasCompactSupport (hc.fderiv ℝ)
  have hbound : ‖h6.toLp u‖ ≤ ((K : ℝ) + 1) * ‖h2.toLp (fderiv ℝ u)‖ := by
    rw [Lp.norm_toLp, Lp.norm_toLp]
    have h := ENNReal.toReal_mono (ENNReal.mul_ne_top ENNReal.coe_ne_top h2.eLpNorm_ne_top) hsob
    rw [ENNReal.toReal_mul, ENNReal.coe_toReal] at h
    exact h.trans (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one)
      ENNReal.toReal_nonneg)
  have hu6 : (∫ x, |u x| ^ 6) = ‖h6.toLp u‖ ^ 6 :=
    (integral_congr_ae (h6.coeFn_toLp.symm.fun_comp (fun y => |y| ^ 6))).trans
      (lpSixth (h6.toLp u)).2
  have hd2 : (∫ x, ‖fderiv ℝ u x‖ ^ 2) = ‖h2.toLp (fderiv ℝ u)‖ ^ 2 :=
    (integral_congr_ae (h2.coeFn_toLp.symm.fun_comp (fun y => ‖y‖ ^ 2))).trans
      (lpEnergy (h2.toLp _)).2
  rw [hu6, hd2]
  have hp : 0 ≤ ‖h6.toLp u‖ := by rw [Lp.norm_toLp]; exact ENNReal.toReal_nonneg
  refine (pow_le_pow_left₀ hp hbound 6).trans_eq ?_
  rw [mul_pow, ← pow_mul]

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Set Metric Filter

/-- A change of center of a ball is a Haar translation of its integral. -/
private theorem ballShiftIntegral (F : Chart3 → ℝ) (q z : Chart3) (r : ℝ) :
    (∫ x in closedBall (q + z) r, F x) = ∫ x in closedBall q r, F (x + z) := by
  rw [← integral_indicator measurableSet_closedBall, ← integral_indicator measurableSet_closedBall,
    ← integral_add_right_eq_self ((closedBall (q + z) r).indicator F) z]
  apply integral_congr_ae
  filter_upwards with x
  have hmem : x + z ∈ closedBall (q + z) r ↔ x ∈ closedBall q r := by
    rw [mem_closedBall, mem_closedBall, dist_add_right]
  by_cases hx : x ∈ closedBall q r
  · rw [indicator_of_mem (hmem.mpr hx), indicator_of_mem hx]
  · rw [indicator_of_notMem (mt hmem.mp hx), indicator_of_notMem hx]

private theorem patchSegmentMean (G : Chart3 → ℝ) (c q z : Chart3) {R r : ℝ}
    (hG : ContinuousOn G (closedBall c R)) (hn : ∀ x, 0 ≤ G x)
    (hpath : ∀ x ∈ closedBall q r, ∀ t ∈ Icc (0 : ℝ) 1,
      x + t • z ∈ closedBall c R) :
    IntegrableOn (fun x => ∫ t in Icc (0 : ℝ) 1, G (x + t • z)) (closedBall q r) volume ∧
    (∫ x in closedBall q r, ∫ t in Icc (0 : ℝ) 1, G (x + t • z)) ≤
      ∫ x in closedBall c R, G x := by
  let B := closedBall q r
  let I := Icc (0 : ℝ) 1
  let Φ (x : Chart3) (t : ℝ) := G (x + t • z)
  have hcompact : IsCompact (B ×ˢ I) := (isCompact_closedBall q r).prod isCompact_Icc
  have hshift : Continuous (fun p : Chart3 × ℝ => p.1 + p.2 • z) :=
    continuous_fst.add (continuous_snd.smul continuous_const)
  have hcont : ContinuousOn (Function.uncurry Φ) (B ×ˢ I) :=
    hG.comp hshift.continuousOn (fun p hp => hpath p.1 hp.1 p.2 hp.2)
  have hi : Integrable (Function.uncurry Φ) ((volume.restrict B).prod (volume.restrict I)) := by
    rw [Measure.prod_restrict]
    exact hcont.integrableOn_compact hcompact
  have hgi : IntegrableOn G (closedBall c R) volume :=
    hG.integrableOn_compact (isCompact_closedBall c R)
  have hsub (t : ℝ) (ht : t ∈ I) : closedBall (q + t • z) r ⊆ closedBall c R := by
    intro y hy
    have hx : y - t • z ∈ B := by
      apply mem_closedBall.mpr
      rw [← dist_add_right (y - t • z) q (t • z), sub_add_cancel]
      exact mem_closedBall.mp hy
    simpa only [sub_add_cancel] using hpath (y - t • z) hx t ht
  have hbound (t : ℝ) (ht : t ∈ I) :
      (∫ x in B, Φ x t) ≤ ∫ x in closedBall c R, G x := by
    change (∫ x in closedBall q r, G (x + t • z)) ≤ _
    rw [← ballShiftIntegral G q (t • z) r]
    exact integral_mono_measure (Measure.restrict_mono (hsub t ht) le_rfl)
      (Eventually.of_forall hn) hgi
  refine ⟨hi.integral_prod_left, ?_⟩
  change (∫ x in B, ∫ t in I, Φ x t) ≤ _
  rw [integral_integral_swap hi]
  calc
    _ ≤ ∫ _t in I, (∫ x in closedBall c R, G x) :=
      setIntegral_mono_on hi.integral_prod_right
        (integrableOn_const isCompact_Icc.measure_lt_top.ne) measurableSet_Icc hbound
    _ = _ := by
      unfold I
      rw [setIntegral_const, Real.volume_real_Icc, smul_eq_mul]
      norm_num

/-- Control the square mass on a translated closed ball by the initial
mass and gradient energy on a common larger ball. Convexity confines the
whole interpolating family of balls to the same chart. -/
theorem patchTranslate (u : Chart3 → ℝ) (c q z : Chart3) {R r : ℝ} (_hr : 0 < r)
    (hb : closedBall q r ⊆ closedBall c R)
    (hb' : closedBall (q + z) r ⊆ closedBall c R)
    (hu : ∀ x ∈ closedBall c R, ContDiffAt ℝ 1 u x) :
    (∫ x in closedBall (q + z) r, u x ^ 2) ≤
      2 * (∫ x in closedBall q r, u x ^ 2) +
      2 * ‖z‖ ^ 2 * (∫ x in closedBall c R, ‖fderiv ℝ u x‖ ^ 2) := by
  let G (x : Chart3) := ‖fderiv ℝ u x‖ ^ 2
  have hpath (x : Chart3) (hx : x ∈ closedBall q r) (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
      x + t • z ∈ closedBall c R := by
    have hend : x + z ∈ closedBall (q + z) r := by
      rw [mem_closedBall, dist_add_right]
      exact mem_closedBall.mp hx
    simpa only [add_sub_cancel_left] using
      (convex_closedBall c R).add_smul_sub_mem (hb hx) (hb' hend) ht
  have hG : ContinuousOn G (closedBall c R) := by
    have hder : ContinuousOn (fderiv ℝ u) (closedBall c R) := fun x hx =>
      ((hu x hx).continuousAt_fderiv (by simp)).continuousWithinAt
    exact hder.norm.pow 2
  obtain ⟨hi, hmean⟩ := patchSegmentMean G c q z hG (fun x => sq_nonneg _) hpath
  have hc : ContinuousOn u (closedBall q r) :=
    fun x hx => (hu x (hb hx)).continuousAt.continuousWithinAt
  have hmass : Integrable (fun x => u x ^ 2) (volume.restrict (closedBall q r)) :=
    (hc.pow 2).integrableOn_compact (isCompact_closedBall q r)
  let A (x : Chart3) := ∫ t in Icc (0 : ℝ) 1, G (x + t • z)
  have hA : Integrable A (volume.restrict (closedBall q r)) := hi
  have hpoint (x : Chart3) (hx : x ∈ closedBall q r) :
      u (x + z) ^ 2 ≤ 2 * u x ^ 2 + 2 * ‖z‖ ^ 2 * A x := by
    have hs : (u (x + z) - u x) ^ 2 ≤ ‖z‖ ^ 2 * A x :=
      segmentEnergy u x z (fun t ht => hu _ (hpath x hx t ht))
    nlinarith only [hs, sq_nonneg (u (x + z) - 2 * u x)]
  rw [ballShiftIntegral (fun x => u x ^ 2) q z r]
  calc
    _ ≤ ∫ x in closedBall q r, 2 * u x ^ 2 + 2 * ‖z‖ ^ 2 * A x :=
      setIntegral_mono_of_nonneg (fun _ _ => sq_nonneg _) hpoint
        ((hmass.const_mul 2).add (hA.const_mul (2 * ‖z‖ ^ 2)))
    _ = 2 * (∫ x in closedBall q r, u x ^ 2) +
        2 * ‖z‖ ^ 2 * (∫ x in closedBall q r, A x) := by
      rw [integral_add (hmass.const_mul 2) (hA.const_mul (2 * ‖z‖ ^ 2)),
        integral_const_mul, integral_const_mul]
    _ ≤ _ := add_le_add_right (mul_le_mul_of_nonneg_left hmean (by positivity)) _

end Penrose.Sobolev

namespace Penrose.Sobolev

open Metric Set Filter
open scoped Topology

/-- Fix an outer coordinate ball once. For every nearby point and every
neighborhood of that point, two smaller balls of the same radius fit
inside the fixed ball, and the moved patch lies in the neighborhood. -/
theorem moveBall {M : Type} [TopologicalSpace M]
    (e : OpenPartialHomeomorph M Chart3) (x : M) (hx : x ∈ e.source) :
    ∃ R : ℝ, 0 < R ∧ closedBall (e x) R ⊆ e.target ∧
      ∃ U : Set M, IsOpen U ∧ x ∈ U ∧
        ∀ y ∈ U, ∀ O : Set M, IsOpen O → y ∈ O →
          ∃ r : ℝ, 0 < r ∧ closedBall (e y) r ⊆ closedBall (e x) R ∧
            closedBall (e x) r ⊆ closedBall (e x) R ∧
            (e.source ∩ e ⁻¹' closedBall (e y) r) ⊆ O ∧
            x ∈ interior (e.source ∩ e ⁻¹' closedBall (e x) r) := by
  obtain ⟨R, hR, htarget⟩ :=
    nhds_basis_closedBall.mem_iff.mp (e.open_target.mem_nhds (e.map_source hx))
  refine ⟨R, hR, htarget, e.source ∩ e ⁻¹' ball (e x) R,
    e.isOpen_inter_preimage isOpen_ball, ⟨hx, mem_ball_self hR⟩, ?_⟩
  intro y hy O ho hyo
  have hsymm : e.symm (e y) ∈ O := by rw [e.left_inv hy.1]; exact hyo
  have hnear : ball (e x) R ∩ e.symm ⁻¹' O ∈ 𝓝 (e y) :=
    inter_mem (isOpen_ball.mem_nhds hy.2)
      ((e.continuousAt_symm (e.map_source hy.1)).preimage_mem_nhds (ho.mem_nhds hsymm))
  obtain ⟨d, hd, hsmall⟩ := nhds_basis_closedBall.mem_iff.mp hnear
  have hfit : closedBall (e y) (min d R) ⊆ ball (e x) R ∩ e.symm ⁻¹' O :=
    (closedBall_subset_closedBall (min_le_left d R)).trans hsmall
  refine ⟨min d R, lt_min hd hR, fun _ h => ball_subset_closedBall (hfit h).1,
    closedBall_subset_closedBall (min_le_right d R), ?_, ?_⟩
  · intro t ht
    have hto : e.symm (e t) ∈ O := (hfit ht.2).2
    rwa [e.left_inv ht.1] at hto
  · exact mem_interior_iff_mem_nhds.mpr (inter_mem (e.open_source.mem_nhds hx)
      ((e.continuousAt hx).preimage_mem_nhds (closedBall_mem_nhds _ (lt_min hd hR))))

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Set

variable {M : Type} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]

/-- An upper bound for the chart density transfers an integral from
Euclidean coordinates to the corresponding region of the manifold. -/
theorem massUpper (μ : Measure M) (e : OpenPartialHomeomorph M Chart3) (σ : Chart3 → ℝ)
    (hvol : μ.restrict e.source = Measure.map e.symm
      ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y))))
    (hσ : Measurable σ) (hσ0 : ∀ y, 0 ≤ σ y) (F : M → ℝ) (hF : Integrable F μ)
    (J : Set Chart3) (hm : MeasurableSet J) (hj : J ⊆ e.target)
    {D : ℝ} (hD : ∀ y ∈ J, σ y ≤ D) (hn : ∀ t, 0 ≤ F t)
    (hi : IntegrableOn (fun y => F (e.symm y)) J volume) :
    (∫ x in e.source ∩ e ⁻¹' J, F x ∂μ) ≤ D * (∫ y in J, F (e.symm y)) := by
  obtain ⟨_, hweighted, heq⟩ := chartMass μ e σ hvol hσ hσ0 F hF J hm hj
  rw [heq, ← integral_const_mul]
  exact setIntegral_mono_on hweighted (Integrable.const_mul hi D) hm
    (fun y hy => mul_le_mul_of_nonneg_right (hD y hy) (hn _))

/-- A lower bound for the chart density controls the Euclidean integral
by the mass of the same region on the manifold. -/
theorem massLower (μ : Measure M) (e : OpenPartialHomeomorph M Chart3) (σ : Chart3 → ℝ)
    (hvol : μ.restrict e.source = Measure.map e.symm
      ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y))))
    (hσ : Measurable σ) (hσ0 : ∀ y, 0 ≤ σ y) (F : M → ℝ) (hF : Integrable F μ)
    (J : Set Chart3) (hm : MeasurableSet J) (hj : J ⊆ e.target)
    {D : ℝ} (hD : ∀ y ∈ J, 1 ≤ D * σ y) (hn : ∀ t, 0 ≤ F t)
    (hi : IntegrableOn (fun y => F (e.symm y)) J volume) :
    (∫ y in J, F (e.symm y)) ≤ D * (∫ x in e.source ∩ e ⁻¹' J, F x ∂μ) := by
  obtain ⟨_, hweighted, heq⟩ := chartMass μ e σ hvol hσ hσ0 F hF J hm hj
  rw [heq, ← integral_const_mul]
  refine setIntegral_mono_on hi (Integrable.const_mul hweighted D) hm ?_
  intro y hy
  rw [← mul_assoc]
  exact le_mul_of_one_le_left (hn _) (hD y hy)

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Set

/-- A single exterior radius and Sobolev constant work for the whole family,
although each member may vanish only beyond its own outer support radius.
The Hardy estimate pays for the cutoff in terms of exterior gradient energy. -/
theorem flatEnd {X : Type} (u : X → Chart3 → ℝ) (E : X → ℝ) {R B : ℝ}
    (hR : 0 < R) (hB : 0 ≤ B) (hE : ∀ i, 0 ≤ E i)
    (hu : ∀ i x, R ≤ ‖x‖ → ContDiffAt ℝ 1 (u i) x)
    (hzero : ∀ i, ∃ Rmax : ℝ, ∀ x, Rmax ≤ ‖x‖ → u i x = 0)
    (hgrad : ∀ i, (∫ x in {x : Chart3 | R < ‖x‖}, ‖fderiv ℝ (u i) x‖ ^ 2) ≤ B * E i) :
    ∃ R₁ C : ℝ, R < R₁ ∧ 0 < C ∧ ∀ i,
      (∫ x in {x : Chart3 | R₁ < ‖x‖}, |u i x| ^ 6) ≤ C * (E i) ^ 3 := by
  obtain ⟨R₁, L, χ, hr, hc, hb, hin, hout, hdχ⟩ := endTransition R hR
  obtain ⟨A, hA, hs⟩ := flatSixth
  let K := 2 * (1 + 36 * (L ^ 2 * R₁ ^ 2)) * (B + 1)
  have hK : 0 < K := by unfold K; positivity
  refine ⟨R₁, A * K ^ 3, hr, mul_pos hA (pow_pos hK 3), ?_⟩
  intro i
  obtain ⟨Rmax, hz⟩ := hzero i
  obtain ⟨hw, hd⟩ := exteriorSupport (u i) hR (hu i) hz
  have hreg (x : Chart3) (hx : R < ‖x‖) := hu i x hx.le
  have hhardy := halfAnnulusHardy (u i) R hR hw hd hreg
  have hon : ContDiffOn ℝ 1 (u i) {x : Chart3 | R < ‖x‖} :=
    fun x hx => (hreg x hx).contDiffWithinAt
  obtain ⟨hsmooth, hsupp, hcut⟩ :=
    endCutoff hR.le (u i) χ hon hz hc hb hin hout hdχ hd hw
  have henergy : (∫ x, ‖fderiv ℝ (χ * u i) x‖ ^ 2) ≤ K * E i := by
    have hG := (hgrad i).trans
      (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) (hE i))
    have hW := mul_le_mul_of_nonneg_left
      (hhardy.trans (mul_le_mul_of_nonneg_left hG (by norm_num : (0 : ℝ) ≤ 36)))
      (mul_nonneg (sq_nonneg L) (sq_nonneg R₁))
    unfold K
    linarith only [hcut, hG, hW]
  have hi : Integrable (fun x => |(χ * u i) x| ^ 6) volume := by
    apply (hsmooth.continuous.abs.pow 6).integrable_of_hasCompactSupport
    apply HasCompactSupport.intro hsupp
    intro x hx
    change |(χ * u i) x| ^ 6 = 0
    rw [image_eq_zero_of_notMem_tsupport hx, abs_zero, zero_pow (by decide : 6 ≠ 0)]
  have htail : MeasurableSet {x : Chart3 | R₁ < ‖x‖} :=
    (isOpen_lt continuous_const continuous_norm).measurableSet
  calc
    _ = ∫ x in {x : Chart3 | R₁ < ‖x‖}, |(χ * u i) x| ^ 6 := by
      apply setIntegral_congr_fun htail
      intro x hx
      simp only [Pi.mul_apply, hout x (le_of_lt hx), one_mul]
    _ ≤ ∫ x, |(χ * u i) x| ^ 6 :=
      setIntegral_le_integral hi (Filter.Eventually.of_forall fun _ => pow_nonneg (abs_nonneg _) _)
    _ ≤ A * (∫ x, ‖fderiv ℝ (χ * u i) x‖ ^ 2) ^ 3 := hs _ hsmooth hsupp
    _ ≤ A * (K * E i) ^ 3 :=
      mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (integral_nonneg fun _ => sq_nonneg _) henergy 3) hA.le
    _ = _ := by rw [mul_pow, mul_assoc]

end Penrose.Sobolev

namespace Penrose.Sobolev

open Set Filter MeasureTheory
open scoped Topology

/-- Choose a compact patch of the exterior with an interior chart point.
The norm is used only to locate the patch and bound its outer radius. -/
theorem seedPatch {M : Type*} [TopologicalSpace M]
    (e : OpenPartialHomeomorph M Chart3) {R : ℝ} (hr : 0 < R)
    (htarget : {x : Chart3 | R < ‖x‖} ⊆ e.target) :
    ∃ (x : M) (J : Set Chart3) (L : ℝ), IsCompact J ∧ J ⊆ {x | R < ‖x‖} ∧
      (∀ y ∈ J, ‖y‖ ≤ L) ∧ x ∈ interior (e.source ∩ e ⁻¹' J) := by
  let y : Chart3 := fun _ => R + R
  have hy : y ∈ {z : Chart3 | R < ‖z‖} := by
    change R < ‖fun _ : Fin 3 => R + R‖
    rw [pi_norm_const, Real.norm_eq_abs, abs_of_pos (add_pos hr hr)]
    exact lt_add_of_pos_right R hr
  have ho : IsOpen {z : Chart3 | R < ‖z‖} := isOpen_lt continuous_const continuous_norm
  obtain ⟨U, hU, hyU, hsub, hc⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton ho (singleton_subset_iff.mpr hy)
  obtain ⟨L, hL⟩ := hc.exists_bound_of_continuousOn continuousOn_id
  refine ⟨e.symm y, closure U, L, hc, hsub, hL, ?_⟩
  have hs := e.map_target (htarget hy)
  have hn : closure U ∈ 𝓝 (e (e.symm y)) := by
    rw [e.right_inv (htarget hy)]
    exact mem_of_superset (hU.mem_nhds (singleton_subset_iff.mp hyU)) subset_closure
  exact mem_interior_iff_mem_nhds.mpr
    (inter_mem (e.open_source.mem_nhds hs) ((e.continuousAt hs).preimage_mem_nhds hn))

/-- The exterior weighted energy controls the local value integral on a
compact patch by the square of its outer radius. -/
theorem seedIntegral {J : Set Chart3} {R L : ℝ} (hr : 0 < R) (hj : IsCompact J)
    (hs : J ⊆ {x | R < ‖x‖}) (hL : ∀ y ∈ J, ‖y‖ ≤ L) (u : Chart3 → ℝ)
    (hu : ∀ x, R ≤ ‖x‖ → ContDiffAt ℝ 1 u x)
    (hw : IntegrableOn (fun x => u x ^ 2 / ‖x‖ ^ 2) {x | R < ‖x‖} volume) :
    (∫ x in J, u x ^ 2) ≤ L ^ 2 * ∫ x in {x | R < ‖x‖}, u x ^ 2 / ‖x‖ ^ 2 := by
  have hpos (x : Chart3) : 0 ≤ u x ^ 2 / ‖x‖ ^ 2 :=
    div_nonneg (sq_nonneg _) (sq_nonneg _)
  have hcont : ContinuousOn u J := by
    intro x hx
    exact (hu x (le_of_lt (show R < ‖x‖ from hs hx))).continuousAt.continuousWithinAt
  have hi : IntegrableOn (fun x => u x ^ 2) J volume :=
    ContinuousOn.integrableOn_compact hj (hcont.pow 2)
  have hmajor : IntegrableOn (fun x => L ^ 2 * (u x ^ 2 / ‖x‖ ^ 2)) J volume :=
    Integrable.const_mul (hw.mono_set hs) _
  calc
    _ ≤ ∫ x in J, L ^ 2 * (u x ^ 2 / ‖x‖ ^ 2) := by
      apply setIntegral_mono_on hi hmajor hj.measurableSet
      intro x hx
      have hxpos : 0 < ‖x‖ := hr.trans (hs hx)
      have hle := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg x) (hL x hx) 2)
        (hpos x)
      rwa [mul_div_cancel₀ _ (pow_ne_zero 2 hxpos.ne')] at hle
    _ = L ^ 2 * ∫ x in J, u x ^ 2 / ‖x‖ ^ 2 := integral_const_mul _ _
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (setIntegral_mono_set hw (Eventually.of_forall hpos) (Eventually.of_forall fun _ hx => hs hx))
      (sq_nonneg _)

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Set

private theorem sixthMomentRestriction {K J : Set Chart3} (hK : IsCompact K)
    (hKJ : K ⊆ J) (u w : Chart3 → ℝ) (hmatch : EqOn u w K)
    (hc : HasCompactSupport w) (hd : Continuous w) :
    (∫ x in K, |u x| ^ 6) ≤ ∫ x, |w x| ^ 6 := by
  have hmem : MemLp w 6 volume := hd.memLp_of_hasCompactSupport hc
  have hint : Integrable (fun x => |w x| ^ 6) volume := by
    simpa only [Real.norm_eq_abs] using
      MemLp.integrable_norm_pow (p := 6) hmem (by decide)
  have heq : EqOn (fun x => |u x| ^ 6) (fun x => |w x| ^ 6) K := by
    intro x hx
    exact congrArg (fun a : ℝ => |a| ^ 6) (hmatch hx)
  rw [setIntegral_congr_fun hK.measurableSet heq]
  have hpos : 0 ≤ᵐ[volume] fun x => |w x| ^ 6 :=
    Filter.Eventually.of_forall fun x => pow_nonneg (abs_nonneg (w x)) 6
  have hkj : K ≤ᵐ[volume] J := Filter.Eventually.of_forall fun _ hx => hKJ hx
  exact (setIntegral_mono_set (s := K) (t := J) hint.integrableOn
    (ae_restrict_of_ae hpos) hkj).trans (setIntegral_le_integral hint hpos)

/-- A local L² bound on values and derivatives gives a common sixth-moment
estimate for the entire family on a smaller compact region. -/
theorem localSixth {X : Type} (K J : Set Chart3) (χ : Chart3 → ℝ)
    (u : X → Chart3 → ℝ) (E : X → ℝ) {L A B : ℝ}
    (hK : IsCompact K) (hJ : IsCompact J) (hKJ : K ⊆ J)
    (hχ : ContDiff ℝ 1 χ) (hs : tsupport χ ⊆ J) (hone : ∀ x ∈ K, χ x = 1)
    (hχ₀ : ∀ x ∈ J, |χ x| ≤ 1) (hχ₁ : ∀ x ∈ J, ‖fderiv ℝ χ x‖ ≤ L)
    (hu : ∀ i x, x ∈ J → ContDiffAt ℝ 1 (u i) x)
    (hE : ∀ i, 0 ≤ E i) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (hmass : ∀ i, (∫ x in J, u i x ^ 2) ≤ A * E i)
    (hgrad : ∀ i, (∫ x in J, ‖fderiv ℝ (u i) x‖ ^ 2) ≤ B * E i) :
    ∃ C : ℝ, 0 < C ∧ ∀ i, (∫ x in K, |u i x| ^ 6) ≤ C * (E i) ^ 3 := by
  obtain ⟨C, hC, hflat⟩ := flatSixth
  let D := 2 * (B + L ^ 2 * A)
  have hD : 0 ≤ D := by unfold D; positivity
  refine ⟨C * (D + 1) ^ 3, by positivity, ?_⟩
  intro i
  obtain ⟨hcomp, hd, _, hder⟩ := Penrose.Rellich.localCutoffEnergy J χ (u i)
    hJ hχ hs (hu i) hχ₀ hχ₁ (hmass i) (hgrad i)
  let w := χ * u i
  have henergy : (∫ x, ‖fderiv ℝ w x‖ ^ 2) ≤ (D + 1) * E i := by
    refine hder.trans ?_
    unfold D
    linarith only [hE i]
  have henergy0 : 0 ≤ ∫ x, ‖fderiv ℝ w x‖ ^ 2 := integral_nonneg fun x => sq_nonneg _
  have hmatch : EqOn (u i) w K := by
    intro x hx
    simp [w, hone x hx]
  calc
    (∫ x in K, |u i x| ^ 6) ≤ ∫ x, |w x| ^ 6 :=
      sixthMomentRestriction hK hKJ (u i) w hmatch hcomp hd.continuous
    _ ≤ C * (∫ x, ‖fderiv ℝ w x‖ ^ 2) ^ 3 := hflat w hd hcomp
    _ ≤ C * ((D + 1) * E i) ^ 3 :=
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ henergy0 henergy 3) hC.le
    _ = C * (D + 1) ^ 3 * E i ^ 3 := by rw [mul_pow, mul_assoc]

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Set Filter

/-- Continuous coordinate volume densities give finite measure on every
compact set, even when the full chart images have infinite volume. -/
theorem finiteChartVolume {M : Type} [TopologicalSpace M] [T2Space M]
    [ChartedSpace Chart3 M] [MeasurableSpace M] [BorelSpace M] (μ : Measure M)
    (σ : M → Chart3 → ℝ)
    (hvol : ∀ x, μ.restrict (chartAt Chart3 x).source = Measure.map (chartAt Chart3 x).symm
      ((volume.restrict (chartAt Chart3 x).target).withDensity (fun y => ENNReal.ofReal (σ x y))))
    (hmeas : ∀ x, Measurable (σ x)) (hcont : ∀ x, ContinuousOn (σ x) (chartAt Chart3 x).target) :
    IsFiniteMeasureOnCompacts μ := by
  have : IsLocallyFiniteMeasure μ := by
    constructor
    intro x
    let e := chartAt Chart3 x
    obtain ⟨K, J, _, _, hK, _, hKJ, hJ, hx, _⟩ :=
      Rellich.patchCutoff e x (mem_chart_source Chart3 x)
    have ht : K ⊆ e.target := hKJ.trans hJ
    let S := e.source ∩ e ⁻¹' K
    refine ⟨S, mem_interior_iff_mem_nhds.mp hx, ?_⟩
    have hS : MeasurableSet S := by
      rw [show S = e.symm '' K from (e.symm_image_eq_source_inter_preimage ht).symm]
      exact (hK.image_of_continuousOn (e.continuousOn_symm.mono ht)).measurableSet
    let ν := (volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ x y))
    have he : AEMeasurable e.symm ν :=
      (e.continuousOn_symm.aemeasurable e.open_target.measurableSet).mono_ac
        (withDensity_absolutelyContinuous _ _)
    have hpre : e.symm ⁻¹' S ≤ᵐ[ν] K := by
      apply (ae_withDensity_iff (hmeas x).ennreal_ofReal).mpr
      filter_upwards [ae_restrict_mem e.open_target.measurableSet] with y hy
      intro _ h
      have hmem : e (e.symm y) ∈ K := h.2
      rwa [e.right_inv hy] at hmem
    have hi : Integrable (σ x) (volume.restrict K) :=
      ContinuousOn.integrableOn_compact hK ((hcont x).mono ht)
    calc
      μ S = μ.restrict e.source S := by
        rw [Measure.restrict_apply hS, inter_eq_self_of_subset_left
          (show S ⊆ e.source from inter_subset_left)]
      _ = ν (e.symm ⁻¹' S) := by
        rw [show μ.restrict e.source = Measure.map e.symm ν from hvol x,
          Measure.map_apply_of_aemeasurable he hS]
      _ ≤ ν K := measure_mono_ae hpre
      _ < ⊤ := by
        unfold ν
        rw [withDensity_apply _ hK.measurableSet, Measure.restrict_restrict_of_subset ht]
        exact hi.lintegral_lt_top
  exact isFiniteMeasureOnCompacts_of_isLocallyFiniteMeasure

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Set Filter
open scoped Topology ENNReal

/-- A positive continuous multiplier on a sigma-compact, locally compact
space with locally finite volume. The normalizations control both uniform
convergence and the integrated mass of the bump series. -/
theorem positiveWeight {M : Type} [TopologicalSpace M] [T2Space M]
    [LocallyCompactSpace M] [SigmaCompactSpace M] [MeasurableSpace M] [BorelSpace M]
    (μ : Measure M) [IsFiniteMeasureOnCompacts μ] :
    ∃ w : M → ℝ, Continuous w ∧ (∀ x, 0 < w x) ∧
      Integrable (fun t => w t ^ (3/2 : ℝ)) μ := by
  classical
  have hbump (n : ℕ) := exists_continuous_one_zero_of_isCompact
    (isCompact_compactCovering M n) isClosed_empty (disjoint_empty _)
  choose b hb _ hs hr using hbump
  let A (n : ℕ) := ∫ x, b n x ∂μ
  have hA (n : ℕ) : 0 ≤ A n := integral_nonneg (fun x => (hr n x).1)
  let r (n : ℕ) := (1 / 2 : ℝ) ^ n
  have hsum : Summable r := summable_geometric_of_lt_one (by norm_num) (by norm_num)
  have hpos (n : ℕ) : 0 < r n := pow_pos (by norm_num) n
  let a (n : ℕ) := r n / (1 + A n)
  have hden (n : ℕ) : 0 < 1 + A n := add_pos_of_pos_of_nonneg one_pos (hA n)
  have hap (n : ℕ) : 0 < a n := div_pos (hpos n) (hden n)
  let f (n : ℕ) (x : M) := a n * b n x
  have hcont (n : ℕ) : Continuous (f n) := continuous_const.mul (b n).continuous
  have hnn (n : ℕ) (x : M) : 0 ≤ f n x := mul_nonneg (hap n).le (hr n x).1
  have hbound (n : ℕ) (x : M) : ‖f n x‖ ≤ r n := by
    rw [Real.norm_of_nonneg (hnn n x)]
    calc
      f n x ≤ a n * (1 + A n) :=
        mul_le_mul_of_nonneg_left ((hr n x).2.trans (le_add_of_nonneg_right (hA n))) (hap n).le
      _ = r n := div_mul_cancel₀ _ (hden n).ne'
  have hpoint (x : M) : Summable (fun n => f n x) :=
    hsum.of_norm_bounded (fun n => hbound n x)
  let F (x : M) := ∑' n, f n x
  have hF : Continuous F := continuous_tsum hcont hsum hbound
  have hFp (x : M) : 0 < F x := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show x ∈ ⋃ n, compactCovering M n from
      (iUnion_compactCovering M).symm ▸ mem_univ x)
    refine (hpoint x).tsum_pos (fun i => hnn i x) n ?_
    exact mul_pos (hap n) (by rw [hb n hn]; exact one_pos)
  have hi (n : ℕ) : Integrable (f n) μ :=
    ((b n).continuous.integrable_of_hasCompactSupport (hs n)).const_mul (a n)
  have hint (n : ℕ) : 0 ≤ ∫ x, f n x ∂μ := integral_nonneg (hnn n)
  have hisum : Summable (fun n => ∫ x, f n x ∂μ) := by
    refine Summable.of_nonneg_of_le hint (fun n => ?_) hsum
    unfold f
    rw [integral_const_mul]
    change a n * A n ≤ r n
    exact (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left zero_le_one) (hap n).le).trans_eq
      (div_mul_cancel₀ _ (hden n).ne')
  have hFi : Integrable F μ := by
    refine ⟨hF.aestronglyMeasurable, ?_⟩
    apply (hasFiniteIntegral_iff_ofReal
      (show 0 ≤ᵐ[μ] F from Eventually.of_forall fun x => (hFp x).le)).mpr
    have hseries (x : M) : ENNReal.ofReal (F x) = ∑' n, ENNReal.ofReal (f n x) :=
      ENNReal.ofReal_tsum_of_nonneg (fun n => hnn n x) (hpoint x)
    have hterm (n : ℕ) : (∫⁻ x, ENNReal.ofReal (f n x) ∂μ) =
        ENNReal.ofReal (∫ x, f n x ∂μ) :=
      (ofReal_integral_eq_lintegral_ofReal (hi n) (Eventually.of_forall (hnn n))).symm
    simp_rw [hseries]
    rw [lintegral_tsum (f := fun n x => ENNReal.ofReal (f n x))
      (fun n => (hcont n).measurable.ennreal_ofReal.aemeasurable)]
    simp_rw [hterm]
    rw [← ENNReal.ofReal_tsum_of_nonneg hint hisum]
    exact ENNReal.ofReal_lt_top
  refine ⟨fun x => F x ^ (2/3 : ℝ), hF.rpow_const (fun x => Or.inl (hFp x).ne'),
    fun x => Real.rpow_pos_of_pos (hFp x) _, ?_⟩
  have heq : (fun t => (F t ^ (2/3 : ℝ)) ^ (3/2 : ℝ)) = F := by
    funext t
    rw [← Real.rpow_mul (hFp t).le]
    norm_num
  rw [heq]
  exact hFi

end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Set Filter Function Metric Penrose.Rellich
open scoped Topology Manifold ContDiff

noncomputable section

/-- A family tested simultaneously. The energy is a density with respect
to the given physical measure. No normalization by a possibly zero norm
is used. -/
structure DirichletFamily {M : Type} [TopologicalSpace M] [MeasurableSpace M]
    (μ : Measure M) (X : Type) where
  z : X → M → ℝ
  g : X → M → ℝ
  nonneg : ∀ i x, 0 ≤ g i x
  energy : ∀ i, Integrable (g i) μ
  mass : ∀ i, Integrable (fun x => z i x ^ 2) μ
  sixth : ∀ i, Integrable (fun x => |z i x| ^ 6) μ
  charts : ∀ x, CoordinateEnergy μ z g x

namespace DirichletFamily
variable {X M : Type} [TopologicalSpace M] [MeasurableSpace M] {μ : Measure M}
  (a : DirichletFamily μ X)

def E (i : X) := ∫ x, a.g i x ∂μ

theorem E_nonneg (i : X) : 0 ≤ a.E i := integral_nonneg (a.nonneg i)

private theorem compactBounds {J : Set Chart3} (hJ : IsCompact J) {s : Chart3 → ℝ}
    (hc : ContinuousOn s J) (hp : ∀ y ∈ J, 0 < s y) :
    ∃ D L : ℝ, 0 ≤ D ∧ 0 ≤ L ∧ (∀ y ∈ J, s y ≤ D) ∧ (∀ y ∈ J, 1 ≤ L * s y) := by
  obtain ⟨D, hu⟩ := hJ.exists_bound_of_continuousOn hc
  obtain ⟨L, hl⟩ := hJ.exists_bound_of_continuousOn (hc.inv₀ (fun y hy => (hp y hy).ne'))
  refine ⟨max 0 D, max 0 L, le_max_left _ _, le_max_left _ _, ?_, ?_⟩
  · intro y hy
    exact (le_abs_self _).trans ((Real.norm_eq_abs _).symm.le.trans ((hu y hy).trans (le_max_right _ _)))
  · intro y hy
    apply (div_le_iff₀ (hp y hy)).mp
    rw [one_div]
    exact (le_abs_self _).trans ((Real.norm_eq_abs _).symm.le.trans ((hl y hy).trans (le_max_right _ _)))

variable [BorelSpace M]

private theorem patchEnergy {x : M} (p : CoordinateEnergy μ a.z a.g x)
    {J : Set Chart3} (hJ : IsCompact J) (hs : J ⊆ p.e.target) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ i, (∫ y in J, ‖fderiv ℝ (a.z i ∘ p.e.symm) y‖^2) ≤ B * a.E i := by
  obtain ⟨L, hl⟩ := hJ.exists_bound_of_continuousOn (p.contFactor.mono hs)
  refine ⟨max 0 L, le_max_left _ _, fun i => ?_⟩
  have hd : ContinuousOn (fderiv ℝ (a.z i ∘ p.e.symm)) J :=
    fun y hy => ((p.smooth i y (hs hy)).continuousAt_fderiv one_ne_zero).continuousWithinAt
  refine reversePatch μ p.e J p.σ _ _ hJ hs p.volumeChart p.meas p.sign (a.energy i)
    (a.nonneg i) (le_max_left 0 L) (hd.norm.pow 2) ?_
  intro y hy
  have hfac : p.factor y ≤ max 0 L := (le_abs_self _).trans
    ((Real.norm_eq_abs _).symm.le.trans ((hl y hy).trans (le_max_right _ _)))
  exact (p.controls i y (hs hy)).trans
    (mul_le_mul_of_nonneg_right hfac (mul_nonneg (p.sign _) (a.nonneg i _)))

omit [BorelSpace M] in
private theorem squareOn {x : M} (p : CoordinateEnergy μ a.z a.g x)
    {J : Set Chart3} (hJ : IsCompact J) (hs : J ⊆ p.e.target) (i : X) :
    IntegrableOn (fun y => (a.z i (p.e.symm y))^2) J volume := by
  have h : ContinuousOn (a.z i ∘ p.e.symm) J :=
    fun y hy => (p.smooth i y (hs hy)).continuousAt.continuousWithinAt
  exact ContinuousOn.integrableOn_compact hJ (h.pow 2)

/-- Translate one small ball inside a larger coordinate ball. The first
radius and its neighborhood are fixed before the point with a known
bound is chosen. -/
theorem propagate (x : M) :
    ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ ∀ y ∈ U, Good μ a.z a.E y → Good μ a.z a.E x := by
  let p := a.charts x
  let e := p.e
  obtain ⟨R, _, hR, U, ho, hx, hmove⟩ := moveBall e x p.center
  obtain ⟨D, L, hD, hL, hupper, hlower⟩ :=
    compactBounds (isCompact_closedBall (e x) R) (p.cont.mono hR)
      (fun y hy => p.positive y (hR hy))
  obtain ⟨B, hB, hgrad⟩ := a.patchEnergy p (isCompact_closedBall _ _) hR
  refine ⟨U, ho, hx, ?_⟩
  rintro y hy ⟨O, hO, hyo, C, hC, hmass⟩
  obtain ⟨r, hr, hyfit, hxfit, hpatch, hint⟩ := hmove y hy O hO hyo
  let v := e x - e y
  let P := e.source ∩ e ⁻¹' closedBall (e x) r
  refine ⟨interior P, isOpen_interior, hint, D * (2 * (L * C) + 2 * ‖v‖^2 * B), by positivity, ?_⟩
  intro i
  have h₁ := massLower μ e p.σ p.volumeChart p.meas p.sign _ (a.mass i)
    (closedBall (e y) r) measurableSet_closedBall (hyfit.trans hR)
    (fun w hw => hlower w (hyfit hw)) (fun _ => sq_nonneg _)
    (a.squareOn p (isCompact_closedBall _ _) (hyfit.trans hR) i)
  have h₂ := massUpper μ e p.σ p.volumeChart p.meas p.sign _ (a.mass i)
    (closedBall (e x) r) measurableSet_closedBall (hxfit.trans hR)
    (fun w hw => hupper w (hxfit hw)) (fun _ => sq_nonneg _)
    (a.squareOn p (isCompact_closedBall _ _) (hxfit.trans hR) i)
  have hm := setIntegral_mono_set ((a.mass i).integrableOn (s := O))
    (Eventually.of_forall fun _ => sq_nonneg _) (Eventually.of_forall fun _ h => hpatch h)
  have hc : e y + v = e x := add_sub_cancel _ _
  have ht := patchTranslate (a.z i ∘ e.symm) (e x) (e y) v hr hyfit
    (by rw [hc]; exact hxfit) (fun w hw => p.smooth i w (hR hw))
  rw [hc] at ht
  have hl := h₁.trans (mul_le_mul_of_nonneg_left (hm.trans (hmass i)) hL)
  refine (setIntegral_mono_set ((a.mass i).integrableOn (s := P))
    (Eventually.of_forall fun _ => sq_nonneg _)
    (Eventually.of_forall fun _ h => interior_subset h)).trans (h₂.trans ?_)
  rw [mul_assoc D]
  apply mul_le_mul_of_nonneg_left _ hD
  refine ht.trans ?_
  rw [add_mul, mul_assoc 2 (L*C), mul_assoc L C, mul_assoc (2 * ‖v‖^2)]
  exact add_le_add (mul_le_mul_of_nonneg_left hl (by norm_num))
    (mul_le_mul_of_nonneg_left (hgrad i) (by positivity))


/-- A fixed Euclidean end. Only the density bound and the comparison of the
coordinate derivative with physical energy are needed on the distant region.
Each test function has its own outer support radius. -/
structure End (a : DirichletFamily μ X) where
  e : OpenPartialHomeomorph M Chart3
  σ : Chart3 → ℝ
  volumeChart : μ.restrict e.source = Measure.map e.symm
    ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y)))
  meas : Measurable σ
  sign : ∀ y, 0 ≤ σ y
  R : ℝ
  positive : 0 < R
  covers : {x : Chart3 | R < ‖x‖} ⊆ e.target
  core : ∀ r : ℝ, R < r → IsCompact (e.source ∩ e ⁻¹' {x : Chart3 | r < ‖x‖})ᶜ
  D : ℝ
  B : ℝ
  hD : 0 ≤ D
  hB : 0 ≤ B
  density : ∀ y, R < ‖y‖ → σ y ≤ D
  smooth : ∀ i y, R ≤ ‖y‖ → ContDiffAt ℝ 1 (a.z i ∘ e.symm) y
  support : ∀ i, ∃ L : ℝ, ∀ y, L ≤ ‖y‖ → a.z i (e.symm y) = 0
  compare : ∀ i y, R < ‖y‖ → ‖fderiv ℝ (a.z i ∘ e.symm) y‖ ^ 2 ≤
    B * (σ y * a.g i (e.symm y))

variable {a}

private theorem End.gradient (p : a.End) (i : X) :
    (∫ y in {y : Chart3 | p.R < ‖y‖}, ‖fderiv ℝ (a.z i ∘ p.e.symm) y‖ ^ 2)
      ≤ p.B * a.E i := by
  let U := {y : Chart3 | p.R < ‖y‖}
  have hU : MeasurableSet U := measurableSet_lt measurable_const measurable_norm
  obtain ⟨_, hint, he⟩ := chartMass μ p.e p.σ p.volumeChart p.meas p.sign _ (a.energy i)
    U hU p.covers
  obtain ⟨L, hL⟩ := p.support i
  obtain ⟨_, hg⟩ := exteriorSupport (a.z i ∘ p.e.symm) p.positive (p.smooth i) hL
  calc
    _ ≤ ∫ y in U, p.B * (p.σ y * a.g i (p.e.symm y)) :=
      setIntegral_mono_on hg (hint.const_mul _) hU (fun y hy => p.compare i y hy)
    _ = p.B * ∫ x in p.e.source ∩ p.e ⁻¹' U, a.g i x ∂μ := by
      rw [integral_const_mul, he]
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (setIntegral_le_integral (a.energy i) (Eventually.of_forall (a.nonneg i))) p.hB

/-- The radial Hardy estimate provides a single neighborhood of controlled
mass without imposing any value or trace at the inner sphere. -/
theorem End.seed (p : a.End) : ∃ x, Good μ a.z a.E x := by
  obtain ⟨x, J, L, hj, hs, hl, hx⟩ := seedPatch p.e p.positive p.covers
  have hD := p.hD
  have hB := p.hB
  refine ⟨x, interior (p.e.source ∩ p.e ⁻¹' J), isOpen_interior, hx,
    p.D * (L^2 * (36 * p.B)), by positivity, fun i => ?_⟩
  let u := a.z i ∘ p.e.symm
  obtain ⟨S, hz⟩ := p.support i
  have hu : ContinuousOn u J := fun y hy =>
    ((p.smooth i y (le_of_lt (show p.R < ‖y‖ from hs hy))).continuousAt).continuousWithinAt
  obtain ⟨hw, hg⟩ := exteriorSupport u p.positive (p.smooth i) hz
  have hh := halfAnnulusHardy u p.R p.positive hw hg (fun y hy => p.smooth i y hy.le)
  have hχ := seedIntegral p.positive hj hs hl u (p.smooth i) hw
  have hmass := massUpper μ p.e p.σ p.volumeChart p.meas p.sign _ (a.mass i)
    J hj.measurableSet (hs.trans p.covers) (fun y hy => p.density y (hs hy))
    (fun _ => sq_nonneg _) (ContinuousOn.integrableOn_compact hj (hu.pow 2))
  refine (setIntegral_mono_set (a.mass i).integrableOn
    (Eventually.of_forall fun _ => sq_nonneg _) (Eventually.of_forall fun _ h => interior_subset h)).trans
      (hmass.trans ?_)
  rw [mul_assoc, mul_assoc (L^2), mul_assoc (36 : ℝ)]
  exact mul_le_mul_of_nonneg_left (hχ.trans (mul_le_mul_of_nonneg_left
    (hh.trans (mul_le_mul_of_nonneg_left (p.gradient i) (by norm_num))) (sq_nonneg _))) hD

omit [BorelSpace M] in
private theorem End.integrableSixth (p : a.End) (i : X) (r : ℝ) (hr : p.R < r) :
    IntegrableOn (fun y => |a.z i (p.e.symm y)|^6) {y : Chart3 | r < ‖y‖} volume := by
  classical
  obtain ⟨L, hL⟩ := p.support i
  let K := closedBall (0 : Chart3) L ∩ {y | r ≤ ‖y‖}
  have hk : IsCompact K := (isCompact_closedBall _ _).inter_right
    (isClosed_le continuous_const continuous_norm)
  have hu : ContinuousOn (a.z i ∘ p.e.symm) K := fun y hy =>
    (p.smooth i y (hr.le.trans hy.2)).continuousAt.continuousWithinAt
  have hi : IntegrableOn (fun y => |a.z i (p.e.symm y)|^6) K volume :=
    ContinuousOn.integrableOn_compact hk (hu.abs.pow 6)
  apply (hi.integrable_indicator hk.measurableSet).integrableOn.congr_fun_ae
  filter_upwards [ae_restrict_mem (measurableSet_lt measurable_const measurable_norm :
    MeasurableSet {y : Chart3 | r < ‖y‖})] with y hy
  have hy' : r < ‖y‖ := hy
  by_cases h : ‖y‖ ≤ L
  · have hmem : y ∈ K := ⟨by simpa only [mem_closedBall, dist_zero_right] using h, hy'.le⟩
    simp [indicator_of_mem hmem]
  · have hn : y ∉ K := fun hk' => h (by simpa only [mem_closedBall, dist_zero_right] using hk'.1)
    simp [indicator_of_notMem hn, hL y (le_of_not_ge h)]

theorem End.sixthBound (p : a.End) :
    ∃ (U : Set M) (C : ℝ), MeasurableSet U ∧ IsCompact Uᶜ ∧ 0 ≤ C ∧
      ∀ i, (∫ t in U, |a.z i t|^6 ∂μ) ≤ C * (a.E i)^3 := by
  obtain ⟨R₁, C, hr, hc, h⟩ := flatEnd (fun i => a.z i ∘ p.e.symm) a.E p.positive p.hB
    a.E_nonneg p.smooth p.support p.gradient
  let J := {y : Chart3 | R₁ < ‖y‖}
  have hm : MeasurableSet J := measurableSet_lt measurable_const measurable_norm
  have hs : J ⊆ p.e.target := fun _ hy => p.covers (hr.trans hy)
  have hd := p.hD
  have ho : MeasurableSet (p.e.source ∩ p.e ⁻¹' J) :=
    (chartMass μ p.e p.σ p.volumeChart p.meas p.sign _ (integrable_zero M ℝ μ) J hm hs).1
  refine ⟨_, p.D * C, ho, p.core R₁ hr, by positivity, fun i => ?_⟩
  rw [mul_assoc]
  exact (massUpper μ p.e p.σ p.volumeChart p.meas p.sign _ (a.sixth i) J hm hs
    (fun _ hy => p.density _ (hr.trans hy)) (fun _ => by positivity)
    (p.integrableSixth i _ hr)).trans (mul_le_mul_of_nonneg_left (h i) hd)


variable [T2Space M] [PreconnectedSpace M]

/-- The end estimate propagates through the connected core. -/
theorem End.compactSquare (p : a.End) (Q : Set M) (hq : IsCompact Q) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ i, (∫ t in Q, a.z i t ^ 2 ∂μ) ≤ C * a.E i :=
  compactEnergyBound μ a.z a.E a.mass p.seed a.propagate Q hq

/-- Every point has an open patch with a common sixth-moment estimate. -/
theorem End.localSix (p : a.End) (x : M) :
    Good μ (fun i t => |a.z i t|^3) (fun i => (a.E i)^3) x := by
  let c := a.charts x
  let e := c.e
  obtain ⟨K, J, χ, L, hK, hJ, hkj, hj, hx, hχ, hs, hone, hb, hd⟩ :=
    patchCutoff e x c.center
  have hQ : IsCompact (e.source ∩ e ⁻¹' J) := by
    rw [← e.symm_image_eq_source_inter_preimage hj]
    exact hJ.image_of_continuousOn (e.continuousOn_symm.mono hj)
  obtain ⟨A, hA, hmass⟩ := p.compactSquare _ hQ
  obtain ⟨D, B, hD, hB, hdens, hinv⟩ :=
    compactBounds hJ (c.cont.mono hj) (fun y hy => c.positive y (hj hy))
  obtain ⟨G, hG, hgrad⟩ := a.patchEnergy c hJ hj
  have hEucl (i : X) : (∫ y in J, (a.z i ∘ e.symm) y ^ 2) ≤ B * A * a.E i := by
    rw [mul_assoc]
    exact (massLower μ e c.σ c.volumeChart c.meas c.sign _ (a.mass i)
      J hJ.measurableSet hj hinv (fun _ => sq_nonneg _) (a.squareOn c hJ hj i)).trans
        (mul_le_mul_of_nonneg_left (hmass i) hB)
  obtain ⟨C, hC, hlocal⟩ := localSixth K J χ (fun i => a.z i ∘ e.symm) a.E
    hK hJ hkj hχ hs hone hb hd (fun i y hy => c.smooth i y (hj hy))
    a.E_nonneg (mul_nonneg hB hA) hG hEucl hgrad
  let O := e.source ∩ e ⁻¹' K
  refine ⟨interior O, isOpen_interior, hx, D * C, mul_nonneg hD hC.le, fun i => ?_⟩
  have hcont : ContinuousOn (a.z i ∘ e.symm) K :=
    fun y hy => (c.smooth i y (hj (hkj hy))).continuousAt.continuousWithinAt
  have hraw := massUpper μ e c.σ c.volumeChart c.meas c.sign _ (a.sixth i)
    K hK.measurableSet (hkj.trans hj) (fun y hy => hdens y (hkj hy))
    (fun _ => by positivity) (ContinuousOn.integrableOn_compact hK (hcont.abs.pow 6))
  have hr : (∫ t in interior O, |a.z i t|^6 ∂μ) ≤ D * C * (a.E i)^3 := by
    rw [mul_assoc]
    exact (setIntegral_mono_set ((a.sixth i).integrableOn (s := O))
      (Eventually.of_forall fun _ => by positivity)
      (Eventually.of_forall fun _ h => interior_subset h)).trans
        (hraw.trans (mul_le_mul_of_nonneg_left (hlocal i) hD))
  simpa only [← pow_mul] using hr

/-- The global critical estimate is derived using the same total
energy on both the compact and the exterior portions. -/
theorem End.globalSix (p : a.End) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ i, (∫ t, |a.z i t|^6 ∂μ) ≤ C * (a.E i)^3 := by
  obtain ⟨U, C, hmeas, hcomp, hc, hfar⟩ := p.sixthBound
  obtain ⟨x, _⟩ := p.seed
  let z (i : X) (t : M) := |a.z i t|^3
  let E (i : X) := (a.E i)^3
  have hi (i) : Integrable (fun t => (z i t)^2) μ := by
    simpa only [z, ← pow_mul] using a.sixth i
  obtain ⟨D, hd, hnear⟩ := compactEnergyBound μ z E hi ⟨x, p.localSix x⟩
    (fun y => ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ => p.localSix y⟩) _ hcomp
  refine ⟨C+D, add_nonneg hc hd, fun i => ?_⟩
  rw [← integral_add_compl hmeas (a.sixth i), add_mul]
  exact add_le_add (hfar i) (by simpa only [z, E, ← pow_mul] using hnear i)


end DirichletFamily

section ManifoldCore

local notation "I₃" => 𝓘(ℝ, Chart3)
local instance sixCoreFact : Fact (1 ≤ (6 : ENNReal)) := ⟨by norm_num⟩

variable {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M]
    [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} {P : CovectorFrame M V}

/-- A single end chart with a uniform upper density bound, a uniform
covector comparison and compact truncations. Escape is required only on
compact sets, so the support radius may vary freely with the function. -/
structure EuclideanEnd (μ : Measure M) (P : CovectorFrame M V) where
  e : OpenPartialHomeomorph M Chart3
  R : ℝ
  positive : 0 < R
  covers : {y : Chart3 | R ≤ ‖y‖} ⊆ e.target
  smooth : ContMDiffOn I₃ I₃ 1 e.symm e.target
  core : ∀ r : ℝ, R < r → IsCompact (e.source ∩ e ⁻¹' {y : Chart3 | r < ‖y‖})ᶜ
  escape : ∀ K : Set M, IsCompact K → ∃ r : ℝ, ∀ y : Chart3, r ≤ ‖y‖ → e.symm y ∉ K
  σ : Chart3 → ℝ
  volumeChart : μ.restrict e.source = Measure.map e.symm
    ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y)))
  meas : Measurable σ
  sign : ∀ y, 0 ≤ σ y
  D : ℝ
  B : ℝ
  hD : 0 ≤ D
  hB : 0 ≤ B
  density : ∀ y, R < ‖y‖ → σ y ≤ D
  metric : ∀ y, R < ‖y‖ → ∀ l : TangentSpace I₃ (e.symm y) →L[ℝ] ℝ,
    ‖(show Chart3 →L[ℝ] ℝ from l.comp (mfderiv I₃ I₃ e.symm y))‖ ^ 2 ≤
      B * (σ y * ‖P (e.symm y) l‖ ^ 2)

private theorem functionSpec (p : ↥(gradientGraph μ P)) :
    ContMDiff I₃ 𝓘(ℝ) 1 (coreFunction p) ∧ HasCompactSupport (coreFunction p) ∧
    ((p.val.1 : M → V) =ᵐ[μ] frameGrad P (coreFunction p)) ∧
    ((p.val.2 : M → ℝ) =ᵐ[μ] coreFunction p) := by
  have hex : ∃ f : M → ℝ, ContMDiff I₃ 𝓘(ℝ) 1 f ∧ HasCompactSupport f ∧
      ((p.val.1 : M → V) =ᵐ[μ] frameGrad P f) ∧ ((p.val.2 : M → ℝ) =ᵐ[μ] f) := p.property
  exact hex.choose_spec

private theorem frameEnergyEq (i : CoreUnit μ P) :
    (fun t => ‖frameGrad P (coreFunction i.val) t‖^2) =ᵐ[μ]
       (fun t => ‖i.val.val.1 t‖ ^ 2) :=
  (functionSpec i.val).2.2.1.symm.mono fun _ h => congrArg (fun v : V => ‖v‖^2) h

private theorem frameSixthEq (i : CoreUnit μ P) :
    (fun t => |coreFunction i.val t|^6) =ᵐ[μ] (fun t => |i.val.val.2 t| ^ 6) :=
  (functionSpec i.val).2.2.2.symm.mono fun _ h => congrArg (fun v : ℝ => |v|^6) h

variable [IsManifold I₃ 1 M] [BorelSpace M] [IsFiniteMeasureOnCompacts μ]

omit [IsManifold I₃ 1 M] [ChartedSpace Chart3 M] in
private theorem integrableCompactSquare {u : M → ℝ}
    (hu : Continuous u) (hc : HasCompactSupport u) :
    Integrable (fun x => u x ^ 2) μ := by
  have h : Integrable (u * u) μ :=
    (hu.mul hu).integrable_of_hasCompactSupport (hc.mul_left (f := u))
  simpa only [Pi.mul_def, sq] using h

def VolumeAtlas.tests (g : VolumeAtlas μ P) : DirichletFamily μ (CoreUnit μ P) where
  z i := coreFunction i.val
  g i t := ‖frameGrad P (coreFunction i.val) t‖ ^ 2
  nonneg _ _ := sq_nonneg _
  energy i := (lpEnergy i.val.val.1).1.congr (frameEnergyEq i).symm
  mass i := integrableCompactSquare (μ := μ) (u := coreFunction i.val)
    (functionSpec i.val).1.continuous (functionSpec i.val).2.1
  sixth i := (lpSixth i.val.val.2).1.congr (frameSixthEq i).symm
  charts := g.chart

set_option maxHeartbeats 900000 in
set_option backward.isDefEq.respectTransparency false in
def EuclideanEnd.tests (r : EuclideanEnd μ P) (g : VolumeAtlas μ P) :
    g.tests.End := by
  have hinv (y : Chart3) (hy : r.R ≤ ‖y‖) : ContMDiffAt I₃ I₃ 1 r.e.symm y :=
    r.smooth.contMDiffAt (r.e.open_target.mem_nhds (r.covers hy))
  refine {
    e := r.e, σ := r.σ, volumeChart := r.volumeChart, meas := r.meas, sign := r.sign
    R := r.R, positive := r.positive, covers := fun y hy => r.covers ((show r.R < ‖y‖ from hy).le)
    core := r.core, D := r.D, B := r.B, hD := r.hD, hB := r.hB, density := r.density
    smooth := ?_, support := ?_, compare := ?_ }
  · intro i y hy
    exact contMDiffAt_iff_contDiffAt.mp (((functionSpec i.val).1 _).comp y (hinv y hy))
  · intro i
    obtain ⟨L, hL⟩ := r.escape _ (functionSpec i.val).2.1
    exact ⟨L, fun y hy => image_eq_zero_of_notMem_tsupport (hL y hy)⟩
  · intro i y hy
    have hc := (((functionSpec i.val).1 (r.e.symm y)).mdifferentiableAt
      (by simp)).hasMFDerivAt.comp y ((hinv y hy.le).mdifferentiableAt (by simp)).hasMFDerivAt
    change ‖fderiv ℝ (coreFunction i.val ∘ r.e.symm) y‖ ^ 2 ≤ _
    rw [hc.hasFDerivAt.fderiv]
    exact r.metric y hy (mfderiv I₃ 𝓘(ℝ) (coreFunction i.val) (r.e.symm y))

variable [T2Space M] [PreconnectedSpace M]

set_option maxHeartbeats 900000 in
/-- Derive the homogeneous critical Sobolev bound for every compact
gradient-graph pair, including pairs outside the open unit ball. -/
theorem geometricSobolev (g : VolumeAtlas μ P) (r : EuclideanEnd μ P) :
    ∃ C : ℝ, 0 < C ∧ ∀ p ∈ gradientGraph μ P, ‖p.2‖ ≤ C * ‖p.1‖ := by
  obtain ⟨A, hA, hest⟩ := (r.tests g).globalSix
  let C := A + 1
  have hC : 1 ≤ C := by unfold C; linarith
  have hCpos : 0 < C := zero_lt_one.trans_le hC
  have hu (i : CoreUnit μ P) : ‖i.val.val.2‖ ≤ C * ‖i.val.val.1‖ := by
    have hi := hest i
    change (∫ t, |coreFunction i.val t|^6 ∂μ) ≤
      A * (∫ t, ‖frameGrad P (coreFunction i.val) t‖^2 ∂μ)^3 at hi
    rw [integral_congr_ae (frameSixthEq i), integral_congr_ae (frameEnergyEq i),
      (lpSixth i.val.val.2).2, (lpEnergy i.val.val.1).2, ← pow_mul] at hi
    apply (pow_le_pow_iff_left₀ (norm_nonneg _) (mul_nonneg hCpos.le (norm_nonneg _))
      (by decide : (6 : ℕ) ≠ 0)).mp
    rw [mul_pow]
    have ha : A ≤ C ^ 6 := (le_add_of_nonneg_right (by norm_num : (0 : ℝ) ≤ 1)).trans
      (le_self_pow₀ hC (by decide))
    exact hi.trans (mul_le_mul_of_nonneg_right ha (by positivity))
  refine ⟨C, hCpos, fun p hp => ?_⟩
  let s := 1 / (‖p.1‖ + 1)
  have hs : 0 < s := by unfold s; positivity
  have hsmall : ‖s • p.1‖ < 1 := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hs]
    unfold s
    rw [div_mul_eq_mul_div, one_mul, div_lt_iff₀ (by positivity : 0 < ‖p.1‖ + 1)]
    linarith
  let i : CoreUnit μ P := ⟨⟨s • p, (gradientGraph μ P).smul_mem s hp⟩, hsmall⟩
  have h : ‖s • p.2‖ ≤ C * ‖s • p.1‖ := hu i
  rw [norm_smul, norm_smul, Real.norm_eq_abs, abs_of_pos hs, mul_left_comm C] at h
  exact (mul_le_mul_iff_right₀ hs).mp h

/-- A concrete CoreBound for the completion and the scalar inverse. -/
def EuclideanEnd.coreBound (r : EuclideanEnd μ P) (g : VolumeAtlas μ P) : CoreBound μ P :=
  let h := geometricSobolev g r
  ⟨h.choose, h.choose_spec.1.le, h.choose_spec.2⟩

end ManifoldCore


section EndConstruction

local notation "I₃" => 𝓘(ℝ, Chart3)

variable {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M]
    [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} {P : CovectorFrame M V}

theorem EuclideanEnd.sigmaCompact (r : EuclideanEnd μ P) : SigmaCompactSpace M := by
  let K (n : ℕ) := (r.e.source ∩ r.e ⁻¹' {y : Chart3 | r.R + n + 1 < ‖y‖})ᶜ
  refine ⟨K, fun n => r.core _ (by linarith [Nat.cast_nonneg (α := ℝ) n]), ?_⟩
  apply Set.eq_univ_iff_forall.mpr
  intro x
  obtain ⟨n, hn⟩ := exists_nat_gt ‖r.e x‖
  refine Set.mem_iUnion.mpr ⟨n, ?_⟩
  intro hx
  have hh : r.R + n + 1 < ‖r.e x‖ := hx.2
  linarith only [hh, hn, r.positive]

/-- The compact charts specify the volume density and the pointwise
comparison of coordinate derivatives with the frame norm. Neither a
global weight nor a Sobolev constant is part of this structure. -/
structure LocalGeometry (μ : Measure M) (P : CovectorFrame M V) where
  σ : M → Chart3 → ℝ
  volume : ∀ x, μ.restrict (chartAt Chart3 x).source =
    Measure.map (chartAt Chart3 x).symm
      ((MeasureTheory.volume.restrict (chartAt Chart3 x).target).withDensity
        (fun y => ENNReal.ofReal (σ x y)))
  meas : ∀ x, Measurable (σ x)
  sign : ∀ x y, 0 ≤ σ x y
  positiveDensity : ∀ x, ∀ y ∈ (chartAt Chart3 x).target, 0 < σ x y
  densityCont : ∀ x, ContinuousOn (σ x) (chartAt Chart3 x).target
  factor : M → Chart3 → ℝ
  factorCont : ∀ x, ContinuousOn (factor x) (chartAt Chart3 x).target
  metric : ∀ x, ∀ y ∈ (chartAt Chart3 x).target,
    ∀ l : TangentSpace I₃ ((chartAt Chart3 x).symm y) →L[ℝ] ℝ,
      ‖(show Chart3 →L[ℝ] ℝ from l.comp (mfderiv I₃ I₃ (chartAt Chart3 x).symm y))‖ ^ 2 ≤
        factor x y * (σ x y * ‖P ((chartAt Chart3 x).symm y) l‖ ^ 2)

variable [BorelSpace M] [T2Space M]

theorem LocalGeometry.finite (g : LocalGeometry μ P) : IsFiniteMeasureOnCompacts μ :=
  finiteChartVolume μ g.σ g.volume g.meas g.densityCont

def LocalGeometry.atlas (g : LocalGeometry μ P) (r : EuclideanEnd μ P) : VolumeAtlas μ P := by
  let _ := g.finite
  let _ := r.sigmaCompact
  let _ := ChartedSpace.locallyCompactSpace Chart3 M
  let hw := positiveWeight μ
  exact {
    w := hw.choose
    continuous := hw.choose_spec.1
    positive := hw.choose_spec.2.1
    weightInt := hw.choose_spec.2.2
    σ := g.σ
    volume := g.volume
    meas := g.meas
    sign := g.sign
    positiveDensity := g.positiveDensity
    densityCont := g.densityCont
    factor := g.factor
    factorCont := g.factorCont
    metric := g.metric }

variable [IsManifold I₃ 1 M] [PreconnectedSpace M]

/-- The energy-space construction can use this term without an
independently specified homogeneous Sobolev estimate. -/
def LocalGeometry.bound (g : LocalGeometry μ P) (r : EuclideanEnd μ P) : CoreBound μ P := by
  let _ := g.finite
  exact r.coreBound (g.atlas r)

set_option maxHeartbeats 1500000 in
set_option backward.isDefEq.respectTransparency false in
/-- On a connected one-ended manifold, the scalar bound and positive
weight follow from local chart comparisons and one controlled end. -/
theorem coupledOnEuclideanEnd [CompleteSpace V] (g : LocalGeometry μ P) (r : EuclideanEnd μ P)
    {B K : Trials (g.bound r) → ↥(energySpace μ P) →L[ℝ] ↥(energySpace μ P)} {ell : ℝ}
    {a : FrozenForms (g.bound r) B K ell}
    {f : Trials (g.bound r) → ↥(energySpace μ P)}
    {source : Trials (g.bound r) × ↥(energySpace μ P) → Lp ℝ 2 μ}
    (hell : 0 < ell) (p : ExteriorData a f source)
    (hc : ∀ z, Continuous (fun x => B x z + K x z))
    (hf : Continuous f) {R : ℝ} (hb : ∀ x, ‖f x‖ ≤ R) (hs : Continuous source)
    (W : M → ℝ → WithLp 2 (ℝ × V) → WithLp 2 (ℝ × V))
    {m L : ℝ} (hm : 0 < m) (hL : 0 < L)
    (hzero : ∀ t r, W t r 0 = 0)
    (hmono : ∀ t r u v, m * ‖u - v‖ ^ 2 ≤ inner ℝ (W t r u - W t r v) (u - v))
    (hlip : ∀ t r u v, ‖W t r u - W t r v‖ ≤ L * ‖u - v‖)
    (hcont : ∀ t v, Continuous (fun r => W t r v))
    (hmeas : ∀ (q : Lp ℝ 2 μ) (h : Heights (g.bound r)),
      AEStronglyMeasurable (fun t => W t (readScalar (g.atlas r) t (q t)) (heightJet (g.bound r) h t)) μ) :
    ∃ (q : Lp ℝ 2 μ) (z : ↥(energySpace μ P)) (h : Heights (g.bound r)),
      ((q : M → ℝ) =ᵐ[μ] fun t => Real.sqrt ((g.atlas r).w t) * (g.bound r).values z t) ∧
      (∀ y : ↥(energySpace μ P),
        (∫ t, inner ℝ (a.diffusion (q,h) t (z.val t) + (g.bound r).values z t • a.drift (q,h) t)
          (y.val t) + a.reaction (q,h) t * (g.bound r).values z t * (g.bound r).values y t ∂μ) =
        inner ℝ (f (q,h)) y) ∧
      (∀ k : Heights (g.bound r),
        (∫ t, inner ℝ (W t (1 + (g.bound r).values z t) (heightJet (g.bound r) h t)) (heightJet (g.bound r) k t) ∂μ) =
        ∫ t, source ((q,h),z) t * heightObservation (g.bound r).values k t ∂μ) ∧
      ‖z‖ ≤ ((ell + 1 + (a.fields.estimates hell).constant) / ell)^5 * R :=
  coupledOnCompletion (g.atlas r) hell p hc hf hb hs W hm hL hzero hmono hlip hcont hmeas


end EndConstruction


end
end Penrose.Sobolev

open Filter MeasureTheory Topology
open scoped ENNReal

namespace Penrose.Sobolev

/-- A uniformly bounded field of operators gives a strongly continuous family of
multiplication operators when each convergent sequence of parameters admits a
subsequence with almost-everywhere strong convergence of the fields. -/
theorem exists_continuous_Lp_multiplier
    {M X E F : Type} [MeasurableSpace M] {μ : Measure M} [MetricSpace X]
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (A : X → M → E →L[ℝ] F) {L : ℝ} (hL : 0 ≤ L)
    (hMeas : ∀ (x : X) (u : Lp E 2 μ), AEStronglyMeasurable (fun t => A x t (u t)) μ)
    (hBound : ∀ x, ∀ᵐ t ∂μ, ‖A x t‖ ≤ L)
    (hSubseq : ∀ {s : ℕ → X} {x : X}, Tendsto s atTop (𝓝 x) →
      ∃ φ : ℕ → ℕ, StrictMono φ ∧
        ∀ᵐ t ∂μ, ∀ v : E, Tendsto (fun i => A (s (φ i)) t v) atTop (𝓝 (A x t v))) :
    ∃ D : X → (Lp E 2 μ →L[ℝ] Lp F 2 μ),
      (∀ x u, ∀ᵐ t ∂μ, D x u t = A x t (u t)) ∧
      (∀ u, Continuous (fun x => D x u)) ∧ ∀ x, ‖D x‖ ≤ L := by
  have bound (x : X) (u : Lp E 2 μ) :
      ∀ᵐ t ∂μ, ‖A x t (u t)‖ ≤ L * ‖u t‖ := by
    filter_upwards [hBound x] with t ht
    exact ((A x t).le_opNorm (u t)).trans (mul_le_mul_of_nonneg_right ht (norm_nonneg _))
  have mem (x : X) (u : Lp E 2 μ) : MemLp (fun t => A x t (u t)) 2 μ :=
    (Lp.memLp u).of_le_mul (hMeas x u) (bound x u)
  let T (x : X) (u : Lp E 2 μ) := (mem x u).toLp (fun t => A x t (u t))
  have rep (x : X) (u : Lp E 2 μ) :
      ∀ᵐ t ∂μ, T x u t = A x t (u t) := (mem x u).coeFn_toLp
  let lin (x : X) : Lp E 2 μ →ₗ[ℝ] Lp F 2 μ :=
    { toFun := T x
      map_add' := by
        intro u v
        apply Lp.ext
        filter_upwards [rep x (u + v), Lp.coeFn_add u v, Lp.coeFn_add (T x u) (T x v),
          rep x u, rep x v] with t huv hsum hsum' hu hv
        simpa only [Pi.add_apply, hu, hv, huv, hsum, map_add] using hsum'.symm
      map_smul' := by
        intro c u
        apply Lp.ext
        filter_upwards [rep x (c • u), Lp.coeFn_smul c u, Lp.coeFn_smul c (T x u),
          rep x u] with t hcu hsm hsm' hu
        simpa only [Pi.smul_apply, RingHom.id_apply, hu, hcu, hsm, map_smul] using hsm'.symm }
  have linBound (x : X) (u : Lp E 2 μ) : ‖lin x u‖ ≤ L * ‖u‖ := by
    apply Lp.norm_le_mul_norm_of_ae_le_mul
    filter_upwards [rep x u, bound x u] with t h h'
    change ‖T x u t‖ ≤ _
    rwa [h]
  let D (x : X) := (lin x).mkContinuous L (linBound x)
  have Drep (x : X) (u : Lp E 2 μ) :
      (fun t => D x u t) =ᵐ[μ] (fun t => A x t (u t)) := rep x u
  refine ⟨D, Drep, ?_, fun x => (lin x).mkContinuous_norm_le hL (linBound x)⟩
  intro u
  apply continuous_iff_continuousAt.mpr
  intro x
  apply Filter.tendsto_of_subseq_tendsto
  intro s hs
  obtain ⟨φ, _, hφ⟩ := hSubseq hs
  refine ⟨φ, ?_⟩
  obtain ⟨w, z, hw, hz, hconv⟩ := dominatedLp (μ := μ) (p := 2) (by norm_num)
    (fun i t => A (s (φ i)) t (u t)) (fun t => A x t (u t)) (fun t => L * ‖u t‖)
    ((Lp.memLp u).norm.const_mul L) (fun i => hMeas (s (φ i)) u)
    (fun i => bound (s (φ i)) u) (hφ.mono fun t ht => ht (u t))
  have hw' : w = fun i => D (s (φ i)) u :=
    funext fun i => Lp.ext ((hw i).trans (Drep (s (φ i)) u).symm)
  have hz' : z = D x u := Lp.ext (hz.trans (Drep x u).symm)
  rwa [hw', hz'] at hconv

end Penrose.Sobolev

open Filter MeasureTheory
open scoped Topology ENNReal

namespace Penrose.Sobolev

private theorem pairedLpSubsequence {M E F : Type} [MeasurableSpace M]
    [NormedAddCommGroup E] [NormedAddCommGroup F] {μ : Measure M}
    {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)] (hp : p ≠ ∞) (hq : q ≠ ∞)
    {a : ℕ → Lp E p μ} {b : ℕ → Lp F q μ} {u : Lp E p μ} {v : Lp F q μ}
    (ha : Tendsto a atTop (𝓝 u)) (hb : Tendsto b atTop (𝓝 v)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ᵐ t ∂μ,
      Tendsto (fun i => a (φ i) t) atTop (𝓝 (u t)) ∧
      Tendsto (fun i => b (φ i) t) atTop (𝓝 (v t)) := by
  obtain ⟨α, hα, hA⟩ := lpSubsequence hp ha
  obtain ⟨β, hβ, hB⟩ := lpSubsequence hq (hb.comp hα.tendsto_atTop)
  refine ⟨α ∘ β, hα.comp hβ, ?_⟩
  filter_upwards [hA, hB] with t htA htB
  exact ⟨htA.comp hβ.tendsto_atTop, htB⟩

variable {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M] [MeasurableSpace M]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V] {μ : Measure M} {P : CovectorFrame M V}

theorem trialReadSubsequence {d : CoreBound μ P} (geom : VolumeAtlas μ P)
    (s : ℕ → Trials d) (x : Trials d) (h : Tendsto s atTop (𝓝 x)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ᵐ t ∂μ,
      Tendsto (fun i => (readScalar geom t ((s (φ i)).1 t),
        (heightScalar d.values (s (φ i)).2).val t)) atTop
        (𝓝 (readScalar geom t (x.1 t), (heightScalar d.values x.2).val t)) := by
  have ha : Tendsto (fun i => (s i).1) atTop (𝓝 x.1) := continuous_fst.continuousAt.tendsto.comp h
  have hb : Tendsto (fun i => (heightScalar d.values (s i).2).val) atTop
      (𝓝 (heightScalar d.values x.2).val) :=
    continuous_subtype_val.continuousAt.tendsto.comp ((heightScalar d.values).continuous.continuousAt.tendsto.comp
      (continuous_snd.continuousAt.tendsto.comp h))
  obtain ⟨φ, hφ, hpair⟩ := pairedLpSubsequence (by norm_num) (by norm_num) ha hb
  refine ⟨φ, hφ, ?_⟩
  filter_upwards [hpair] with t ht
  exact ((ht.1.div_const _).const_add 1).prodMk_nhds ht.2

theorem trialEnergyReadSubsequence {d : CoreBound μ P}
    (s : ℕ → Trials d × ↥(energySpace μ P)) (x : Trials d × ↥(energySpace μ P))
    (h : Tendsto s atTop (𝓝 x)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ᵐ t ∂μ,
      Tendsto (fun i => (1 + d.values (s (φ i)).2 t,
        (heightScalar d.values (s (φ i)).1.2).val t)) atTop
        (𝓝 (1 + d.values x.2 t, (heightScalar d.values x.1.2).val t)) := by
  let : Fact (1 ≤ (6 : ℝ≥0∞)) := ⟨by norm_num⟩
  have ha : Tendsto (fun i => d.values (s i).2) atTop (𝓝 (d.values x.2)) :=
    d.values.continuous.continuousAt.tendsto.comp (continuous_snd.continuousAt.tendsto.comp h)
  have hb : Tendsto (fun i => (heightScalar d.values (s i).1.2).val) atTop
      (𝓝 (heightScalar d.values x.1.2).val) :=
    continuous_subtype_val.continuousAt.tendsto.comp ((heightScalar d.values).continuous.continuousAt.tendsto.comp
      (continuous_snd.continuousAt.tendsto.comp (continuous_fst.continuousAt.tendsto.comp h)))
  obtain ⟨φ, hφ, hpair⟩ := pairedLpSubsequence (by norm_num) (by norm_num) ha hb
  refine ⟨φ, hφ, ?_⟩
  filter_upwards [hpair] with t ht
  exact (ht.1.const_add 1).prodMk_nhds ht.2

end Penrose.Sobolev

open Filter MeasureTheory
open scoped Topology

namespace Penrose.Sobolev

/-- A dominated family with pointwise convergent subsequences has a continuous
`L²` representative, uniformly bounded by the norm of its majorant. -/
theorem exists_continuous_Lp_data {X M F : Type} [MetricSpace X] [MeasurableSpace M]
    [NormedAddCommGroup F] {μ : Measure M}
    (A : X → M → F) (B : M → ℝ) (hB : MemLp B 2 μ)
    (hmeas : ∀ x, AEStronglyMeasurable (A x) μ)
    (hbound : ∀ x, ∀ᵐ t ∂μ, ‖A x t‖ ≤ B t)
    (hsub : ∀ {s : ℕ → X} {x : X}, Tendsto s atTop (𝓝 x) →
      ∃ φ : ℕ → ℕ, StrictMono φ ∧
        ∀ᵐ t ∂μ, Tendsto (fun i => A (s (φ i)) t) atTop (𝓝 (A x t))) :
    ∃ D : X → Lp F 2 μ, (∀ x, ∀ᵐ t ∂μ, D x t = A x t) ∧
      Continuous D ∧ ∀ x, ‖D x‖ ≤ ‖hB.toLp B‖ := by
  have hmem (x : X) : MemLp (A x) 2 μ := hB.mono' (hmeas x) (hbound x)
  let D (x : X) : Lp F 2 μ := (hmem x).toLp (A x)
  have hrep (x : X) : D x =ᵐ[μ] A x := (hmem x).coeFn_toLp
  refine ⟨D, hrep, continuous_iff_seqContinuous.mpr ?_, ?_⟩
  · intro s x hs
    apply tendsto_of_subseq_tendsto
    intro k hk
    obtain ⟨φ, _, hae⟩ := hsub (hs.comp hk)
    obtain ⟨u, w, hu, hw, hlim⟩ := dominatedLp (p := 2) (by norm_num)
      (fun i => A (s (k (φ i)))) (A x) B hB (fun i => hmeas _)
      (fun i => hbound _) hae
    have hseq : u = fun i => D (s (k (φ i))) :=
      funext fun i => Lp.ext ((hu i).trans (hrep _).symm)
    have hlast : w = D x := Lp.ext (hw.trans (hrep x).symm)
    exact ⟨φ, hseq ▸ hlast ▸ hlim⟩
  · intro x
    apply Lp.norm_le_norm_of_ae_le
    filter_upwards [hrep x, hB.coeFn_toLp, hbound x] with t ht hBt hAt
    rw [ht, hBt, Real.norm_eq_abs]
    exact hAt.trans (le_abs_self _)

end Penrose.Sobolev

open Filter MeasureTheory
open scoped Topology

namespace Penrose.Sobolev

section Continuity

variable {X E F : Type*} [TopologicalSpace X]
  [SeminormedAddCommGroup E] [NormedSpace ℝ E]
  [SeminormedAddCommGroup F] [NormedSpace ℝ F]

/-- Uniform operator bounds and continuity on each fixed vector suffice when the vector varies. -/
theorem continuous_apply_stronglyContinuous_bounded
    (A : X → E →L[ℝ] F) (hc : ∀ w, Continuous fun x => A x w)
    {L : ℝ} (hL : ∀ x, ‖A x‖ ≤ L) (z : X → E) (hz : Continuous z) :
    Continuous fun x => A x (z x) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  have hdiff : Tendsto (fun y => L * ‖z y - z x‖) (𝓝 x) (𝓝 0) := by
    have h : Continuous fun y => L * ‖z y - z x‖ :=
      continuous_const.mul (hz.sub continuous_const).norm
    simpa using (h.continuousAt (x := x)).tendsto
  have hrem : Tendsto (fun y => A y (z y - z x)) (𝓝 x) (𝓝 0) := by
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    refine squeeze_zero (fun _ => norm_nonneg _) (fun y => ?_) hdiff
    exact ((A y).le_opNorm _).trans (mul_le_mul_of_nonneg_right (hL y) (norm_nonneg _))
  simpa [ContinuousAt, map_sub] using hrem.add ((hc (z x)).continuousAt (x := x)).tendsto

theorem affineSource_continuous_and_norm_le
    (A : X → E →L[ℝ] F) (hc : ∀ w, Continuous fun x => A x w)
    {L : ℝ} (hL : ∀ x, ‖A x‖ ≤ L)
    (f : X → F) (hf : Continuous f) {B : ℝ} (hb : ∀ x, ‖f x‖ ≤ B)
    (z : X → E) (hz : Continuous z) :
    (Continuous fun x => f x - A x (z x)) ∧
      ∀ x, ‖f x - A x (z x)‖ ≤ B + L * ‖z x‖ := by
  refine ⟨hf.sub (continuous_apply_stronglyContinuous_bounded A hc hL z hz), fun x => ?_⟩
  exact (norm_sub_le _ _).trans (add_le_add (hb x)
    (((A x).le_opNorm _).trans (mul_le_mul_of_nonneg_right (hL x) (norm_nonneg _))))

end Continuity

section Tail

variable {ι α E : Type*} [MeasurableSpace α] {μ : Measure α} {p : ENNReal}
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The representative of an operator-field product is in Lp once it is strongly measurable
almost everywhere and the field is essentially bounded. -/
theorem memLp_bounded_field_apply (A : α → E →L[ℝ] ℝ) (z : Lp E p μ)
    (hm : AEStronglyMeasurable (fun t => A t (z t)) μ)
    {L : ℝ} (hL : ∀ᵐ t ∂μ, ‖A t‖ ≤ L) : MemLp (fun t => A t (z t)) p μ := by
  apply (Lp.memLp z).of_le_mul hm
  filter_upwards [hL] with t ht
  exact ((A t).le_opNorm _).trans (mul_le_mul_of_nonneg_right ht (norm_nonneg _))

/-- On each tail where the forcing vanishes, the squared affine source is controlled by
the squared vector. The hypothesis on the product allows arbitrary representatives in Lp. -/
theorem affineSource_sq_le_on_tails
    (U : ι → Set α) (f Az : Lp ℝ p μ) (A : α → E →L[ℝ] ℝ) (z : α → E)
    (hAz : ∀ᵐ t ∂μ, Az t = A t (z t))
    {L : ℝ} (hL : ∀ᵐ t ∂μ, ‖A t‖ ≤ L)
    (hf : ∀ j, ∀ᵐ t ∂μ.restrict (U j), f t = 0) :
    ∀ j, ∀ᵐ t ∂μ.restrict (U j), ((f - Az) t) ^ 2 ≤ L ^ 2 * ‖z t‖ ^ 2 := by
  intro j
  filter_upwards [hf j, ae_restrict_of_ae hL, ae_restrict_of_ae hAz,
    ae_restrict_of_ae (Lp.coeFn_sub f Az)] with t ht hLt hAzt hsub
  change (f - Az) t = f t - Az t at hsub
  rw [hsub, ht, zero_sub, neg_sq, hAzt, ← sq_abs, ← Real.norm_eq_abs, ← mul_pow]
  exact pow_le_pow_left₀ (norm_nonneg _)
    (((A t).le_opNorm _).trans (mul_le_mul_of_nonneg_right hLt (norm_nonneg _))) 2

end Tail

end Penrose.Sobolev

open Filter MeasureTheory Topology

namespace Penrose.Sobolev

/-- An L² envelope gives a uniform vanishing bound on the pairing with a test function
supported on a decreasing sequence of sets with almost everywhere empty intersection. -/
theorem tailPairingError {M : Type} [MeasurableSpace M] {μ : Measure M}
    (U : ℕ → Set M) (hm : ∀ j, MeasurableSet (U j)) (hn : Antitone U)
    (he : ∀ᵐ t ∂μ, ∃ j, t ∉ U j) (B : M → ℝ) (hB : MemLp B 2 μ) :
    ∃ err : ℕ → ℝ, (∀ j, 0 ≤ err j) ∧ Tendsto err atTop (𝓝 0) ∧
      ∀ (f y : Lp ℝ 2 μ) (j : ℕ), (∀ᵐ t ∂μ, |f t| ≤ B t) →
        (∀ᵐ t ∂μ, t ∉ U j → y t = 0) → inner ℝ f y ≤ err j * ‖y‖ := by
  classical
  let b (j : ℕ) := (U j).indicator B
  have hb (j : ℕ) : ∀ᵐ t ∂μ, ‖b j t‖ ≤ ‖B t‖ := by
    apply ae_of_all
    intro t
    by_cases ht : t ∈ U j <;> simp [b, ht]
  have hlim : ∀ᵐ t ∂μ, Tendsto (fun j => b j t) atTop (𝓝 (0 : ℝ)) := by
    filter_upwards [he] with t ht
    obtain ⟨j, hj⟩ := ht
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop j] with k hk
    exact ((U k).indicator_of_notMem (fun h => hj (hn hk h)) B).symm
  obtain ⟨u, w, hu, hw, hconv⟩ := dominatedLp (by norm_num : (2 : ENNReal) ≠ ⊤)
    b (fun _ => 0) (fun t => ‖B t‖) hB.norm
    (fun j => hB.aestronglyMeasurable.indicator (hm j)) hb hlim
  have hw0 : w = 0 := Lp.ext (hw.trans (Lp.coeFn_zero ℝ 2 μ).symm)
  subst w
  refine ⟨fun j => ‖u j‖, fun j => norm_nonneg _, by simpa using hconv.norm, ?_⟩
  intro f y j hf hy
  let m := MemLp.indicator (hm j) (Lp.memLp f)
  let v := m.toLp ((U j).indicator f)
  have hv : ⇑v =ᵐ[μ] (U j).indicator f := m.coeFn_toLp
  have hpair : inner ℝ f y = inner ℝ v y := by
    rw [L2.inner_def, L2.inner_def]
    apply integral_congr_ae
    filter_upwards [hv, hy] with t ht hyt
    by_cases hs : t ∈ U j
    · simp [ht, hs]
    · simp [hyt hs]
  have hnorm : ‖v‖ ≤ ‖u j‖ := by
    apply Lp.norm_le_norm_of_ae_le
    filter_upwards [hv, hu j, hf] with t hvt hut hft
    rw [hvt, hut]
    by_cases hs : t ∈ U j
    · simpa only [b, Set.indicator_of_mem hs, Real.norm_eq_abs] using
        hft.trans (le_abs_self (B t))
    · simp [b, hs]
  rw [hpair]
  exact (real_inner_le_norm v y).trans (mul_le_mul_of_nonneg_right hnorm (norm_nonneg y))

end Penrose.Sobolev
namespace Penrose.Sobolev

open MeasureTheory Filter Function Set Penrose.Rellich
open scoped Topology ENNReal Manifold ContDiff

noncomputable section
local notation "I₃" => 𝓘(ℝ, Chart3)

variable {M V : Type} 
  [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  {μ : Measure M} 
local instance sixFieldFact : Fact (1 ≤ (6 : ENNReal)) := ⟨by norm_num⟩

/-- Local scalar fields used in the frozen problem. Bounds are in
the physical measure. The factor a converts an L⁶ value to L². -/
structure ScalarSymbols (μ : Measure M) (V X : Type) [NormedAddCommGroup V]
    [InnerProductSpace ℝ V] (ell : ℝ) where
  a : M → ℝ
  apos : ∀ t, 0 < a t
  ameas : Measurable a
  aint : Integrable (fun t => (a t ^ 2) ^ (3/2 : ℝ)) μ
  A : X → M → V →L[ℝ] V
  b : X → M → V
  c : X → M → ℝ
  F : X → M → ℝ
  L : ℝ
  Lpos : 0 ≤ L
  low : ℝ
  lowPos : 0 < low
  elliptic : ∀ x, ∀ᵐ t ∂μ, ∀ v : V, ell * ‖v‖ ^ 2 ≤ inner ℝ (A x t v) v
  driftBound : ∀ x, ∀ᵐ t ∂μ, ‖b x t‖ ≤ L
  support : ∀ x, ∀ᵐ t ∂μ, ‖b x t‖ = 0 ∨ low ≤ c x t
  sign : ∀ x, ∀ᵐ t ∂μ, 0 ≤ c x t
  Abound : ∀ x, ∀ᵐ t ∂μ, ‖A x t‖ ≤ L
  bbound : ∀ x, ∀ᵐ t ∂μ, ‖b x t‖ ≤ L * a t
  cbound : ∀ x, ∀ᵐ t ∂μ, |c x t| ≤ L * a t ^ 2
  dom : M → ℝ
  domLp : MemLp dom 2 μ
  bdom : ∀ x, ∀ᵐ t ∂μ, ‖b x t‖ ≤ dom t
  cdom : ∀ x, ∀ᵐ t ∂μ, |c x t| ≤ dom t ^ 2
  cscaled : ∀ x, ∀ᵐ t ∂μ, |c x t| ≤ dom t * a t
  fdom : ∀ x, ∀ᵐ t ∂μ, |F x t - c x t| ≤ dom t * a t
  measA : ∀ x (u : Lp V 2 μ), AEStronglyMeasurable (fun t => A x t (u t)) μ
  measb : ∀ x, AEStronglyMeasurable (b x) μ
  measc : ∀ x, AEStronglyMeasurable (c x) μ
  measf : ∀ x, AEStronglyMeasurable (F x) μ

variable {X : Type} {ell : ℝ}

namespace ScalarSymbols

variable (s : ScalarSymbols μ V X ell)

def normCost (t : M) := s.dom t ^ 2 + s.dom t ^ 2 / (2 * ell)

theorem costControl (hell : 0 < ell) (x : X) :
    Integrable (fun t => s.c x t + ‖s.b x t‖ ^ 2 / (2 * ell)) μ ∧
    (∫ t, s.c x t + ‖s.b x t‖ ^ 2 / (2 * ell) ∂μ) ≤ ∫ t, s.normCost t ∂μ := by
  have h := s.domLp.integrable_sq
  have hi : Integrable s.normCost μ := h.add (h.div_const _)
  have hb : ∀ᵐ t ∂μ, ‖s.c x t + ‖s.b x t‖ ^ 2 / (2 * ell)‖ ≤ s.normCost t := by
    filter_upwards [s.cdom x, s.bdom x] with t hc hd
    refine (norm_add_le _ _).trans (add_le_add (by simpa only [Real.norm_eq_abs] using hc) ?_)
    rw [Real.norm_of_nonneg (by positivity)]
    exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) hd 2) (by positivity)
  have hm : AEStronglyMeasurable (fun t => s.c x t + ‖s.b x t‖ ^ 2 / (2 * ell)) μ := by
    simp only [sq, div_eq_mul_inv]
    exact (s.measc x).add (((s.measb x).norm.mul (s.measb x).norm).mul aestronglyMeasurable_const)
  have hint := hi.mono' hm hb
  exact ⟨hint, integral_mono_ae hint hi (hb.mono fun _ ht => (le_abs_self _).trans ht)⟩

theorem massControl (e : Lp ℝ 6 μ →L[ℝ] Lp ℝ 2 μ)
    (he : ∀ z, ∀ᵐ t ∂μ, e z t = s.a t * z t) (x : X) (z : Lp ℝ 6 μ) :
    Integrable (fun t => s.c x t * |z t|) μ := by
  have hi := (s.domLp.integrable_mul (Lp.memLp (e z))).norm
  refine hi.mono' ((s.measc x).mul (Lp.stronglyMeasurable z).aestronglyMeasurable.norm) ?_
  filter_upwards [s.cscaled x, he z] with t hc ht
  simp only [Pi.mul_apply, Real.norm_eq_abs, abs_mul, abs_abs, ht, abs_of_pos (s.apos t)]
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right
    (hc.trans (mul_le_mul_of_nonneg_right (le_abs_self _) (s.apos t).le)) (abs_nonneg _)

/-- Pointwise convergence after one common extraction. -/
def Stable [MetricSpace X] : Prop :=
  ∀ {z : ℕ → X} {x : X}, Tendsto z atTop (𝓝 x) →
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ᵐ t ∂μ,
    (∀ v, Tendsto (fun i => s.A (z (φ i)) t v) atTop (𝓝 (s.A x t v))) ∧
    Tendsto (fun i => s.b (z (φ i)) t) atTop (𝓝 (s.b x t)) ∧
    Tendsto (fun i => s.c (z (φ i)) t) atTop (𝓝 (s.c x t)) ∧
    Tendsto (fun i => s.F (z (φ i)) t) atTop (𝓝 (s.F x t))

variable [MetricSpace X]

structure Lift (s : ScalarSymbols μ V X ell) where
  e : Lp ℝ 6 μ →L[ℝ] Lp ℝ 2 μ
  eVal : ∀ z, ∀ᵐ t ∂μ, e z t = s.a t * z t
  A : X → Lp V 2 μ →L[ℝ] Lp V 2 μ
  AVal : ∀ x z, ∀ᵐ t ∂μ, A x z t = s.A x t (z t)
  ACont : ∀ z, Continuous fun x => A x z
  b : X → Lp ℝ 2 μ →L[ℝ] Lp V 2 μ
  bVal : ∀ x z, ∀ᵐ t ∂μ, b x z t = (z t / s.a t) • s.b x t
  bCont : ∀ z, Continuous fun x => b x z
  c : X → Lp ℝ 2 μ →L[ℝ] Lp ℝ 2 μ
  cVal : ∀ x z, ∀ᵐ t ∂μ, c x z t = z t * (s.c x t / s.a t ^ 2)
  cCont : ∀ z, Continuous fun x => c x z
  g : X → Lp ℝ 2 μ
  gVal : ∀ x, ∀ᵐ t ∂μ, g x t = (s.F x t - s.c x t) / s.a t
  gCont : Continuous g
  gBound : ∀ x, ‖g x‖ ≤ ‖s.domLp.toLp s.dom‖
  b₀ : X → Lp V 2 μ
  b₀Val : ∀ x, ∀ᵐ t ∂μ, b₀ x t = s.b x t
  b₀Cont : Continuous b₀
  b₀Bound : ∀ x, ‖b₀ x‖ ≤ ‖s.domLp.toLp s.dom‖

set_option maxHeartbeats 1500000 in
theorem lift (hs : s.Stable) : Nonempty (Lift s) := by
  obtain ⟨e, he, _⟩ := weightedEmbedding μ (fun t => s.a t ^ 2)
    (s.ameas.pow_const 2) (fun _ => sq_nonneg _) s.aint
  have he' (z) : ∀ᵐ t ∂μ, e z t = s.a t * z t := by
    filter_upwards [he z] with t ht
    exact ht.trans (by rw [Real.sqrt_sq (s.apos t).le])
  obtain ⟨A, hA, hcA, _⟩ := exists_continuous_Lp_multiplier s.A s.Lpos s.measA s.Abound
    (by
      intro z x h
      obtain ⟨φ, hφ, hlim⟩ := hs h
      exact ⟨φ, hφ, hlim.mono fun _ ht => ht.1⟩)
  obtain ⟨b₀, hb₀, hcb₀, hnb₀⟩ := exists_continuous_Lp_data s.b s.dom s.domLp s.measb s.bdom
    (by
      intro z x h
      obtain ⟨φ, hφ, hlim⟩ := hs h
      exact ⟨φ, hφ, hlim.mono fun _ ht => ht.2.1⟩)
  let g₀ := fun x t => (s.F x t - s.c x t) / s.a t
  have hm (x) : AEStronglyMeasurable (g₀ x) μ := by
    simp only [g₀, div_eq_mul_inv]
    exact ((s.measf x).sub (s.measc x)).mul s.ameas.inv.aestronglyMeasurable
  have hb (x) : ∀ᵐ t ∂μ, ‖g₀ x t‖ ≤ s.dom t := by
    filter_upwards [s.fdom x] with t ht
    simp only [g₀, Real.norm_eq_abs, abs_div, abs_of_pos (s.apos t)]
    exact (div_le_iff₀ (s.apos t)).mpr ht
  obtain ⟨g, hg, hcg, hng⟩ := exists_continuous_Lp_data g₀ s.dom s.domLp hm hb
    (by
      intro z x h
      obtain ⟨φ, hφ, hlim⟩ := hs h
      exact ⟨φ, hφ, hlim.mono fun t ht => (ht.2.2.2.sub ht.2.2.1).div_const (s.a t)⟩)
  let B := fun x t => (ContinuousLinearMap.id ℝ ℝ).smulRight ((s.a t)⁻¹ • s.b x t)
  have Bact (x t u) : B x t u = (u / s.a t) • s.b x t := by
    simp only [B, ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.id_apply,
      smul_smul, div_eq_mul_inv]
  have Bm (x) (z : Lp ℝ 2 μ) : AEStronglyMeasurable (fun t => B x t (z t)) μ := by
    simp only [Bact, div_eq_mul_inv]
    exact ((Lp.stronglyMeasurable z).aestronglyMeasurable.mul
      s.ameas.inv.aestronglyMeasurable).smul (s.measb x)
  have Bbd (x) : ∀ᵐ t ∂μ, ‖B x t‖ ≤ s.L := by
    filter_upwards [s.bbound x] with t ht
    apply ContinuousLinearMap.opNorm_le_bound _ s.Lpos
    intro u
    rw [Bact, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs, abs_div, abs_of_pos (s.apos t)]
    refine (mul_le_mul_of_nonneg_left ht (div_nonneg (abs_nonneg _) (s.apos t).le)).trans_eq ?_
    field_simp [(s.apos t).ne']
  obtain ⟨b, hb', hcb, _⟩ := exists_continuous_Lp_multiplier B s.Lpos Bm Bbd
    (by
      intro z x h
      obtain ⟨φ, hφ, hlim⟩ := hs h
      refine ⟨φ, hφ, hlim.mono fun t ht u => ?_⟩
      simp only [Bact]
      exact tendsto_const_nhds.smul ht.2.1)
  let C := fun x t => (ContinuousLinearMap.id ℝ ℝ).smulRight (s.c x t / s.a t ^ 2)
  have Cact (x t u) : C x t u = u * (s.c x t / s.a t ^ 2) := rfl
  have Cm (x) (z : Lp ℝ 2 μ) : AEStronglyMeasurable (fun t => C x t (z t)) μ := by
    simp only [Cact, div_eq_mul_inv]
    exact (Lp.stronglyMeasurable z).aestronglyMeasurable.mul
      ((s.measc x).mul (s.ameas.pow_const 2).inv.aestronglyMeasurable)
  have Cbd (x) : ∀ᵐ t ∂μ, ‖C x t‖ ≤ s.L := by
    filter_upwards [s.cbound x] with t ht
    apply ContinuousLinearMap.opNorm_le_bound _ s.Lpos
    intro u
    simp only [Cact, Real.norm_eq_abs, abs_mul, abs_div, abs_of_nonneg (sq_nonneg (s.a t))]
    rw [mul_comm]
    exact mul_le_mul_of_nonneg_right ((div_le_iff₀ (pow_pos (s.apos t) 2)).mpr ht) (abs_nonneg _)
  obtain ⟨c, hc, hcc, _⟩ := exists_continuous_Lp_multiplier C s.Lpos Cm Cbd
    (by
      intro z x h
      obtain ⟨φ, hφ, hlim⟩ := hs h
      refine ⟨φ, hφ, hlim.mono fun t ht u => ?_⟩
      exact tendsto_const_nhds.mul (ht.2.2.1.div_const (s.a t ^ 2)))
  exact ⟨e, he', A, hA, hcA, b, fun x z => (hb' x z).mono (fun t ht => ht.trans (Bact _ _ _)),
    hcb, c, hc, hcc, g, hg, hcg, hng, b₀, hb₀, hcb₀, hnb₀⟩

namespace Lift

variable {s : ScalarSymbols μ V X ell} [TopologicalSpace M] [ChartedSpace Chart3 M]
  {P : CovectorFrame M V} [CompleteSpace V]
  (l : Lift s) (d : CoreBound μ P)

abbrev G (μ : Measure M) (P : CovectorFrame M V) :=
  (energySpace μ P).subtypeL

def E := l.e.comp d.values

def principalOp (x : X) : ↥(energySpace μ P) →L[ℝ] ↥(energySpace μ P) :=
  (G μ P).adjoint.comp ((l.A x).comp (G μ P)) +
  (l.E d).adjoint.comp ((l.c x).comp (l.E d))

def driftOp (x : X) : ↥(energySpace μ P) →L[ℝ] ↥(energySpace μ P) :=
  (G μ P).adjoint.comp ((l.b x).comp (l.E d))

def load (x : X) : ↥(energySpace μ P) :=
  (l.E d).adjoint (l.g x) - (G μ P).adjoint (l.b₀ x)

theorem continuousForms (z : ↥(energySpace μ P)) :
    Continuous fun x => l.principalOp d x z + l.driftOp d x z :=
  (((G μ P).adjoint.continuous.comp (l.ACont z.val)).add
    ((l.E d).adjoint.continuous.comp (l.cCont (l.E d z)))).add
    ((G μ P).adjoint.continuous.comp (l.bCont (l.E d z)))

theorem continuousLoad : Continuous (l.load d) :=
  ((l.E d).adjoint.continuous.comp l.gCont).sub ((G μ P).adjoint.continuous.comp l.b₀Cont)

theorem boundLoad (x) : ‖l.load d x‖ ≤
    (‖(l.E d).adjoint‖ + ‖(G μ P).adjoint‖) * ‖s.domLp.toLp s.dom‖ := by
  rw [load, add_mul]
  exact (norm_sub_le _ _).trans (add_le_add
    (((l.E d).adjoint.le_opNorm _).trans (mul_le_mul_of_nonneg_left (l.gBound x) (norm_nonneg _)))
    (((G μ P).adjoint.le_opNorm _).trans (mul_le_mul_of_nonneg_left (l.b₀Bound x) (norm_nonneg _))))

theorem loadPair (x) (y : ↥(energySpace μ P)) :
    inner ℝ (l.load d x) y = ∫ t, (s.F x t - s.c x t) * d.values y t -
      inner ℝ (s.b x t) (y.val t) ∂μ := by
  rw [load, inner_sub_left, ContinuousLinearMap.adjoint_inner_left,
    ContinuousLinearMap.adjoint_inner_left, L2.inner_def, L2.inner_def,
    ← integral_sub (L2.integrable_inner (𝕜 := ℝ) _ _) (L2.integrable_inner (𝕜 := ℝ) _ _)]
  apply integral_congr_ae
  filter_upwards [l.gVal x, l.eVal (d.values y), l.b₀Val x] with t ht he hb
  change inner ℝ (l.g x t) (l.e (d.values y) t) - inner ℝ (l.b₀ x t) (y.val t) = _
  rw [Real.inner_apply, ht, he, hb, ← mul_assoc, div_mul_cancel₀ _ (s.apos t).ne']

omit [CompleteSpace V] in
private theorem principalAe (x) (z y : ↥(energySpace μ P)) :
    ∀ᵐ t ∂μ, inner ℝ (l.A x z.val t) (y.val t) + inner ℝ (l.c x (l.E d z) t) (l.E d y t) =
      inner ℝ (s.A x t (z.val t)) (y.val t) + s.c x t * d.values z t * d.values y t := by
  filter_upwards [l.AVal x z.val, l.cVal x (l.E d z), l.eVal (d.values z),
    l.eVal (d.values y)] with t ha hc hz hy
  rw [ha, hc, Real.inner_apply]
  simp only [E, ContinuousLinearMap.comp_apply, hz, hy]
  congr 1
  field_simp [(s.apos t).ne']

omit [CompleteSpace V] in
private theorem driftAe (x) (z y : ↥(energySpace μ P)) :
    ∀ᵐ t ∂μ, inner ℝ (l.b x (l.E d z) t) (y.val t) =
      inner ℝ (d.values z t • s.b x t) (y.val t) := by
  filter_upwards [l.bVal x (l.E d z), l.eVal (d.values z)] with t hb hz
  rw [hb]
  simp only [E, ContinuousLinearMap.comp_apply, hz, mul_div_cancel_left₀ _ (s.apos t).ne']

set_option backward.isDefEq.respectTransparency false in
def forms (hell : 0 < ell) : FrozenForms d (l.principalOp d) (l.driftOp d) ell where
  diffusion := s.A
  drift := s.b
  reaction := s.c
  upper := s.L
  lower := s.low
  costBound := ∫ t, s.normCost t ∂μ
  upperNonneg := s.Lpos
  lowerPos := s.lowPos
  costNonneg := integral_nonneg fun t => by unfold normCost; positivity
  elliptic := s.elliptic
  nonneg := s.sign
  driftBound := s.driftBound
  support := s.support
  measurable := s.measb
  mass x z := s.massControl l.e l.eVal x (d.values z)
  costInt x := (s.costControl hell x).1
  cost x := (s.costControl hell x).2
  principalInt x z y :=
    ((L2.integrable_inner (𝕜 := ℝ) (l.A x z.val) y.val).add
      (L2.integrable_inner (𝕜 := ℝ) (l.c x (l.E d z)) (l.E d y))).congr (l.principalAe d x z y)
  principal x z y := by
    simp only [principalOp, add_apply, ContinuousLinearMap.comp_apply,
      inner_add_left, ContinuousLinearMap.adjoint_inner_left, L2.inner_def]
    rw [← integral_add (L2.integrable_inner (𝕜 := ℝ) _ _) (L2.integrable_inner (𝕜 := ℝ) _ _)]
    exact integral_congr_ae (l.principalAe d x z y)
  driftInt x z y :=
    (L2.integrable_inner (𝕜 := ℝ) (l.b x (l.E d z)) y.val).congr (l.driftAe d x z y)
  lowerOrder x z y := by
    simp only [driftOp, ContinuousLinearMap.comp_apply, ContinuousLinearMap.adjoint_inner_left,
      L2.inner_def]
    exact integral_congr_ae (l.driftAe d x z y)

end Lift
namespace Lift
variable {s : ScalarSymbols μ V X ell} [TopologicalSpace M] [ChartedSpace Chart3 M]
  {P : CovectorFrame M V} [CompleteSpace V]
  (l : Lift s) (d : CoreBound μ P)

theorem endLoad (U : ℕ → Set M) (hm : ∀ j, MeasurableSet (U j))
    (hn : Antitone U) (he : ∀ᵐ t ∂μ, ∃ j, t ∉ U j)
    (hs : ∀ x, ∀ᵐ t ∂μ, t ∈ U 0 → s.b x t = 0) :
    ∃ err : ℕ → ℝ, (∀ j, 0 ≤ err j) ∧ Tendsto err atTop (𝓝 0) ∧
      ∀ x j (y : ↥(energySpace μ P)),
        (∀ᵐ t ∂μ, t ∉ U j → d.values y t = 0 ∧ y.val t = 0) →
        inner ℝ (l.load d x) y ≤ err j * ‖d.values y‖ := by
  obtain ⟨b, hb, ht, hp⟩ := tailPairingError U hm hn he s.dom s.domLp
  refine ⟨fun j => b j * ‖l.e‖, fun j => mul_nonneg (hb j) (norm_nonneg _),
    by simpa using ht.mul_const ‖l.e‖, ?_⟩
  intro x j y hy
  have hz : inner ℝ (l.b₀ x) y.val = 0 := by
    rw [L2.inner_def]
    apply integral_eq_zero_of_ae
    filter_upwards [l.b₀Val x, hs x, hy] with t ha h₁ h₂
    change inner ℝ (l.b₀ x t) (y.val t) = 0
    by_cases h : t ∈ U j
    · rw [ha, h₁ (hn (Nat.zero_le j) h), inner_zero_left]
    · rw [(h₂ h).2, inner_zero_right]
  rw [load, inner_sub_left, ContinuousLinearMap.adjoint_inner_left,
    ContinuousLinearMap.adjoint_inner_left]
  change inner ℝ (l.g x) (l.e (d.values y)) - inner ℝ (l.b₀ x) y.val ≤ _
  rw [hz, sub_zero, mul_assoc]
  refine (hp _ _ j ?_ ?_).trans (mul_le_mul_of_nonneg_left (l.e.le_opNorm _) (hb j))
  · filter_upwards [l.gVal x, s.fdom x] with t ht hf
    rw [ht, abs_div, abs_of_pos (s.apos t)]
    exact (div_le_iff₀ (s.apos t)).mpr hf
  · filter_upwards [l.eVal (d.values y), hy] with t ht hv
    intro h
    rw [ht, (hv h).1, mul_zero]

end Lift
end ScalarSymbols

variable [TopologicalSpace M] [ChartedSpace Chart3 M] {P : CovectorFrame M V}

/-- A smooth sequence of exterior cutoffs. No equation or operator
properties enter these geometric hypotheses. -/
structure EndCutoffs (μ : Measure M) (P : CovectorFrame M V) where
  U : ℕ → Set M
  measurable : ∀ j, MeasurableSet (U j)
  nested : Antitone U
  compact : ∀ j, IsCompact (U j)ᶜ
  exhaust : ∀ᵐ t ∂μ, ∃ j, t ∉ U j
  radius : ℕ → ℝ
  radPos : ∀ j, 0 < radius j
  volumeFactor : ℝ
  volNonneg : 0 ≤ volumeFactor
  finite : ∀ j, μ (U j \ U (j+1)) < ⊤
  volumeGrowth : ∀ j, μ.real (U j \ U (j+1)) ≤ volumeFactor * radius j ^ 3
  θ : ℕ → M → ℝ
  smooth : ∀ j, ContMDiff I₃ 𝓘(ℝ) 1 (θ j)
  boundedCutoff : ∀ j, MemLp (θ j) ⊤ μ
  cutoffRange : ∀ j t, |θ j t| ≤ 1
  off : ∀ j t, t ∉ U j → θ j t = 0
  one : ∀ j t, t ∈ U (j+1) → θ j t = 1
  slope : ℝ
  derivative : ∀ j, MemLp (frameGrad P (θ j)) 3 μ
  dθMeas : ∀ j, Measurable (fun t => ‖frameGrad P (θ j) t‖)
  decay : ∀ j t, t ∈ U j \ U (j+1) → ‖frameGrad P (θ j) t‖ ≤ slope / radius j
  support : ∀ j t, t ∉ U j \ U (j+1) → frameGrad P (θ j) t = 0

variable {d : CoreBound μ P}

/-- The height load consists of a trace term supported in the compact
core minus a bounded row applied to the new scalar gradient. -/
structure GraphSymbols (d : CoreBound μ P) (u : EndCutoffs μ P) where
  trace : Trials d × ↥(energySpace μ P) → M → ℝ
  row : Trials d × ↥(energySpace μ P) → M → V →L[ℝ] ℝ
  dom : M → ℝ
  domLp : MemLp dom 2 μ
  L : ℝ
  nonneg : 0 ≤ L
  traceBound : ∀ x, ∀ᵐ t ∂μ, ‖trace x t‖ ≤ dom t
  traceMeas : ∀ x, AEStronglyMeasurable (trace x) μ
  traceEnd : ∀ x, ∀ᵐ t ∂μ, t ∈ u.U 0 → trace x t = 0
  rowBound : ∀ x, ∀ᵐ t ∂μ, ‖row x t‖ ≤ L
  rowMeas : ∀ x (v : Lp V 2 μ), AEStronglyMeasurable (fun t => row x t (v t)) μ

namespace GraphSymbols
variable {u : EndCutoffs μ P} (a : GraphSymbols d u)

def Stable : Prop :=
  ∀ {z : ℕ → Trials d × ↥(energySpace μ P)} {x}, Tendsto z atTop (𝓝 x) →
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ᵐ t ∂μ,
    Tendsto (fun i => a.trace (z (φ i)) t) atTop (𝓝 (a.trace x t)) ∧
    ∀ v, Tendsto (fun i => a.row (z (φ i)) t v) atTop (𝓝 (a.row x t v))

def C := ‖a.domLp.toLp a.dom‖ + a.L

theorem source (ha : a.Stable) :
    ∃ f : Trials d × ↥(energySpace μ P) → Lp ℝ 2 μ, Continuous f ∧
    (∀ x z, ‖f (x, z)‖ ≤ a.C * (1 + ‖z‖)) ∧
    (∀ x (z : ↥(energySpace μ P)), ∀ᵐ t ∂μ, f (x, z) t =
      a.trace (x,z) t - a.row (x,z) t (z.val t)) ∧
    (∀ x (z : ↥(energySpace μ P)) j, ∀ᵐ t ∂(μ.restrict (u.U j)),
      (f (x,z) t)^2 ≤ a.L^2 * ‖z.val t‖^2) := by
  obtain ⟨b, hval, hc, hn⟩ := exists_continuous_Lp_data a.trace a.dom a.domLp
    a.traceMeas a.traceBound (by
      intro z x h
      obtain ⟨φ, hφ, he⟩ := ha h
      exact ⟨φ, hφ, he.mono fun _ ht => ht.1⟩)
  obtain ⟨A, hA, hAc, hAn⟩ := exists_continuous_Lp_multiplier a.row a.nonneg
    a.rowMeas a.rowBound (by
      intro z x h
      obtain ⟨φ, hφ, he⟩ := ha h
      exact ⟨φ, hφ, he.mono fun _ ht => ht.2⟩)
  obtain ⟨hcont, hbound⟩ := affineSource_continuous_and_norm_le A hAc hAn b hc hn
    (fun x => x.2.val) (continuous_subtype_val.comp continuous_snd)
  refine ⟨_, hcont, fun x z => (hbound (x,z)).trans ?_, ?_, ?_⟩
  · change ‖a.domLp.toLp a.dom‖ + a.L * ‖z‖ ≤ _
    unfold C
    nlinarith only [a.nonneg, mul_nonneg (norm_nonneg (a.domLp.toLp a.dom)) (norm_nonneg z)]
  · intro x z
    filter_upwards [Lp.coeFn_sub (b (x,z)) (A (x,z) z.val), hval (x,z), hA (x,z) z.val]
      with t ht hf hg
    exact ht.trans (congrArg₂ (· - ·) hf hg)
  · intro x z j
    apply affineSource_sq_le_on_tails u.U _ _ (a.row (x,z)) z.val
      (hA (x,z) z.val) (a.rowBound (x,z)) _ j
    intro i
    filter_upwards [ae_restrict_of_ae (hval (x,z)), ae_restrict_of_ae (a.traceEnd (x,z)),
      ae_restrict_mem (u.measurable i)] with t ht he hu
    exact ht.trans (he (u.nested (Nat.zero_le i) hu))

end GraphSymbols
/-- Continuity of a pointwise coefficient in the two local arguments.
The parameter space may itself be an infinite-dimensional space. -/
def LocalEvaluation {D F : Type} [TopologicalSpace F] (read : D → M → ℝ × V)
    (f : D → M → F) : Prop :=
  ∀ t, ∃ g : ℝ × V → F, Continuous g ∧ ∀ x, f x t = g (read x t)

def oldFields (d : CoreBound μ P) (geom : VolumeAtlas μ P)
    (x : Trials d) (t : M) : ℝ × V :=
  (readScalar geom t (x.1 t), (heightScalar d.values x.2).val t)

def updatedFields (d : CoreBound μ P) (x : Trials d × ↥(energySpace μ P)) (t : M) : ℝ × V :=
  (1 + d.values x.2 t, (heightScalar d.values x.1.2).val t)

omit [TopologicalSpace M] [ChartedSpace Chart3 M] [MeasurableSpace M] [InnerProductSpace ℝ V] in
private theorem localEvaluationLimit {D F : Type} [TopologicalSpace F]
    {read : D → M → ℝ × V} {f : D → M → F} (h : LocalEvaluation read f)
    {t : M} {z : ℕ → D} {x : D}
    (hz : Tendsto (fun n => read (z n) t) atTop (𝓝 (read x t))) :
    Tendsto (fun n => f (z n) t) atTop (𝓝 (f x t)) := by
  obtain ⟨g, hc, hg⟩ := h t
  simp only [hg]
  exact (hc.tendsto _).comp hz

theorem ScalarSymbols.stableOfLocal (geom : VolumeAtlas μ P)
    (s : ScalarSymbols μ V (Trials d) ell)
    (hA : ∀ v, LocalEvaluation (oldFields d geom) (fun x t => s.A x t v))
    (hb : LocalEvaluation (oldFields d geom) s.b)
    (hc : LocalEvaluation (oldFields d geom) s.c)
    (hf : LocalEvaluation (oldFields d geom) s.F) : s.Stable := by
  intro z x hz
  obtain ⟨φ, hφ, h⟩ := trialReadSubsequence geom z x hz
  refine ⟨φ, hφ, ?_⟩
  filter_upwards [h] with t ht
  have hu : Tendsto (fun i => oldFields d geom (z (φ i)) t) atTop
      (𝓝 (oldFields d geom x t)) := ht
  exact ⟨fun v => localEvaluationLimit (hA v) (z := z ∘ φ) hu,
    localEvaluationLimit hb (z := z ∘ φ) hu, localEvaluationLimit hc (z := z ∘ φ) hu,
    localEvaluationLimit hf (z := z ∘ φ) hu⟩

theorem GraphSymbols.stableOfLocal {u : EndCutoffs μ P} (a : GraphSymbols d u)
    (hT : LocalEvaluation (updatedFields d) a.trace)
    (hD : ∀ v, LocalEvaluation (updatedFields d) (fun x t => a.row x t v)) : a.Stable := by
  intro z x hz
  obtain ⟨φ, hφ, h⟩ := trialEnergyReadSubsequence z x hz
  refine ⟨φ, hφ, ?_⟩
  filter_upwards [h] with t ht
  have hu : Tendsto (fun i => updatedFields d (z (φ i)) t) atTop
      (𝓝 (updatedFields d x t)) := ht
  exact ⟨localEvaluationLimit hT (z := z ∘ φ) hu,
    fun v => localEvaluationLimit (hD v) (z := z ∘ φ) hu⟩

set_option maxHeartbeats 2000000 in
set_option backward.isDefEq.respectTransparency false in
/-- The coupled weak solution from pointwise symbols. The Hilbert
operators, strong continuity, exterior load errors, and source bounds
are constructed inside the proof. No assumption on compactness of
the solution map, or auxiliary inverse, enters the statement. -/
theorem coupledFromSymbols [CompleteSpace V] [T2Space M] [BorelSpace M] [IsManifold I₃ 1 M]
    (geom : VolumeAtlas μ P) (u : EndCutoffs μ P)
    (s : ScalarSymbols μ V (Trials d) ell) (a : GraphSymbols d u) (hell : 0 < ell)
    (hA : ∀ v, LocalEvaluation (oldFields d geom) (fun x t => s.A x t v))
    (hb : LocalEvaluation (oldFields d geom) s.b)
    (hc : LocalEvaluation (oldFields d geom) s.c)
    (hf : LocalEvaluation (oldFields d geom) s.F)
    (hT : LocalEvaluation (updatedFields d) a.trace)
    (hD : ∀ v, LocalEvaluation (updatedFields d) (fun x t => a.row x t v))
    (hend : ∀ x, ∀ᵐ t ∂μ, t ∈ u.U 0 → s.c x t = 0 ∧ s.b x t = 0)
    (W : M → ℝ → WithLp 2 (ℝ × V) → WithLp 2 (ℝ × V))
    {m L : ℝ} (hm : 0 < m) (hL : 0 < L)
    (hzero : ∀ t r, W t r 0 = 0)
    (hmono : ∀ t r u v, m * ‖u - v‖ ^ 2 ≤ inner ℝ (W t r u - W t r v) (u - v))
    (hlip : ∀ t r u v, ‖W t r u - W t r v‖ ≤ L * ‖u - v‖)
    (hcont : ∀ t v, Continuous (fun r => W t r v))
    (hmeas : ∀ (q : Lp ℝ 2 μ) (h : Heights d),
      AEStronglyMeasurable (fun t => W t (readScalar geom t (q t)) (heightJet d h t)) μ) :
    ∃ (q : Lp ℝ 2 μ) (z : ↥(energySpace μ P)) (h : Heights d),
      ((q : M → ℝ) =ᵐ[μ] fun t => Real.sqrt (geom.w t) * d.values z t) ∧
      (∀ y : ↥(energySpace μ P),
        (∫ t, inner ℝ (s.A (q,h) t (z.val t) + d.values z t • s.b (q,h) t)
          (y.val t) + s.c (q,h) t * d.values z t * d.values y t ∂μ) =
        ∫ t, (s.F (q,h) t - s.c (q,h) t) * d.values y t -
          inner ℝ (s.b (q,h) t) (y.val t) ∂μ) ∧
      (∀ k : Heights d,
        (∫ t, inner ℝ (W t (1 + d.values z t) (heightJet d h t)) (heightJet d k t) ∂μ) =
        ∫ t, (a.trace ((q,h),z) t - a.row ((q,h),z) t (z.val t)) *
          heightObservation d.values k t ∂μ) := by
  obtain ⟨l⟩ := s.lift (s.stableOfLocal geom hA hb hc hf)
  obtain ⟨source, hs, hsn, hsp, hst⟩ := a.source (a.stableOfLocal hT hD)
  obtain ⟨err, he, he₀, hep⟩ := l.endLoad d u.U u.measurable u.nested u.exhaust
    (fun x => (hend x).mono fun _ ht h => (ht h).2)
  let p : ExteriorData (l.forms d hell) (l.load d) source := {
    bound := a.C
    boundNonneg := add_nonneg (norm_nonneg _) a.nonneg
    bounded := hsn
    U := u.U
    measurable := u.measurable
    nested := u.nested
    compact := u.compact
    exhaust := u.exhaust
    radius := u.radius
    radPos := u.radPos
    volumeFactor := u.volumeFactor
    volNonneg := u.volNonneg
    finite := u.finite
    volumeGrowth := u.volumeGrowth
    θ := u.θ
    smooth := u.smooth
    boundedCutoff := u.boundedCutoff
    cutoffRange := u.cutoffRange
    off := u.off
    one := u.one
    slope := u.slope
    derivative := u.derivative
    dθMeas := u.dθMeas
    decay := u.decay
    support := u.support
    Λ := s.L
    upper := s.Abound
    error := err
    errorNonneg := he
    vanishes := he₀
    coreSupport := hend
    exteriorLoad := hep
    weight := a.L ^ 2
    weightNonneg := sq_nonneg _
    tail := hst }
  obtain ⟨q, z, h, hq, hz, hh, _⟩ := coupledOnCompletion geom hell p
    (l.continuousForms d) (l.continuousLoad d) (l.boundLoad d) hs W hm hL
    hzero hmono hlip hcont hmeas
  refine ⟨q, z, h, hq, fun y => (hz y).trans (l.loadPair d (q,h) y), ?_⟩
  intro k
  rw [hh k]
  apply integral_congr_ae
  filter_upwards [hsp (q,h) z] with t ht
  rw [ht]

def scalarResidual (d : CoreBound μ P) (s : ScalarSymbols μ V (Trials d) ell)
    (x : Trials d) (z y : ↥(energySpace μ P)) (t : M) : ℝ :=
  inner ℝ (s.A x t (z.val t) + (1 + d.values z t) • s.b x t) (y.val t) +
    (s.c x t * (1 + d.values z t) - s.F x t) * d.values y t

set_option maxHeartbeats 1000000 in
set_option backward.isDefEq.respectTransparency false in
theorem ScalarSymbols.Lift.residual [CompleteSpace V]
    {s : ScalarSymbols μ V (Trials d) ell} (l : s.Lift) (hell : 0 < ell)
    (x : Trials d) (z y : ↥(energySpace μ P)) (h :
      (∫ t, inner ℝ (s.A x t (z.val t) + d.values z t • s.b x t)
          (y.val t) + s.c x t * d.values z t * d.values y t ∂μ) =
        ∫ t, (s.F x t - s.c x t) * d.values y t - inner ℝ (s.b x t) (y.val t) ∂μ) :
    Integrable (scalarResidual d s x z y) μ ∧ (∫ t, scalarResidual d s x z y t ∂μ) = 0 := by
  have i₁ : Integrable (fun t => inner ℝ (s.A x t (z.val t) + d.values z t • s.b x t)
      (y.val t) + s.c x t * d.values z t * d.values y t) μ := by
    refine (((l.forms d hell).principalInt x z y).add
      ((l.forms d hell).driftInt x z y)).congr ?_
    filter_upwards with t
    change (inner ℝ (s.A x t (z.val t)) (y.val t) + s.c x t * d.values z t * d.values y t) +
      inner ℝ (d.values z t • s.b x t) (y.val t) = _
    rw [inner_add_left]
    ring
  have i₂ : Integrable (fun t => (s.F x t - s.c x t) * d.values y t -
      inner ℝ (s.b x t) (y.val t)) μ := by
    refine ((L2.integrable_inner (𝕜 := ℝ) (l.g x) (l.e (d.values y))).sub
      (L2.integrable_inner (𝕜 := ℝ) (l.b₀ x) y.val)).congr ?_
    filter_upwards [l.gVal x, l.eVal (d.values y), l.b₀Val x] with t ht he hb
    simp only [Pi.sub_apply, Real.inner_apply, ht, he, hb, ← mul_assoc,
      div_mul_cancel₀ _ (s.apos t).ne']
  have eq : scalarResidual d s x z y = (fun t => inner ℝ
      (s.A x t (z.val t) + d.values z t • s.b x t) (y.val t) +
      s.c x t * d.values z t * d.values y t) -
      (fun t => (s.F x t - s.c x t) * d.values y t - inner ℝ (s.b x t) (y.val t)) := by
    funext t
    simp only [scalarResidual, Pi.sub_apply, add_smul, one_smul, inner_add_left]
    ring
  rw [eq]
  refine ⟨i₁.sub i₂, ?_⟩
  simp only [Pi.sub_apply]
  rw [integral_sub i₁ i₂, h, sub_self]

set_option maxHeartbeats 1500000 in
/-- At the geometric end the weak scalar equation has its original
unit shift and its integral is well defined for every energy test. -/
theorem coupledFromEndSymbols [CompleteSpace V] [T2Space M] [BorelSpace M] [IsManifold I₃ 1 M]
    [PreconnectedSpace M] (geom₀ : LocalGeometry μ P) (r₀ : EuclideanEnd μ P) (u : EndCutoffs μ P)
    (s : ScalarSymbols μ V (Trials (geom₀.bound r₀)) ell) (a : GraphSymbols (geom₀.bound r₀) u) (hell : 0 < ell)
    (hA : ∀ v, LocalEvaluation (oldFields (geom₀.bound r₀) (geom₀.atlas r₀)) (fun x t => s.A x t v))
    (hb : LocalEvaluation (oldFields (geom₀.bound r₀) (geom₀.atlas r₀)) s.b)
    (hc : LocalEvaluation (oldFields (geom₀.bound r₀) (geom₀.atlas r₀)) s.c)
    (hf : LocalEvaluation (oldFields (geom₀.bound r₀) (geom₀.atlas r₀)) s.F)
    (hT : LocalEvaluation (updatedFields (geom₀.bound r₀)) a.trace)
    (hD : ∀ v, LocalEvaluation (updatedFields (geom₀.bound r₀)) (fun x t => a.row x t v))
    (hend : ∀ x, ∀ᵐ t ∂μ, t ∈ u.U 0 → s.c x t = 0 ∧ s.b x t = 0)
    (W : M → ℝ → WithLp 2 (ℝ × V) → WithLp 2 (ℝ × V))
    {m L : ℝ} (hm : 0 < m) (hL : 0 < L)
    (hzero : ∀ t r, W t r 0 = 0)
    (hmono : ∀ t r u v, m * ‖u - v‖ ^ 2 ≤ inner ℝ (W t r u - W t r v) (u - v))
    (hlip : ∀ t r u v, ‖W t r u - W t r v‖ ≤ L * ‖u - v‖)
    (hcont : ∀ t v, Continuous (fun r => W t r v))
    (hmeas : ∀ (q : Lp ℝ 2 μ) (h : Heights (geom₀.bound r₀)),
      AEStronglyMeasurable (fun t => W t (readScalar (geom₀.atlas r₀) t (q t)) (heightJet (geom₀.bound r₀) h t)) μ) :
    ∃ (q : Lp ℝ 2 μ) (z : ↥(energySpace μ P)) (h : Heights (geom₀.bound r₀)),
      ((q : M → ℝ) =ᵐ[μ] fun t => Real.sqrt ((geom₀.atlas r₀).w t) * (geom₀.bound r₀).values z t) ∧
      (∀ y : ↥(energySpace μ P), Integrable (scalarResidual (geom₀.bound r₀) s (q,h) z y) μ ∧
         (∫ t, scalarResidual (geom₀.bound r₀) s (q,h) z y t ∂μ) = 0) ∧
      (∀ k : Heights (geom₀.bound r₀),
        (∫ t, inner ℝ (W t (1 + (geom₀.bound r₀).values z t) (heightJet (geom₀.bound r₀) h t)) (heightJet (geom₀.bound r₀) k t) ∂μ) =
        ∫ t, (a.trace ((q,h),z) t - a.row ((q,h),z) t (z.val t)) *
          heightObservation (geom₀.bound r₀).values k t ∂μ) := by
  obtain ⟨q,z,h,hq,hz,hh⟩ := coupledFromSymbols (geom₀.atlas r₀) u s a hell
    hA hb hc hf hT hD hend W hm hL hzero hmono hlip hcont hmeas
  obtain ⟨l⟩ := s.lift (s.stableOfLocal (geom₀.atlas r₀) hA hb hc hf)
  exact ⟨q,z,h,hq,fun y => l.residual hell (q,h) z y (hz y),hh⟩


end
end Penrose.Sobolev

namespace Penrose.Sobolev

open MeasureTheory Filter Function Set Penrose.Rellich
open scoped Topology ENNReal Manifold ContDiff

noncomputable section

/-- A continuous radial derivative on the capped slope range,
continued at positive slope outside it. Only nonnegative radii matter. -/
structure RadialProfile where
  D : ℝ → ℝ → ℝ
  cont : Continuous (uncurry D)
  m : ℝ
  L : ℝ
  positive : 0 < m
  lowerOne : m ≤ 1
  upperOne : 1 ≤ L
  range : ∀ y r, 0 ≤ r → m ≤ D y r ∧ D y r ≤ L

namespace RadialProfile
variable (p : RadialProfile)

/-- Use the average derivative instead of a singular quotient at zero. -/
def avg (y r : ℝ) : ℝ := ∫ t in (0 : ℝ)..1, p.D y (r * t)

theorem continuous_avg : Continuous (uncurry p.avg) := by
  refine intervalIntegral.continuous_parametric_intervalIntegral_of_continuous
    (f := fun x : ℝ × ℝ => fun t : ℝ => p.D x.1 (x.2 * t)) ?_ continuous_const
  exact p.cont.comp (continuous_fst.fst.prodMk (continuous_fst.snd.mul continuous_snd))

theorem avg_eq (y r : ℝ) : p.avg y r * r = ∫ t in (0 : ℝ)..r, p.D y t := by
  simpa only [smul_eq_mul, mul_zero, mul_one, avg, mul_comm r (∫ t in (0 : ℝ)..1,
      p.D y (r * t))] using
    (intervalIntegral.smul_integral_comp_mul_left (a := 0) (b := 1) (p.D y) r)

theorem avg_range (y : ℝ) {r : ℝ} (hr : 0 ≤ r) : p.m ≤ p.avg y r ∧ p.avg y r ≤ p.L := by
  have h : Continuous (fun t => p.D y (r * t)) :=
    p.cont.comp (continuous_const.prodMk (continuous_const.mul continuous_id))
  have hp := h.intervalIntegrable (μ := volume) 0 1
  constructor
  · simpa only [avg, intervalIntegral.integral_const, sub_zero, one_smul] using
      (intervalIntegral.integral_mono_on zero_le_one intervalIntegrable_const hp
        (fun t ht => (p.range y _ (mul_nonneg hr ht.1)).1))
  · simpa only [avg, intervalIntegral.integral_const, sub_zero, one_smul] using
      (intervalIntegral.integral_mono_on zero_le_one hp intervalIntegrable_const
        (fun t ht => (p.range y _ (mul_nonneg hr ht.1)).2))

theorem increment (y : ℝ) {r s : ℝ} (hr : 0 ≤ r) (hrs : r ≤ s) :
    p.m * (s-r) ≤ p.avg y s * s - p.avg y r * r ∧
    p.avg y s * s - p.avg y r * r ≤ p.L * (s-r) := by
  have h : Continuous (p.D y) := p.cont.comp (continuous_const.prodMk continuous_id)
  have h₁ := h.intervalIntegrable (μ := volume) 0 r
  have h₂ := h.intervalIntegrable (μ := volume) r s
  rw [p.avg_eq, p.avg_eq, ← intervalIntegral.integral_add_adjacent_intervals h₁ h₂,
    add_sub_cancel_left, mul_comm p.m, mul_comm p.L]
  constructor
  · simpa only [intervalIntegral.integral_const, smul_eq_mul] using
      (intervalIntegral.integral_mono_on hrs intervalIntegrable_const h₂
        (fun t ht => (p.range y _ (hr.trans ht.1)).1))
  · simpa only [intervalIntegral.integral_const, smul_eq_mul] using
      (intervalIntegral.integral_mono_on hrs h₂ intervalIntegrable_const
        (fun t ht => (p.range y _ (hr.trans ht.1)).2))

theorem scalarBounds (y : ℝ) {r s : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s) :
    p.m * (s-r)^2 ≤ (p.avg y s * s - p.avg y r * r) * (s-r) ∧
    (p.avg y s * s - p.avg y r * r)^2 ≤ p.L^2 * (s-r)^2 := by
  have aux {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) :
      p.m * (b-a)^2 ≤ (p.avg y b * b - p.avg y a * a) * (b-a) ∧
      (p.avg y b * b - p.avg y a * a)^2 ≤ p.L^2 * (b-a)^2 := by
    have h := p.increment y ha hab
    rw [← mul_pow, sq (b-a), ← mul_assoc]
    exact ⟨mul_le_mul_of_nonneg_right h.1 (sub_nonneg.mpr hab),
      pow_le_pow_left₀ ((mul_nonneg p.positive.le (sub_nonneg.mpr hab)).trans h.1) h.2 2⟩
  rcases le_total r s with h|h
  · exact aux hr h
  · obtain ⟨h₁,h₂⟩ := aux hs h
    constructor
    · linarith only [h₁]
    · linarith only [h₂]

variable {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

def flux (y : ℝ) (v : V) := p.avg y ‖v‖ • v

theorem fluxBounds (y : ℝ) (u v : V) :
    p.m * ‖u-v‖^2 ≤ inner ℝ (p.flux y u - p.flux y v) (u-v) ∧
    ‖p.flux y u - p.flux y v‖^2 ≤ p.L^2 * ‖u-v‖^2 := by
  have h := p.scalarBounds y (norm_nonneg v) (norm_nonneg u)
  obtain ⟨hua, hub⟩ := p.avg_range y (norm_nonneg u)
  obtain ⟨hva, hvb⟩ := p.avg_range y (norm_nonneg v)
  have hu := p.positive.le.trans hua
  have hv := p.positive.le.trans hva
  have hg := sub_nonneg.mpr ((le_abs_self _).trans (abs_real_inner_le_norm u v))
  constructor
  · simp only [flux, inner_sub_left, inner_sub_right, real_inner_smul_left,
      real_inner_self_eq_norm_sq, norm_sub_sq_real, real_inner_comm u v]
    linarith only [h.1, mul_nonneg (sub_nonneg.mpr hua) hg, mul_nonneg (sub_nonneg.mpr hva) hg]
  · have hprod : p.avg y ‖u‖ * p.avg y ‖v‖ ≤ p.L ^ 2 :=
      (mul_le_mul hub hvb hv (hu.trans hub)).trans_eq (sq p.L).symm
    simp only [flux, norm_sub_sq_real, real_inner_smul_left, real_inner_smul_right,
      norm_smul, Real.norm_eq_abs, abs_of_nonneg hu, abs_of_nonneg hv]
    linarith only [h.2, mul_nonneg (sub_nonneg.mpr hprod) hg]

def jet (y : ℝ) (v : WithLp 2 (ℝ × V)) : WithLp 2 (ℝ × V) :=
  jetPair v.fst (p.flux y v.snd)

theorem jetZero (y : ℝ) : p.jet y (0 : WithLp 2 (ℝ × V)) = 0 := by
  change jetPair 0 (p.avg y ‖(0 : V)‖ • (0 : V)) = 0
  rw [smul_zero]
  rfl

theorem jetBounds (y : ℝ) (u v : WithLp 2 (ℝ × V)) :
    p.m * ‖u - v‖^2 ≤ inner ℝ (p.jet y u - p.jet y v) (u - v) ∧
    ‖p.jet y u - p.jet y v‖ ≤ p.L * ‖u-v‖ := by
  obtain ⟨hm, hL⟩ := p.fluxBounds y u.snd v.snd
  have hp := zero_le_one.trans p.upperOne
  have hn : ‖u-v‖^2 = (u.fst-v.fst)^2 + ‖u.snd-v.snd‖^2 :=
    jetPair_sq _ _
  unfold jet
  rw [← jetPair_sub, hn]
  constructor
  · rw [WithLp.prod_inner_apply]
    change _ ≤ inner ℝ (u.fst-v.fst) (u.fst-v.fst) +
      inner ℝ (p.flux y u.snd - p.flux y v.snd) (u.snd-v.snd)
    rw [Real.inner_apply, mul_add]
    apply add_le_add _ hm
    simpa only [one_mul, sq] using
      (mul_le_mul_of_nonneg_right p.lowerOne (sq_nonneg (u.fst-v.fst)))
  · apply (sq_le_sq₀ (norm_nonneg _) (mul_nonneg hp (norm_nonneg _))).mp
    rw [jetPair_sq, mul_pow, hn, mul_add]
    exact add_le_add (le_mul_of_one_le_left (sq_nonneg _)
      (one_le_pow₀ p.upperOne)) hL

theorem continuous_jet : Continuous (uncurry (p.jet (V := V))) := by
  have h₁ := (WithLp.continuous_fst 2 ℝ V).comp (continuous_snd (X := ℝ))
  have h₂ := (WithLp.continuous_snd 2 ℝ V).comp (continuous_snd (X := ℝ))
  have h₃ := p.continuous_avg.comp (continuous_fst.prodMk h₂.norm)
  exact (WithLp.prod_continuous_toLp 2 ℝ V).comp (h₁.prodMk (h₃.smul h₂))

end RadialProfile
end
end Penrose.Sobolev
namespace Penrose.Sobolev

open MeasureTheory Filter Function Set Penrose.Rellich
open scoped Topology ENNReal Manifold ContDiff

noncomputable section

/-- Compression parameters. The derivative input is the bounded
logarithmic slope p. The lower extension in Y freezes the time at
the positive threshold, with the slope still a live variable. -/
structure Compression where
  l : ℝ → ℝ
  p : ℝ → ℝ
  θ : ℝ → ℝ
  η : ℝ
  δ : ℝ
  y₀ : ℝ
  K : ℝ
  P : ℝ
  hη : 0 < η
  hδ : 0 < δ
  hy : 0 < y₀
  hK : 0 < K
  hl : ∀ t, δ ≤ l t ∧ l t ≤ 1
  hp : ∀ t, 0 ≤ p t ∧ p t ≤ P
  hθ : ∀ r, 0 ≤ θ r ∧ θ r ≤ 1
  cap : ∀ r, 2*K ≤ r → θ r = 0
  core : ∀ r, 0 ≤ r → r ≤ K → θ r = 1
  mono : Monotone l
  cl : Continuous l
  cp : Continuous p
  cθ : Continuous θ

namespace Compression

variable (c : Compression)

def lhs (r t : ℝ) := Real.exp (4*t) * (1 + (|r| * c.l t / c.η)^2)

def time (y r : ℝ) := (Penrose.implicitTimeUnique c.l c.cl c.mono
  (fun t => ⟨c.hδ.le.trans (c.hl t).1, (c.hl t).2⟩)
  (abs_nonneg r) c.hη (c.hy.trans_le (le_max_right y c.y₀))).choose

theorem time_eq (y r : ℝ) : c.lhs r (c.time y r) = (max y c.y₀)^4 :=
  (Penrose.implicitTimeUnique c.l c.cl c.mono
    (fun t => ⟨c.hδ.le.trans (c.hl t).1, (c.hl t).2⟩)
    (abs_nonneg r) c.hη (c.hy.trans_le (le_max_right y c.y₀))).choose_spec.1

theorem strict_lhs (r : ℝ) : StrictMono (c.lhs r) := by
  intro s t h
  have hl := c.hδ.trans_le (c.hl s).1
  have he := c.hη
  have hle := div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left
    (c.mono h.le) (abs_nonneg r)) he.le
  exact mul_lt_mul_of_lt_of_le_of_nonneg_of_pos
    (Real.exp_lt_exp.mpr (mul_lt_mul_of_pos_left h (by norm_num)))
    (add_le_add le_rfl (pow_le_pow_left₀ (by positivity) hle 2))
    (Real.exp_pos _).le (by positivity)

theorem continuous_time : Continuous (uncurry c.time) := by
  have h (t : ℝ) : Continuous (fun x : ℝ × ℝ => c.lhs x.2 t - (max x.1 c.y₀)^4) := by
    unfold lhs
    fun_prop
  refine continuous_iff_continuousAt.mpr (fun x => tendsto_order.mpr ⟨?_, ?_⟩)
  · intro a ha
    have ha' := c.strict_lhs x.2 ha
    change c.lhs x.2 a < c.lhs x.2 (c.time x.1 x.2) at ha'
    rw [c.time_eq] at ha'
    filter_upwards [(h a).continuousAt.eventually (gt_mem_nhds (sub_neg.mpr ha'))] with z hz
    apply (c.strict_lhs z.2).lt_iff_lt.mp
    change c.lhs z.2 a < c.lhs z.2 (c.time z.1 z.2)
    rw [c.time_eq]
    exact sub_neg.mp hz
  · intro a ha
    have ha' := c.strict_lhs x.2 ha
    change c.lhs x.2 (c.time x.1 x.2) < c.lhs x.2 a at ha'
    rw [c.time_eq] at ha'
    filter_upwards [(h a).continuousAt.eventually (lt_mem_nhds (sub_pos.mpr ha'))] with z hz
    apply (c.strict_lhs z.2).lt_iff_lt.mp
    change c.lhs z.2 (c.time z.1 z.2) < c.lhs z.2 a
    rw [c.time_eq]
    exact sub_pos.mp hz

def eps (y r : ℝ) := c.η / c.l (c.time y r)

theorem eps_bounds (y r : ℝ) :
    c.η ≤ c.eps y r ∧ c.eps y r ≤ c.η / c.δ := by
  have h := c.hl (c.time y r)
  exact ⟨(le_div_iff₀ (c.hδ.trans_le h.1)).mpr (by
    simpa using mul_le_mul_of_nonneg_left h.2 c.hη.le),
    div_le_div_of_nonneg_left c.hη.le c.hδ h.1⟩

theorem eps_pos (y r : ℝ) : 0 < c.eps y r := c.hη.trans_le (c.eps_bounds y r).1

theorem continuous_eps : Continuous (uncurry c.eps) :=
  continuous_const.div (c.cl.comp c.continuous_time)
    (fun _ => (c.hδ.trans_le (c.hl _).1).ne')

def radial (y r : ℝ) :=
  2 * c.eps y r ^ 2 / ((2 * c.eps y r ^ 2 + (2 + c.p (c.time y r)) * r ^ 2) *
    Real.sqrt (c.eps y r ^ 2 + r ^ 2))

theorem continuous_radial : Continuous (uncurry c.radial) := by
  have h := c.continuous_eps
  have g := c.cp.comp c.continuous_time
  refine (continuous_const.mul (h.pow 2)).div (((continuous_const.mul (h.pow 2)).add
    ((continuous_const.add g).mul (continuous_snd.pow 2))).mul
    ((h.pow 2).add (continuous_snd.pow 2)).sqrt) ?_
  intro x
  have he := c.eps_pos x.1 x.2
  have hp := (c.hp (c.time x.1 x.2)).1
  positivity

def denomMax :=
  (2 * (c.η/c.δ)^2 + (2+c.P) * (2*c.K)^2) * Real.sqrt ((c.η/c.δ)^2 + (2*c.K)^2)

theorem denomMax_pos : 0 < c.denomMax := by
  have he := c.hη
  have hd := c.hδ
  have hp := (c.hp 0).1.trans (c.hp 0).2
  unfold denomMax
  positivity

theorem radial_ranges (y r : ℝ) (hr : 0 ≤ r) (hr' : r ≤ 2 * c.K) :
    2 * c.η ^ 2 / c.denomMax ≤ c.radial y r ∧ c.radial y r ≤ 1 / c.η := by
  have hh := c.hη
  have he := c.eps_pos y r
  have hp := (c.hp (c.time y r)).1
  obtain ⟨h₁, h₂⟩ := c.eps_bounds y r
  have he₂ := pow_le_pow_left₀ he.le h₂ 2
  have hr₂ := pow_le_pow_left₀ hr hr' 2
  unfold radial
  constructor
  · apply div_le_div₀ (by positivity) (by gcongr) (by positivity)
    exact mul_le_mul (add_le_add (mul_le_mul_of_nonneg_left he₂ (by norm_num))
      (mul_le_mul (add_le_add le_rfl (c.hp _).2) hr₂ (sq_nonneg _) (by linarith [(c.hp (c.time y r)).2])))
      (Real.sqrt_le_sqrt (add_le_add he₂ hr₂)) (by positivity)
      (by have hd := c.hδ; have hp' := hp.trans (c.hp _).2; positivity)
  · rw [div_le_div_iff₀ (by positivity) hh, one_mul]
    have hs : c.η ≤ Real.sqrt (c.eps y r ^ 2 + r ^ 2) := by
      exact h₁.trans ((Real.sqrt_sq he.le).symm.le.trans
        (Real.sqrt_le_sqrt (le_add_of_nonneg_right (sq_nonneg _))))
    exact mul_le_mul (le_add_of_nonneg_right (by positivity)) hs hh.le (by positivity)

def capped (y r : ℝ) := c.θ r * c.radial y r + (1 - c.θ r)

def profile : RadialProfile where
  D := c.capped
  cont := ((c.cθ.comp continuous_snd).mul c.continuous_radial).add
    (continuous_const.sub (c.cθ.comp continuous_snd))
  m := min (2 * c.η ^ 2 / c.denomMax) 1
  L := max (1 / c.η) 1
  positive := by have h := c.hη; have h' := c.denomMax_pos; positivity
  lowerOne := min_le_right _ _
  upperOne := le_max_right _ _
  range := by
    intro y r hr
    unfold capped
    rcases le_total r (2 * c.K) with h|h
    · obtain ⟨hl,hu⟩ := c.radial_ranges y r hr h
      obtain ⟨h₁,h₂⟩ := c.hθ r
      have hm := min_le_right (2 * c.η ^ 2 / c.denomMax) (1 : ℝ)
      have hL := le_max_right (1 / c.η) (1 : ℝ)
      constructor
      · linarith only [mul_le_mul_of_nonneg_left ((min_le_left _ 1).trans hl) h₁,
          mul_le_mul_of_nonneg_left hm (sub_nonneg.mpr h₂)]
      · linarith only [mul_le_mul_of_nonneg_left (hu.trans (le_max_left _ 1)) h₁,
          mul_le_mul_of_nonneg_left hL (sub_nonneg.mpr h₂)]
    · rw [c.cap r h, zero_mul, sub_zero, zero_add]
      exact ⟨min_le_right _ _,le_max_right _ _⟩

/-- Inverting the time law for squared radius keeps the inverse
derivative nonzero even when the radius vanishes. -/
def radiusSq (y t : ℝ) :=
  ((max y c.y₀)^4 * Real.exp (-(4*t)) - 1) * (c.η / c.l t)^2

theorem radiusSq_eq (y r : ℝ) : c.radiusSq y (c.time y r) = r^2 := by
  have hl := c.hδ.trans_le (c.hl (c.time y r)).1
  have he := c.hη
  unfold radiusSq
  rw [← c.time_eq y r, lhs, Real.exp_neg, mul_right_comm,
    mul_inv_cancel₀ (Real.exp_pos _).ne', one_mul, add_sub_cancel_left,
    ← mul_pow]
  have h : |r| * c.l (c.time y r) / c.η * (c.η / c.l (c.time y r)) = |r| := by
    field_simp
  rw [h, sq_abs]

def denom (y r : ℝ) := 2 * c.eps y r ^ 2 + (2 + c.p (c.time y r)) * r^2

theorem denom_pos (y r : ℝ) : 0 < c.denom y r := by
  have he := c.eps_pos y r
  have hp := (c.hp (c.time y r)).1
  unfold denom
  positivity

def LogSlope : Prop := ∀ t, HasDerivAt c.l (c.p t * c.l t) t

theorem warpRatio_deriv (hc : c.LogSlope) (t : ℝ) :
    HasDerivAt (fun s => c.η / c.l s) (-c.p t * (c.η / c.l t)) t := by
  have hl := c.hδ.trans_le (c.hl t).1
  apply ((hasDerivAt_const t c.η).fun_div (hc t) hl.ne').congr_deriv
  field_simp
  ring

theorem radiusSq_deriv (hc : c.LogSlope) (y r : ℝ) :
    HasDerivAt (c.radiusSq y) (-2 * c.denom y r) (c.time y r) := by
  let t := c.time y r
  have h : HasDerivAt (fun x : ℝ => (max y c.y₀)^4 * Real.exp (-(4*x)) - 1)
      (-4 * ((max y c.y₀)^4 * Real.exp (-(4*t)))) t := by
    apply (((((hasDerivAt_id' t).const_mul 4).neg.exp).const_mul
      ((max y c.y₀)^4)).sub_const 1).congr_deriv
    simp only [Pi.neg_apply]
    ring
  have hh : ((max y c.y₀)^4 * Real.exp (-(4*t)) - 1) * (c.η / c.l t)^2 = r^2 :=
    c.radiusSq_eq y r
  apply (h.fun_mul ((c.warpRatio_deriv hc t).fun_pow 2)).congr_deriv
  change _ = -2 * (2 * (c.η / c.l t)^2 + (2 + c.p t) * r^2)
  rw [← hh]
  norm_num
  ring

theorem time_deriv (hc : c.LogSlope) (y r : ℝ) :
    HasDerivAt (c.time y) (-r / c.denom y r) r := by
  have h : Continuous (c.time y) := c.continuous_time.comp (continuous_const.prodMk continuous_id)
  have he := c.denom_pos y r
  apply (HasDerivAt.of_comp_left h.continuousAt (c.radiusSq_deriv hc y r)
    ((hasDerivAt_id' r).fun_pow 2) (by positivity)
    (Eventually.of_forall (c.radiusSq_eq y))).congr_deriv
  norm_num
  ring

theorem eps_deriv (hc : c.LogSlope) (y r : ℝ) :
    HasDerivAt (c.eps y) (c.p (c.time y r) * c.eps y r * r / c.denom y r) r := by
  apply ((c.warpRatio_deriv hc (c.time y r)).comp r (c.time_deriv hc y r)).congr_deriv
  unfold eps
  ring

private theorem ratioIdentity {e r p : ℝ} (he : 0 < e) (hp : 0 ≤ p) :
    let D := 2 * e^2 + (2 + p) * r^2
    let S := Real.sqrt (e^2 + r^2)
    (1 * S - r * ((2 * e * (p * e * r / D) + 2 * r) / (2 * S))) / S^2 =
      2 * e^2 / (D * S) := by
  intro D S
  have hd : 0 < D := by unfold D; positivity
  have hs : 0 < S := by unfold S; positivity
  have hs₂ : S^2 = e^2 + r^2 := Real.sq_sqrt (by positivity)
  field_simp
  rw [hs₂]
  unfold D
  ring

theorem ratio_deriv (hc : c.LogSlope) (y r : ℝ) :
    HasDerivAt (fun a => a / Real.sqrt (c.eps y a ^ 2 + a ^ 2)) (c.radial y r) r := by
  have he := c.eps_pos y r
  have h := ((c.eps_deriv hc y r).fun_pow 2).add ((hasDerivAt_id' r).fun_pow 2)
  apply ((hasDerivAt_id' r).fun_div (h.sqrt (by simp only [Pi.add_apply]; positivity))
    (by simp only [Pi.add_apply]; positivity)).congr_deriv
  simp only [Pi.add_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one]
  exact ratioIdentity he (c.hp (c.time y r)).1

theorem uncut_integral (hc : c.LogSlope) (y : ℝ) {r : ℝ} (hr : 0 ≤ r) (hr' : r ≤ c.K) :
    c.profile.avg y r * r = r / Real.sqrt (c.eps y r ^ 2 + r ^ 2) := by
  rw [c.profile.avg_eq]
  have hint := (show Continuous (c.profile.D y) from
    c.profile.cont.comp (continuous_const.prodMk continuous_id)).intervalIntegrable
    (μ := volume) 0 r
  have hd (x) (hx : x ∈ uIcc (0 : ℝ) r) :
      HasDerivAt (fun a => a / Real.sqrt (c.eps y a ^ 2 + a ^ 2)) (c.profile.D y x) x := by
    rw [uIcc_of_le hr] at hx
    apply (c.ratio_deriv hc y x).congr_deriv
    change _ = c.θ x * c.radial y x + (1 - c.θ x)
    rw [c.core x hx.1 (hx.2.trans hr'), one_mul, sub_self, add_zero]
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hint, zero_div, sub_zero]

theorem uncut_flux {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (hc : c.LogSlope) (y : ℝ) (v : V) (hv : ‖v‖ ≤ c.K) :
    c.profile.flux y v = (Real.sqrt (c.eps y ‖v‖ ^ 2 + ‖v‖ ^ 2))⁻¹ • v := by
  by_cases h : v = 0
  · simp [h, RadialProfile.flux]
  · apply congrArg (fun a : ℝ => a • v)
    apply mul_right_cancel₀ (norm_ne_zero_iff.mpr h)
    rw [c.uncut_integral hc y (norm_nonneg _) hv, div_eq_inv_mul]

variable {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M]
  [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  {μ : Measure M} {P : CovectorFrame M V} {ell : ℝ}

theorem jetMeas [BorelSpace M] (d : CoreBound μ P)
    (geom : VolumeAtlas μ P) (q : Lp ℝ 2 μ) (h : Heights d) :
    AEStronglyMeasurable (fun t => c.profile.jet (readScalar geom t (q t))
      (heightJet d h t)) μ := by
  have hr : StronglyMeasurable (fun t => readScalar geom t (q t)) :=
    ((Lp.stronglyMeasurable q).div geom.continuous.sqrt.stronglyMeasurable).const_add 1
  have hj := jetPair_measurable (heightObservation d.values h) (heightScalar d.values h).val
  exact c.profile.continuous_jet.comp_aestronglyMeasurable (hr.prodMk hj).aestronglyMeasurable

set_option maxHeartbeats 650000 in
/-- Weak solvability with the radial graph flux determined by the
implicit time and capped axial derivative. Strong monotonicity and
the Lipschitz bound are consequences, including at zero gradient. -/
theorem coupledWithRadialFlux [CompleteSpace V] [T2Space M] [BorelSpace M] [IsManifold 𝓘(ℝ, Chart3) 1 M]
    [PreconnectedSpace M] (geom₀ : LocalGeometry μ P) (r₀ : EuclideanEnd μ P) (u : EndCutoffs μ P)
    (s : ScalarSymbols μ V (Trials (geom₀.bound r₀)) ell) (a : GraphSymbols (geom₀.bound r₀) u) (hell : 0 < ell)
    (hA : ∀ v, LocalEvaluation (oldFields (geom₀.bound r₀) (geom₀.atlas r₀)) (fun x t => s.A x t v))
    (hb : LocalEvaluation (oldFields (geom₀.bound r₀) (geom₀.atlas r₀)) s.b)
    (hc : LocalEvaluation (oldFields (geom₀.bound r₀) (geom₀.atlas r₀)) s.c)
    (hf : LocalEvaluation (oldFields (geom₀.bound r₀) (geom₀.atlas r₀)) s.F)
    (hT : LocalEvaluation (updatedFields (geom₀.bound r₀)) a.trace)
    (hD : ∀ v, LocalEvaluation (updatedFields (geom₀.bound r₀)) (fun x t => a.row x t v))
    (hend : ∀ x, ∀ᵐ t ∂μ, t ∈ u.U 0 → s.c x t = 0 ∧ s.b x t = 0)
    : ∃ (q : Lp ℝ 2 μ) (z : ↥(energySpace μ P)) (h : Heights (geom₀.bound r₀)),
      ((q : M → ℝ) =ᵐ[μ] fun t => Real.sqrt ((geom₀.atlas r₀).w t) * (geom₀.bound r₀).values z t) ∧
      (∀ y : ↥(energySpace μ P), Integrable (scalarResidual (geom₀.bound r₀) s (q,h) z y) μ ∧
         (∫ t, scalarResidual (geom₀.bound r₀) s (q,h) z y t ∂μ) = 0) ∧
      (∀ k : Heights (geom₀.bound r₀),
        (∫ t, inner ℝ (c.profile.jet (1 + (geom₀.bound r₀).values z t) (heightJet (geom₀.bound r₀) h t)) (heightJet (geom₀.bound r₀) k t) ∂μ) =
        ∫ t, (a.trace ((q,h),z) t - a.row ((q,h),z) t (z.val t)) *
          heightObservation (geom₀.bound r₀).values k t ∂μ) := by
  have hcont (v : WithLp 2 (ℝ × V)) : Continuous (fun y => c.profile.jet y v) :=
    (c.profile.continuous_jet (V := V)).comp (continuous_id.prodMk continuous_const)
  exact coupledFromEndSymbols geom₀ r₀ u s a hell hA hb hc hf hT hD hend
    (fun _ => c.profile.jet (V := V)) (m := c.profile.m) (L := c.profile.L) c.profile.positive (zero_lt_one.trans_le c.profile.upperOne)
    (fun _ y => c.profile.jetZero y) (fun _ y v w => (c.profile.jetBounds y v w).1)
    (fun _ y v w => (c.profile.jetBounds y v w).2)
    (fun _ v => hcont v)
    (c.jetMeas (geom₀.bound r₀) (geom₀.atlas r₀))

end Compression
end
end Penrose.Sobolev

namespace Penrose.Sobolev

variable {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The identity minus a scalar multiple of the rank-one map in the direction of z. -/
noncomputable def axialBlock (z : V) (b : ℝ) : V →L[ℝ] V :=
  ContinuousLinearMap.id ℝ V - b • InnerProductSpace.rankOne ℝ z z

@[simp] theorem axialBlock_apply (z : V) (b : ℝ) (v : V) :
    axialBlock z b v = v - (b * inner ℝ z v) • z := by
  simp [axialBlock, smul_smul]

theorem continuous_axialBlock :
    Continuous (fun p : V × ℝ => axialBlock p.1 p.2) := by
  unfold axialBlock
  apply continuous_const.sub
  apply continuous_snd.smul
  exact ((InnerProductSpace.rankOne ℝ (E := V) (F := V)).continuous.comp continuous_fst).clm_apply
    continuous_fst

/-- Contraction and coercivity bounds for the rank-one correction. -/
theorem axialBlock_estimates (z : V) (b : ℝ) (hb : 0 ≤ b) (hz : b * ‖z‖ ^ 2 ≤ 1) :
    ‖axialBlock z b‖ ≤ 1 ∧
      ∀ v, (1 - b * ‖z‖ ^ 2) * ‖v‖ ^ 2 ≤ inner ℝ (axialBlock z b v) v := by
  constructor
  · apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro v
    rw [one_mul, axialBlock_apply, ← sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)]
    rw [norm_sub_sq_real, real_inner_smul_right, real_inner_comm z v, norm_smul,
      mul_pow, Real.norm_eq_abs, sq_abs]
    have hw : b * (inner ℝ z v) ^ 2 ≥ 0 := mul_nonneg hb (sq_nonneg _)
    nlinarith only [mul_nonneg hw (show 0 ≤ 2 - b * ‖z‖ ^ 2 by linarith)]
  · intro v
    rw [axialBlock_apply, inner_sub_left, real_inner_self_eq_norm_sq, real_inner_smul_left]
    have hCS := real_inner_mul_inner_self_le z v
    simp only [real_inner_self_eq_norm_sq] at hCS
    nlinarith only [mul_le_mul_of_nonneg_left hCS hb]

end Penrose.Sobolev

namespace Penrose.Sobolev.Compression

variable (c : Compression)

noncomputable def warp (y r : ℝ) : ℝ :=
  c.l (c.time y r) * Real.sqrt (Real.sqrt (1 + (r * c.l (c.time y r) / c.η) ^ 2))

noncomputable def warpMax : ℝ :=
  Real.sqrt (Real.sqrt (1 + (2 * c.K / c.η) ^ 2))

theorem continuous_warp : Continuous (Function.uncurry c.warp) := by
  have h : Continuous (fun z : ℝ × ℝ => c.l (c.time z.1 z.2)) :=
    c.cl.comp c.continuous_time
  exact h.mul ((continuous_const.add (((continuous_snd.mul h).div_const c.η).pow 2)).sqrt.sqrt)

theorem one_le_warpMax : 1 ≤ c.warpMax := by
  unfold warpMax
  rw [Real.one_le_sqrt, Real.one_le_sqrt]
  linarith [sq_nonneg (2 * c.K / c.η)]

theorem warp_bounds (y r : ℝ) (hr : 0 ≤ r) (hk : r ≤ 2 * c.K) :
    c.δ ≤ c.warp y r ∧ c.warp y r ≤ c.warpMax := by
  set a := c.l (c.time y r)
  obtain ⟨ha, ha'⟩ := c.hl (c.time y r)
  have ha₀ : 0 ≤ a := c.hδ.le.trans ha
  have h₀ : 0 ≤ r * a / c.η := div_nonneg (mul_nonneg hr ha₀) c.hη.le
  have h₁ : r * a / c.η ≤ 2 * c.K / c.η :=
    div_le_div_of_nonneg_right ((mul_le_of_le_one_right hr ha').trans hk) c.hη.le
  let q := Real.sqrt (Real.sqrt (1 + (r * a / c.η) ^ 2))
  have hq : 1 ≤ q := by
    unfold q
    rw [Real.one_le_sqrt, Real.one_le_sqrt]
    linarith [sq_nonneg (r * a / c.η)]
  have hq' : q ≤ c.warpMax :=
    Real.sqrt_le_sqrt (Real.sqrt_le_sqrt (add_le_add_right (pow_le_pow_left₀ h₀ h₁ 2) 1))
  exact ⟨ha.trans (le_mul_of_one_le_right ha₀ hq),
    (mul_le_of_le_one_left (zero_le_one.trans hq) ha').trans hq'⟩

end Penrose.Sobolev.Compression

open MeasureTheory

namespace Penrose.Sobolev

variable {M V : Type} [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} [TopologicalSpace M] [ChartedSpace Chart3 M] {P : CovectorFrame M V}

theorem oldFields_meas [BorelSpace M] (d : CoreBound μ P) (geom : VolumeAtlas μ P)
    (x : Trials d) : StronglyMeasurable (oldFields d geom x) := by
  have hw : StronglyMeasurable (fun t => Real.sqrt (geom.w t)) :=
    (Real.continuous_sqrt.comp geom.continuous).stronglyMeasurable
  exact ((stronglyMeasurable_const (b := (1 : ℝ))).add ((Lp.stronglyMeasurable x.1).div hw)).prodMk
    (Lp.stronglyMeasurable (heightScalar d.values x.2).val)

theorem updatedFields_meas (d : CoreBound μ P) (x : Trials d × ↥(energySpace μ P)) :
    StronglyMeasurable (updatedFields d x) := by
  exact ((stronglyMeasurable_const (b := (1 : ℝ))).add (Lp.stronglyMeasurable (d.values x.2))).prodMk
    (Lp.stronglyMeasurable (heightScalar d.values x.1.2).val)

section Composition

variable {A B D E : Type} [NormedAddCommGroup B] [TopologicalSpace E]

theorem localEvaluation_comp {read : D → A → ℝ × B} {f : D → A → E}
    (F : A → ℝ × B → E) (hcont : ∀ t, Continuous (F t))
    (heq : ∀ x t, f x t = F t (read x t)) : LocalEvaluation read f :=
  fun t => ⟨F t, hcont t, fun x => heq x t⟩

end Composition

end Penrose.Sobolev

namespace Penrose.Sobolev.Compression

noncomputable section

variable (c : Compression)

/-- The axial rank-one coefficient before multiplication by the gradient twice. -/
def beta (y r : ℝ) : ℝ := (2 + c.p (c.time y r)) / c.denom y r

/-- Uniform lower bound for the axial eigenvalue on the active cutoff region. -/
def gap : ℝ := 2 * c.η ^ 2 / (2 * (c.η / c.δ) ^ 2 + (2 + c.P) * (2 * c.K) ^ 2)

theorem continuous_beta : Continuous (Function.uncurry c.beta) := by
  have hp : Continuous (fun x : ℝ × ℝ => 2 + c.p (c.time x.1 x.2)) :=
    continuous_const.add (c.cp.comp c.continuous_time)
  have hd : Continuous (fun x : ℝ × ℝ => c.denom x.1 x.2) :=
    (continuous_const.mul (c.continuous_eps.pow 2)).add (hp.mul (continuous_snd.pow 2))
  exact hp.div hd (fun x => (c.denom_pos x.1 x.2).ne')

theorem gap_pos : 0 < c.gap := by
  have hP : 0 ≤ c.P := (c.hp 0).1.trans (c.hp 0).2
  have hη := c.hη
  have hδ := c.hδ
  unfold gap
  positivity

theorem beta_bounds (y r : ℝ) (hr : 0 ≤ r) (hk : r ≤ 2 * c.K) :
    0 ≤ c.beta y r ∧ c.beta y r * r ^ 2 ≤ 1 ∧
      c.gap ≤ 1 - c.beta y r * r ^ 2 := by
  have hd := c.denom_pos y r
  have he := c.eps_pos y r
  obtain ⟨hl, hu⟩ := c.eps_bounds y r
  obtain ⟨hp, hp'⟩ := c.hp (c.time y r)
  have htop : c.denom y r ≤ 2 * (c.η / c.δ) ^ 2 + (2 + c.P) * (2 * c.K) ^ 2 := by
    unfold denom
    have h₁ := pow_le_pow_left₀ he.le hu 2
    have h₂ := pow_le_pow_left₀ hr hk 2
    gcongr
    linarith
  have hid : 1 - c.beta y r * r ^ 2 = 2 * c.eps y r ^ 2 / c.denom y r := by
    unfold beta
    field_simp [hd.ne']
    unfold denom
    ring
  have hgap : c.gap ≤ 1 - c.beta y r * r ^ 2 := by
    rw [hid]
    unfold gap
    apply div_le_div₀ (by positivity) _ hd htop
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ c.hη.le hl 2) (by norm_num)
  refine ⟨div_nonneg (by linarith) hd.le, ?_, hgap⟩
  linarith [c.gap_pos]

/-- Reciprocal regularized gradient length. -/
def speed (y r : ℝ) : ℝ := (Real.sqrt (c.eps y r ^ 2 + r ^ 2))⁻¹

theorem continuous_speed : Continuous (Function.uncurry c.speed) := by
  have hs : Continuous (fun x : ℝ × ℝ => Real.sqrt (c.eps x.1 x.2 ^ 2 + x.2 ^ 2)) :=
    Real.continuous_sqrt.comp ((c.continuous_eps.pow 2).add (continuous_snd.pow 2))
  apply hs.inv₀
  intro x
  have he := c.eps_pos x.1 x.2
  positivity

theorem speed_bound (y r : ℝ) (hr : 0 ≤ r) : |c.speed y r| * r ≤ 1 := by
  have he := c.eps_pos y r
  have hs : 0 < Real.sqrt (c.eps y r ^ 2 + r ^ 2) := by positivity
  rw [speed, abs_inv, abs_of_pos hs, inv_mul_le_one₀ hs]
  calc
    r = Real.sqrt (r ^ 2) := (Real.sqrt_sq hr).symm
    _ ≤ _ := Real.sqrt_le_sqrt (le_add_of_nonneg_left (sq_nonneg _))

end

end Penrose.Sobolev.Compression

namespace Penrose.Sobolev.Compression

variable (c : Compression)

/-- Coefficient multiplying the old gradient in the scalar row. -/
noncomputable def rowFactor (y r : ℝ) : ℝ :=
  2 * c.p (c.time y r) * c.eps y r ^ 2 /
    (max y c.y₀ * c.denom y r * Real.sqrt (c.eps y r ^ 2 + r ^ 2))

theorem continuous_rowFactor : Continuous (Function.uncurry c.rowFactor) := by
  have hp : Continuous (fun v : ℝ × ℝ => c.p (c.time v.1 v.2)) :=
    c.cp.comp c.continuous_time
  have he : Continuous (fun v : ℝ × ℝ => c.eps v.1 v.2 ^ 2) := c.continuous_eps.pow 2
  have hd : Continuous (fun v : ℝ × ℝ => c.denom v.1 v.2) :=
    (continuous_const.mul he).add ((continuous_const.add hp).mul (continuous_snd.pow 2))
  refine (((continuous_const.mul hp).mul he).div
    (((continuous_fst.max continuous_const).mul hd).mul
      (Real.continuous_sqrt.comp (he.add (continuous_snd.pow 2)))) ?_)
  intro v
  have hm := lt_of_lt_of_le c.hy (le_max_right v.1 c.y₀)
  have he' := c.eps_pos v.1 v.2
  have hd' := c.denom_pos v.1 v.2
  change max v.1 c.y₀ * c.denom v.1 v.2 * Real.sqrt (c.eps v.1 v.2 ^ 2 + v.2 ^ 2) ≠ 0
  positivity

theorem rowFactor_bound (y r : ℝ) (hr : 0 ≤ r) :
    |c.rowFactor y r| * r ≤ c.P / c.y₀ := by
  have hm := lt_of_lt_of_le c.hy (le_max_right y c.y₀)
  have he := c.eps_pos y r
  have hd := c.denom_pos y r
  have hs : 0 < Real.sqrt (c.eps y r ^ 2 + r ^ 2) := by positivity
  have hp := c.hp (c.time y r)
  have hD : 2 * c.eps y r ^ 2 ≤ c.denom y r := by
    unfold denom
    have hk : 0 ≤ 2 + c.p (c.time y r) := by linarith [hp.1]
    exact le_add_of_nonneg_right (mul_nonneg hk (sq_nonneg _))
  have hrs : r ≤ Real.sqrt (c.eps y r ^ 2 + r ^ 2) :=
    Real.le_sqrt_of_sq_le (le_add_of_nonneg_left (sq_nonneg _))
  have hb : 0 ≤ c.rowFactor y r := by
    unfold rowFactor
    exact div_nonneg (mul_nonneg (mul_nonneg (by norm_num) hp.1) (sq_nonneg _))
      (mul_pos (mul_pos hm hd) hs).le
  rw [abs_of_nonneg hb, rowFactor, div_mul_eq_mul_div,
    div_le_div_iff₀ (mul_pos (mul_pos hm hd) hs) c.hy]
  calc
    _ = c.p (c.time y r) * (2 * c.eps y r ^ 2) * r * c.y₀ := by ring
    _ ≤ c.P * c.denom y r * Real.sqrt (c.eps y r ^ 2 + r ^ 2) * max y c.y₀ := by
      have hP := hp.1.trans hp.2
      have hy₀ := c.hy.le
      gcongr <;> first | exact hp.2 | exact le_max_right _ _
    _ = _ := by ring

/-- Differentiate the defining time equation in its first argument above the floor. -/
theorem time_height_deriv (hc : c.LogSlope) (y r : ℝ) (hy : c.y₀ < y) :
    HasDerivAt (fun u => c.time u r)
      (2 * (c.eps y r ^ 2 + r ^ 2) / (y * c.denom y r)) y := by
  let t := c.time y r
  have he := c.eps_pos y r
  have hs : 0 < c.eps y r ^ 2 + r ^ 2 := by positivity
  have hden := c.denom_pos y r
  have hy' := c.hy.trans hy
  have heq : Real.exp (4 * t) * (1 + (|r| * c.l t / c.η) ^ 2) = y ^ 4 := by
    simpa only [t, max_eq_left hy.le, lhs] using c.time_eq y r
  have htime : ContinuousAt (fun u => c.time u r) y :=
    (c.continuous_time.comp (continuous_id.prodMk continuous_const)).continuousAt
  have hLhs : HasDerivAt (c.lhs r)
      (2 * y ^ 4 * c.denom y r / (c.eps y r ^ 2 + r ^ 2)) t := by
    have hExp := ((hasDerivAt_id t).const_mul 4).exp
    have hSum := ((((hc t).const_mul |r|).div_const c.η).fun_pow 2).const_add 1
    apply (hExp.mul hSum).congr_deriv
    dsimp only [id_eq]
    rw [← heq]
    have hl := c.hδ.trans_le (c.hl t).1
    unfold denom eps
    rw [show c.time y r = t from rfl]
    have hη := c.hη
    simp only [Nat.reduceSub, pow_one, Nat.cast_ofNat, mul_one]
    rcases le_total 0 r with hr | hr
    · rw [abs_of_nonneg hr]
      field_simp
      ring
    · rw [abs_of_nonpos hr]
      field_simp
      ring
  have hFourth : HasDerivAt (fun u : ℝ => u ^ 4) (4 * y ^ 3) y := by
    simpa using (hasDerivAt_id y).fun_pow 4
  have hder := HasDerivAt.of_comp_left htime hLhs hFourth
    (by positivity : 2 * y ^ 4 * c.denom y r / (c.eps y r ^ 2 + r ^ 2) ≠ 0)
    (by
      filter_upwards [lt_mem_nhds hy] with u hu
      exact (c.time_eq u r).trans (by rw [max_eq_left hu.le]))
  apply hder.congr_deriv
  field_simp
  ring

/-- Above the floor the scalar coefficient is the derivative in the height variable. -/
theorem rowFactor_hasDerivAt (hc : c.LogSlope) (y r : ℝ) (hy : c.y₀ < y) :
    HasDerivAt (fun u => (Real.sqrt (c.eps u r ^ 2 + r ^ 2))⁻¹) (c.rowFactor y r) y := by
  have he := c.eps_pos y r
  have hden := c.denom_pos y r
  have hy' := c.hy.trans hy
  have hs : 0 < c.eps y r ^ 2 + r ^ 2 := by positivity
  have hroot := Real.sqrt_pos.mpr hs
  have hEps := (c.warpRatio_deriv hc (c.time y r)).comp y (c.time_height_deriv hc y r hy)
  change HasDerivAt (fun u => c.eps u r)
    (-c.p (c.time y r) * c.eps y r * (2 * (c.eps y r ^ 2 + r ^ 2) / (y * c.denom y r))) y at hEps
  have hRoot := (((hEps.fun_pow 2).add_const (r ^ 2)).sqrt hs.ne').inv hroot.ne'
  apply hRoot.congr_deriv
  dsimp
  rw [rowFactor, max_eq_left hy.le]
  field_simp
  rw [Real.sq_sqrt hs.le]

end Penrose.Sobolev.Compression
namespace Penrose.Sobolev
open MeasureTheory Filter Function Set Penrose.Rellich
open scoped Topology ENNReal Manifold ContDiff
noncomputable section

variable {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- A bounded continuous truncation of the input slope. Only the
agreement on the smaller ball is used when the cap is removed. -/
structure SlopeCap (c : Compression) (V : Type) [NormedAddCommGroup V] where
  cut : V → V
  cont : Continuous cut
  bounded : ∀ v, ‖cut v‖ ≤ 2*c.K
  agrees : ∀ v, ‖v‖ ≤ c.K → cut v = v

namespace SlopeCap
variable {c : Compression} (f : SlopeCap c V)

def coord (z : ℝ × V) := (z.1, ‖f.cut z.2‖)

def axis (z : ℝ × V) := axialBlock (f.cut z.2) (uncurry c.beta (f.coord z))

def tilt (z : ℝ × V) := uncurry c.speed (f.coord z) • f.cut z.2

def H (z : ℝ × V) := uncurry c.warp (f.coord z)

def diffusion (z : ℝ × V) := (2 * f.H z) • f.axis z

def drift (k : V →L[ℝ] V) (z : ℝ × V) := f.H z • f.axis z (k (f.tilt z))

def traceLoss (k : V →L[ℝ] V) (z : ℝ × V) :=
  uncurry c.beta (f.coord z) * inner ℝ (f.cut z.2) (k (f.cut z.2))

def row (z : ℝ × V) : V →L[ℝ] ℝ :=
  innerSL ℝ (uncurry c.rowFactor (f.coord z) • f.cut z.2)

omit [InnerProductSpace ℝ V] in
theorem coord_cont : Continuous f.coord :=
  continuous_fst.prodMk (f.cont.comp continuous_snd).norm

theorem axis_cont : Continuous f.axis :=
  continuous_axialBlock.comp
    ((f.cont.comp continuous_snd).prodMk (c.continuous_beta.comp f.coord_cont))

omit [InnerProductSpace ℝ V] in
theorem H_cont : Continuous f.H := c.continuous_warp.comp f.coord_cont

theorem tilt_cont : Continuous f.tilt :=
  (c.continuous_speed.comp f.coord_cont).smul (f.cont.comp continuous_snd)

theorem diffusion_cont : Continuous f.diffusion :=
  (continuous_const.mul f.H_cont).smul f.axis_cont

theorem drift_cont : Continuous (uncurry f.drift) :=
  (f.H_cont.comp continuous_snd).smul ((f.axis_cont.comp continuous_snd).clm_apply
    (continuous_fst.clm_apply (f.tilt_cont.comp continuous_snd)))

theorem traceLoss_cont : Continuous (uncurry f.traceLoss) := by
  have hz : Continuous (fun x : (V →L[ℝ] V) × (ℝ × V) => f.cut x.2.2) :=
    f.cont.comp continuous_snd.snd
  exact (c.continuous_beta.comp (f.coord_cont.comp continuous_snd)).mul
    (hz.inner (continuous_fst.clm_apply hz))

theorem row_cont : Continuous f.row :=
  (innerSL ℝ).continuous.comp
    ((c.continuous_rowFactor.comp f.coord_cont).smul (f.cont.comp continuous_snd))

omit [InnerProductSpace ℝ V] in
theorem H_bounds (z : ℝ × V) : c.δ ≤ f.H z ∧ f.H z ≤ c.warpMax :=
  c.warp_bounds _ _ (norm_nonneg _) (f.bounded _)

theorem row_bound (z : ℝ × V) : ‖f.row z‖ ≤ c.P / c.y₀ := by
  rw [row, innerSL_apply_norm, norm_smul, Real.norm_eq_abs]
  exact c.rowFactor_bound _ _ (norm_nonneg _)

theorem axis_bounds (z : ℝ × V) :
    ‖f.axis z‖ ≤ 1 ∧ ∀ v, c.gap * ‖v‖^2 ≤ inner ℝ (f.axis z v) v := by
  obtain ⟨h₁,h₂,h₃⟩ := c.beta_bounds z.1 _ (norm_nonneg _) (f.bounded z.2)
  obtain ⟨ha,hb⟩ := axialBlock_estimates _ _ h₁ h₂
  exact ⟨ha, fun v => (mul_le_mul_of_nonneg_right h₃ (sq_nonneg ‖v‖)).trans (hb v)⟩

theorem diffusion_bound (z : ℝ × V) : ‖f.diffusion z‖ ≤ 2 * c.warpMax := by
  have h := c.hδ.trans_le (f.H_bounds z).1
  rw [diffusion, norm_smul, Real.norm_eq_abs, abs_of_pos (by positivity)]
  exact (mul_le_of_le_one_right (by positivity) (f.axis_bounds z).1).trans
    (mul_le_mul_of_nonneg_left (f.H_bounds z).2 (by norm_num))

theorem ellipticity (z : ℝ × V) (v : V) :
    2 * c.δ * c.gap * ‖v‖^2 ≤ inner ℝ (f.diffusion z v) v := by
  have h := c.hδ
  have hg := c.gap_pos
  rw [diffusion, smul_apply, real_inner_smul_left, mul_assoc]
  exact mul_le_mul (mul_le_mul_of_nonneg_left (f.H_bounds z).1 (by norm_num))
    ((f.axis_bounds z).2 v) (by positivity)
    (mul_nonneg (by norm_num) (h.le.trans (f.H_bounds z).1))

theorem drift_bound (k : V →L[ℝ] V) (z : ℝ × V) :
    ‖f.drift k z‖ ≤ c.warpMax * ‖k‖ := by
  have hv : ‖f.tilt z‖ ≤ 1 := by
    rw [tilt, norm_smul, Real.norm_eq_abs]
    exact c.speed_bound _ _ (norm_nonneg _)
  have hh := c.hδ.trans_le (f.H_bounds z).1
  rw [drift, norm_smul, Real.norm_eq_abs, abs_of_pos hh]
  apply mul_le_mul (f.H_bounds z).2 _ (norm_nonneg _) (hh.le.trans (f.H_bounds z).2)
  refine ((f.axis z).le_opNorm _).trans ?_
  refine (mul_le_of_le_one_left (norm_nonneg _) (f.axis_bounds z).1).trans ?_
  exact (k.le_opNorm _).trans (mul_le_of_le_one_right (norm_nonneg _) hv)

theorem traceLoss_bound (k : V →L[ℝ] V) (z : ℝ × V) :
    |f.traceLoss k z| ≤ ‖k‖ := by
  obtain ⟨h,h',_⟩ := c.beta_bounds z.1 _ (norm_nonneg _) (f.bounded z.2)
  unfold traceLoss coord uncurry
  rw [abs_mul,abs_of_nonneg h]
  refine (mul_le_mul_of_nonneg_left ((abs_real_inner_le_norm _ _).trans
    (mul_le_mul_of_nonneg_left (k.le_opNorm _) (norm_nonneg _))) h).trans ?_
  convert mul_le_of_le_one_right (norm_nonneg k) h' using 1
  ring
end SlopeCap
variable {M : Type} [TopologicalSpace M] [ChartedSpace Chart3 M]
  [MeasurableSpace M] {μ : Measure M} {P : CovectorFrame M V}
  {c : Compression} {u : EndCutoffs μ P}

/-- Physical fields in a measurable orthonormal frame. The data
include an envelope on the fixed core and the decaying source on
the end, independent of the trial. No frozen operator is specified. -/
structure FilledFields (u : EndCutoffs μ P) where
  k : M → V →L[ℝ] V
  τ : M → ℝ
  ρ : M → ℝ
  forcing : M → ℝ
  ζ : ℝ → ℝ
  a : M → ℝ
  T : M → ℝ
  C : ℝ
  lower : ℝ
  kMeas : StronglyMeasurable k
  τMeas : StronglyMeasurable τ
  ρMeas : StronglyMeasurable ρ
  fMeas : StronglyMeasurable forcing
  ζcont : Continuous ζ
  switch : ∀ t, |ζ t| ≤ 1
  aPos : ∀ t, 0 < a t
  aMeas : Measurable a
  aInt : Integrable (fun t => (a t ^ 2) ^ (3/2 : ℝ)) μ
  TLp : MemLp T 2 μ
  Tpos : ∀ t, 0 ≤ T t
  Cpos : 1 ≤ C
  lowerPos : 0 < lower
  onEnd : ∀ t, t ∈ u.U 0 → ρ t = 0 ∧ k t = 0 ∧ τ t = 0
  ρpos : ∀ t, 0 ≤ ρ t
  margin : ∀ t, k t ≠ 0 → lower ≤ ρ t
  kBound : ∀ t, ‖k t‖ ≤ C
  kScale : ∀ t, ‖k t‖ ≤ C * a t
  ρScale : ∀ t, ρ t ≤ C * a t ^ 2
  kDom : ∀ t, ‖k t‖ ≤ T t
  τDom : ∀ t, |τ t| ≤ T t
  ρDom : ∀ t, ρ t ≤ T t ^ 2
  ρLin : ∀ t, ρ t ≤ T t * a t
  fDom : ∀ t, |forcing t| ≤ T t * a t

namespace FilledFields

variable (g : FilledFields u) (f : SlopeCap c V)

def trace (t : M) (z : ℝ × V) := g.τ t - f.traceLoss (g.k t) z
def drift (t : M) (z : ℝ × V) := f.drift (g.k t) z
def reaction (t : M) (z : ℝ × V) := f.H z * g.ρ t
def load (t : M) (z : ℝ × V) := g.forcing t * g.ζ (uncurry c.time (f.coord z))
def major (c : Compression) (t : M) := (c.warpMax + 1) * g.T t
def ceiling (c : Compression) := 2 * c.warpMax * g.C

omit [InnerProductSpace ℝ V] in
theorem H_pos (z : ℝ × V) : 0 < f.H z := c.hδ.trans_le (f.H_bounds z).1

theorem trace_bound (t) (z) : |g.trace f t z| ≤ 2 * g.T t := by
  unfold trace
  rw [two_mul]
  exact (abs_sub _ _).trans (add_le_add (g.τDom t) ((f.traceLoss_bound _ _).trans (g.kDom t)))

theorem zero_on_end (t : M) (ht : t ∈ u.U 0) (z : ℝ × V) :
    g.reaction f t z = 0 ∧ g.drift f t z = 0 ∧ g.trace f t z = 0 := by
  obtain ⟨hρ, hk, hτ⟩ := g.onEnd t ht
  simp [reaction,drift,trace,SlopeCap.drift,SlopeCap.traceLoss,hρ,hk,hτ]

theorem drift_support (t) (z) :
    ‖g.drift f t z‖ = 0 ∨ c.δ * g.lower ≤ g.reaction f t z := by
  by_cases h : g.k t = 0
  · left
    simp [drift, SlopeCap.drift, h]
  · exact Or.inr (mul_le_mul (f.H_bounds z).1 (g.margin _ h) g.lowerPos.le (H_pos f z).le)

theorem upper_warp (c : Compression) : c.warpMax ≤ g.ceiling c := by
  have h := c.one_le_warpMax
  unfold ceiling
  nlinarith [g.Cpos]

theorem upper_scaled (c : Compression) : c.warpMax * g.C ≤ g.ceiling c := by
  have h := c.one_le_warpMax
  have h' := g.Cpos
  unfold ceiling
  nlinarith

theorem reaction_major (t) (z) : |g.reaction f t z| ≤ g.major c t ^ 2 := by
  have hw := c.one_le_warpMax
  have h := H_pos f z
  have hρ := g.ρpos t
  rw [reaction, abs_of_nonneg (mul_nonneg h.le hρ), major, mul_pow]
  exact mul_le_mul ((f.H_bounds z).2.trans (by nlinarith)) (g.ρDom t) hρ (sq_nonneg _)

theorem reaction_linear (t) (z) :
    |g.reaction f t z| ≤ c.warpMax * (g.T t * g.a t) := by
  have h := H_pos f z
  have hρ := g.ρpos t
  rw [reaction, abs_of_nonneg (mul_nonneg h.le hρ)]
  exact mul_le_mul (f.H_bounds z).2 (g.ρLin t) hρ (zero_le_one.trans c.one_le_warpMax)

theorem load_major (t) (z) :
    |g.load f t z - g.reaction f t z| ≤ g.major c t * g.a t := by
  refine (abs_sub _ _).trans ((add_le_add (b := g.T t * g.a t) ?_ (g.reaction_linear f t z)).trans ?_)
  · rw [load, abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg _) (g.switch _)).trans (g.fDom t)
  · unfold major
    exact le_of_eq (by ring)

variable [BorelSpace M] (d : CoreBound μ P) (geom : VolumeAtlas μ P)

set_option maxHeartbeats 1100000 in
def scalar : ScalarSymbols μ V (Trials d) (2 * c.δ * c.gap) where
  a := g.a
  apos := g.aPos
  ameas := g.aMeas
  aint := g.aInt
  A x t := f.diffusion (oldFields d geom x t)
  b x t := g.drift f t (oldFields d geom x t)
  c x t := g.reaction f t (oldFields d geom x t)
  F x t := g.load f t (oldFields d geom x t)
  L := g.ceiling c
  Lpos := zero_le_one.trans (c.one_le_warpMax.trans (g.upper_warp c))
  low := c.δ * g.lower
  lowPos := mul_pos c.hδ g.lowerPos
  elliptic _ := Eventually.of_forall fun _ => f.ellipticity _
  driftBound _ := Eventually.of_forall fun t =>
    (f.drift_bound _ _).trans ((mul_le_mul_of_nonneg_left (g.kBound t)
      (zero_le_one.trans c.one_le_warpMax)).trans (g.upper_scaled c))
  support _ := Eventually.of_forall fun t => g.drift_support f t _
  sign _ := Eventually.of_forall fun t => mul_nonneg (H_pos f _).le (g.ρpos t)
  Abound _ := Eventually.of_forall fun _ =>
    (f.diffusion_bound _).trans (le_mul_of_one_le_right
      (mul_nonneg (by norm_num) (zero_le_one.trans c.one_le_warpMax)) g.Cpos)
  bbound x := by
    filter_upwards with t
    refine (f.drift_bound (g.k t) _).trans ?_
    apply (mul_le_mul_of_nonneg_left (g.kScale t) (zero_le_one.trans c.one_le_warpMax)).trans
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (g.upper_scaled c) (g.aPos t).le
  cbound x := by
    filter_upwards with t
    have h := H_pos f (oldFields d geom x t)
    rw [reaction, abs_of_nonneg (mul_nonneg h.le (g.ρpos t))]
    refine (mul_le_mul (f.H_bounds _).2 (g.ρScale t)
      (g.ρpos t) (zero_le_one.trans c.one_le_warpMax)).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (g.upper_scaled c) (sq_nonneg _)
  dom := g.major c
  domLp := g.TLp.const_mul _
  bdom x := by
    filter_upwards with t
    exact (f.drift_bound (g.k t) _).trans (mul_le_mul (le_add_of_nonneg_right zero_le_one)
      (g.kDom t) (norm_nonneg _) (by linarith [c.one_le_warpMax]))
  cdom _ := Eventually.of_forall fun t => g.reaction_major f t _
  cscaled x := by
    filter_upwards with t
    refine (g.reaction_linear f t _).trans ?_
    rw [major, mul_assoc]
    exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one)
      (mul_nonneg (g.Tpos t) (g.aPos t).le)
  fdom _ := Eventually.of_forall fun t => g.load_major f t _
  measA x v := by
    have h : Continuous (fun z : (ℝ × V) × V => f.diffusion z.1 z.2) :=
      (f.diffusion_cont.comp continuous_fst).clm_apply continuous_snd
    exact (h.comp_stronglyMeasurable ((oldFields_meas d geom x).prodMk
      (Lp.stronglyMeasurable v))).aestronglyMeasurable
  measb x := (f.drift_cont.comp_stronglyMeasurable
    (g.kMeas.prodMk (oldFields_meas d geom x))).aestronglyMeasurable
  measc x := ((f.H_cont.comp_stronglyMeasurable
    (oldFields_meas d geom x)).mul g.ρMeas).aestronglyMeasurable
  measf x := (g.fMeas.mul ((g.ζcont.comp
    (c.continuous_time.comp f.coord_cont)).comp_stronglyMeasurable
    (oldFields_meas d geom x))).aestronglyMeasurable

def graph : GraphSymbols d u where
  trace x t := g.trace f t (updatedFields d x t)
  row x t := f.row (updatedFields d x t)
  dom t := 2 * g.T t
  domLp := g.TLp.const_mul _
  L := c.P / c.y₀
  nonneg := div_nonneg ((c.hp 0).1.trans (c.hp 0).2) c.hy.le
  traceBound _ := Eventually.of_forall fun t => by
    rw [Real.norm_eq_abs]
    exact g.trace_bound f t _
  traceMeas x := (g.τMeas.sub (f.traceLoss_cont.comp_stronglyMeasurable
    (g.kMeas.prodMk (updatedFields_meas d x)))).aestronglyMeasurable
  traceEnd _ := Eventually.of_forall fun t ht => (g.zero_on_end f t ht _).2.2
  rowBound _ := Eventually.of_forall fun _ => f.row_bound _
  rowMeas x v := by
    have h : Continuous (fun z : (ℝ × V) × V => f.row z.1 z.2) :=
      (f.row_cont.comp continuous_fst).clm_apply continuous_snd
    exact (h.comp_stronglyMeasurable ((updatedFields_meas d x).prodMk
      (Lp.stronglyMeasurable v))).aestronglyMeasurable

def argument (z : ↥(energySpace μ P)) (h : Heights d) (t : M) : ℝ × V :=
  (1 + d.values z t, (heightScalar d.values h).val t)

def firstEq (z : ↥(energySpace μ P)) (h : Heights d) (y : ↥(energySpace μ P)) (t : M) : ℝ :=
  let x := argument d z h t
  inner ℝ (f.diffusion x (z.val t) + x.1 • g.drift f t x) (y.val t) +
    (g.reaction f t x * x.1 - g.load f t x) * d.values y t

def secondEq (z : ↥(energySpace μ P)) (h k : Heights d) (t : M) : ℝ :=
  let x := argument d z h t
  inner ℝ (c.profile.jet x.1 (heightJet d h t)) (heightJet d k t) -
    (g.trace f t x - f.row x (z.val t)) * heightObservation d.values k t

omit [BorelSpace M] in
theorem fluxInt (c : Compression) (z : ↥(energySpace μ P)) (h k : Heights d) :
    Integrable (fun t => inner ℝ (c.profile.jet (1 + d.values z t) (heightJet d h t))
      (heightJet d k t)) μ := by
  obtain ⟨J, _, hJ⟩ := jetOperator d.values (energySpace μ P).subtypeL (fun _ => rfl)
  let j := fun t => c.profile.jet (1 + d.values z t) (J h t)
  have hm : AEStronglyMeasurable j μ :=
    (c.profile.continuous_jet.comp_stronglyMeasurable
      (((Lp.stronglyMeasurable (d.values z)).const_add 1).prodMk
        (Lp.stronglyMeasurable (J h)))).aestronglyMeasurable
  have hj : MemLp j 2 μ := by
    apply (Lp.memLp (J h)).of_le_mul (c := c.profile.L) hm
    filter_upwards with t
    simpa only [j, c.profile.jetZero, sub_zero] using
      (c.profile.jetBounds (1 + d.values z t) (J h t) 0).2
  refine (L2.integrable_inner (𝕜 := ℝ) (hj.toLp j) (J k)).congr ?_
  filter_upwards [hj.coeFn_toLp, hJ h, hJ k] with t ht hh hk
  rw [ht]
  unfold j
  rw [hh,hk]
  rfl

omit [BorelSpace M] in
set_option backward.isDefEq.respectTransparency false in
theorem graphLocal :
    LocalEvaluation (updatedFields d) (g.graph f d).trace ∧
    ∀ v, LocalEvaluation (updatedFields d) (fun x t => (g.graph f d).row x t v) := by
  constructor
  · intro t
    refine ⟨g.trace f t, ?_, fun _ => rfl⟩
    have hh : Continuous (fun z : ℝ × V => (g.k t, z)) :=
      continuous_const.prodMk continuous_id
    unfold trace
    have hc := f.traceLoss_cont.comp hh
    simp only [Function.comp_def, Function.uncurry] at hc
    exact continuous_const.sub hc
  · intro v t
    exact ⟨fun w => f.row w v, f.row_cont.clm_apply continuous_const, fun _ => rfl⟩

omit [BorelSpace M] in
theorem sourceInt (z : ↥(energySpace μ P)) (h k : Heights d) :
    Integrable (fun t => (g.trace f t (argument d z h t) -
      f.row (argument d z h t) (z.val t)) * heightObservation d.values k t) μ := by
  obtain ⟨hT, hD⟩ := g.graphLocal f d
  obtain ⟨b, _, _, hb, _⟩ := (g.graph f d).source ((g.graph f d).stableOfLocal hT hD)
  refine (L2.integrable_inner (𝕜 := ℝ) (b ((0,h),z)) (heightObservation d.values k)).congr ?_
  filter_upwards [hb (0,h) z] with t ht
  rw [ht, Real.inner_apply]
  rfl

set_option maxHeartbeats 850000 in
theorem scalarLocal :
    let s := g.scalar f d geom
    (∀ v, LocalEvaluation (oldFields d geom) (fun x t => s.A x t v)) ∧
    LocalEvaluation (oldFields d geom) s.b ∧
    LocalEvaluation (oldFields d geom) s.c ∧
    LocalEvaluation (oldFields d geom) s.F := by
  intro s
  refine ⟨?_,?_,?_,?_⟩
  · intro v t
    exact ⟨fun z => f.diffusion z v, f.diffusion_cont.clm_apply continuous_const, fun _ => rfl⟩
  · intro t
    refine ⟨g.drift f t, ?_, fun _ => rfl⟩
    have hh : Continuous (fun z : ℝ × V => (g.k t, z)) :=
      continuous_const.prodMk continuous_id
    have hc := f.drift_cont.comp hh
    simp only [Function.comp_def, Function.uncurry] at hc
    exact hc
  · intro t
    exact ⟨g.reaction f t, f.H_cont.mul continuous_const, fun _ => rfl⟩
  · intro t
    refine ⟨g.load f t, ?_, fun _ => rfl⟩
    have hc := g.ζcont.comp (c.continuous_time.comp f.coord_cont)
    simp only [Function.comp_def] at hc
    exact continuous_const.mul hc

set_option maxHeartbeats 1000000 in
theorem first_congr (q : Lp ℝ 2 μ) (z : ↥(energySpace μ P)) (h : Heights d)
    (hq : (q : M → ℝ) =ᵐ[μ] fun t => Real.sqrt (geom.w t) * d.values z t)
    (y : ↥(energySpace μ P)) :
    scalarResidual d (g.scalar f d geom) (q,h) z y =ᵐ[μ] g.firstEq f d z h y := by
  filter_upwards [readScalar_eq geom (d.values z) q hq] with t ht
  have he : oldFields d geom (q,h) t = argument d z h t := by
    exact Prod.ext ht rfl
  simp only [scalarResidual, scalar, firstEq, he, argument]

set_option maxHeartbeats 1500000 in
/-- Existence for the capped equations on a connected end with the
actual diffusion, tilt drift, reaction, forcing switch, trace and
gradient correction. Both residuals are integrable and vanish after
integration. All data bounds are independent of the trial. -/
theorem cappedPair [CompleteSpace V] [T2Space M] [IsManifold 𝓘(ℝ, Chart3) 1 M]
    [PreconnectedSpace M] (a : LocalGeometry μ P) (r : EuclideanEnd μ P) :
    ∃ (z : ↥(energySpace μ P)) (h : Heights (a.bound r)),
      (∀ y, Integrable (g.firstEq f (a.bound r) z h y) μ ∧
        (∫ t, g.firstEq f (a.bound r) z h y t ∂μ) = 0) ∧
      (∀ k, Integrable (g.secondEq f (a.bound r) z h k) μ ∧
        (∫ t, g.secondEq f (a.bound r) z h k t ∂μ) = 0) := by
  let d := a.bound r
  let geom := a.atlas r
  obtain ⟨hA, hb, hc, hf⟩ := g.scalarLocal f d geom
  obtain ⟨hT, hD⟩ := g.graphLocal f d
  have hel : 0 < 2 * c.δ * c.gap := mul_pos (mul_pos (by norm_num) c.hδ) c.gap_pos
  obtain ⟨q, z, h, hq, hz, hh⟩ := c.coupledWithRadialFlux a r u
    (g.scalar f d geom) (g.graph f d) hel hA hb hc hf hT hD (by
      intro x
      filter_upwards with t
      intro ht
      have ht' := g.zero_on_end f t ht (oldFields d geom x t)
      exact ⟨ht'.1, ht'.2.1⟩)
  refine ⟨z, h, ?_, ?_⟩
  · intro y
    have he := g.first_congr f d geom q z h hq y
    exact ⟨(hz y).1.congr he, (integral_congr_ae he.symm).trans (hz y).2⟩
  · intro k
    have hi := fluxInt d c z h k
    have hj := g.sourceInt f d z h k
    refine ⟨hi.sub hj, ?_⟩
    exact (integral_sub hi hj).trans (sub_eq_zero.mpr (hh k))

end FilledFields
end
end Penrose.Sobolev

open Set
namespace Penrose.Sobolev

noncomputable def negProfile (δ z : ℝ) : ℝ := -(max (-(1 + z)) 0 / (δ + max (-(1 + z)) 0)) ^ 2

theorem negProfile_zero (δ : ℝ) : negProfile δ 0 = 0 := by norm_num [negProfile]

private theorem negProfile_hasDerivAt (δ : ℝ) (hδ : 0 < δ) (z : ℝ) :
    HasDerivAt (negProfile δ) (2 * δ * max (-(1 + z)) 0 / (δ + max (-(1 + z)) 0)^3) z := by
  let a (u : ℝ) := -(1 + u)
  let g (u : ℝ) := 2 * δ * max (a u) 0 / (δ + max (a u) 0)^3
  change HasDerivAt (negProfile δ) (g z) z
  have leftEq (u : ℝ) (hu : u ∈ Iic (-1 : ℝ)) : negProfile δ u = -(a u / (δ + a u)) ^ 2 := by
    have : 0 ≤ a u := by dsimp [a]; linarith [mem_Iic.mp hu]
    change -(max (a u) 0 / (δ + max (a u) 0)) ^ 2 = _
    rw [max_eq_left this]
  have rightEq (u : ℝ) (hu : u ∈ Ici (-1 : ℝ)) : negProfile δ u = 0 := by
    have : -(1 + u) ≤ 0 := by linarith [mem_Ici.mp hu]
    rw [negProfile, max_eq_right this]
    simp
  have leftH (hz : z ≤ -1) : HasDerivWithinAt (negProfile δ) (g z) (Iic (-1)) z := by
    have ha : 0 ≤ a z := by dsimp [a]; linarith
    have hden : δ + a z ≠ 0 := ne_of_gt (add_pos_of_pos_of_nonneg hδ ha)
    have da : HasDerivAt a (-1) z := ((hasDerivAt_id z).const_add 1).neg
    have dq := (((da.div (da.const_add δ) hden).pow 2).neg)
    have dg : HasDerivAt (fun u => -(a u / (δ + a u)) ^ 2) (g z) z := by
      convert dq using 1
      dsimp [g]
      rw [max_eq_left ha]
      field_simp
      ring
    exact dg.hasDerivWithinAt.congr leftEq (leftEq z hz)
  have rightH (hz : -1 ≤ z) : HasDerivWithinAt (negProfile δ) (g z) (Ici (-1)) z := by
    have ha : a z ≤ 0 := by dsimp [a]; linarith
    have dg : g z = 0 := by simp [g, max_eq_right ha]
    rw [dg]
    exact (hasDerivAt_const z (0 : ℝ)).hasDerivWithinAt.congr rightEq (rightEq z hz)
  rcases lt_trichotomy z (-1) with h | h | h
  · exact (leftH h.le).hasDerivAt (Iic_mem_nhds h)
  · simpa only [Iic_union_Ici, hasDerivWithinAt_univ] using (leftH h.le).union (rightH h.ge)
  · exact (rightH h.le).hasDerivAt (Ici_mem_nhds h)

theorem negProfile_deriv (δ : ℝ) (hδ : 0 < δ) (z : ℝ) :
    deriv (negProfile δ) z = 2 * δ * max (-(1 + z)) 0 / (δ + max (-(1 + z)) 0)^3 :=
  (negProfile_hasDerivAt δ hδ z).deriv

theorem negProfile_smooth (δ : ℝ) (hδ : 0 < δ) : ContDiff ℝ 1 (negProfile δ) := by
  apply contDiff_one_iff_deriv.mpr
  refine ⟨fun z => (negProfile_hasDerivAt δ hδ z).differentiableAt, ?_⟩
  rw [show deriv (negProfile δ) = _ from funext (negProfile_deriv δ hδ)]
  exact Continuous.div (by fun_prop) (by fun_prop) (fun z => by positivity)

end Penrose.Sobolev

namespace Penrose.Sobolev

/-- Absorb a possibly negative mixed inner product into the coercive term and the source. -/
theorem signAbsorb {V : Type*} [SeminormedAddCommGroup V] [InnerProductSpace ℝ V]
    (A : V →L[ℝ] V) (b v : V) (ell δ Y d B : ℝ)
    (hell : 0 < ell) (hδ : 0 < δ) (hd : 0 ≤ d) (hdY : Y ^ 2 * d ≤ 2 * δ)
    (hB : ‖b‖ ≤ B) (ha : ell * ‖v‖ ^ 2 ≤ inner ℝ (A v) v) :
    0 ≤ inner ℝ (A v + Y • b) (d • v) + δ * (B ^ 2 / ell) := by
  have hcross : -(|Y| * (B * ‖v‖)) ≤ Y * inner ℝ b v := calc
    _ ≤ -|Y * inner ℝ b v| := by
      rw [abs_mul]
      apply neg_le_neg
      exact mul_le_mul_of_nonneg_left ((abs_real_inner_le_norm b v).trans
        (mul_le_mul_of_nonneg_right hB (norm_nonneg _))) (abs_nonneg _)
    _ ≤ _ := neg_abs_le _
  have hmain := mul_le_mul_of_nonneg_left (add_le_add ha hcross) hd
  have hbudget := mul_le_mul_of_nonneg_right hdY (sq_nonneg B)
  have hsquare := mul_nonneg hd (sq_nonneg (2 * ell * ‖v‖ - |Y| * B))
  rw [real_inner_smul_right, inner_add_left, real_inner_smul_left]
  apply nonneg_of_mul_nonneg_left (b := ell) _ hell
  rw [add_mul, mul_assoc δ, div_mul_cancel₀ _ hell.ne']
  have habs : |Y| ^ 2 * d * B ^ 2 = Y ^ 2 * d * B ^ 2 := by rw [sq_abs]
  nlinarith only [mul_le_mul_of_nonneg_right hmain hell.le, hsquare, hbudget, habs,
    mul_nonneg hδ.le (sq_nonneg B)]

end Penrose.Sobolev

open MeasureTheory Filter Topology

namespace Penrose.Sobolev

/-- A nonnegative density vanishes if tests of zero integral dominate it up to
arbitrarily small multiples of a single integrable error. -/
theorem zeroByTests {M : Type*} [MeasurableSpace M] {μ : Measure M}
    (U E : M → ℝ) (hU : AEStronglyMeasurable U μ) (hn : ∀ᵐ t ∂μ, 0 ≤ U t)
    (hE : Integrable E μ)
    (htest : ∀ δ : ℝ, 0 < δ → δ ≤ 1 → ∃ F : M → ℝ,
      Integrable F μ ∧ (∫ t, F t ∂μ) = 0 ∧ ∀ᵐ t ∂μ, U t ≤ F t + δ * E t) :
    ∀ᵐ t ∂μ, U t = 0 := by
  obtain ⟨F, hF, _, hbound⟩ := htest 1 zero_lt_one le_rfl
  have hint : Integrable U μ :=
    (hF.add hE).mono_nonneg hU hn (by simpa only [one_mul, Pi.add_apply] using hbound)
  have hδ (δ : ℝ) (hpos : 0 < δ) (hone : δ ≤ 1) :
      (∫ t, U t ∂μ) ≤ δ * ∫ t, E t ∂μ := by
    obtain ⟨G, hG, hzero, hdom⟩ := htest δ hpos hone
    calc
      (∫ t, U t ∂μ) ≤ ∫ t, G t + δ * E t ∂μ :=
        integral_mono_ae hint (hG.add (hE.const_mul δ)) hdom
      _ = _ := by rw [integral_add hG (hE.const_mul δ), hzero, zero_add, integral_const_mul]
  apply (integral_eq_zero_iff_of_nonneg_ae hn hint).mp
  apply le_antisymm _ (integral_nonneg_of_ae hn)
  have hlim : Tendsto (fun n : ℕ => (1 / ((n : ℝ) + 1)) * ∫ t, E t ∂μ) atTop (𝓝 0) := by
    simpa only [zero_mul] using
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).mul_const (∫ t, E t ∂μ)
  apply ge_of_tendsto hlim
  apply Eventually.of_forall
  intro n
  apply hδ _ (by positivity)
  rw [div_le_one (by positivity)]
  exact le_add_of_nonneg_left (Nat.cast_nonneg n)

end Penrose.Sobolev
namespace Penrose.Sobolev
open MeasureTheory Filter Function Set Penrose.Rellich
open scoped Topology ENNReal Manifold ContDiff
noncomputable section

theorem negProfile_sign {δ : ℝ} (hδ : 0 < δ) (z : ℝ) : negProfile δ z ≤ 0 ∧
    (negProfile δ z = 0 ↔ 0 ≤ 1 + z) := by
  unfold negProfile
  have h : 0 < δ + max (-(1+z)) 0 := add_pos_of_pos_of_nonneg hδ (le_max_right _ _)
  refine ⟨neg_nonpos.mpr (sq_nonneg _), ?_⟩
  rw [neg_eq_zero, sq_eq_zero_iff, div_eq_zero_iff, or_iff_left h.ne']
  exact ⟨fun he => neg_nonpos.mp ((le_max_left _ _).trans he.le),
    fun hz => max_eq_right (neg_nonpos.mpr hz)⟩

theorem negProfile_order {δ : ℝ} (hδ : 0 < δ) (h₁ : δ ≤ 1) (z : ℝ) :
    negProfile δ z ≤ negProfile 1 z := by
  let a := max (-(1+z)) 0
  have ha : 0 ≤ a := le_max_right _ _
  apply neg_le_neg
  exact pow_le_pow_left₀ (show 0 ≤ a / (1+a) by positivity)
    (div_le_div_of_nonneg_left ha (by positivity) (add_le_add_left h₁ _)) _

theorem negProfile_slopes {δ : ℝ} (hδ : 0 < δ) (z : ℝ) :
    0 ≤ deriv (negProfile δ) z ∧ |deriv (negProfile δ) z| ≤ 2 / δ ∧
    (1+z)^2 * deriv (negProfile δ) z ≤ 2*δ ∧
    (0 ≤ 1+z → deriv (negProfile δ) z = 0) := by
  rw [negProfile_deriv δ hδ z]
  let a := max (-(1+z)) 0
  have ha : 0 ≤ a := le_max_right _ _
  have h : 0 < δ+a := by positivity
  have hp : 0 ≤ 2*δ*a/(δ+a)^3 := by positivity
  refine ⟨hp,?_,?_,?_⟩
  · rw [abs_of_nonneg hp, div_le_div_iff₀ (pow_pos h 3) hδ]
    change 2*δ*a*δ ≤ 2*(δ+a)^3
    calc
      _ ≤ 2 * (δ+a) * (δ+a) * (δ+a) := by gcongr <;> linarith
      _ = _ := by ring
  · by_cases hz : 0 ≤ 1+z
    · simp only [max_eq_right (neg_nonpos.mpr hz), mul_zero, zero_div]
      positivity
    · change _ * (2*δ*a/(δ+a)^3) ≤ 2*δ
      have he : (1+z)^2 = a^2 := by
        simp only [a, max_eq_left (neg_nonneg.mpr (le_of_not_ge hz)), neg_sq]
      rw [he, ← mul_div_assoc, div_le_iff₀ (pow_pos h 3)]
      exact le_trans (le_of_eq (show a^2*(2*δ*a) = 2*δ*a^3 by ring))
        (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ha (le_add_of_nonneg_left hδ.le) 3)
          (by positivity))
  · intro hz
    rw [max_eq_right (neg_nonpos.mpr hz),mul_zero,zero_div]

variable {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

private theorem negReaction {C : ℝ} (hC : 0 ≤ C) (z : ℝ) :
    0 ≤ C * (1+z) * negProfile 1 z := by
  rcases le_total 0 (1+z) with h|h
  · rw [(negProfile_sign zero_lt_one z).2.mpr h, mul_zero]
  · exact mul_nonneg_of_nonpos_of_nonpos (mul_nonpos_of_nonneg_of_nonpos hC h)
      (negProfile_sign zero_lt_one z).1

private theorem negCompare (A : V →L[ℝ] V) (b v : V) (ell δ z C F B : ℝ)
    (hell : 0 < ell) (hδ : 0 < δ) (h₁ : δ ≤ 1) (hB : ‖b‖ ≤ B)
    (hC : 0 ≤ C) (hF : 0 ≤ F)
    (ha : ell * ‖v‖^2 ≤ inner ℝ (A v) v) :
    C * (1+z) * negProfile 1 z ≤
    inner ℝ (A v + (1+z) • b) (deriv (negProfile δ) z • v) +
      (C*(1+z)-F) * negProfile δ z + δ * (B^2 / ell) := by
  obtain ⟨hd,_,hdY,_⟩ := negProfile_slopes hδ z
  have h := signAbsorb A b v ell δ (1+z) _ B hell hδ hd hdY hB ha
  have hc : C * (1 + z) * negProfile 1 z ≤ C * (1 + z) * negProfile δ z := by
    rcases le_total 0 (1+z) with hz|hz
    · rw [(negProfile_sign zero_lt_one z).2.mpr hz, (negProfile_sign hδ z).2.mpr hz]
    exact mul_le_mul_of_nonpos_left (negProfile_order hδ h₁ z)
      (mul_nonpos_of_nonneg_of_nonpos hC hz)
  linarith only [h,hc,mul_nonpos_of_nonneg_of_nonpos hF (negProfile_sign hδ z).1]

private theorem negFinal (A : V →L[ℝ] V) (b v : V) (ell z C F : ℝ)
    (hell : 0 < ell) (hC : 0 ≤ C) (hF : 0 ≤ F)
    (ha : ell * ‖v‖^2 ≤ inner ℝ (A v) v)
    (hs : ‖b‖ = 0 ∨ 0 < C)
    (hu : C * (1+z) * negProfile 1 z = 0) :
    ell/2 * ‖deriv (negProfile 1) z • v‖^2 ≤
    inner ℝ (A v + (1+z) • b) (deriv (negProfile 1) z • v) +
      (C*(1+z)-F) * negProfile 1 z := by
  obtain ⟨hd, hdb, _, hd₀⟩ := negProfile_slopes zero_lt_one z
  rcases le_or_gt 0 (1+z) with hz|hz
  · rw [hd₀ hz, (negProfile_sign zero_lt_one z).2.mpr hz]
    simp
  have hb : b = 0 := by
    rcases hs with h|h
    · exact norm_eq_zero.mp h
    have hn := mt (negProfile_sign zero_lt_one z).2.mp hz.not_ge
    exact False.elim ((mul_ne_zero (mul_ne_zero h.ne' hz.ne) hn) hu)
  rw [hb,smul_zero,add_zero,real_inner_smul_right,norm_smul,Real.norm_eq_abs,abs_of_nonneg hd,
    mul_pow]
  rw [abs_of_nonneg hd, div_one] at hdb
  have h₀ := mul_nonneg_of_nonpos_of_nonpos
    (sub_nonpos.mpr ((mul_nonpos_of_nonneg_of_nonpos hC hz.le).trans hF))
    (negProfile_sign zero_lt_one z).1
  have h₁ := mul_le_mul_of_nonneg_left ha hd
  have h₂ := mul_nonneg (mul_nonneg hell.le (sq_nonneg ‖v‖))
    (mul_nonneg hd (sub_nonneg.mpr hdb))
  linarith only [h₀,h₁,h₂]

variable {M : Type} [TopologicalSpace M] [ChartedSpace Chart3 M]
  [MeasurableSpace M] {μ : Measure M} {P : CovectorFrame M V}

theorem CoreBound.negativeTest (d : CoreBound μ P) (z : ↥(energySpace μ P))
    {δ : ℝ} (hδ : 0 < δ) :
    ∃ y : ↥(energySpace μ P), (∀ᵐ t ∂μ, d.values y t = negProfile δ (d.values z t)) ∧
      ∀ᵐ t ∂μ, y.val t = deriv (negProfile δ) (d.values z t) • z.val t := by
  obtain ⟨a,b,hab,ha,hb⟩ := closedGradient_comp (d.value_mem z) (negProfile δ)
    (show 0 ≤ 2/δ by positivity) (negProfile_smooth δ hδ) (negProfile_zero δ)
    (fun t => (negProfile_slopes hδ t).2.1)
  let y : ↥(energySpace μ P) := ⟨a, memEnergyOfPair hab⟩
  have h : d.values y = b := d.value_eq _ _ hab
  exact ⟨y, by rw [h]; exact hb, ha⟩

set_option maxHeartbeats 1000000 in
/-- Positivity in the weak, shifted scalar equation. The drift may
be large. A unit profile survives every small-scale test, first
annihilating the reaction on the negative set, then the energy of
the unit test. No lower bound on the external forcing is used. -/
theorem nonnegativeShift (d : CoreBound μ P) (z : ↥(energySpace μ P))
    (A : M → V →L[ℝ] V) (b : M → V) (C F B : M → ℝ)
    {ell : ℝ} (hell : 0 < ell) (hB : MemLp B 2 μ) (hb : ∀ t, ‖b t‖ ≤ B t)
    (hc : StronglyMeasurable C) (hC : ∀ t, 0 ≤ C t) (hF : ∀ t, 0 ≤ F t)
    (hs : ∀ t, ‖b t‖ = 0 ∨ 0 < C t)
    (ha : ∀ t v, ell * ‖v‖^2 ≤ inner ℝ (A t v) v)
    (hsol : ∀ y : ↥(energySpace μ P),
      let R := fun t => inner ℝ (A t (z.val t) + (1 + d.values z t) • b t) (y.val t) +
        (C t * (1 + d.values z t) - F t) * d.values y t
      Integrable R μ ∧ (∫ t, R t ∂μ) = 0) :
    ∀ᵐ t ∂μ, 0 ≤ 1 + d.values z t := by
  let U := fun t => C t * (1 + d.values z t) * negProfile 1 (d.values z t)
  have hm : AEStronglyMeasurable U μ := by
    have hv := Lp.stronglyMeasurable (d.values z)
    have hp := (negProfile_smooth 1 zero_lt_one).continuous.comp_stronglyMeasurable hv
    exact ((hc.mul (hv.const_add 1)).mul hp).aestronglyMeasurable
  have hz : ∀ᵐ t ∂μ, U t = 0 := by
    refine zeroByTests U (fun t => B t ^ 2 / ell) hm
      (Eventually.of_forall fun t => negReaction (hC t) _)
      (hB.integrable_sq.div_const ell) ?_
    intro δ hδ h₁
    obtain ⟨y,hy,hdy⟩ := d.negativeTest z hδ
    refine ⟨_, (hsol y).1, (hsol y).2, ?_⟩
    filter_upwards [hy,hdy] with t ht hd
    rw [ht,hd]
    exact negCompare _ _ _ ell δ _ _ _ _ hell hδ h₁ (hb t) (hC t) (hF t) (ha t _)
  obtain ⟨y,hy,hdy⟩ := d.negativeTest z zero_lt_one
  obtain ⟨hint, heq⟩ := CoreBound.energy_identity y
  have hi : (∫ t, ell/2 * ‖y.val t‖^2 ∂μ) ≤ 0 := by
    refine (integral_mono_ae (hint.const_mul _) (hsol y).1 ?_).trans_eq (hsol y).2
    filter_upwards [hz, hy, hdy] with t h₀ ht hd
    rw [ht,hd]
    exact negFinal _ _ _ ell _ _ _ hell (hC t) (hF t) (ha t _) (hs t) h₀
  rw [integral_const_mul, heq] at hi
  have hy₀ : y = 0 := by
    by_contra hne
    exact (mul_pos (by positivity : 0 < ell/2) (pow_pos (norm_pos_iff.mpr hne) 2)).not_ge hi
  rw [hy₀,map_zero] at hy
  filter_upwards [hy,Lp.coeFn_zero ℝ 6 μ] with t ht h₀
  exact (negProfile_sign zero_lt_one _).2.mp (ht.symm.trans h₀)

namespace FilledFields
variable {c : Compression} {u : EndCutoffs μ P} (g : FilledFields u) (f : SlopeCap c V)

set_option maxHeartbeats 850000 in
/-- Every weak pair has nonnegative scalar when the prepared load
and switch are nonnegative. This holds before local regularity. -/
theorem sign (d : CoreBound μ P) (z : ↥(energySpace μ P)) (h : Heights d)
    (hf : ∀ t, 0 ≤ g.forcing t) (hζ : ∀ t, 0 ≤ g.ζ t)
    (hz : ∀ y, Integrable (g.firstEq f d z h y) μ ∧
      (∫ t, g.firstEq f d z h y t ∂μ) = 0) :
    ∀ᵐ t ∂μ, 0 ≤ 1 + d.values z t := by
  let x := argument d z h
  have hx : StronglyMeasurable x := updatedFields_meas d ((0,h),z)
  have hel : 0 < 2 * c.δ * c.gap := mul_pos (mul_pos (by norm_num) c.hδ) c.gap_pos
  refine nonnegativeShift d z (fun t => f.diffusion (x t))
    (fun t => g.drift f t (x t)) (fun t => g.reaction f t (x t))
    (fun t => g.load f t (x t)) (fun t => c.warpMax * g.T t) hel (g.TLp.const_mul _)
    ?_ ?_ ?_ ?_ ?_ (fun t => f.ellipticity (x t)) hz
  · intro t
    exact (f.drift_bound _ _).trans (mul_le_mul_of_nonneg_left (g.kDom t)
      (zero_le_one.trans c.one_le_warpMax))
  · exact (f.H_cont.comp_stronglyMeasurable hx).mul g.ρMeas
  · exact fun t => mul_nonneg (H_pos f _).le (g.ρpos t)
  · exact fun t => mul_nonneg (hf t) (hζ _)
  · intro t
    exact (g.drift_support f t (x t)).imp_right
      ((mul_pos c.hδ g.lowerPos).trans_le)

theorem nonnegativeCappedPair [BorelSpace M] [CompleteSpace V] [T2Space M]
    [IsManifold 𝓘(ℝ, Chart3) 1 M] [PreconnectedSpace M]
    (a : LocalGeometry μ P) (r : EuclideanEnd μ P)
    (hf : ∀ t, 0 ≤ g.forcing t) (hζ : ∀ t, 0 ≤ g.ζ t) :
    ∃ (z : ↥(energySpace μ P)) (h : Heights (a.bound r)),
      (∀ᵐ t ∂μ, 0 ≤ 1 + (a.bound r).values z t) ∧
      (∀ y, Integrable (g.firstEq f (a.bound r) z h y) μ ∧
        (∫ t, g.firstEq f (a.bound r) z h y t ∂μ) = 0) ∧
      (∀ k, Integrable (g.secondEq f (a.bound r) z h k) μ ∧
        (∫ t, g.secondEq f (a.bound r) z h k t ∂μ) = 0) := by
  obtain ⟨z,h,hz,hh⟩ := g.cappedPair f a r
  exact ⟨z,h,g.sign f _ z h hf hζ hz,hz,hh⟩

end FilledFields
end
end Penrose.Sobolev

namespace Penrose.Sobolev

noncomputable def levelProfile (a s z : ℝ) : ℝ := -s * negProfile (s / a) (-z / a)

theorem levelProfile_data (a s : ℝ) (ha : 1 ≤ a) (hs : 0 < s) :
    ContDiff ℝ 1 (levelProfile a s) ∧ levelProfile a s 0 = 0 ∧ ∀ z : ℝ,
    (0 ≤ deriv (levelProfile a s) z ∧ deriv (levelProfile a s) z ≤ 2) ∧
    (z ≤ a → levelProfile a s z = 0 ∧ deriv (levelProfile a s) z = 0) ∧
    (a < z → 0 ≤ levelProfile a s z ∧ levelProfile a s z ≤ z) ∧
    (a + s < z → s / 4 ≤ levelProfile a s z) := by
  have ha' : 0 < a := by linarith
  have hδ := div_pos hs ha'
  have smooth := negProfile_smooth (s / a) hδ
  have inner : ContDiff ℝ 1 (fun z : ℝ => -z / a) := contDiff_id.neg.div_const a
  refine ⟨contDiff_const.mul (smooth.comp inner), ?_, ?_⟩
  · simp [levelProfile, negProfile_zero]
  intro z
  let r := max (z - a) 0
  have hr : 0 ≤ r := le_max_right _ _
  have hden : 0 < s + r := by linarith
  have harg : max (-(1 + -z / a)) 0 = r / a := by
    rw [show -(1 + -z / a) = (z - a) / a by field_simp; ring]
    rcases le_total z a with hz | hz
    · simp [r, max_eq_right (sub_nonpos.mpr hz), max_eq_right (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hz) ha'.le)]
    · simp [r, max_eq_left (sub_nonneg.mpr hz), max_eq_left (div_nonneg (sub_nonneg.mpr hz) ha'.le)]
  have hv : levelProfile a s z = s * (r / (s + r)) ^ 2 := by
    rw [levelProfile, negProfile, harg, ← add_div]
    field_simp
  have dh : HasDerivAt (fun u : ℝ => -u / a) (-1 / a) z := (hasDerivAt_id z).neg.div_const a
  have dn := (smooth.differentiable (by norm_num) (-z / a)).hasDerivAt
  have hd : deriv (levelProfile a s) z = 2 * s ^ 2 * r / (s + r) ^ 3 := by
    rw [show deriv (levelProfile a s) z = _ from ((dn.comp z dh).const_mul (-s)).deriv,
      negProfile_deriv _ hδ, harg, ← add_div]
    field_simp
  rw [hd, hv]
  constructor
  · refine ⟨by positivity, (div_le_iff₀ (pow_pos hden 3)).mpr ?_⟩
    nlinarith [mul_nonneg (sq_nonneg s) hr, mul_nonneg (sq_nonneg r) hs.le,
      pow_nonneg hs.le 3, pow_nonneg hr 3]
  constructor
  · intro hz
    simp [r, max_eq_right (sub_nonpos.mpr hz)]
  constructor
  · intro hz
    have hrz : r = z - a := max_eq_left (sub_nonneg.mpr hz.le)
    refine ⟨by positivity, ?_⟩
    rw [div_pow, ← mul_div_assoc]
    apply (div_le_iff₀ (sq_pos_of_pos hden)).mpr
    have he : r * (s + r)^2 - s * r^2 = r * s^2 + s * r^2 + r^3 := by ring
    have hle : s * r ^ 2 ≤ r * (s + r)^2 := by linarith [show 0 ≤ r * s^2 + s * r^2 + r^3 by positivity]
    exact hle.trans (mul_le_mul_of_nonneg_right (by linarith) (sq_nonneg _))
  · intro hz
    have hrz : r = z - a := max_eq_left (by linarith)
    have hratio : (1 / 2 : ℝ) ≤ r / (s + r) := (le_div_iff₀ hden).mpr (by linarith)
    have hsq := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1 / 2) hratio 2
    linarith [mul_le_mul_of_nonneg_left hsq hs.le]

end Penrose.Sobolev

namespace Penrose.Sobolev

/-- Coercivity after testing above level one, including the drift and source contributions. -/
theorem levelAbsorb {V : Type*} [SeminormedAddCommGroup V] [InnerProductSpace ℝ V]
    (A : V →L[ℝ] V) (b v : V) (ell z d T C F B L : ℝ)
    (hell : 0 < ell) (hz : 1 ≤ z) (hd : 0 ≤ d) (hd' : d ≤ 2)
    (hT : 0 ≤ T) (hT' : T ≤ z) (hC : 0 ≤ C) (hF : F ≤ L) (hL : 0 ≤ L)
    (hB : ‖b‖ ≤ B) (ha : ell * ‖v‖ ^ 2 ≤ inner ℝ (A v) v) :
    ell / 4 * ‖d • v‖ ^ 2 ≤ inner ℝ (A v + (1 + z) • b) (d • v) +
      (C * (1 + z) - F) * T + (L + 4 * B ^ 2 / ell) * z ^ 2 := by
  have hz₀ : 0 ≤ z := zero_le_one.trans hz
  have hz₁ : 0 ≤ 1 + z := by positivity
  have hBn := (norm_nonneg b).trans hB
  have hinner : -(B * ‖v‖) ≤ inner ℝ b v := by
    apply le_trans _ (neg_abs_le _)
    exact neg_le_neg ((abs_real_inner_le_norm b v).trans
      (mul_le_mul_of_nonneg_right hB (norm_nonneg _)))
  have hcross : -(2 * z * B * ‖v‖) ≤ (1 + z) * inner ℝ b v := by
    have hmul := mul_le_mul_of_nonneg_left hinner hz₁
    have hcap := mul_le_mul_of_nonneg_right (show 1 + z ≤ 2 * z by linarith)
      (mul_nonneg hBn (norm_nonneg v))
    linarith
  have hsquare := sq_nonneg (ell * ‖v‖ - 2 * z * B)
  have hyoung : ell / 2 * ‖v‖ ^ 2 ≤ inner ℝ (A v) v + (1 + z) * inner ℝ b v +
      2 * z ^ 2 * B ^ 2 / ell := by
    apply (mul_le_mul_iff_of_pos_right hell).mp
    rw [add_mul, div_mul_cancel₀ _ hell.ne']
    nlinarith only [hsquare, mul_le_mul_of_nonneg_right (add_le_add ha hcross) hell.le]
  have hquad : ell / 4 * (d * ‖v‖) ^ 2 ≤ d * (ell / 2 * ‖v‖ ^ 2) := by
    nlinarith only [mul_nonneg (mul_nonneg (mul_nonneg hd (sub_nonneg.mpr hd')) hell.le)
      (sq_nonneg ‖v‖)]
  have hbudget : d * (2 * z ^ 2 * B ^ 2 / ell) ≤ 4 * B ^ 2 / ell * z ^ 2 := by
    have hm := mul_le_mul_of_nonneg_right hd'
      (show 0 ≤ 2 * z ^ 2 * B ^ 2 / ell by positivity)
    exact hm.trans_eq (by ring)
  have hsource : 0 ≤ (C * (1 + z) - F) * T + L * z ^ 2 := by
    have hTz : T ≤ z ^ 2 := hT'.trans (by nlinarith only [mul_nonneg hz₀ (sub_nonneg.mpr hz)])
    nlinarith only [mul_nonneg (mul_nonneg hC hz₁) hT,
      mul_le_mul_of_nonneg_right hF hT, mul_le_mul_of_nonneg_left hTz hL]
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg hd, real_inner_smul_right,
    inner_add_left, real_inner_smul_left]
  linarith only [hquad, mul_le_mul_of_nonneg_left hyoung hd, hbudget, hsource]

end Penrose.Sobolev

open MeasureTheory

namespace Penrose.Sobolev

/-- The sixth moment controls the measure of a set on which the function is at least
one quarter of a positive level. -/
theorem levelDistribution {M : Type} [MeasurableSpace M] {μ : Measure M}
    (E : Set M) (hm : MeasurableSet E) (hf : μ E < ⊤) (w : M → ℝ)
    (hi : Integrable (fun t => |w t| ^ 6) μ) (s : ℝ) (hs : 0 < s)
    (h : ∀ᵐ t ∂μ, t ∈ E → s / 4 ≤ w t) :
    s ^ 6 * μ.real E ≤ 4 ^ 6 * (∫ t, |w t| ^ 6 ∂μ) := by
  let f := E.indicator (fun _ => (s / 4) ^ 6)
  have hfi : Integrable f μ := (integrableOn_const hf.ne).integrable_indicator hm
  have hle : ∀ᵐ t ∂μ, f t ≤ |w t| ^ 6 := by
    filter_upwards [h] with t ht
    by_cases hE : t ∈ E
    · simpa only [f, Set.indicator_of_mem hE] using
        pow_le_pow_left₀ (by positivity : 0 ≤ s / 4) ((ht hE).trans (le_abs_self (w t))) 6
    · simp only [f, Set.indicator_of_notMem hE]
      positivity
  have hbound := integral_mono_ae hfi hi hle
  change (∫ t, E.indicator (fun _ => (s / 4) ^ 6) t ∂μ) ≤ _ at hbound
  rw [integral_indicator_const _ hm, smul_eq_mul] at hbound
  linarith

/-- A strict upper level of finite measure and real measure zero is almost everywhere empty. -/
theorem levelVanish {M : Type} [MeasurableSpace M] {μ : Measure M}
    (z : M → ℝ) (a : ℝ) (hf : μ {t | a < z t} < ⊤) (he : μ.real {t | a < z t} = 0) :
    ∀ᵐ t ∂μ, z t ≤ a := by
  rw [Measure.real_def, ENNReal.toReal_eq_zero_iff] at he
  simpa only [ae_iff, not_le] using he.resolve_right hf.ne

end Penrose.Sobolev

open Filter Topology

namespace Penrose.Sobolev

/-- The quadratic level-set recurrence with a sixth-power level gap
forces extinction at a finite, explicit level. -/
theorem levelIteration (F : ℝ → ℝ) (C S : ℝ) (hc : 0 ≤ C) (hs : 0 ≤ S)
    (hn : ∀ a, 1 ≤ a → 0 ≤ F a)
    (hm : ∀ a b, 1 ≤ a → a ≤ b → F b ≤ F a)
    (h₁ : F 1 ≤ S)
    (hstep : ∀ a t : ℝ, 1 ≤ a → 0 < t → t ^ 6 * F (a + t) ≤ C * (F a) ^ 2) :
    F (1 + 4 * (1 + C * S)) = 0 := by
  let L := 4 * (1 + C * S)
  have hL : 0 < L := by dsimp [L]; positivity
  have hLpow : 4096 * (C * S) ≤ L ^ 6 := by
    have hCS := mul_nonneg hc hs
    have hpow := le_self_pow₀ (show 1 ≤ 1 + C * S by linarith) (n := 6) (by decide)
    dsimp [L]
    rw [mul_pow]
    linarith only [hpow]
  let q (j : ℕ) := (1 / 2 : ℝ) ^ j
  let a (j : ℕ) := 1 + L * (1 - q j)
  have hq (j : ℕ) : 0 < q j := by dsimp [q]; positivity
  have hq' (j : ℕ) : q j ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have ha (j : ℕ) : 1 ≤ a j := le_add_of_nonneg_right (mul_nonneg hL.le (sub_nonneg.mpr (hq' j)))
  have hnext (j : ℕ) : q (j + 1) = q j / 2 := by dsimp [q]; rw [pow_succ]; ring
  have decay (j : ℕ) : F (a j) ≤ S * q j ^ 6 := by
    induction j with
    | zero => simpa [a, q] using h₁
    | succ j ih =>
      let t := L * (q j / 2)
      have ht : 0 < t := mul_pos hL (half_pos (hq j))
      have ha' : a (j + 1) = a j + t := by dsimp [a, t]; rw [hnext]; ring
      have hsq := (sq_le_sq₀ (hn _ (ha j)) (mul_nonneg hs (pow_nonneg (hq j).le _))).mpr ih
      have hfactor := mul_le_mul_of_nonneg_right hLpow
        (show 0 ≤ S * q j ^ 12 / 4096 by positivity)
      rw [ha', hnext]
      apply le_of_mul_le_mul_left (a := t ^ 6) _ (pow_pos ht _)
      calc
        _ ≤ C * F (a j) ^ 2 := hstep _ t (ha j) ht
        _ ≤ C * (S * q j ^ 6) ^ 2 := mul_le_mul_of_nonneg_left hsq hc
        _ ≤ t ^ 6 * (S * (q j / 2) ^ 6) := by
          dsimp [t]
          linarith only [hfactor]
  have hlim : Tendsto q atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have hlim' : Tendsto (fun j => S * q j ^ 6) atTop (𝓝 0) := by
    simpa using (hlim.pow 6).const_mul S
  change F (1 + L) = 0
  apply le_antisymm _ (hn _ (by linarith only [hL]))
  apply ge_of_tendsto' hlim'
  intro j
  apply (hm _ _ (ha j) _).trans (decay j)
  dsimp [a]
  nlinarith only [mul_nonneg hL.le (hq j).le]

end Penrose.Sobolev

open MeasureTheory

namespace Penrose.Sobolev

theorem levelMoment {M : Type} [MeasurableSpace M] {μ : Measure M}
    (z : M → ℝ) (hz : Measurable z) (hi : Integrable (fun t => |z t| ^ 6) μ)
    (a : ℝ) (ha : 1 ≤ a) :
    let E := {t | a < z t}
    μ E < ⊤ ∧ μ.real E ≤ (∫ t, |z t| ^ 6 ∂μ) ∧
      IntegrableOn (fun t => (z t) ^ 2) E μ ∧
      (∫ t in E, (z t) ^ 2 ∂μ) ^ 3 ≤ 8 * (∫ t, |z t| ^ 6 ∂μ) * (μ.real E) ^ 2 := by
  let E := {t | a < z t}
  let V := μ.real E
  let I := ∫ t in E, (z t) ^ 2 ∂μ
  let S := ∫ t, |z t| ^ 6 ∂μ
  have hE : MeasurableSet E := measurableSet_lt measurable_const hz
  have h₁ (t : M) (ht : t ∈ E) : 1 ≤ z t := ha.trans (le_of_lt ht)
  have hnonneg : 0 ≤ᵐ[μ] (fun t => |z t| ^ 6) := .of_forall fun t => by positivity
  have hS : 0 ≤ S := integral_nonneg_of_ae hnonneg
  have hEV : μ E ≤ ENNReal.ofReal S :=
    hi.measure_le_integral hnonneg (fun t ht => one_le_pow₀ ((h₁ t ht).trans (le_abs_self _)))
  have hfin := hEV.trans_lt ENNReal.ofReal_lt_top
  have hV : V ≤ S := by
    simpa only [V, Measure.real, ENNReal.toReal_ofReal hS] using
      ENNReal.toReal_mono ENNReal.ofReal_ne_top hEV
  have h2 : IntegrableOn (fun t => (z t) ^ 2) E μ := by
    apply hi.integrableOn.mono' (hz.pow_const 2).aestronglyMeasurable
    filter_upwards [ae_restrict_mem hE] with t ht
    have ht₁ := h₁ t ht
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _), abs_of_nonneg (zero_le_one.trans ht₁)]
    exact pow_le_pow_right₀ ht₁ (by decide : 2 ≤ 6)
  refine ⟨hfin, hV, h2, ?_⟩
  change I ^ 3 ≤ 8 * S * V ^ 2
  by_cases hzero : μ E = 0
  · simp [I, V, Measure.real, hzero]
  have hVp : 0 < V := ENNReal.toReal_pos hzero hfin.ne
  have hI : 0 ≤ I := integral_nonneg fun t => sq_nonneg _
  let : IsFiniteMeasure (μ.restrict E) := isFiniteMeasure_restrict.mpr hfin.ne
  have hleft := h2.const_mul (3 * V * I ^ 2)
  have hright := (integrable_const (μ := μ.restrict E) (2 * I ^ 3)).add
    (hi.integrableOn.const_mul (V ^ 3))
  have hpoint (t : M) :
      3 * V * I ^ 2 * (z t) ^ 2 ≤ 2 * I ^ 3 + V ^ 3 * |z t| ^ 6 := by
    rw [Even.pow_abs (by decide : Even 6)]
    have hp := mul_nonneg (sq_nonneg (V * (z t) ^ 2 - I))
      (add_nonneg (mul_nonneg hVp.le (sq_nonneg (z t))) (show 0 ≤ 2 * I by positivity))
    nlinarith only [hp]
  have hint := integral_mono hleft hright hpoint
  change (∫ t in E, 3 * V * I ^ 2 * (z t) ^ 2 ∂μ) ≤
    ∫ t in E, 2 * I ^ 3 + V ^ 3 * |z t| ^ 6 ∂μ at hint
  rw [integral_const_mul, integral_add (integrable_const _) (hi.integrableOn.const_mul _),
    setIntegral_const, smul_eq_mul, integral_const_mul] at hint
  have hrestrict : (∫ t in E, |z t| ^ 6 ∂μ) ≤ S := setIntegral_le_integral hi hnonneg
  have hscaled := mul_le_mul_of_nonneg_left hrestrict (pow_nonneg hVp.le 3)
  change 3 * V * I ^ 2 * I ≤ V * (2 * I ^ 3) + V ^ 3 * _ at hint
  have hsharp : V * I ^ 3 ≤ V * (S * V ^ 2) := by nlinarith only [hint, hscaled]
  exact (le_of_mul_le_mul_left hsharp hVp).trans (by nlinarith [mul_nonneg hS (sq_nonneg V)])

end Penrose.Sobolev
namespace Penrose.Sobolev
open MeasureTheory Filter Function Set Penrose.Rellich
open scoped Topology ENNReal Manifold ContDiff
noncomputable section

variable {V M : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [TopologicalSpace M] [ChartedSpace Chart3 M] [MeasurableSpace M]
  {μ : Measure M} {P : CovectorFrame M V}

def supCost (ell B L : ℝ) := (L + 4*B^2/ell) / (ell/4)
def supStep (C S D : ℝ) := 4^6 * C ^ 6 * D^3 * (8*S)
def supBound (C S D : ℝ) := 2 + 4 * (1 + supStep C S D * S)

private theorem stepCombine {s V₁ V₂ G C D I S : ℝ} (hD : 0 ≤ D)
    (he : G^2 ≤ D*I) (hv : s^6 * V₂ ≤ 4^6 * (C*G)^6)
    (hi : I^3 ≤ 8*S*V₁^2) :
    s^6 * V₂ ≤ supStep C S D * V₁^2 := by
  calc
    _ ≤ 4^6 * (C*G)^6 := hv
    _ = 4^6 * C ^ 6 * (G^2)^3 := by ring
    _ ≤ 4^6 * C ^ 6 * (D*I)^3 := mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (sq_nonneg _) he 3) (by positivity)
    _ = 4^6 * C ^ 6 * D^3 * I^3 := by ring
    _ ≤ 4^6 * C ^ 6 * D^3 * (8*S*V₁^2) :=
      mul_le_mul_of_nonneg_left hi (by positivity)
    _ = _ := by unfold supStep; ring

theorem CoreBound.levelTest (d : CoreBound μ P) (z : ↥(energySpace μ P))
    {a s : ℝ} (ha : 1 ≤ a) (hs : 0 < s) :
    ∃ y : ↥(energySpace μ P), (∀ᵐ t ∂μ, d.values y t = levelProfile a s (d.values z t)) ∧
      ∀ᵐ t ∂μ, y.val t = deriv (levelProfile a s) (d.values z t) • z.val t := by
  obtain ⟨hF,h₀,h⟩ := levelProfile_data a s ha hs
  have hm (t : ℝ) : |deriv (levelProfile a s) t| ≤ 2 := by
    rw [abs_of_nonneg (h t).1.1]
    exact (h t).1.2
  obtain ⟨v,b,hvb,hv,hb⟩ := closedGradient_comp (d.value_mem z)
    (levelProfile a s) (by norm_num : (0 : ℝ) ≤ 2) hF h₀ hm
  let y : ↥(energySpace μ P) := ⟨v, memEnergyOfPair hvb⟩
  have h : d.values y = b := d.value_eq _ _ hvb
  exact ⟨y, by rw [h]; exact hb, hv⟩

set_option maxHeartbeats 1000000 in
theorem upperLevelEstimate (d : CoreBound μ P) (z : ↥(energySpace μ P))
    (A : M → V →L[ℝ] V) (b : M → V) (C F : M → ℝ)
    (ell B L : ℝ) (hell : 0 < ell) (hb : ∀ t, ‖b t‖ ≤ B)
    (hC : ∀ t, 0 ≤ C t) (hF : ∀ t, F t ≤ L) (hL : 0 ≤ L)
    (hE : ∀ t v, ell * ‖v‖^2 ≤ inner ℝ (A t v) v)
    (hsol : ∀ y : ↥(energySpace μ P),
      let R := fun t => inner ℝ (A t (z.val t) + (1 + d.values z t) • b t) (y.val t) +
        (C t * (1 + d.values z t) - F t) * d.values y t
      Integrable R μ ∧ (∫ t, R t ∂μ) = 0)
    (a s : ℝ) (ha : 1 ≤ a) (hs : 0 < s) :
    let S := (d.C * ‖z‖)^6
    let E := fun r => {t | r < d.values z t}
    s^6 * μ.real (E (a+s)) ≤ supStep d.C S (supCost ell B L) * (μ.real (E a))^2 := by
  intro S E
  have hm := (Lp.stronglyMeasurable (d.values z)).measurable
  have hme (v : ℝ) : MeasurableSet (E v) := measurableSet_lt measurable_const hm
  obtain ⟨hi, hsi⟩ := d.sixth_bound z
  obtain ⟨_,_,hz,hI⟩ := levelMoment _ hm hi a ha
  obtain ⟨hf,_,_,_⟩ := levelMoment _ hm hi (a+s) (by linarith)
  obtain ⟨y,hy,hdy⟩ := d.levelTest z ha hs
  obtain ⟨_,_,hp⟩ := levelProfile_data a s ha hs
  let D := L + 4 * B^2 / ell
  have hle : ell/4 * ‖y‖^2 ≤ D * (∫ t in E a, (d.values z t)^2 ∂μ) := by
    obtain ⟨hy₁,hy₂⟩ := CoreBound.energy_identity y
    have hw := (hz.integrable_indicator (hme a)).const_mul D
    have hpr := (hsol y).1.add hw
    rw [← hy₂, ← integral_const_mul, ← integral_indicator (hme a), ← integral_const_mul,
      ← zero_add (∫ t, D * (E a).indicator (fun r => (d.values z r)^2) t ∂μ),
      ← (hsol y).2, ← integral_add (hsol y).1 hw]
    apply integral_mono_ae (hy₁.const_mul (ell/4)) hpr
    filter_upwards [hy,hdy] with t hv hd
    change ell / 4 * ‖y.val t‖ ^ 2 ≤ inner ℝ _ (y.val t) +
      _ * d.values y t + D * (E a).indicator _ t
    rw [hv, hd]
    have h₀ := hp (d.values z t)
    by_cases h : t ∈ E a
    · rw [indicator_of_mem h]
      exact levelAbsorb _ _ _ ell _ _ _ _ _ B L hell (ha.trans (le_of_lt h)) h₀.1.1 h₀.1.2
        (h₀.2.2.1 h).1 (h₀.2.2.1 h).2 (hC t) (hF t) hL (hb t) (hE t _)
    · have hn := h₀.2.1 (le_of_not_gt h)
      rw [indicator_of_notMem h, hn.1, hn.2]
      simp
  have hn : ‖y‖^2 ≤ supCost ell B L * (∫ t in E a, (d.values z t)^2 ∂μ) := by
    rw [supCost, div_mul_eq_mul_div, le_div_iff₀ (by positivity), mul_comm]
    exact hle
  have hd : 0 ≤ supCost ell B L := by unfold supCost; positivity
  refine stepCombine hd hn ?_ (hI.trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hsi (by norm_num)) (sq_nonneg _)))
  obtain ⟨hiy,hy₆⟩ := d.sixth_bound y
  refine (levelDistribution _ (hme _) hf _ hiy s hs ?_).trans
    (mul_le_mul_of_nonneg_left hy₆ (by norm_num))
  filter_upwards [hy] with t h ht
  exact ((hp _).2.2.2 ht).trans_eq h.symm

/-- A polynomial bound in the ellipticity loss, data bounds and
sixth-moment control. It holds before regularity or any pointwise
upper estimate on the height gradient. -/
theorem upperShift (d : CoreBound μ P) (z : ↥(energySpace μ P))
    (A : M → V →L[ℝ] V) (b : M → V) (C F : M → ℝ)
    (ell B L : ℝ) (hell : 0 < ell) (hb : ∀ t, ‖b t‖ ≤ B)
    (hC : ∀ t, 0 ≤ C t) (hF : ∀ t, F t ≤ L) (hL : 0 ≤ L)
    (hE : ∀ t v, ell * ‖v‖^2 ≤ inner ℝ (A t v) v)
    (hsol : ∀ y : ↥(energySpace μ P),
      let R := fun t => inner ℝ (A t (z.val t) + (1 + d.values z t) • b t) (y.val t) +
        (C t * (1 + d.values z t) - F t) * d.values y t
      Integrable R μ ∧ (∫ t, R t ∂μ) = 0) :
    ∀ᵐ t ∂μ, 1 + d.values z t ≤ supBound d.C ((d.C * ‖z‖)^6) (supCost ell B L) := by
  let S := (d.C * ‖z‖)^6
  let C₀ := supStep d.C S (supCost ell B L)
  let E := fun r => {t | r < d.values z t}
  have hm := (Lp.stronglyMeasurable (d.values z)).measurable
  obtain ⟨hi, hsi⟩ := d.sixth_bound z
  have hfin (a : ℝ) (ha : 1 ≤ a) := (levelMoment _ hm hi a ha).1
  have hn : 0 ≤ S := by unfold S; positivity
  have hp : 0 ≤ C₀ := by unfold C₀ supStep supCost; positivity
  have hv : μ.real (E (1 + 4 * (1 + C₀ * S))) = 0 := by
    refine levelIteration (fun a => μ.real (E a)) C₀ S hp hn
      (fun a _ => ENNReal.toReal_nonneg) ?_
      (((levelMoment _ hm hi 1 le_rfl).2.1).trans hsi)
      (upperLevelEstimate d z A b C F ell B L hell hb hC hF hL hE hsol)
    intro a w ha haw
    exact ENNReal.toReal_mono (hfin a ha).ne (measure_mono fun t ht => lt_of_le_of_lt haw ht)
  have hpos : 1 ≤ 1 + 4 * (1 + C₀ * S) := le_add_of_nonneg_right (by positivity)
  filter_upwards [levelVanish _ _ (hfin _ hpos) hv] with t ht
  exact (add_le_add_right ht 1).trans_eq (by
    change 1 + (1 + 4 * (1 + C₀ * S)) = 2 + 4 * (1 + C₀ * S)
    ring)

namespace FilledFields
variable {c : Compression} {u : EndCutoffs μ P} (g : FilledFields u) (f : SlopeCap c V)

def supConstant (g : FilledFields u) (c : Compression) (L : ℝ) :=
  supCost (2 * c.δ * c.gap) (c.warpMax * g.C) L

theorem upper (d : CoreBound μ P) (z : ↥(energySpace μ P)) (h : Heights d)
    (L : ℝ) (hL : 0 ≤ L) (hf : ∀ t, |g.forcing t| ≤ L)
    (hz : ∀ y, Integrable (g.firstEq f d z h y) μ ∧
      (∫ t, g.firstEq f d z h y t ∂μ) = 0) :
    ∀ᵐ t ∂μ, 1 + d.values z t ≤ supBound d.C ((d.C * ‖z‖)^6) (g.supConstant c L) := by
  let x := argument d z h
  have hel : 0 < 2 * c.δ * c.gap := mul_pos (mul_pos (by norm_num) c.hδ) c.gap_pos
  refine upperShift d z (fun t => f.diffusion (x t))
    (fun t => g.drift f t (x t)) (fun t => g.reaction f t (x t))
    (fun t => g.load f t (x t)) _ _ L hel ?_ ?_ ?_ hL (fun t => f.ellipticity (x t)) hz
  · intro t
    exact (f.drift_bound _ _).trans (mul_le_mul_of_nonneg_left (g.kBound t)
      (zero_le_one.trans c.one_le_warpMax))
  · exact fun t => mul_nonneg (H_pos f _).le (g.ρpos t)
  · intro t
    refine (le_abs_self _).trans ?_
    rw [load, abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg _) (g.switch _)).trans (hf t)

theorem boundedCappedPair [BorelSpace M] [CompleteSpace V] [T2Space M]
    [IsManifold 𝓘(ℝ, Chart3) 1 M] [PreconnectedSpace M]
    (a : LocalGeometry μ P) (r : EuclideanEnd μ P)
    (L : ℝ) (hL : 0 ≤ L) (hf : ∀ t, g.forcing t ∈ Icc 0 L) (hζ : ∀ t, 0 ≤ g.ζ t) :
    ∃ (z : ↥(energySpace μ P)) (h : Heights (a.bound r)),
      (∀ᵐ t ∂μ, 1 + (a.bound r).values z t ∈ Icc (0 : ℝ)
        (supBound (a.bound r).C (((a.bound r).C * ‖z‖)^6) (g.supConstant c L))) ∧
      (∀ y, Integrable (g.firstEq f (a.bound r) z h y) μ ∧
        (∫ t, g.firstEq f (a.bound r) z h y t ∂μ) = 0) ∧
      (∀ k, Integrable (g.secondEq f (a.bound r) z h k) μ ∧
        (∫ t, g.secondEq f (a.bound r) z h k t ∂μ) = 0) := by
  obtain ⟨z,h,h₀,hz,hh⟩ := g.nonnegativeCappedPair f a r (fun t => (hf t).1) hζ
  have h₁ := g.upper f _ z h L hL (fun t => (abs_of_nonneg (hf t).1).le.trans (hf t).2) hz
  exact ⟨z,h,h₀.and h₁,hz,hh⟩

end FilledFields
namespace ScalarSymbols.Lift
open Penrose.FixedPoint

variable [CompleteSpace V] {d : CoreBound μ P}
    {ell : ℝ} {s : ScalarSymbols μ V (Trials d) ell}
    (l : s.Lift) (hell : 0 < ell)

set_option maxHeartbeats 1200000 in
set_option backward.isDefEq.respectTransparency false in
include hell in
theorem ofResidual (x : Trials d) (z : ↥(energySpace μ P))
    (h : ∀ y, (∫ t, scalarResidual d s x z y t ∂μ) = 0) :
    l.principalOp d x z + l.driftOp d x z = l.load d x := by
  apply ext_inner_right ℝ
  intro y
  have i₂ : Integrable (fun t => (s.F x t - s.c x t) * d.values y t -
      inner ℝ (s.b x t) (y.val t)) μ := by
    refine ((L2.integrable_inner (𝕜 := ℝ) (l.g x) (l.e (d.values y))).sub
      (L2.integrable_inner (𝕜 := ℝ) (l.b₀ x) y.val)).congr ?_
    filter_upwards [l.gVal x, l.eVal (d.values y), l.b₀Val x] with t ht he hb
    simp only [Pi.sub_apply, Real.inner_apply, ht, he, hb, ← mul_assoc,
      div_mul_cancel₀ _ (s.apos t).ne']
  rw [inner_add_left, (l.forms d hell).principal, (l.forms d hell).lowerOrder, l.loadPair,
     ← integral_add ((l.forms d hell).principalInt x z y) ((l.forms d hell).driftInt x z y)]
  apply sub_eq_zero.mp
  refine (integral_sub (((l.forms d hell).principalInt x z y).add
    ((l.forms d hell).driftInt x z y)) i₂).symm.trans ?_
  refine (integral_congr_ae ?_).trans (h y)
  filter_upwards with t
  simp only [Pi.add_apply, scalarResidual, forms, add_smul, one_smul, inner_add_left]
  ring

def inverseLimit (d : CoreBound μ P) :=
  ((ell + 1 + ((l.forms d hell).fields.estimates hell).constant) / ell) ^ 5 *
    ((‖(l.E d).adjoint‖ + ‖(G μ P).adjoint‖) * ‖s.domLp.toLp s.dom‖)

theorem normBound (x : Trials d) (z : ↥(energySpace μ P))
    (h : ∀ y, (∫ t, scalarResidual d s x z y t ∂μ) = 0) :
    ‖z‖ ≤ l.inverseLimit hell d := by
  have he := l.ofResidual hell x z h
  let a := (l.forms d hell).fields.estimates hell
  have hΓ : 0 ≤ a.constant :=
    mul_nonneg a.factorNonneg (Real.rpow_nonneg (add_nonneg a.costNonneg zero_le_one) _)
  have h₁ := coerciveResidual (l.principalOp d x) (l.driftOp d x) hell (a.coercive x) z
  have h₂ := clippedDrift (norm_nonneg z) (norm_nonneg _) (norm_nonneg _)
    (a.nonneg x z) a.costNonneg a.factorNonneg (a.clip x z) (a.interpolate x z)
  have hr := normalizedInverse (norm_nonneg z) (norm_nonneg _) hell hΓ
    (h₁.trans (add_le_add le_rfl h₂))
  rw [he] at hr
  exact hr.trans (mul_le_mul_of_nonneg_left (l.boundLoad d x) (by positivity))

end ScalarSymbols.Lift
namespace FilledFields

variable {c : Compression} {u : EndCutoffs μ P} (g : FilledFields u) (f : SlopeCap c V)

private theorem sup_mono {C X Y D : ℝ} (hc : 0 ≤ C) (hd : 0 ≤ D) (hx : 0 ≤ X) (h : X ≤ Y) :
    supBound C ((C * X)^6) D ≤ supBound C ((C * Y)^6) D := by
  unfold supBound supStep
  gcongr

set_option maxHeartbeats 1500000 in
/-- One energy bound and one essential supremum work for every
weak scalar solution on the fixed filling, regardless of the height.
The energy bound is obtained before the solutions are quantified. -/
theorem uniformScalar [BorelSpace M] [CompleteSpace V]
    (d : CoreBound μ P) (geom : VolumeAtlas μ P)
    (L : ℝ) (hL : 0 ≤ L) (hf : ∀ t, g.forcing t ∈ Icc 0 L) (hζ : ∀ t, 0 ≤ g.ζ t) :
    ∃ R : ℝ, 0 ≤ R ∧ ∀ (z : ↥(energySpace μ P)) (h : Heights d),
      (∀ y, Integrable (g.firstEq f d z h y) μ ∧
        (∫ t, g.firstEq f d z h y t ∂μ) = 0) →
      ‖z‖ ≤ R ∧ ∀ᵐ t ∂μ, 1 + d.values z t ∈
        Icc (0 : ℝ) (supBound d.C ((d.C * R)^6) (g.supConstant c L)) := by
  have hel : 0 < 2 * c.δ * c.gap := mul_pos (mul_pos (by norm_num) c.hδ) c.gap_pos
  obtain ⟨hA,hb,hc,hf'⟩ := g.scalarLocal f d geom
  let s := g.scalar f d geom
  obtain ⟨l⟩ := s.lift (s.stableOfLocal geom hA hb hc hf')
  obtain ⟨e,he,_⟩ := d.weightedValues geom.w geom.continuous.measurable
    (fun t => (geom.positive t).le) geom.weightInt
  refine ⟨max 0 (l.inverseLimit hel d), le_max_left _ _, ?_⟩
  intro z h hz
  have hn : ‖z‖ ≤ max 0 (l.inverseLimit hel d) := by
    apply le_max_of_le_right
    apply l.normBound hel (e z,h) z
    intro y
    exact (integral_congr_ae (g.first_congr f d geom (e z) z h (he z) y)).trans (hz y).2
  have h₀ := g.sign f d z h (fun t => (hf t).1) hζ hz
  have h₁ := g.upper f d z h L hL (fun t => (abs_of_nonneg (hf t).1).le.trans (hf t).2) hz
  have hd : 0 ≤ g.supConstant c L := by
    unfold supConstant supCost
    positivity
  refine ⟨hn, ?_⟩
  filter_upwards [h₀,h₁] with t ht hu
  exact ⟨ht, hu.trans (sup_mono d.nonneg hd (norm_nonneg _) hn)⟩

end FilledFields
end
end Penrose.Sobolev

namespace Penrose.TwoPoint

/-- The two nonnegative terms in the scale inequality separately control the
direct and reciprocal scales. Together they give a scale-independent bound. -/
theorem scaleConflict (M a t C Q P L : ℝ) (hm : 0 < M) (ha : 0 < a) (ht : 0 < t)
    (hc : 0 < C) (hq : 0 < Q) (hp : 0 ≤ P)
    (hl : 2 * Q ≤ L * ((4 + P) * a ^ 2))
    (hb : M * a * t ^ 2 / 4 + M * L / (2 * t) ≤ C * Q / a) :
    M ^ 3 ≤ 4 * C ^ 3 * (4 + P) ^ 2 * Q := by
  have hP : 0 < 4 + P := by linarith
  have hL : 0 < L := pos_of_mul_pos_left (lt_of_lt_of_le (by positivity) hl)
    (mul_nonneg hP.le (sq_nonneg _))
  have hdir : M * a ^ 2 * t ^ 2 ≤ 4 * C * Q := by
    have h := (le_div_iff₀ ha).mp
      ((le_add_of_nonneg_right (show 0 ≤ M * L / (2 * t) by positivity)).trans hb)
    linarith only [h]
  have hrec : M * L * a ≤ 2 * t * C * Q := by
    have h := (le_div_iff₀ ha).mp
      ((le_add_of_nonneg_left (show 0 ≤ M * a * t ^ 2 / 4 by positivity)).trans hb)
    field_simp at h
    linarith only [h]
  have hM : M ≤ C * (4 + P) * a * t := by
    apply le_of_mul_le_mul_right (a := 2 * Q) _ (by positivity)
    linarith only [mul_le_mul_of_nonneg_left hl hm.le,
      mul_le_mul_of_nonneg_right hrec (mul_nonneg hP.le ha.le)]
  have hsquare := (sq_le_sq₀ hm.le (by positivity)).mpr hM
  calc
    M ^ 3 = M * M ^ 2 := by ring
    _ ≤ M * (C * (4 + P) * a * t) ^ 2 := mul_le_mul_of_nonneg_left hsquare hm.le
    _ = (C * (4 + P)) ^ 2 * (M * a ^ 2 * t ^ 2) := by ring
    _ ≤ (C * (4 + P)) ^ 2 * (4 * C * Q) :=
      mul_le_mul_of_nonneg_left hdir (sq_nonneg _)
    _ = 4 * C ^ 3 * (4 + P) ^ 2 * Q := by ring

end Penrose.TwoPoint

namespace Penrose.TwoPoint

noncomputable def barrier (M r : ℝ) : ℝ := M * r * (1 - Real.sqrt r)

noncomputable def rate (M r : ℝ) : ℝ := M * (1 - 3 * Real.sqrt r / 2)

theorem barrier_cont (M : ℝ) : Continuous (barrier M) :=
  (continuous_const.mul continuous_id).mul (continuous_const.sub Real.continuous_sqrt)

theorem barrier_deriv (M r : ℝ) (hr : 0 < r) : HasDerivAt (barrier M) (rate M r) r := by
  have hs := Real.hasDerivAt_sqrt hr.ne'
  apply ((((hasDerivAt_id r).const_mul M).mul ((hasDerivAt_const r (1 : ℝ)).sub hs))).congr_deriv
  dsimp [rate]
  have hroot := Real.sq_sqrt hr.le
  field_simp [ne_of_gt (Real.sqrt_pos.mpr hr)]
  nlinarith [congrArg (fun x : ℝ => M * x) hroot]

theorem rate_deriv (M r : ℝ) (hr : 0 < r) :
    HasDerivAt (rate M) (-3 * M / (4 * Real.sqrt r)) r := by
  have hs := Real.hasDerivAt_sqrt hr.ne'
  apply ((((hasDerivAt_const r (1 : ℝ)).sub ((hs.const_mul 3).div_const 2)).const_mul M)).congr_deriv
  field_simp [ne_of_gt (Real.sqrt_pos.mpr hr)]
  ring

theorem barrier_smooth (M r : ℝ) (hr : 0 < r) : ContDiffAt ℝ 2 (barrier M) r := by
  exact (contDiffAt_const.mul contDiffAt_id).mul (contDiffAt_const.sub (Real.contDiffAt_sqrt hr.ne'))

end Penrose.TwoPoint

open Set Metric

namespace Penrose.TwoPoint

/-- A positive violation of a distance comparison is maximized at an interior,
distinct pair when positive absolute superlevel sets of the function are compact. -/
theorem maxPair {X : Type*} [MetricSpace X] [ProperSpace X]
    (h : X → ℝ) (ψ : ℝ → ℝ) (R : ℝ) (hc : Continuous h) (hp : Continuous ψ)
    (he : ∀ ε : ℝ, 0 < ε → IsCompact {x | ε ≤ |h x|}) (h0 : ψ 0 = 0)
    (hn : ∀ r, 0 ≤ r → r ≤ R → 0 ≤ ψ r) (hR : ∀ x y, h x - h y ≤ ψ R)
    (hv : ∃ x y, dist x y ≤ R ∧ ψ (dist x y) < h x - h y) :
    ∃ x y, 0 < dist x y ∧ dist x y < R ∧ ψ (dist x y) < h x - h y ∧
      ∀ v w, dist v w ≤ R → h v - h w - ψ (dist v w) ≤ h x - h y - ψ (dist x y) := by
  obtain ⟨a, b, hab, hvab⟩ := hv
  let F (p : X × X) := h p.1 - h p.2 - ψ (dist p.1 p.2)
  let q := F (a, b)
  have hq : 0 < q := sub_pos.mpr hvab
  obtain ⟨A, hA⟩ := (Metric.isBounded_iff_subset_closedBall a).mp
    (he (q / 2) (by positivity)).isBounded
  let B := closedBall a (A + R)
  let S := (B ×ˢ B) ∩ {p : X × X | dist p.1 p.2 ≤ R}
  have hS : IsCompact S :=
    ((isCompact_closedBall a (A + R)).prod (isCompact_closedBall a (A + R))).inter_right
      (isClosed_le continuous_dist continuous_const)
  have hcapture (v w : X) (hd : dist v w ≤ R) (hhigh : q ≤ F (v, w)) :
      (v, w) ∈ S := by
    have hR0 : 0 ≤ R := dist_nonneg.trans hd
    have hψ := hn _ dist_nonneg hd
    change q ≤ h v - h w - ψ (dist v w) at hhigh
    have hsplit : q / 2 ≤ |h v| ∨ q / 2 ≤ |h w| := by
      by_contra! hl
      linarith [le_abs_self (h v), neg_le_abs (h w)]
    refine ⟨?_, hd⟩
    change dist v a ≤ A + R ∧ dist w a ≤ A + R
    rcases hsplit with hx | hy
    · have hx' : dist v a ≤ A := hA hx
      have hd' : dist w v ≤ R := (dist_comm w v) ▸ hd
      constructor <;> linarith [dist_triangle w v a]
    · have hy' : dist w a ≤ A := hA hy
      constructor <;> linarith [dist_triangle v w a]
  have habS := hcapture a b hab le_rfl
  have hF : Continuous F :=
    ((hc.comp continuous_fst).sub (hc.comp continuous_snd)).sub (hp.comp continuous_dist)
  obtain ⟨⟨x, y⟩, hxyS, hmax⟩ := hS.exists_isMaxOn ⟨_, habS⟩ hF.continuousOn
  have hxy : q ≤ F (x, y) := hmax habS
  have hpos : ψ (dist x y) < h x - h y := sub_pos.mp (hq.trans_le hxy)
  have hsep : x ≠ y := by
    rintro rfl
    simp [h0] at hpos
  have hstrict : dist x y < R := by
    refine lt_of_le_of_ne hxyS.2 ?_
    intro hd
    rw [hd] at hpos
    exact hpos.not_ge (hR x y)
  refine ⟨x, y, dist_pos.mpr hsep, hstrict, hpos, ?_⟩
  intro v w hd
  by_cases hhigh : q ≤ F (v, w)
  · exact hmax (hcapture v w hd hhigh)
  · exact (le_of_not_ge hhigh).trans hxy

end Penrose.TwoPoint

open Filter Set
open scoped Topology

namespace Penrose.TwoPoint

/-- A one-variable local maximum has vanishing first derivative and nonpositive second derivative. -/
theorem second_nonpos (f : ℝ → ℝ) (h : IsLocalMax f 0) (hd : ContDiffAt ℝ 2 f 0) :
    deriv f 0 = 0 ∧ deriv (deriv f) 0 ≤ 0 := by
  have hzero := h.deriv_eq_zero
  refine ⟨hzero, le_of_not_gt fun hpos => ?_⟩
  have hder : ContDiffAt ℝ 1 (deriv f) 0 := hd.derivWithin (by norm_num)
  have hlim := (hasDerivAt_iff_tendsto_slope_left_right.mp
    (hder.differentiableAt (by norm_num)).hasDerivAt).2
  have hmax : ∀ᶠ x in 𝓝 (0 : ℝ), f x ≤ f 0 := h
  have hevent : ∀ᶠ x in 𝓝[>] (0 : ℝ), 0 < deriv f x ∧
      ContDiffAt ℝ 2 f x ∧ f x ≤ f 0 := by
    filter_upwards [hlim (Ioi_mem_nhds hpos), self_mem_nhdsWithin,
      (hd.eventually (by norm_num)).filter_mono nhdsWithin_le_nhds,
      hmax.filter_mono nhdsWithin_le_nhds] with x hs hx hd' hm
    change 0 < x at hx
    change 0 < slope (deriv f) 0 x at hs
    rw [slope_def_field, hzero, sub_zero, sub_zero] at hs
    exact ⟨(div_pos_iff_of_pos_right hx).mp hs, hd', hm⟩
  obtain ⟨R, hR, hreg⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp hevent
  change 0 < R at hR
  let s := R / 2
  have hs : 0 < s := half_pos hR
  have hsR : s < R := half_lt_self hR
  have hC : ContinuousOn f (Icc 0 s) := by
    intro x hx
    rcases hx.1.eq_or_lt with h0 | h0
    · subst x
      exact hd.continuousAt.continuousWithinAt
    · exact (hreg ⟨h0, hx.2.trans_lt hsR⟩).2.1.continuousAt.continuousWithinAt
  have hD : DifferentiableOn ℝ f (Ioo 0 s) := by
    intro x hx
    exact ((hreg ⟨hx.1, hx.2.trans hsR⟩).2.1.differentiableAt (by norm_num)).differentiableWithinAt
  obtain ⟨x, hx, heq⟩ := exists_deriv_eq_slope f hs hC hD
  have hp := (hreg ⟨hx.1, hx.2.trans hsR⟩).1
  rw [heq, sub_zero] at hp
  exact (not_lt_of_ge (hreg ⟨hs, hsR⟩).2.2) (sub_pos.mp ((div_pos_iff_of_pos_right hs).mp hp))

/-- Compare the derivatives at a local maximum of the difference of the two functions. -/
theorem jet_compare (f g : ℝ → ℝ) (h : IsLocalMax (fun t => f t - g t) 0)
    (hf : ContDiffAt ℝ 2 f 0) (hg : ContDiffAt ℝ 2 g 0) :
    deriv f 0 = deriv g 0 ∧ deriv (deriv f) 0 ≤ deriv (deriv g) 0 := by
  have ⟨h₁, h₂⟩ := second_nonpos (fun t => f t - g t) h (hf.sub hg)
  rw [deriv_fun_sub (hf.differentiableAt (by norm_num)) (hg.differentiableAt (by norm_num))] at h₁
  have hnear : deriv (fun t => f t - g t) =ᶠ[𝓝 0] fun t => deriv f t - deriv g t := by
    filter_upwards [hf.eventually (by norm_num), hg.eventually (by norm_num)] with x hfx hgx
    exact deriv_fun_sub (hfx.differentiableAt (by norm_num)) (hgx.differentiableAt (by norm_num))
  have hdf : ContDiffAt ℝ 1 (deriv f) 0 := hf.derivWithin (by norm_num)
  have hdg : ContDiffAt ℝ 1 (deriv g) 0 := hg.derivWithin (by norm_num)
  rw [hnear.deriv_eq, deriv_fun_sub (hdf.differentiableAt (by norm_num))
    (hdg.differentiableAt (by norm_num))] at h₂
  exact ⟨sub_eq_zero.mp h₁, sub_nonpos.mp h₂⟩

end Penrose.TwoPoint

namespace Penrose.TwoPoint

theorem endpointLower (M a t C Q sx sy lx ly hx hy Tx Ty jx jy : ℝ)
    (hm : 4 * C ≤ M) (ha : 0 < a) (hc : 0 < C) (hQ : 0 ≤ Q)
    (hsx : a ≤ sx) (hxx : sx ≤ 2 * a) (hsy : a ≤ sy) (hyy : sy ≤ 2 * a)
    (hd : |sx - sy| ≤ Q / (2 * a)) (hlx : 0 ≤ lx) (hly : 0 ≤ ly)
    (hh : M * t ^ 2 / 2 ≤ hx - hy) (hT : |Tx - Ty| ≤ C * t ^ 2)
    (hTy : |Ty| ≤ C) (hhy : |hy| ≤ C) (hjx : |jx| ≤ C) (hjy : |jy| ≤ C) :
    a * (M / 2 - C) * t ^ 2 - C * Q / a - 2 * a * C * (lx + ly) ≤
      sx * (hx - Tx - lx * jx) - sy * (hy - Ty - ly * jy) := by
  have hsx₀ := ha.le.trans hsx
  have hsy₀ := ha.le.trans hsy
  have hM : 0 ≤ M / 2 - C := by linarith
  have hdiff : (M / 2 - C) * t ^ 2 ≤ (hx - hy) - (Tx - Ty) := by
    linarith only [hh, (abs_le.mp hT).2]
  have hmain := mul_le_mul hsx hdiff (mul_nonneg hM (sq_nonneg t)) hsx₀
  have hyT : |hy - Ty| ≤ 2 * C := by linarith only [abs_sub hy Ty, hhy, hTy]
  have hmix : |(sx - sy) * (hy - Ty)| ≤ C * Q / a := by
    rw [abs_mul]
    calc
      _ ≤ Q / (2 * a) * (2 * C) := mul_le_mul hd hyT (abs_nonneg _) (by positivity)
      _ = C * Q / a := by field_simp
  have hcostx := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left ((abs_le.mp hjx).2) hsx₀) hlx
  have hcosty := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (neg_le_neg (abs_le.mp hjy).1) hsy₀) hly
  have hcapx := mul_le_mul_of_nonneg_right hxx (mul_nonneg hc.le hlx)
  have hcapy := mul_le_mul_of_nonneg_right hyy (mul_nonneg hc.le hly)
  calc
    _ ≤ sx * ((hx - hy) - (Tx - Ty)) + (sx - sy) * (hy - Ty)
          - sx * lx * jx + sy * ly * jy := by
            linarith only [hmain, neg_le_of_abs_le hmix, hcostx, hcosty, hcapx, hcapy]
    _ = _ := by ring

end Penrose.TwoPoint
namespace Penrose.TwoPoint
open MeasureTheory Filter Function Set
open scoped Topology ContDiff
noncomputable section

def second (f : ℝ → ℝ) := deriv (deriv f) 0

theorem barrier_comp (M : ℝ) (r : ℝ → ℝ) (h : ContDiffAt ℝ 2 r 0) (hp : 0 < r 0) :
    deriv (barrier M ∘ r) 0 = rate M (r 0) * deriv r 0 ∧
    second (barrier M ∘ r) =
      (-3*M/(4*Real.sqrt (r 0))) * (deriv r 0)^2 + rate M (r 0) * second r := by
  have hr := (h.differentiableAt (by norm_num)).hasDerivAt
  have h₂ := ((h.derivWithin (m := 1) (by norm_num)).differentiableAt (by norm_num)).hasDerivAt
  have he : deriv (barrier M ∘ r) =ᶠ[𝓝 (0:ℝ)] (rate M ∘ r) * deriv r := by
    filter_upwards [h.eventually (by norm_num),h.continuousAt.eventually (lt_mem_nhds hp)]
      with t ht he
    exact ((barrier_deriv M _ he).comp t
      (ht.differentiableAt (by norm_num)).hasDerivAt).deriv
  refine ⟨((barrier_deriv M _ hp).comp 0 hr).deriv, ?_⟩
  unfold second
  rw [he.deriv_eq, (((rate_deriv M _ hp).comp 0 hr).mul h₂).deriv, comp_apply, sq, mul_assoc]

theorem second_sub (u v : ℝ → ℝ) (hu : ContDiffAt ℝ 2 u 0) (hv : ContDiffAt ℝ 2 v 0) :
    second (fun s => u s - v s) = second u - second v := by
  have he : deriv (fun s => u s - v s) =ᶠ[𝓝 (0:ℝ)] deriv u - deriv v := by
    filter_upwards [hu.eventually (by norm_num),hv.eventually (by norm_num)] with t ha hb
    exact ((ha.differentiableAt (by norm_num)).hasDerivAt.sub
      (hb.differentiableAt (by norm_num)).hasDerivAt).deriv
  unfold second
  rw [he.deriv_eq]
  exact (((hu.derivWithin (m := 1) (by norm_num)).differentiableAt
    (by norm_num)).hasDerivAt.sub ((hv.derivWithin (m := 1) (by norm_num)).differentiableAt
      (by norm_num)).hasDerivAt).deriv

def width (a e : ℝ) := Real.sqrt (e + a^2)
def axial (a e p : ℝ) := 2*e / (2*e+(2+p)*a^2)

theorem width_range {a e : ℝ} (ha : 1 ≤ a) (he : 0 < e) (h : e ≤ 1) :
    a ≤ width a e ∧ width a e ≤ 2*a := by
  unfold width
  exact ⟨Real.le_sqrt_of_sq_le (le_add_of_nonneg_left he.le),
    (Real.sqrt_le_iff.mpr ⟨by linarith, by nlinarith⟩)⟩

theorem width_error {a e f Q : ℝ} (ha : 1 ≤ a) (he : 0 < e) (hf : 0 < f)
    (hx : e ≤ Q) (hy : f ≤ Q) (hq : Q ≤ 1) :
    |width a e - width a f| ≤ Q/(2*a) := by
  have hs := (width_range ha he (hx.trans hq)).1
  have ht := (width_range ha hf (hy.trans hq)).1
  have hw (z : ℝ) (hz : 0 < z) : width a z ^ 2 = z + a^2 := Real.sq_sqrt (by positivity)
  rw [le_div_iff₀ (by linarith : 0 < 2*a)]
  refine (mul_le_mul_of_nonneg_left (show 2*a ≤ width a e + width a f by linarith)
    (abs_nonneg _)).trans ?_
  rw [← abs_of_nonneg (show 0 ≤ width a e + width a f by linarith), ← abs_mul,
    mul_comm (width a e - width a f), ← sq_sub_sq, hw e he, hw f hf, abs_le]
  constructor <;> linarith

theorem axial_range {a e p P : ℝ} (ha : 1 ≤ a) (he : 0 < e) (he' : e ≤ 1)
    (hp : 0 ≤ p) (hp' : p ≤ P) :
    0 ≤ axial a e p ∧ 2 * e ≤ axial a e p * ((4+P)*a^2) := by
  have hd : 0 < 2*e+(2+p)*a^2 := by positivity
  have hl : 0 ≤ axial a e p := by unfold axial; positivity
  refine ⟨hl, ?_⟩
  calc
    _ = axial a e p * (2*e+(2+p)*a^2) := (div_mul_cancel₀ _ hd.ne').symm
    _ ≤ _ := mul_le_mul_of_nonneg_left (by nlinarith [mul_le_mul_of_nonneg_right hp' (sq_nonneg a)]) hl

variable {X : Type} [MetricSpace X] {h : X → ℝ} {x y : X}

/-- A curve through an endpoint, observed only through the height. -/
structure Arc (h : X → ℝ) (x : X) where
  path : ℝ → X
  start : path 0 = x
  smooth : ContDiffAt ℝ 2 (h ∘ path) 0

namespace Arc
def first (f : Arc h x) := deriv (h ∘ f.path) 0
def accel (f : Arc h x) := second (h ∘ f.path)
def D (f : Arc h x) (g : Arc h y) (s : ℝ) := dist (f.path s) (g.path s)
def still (h : X → ℝ) (x : X) : Arc h x where
  path := fun _ => x
  start := rfl
  smooth := contDiffAt_const
omit [MetricSpace X] in
@[simp] theorem first_still (h : X → ℝ) (x : X) : (still h x).first = 0 := by
  simp [first, still, Function.comp_def]
omit [MetricSpace X] in
@[simp] theorem accel_still (h : X → ℝ) (x : X) : (still h x).accel = 0 := by
  simp [accel, second, still, Function.comp_def]

structure Speed (f : Arc h x) (g : Arc h y) (v : ℝ) : Prop where
  smooth : ContDiffAt ℝ 2 (D f g) 0
  first : deriv (D f g) 0 = v

theorem jet (f : Arc h x) (g : Arc h y) {v M R : ℝ} (hc : Speed f g v)
    (hr : 0 < dist x y) (hd : dist x y < R)
    (hmax : ∀ v w, dist v w ≤ R →
      h v - h w - barrier M (dist v w) ≤ h x - h y - barrier M (dist x y)) :
    f.first - g.first = rate M (dist x y) * v ∧
    f.accel - g.accel ≤ (-3*M/(4*Real.sqrt (dist x y))) * v^2 +
      rate M (dist x y) * second (D f g) := by
  have he : D f g 0 = dist x y := by rw [D,f.start,g.start]
  let F := fun t => (h ∘ f.path) t - (h ∘ g.path) t
  have hm : IsLocalMax (fun t => F t - (barrier M ∘ D f g) t) 0 := by
    have hu : D f g 0 < R := he.trans_lt hd
    change ∀ᶠ t in 𝓝 (0 : ℝ), F t - (barrier M ∘ D f g) t ≤ F 0 - (barrier M ∘ D f g) 0
    filter_upwards [hc.smooth.continuousAt.eventually (gt_mem_nhds hu)] with t ht
    simp only [F, comp_apply, he, f.start, g.start]
    exact hmax _ _ ht.le
  have hp := hr.trans_eq he.symm
  obtain ⟨ha,hb⟩ := jet_compare _ _ hm (f.smooth.sub g.smooth)
    ((barrier_smooth M _ hp).comp 0 hc.smooth)
  obtain ⟨h₁,h₂⟩ := barrier_comp M _ hc.smooth hp
  rw [hc.first, he] at h₁ h₂
  have hF : deriv F 0 = f.first - g.first :=
    ((f.smooth.differentiableAt (by norm_num)).hasDerivAt.sub
      (g.smooth.differentiableAt (by norm_num)).hasDerivAt).deriv
  have hG : second F = f.accel - g.accel := second_sub _ _ f.smooth g.smooth
  exact ⟨hF.symm.trans (ha.trans h₁), hG.symm.le.trans (hb.trans_eq h₂)⟩
end Arc

/-- A geodesic frame for evaluating the capped equation. The first
direction is axial and the last two are transverse. The trace law is
needed only where the gradient points along the first direction and
the slope is below the cap. -/
structure Frame (h : X → ℝ) (x : X) (K : ℝ) where
  a : Arc h x
  b : Arc h x
  c : Arc h x
  e : ℝ
  p : ℝ
  T : ℝ
  j : ℝ
  equation : ∀ q, 0 < q → q < K → a.first = q → b.first = 0 → c.first = 0 →
    b.accel + c.accel + axial q e p * a.accel =
      width q e * (h x - T - axial q e p * j)

structure PairFrame (h : X → ℝ) (x y : X) (K C E P : ℝ) where
  left : Frame h x K
  right : Frame h y K
  ax : left.a.Speed (Arc.still h y) 1
  ay : (Arc.still h x).Speed right.a (-1)
  ax₂ : second (left.a.D (Arc.still h y)) = 0
  ay₂ : second ((Arc.still h x).D right.a) = 0
  bx : left.b.Speed (Arc.still h y) 0
  by' : (Arc.still h x).Speed right.b 0
  cx : left.c.Speed (Arc.still h y) 0
  cy : (Arc.still h x).Speed right.c 0
  bp : left.b.Speed right.b 0
  cp : left.c.Speed right.c 0
  curvature : second (left.b.D right.b) + second (left.c.D right.c) ≤ C * dist x y
  epsX : left.e ∈ Ioc 0 E
  epsY : right.e ∈ Ioc 0 E
  profileX : left.p ∈ Icc 0 P
  profileY : right.p ∈ Icc 0 P
  trace : |left.T-right.T| ≤ C * dist x y
  traceBound : |right.T| ≤ C
  tensorX : |left.j| ≤ C
  tensorY : |right.j| ≤ C

private theorem absorbJets (M a t C Q L : ℝ)
    (hc : 0 < C) (hm : 16*C ≤ M) (ha : 0 < a) (ha' : a ≤ M)
    (ht : 0 < t) (ht' : 16*C*t ≤ 1) (hl : 0 ≤ L)
    (he : a*(M/2-C)*t^2 - C*Q/a - 2*a*C*L ≤ C*a*t^2 + (-3*M/(4*t))*L) :
    M*a*t^2/4 + M*L/(2*t) ≤ C*Q/a := by
  have hh : 2*a*C*L ≤ M*L/(4*t) := by
    rw [le_div_iff₀ (by positivity)]
    have h₀ : 8*C*t ≤ 1 := by linarith [mul_pos hc ht]
    have h₁ := (mul_le_of_le_one_right ha.le h₀).trans ha'
    linarith only [mul_le_mul_of_nonneg_right h₁ hl]
  have hx : M*a*t^2/4 + C*a*t^2 ≤ a*(M/2-C)*t^2 := by
    linarith only [mul_le_mul_of_nonneg_right (show 8*C ≤ M by linarith)
      (mul_nonneg ha.le (sq_nonneg t))]
  have hy : M*L/(2*t) + M*L/(4*t) = -((-3*M/(4*t))*L) := by field_simp; ring
  linarith only [hh,hx,hy,he]

variable {K C E P M R : ℝ}

set_option maxHeartbeats 1800000 in
theorem PairFrame.obstruction (p : PairFrame h x y K C E P)
    (hc : 1 ≤ C) (he : E ≤ 1) (hM : 16*C ≤ M) (hK : M < K)
    (hd : 16*C*Real.sqrt R ≤ 1) (hhy : |h y| ≤ C)
    (hr : 0 < dist x y) (hr' : dist x y < R)
    (hxy : barrier M (dist x y) < h x - h y)
    (hmax : ∀ v w, dist v w ≤ R →
      h v - h w - barrier M (dist v w) ≤ h x - h y - barrier M (dist x y)) :
    M^3 ≤ 4*C ^ 3*(4+P)^2*E := by
  let r := dist x y
  let t := Real.sqrt r
  let a := rate M r
  let Q := max p.left.e p.right.e
  let lx := axial a p.left.e p.left.p
  let ly := axial a p.right.e p.right.p
  have ht : 0 < t := Real.sqrt_pos.mpr hr
  have ht₂ : t^2 = dist x y := Real.sq_sqrt hr.le
  have hc' : 0 < C := by linarith
  have hM' : 0 < M := by linarith
  have ht' : 16*C*t ≤ 1 :=
    (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hr'.le) (by positivity)).trans hd
  have ht₁ : t ≤ 1/16 := by nlinarith [mul_le_mul_of_nonneg_right hc ht.le]
  have ha : 1 ≤ a := by
    change 1 ≤ M * (1 - 3*t/2)
    nlinarith [mul_le_mul_of_nonneg_left ht₁ hM'.le]
  have ha' : a ≤ M := by
    change M * (1 - 3*t/2) ≤ M
    nlinarith
  have hap : 0 < a := zero_lt_one.trans_le ha
  have hq : 0 < Q := lt_max_of_lt_left p.epsX.1
  have hq' : Q ≤ E := max_le p.epsX.2 p.epsY.2
  have hp := p.profileX.1.trans p.profileX.2
  have he₁ := p.epsX.2.trans he
  have he₂ := p.epsY.2.trans he
  obtain ⟨hlx,hxx⟩ := axial_range ha p.epsX.1 he₁ p.profileX.1 p.profileX.2
  obtain ⟨hly,hyy⟩ := axial_range ha p.epsY.1 he₂ p.profileY.1 p.profileY.2
  have hl : 2*Q ≤ (lx+ly)*((4+P)*a^2) := by
    have hsum : Q ≤ p.left.e + p.right.e :=
      max_le (le_add_of_nonneg_right p.epsY.1.le) (le_add_of_nonneg_left p.epsX.1.le)
    exact (mul_le_mul_of_nonneg_left hsum (by norm_num : (0:ℝ) ≤ 2)).trans
      (by rw [mul_add, add_mul]; exact add_le_add hxx hyy)
  have htM : M*t^2/2 ≤ h x - h y := by
    rw [ht₂]
    refine le_trans ?_ hxy.le
    change M*dist x y/2 ≤ M*dist x y*(1-t)
    linarith only [mul_le_mul_of_nonneg_left (show 1/2 ≤ 1-t by linarith)
      (mul_nonneg hM'.le hr.le)]
  have hlow := endpointLower M a t C Q (width a p.left.e) (width a p.right.e) lx ly
    (h x) (h y) p.left.T p.right.T p.left.j p.right.j (by linarith) hap hc' hq.le
    (width_range ha p.epsX.1 he₁).1 (width_range ha p.epsX.1 he₁).2
    (width_range ha p.epsY.1 he₂).1 (width_range ha p.epsY.1 he₂).2
    (width_error ha p.epsX.1 p.epsY.1 (le_max_left _ _) (le_max_right _ _) (hq'.trans he))
    hlx hly htM (by rw [ht₂]; exact p.trace) p.traceBound hhy p.tensorX p.tensorY
  have hax := Arc.jet _ _ p.ax hr hr' hmax
  have hay := Arc.jet _ _ p.ay hr hr' hmax
  have hbx := (Arc.jet _ _ p.bx hr hr' hmax).1
  have hby := (Arc.jet _ _ p.by' hr hr' hmax).1
  have hcx := (Arc.jet _ _ p.cx hr hr' hmax).1
  have hcy := (Arc.jet _ _ p.cy hr hr' hmax).1
  have hb := (Arc.jet _ _ p.bp hr hr' hmax).2
  have hg := (Arc.jet _ _ p.cp hr hr' hmax).2
  simp only [Arc.first_still, Arc.accel_still, sub_zero, zero_sub, mul_zero,
    mul_one, p.ax₂, p.ay₂, one_pow, neg_sq, mul_neg, add_zero, neg_inj, neg_eq_zero] at hax hay hbx hby hcx hcy hb hg
  have eqx := p.left.equation a hap (ha'.trans_lt hK) hax.1 hbx hcx
  have eqy := p.right.equation a hap (ha'.trans_lt hK) hay.1 hby hcy
  rw [← eqx, ← eqy] at hlow
  have hup : a*(M/2-C)*t^2 - C*Q/a - 2*a*C*(lx+ly) ≤
      C*a*t^2 + (-3*M/(4*t))*(lx+ly) := by
    refine hlow.trans ?_
    rw [ht₂]
    have hsum := mul_le_mul_of_nonneg_left p.curvature hap.le
    have ha₁ := mul_le_mul_of_nonneg_left hax.2 hlx
    have ha₂ := mul_le_mul_of_nonneg_left hay.2 hly
    dsimp only [lx,ly,a,t,r] at *
    linarith only [hb,hg,hsum,ha₁,ha₂]
  have hbnd := absorbJets M a t C Q (lx+ly) hc' hM hap ha' ht ht' (add_nonneg hlx hly) hup
  exact (scaleConflict M a t C Q P (lx+ly) hM' hap ht hc' hq hp hl hbnd).trans
    (mul_le_mul_of_nonneg_left hq' (by positivity))

/-- Modulus of continuity for the whole solution, using only the
equation on the part of the gradient range strictly below K. -/
theorem barrierBound [ProperSpace X] (hh : Continuous h)
    (he : ∀ ε : ℝ, 0 < ε → IsCompact {x | ε ≤ |h x|})
    (hC : 1 ≤ C) (hb : ∀ x, |h x| ≤ C)
    (hE : E ≤ 1) (hM : 16*C ≤ M) (hK : M < K)
    (hd : 16*C*Real.sqrt R ≤ 1) (hR : 2*C ≤ barrier M R)
    (hsmall : 4*C ^ 3*(4+P)^2*E < M^3)
    (frame : ∀ x y, 0 < dist x y → dist x y < R → Nonempty (PairFrame h x y K C E P)) :
    ∀ x y, dist x y ≤ R → h x - h y ≤ barrier M (dist x y) := by
  have hm : 0 < M := by linarith
  have hn : ∀ r, 0 ≤ r → r ≤ R → 0 ≤ barrier M r := by
    intro r hr h
    have hu : Real.sqrt R ≤ 1 := by nlinarith [Real.sqrt_nonneg R]
    exact mul_nonneg (mul_nonneg hm.le hr) (sub_nonneg.mpr ((Real.sqrt_le_sqrt h).trans hu))
  have h₀ : barrier M 0 = 0 := by simp [barrier]
  have h₁ : ∀ x y, h x - h y ≤ barrier M R := by
    intro x y
    linarith [(abs_le.mp (hb x)).2, (abs_le.mp (hb y)).1]
  intro x y hxy
  by_contra! hg
  obtain ⟨v,w,hr,hr',hvw,hmax⟩ := maxPair h _ R hh (barrier_cont M) he h₀ hn h₁
    ⟨x,y,hxy,hg⟩
  obtain ⟨p⟩ := frame _ _ hr hr'
  exact hsmall.not_ge (p.obstruction hC hE hM hK hd (hb w) hr hr' hvw hmax)

theorem uncappedSlope [ProperSpace X] (hh : Continuous h)
    (he : ∀ ε : ℝ, 0 < ε → IsCompact {x | ε ≤ |h x|})
    (hC : 1 ≤ C) (hb : ∀ x, |h x| ≤ C)
    (hE : E ≤ 1) (hM : 16*C ≤ M) (hK : M < K) (hr : 0 < R)
    (hd : 16*C*Real.sqrt R ≤ 1) (hR : 2*C ≤ barrier M R)
    (hsmall : 4*C ^ 3*(4+P)^2*E < M^3)
    (frame : ∀ x y, 0 < dist x y → dist x y < R → Nonempty (PairFrame h x y K C E P))
    (γ : ℝ → X) (hg : ∀ᶠ t in 𝓝 (0 : ℝ), dist (γ t) (γ 0) ≤ |t|) :
    |deriv (h ∘ γ) 0| ≤ M ∧ |deriv (h ∘ γ) 0| < K := by
  have h₀ := barrierBound hh he hC hb hE hM hK hd hR hsmall frame
  have hm : 0 ≤ M := by linarith
  suffices h₁ : ‖deriv (h ∘ γ) 0‖ ≤ M by
    rw [Real.norm_eq_abs] at h₁
    exact ⟨h₁,h₁.trans_lt hK⟩
  apply norm_deriv_le_of_lip' hm
  have hs : ∀ᶠ t in 𝓝 (0 : ℝ), |t| < R :=
    continuousAt_id.abs.eventually (gt_mem_nhds (by simpa using hr : |(0 : ℝ)| < R))
  filter_upwards [hg,hs] with t ht htr
  have h₁ := h₀ (γ t) (γ 0) (ht.trans htr.le)
  have h₂ := h₀ (γ 0) (γ t) (by rw [dist_comm]; exact ht.trans htr.le)
  rw [dist_comm] at h₂
  have h₃ : barrier M (dist (γ t) (γ 0)) ≤ M * |t| :=
    (mul_le_of_le_one_right (mul_nonneg hm dist_nonneg)
      (sub_le_self _ (Real.sqrt_nonneg _))).trans (mul_le_mul_of_nonneg_left ht hm)
  rw [Real.norm_eq_abs,Real.norm_eq_abs,sub_zero,abs_le,comp_apply,comp_apply]
  exact ⟨by linarith only [h₂,h₃],h₁.trans h₃⟩

theorem smallAtTop {C M B : ℝ} (hc : 1 ≤ C) (hm : 0 < M) (hb : 0 ≤ B) :
    ∀ᶠ n : ℝ in atTop, 1 / n^8 ≤ 1 ∧
      4 * C ^ 3 * (4 + B*n*Real.log n)^2 * (1/n^8) < M^3 := by
  have hp := zero_lt_one.trans_le hc
  have ht : Tendsto (fun n : ℝ => n^4) atTop atTop := tendsto_pow_atTop (by norm_num)
  filter_upwards [eventually_ge_atTop (1 : ℝ),
    ht.eventually (eventually_gt_atTop (4*C ^ 3*(4+B)^2/M^3))] with n hn hn'
  have hnp := zero_lt_one.trans_le hn
  have hlow := Real.log_nonneg hn
  have h₁ : 4+B*n*Real.log n ≤ (4+B)*n^2 := by
    have h₂ := mul_le_mul_of_nonneg_left (Real.log_le_self hnp.le) (mul_nonneg hb hnp.le)
    nlinarith only [h₂,one_le_pow₀ hn (n := 2)]
  refine ⟨(div_le_iff₀ (by positivity)).mpr (by simpa using one_le_pow₀ hn (n := 8)), ?_⟩
  calc
    _ ≤ 4 * C ^ 3 * ((4+B)*n^2)^2 * (1/n^8) := by
      exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (by positivity) h₁ 2) (by positivity)) (by positivity)
    _ = 4*C ^ 3*(4+B)^2 / n^4 := by field_simp
    _ < M^3 := by
      rw [div_lt_iff₀ (by positivity)]
      exact (div_lt_iff₀ (by positivity : 0 < M^3)).mp hn' |>.trans_eq (mul_comm _ _)

/-- Choose the slope and the cap once. The geometry supplies the
short-radius frame on the whole strip, without a gradient estimate
or any equation in the part of the slope range above the cap. -/
theorem uniformUncapping [ProperSpace X] (C B R : ℝ) (hc : 1 ≤ C)
    (hb : 0 ≤ B) (hr : 0 < R) (hd : 16*C*Real.sqrt R ≤ 1) :
    ∃ M : ℝ, 0 < M ∧ ∀ K : ℝ, M < K → ∀ᶠ n : ℝ in atTop,
      ∀ h : X → ℝ, Continuous h →
        (∀ ε : ℝ, 0 < ε → IsCompact {x | ε ≤ |h x|}) →
        (∀ x, |h x| ≤ C) →
        (∀ x y, 0 < dist x y → dist x y < R →
          Nonempty (PairFrame h x y K C (1/n^8) (B*n*Real.log n))) →
        ∀ γ : ℝ → X, (∀ᶠ t in 𝓝 (0 : ℝ), dist (γ t) (γ 0) ≤ |t|) →
          |deriv (h ∘ γ) 0| ≤ M ∧ |deriv (h ∘ γ) 0| < K := by
  let M := max (16*C) (4*C/R)
  have hM : 16*C ≤ M := le_max_left _ _
  have hm : 0 < M := by linarith
  have h₁ : 4*C ≤ M*R := (div_le_iff₀ hr).mp (le_max_right _ _)
  have h₂ : 1/2 ≤ 1 - Real.sqrt R := by nlinarith [Real.sqrt_nonneg R]
  have hR : 2*C ≤ barrier M R := by
    unfold barrier
    linarith only [h₁,mul_le_mul_of_nonneg_left h₂ (mul_nonneg hm.le hr.le)]
  refine ⟨M,hm,?_⟩
  intro K hk
  filter_upwards [smallAtTop hc hm hb] with n hn
  intro h hh he hc₀ hf γ hg
  exact uncappedSlope hh he hc hc₀ hn.1 hM hk hr hd hR hn.2 hf γ hg

end
end Penrose.TwoPoint

namespace Penrose.Plateau
open Set Filter
open scoped Topology
noncomputable section

/-- A symmetric spatial tensor in a frame whose third axis follows w. -/
structure Form where
  xx : ℝ
  yy : ℝ
  zz : ℝ
  xy : ℝ
  xz : ℝ
  yz : ℝ

namespace Form

def pairing (P K : Form) :=
  P.xx*K.xx + P.yy*K.yy + P.zz*K.zz + 2*(P.xy*K.xy + P.xz*K.xz + P.yz*K.yz)
def normSq (P : Form) := pairing P P
def tr (P : Form) := P.xx + P.yy + P.zz
def trA (P : Form) (v : ℝ) := P.xx + P.yy + (1-v)*P.zz
def energy (P : Form) (v : ℝ) :=
  P.xx^2 + P.yy^2 + 2*P.xy^2 + (2-v)*(P.xz^2+P.yz^2) + (1-v)*P.zz^2
def remainder (P K : Form) (v : ℝ) := P.energy v + P.pairing K - v*K.zz*P.tr

theorem normSq_nonneg (P : Form) : 0 ≤ P.normSq := by
  unfold normSq pairing
  nlinarith only [sq_nonneg P.xx, sq_nonneg P.yy, sq_nonneg P.zz, sq_nonneg P.xy,
    sq_nonneg P.xz, sq_nonneg P.yz]

def shifted (P K : Form) (v : ℝ) : Form :=
  ⟨P.xx+3/2*K.xx, P.yy+3/2*K.yy, P.zz-v*P.tr+3/2*K.zz,
   P.xy+3/2*K.xy, P.xz+3/2*K.xz, P.yz+3/2*K.yz⟩

theorem floorSquare (P K : Form) (v : ℝ) :
    3 * (P.remainder K v + 3/4*K.normSq) =
    (shifted P K v).normSq + 2*(1-v)*P.normSq +
    v*((P.xx-P.yy)^2 + 4*P.xy^2 + P.xz^2 + P.yz^2) + (1-v)*v*P.tr^2 := by
  unfold remainder energy normSq pairing shifted tr
  ring

theorem remainder_lower (P K : Form) (v : ℝ) (hv : v ∈ Icc 0 1) :
    -(3/4)*K.normSq ≤ P.remainder K v := by
  have hd := sub_nonneg.mpr hv.2
  have h := (shifted P K v).normSq_nonneg
  have hg := P.normSq_nonneg
  have h₀ := hv.1
  have hc : 0 ≤ 3 * (P.remainder K v + 3/4*K.normSq) := by
    rw [floorSquare]
    positivity
  linarith

def csum (P K : Form) : Form :=
  ⟨P.xx+K.xx, P.yy+K.yy, P.zz+K.zz, P.xy+K.xy, P.xz+K.xz, P.yz+K.yz⟩

/-- Diagonal contraction of the product-rule term A^{ij} C_{jℓ} ∇ᵢ w^ℓ. -/
def cross (P C : Form) (v : ℝ) :=
  P.xx*C.xx + P.yy*C.yy + 2*P.xy*C.xy +
  2*(1-v)*(P.xz*C.xz+P.yz*C.yz) + (1-v)^2*P.zz*C.zz

/-- The term subtracted when differentiating the inverse graph metric. -/
def variation (P C : Form) (v : ℝ) :=
  2*v*(P.xz*C.xz + P.yz*C.yz + (1-v)*P.zz*C.zz)

def normalizeError (P : Form) (v : ℝ) :=
  v*(P.zz*(P.xx+P.yy)-P.xz^2-P.yz^2)

theorem productCancellation (P K : Form) (v : ℝ) :
    let C := csum P K
    P.cross C v - P.trA v * v * C.zz + P.variation C v + P.normalizeError v =
      P.remainder K v := by
  dsimp only [cross, trA, variation, normalizeError, csum, remainder, energy, pairing, tr]
  ring

end Form

/-- The required normal-coordinate derivatives at a critical point
of t. The letters h1,h2 are the two transverse derivatives of
Hess(h)_{i3}, divided by S after differentiating. The form h3
is the axial derivative of the Hessian with the same normalization.
The letters k1,k2,k3 denote the analogous derivatives of k. -/
structure Jet where
  P : Form
  K : Form
  T : Form
  h1 : ℝ
  h2 : ℝ
  h3 : Form
  k1 : ℝ
  k2 : ℝ
  k3 : Form
  a : ℝ
  S : ℝ

namespace Jet
variable (j : Jet)

def total := j.P.csum j.K

def along := j.h3.trA (j.a^2) + j.k3.trA (j.a^2) -
  j.a*j.P.zz*j.P.trA (j.a^2)

def momentum := j.k1+j.k2-j.k3.xx-j.k3.yy

def through := j.h1 + j.k1 - j.a*j.P.xz^2 + j.h2 + j.k2 - j.a*j.P.yz^2 +
  (1-j.a^2)*(j.h3.zz+j.k3.zz-j.a*j.P.zz^2)

/-- Components of div V divided by HY, including the terms from
differentiating H Y and A before their cancellation. -/
def normalizedFlux :=
  let d := 1-j.a^2
  let C := j.total
  let P := j.P
  2*j.T.trA (j.a^2) + j.a*j.through + P.cross C (j.a^2) +
    j.a^2*(P.xz*C.xz+P.yz*C.yz+d*P.zz*C.zz) -
    j.a^2*(P.xx+P.yy+d*P.zz)*C.zz -
    j.a^2*(C.xz*P.xz+C.yz*P.yz+d*C.zz*P.zz)

theorem commuted (ric : ℝ) (hr : j.h1+j.h2-j.h3.xx-j.h3.yy = j.a*ric) :
    j.a*j.through = j.a*j.along + j.a^2*ric + j.a*j.momentum +
      j.P.normalizeError (j.a^2) := by
  unfold through along momentum Form.trA Form.normalizeError
  linarith only [congrArg (fun t => j.a * t) hr]

theorem divergence (ric : ℝ) (hr : j.h1+j.h2-j.h3.xx-j.h3.yy = j.a*ric)
    (hh : j.a*j.along - j.P.variation j.total (j.a^2) = j.S*j.a^2) :
    j.normalizedFlux = 2*j.T.trA (j.a^2) + j.S*j.a^2 + j.a^2*ric + j.a*j.momentum +
      j.P.remainder j.K (j.a^2) := by
  have hp : j.P.cross j.total (j.a^2) - j.P.trA (j.a^2) * j.a^2 * j.total.zz +
      j.P.variation j.total (j.a^2) + j.P.normalizeError (j.a^2) = j.P.remainder j.K (j.a^2) :=
    j.P.productCancellation j.K (j.a^2)
  unfold normalizedFlux
  rw [j.commuted ric hr, ← hp]
  simp only [Form.trA]
  linarith only [hh]

def loss (ρ : ℝ) := ρ + 3/4*j.K.normSq
def cost (ρ ric : ℝ) := j.loss ρ + |j.momentum| + |ric|

theorem floorEstimate (ρ ric f ε : ℝ) (hρ : 0 ≤ ρ)
    (ha : j.a ∈ Icc 0 1) (hS : 0 < j.S) (hε : 0 ≤ ε)
    (hsq : j.S^2 = ε^2+(j.S*j.a)^2)
    (ht : 0 ≤ j.T.trA (j.a^2))
    (hr : j.h1+j.h2-j.h3.xx-j.h3.yy = j.a*ric)
    (hh : j.a*j.along - j.P.variation j.total (j.a^2) = j.S*j.a^2)
    (hf : j.S*(ρ-j.normalizedFlux) = f) :
    f + (j.S*j.a)^2 / 2 ≤ ε*j.loss ρ + (j.cost ρ ric)^2 / 2 := by
  obtain ⟨h₀,h₁⟩ := ha
  have h₂ : j.a^2 ≤ 1 := by nlinarith
  have ha₂ : j.a^2 ≤ j.a := by nlinarith
  have hq := j.P.remainder_lower j.K (j.a^2) ⟨sq_nonneg _,h₂⟩
  have hl : 0 ≤ j.loss ρ := add_nonneg hρ (mul_nonneg (by norm_num) j.K.normSq_nonneg)
  have hw : j.S ≤ ε + j.S*j.a := by
    apply (sq_le_sq₀ hS.le (by positivity)).mp
    nlinarith only [hsq,mul_nonneg hε (mul_nonneg hS.le h₀)]
  have hc : j.S*j.a^2 - j.a*(|j.momentum|+|ric|) - 3/4*j.K.normSq ≤ j.normalizedFlux := by
    rw [j.divergence ric hr hh]
    linarith only [ht,hq,mul_le_mul_of_nonneg_left (neg_abs_le j.momentum) h₀,
      mul_le_mul_of_nonneg_left (neg_abs_le ric) (sq_nonneg j.a),
      mul_le_mul_of_nonneg_right ha₂ (abs_nonneg ric)]
  have hy := sq_nonneg (j.S*j.a-j.cost ρ ric)
  have hb := mul_le_mul_of_nonneg_right hw hl
  unfold cost loss at *
  linarith only [hf,hy,hb,mul_le_mul_of_nonneg_left hc hS.le]

end Jet
variable {X : Type} [TopologicalSpace X]

/-- The three paths realize the diagonal Hessian entries of t.
The trace derivative, curvature commutation and scalar equation
are the local geometric input, prior to taking any trace estimate. -/
structure MinimumData (t : X → ℝ) (x : X) (κ : ℝ) where
  j : Jet
  ε : ℝ
  s : ℝ
  ρ : ℝ
  ric : ℝ
  eRange : ε ∈ Icc 0 1
  source : 0 < s
  density : 0 ≤ ρ
  tilt : j.a ∈ Icc 0 1
  width : 0 < j.S
  slope : j.S^2 = ε^2+(j.S*j.a)^2
  commute : j.h1+j.h2-j.h3.xx-j.h3.yy = j.a*ric
  height : j.a*j.along - j.P.variation j.total (j.a^2) = j.S*j.a^2
  scalar : j.S * (ρ-j.normalizedFlux) = κ * Real.exp (-t x) * s
  strict : j.loss ρ + (j.cost ρ ric)^2/2 < κ*s
  axes : ∀ b ∈ ({j.T.xx,j.T.yy,j.T.zz} : Set ℝ), ∃ γ : ℝ → X,
    γ 0 = x ∧ ContDiffAt ℝ 2 (t ∘ γ) 0 ∧ deriv (deriv (t ∘ γ)) 0 = b

private theorem secondLower {f : ℝ → ℝ} (h : IsMinOn f univ 0) (hf : ContDiffAt ℝ 2 f 0) :
    0 ≤ deriv (deriv f) 0 := by
  have hl : IsLocalMax (fun a => (0 : ℝ) - f a) 0 := by
    change ∀ᶠ a in 𝓝 (0:ℝ), 0 - f a ≤ 0 - f 0
    exact Eventually.of_forall fun a => sub_le_sub_left (h (mem_univ a)) _
  have he := (Penrose.TwoPoint.jet_compare (fun _ => 0) f hl contDiffAt_const hf).2
  simpa using he

theorem lowerBound (t : X → ℝ) (κ b : ℝ) (hb : b ≤ 0) (hκ : 0 ≤ κ)
    (hc : Continuous t) (hk : IsCompact {x | t x ≤ b})
    (hj : ∀ x, t x ≤ b → IsMinOn t univ x → Nonempty (MinimumData t x κ)) :
    ∀ x, b < t x := by
  intro y
  by_contra! hy
  obtain ⟨x,hx,hmin⟩ := hk.exists_isMinOn ⟨y,hy⟩ hc.continuousOn
  change t x ≤ b at hx
  have ho : IsMinOn t univ x := by
    intro z _
    by_cases hz : t z ≤ b
    · exact hmin hz
    · exact hx.trans (le_of_not_ge hz)
  obtain ⟨p⟩ := hj x hx ho
  have hn (a : ℝ) (ha : a ∈ ({p.j.T.xx,p.j.T.yy,p.j.T.zz} : Set ℝ)) : 0 ≤ a := by
    obtain ⟨γ,hγ,hs,he⟩ := p.axes a ha
    rw [← he]
    refine secondLower ?_ hs
    intro r _
    simp only [Function.comp_apply,hγ]
    exact ho (mem_univ _)
  have ha := p.tilt
  have hd : 0 ≤ 1-p.j.a^2 := by nlinarith [ha.1,ha.2]
  have hT : 0 ≤ p.j.T.trA (p.j.a^2) :=
    add_nonneg (add_nonneg (hn _ (by simp)) (hn _ (by simp))) (mul_nonneg hd (hn _ (by simp)))
  have he := p.j.floorEstimate p.ρ p.ric _ p.ε p.density ha p.width p.eRange.1
    p.slope hT p.commute p.height p.scalar
  have hl : 0 ≤ p.j.loss p.ρ :=
    add_nonneg p.density (mul_nonneg (by norm_num) p.j.K.normSq_nonneg)
  have hm := mul_le_of_le_one_left hl p.eRange.2
  have hf := mul_le_mul_of_nonneg_right (le_mul_of_one_le_right hκ
    (Real.one_le_exp_iff.mpr (neg_nonneg.mpr (hx.trans hb)))) p.source.le
  linarith only [he, p.strict, hm, hf, sq_nonneg (p.j.S*p.j.a)]

theorem planeArea (t b Y D Z : ℝ) (ht : b ≤ t) (hD : 1 ≤ D)
    (hZ : 1 ≤ Z) (hZD : Z ≤ D) (hy : Y^2 = Real.exp (2*t)*Real.sqrt D) :
    Real.exp (2*b) ≤ Y^2 * Real.sqrt (Z/D) ∧ Y^2 * Real.sqrt (Z/D) ≤ Y^2 := by
  have hd := zero_lt_one.trans_le hD
  constructor
  · rw [hy, mul_assoc, ← Real.sqrt_mul hd.le, mul_div_cancel₀ _ hd.ne']
    exact (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left ht (by norm_num : (0:ℝ) ≤ 2))).trans
      (le_mul_of_one_le_right (Real.exp_pos _).le (Real.one_le_sqrt.mpr hZ))
  · exact mul_le_of_le_one_right (sq_nonneg Y)
      (Real.sqrt_le_one.mpr ((div_le_one hd).mpr hZD))

end
end Penrose.Plateau

open Set Function Filter
open scoped Manifold Topology ContDiff

namespace Penrose.Sobolev

variable {M : Type} [TopologicalSpace M] [ChartedSpace Chart3 M] [T2Space M]
    [IsManifold 𝓘(ℝ, Chart3) 1 M]

theorem chartTest (x : M) (φ : Chart3 → ℝ) (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ)
    (hs : tsupport φ ⊆ (chartAt Chart3 x).target) :
    ∃ ψ : M → ℝ, ContMDiff 𝓘(ℝ, Chart3) 𝓘(ℝ) 1 ψ ∧ HasCompactSupport ψ ∧
      (∀ p ∉ (chartAt Chart3 x).source,
        ψ p = 0 ∧ mfderiv 𝓘(ℝ, Chart3) 𝓘(ℝ) ψ p = 0) ∧
      (∀ y ∈ (chartAt Chart3 x).target, ψ ((chartAt Chart3 x).symm y) = φ y ∧
        mfderiv 𝓘(ℝ, Chart3) 𝓘(ℝ) ψ ((chartAt Chart3 x).symm y) =
          (fderiv ℝ φ y).comp (mfderiv 𝓘(ℝ, Chart3) 𝓘(ℝ, Chart3)
            (chartAt Chart3 x) ((chartAt Chart3 x).symm y))) := by
  classical
  let e := chartAt Chart3 x
  let ψ (p : M) := if p ∈ e.source then φ (e p) else 0
  let K := e.symm '' tsupport φ
  have hK : IsCompact K := hc.image_of_continuousOn (e.continuousOn_symm.mono hs)
  have hKs : K ⊆ e.source := by
    rintro p ⟨y, hy, rfl⟩
    exact e.map_target (hs hy)
  have zeroOff (p : M) (hp : p ∉ K) : ψ p = 0 := by
    by_cases hin : p ∈ e.source
    · rw [show ψ p = φ (e p) by simp [ψ, hin]]
      apply notMem_support.mp
      intro hn
      exact hp ⟨e p, subset_tsupport φ hn, e.left_inv hin⟩
    · simp [ψ, hin]
  have germOff (p : M) (hp : p ∉ e.source) : ψ =ᶠ[𝓝 p] fun _ => (0 : ℝ) := by
    have hp' : p ∈ Kᶜ := fun h => hp (hKs h)
    filter_upwards [hK.isClosed.isOpen_compl.eventually_mem hp'] with q hq using zeroOff q hq
  have germIn (p : M) (hp : p ∈ e.source) : ψ =ᶠ[𝓝 p] φ ∘ e := by
    filter_upwards [e.open_source.eventually_mem hp] with q hq
    simp [ψ, hq]
  have chartSmooth (p : M) (hp : p ∈ e.source) : ContMDiffAt 𝓘(ℝ, Chart3) 𝓘(ℝ, Chart3) 1 e p :=
    contMDiffOn_chart.contMDiffAt (e.open_source.mem_nhds hp)
  refine ⟨ψ, ?_, HasCompactSupport.intro hK zeroOff, ?_, ?_⟩
  · intro p
    by_cases hp : p ∈ e.source
    · exact (hφ.contMDiff.contMDiffAt.comp p (chartSmooth p hp)).congr_of_eventuallyEq (germIn p hp)
    · exact contMDiffAt_const.congr_of_eventuallyEq (germOff p hp)
  · intro p hp
    refine ⟨(germOff p hp).eq_of_nhds, ?_⟩
    rw [(germOff p hp).mfderiv_eq (I := 𝓘(ℝ, Chart3)) (I' := 𝓘(ℝ)), mfderiv_const]
    simp
  · intro y hy
    have hp := e.map_target hy
    refine ⟨(germIn _ hp).eq_of_nhds.trans (congrArg φ (e.right_inv hy)), ?_⟩
    have hchain := ((hφ.differentiable (by norm_num) (e (e.symm y))).hasFDerivAt.hasMFDerivAt.comp
      (e.symm y) ((chartSmooth _ hp).mdifferentiableAt one_ne_zero).hasMFDerivAt).mfderiv
    rw [(germIn _ hp).mfderiv_eq (I := 𝓘(ℝ, Chart3)) (I' := 𝓘(ℝ)), hchain]
    rw [e.right_inv hy]
    rfl

end Penrose.Sobolev

open MeasureTheory Set

namespace Penrose.Sobolev

variable {M : Type} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]

/-- The chart inverse preserves null sets under pullback on its target. -/
theorem chartTransport (μ : Measure M) (e : OpenPartialHomeomorph M Chart3)
    (σ : Chart3 → ℝ)
    (hvol : μ.restrict e.source = Measure.map e.symm
      ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y))))
    (hσ : Measurable σ) (hp : ∀ y ∈ e.target, 0 < σ y) :
    AEMeasurable e.symm (volume.restrict e.target) ∧
      Measure.map e.symm (volume.restrict e.target) ≪ μ := by
  let ν : Measure Chart3 := volume.restrict e.target
  let d := fun y => ENNReal.ofReal (σ y)
  have he : AEMeasurable e.symm ν :=
    e.continuousOn_symm.aemeasurable e.open_target.measurableSet
  have hac : ν ≪ ν.withDensity d := by
    apply withDensity_absolutelyContinuous' (hσ.ennreal_ofReal.aemeasurable)
    filter_upwards [ae_restrict_mem e.open_target.measurableSet] with y hy
    exact (ENNReal.ofReal_pos.mpr (hp y hy)).ne'
  have heq := he.ae_eq_mk
  have heq' := heq.filter_mono (withDensity_absolutelyContinuous ν d).ae_le
  refine ⟨he, Measure.AbsolutelyContinuous.trans (μ₂ := μ.restrict e.source) ?_
    (Measure.absolutelyContinuous_of_le Measure.restrict_le_self)⟩
  calc
    Measure.map e.symm ν = Measure.map (he.mk e.symm) ν := Measure.map_congr heq
    _ ≪ Measure.map (he.mk e.symm) (ν.withDensity d) := hac.map he.measurable_mk
    _ = Measure.map e.symm (ν.withDensity d) := (Measure.map_congr heq').symm
    _ = μ.restrict e.source := hvol.symm

theorem chartTransportAe (μ : Measure M) (e : OpenPartialHomeomorph M Chart3)
    (σ : Chart3 → ℝ)
    (hvol : μ.restrict e.source = Measure.map e.symm
      ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y))))
    (hσ : Measurable σ) (hp : ∀ y ∈ e.target, 0 < σ y)
    {P : M → Prop} (hP : ∀ᵐ x ∂μ, P x) :
    ∀ᵐ y ∂volume.restrict e.target, P (e.symm y) := by
  obtain ⟨he, hac⟩ := chartTransport μ e σ hvol hσ hp
  exact ae_of_ae_map he (hP.filter_mono hac.ae_le)

/-- A positive continuous density on the chart target gives unweighted local
`Lᵖ` control, for every exponent, by attaining its minimum on compact sets. -/
theorem chartLocalLp (μ : Measure M) (e : OpenPartialHomeomorph M Chart3)
    (σ : Chart3 → ℝ)
    (hvol : μ.restrict e.source = Measure.map e.symm
      ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y))))
    (hp : ∀ y ∈ e.target, 0 < σ y) (hcont : ContinuousOn σ e.target)
    {V : Type} [NormedAddCommGroup V] {p : ENNReal} (u : Lp V p μ)
    (K : Set Chart3) (hK : IsCompact K) (hKt : K ⊆ e.target) :
    MemLp (fun y => u (e.symm y)) p (volume.restrict K) := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · simp
  let d := fun y => ENNReal.ofReal (σ y)
  let ν : Measure Chart3 := volume.restrict e.target
  have he : AEMeasurable e.symm ν :=
    e.continuousOn_symm.aemeasurable e.open_target.measurableSet
  have hu := (Lp.memLp u).restrict e.source
  rw [hvol] at hu
  have hw : MemLp (fun y => u (e.symm y)) p (ν.withDensity d) :=
    hu.comp_of_map (he.mono_ac (withDensity_absolutelyContinuous ν d))
  have hwK := hw.restrict K
  rw [restrict_withDensity hK.measurableSet, Measure.restrict_restrict_of_subset hKt] at hwK
  obtain ⟨x, hx, hmin⟩ := hK.exists_isMinOn hne (hcont.mono hKt)
  have hpos : d x ≠ 0 := (ENNReal.ofReal_pos.mpr (hp x (hKt hx))).ne'
  have hdom : d x • volume.restrict K ≤ (volume.restrict K).withDensity d := by
    rw [← withDensity_const]
    apply withDensity_mono
    filter_upwards [ae_restrict_mem hK.measurableSet] with y hy
    exact ENNReal.ofReal_le_ofReal ((isMinOn_iff.mp hmin) y hy)
  have hscale := (hwK.mono_measure hdom).smul_measure (c := (d x)⁻¹) (by simpa using hpos)
  rwa [smul_smul, ENNReal.inv_mul_cancel hpos ENNReal.ofReal_ne_top, one_smul] at hscale

end Penrose.Sobolev

open Set MeasureTheory

namespace Penrose.Sobolev

theorem chartDerivativeOffSupport (φ : Chart3 → ℝ) (y : Chart3) (hy : y ∉ tsupport φ) :
    fderiv ℝ φ y = 0 :=
  fderiv_of_notMem_tsupport ℝ hy

/-- Directional integration by parts on an open chart against a compactly supported test. -/
theorem localParts (U : Set Chart3) (hu : IsOpen U) (f φ : Chart3 → ℝ)
    (hf : ContDiffOn ℝ 1 f U) (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ)
    (hs : tsupport φ ⊆ U) (v : Chart3) :
    (∫ y in U, (fderiv ℝ f y v) * φ y + f y * (fderiv ℝ φ y v)) = 0 := by
  let g := f * φ
  have hsU : tsupport g ⊆ U := tsupport_mul_subset_right.trans hs
  have hgc : HasCompactSupport g := hc.mul_left
  have hg : ContDiff ℝ 1 g := by
    apply contDiff_iff_contDiffAt.mpr
    intro y
    by_cases hy : y ∈ U
    · exact (hf.contDiffAt (hu.mem_nhds hy)).mul hφ.contDiffAt
    · exact contDiffAt_const.congr_of_eventuallyEq
        (notMem_tsupport_iff_eventuallyEq.mp (fun h => hy (hsU h)))
  have hi : Integrable g := hg.continuous.integrable_of_hasCompactSupport hgc
  have hd : Integrable (fun y => fderiv ℝ g y v) :=
    ((hg.continuous_fderiv one_ne_zero).clm_apply continuous_const).integrable_of_hasCompactSupport
      (hgc.fderiv_apply ℝ v)
  calc
    _ = ∫ y in U, fderiv ℝ g y v := by
      apply setIntegral_congr_fun hu.measurableSet
      intro y hy
      have hfy := (hf.contDiffAt (hu.mem_nhds hy)).differentiableAt one_ne_zero
      simp [g, fderiv_mul hfy (hφ.differentiable one_ne_zero y), mul_comm, add_comm]
    _ = ∫ y, fderiv ℝ g y v := by
      apply setIntegral_eq_integral_of_forall_compl_eq_zero
      intro y hy
      simp [chartDerivativeOffSupport g y (fun h => hy (hsU h))]
    _ = 0 := by
      have hparts := integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable
        (μ := volume) (f := fun _ : Chart3 => (1 : ℝ)) (g := g) (v := v)
        (by simp) (by simpa using hd) (by simpa using hi)
        (fun _ _ => differentiableAt_const _) (fun y _ => hg.differentiable one_ne_zero y)
      simpa using hparts

end Penrose.Sobolev

open MeasureTheory Set

namespace Penrose.Sobolev

variable {M V : Type} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M] [T2Space M]
    [NormedAddCommGroup V]

/-- A chart field that is bounded and supported on a compact subset of the
chart target gives an Lp field after extending it by zero on the manifold. -/
theorem testFieldLp (μ : Measure M) [IsFiniteMeasureOnCompacts μ]
    (e : OpenPartialHomeomorph M Chart3) (B : Chart3 → V) (hB : StronglyMeasurable B)
    (K : Set Chart3) (hK : IsCompact K) (hs : K ⊆ e.target)
    (hn : ∃ C : ℝ, ∀ y ∈ K, ‖B y‖ ≤ C) (hoff : ∀ y ∉ K, B y = 0)
    (Q : M → V) (h₀ : ∀ x ∉ e.source, Q x = 0)
    (heq : ∀ y ∈ e.target, Q (e.symm y) = B y) (p : ENNReal) : MemLp Q p μ := by
  classical
  let S := e.symm '' K
  have hS : IsCompact S := hK.image_of_continuousOn (e.symm.continuousOn.mono hs)
  have hsource : S ⊆ e.source := by
    rintro _ ⟨y, hy, rfl⟩
    exact e.map_target (hs hy)
  have chartEq (x : M) (hx : x ∈ e.source) : Q x = B (e x) := by
    simpa only [e.left_inv hx] using heq (e x) (e.map_source hx)
  have hzero (x : M) (hx : x ∉ S) : Q x = 0 := by
    by_cases h : x ∈ e.source
    · exact (chartEq x h).trans (hoff _ (fun hy => hx ⟨e x, hy, e.left_inv h⟩))
    · exact h₀ x h
  let c : M → Chart3 := S.piecewise e (fun _ => 0)
  have hcm : Measurable c :=
    (e.continuousOn.mono hsource).measurable_piecewise continuousOn_const hS.isClosed.measurableSet
  have hQ : Q = S.indicator (B ∘ c) := by
    funext x
    by_cases hx : x ∈ S
    · simpa [c, hx] using chartEq x (hsource hx)
    · simp [hx, hzero x hx]
  have hmeas : StronglyMeasurable Q := by
    rw [hQ]
    exact (hB.comp_measurable hcm).indicator hS.isClosed.measurableSet
  obtain ⟨C, hC⟩ := hn
  apply (HasCompactSupport.intro hS hzero).memLp_of_bound hmeas.aestronglyMeasurable |C|
  apply Filter.Eventually.of_forall
  intro x
  by_cases hx : x ∈ S
  · obtain ⟨y, hy, rfl⟩ := hx
    rw [heq y (hs hy)]
    exact (hC y hy).trans (le_abs_self _)
  · simp [hzero x hx]

/-- Divide a compactly supported chart test by its positive density and
transport it to the manifold as an Lp test field. -/
theorem dualTest (μ : Measure M) [IsFiniteMeasureOnCompacts μ]
    (e : OpenPartialHomeomorph M Chart3) (σ : Chart3 → ℝ)
    (hp : ∀ y ∈ e.target, 0 < σ y) (hc : ContinuousOn σ e.target)
    [NormedSpace ℝ V] (B : Chart3 → V) (hB : StronglyMeasurable B)
    (hb : ∀ K : Set Chart3, IsCompact K → K ⊆ e.target → ∃ C : ℝ, ∀ y ∈ K, ‖B y‖ ≤ C)
    (φ : Chart3 → ℝ) (hφ : Continuous φ) (hs : HasCompactSupport φ)
    (hf : tsupport φ ⊆ e.target) (p : ENNReal) :
    ∃ Q : M → V, MemLp Q p μ ∧ (∀ x ∉ e.source, Q x = 0) ∧
      ∀ y ∈ e.target, Q (e.symm y) = (φ y / σ y) • B y := by
  classical
  let g : Chart3 → ℝ := e.target.piecewise (φ / σ) (fun _ => 0)
  have hratio : ContinuousOn (φ / σ) e.target :=
    hφ.continuousOn.div hc fun y hy => (hp y hy).ne'
  have hg : Measurable g :=
    hratio.measurable_piecewise continuousOn_const e.open_target.measurableSet
  let T := g • B
  have hT : StronglyMeasurable T := hg.stronglyMeasurable.smul hB
  let Q : M → V := e.source.piecewise (T ∘ e) (fun _ => 0)
  have h₀ (x : M) (hx : x ∉ e.source) : Q x = 0 := by simp [Q, hx]
  have heq (y : Chart3) (hy : y ∈ e.target) : Q (e.symm y) = T y := by
    simp [Q, e.map_target hy, e.right_inv hy]
  refine ⟨Q, ?_, h₀, fun y hy => ?_⟩
  · apply testFieldLp μ e T hT (tsupport φ) hs hf _ _ Q h₀ heq p
    · obtain ⟨c, hc'⟩ := hs.exists_bound_of_continuousOn (hratio.mono hf)
      obtain ⟨d, hd⟩ := hb _ hs hf
      refine ⟨|c| * |d|, fun y hy => ?_⟩
      change ‖g y • B y‖ ≤ _
      rw [norm_smul]
      have hgy : g y = (φ / σ) y := by simp [g, hf hy]
      rw [hgy]
      exact mul_le_mul ((hc' y hy).trans (le_abs_self _)) ((hd y hy).trans (le_abs_self _))
        (norm_nonneg _) (abs_nonneg _)
    · intro y hy
      by_cases ht : y ∈ e.target <;> simp [T, g, ht, image_eq_zero_of_notMem_tsupport hy]
  · simp [heq y hy, T, g, hy]

end Penrose.Sobolev

open MeasureTheory Set
open scoped Manifold

namespace Penrose.Sobolev

private instance dualGraphHolder : ENNReal.HolderConjugate 6 (6 / 5) := by
  constructor
  rw [inv_one]
  have h₁ : (6 : ENNReal)⁻¹ ≠ ⊤ := ENNReal.inv_ne_top.mpr (by norm_num)
  have h₂ : (6 / 5 : ENNReal)⁻¹ ≠ ⊤ :=
    ENNReal.inv_ne_top.mpr (ENNReal.div_ne_zero.mpr ⟨by norm_num, by norm_num⟩)
  apply (ENNReal.toReal_eq_toReal_iff' (ENNReal.add_ne_top.mpr ⟨h₁, h₂⟩) (by simp)).mp
  norm_num [ENNReal.toReal_add h₁ h₂, ENNReal.toReal_inv, ENNReal.toReal_div]

private instance dualGraphFact : Fact (1 ≤ (6 / 5 : ENNReal)) := by
  constructor
  apply (ENNReal.toReal_le_toReal (by norm_num)
    (ENNReal.div_ne_top (by norm_num) (by norm_num))).mp
  norm_num [ENNReal.toReal_div]

variable {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M] [MeasurableSpace M]
  [NormedAddCommGroup V] [InnerProductSpace ℝ V] {μ : Measure M} {P : CovectorFrame M V}

omit [TopologicalSpace M] [ChartedSpace Chart3 M] in
private theorem integrable_dual_inner {u Q : M → V} (hu : MemLp u 2 μ) (hQ : MemLp Q 2 μ) :
    Integrable (fun x => inner ℝ (u x) (Q x)) μ :=
  memLp_one_iff_integrable.mp
    ((innerSL ℝ : V →L[ℝ] V →L[ℝ] ℝ).memLp_of_bilin 1 hu hQ)

theorem dualGraph_integrable (d : CoreBound μ P) (z : ↥(energySpace μ P))
    (Q : M → V) (φ : M → ℝ) (hQ : MemLp Q 2 μ) (hφ : MemLp φ (6 / 5 : ENNReal) μ) :
    Integrable (fun x => inner ℝ (z.val x) (Q x) + d.values z x * φ x) μ :=
  (integrable_dual_inner (Lp.memLp z.val) hQ).add ((Lp.memLp (d.values z)).integrable_mul hφ)

/-- A test identity extends to the closed Sobolev gradient graph by the two dual pairings. -/
theorem dualGraph (d : CoreBound μ P) (z : ↥(energySpace μ P))
    (Q : M → V) (φ : M → ℝ) (hQ : MemLp Q 2 μ) (hφ : MemLp φ (6 / 5 : ENNReal) μ)
    (htest : ∀ f : M → ℝ, ContMDiff 𝓘(ℝ, Chart3) 𝓘(ℝ) 1 f → HasCompactSupport f →
      MemLp (frameGrad P f) 2 μ → MemLp f 6 μ →
      (∫ x, inner ℝ (frameGrad P f x) (Q x) + f x * φ x ∂μ) = 0) :
    (∫ x, inner ℝ (z.val x) (Q x) + d.values z x * φ x ∂μ) = 0 := by
  let _ := sixCoreFact
  let I : V →L[ℝ] V →L[ℝ] ℝ := innerSL ℝ
  let J : ℝ →L[ℝ] ℝ →L[ℝ] ℝ := ContinuousLinearMap.mul ℝ ℝ
  let K := (I.lpPairing μ 2 2).flip (hQ.toLp Q)
  let H := (J.lpPairing μ 6 (6 / 5)).flip (hφ.toLp φ)
  have hrep (p : Lp V 2 μ × Lp ℝ 6 μ) :
      K p.1 + H p.2 = ∫ x, inner ℝ (p.1 x) (Q x) + p.2 x * φ x ∂μ := by
    change I.lpPairing μ 2 2 p.1 (hQ.toLp Q) + J.lpPairing μ 6 (6 / 5) p.2 (hφ.toLp φ) = _
    have hmul : Integrable (fun x => p.2 x * φ x) μ := (Lp.memLp p.2).integrable_mul hφ
    rw [ContinuousLinearMap.lpPairing_eq_integral, ContinuousLinearMap.lpPairing_eq_integral,
      integral_add (integrable_dual_inner (Lp.memLp p.1) hQ) hmul]
    congr 1
    · apply integral_congr_ae
      filter_upwards [hQ.coeFn_toLp] with x hx
      rw [hx]; rfl
    · apply integral_congr_ae
      filter_upwards [hφ.coeFn_toLp] with x hx
      rw [hx]; rfl
  have hc : IsClosed {p : Lp V 2 μ × Lp ℝ 6 μ | K p.1 + H p.2 = 0} :=
    isClosed_eq ((K.continuous.comp continuous_fst).add (H.continuous.comp continuous_snd))
      continuous_const
  have hcore : (gradientGraph μ P : Set (Lp V 2 μ × Lp ℝ 6 μ)) ⊆
      {p | K p.1 + H p.2 = 0} := by
    intro p hp
    obtain ⟨f, hf, hcompact, hgrad, hvalue⟩ := hp
    change K p.1 + H p.2 = 0
    rw [hrep]
    refine (integral_congr_ae ?_).trans (htest f hf hcompact
      (MemLp.ae_eq hgrad (Lp.memLp p.1)) (MemLp.ae_eq hvalue (Lp.memLp p.2)))
    filter_upwards [hgrad, hvalue] with x hx hy
    rw [hx, hy]
  rw [← hrep (z.val, d.values z)]
  exact closure_minimal hcore hc (d.value_mem z)

end Penrose.Sobolev
namespace Penrose.Sobolev

open MeasureTheory Filter Function Set Penrose.Rellich
open scoped Topology ENNReal Manifold ContDiff
noncomputable section
local notation "I₃" => 𝓘(ℝ, Chart3)
local instance localPdeSix : Fact (1 ≤ (6 : ENNReal)) := ⟨by norm_num⟩

variable {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M]
  [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  {μ : Measure M} {P : CovectorFrame M V}

/-- Coordinate components of a measurable orthonormal frame.
The forward map encodes a coordinate covector. Pairing the encoded
gradient with the backward map recovers the coordinate derivative. -/
structure ChartFrame (P : CovectorFrame M V) (x : M) where
  enc : Chart3 → (Chart3 →L[ℝ] ℝ) →L[ℝ] V
  read : Chart3 → Chart3 →L[ℝ] V
  encMeas : StronglyMeasurable enc
  readMeas : StronglyMeasurable read
  encBound : ∀ K : Set Chart3, IsCompact K → K ⊆ (chartAt Chart3 x).target →
    ∃ C : ℝ, ∀ y ∈ K, ‖enc y‖ ≤ C
  readBound : ∀ K : Set Chart3, IsCompact K → K ⊆ (chartAt Chart3 x).target →
    ∃ C : ℝ, ∀ y ∈ K, ‖read y‖ ≤ C
  encode : ∀ y ∈ (chartAt Chart3 x).target, ∀ l : Chart3 →L[ℝ] ℝ,
    P ((chartAt Chart3 x).symm y)
      (l.comp (mfderiv I₃ I₃ (chartAt Chart3 x) ((chartAt Chart3 x).symm y))) = enc y l
  recover : ∀ y ∈ (chartAt Chart3 x).target,
    ∀ (l : TangentSpace I₃ ((chartAt Chart3 x).symm y) →L[ℝ] ℝ) (v : Chart3),
      inner ℝ (P ((chartAt Chart3 x).symm y) l) (read y v) =
        l (mfderiv I₃ I₃ (chartAt Chart3 x).symm y v)

variable {x : M}

namespace ChartFrame

variable (p : ChartFrame P x)

omit [MeasurableSpace M] in
theorem readColumn (v : Chart3) :
    StronglyMeasurable (fun y => p.read y v) ∧ ∀ K : Set Chart3,
      IsCompact K → K ⊆ (chartAt Chart3 x).target → ∃ C, ∀ y ∈ K, ‖p.read y v‖ ≤ C := by
  constructor
  · have h : Continuous (fun A : Chart3 →L[ℝ] V => A v) :=
      continuous_id.clm_apply continuous_const
    exact h.comp_stronglyMeasurable p.readMeas
  · intro K hK hs
    obtain ⟨C,hC⟩ := p.readBound K hK hs
    exact ⟨C*‖v‖, fun y hy => ((p.read y).le_opNorm _).trans
      (mul_le_mul_of_nonneg_right (hC y hy) (norm_nonneg v))⟩

omit [MeasurableSpace M] in
set_option backward.isDefEq.respectTransparency false in
theorem smoothRead [IsManifold I₃ 1 M] {f : M → ℝ} (hf : ContMDiff I₃ 𝓘(ℝ) 1 f)
    (y : Chart3) (hy : y ∈ (chartAt Chart3 x).target) (v : Chart3) :
    inner ℝ (frameGrad P f ((chartAt Chart3 x).symm y)) (p.read y v) =
      fderiv ℝ (f ∘ (chartAt Chart3 x).symm) y v := by
  let e := chartAt Chart3 x
  have hp : ContMDiffAt I₃ I₃ 1 e.symm y := (contMDiffOn_chart_symm
    (I := I₃) (x := x)).contMDiffAt (e.open_target.mem_nhds hy)
  have hc := (((hf (e.symm y)).mdifferentiableAt (by simp)).hasMFDerivAt).comp y
    (hp.mdifferentiableAt (by simp)).hasMFDerivAt
  unfold frameGrad
  rw [p.recover y hy, hc.hasFDerivAt.fderiv]
  rfl

end ChartFrame

namespace VolumeAtlas

variable [BorelSpace M] (g : VolumeAtlas μ P)

/-- Exact transport including support, integrability and zero integral. -/
theorem transportZero (x : M) {F : M → ℝ} (hi : Integrable F μ)
    (hoff : ∀ p ∉ (chartAt Chart3 x).source, F p = 0) :
    IntegrableOn (fun y => g.σ x y * F ((chartAt Chart3 x).symm y))
      (chartAt Chart3 x).target MeasureTheory.volume ∧
    (∫ y in (chartAt Chart3 x).target, g.σ x y * F ((chartAt Chart3 x).symm y)) =
      ∫ p, F p ∂μ := by
  let e := chartAt Chart3 x
  obtain ⟨_, hint, heq⟩ := chartMass μ e (g.σ x) (g.volume x) (g.meas x)
    (g.sign x) F hi e.target e.open_target.measurableSet (Subset.refl _)
  have he : e.source ∩ e ⁻¹' e.target = e.source := inter_eq_self_of_subset_left e.mapsTo
  rw [he, setIntegral_eq_integral_of_forall_compl_eq_zero hoff] at heq
  exact ⟨hint,heq.symm⟩

end VolumeAtlas

variable (d : CoreBound μ P)

theorem CoreBound.ofFunction (f : M → ℝ)
    (hf : ContMDiff I₃ 𝓘(ℝ) 1 f) (hk : HasCompactSupport f)
    (hg : MemLp (frameGrad P f) 2 μ) (hv : MemLp f 6 μ) :
    ∃ y : ↥(energySpace μ P), (y.val : M → V) =ᵐ[μ] frameGrad P f ∧
      (d.values y : M → ℝ) =ᵐ[μ] f := by
  let u := hg.toLp _
  let v := hv.toLp _
  have h : (u,v) ∈ gradientGraph μ P := ⟨f,hf,hk,hg.coeFn_toLp,hv.coeFn_toLp⟩
  have hm := (gradientGraph μ P).le_topologicalClosure h
  let y : ↥(energySpace μ P) := ⟨u, memEnergyOfPair (a := u) (b := v) hm⟩
  have he : d.values y = v := d.value_eq _ _ hm
  exact ⟨y, hg.coeFn_toLp, by rw [he]; exact hv.coeFn_toLp⟩

theorem CoreBound.heightTest (f : M → ℝ)
    (hf : ContMDiff I₃ 𝓘(ℝ) 1 f) (hk : HasCompactSupport f)
    (hg : MemLp (frameGrad P f) 2 μ) (hv : MemLp f 6 μ) (hl : MemLp f 2 μ) :
    ∃ k : Heights d, ((heightScalar d.values k).val : M → V) =ᵐ[μ] frameGrad P f ∧
      (heightObservation d.values k : M → ℝ) =ᵐ[μ] f := by
  obtain ⟨z,hz,he⟩ := d.ofFunction f hf hk hg hv
  let k : Heights d := ⟨WithLp.toLp 2 (z,hl.toLp f),hl.coeFn_toLp.trans he.symm⟩
  exact ⟨k,hz,hl.coeFn_toLp⟩

namespace ChartFrame

variable (p : ChartFrame P x)

omit [MeasurableSpace M] in
theorem encTest (φ : Chart3 → ℝ) (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ)
    (hs : tsupport φ ⊆ (chartAt Chart3 x).target) :
    StronglyMeasurable (fun y => p.enc y (fderiv ℝ φ y)) ∧
    ∃ C : ℝ, ∀ y ∈ tsupport φ, ‖p.enc y (fderiv ℝ φ y)‖ ≤ C := by
  have h := hφ.continuous_fderiv one_ne_zero
  constructor
  · have hm : Continuous (fun z : ((Chart3 →L[ℝ] ℝ) →L[ℝ] V) × (Chart3 →L[ℝ] ℝ) =>
        z.1 z.2) := continuous_fst.clm_apply continuous_snd
    exact hm.comp_stronglyMeasurable (p.encMeas.prodMk h.stronglyMeasurable)
  · obtain ⟨L,hL⟩ := p.encBound _ hc hs
    obtain ⟨D,hD⟩ := IsCompact.exists_bound_of_continuousOn hc h.continuousOn
    exact ⟨L*D,fun y hy => ((p.enc y).le_opNorm _).trans
      (mul_le_mul (hL y hy) (hD y hy) (norm_nonneg _) ((norm_nonneg (p.enc y)).trans (hL y hy)))⟩

variable [BorelSpace M] [T2Space M] [IsManifold I₃ 1 M] [IsFiniteMeasureOnCompacts μ]

set_option maxHeartbeats 600000 in
theorem realize (φ : Chart3 → ℝ)
    (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ)
    (hs : tsupport φ ⊆ (chartAt Chart3 x).target) :
    ∃ (z : ↥(energySpace μ P)) (k : Heights d) (F : M → V) (w : M → ℝ),
      (z.val : M → V) =ᵐ[μ] F ∧ (d.values z : M → ℝ) =ᵐ[μ] w ∧
      ((heightScalar d.values k).val : M → V) =ᵐ[μ] F ∧
      (heightObservation d.values k : M → ℝ) =ᵐ[μ] w ∧
      (∀ y ∉ (chartAt Chart3 x).source, F y = 0 ∧ w y = 0) ∧
      ∀ y ∈ (chartAt Chart3 x).target, F ((chartAt Chart3 x).symm y) = p.enc y (fderiv ℝ φ y) ∧
        w ((chartAt Chart3 x).symm y) = φ y := by
  obtain ⟨w,hw,hk,ho,he⟩ := chartTest x φ hφ hc hs
  have h₀ (y) (hy : y ∉ (chartAt Chart3 x).source) : frameGrad P w y = 0 := by
    rw [frameGrad,(ho _ hy).2]
    exact (P y).map_zero
  have h₁ (y) (hy : y ∈ (chartAt Chart3 x).target) :
      frameGrad P w ((chartAt Chart3 x).symm y) = p.enc y (fderiv ℝ φ y) := by
    rw [frameGrad,(he _ hy).2,p.encode y hy]
  obtain ⟨hm,hb⟩ := p.encTest φ hφ hc hs
  have hg := testFieldLp μ _ _ hm _ hc hs hb (fun y hy => by
    rw [chartDerivativeOffSupport _ _ hy, map_zero]) _ h₀ h₁ 2
  have hv : MemLp w 6 μ := hw.continuous.memLp_of_hasCompactSupport hk
  have ht : MemLp w 2 μ := hw.continuous.memLp_of_hasCompactSupport hk
  obtain ⟨z,hz,he'⟩ := d.ofFunction w hw hk hg hv
  obtain ⟨k,hg',hv'⟩ := d.heightTest w hw hk hg hv ht
  exact ⟨z,k,_,_,hz,he',hg',hv',fun y hy => ⟨h₀ y hy,(ho y hy).1⟩,
    fun y hy => ⟨h₁ y hy,(he y hy).1⟩⟩

end ChartFrame
namespace ChartFrame
variable [BorelSpace M] [T2Space M] [IsManifold I₃ 1 M] [IsFiniteMeasureOnCompacts μ]
    (g : VolumeAtlas μ P) (p : ChartFrame P x)

omit [IsManifold I₃ 1 M] in
private theorem dualPair (φ : Chart3 → ℝ) (hφ : ContDiff ℝ 1 φ)
    (hc : HasCompactSupport φ) (hs : tsupport φ ⊆ (chartAt Chart3 x).target)
    (v : Chart3) :
    ∃ (Q : M → V) (b : M → ℝ), MemLp Q 2 μ ∧ MemLp b (6/5 : ENNReal) μ ∧
    (∀ t ∉ (chartAt Chart3 x).source, Q t = 0 ∧ b t = 0) ∧
    ∀ y ∈ (chartAt Chart3 x).target, ∀ (w : V) (r : ℝ),
      g.σ x y * (inner ℝ w (Q ((chartAt Chart3 x).symm y)) +
        r * b ((chartAt Chart3 x).symm y)) =
      inner ℝ w (p.read y v) * φ y + r * fderiv ℝ φ y v := by
  let e := chartAt Chart3 x
  obtain ⟨hu,hv⟩ := p.readColumn v
  obtain ⟨Q,hQ,ho,hq⟩ := dualTest μ e _ (g.positiveDensity x)
    (g.densityCont x) _ hu hv φ hφ.continuous hc hs 2
  let ψ := fun y => fderiv ℝ φ y v
  have hψ : Continuous ψ := (hφ.continuous_fderiv one_ne_zero).clm_apply continuous_const
  have hsub : tsupport ψ ⊆ tsupport φ := by
    apply closure_minimal _ (isClosed_tsupport _)
    intro y hy
    by_contra hn
    exact hy (by simp [ψ,chartDerivativeOffSupport φ y hn])
  obtain ⟨b,hb,h₀,he⟩ := dualTest μ e _ (g.positiveDensity x)
    (g.densityCont x) (fun _ => (1:ℝ)) stronglyMeasurable_const
    (fun _ _ _ => ⟨1,fun _ _ => by simp⟩) ψ hψ (hc.fderiv_apply ℝ v)
    (hsub.trans hs) (6/5)
  refine ⟨Q,b,hQ,hb,fun t ht => ⟨ho t ht,h₀ t ht⟩,?_⟩
  intro y hy w r
  have hd := g.positiveDensity x y hy
  rw [hq y hy,he y hy,real_inner_smul_right,smul_eq_mul,mul_one]
  unfold ψ
  field_simp

include g in
set_option maxHeartbeats 1200000 in
/-- The closed energy graph gives the actual distributional derivative
against every chart test. The coordinate density cancels from both
terms before integration by parts in Lebesgue measure. -/
theorem weakDerivative (z : ↥(energySpace μ P)) (v : Chart3)
    (φ : Chart3 → ℝ) (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ)
    (hs : tsupport φ ⊆ (chartAt Chart3 x).target) :
    let e := chartAt Chart3 x
    let F := fun y => inner ℝ (z.val (e.symm y)) (p.read y v) * φ y +
      d.values z (e.symm y) * fderiv ℝ φ y v
    IntegrableOn F e.target volume ∧ (∫ y in e.target, F y) = 0 := by
  intro e F
  obtain ⟨Q,b,hQ,hb,ho,hpair⟩ := p.dualPair g φ hφ hc hs v
  have ha : (∫ t, inner ℝ (z.val t) (Q t) + d.values z t * b t ∂μ) = 0 := by
    refine dualGraph d z Q b hQ hb ?_
    intro f hf hfc hfg hfv
    obtain ⟨y,hy,hval⟩ := d.ofFunction f hf hfc hfg hfv
    have hi : Integrable (fun t => inner ℝ (frameGrad P f t) (Q t) + f t * b t) μ := by
      refine (dualGraph_integrable d y Q b hQ hb).congr ?_
      filter_upwards [hy,hval] with t ht hv
      rw [ht,hv]
    obtain ⟨_,he⟩ := g.transportZero x hi (fun t ht => by
      simp only [(ho t ht).1,(ho t ht).2,inner_zero_right,mul_zero,add_zero])
    have hloc : ContDiffOn ℝ 1 (f ∘ e.symm) e.target := by
      intro y hyt
      have hu : ContMDiffAt I₃ I₃ 1 e.symm y :=
        (contMDiffOn_chart_symm (I := I₃) (x := x)).contMDiffAt (e.open_target.mem_nhds hyt)
      exact (contMDiffAt_iff_contDiffAt.mp ((hf _).comp y hu)).contDiffWithinAt
    refine he.symm.trans ((setIntegral_congr_fun e.open_target.measurableSet ?_).trans
      (localParts e.target e.open_target _ _ hloc hφ hc hs v))
    intro a hat
    refine (hpair a hat (frameGrad P f (e.symm a)) (f (e.symm a))).trans ?_
    exact congrArg (fun w => w * φ a + f (e.symm a) * fderiv ℝ φ a v) (p.smoothRead hf a hat v)
  obtain ⟨hint,he⟩ := g.transportZero x (dualGraph_integrable d z Q b hQ hb) (fun t ht => by
    simp only [(ho t ht).1,(ho t ht).2,inner_zero_right,mul_zero,add_zero])
  have heq : (fun y => g.σ x y * (inner ℝ (z.val (e.symm y)) (Q (e.symm y)) +
      d.values z (e.symm y) * b (e.symm y))) =ᵐ[volume.restrict e.target] F := by
    filter_upwards [ae_restrict_mem e.open_target.measurableSet] with y hy
    exact hpair y hy _ _
  exact ⟨hint.congr_fun_ae heq, (integral_congr_ae heq.symm).trans (he.trans ha)⟩

end ChartFrame
/-- Local weak derivatives in the coordinate Lebesgue measure. -/
structure InChart (U : Set Chart3) (w : Chart3 → ℝ)
    (G : Chart3 → Chart3 → ℝ) : Prop where
  localValue : ∀ K : Set Chart3, IsCompact K → K ⊆ U → MemLp w 2 (volume.restrict K)
  localGrad : ∀ v (K : Set Chart3), IsCompact K → K ⊆ U →
    MemLp (fun y => G y v) 2 (volume.restrict K)
  weak : ∀ (v : Chart3) (φ : Chart3 → ℝ), ContDiff ℝ 1 φ → HasCompactSupport φ →
    tsupport φ ⊆ U →
      IntegrableOn (fun y => G y v * φ y + w y * fderiv ℝ φ y v) U volume ∧
      (∫ y in U, G y v * φ y + w y * fderiv ℝ φ y v) = 0

namespace ChartFrame
variable (p : ChartFrame P x)

def component (z : ↥(energySpace μ P)) (y v : Chart3) : ℝ :=
  inner ℝ (z.val ((chartAt Chart3 x).symm y)) (p.read y v)

variable [BorelSpace M] (g : VolumeAtlas μ P)

include g in
theorem componentLp (z : ↥(energySpace μ P)) (v : Chart3) (K : Set Chart3)
    (hk : IsCompact K) (hs : K ⊆ (chartAt Chart3 x).target) :
    MemLp (fun y => p.component z y v) 2 (volume.restrict K) := by
  obtain ⟨hm,hb⟩ := p.readColumn v
  obtain ⟨C,hC⟩ := hb K hk hs
  have hv := chartLocalLp μ _ _ (g.volume x) (g.positiveDensity x) (g.densityCont x)
    z.val K hk hs
  refine hv.of_le_mul (c := C) (hv.aestronglyMeasurable.inner hm.aestronglyMeasurable) ?_
  filter_upwards [ae_restrict_mem hk.measurableSet] with y hy
  rw [component, Real.norm_eq_abs, mul_comm C]
  exact (abs_real_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_left
    (hC y hy) (norm_nonneg _))

variable [T2Space M] [IsManifold I₃ 1 M] [IsFiniteMeasureOnCompacts μ]

include g in
theorem inChart (z : ↥(energySpace μ P)) :
    InChart (chartAt Chart3 x).target (fun y => d.values z ((chartAt Chart3 x).symm y))
      (p.component z) where
  localValue K hk hs := by
    let _ : IsFiniteMeasure (volume.restrict K) :=
      isFiniteMeasure_restrict.mpr hk.measure_lt_top.ne
    exact (chartLocalLp μ _ _ (g.volume x) (g.positiveDensity x) (g.densityCont x)
      (d.values z) K hk hs).mono_exponent (by norm_num)
  localGrad := p.componentLp g z
  weak := p.weakDerivative d g z

end ChartFrame

theorem InChart.addOne {U : Set Chart3} (hU : IsOpen U) {w : Chart3 → ℝ}
    {G : Chart3 → Chart3 → ℝ} (h : InChart U w G) :
    InChart U (fun y => 1 + w y) G := by
  refine ⟨?_,h.localGrad,?_⟩
  · intro K hk hs
    let _ : IsFiniteMeasure (volume.restrict K) :=
      isFiniteMeasure_restrict.mpr hk.measure_lt_top.ne
    exact (memLp_const (1:ℝ)).add (h.localValue K hk hs)
  · intro v φ hf hc hs
    obtain ⟨hi,he⟩ := h.weak v φ hf hc hs
    have hd : IntegrableOn (fun y => fderiv ℝ φ y v) U volume :=
      (((hf.continuous_fderiv one_ne_zero).clm_apply continuous_const).integrable_of_hasCompactSupport
        (hc.fderiv_apply ℝ v)).integrableOn
    have hz : (∫ y in U, fderiv ℝ φ y v) = 0 := by
      simpa using localParts U hU (fun _ => 1) φ contDiffOn_const hf hc hs v
    have hfun : (fun y => G y v * φ y + (1 + w y) * fderiv ℝ φ y v) =
        (fun y => G y v * φ y + w y * fderiv ℝ φ y v) + (fun y => fderiv ℝ φ y v) := by
      funext y
      simp only [Pi.add_apply]
      ring
    rw [hfun]
    refine ⟨hi.add hd, ?_⟩
    exact (integral_add hi hd).trans (by rw [he,hz,zero_add])

theorem InChart.eqValue {U : Set Chart3} {w w' : Chart3 → ℝ}
    {G : Chart3 → Chart3 → ℝ} (h : InChart U w G) (he : w =ᵐ[volume.restrict U] w') :
    InChart U w' G := by
  refine ⟨?_,h.localGrad,?_⟩
  · intro K hk hs
    exact (h.localValue K hk hs).ae_eq (he.filter_mono
      (Measure.absolutelyContinuous_of_le (Measure.restrict_mono hs le_rfl)).ae_le)
  · intro v φ hf hc hs
    obtain ⟨hi,hv⟩ := h.weak v φ hf hc hs
    have ht : (fun y => G y v * φ y + w y * fderiv ℝ φ y v) =ᵐ[volume.restrict U]
        fun y => G y v * φ y + w' y * fderiv ℝ φ y v := by
      filter_upwards [he] with y hy
      rw [hy]
    exact ⟨hi.congr_fun_ae ht,(integral_congr_ae ht.symm).trans hv⟩

namespace ChartFrame

variable (p : ChartFrame P x)

/-- The coordinate differential, with a linear dependence on the
direction, recovered from an arbitrary frame field. -/
def decode (y : Chart3) (w : V) : Chart3 →L[ℝ] ℝ :=
  (innerSL ℝ w).comp (p.read y)

omit [MeasurableSpace M] in
set_option backward.isDefEq.respectTransparency false in
theorem roundTrip [IsManifold I₃ 1 M] (f : M → ℝ) (hf : ContMDiff I₃ 𝓘(ℝ) 1 f)
    (y : Chart3) (hy : y ∈ (chartAt Chart3 x).target) :
    p.enc y (p.decode y (frameGrad P f ((chartAt Chart3 x).symm y))) =
      frameGrad P f ((chartAt Chart3 x).symm y) := by
  let e := chartAt Chart3 x
  have he : p.decode y (frameGrad P f (e.symm y)) = fderiv ℝ (f ∘ e.symm) y := by
    ext v
    exact p.smoothRead hf y hy v
  have h₀ := e.map_target hy
  have hh : f =ᶠ[𝓝 (e.symm y)] (f ∘ e.symm) ∘ e := by
    filter_upwards [e.eventually_left_inverse h₀] with r hr
    exact congrArg f hr.symm
  have h₁ : ContMDiffAt I₃ I₃ 1 e.symm (e (e.symm y)) :=
    contMDiffOn_chart_symm.contMDiffAt (e.open_target.mem_nhds (e.map_source h₀))
  have h₂ : ContMDiffAt I₃ I₃ 1 e (e.symm y) :=
    contMDiffOn_chart.contMDiffAt (e.open_source.mem_nhds h₀)
  have h₃ := (contMDiffAt_iff_contDiffAt.mp ((hf _).comp _ h₁)).differentiableAt one_ne_zero
  have hj := (h₃.hasFDerivAt.hasMFDerivAt.comp (e.symm y)
    (h₂.mdifferentiableAt one_ne_zero).hasMFDerivAt).mfderiv
  rw [he, ← p.encode y hy, frameGrad, hh.mfderiv_eq (I := I₃) (I' := 𝓘(ℝ)), hj]
  rw [e.right_inv hy]
  rfl

def form (z : ↥(energySpace μ P)) (y : Chart3) : Chart3 →L[ℝ] ℝ :=
  p.decode y (z.val ((chartAt Chart3 x).symm y))

variable [BorelSpace M] [IsManifold I₃ 1 M] (g : VolumeAtlas μ P)

include g d in
/-- The actual limit of the gradients is recovered from its weak
chart differential. Surjectivity onto an ambient frame space is
unnecessary, because the image is closed under a.e. limits. -/
theorem encode_form (z : ↥(energySpace μ P)) :
    ∀ᵐ y ∂volume.restrict (chartAt Chart3 x).target,
      p.enc y (p.form z y) = z.val ((chartAt Chart3 x).symm y) := by
  obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp
    (show (z.val,d.values z) ∈ closure (gradientGraph μ P : Set (Lp V 2 μ × Lp ℝ 6 μ))
      from d.value_mem z)
  have hfst : Tendsto (fun n => (u n).1) atTop (𝓝 z.val) := (continuous_fst.tendsto _).comp ht
  obtain ⟨φ,_,hφ⟩ := lpSubsequence (by norm_num) hfst
  let e := chartAt Chart3 x
  have hlim := chartTransportAe μ e _ (g.volume x) (g.meas x) (g.positiveDensity x) hφ
  have hrt (n : ℕ) : ∀ᵐ y ∂volume.restrict e.target,
      p.enc y (p.decode y ((u (φ n)).1 (e.symm y))) = (u (φ n)).1 (e.symm y) := by
    obtain ⟨f,hf,_,hg,_⟩ := hu (φ n)
    have ha := chartTransportAe μ e _ (g.volume x) (g.meas x) (g.positiveDensity x) hg
    filter_upwards [ha, ae_restrict_mem e.open_target.measurableSet] with y hy he
    change (u (φ n)).1 (e.symm y) = frameGrad P f (e.symm y) at hy
    rw [hy]
    exact p.roundTrip f hf y he
  filter_upwards [hlim, ae_all_iff.mpr hrt] with y hy he
  have hc : Continuous (fun w => p.enc y (p.decode y w)) :=
    (p.enc y).continuous.comp ((innerSL ℝ).continuous.clm_comp continuous_const)
  exact tendsto_nhds_unique_of_eventuallyEq ((hc.tendsto _).comp hy) hy
    (Eventually.of_forall he)

end ChartFrame
/-- The weak equation on one coordinate domain, with Lebesgue
measure and explicit volume density in the test integrand. -/
def ChartEquation (U : Set Chart3) (σ : Chart3 → ℝ)
    (F : Chart3 → ℝ → (Chart3 →L[ℝ] ℝ) → ℝ) : Prop :=
  ∀ φ : Chart3 → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ → tsupport φ ⊆ U →
    IntegrableOn (fun y => σ y * F y (φ y) (fderiv ℝ φ y)) U volume ∧
    (∫ y in U, σ y * F y (φ y) (fderiv ℝ φ y)) = 0

namespace ChartFrame
variable [T2Space M] [BorelSpace M] [IsManifold I₃ 1 M] [IsFiniteMeasureOnCompacts μ]
  (g : VolumeAtlas μ P) (p : ChartFrame P x)

set_option maxHeartbeats 1200000 in
theorem testEquation
    (F : M → ℝ → V → ℝ) (h₀ : ∀ r, F r 0 0 = 0)
    (H : Chart3 → ℝ → (Chart3 →L[ℝ] ℝ) → ℝ)
    (hH : ∀ᵐ y ∂volume.restrict (chartAt Chart3 x).target, ∀ w l,
      F ((chartAt Chart3 x).symm y) w (p.enc y l) = H y w l)
    (h : ∀ (z : ↥(energySpace μ P)) (k : Heights d), ∃ R : M → ℝ,
      Integrable R μ ∧ (∫ r, R r ∂μ) = 0 ∧
      (∀ᵐ r ∂μ, d.values z r = heightObservation d.values k r →
        z.val r = (heightScalar d.values k).val r → R r = F r (d.values z r) (z.val r))) :
    ChartEquation (chartAt Chart3 x).target (g.σ x) H := by
  intro φ hφ hc hs
  let e := chartAt Chart3 x
  obtain ⟨z,k,B,b,hz,hd,hk,ha,ho,hb⟩ := p.realize d φ hφ hc hs
  obtain ⟨R,hi,he,hR⟩ := h z k
  have hg : R =ᵐ[μ] fun r => F r (b r) (B r) := by
    filter_upwards [hz,hd,hk,ha,hR] with r ht hw hh hl hq
    exact (hq (hw.trans hl.symm) (ht.trans hh.symm)).trans (congrArg₂ (F r) hw ht)
  have hsource (r : M) (hr : r ∉ e.source) : F r (b r) (B r) = 0 := by
    rw [(ho r hr).1,(ho r hr).2,h₀]
  obtain ⟨hu,hv⟩ := g.transportZero x (hi.congr hg) hsource
  have ht : (fun y => g.σ x y * F (e.symm y) (b (e.symm y)) (B (e.symm y))) =ᵐ[volume.restrict e.target]
      (fun y => g.σ x y * H y (φ y) (fderiv ℝ φ y)) := by
    filter_upwards [ae_restrict_mem e.open_target.measurableSet,hH] with y hy heq
    rw [(hb y hy).1,(hb y hy).2,heq]
  exact ⟨hu.congr_fun_ae ht,(integral_congr_ae ht.symm).trans
    (hv.trans ((integral_congr_ae hg.symm).trans he))⟩

end ChartFrame

namespace FilledFields

variable {c : Compression} {u : EndCutoffs μ P} (b : FilledFields u) (f : SlopeCap c V)

/-- Scalar equation at a point with unknowns Y, dY and dh in a frame. -/
def scalarAt (r : M) (Y : ℝ) (dY dh : V) (w : ℝ) (l : V) : ℝ :=
  inner ℝ (f.diffusion (Y,dh) dY + Y • b.drift f r (Y,dh)) l +
    (b.reaction f r (Y,dh)*Y - b.load f r (Y,dh)) * w

/-- Height flux and source written separately in frame coordinates. -/
def heightAt (r : M) (Y h : ℝ) (dY dh : V) (w : ℝ) (l : V) : ℝ :=
  inner ℝ (c.profile.flux Y dh) l + (h - b.trace f r (Y,dh) + f.row (Y,dh) dY) * w

theorem scalarAt_eq (z y : ↥(energySpace μ P)) (h : Heights d) (r : M) :
    b.firstEq f d z h y r = b.scalarAt f r (1 + d.values z r)
      (z.val r) ((heightScalar d.values h).val r) (d.values y r) (y.val r) := rfl

theorem heightAt_eq (z : ↥(energySpace μ P)) (h k : Heights d) (r : M) :
    b.secondEq f d z h k r = b.heightAt f r (1 + d.values z r)
      (heightObservation d.values h r) (z.val r) ((heightScalar d.values h).val r)
      (heightObservation d.values k r) ((heightScalar d.values k).val r) := by
  simp only [secondEq,heightAt,WithLp.prod_inner_apply,Real.inner_apply]
  change heightObservation d.values h r * heightObservation d.values k r +
      inner ℝ (c.profile.flux (1+d.values z r) ((heightScalar d.values h).val r))
        ((heightScalar d.values k).val r) -
        (b.trace f r (1+d.values z r,(heightScalar d.values h).val r) -
          f.row (1+d.values z r,(heightScalar d.values h).val r) (z.val r)) *
          heightObservation d.values k r = _
  ring

/-- Simultaneous variational PDEs expressed solely in a chart, with
the two genuine scalar functions and their coordinate covectors.
There is no choice of a measurable representative of a manifold test
in these conclusions. -/
structure ChartSystem (b : FilledFields u) (f : SlopeCap c V) (p : ChartFrame P x)
    (σ : Chart3 → ℝ) (Y h : Chart3 → ℝ) (dY dh : Chart3 → Chart3 →L[ℝ] ℝ) : Prop where
  scalarWeak : InChart (chartAt Chart3 x).target Y (fun y v => dY y v)
  heightWeak : InChart (chartAt Chart3 x).target h (fun y v => dh y v)
  scalar : ChartEquation (chartAt Chart3 x).target σ (fun y w l =>
    b.scalarAt f ((chartAt Chart3 x).symm y) (Y y) (p.enc y (dY y))
      (p.enc y (dh y)) w (p.enc y l))
  height : ChartEquation (chartAt Chart3 x).target σ (fun y w l =>
    b.heightAt f ((chartAt Chart3 x).symm y) (Y y) (h y) (p.enc y (dY y))
      (p.enc y (dh y)) w (p.enc y l))

variable [T2Space M] [BorelSpace M] [IsManifold I₃ 1 M]

set_option maxHeartbeats 1600000 in
theorem chartSystem [IsFiniteMeasureOnCompacts μ] (g : VolumeAtlas μ P) (p : ChartFrame P x)
    (z : ↥(energySpace μ P)) (h : Heights d)
    (hz : ∀ y, Integrable (b.firstEq f d z h y) μ ∧
      (∫ t, b.firstEq f d z h y t ∂μ) = 0)
    (hh : ∀ k, Integrable (b.secondEq f d z h k) μ ∧
      (∫ t, b.secondEq f d z h k t ∂μ) = 0) :
    b.ChartSystem f p (g.σ x)
      (fun y => 1 + d.values z ((chartAt Chart3 x).symm y))
      (fun y => heightObservation d.values h ((chartAt Chart3 x).symm y))
      (p.form z) (p.form (heightScalar d.values h)) := by
  let e := chartAt Chart3 x
  let D := heightScalar d.values h
  have he := chartTransportAe μ e _ (g.volume x) (g.meas x) (g.positiveDensity x)
    (heightAgreement d.values h).symm
  have hy := p.encode_form d g z
  have hd := p.encode_form d g D
  refine ⟨(p.inChart d g z).addOne e.open_target, (p.inChart d g D).eqValue he, ?_, ?_⟩
  · apply p.testEquation d g (fun r => b.scalarAt f r (1+d.values z r) (z.val r) (D.val r))
    · intro r
      simp [scalarAt]
    · filter_upwards [hy,hd] with y h₁ h₂
      intro w l
      rw [h₁,h₂]
    · intro y k
      exact ⟨_,(hz y).1,(hz y).2,Eventually.of_forall (fun _ _ _ => rfl)⟩
  · apply p.testEquation d g (fun r => b.heightAt f r (1+d.values z r)
        (heightObservation d.values h r) (z.val r) (D.val r))
    · intro r
      simp [heightAt]
    · filter_upwards [hy,hd] with y h₁ h₂
      intro w l
      rw [h₁,h₂]
    · intro y k
      refine ⟨_, (hh k).1, (hh k).2, Eventually.of_forall ?_⟩
      intro r ht hs
      rw [ht,hs]
      exact heightAt_eq d b f z h k r

set_option maxHeartbeats 1500000 in
/-- One global pair solves both equations on every coordinate chart.
All coordinate identifications follow by testing the original energy
completion and passing its derivatives to the limit. -/
theorem boundedChartPair [CompleteSpace V] [PreconnectedSpace M]
    (a : LocalGeometry μ P) (r : EuclideanEnd μ P) (p : ∀ x, ChartFrame P x)
    (L : ℝ) (hL : 0 ≤ L) (hf : ∀ t, b.forcing t ∈ Icc 0 L) (hζ : ∀ t, 0 ≤ b.ζ t) :
    let d := a.bound r
    ∃ (z : ↥(energySpace μ P)) (h : Heights d),
      (∀ᵐ t ∂μ, 1 + d.values z t ∈ Icc (0 : ℝ)
        (supBound d.C ((d.C * ‖z‖)^6) (b.supConstant c L))) ∧
      (∀ x : M, b.ChartSystem f (p x) (a.σ x)
        (fun y => 1 + d.values z ((chartAt Chart3 x).symm y))
        (fun y => heightObservation d.values h ((chartAt Chart3 x).symm y))
        ((p x).form z) ((p x).form (heightScalar d.values h))) := by
  intro d
  let _ := a.finite
  obtain ⟨z,h,hb,hz,hh⟩ := b.boundedCappedPair f a r L hL hf hζ
  exact ⟨z,h,hb,fun x => chartSystem d b f (a.atlas r) (p x) z h hz hh⟩

end FilledFields
namespace ChartFrame
variable [IsManifold I₃ 1 M] (g : VolumeAtlas μ P) (p : ChartFrame P x)

omit [MeasurableSpace M] in
set_option backward.isDefEq.respectTransparency false in
theorem coordinateIdentity (x : M) (y : Chart3) (hy : y ∈ (chartAt Chart3 x).target)
    (l : Chart3 →L[ℝ] ℝ) :
    let e := chartAt Chart3 x
    (l.comp (mfderiv I₃ I₃ e (e.symm y))).comp (mfderiv I₃ I₃ e.symm y) = l := by
  intro e
  have ha : ContMDiffAt I₃ I₃ 1 e.symm y :=
    contMDiffOn_chart_symm.contMDiffAt (e.open_target.mem_nhds hy)
  have hb : ContMDiffAt I₃ I₃ 1 e (e.symm y) :=
    contMDiffOn_chart.contMDiffAt (e.open_source.mem_nhds (e.map_target hy))
  have hc := ((hb.mdifferentiableAt one_ne_zero).hasMFDerivAt.comp y
    (ha.mdifferentiableAt one_ne_zero).hasMFDerivAt).hasFDerivAt
  have hd : id =ᶠ[𝓝 y] e ∘ e.symm := (e.eventually_right_inverse hy).mono fun _ h => h.symm
  have he := (hc.congr_of_eventuallyEq hd).fderiv
  rw [fderiv_id] at he
  ext v
  exact congrArg l (congrArg (fun h : Chart3 →L[ℝ] Chart3 => h v) he.symm)

set_option backward.isDefEq.respectTransparency false in
theorem energyComparison (K : Set Chart3) (hk : IsCompact K) (hs : K ⊆ (chartAt Chart3 x).target) :
    ∃ C : ℝ, 0 < C ∧ ∀ y ∈ K, ∀ l : Chart3 →L[ℝ] ℝ,
      ‖l‖^2 ≤ C * (g.σ x y * ‖p.enc y l‖^2) := by
  obtain ⟨B,hB⟩ := hk.exists_bound_of_continuousOn ((g.factorCont x).mono hs)
  refine ⟨max 1 B,zero_lt_one.trans_le (le_max_left _ _),?_⟩
  intro y hy l
  let e := chartAt Chart3 x
  have h := g.metric x y (hs hy) (l.comp (mfderiv I₃ I₃ e (e.symm y)))
  rw [coordinateIdentity x y (hs hy) l, p.encode y (hs hy)] at h
  exact h.trans (mul_le_mul_of_nonneg_right
    (((le_abs_self _).trans (hB y hy)).trans (le_max_right _ _))
    (mul_nonneg (g.sign x y) (sq_nonneg _)))

theorem coordinateCoercivity {c : Compression} (f : SlopeCap c V)
    (K : Set Chart3) (hk : IsCompact K) (hs : K ⊆ (chartAt Chart3 x).target) :
    ∃ m₁ m₂ : ℝ, 0 < m₁ ∧ 0 < m₂ ∧ ∀ y ∈ K, ∀ (Y : ℝ) (v : V) (l m : Chart3 →L[ℝ] ℝ),
      m₁ * ‖l‖^2 ≤ g.σ x y * inner ℝ (f.diffusion (Y,v) (p.enc y l)) (p.enc y l) ∧
      m₂ * ‖l-m‖^2 ≤ g.σ x y * inner ℝ
        (c.profile.flux Y (p.enc y l) - c.profile.flux Y (p.enc y m)) (p.enc y (l-m)) := by
  obtain ⟨C,hC,h⟩ := p.energyComparison g K hk hs
  have h₁ := mul_pos (mul_pos (show 0 < (2:ℝ) by norm_num) c.hδ) c.gap_pos
  have h₂ := c.profile.positive
  refine ⟨_,_,div_pos h₁ hC,div_pos h₂ hC,?_⟩
  intro y hy Y v l m
  have aux (b : ℝ) (hb : 0 < b) (z : Chart3 →L[ℝ] ℝ) (I : ℝ)
      (he : b*‖p.enc y z‖^2 ≤ I) :
      (b/C)*‖z‖^2 ≤ g.σ x y * I := by
    calc
      _ ≤ (b/C) * (C*(g.σ x y * ‖p.enc y z‖^2)) :=
        mul_le_mul_of_nonneg_left (h y hy z) (div_pos hb hC).le
      _ = g.σ x y * (b*‖p.enc y z‖^2) := by rw [← mul_assoc, div_mul_cancel₀ _ hC.ne']; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left he (g.sign x y)
  refine ⟨aux _ h₁ _ _ (f.ellipticity _ _), aux _ h₂ _ _ ?_⟩
  rw [map_sub]
  exact (c.profile.fluxBounds Y _ _).1

end ChartFrame

end
end Penrose.Sobolev

open MeasureTheory

namespace Penrose.Flat

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Translation by a fixed chart vector, acting on L² by composition. -/
noncomputable def shift (s : Chart3) :
    Lp V 2 (volume : Measure Chart3) →L[ℝ] Lp V 2 (volume : Measure Chart3) :=
  (Lp.compMeasurePreservingₗᵢ ℝ (fun x => x + s)
    (measurePreserving_add_right volume s)).toContinuousLinearMap

theorem shift_ae (s : Chart3) (u : Lp V 2 (volume : Measure Chart3)) :
    ∀ᵐ x ∂volume, shift s u x = u (x + s) :=
  Lp.coeFn_compMeasurePreserving u (measurePreserving_add_right volume s)

theorem shift_norm (s : Chart3) (u : Lp V 2 (volume : Measure Chart3)) :
    ‖shift s u‖ = ‖u‖ :=
  Lp.norm_compMeasurePreserving u (measurePreserving_add_right volume s)

private theorem shift_bilinear {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (B : E →L[ℝ] V →L[ℝ] ℝ) (s : Chart3) (a : Lp E 2 (volume : Measure Chart3))
    (b : Lp V 2 (volume : Measure Chart3)) :
    (∫ x, B (a x) ((shift (-s) b - b) x)) = ∫ x, B ((shift s a - a) x) (b x) := by
  have integ (u : Lp E 2 (volume : Measure Chart3)) (v : Lp V 2 (volume : Measure Chart3)) :
      Integrable (fun x => B (u x) (v x)) volume :=
    memLp_one_iff_integrable.mp (B.memLp_of_bilin 1 (Lp.memLp u) (Lp.memLp v))
  have pairing : (∫ x, B (a x) (shift (-s) b x)) = ∫ x, B (shift s a x) (b x) := by
    calc
      _ = ∫ x, B (a x) (b (x + -s)) := by
        apply integral_congr_ae
        filter_upwards [shift_ae (-s) b] with x hx
        rw [hx]
      _ = ∫ x, B (a (x + s)) (b x) := by
        simpa only [add_neg_cancel_right] using
          (integral_add_right_eq_self (fun x => B (a x) (b (x + -s))) s).symm
      _ = _ := by
        apply integral_congr_ae
        filter_upwards [shift_ae s a] with x hx
        rw [hx]
  calc
    _ = ∫ x, B (a x) (shift (-s) b x) - B (a x) (b x) := by
      apply integral_congr_ae
      filter_upwards [Lp.coeFn_sub (shift (-s) b) b] with x hx
      simp only [hx, Pi.sub_apply, map_sub]
    _ = (∫ x, B (a x) (shift (-s) b x)) - ∫ x, B (a x) (b x) :=
      integral_sub (integ a (shift (-s) b)) (integ a b)
    _ = (∫ x, B (shift s a x) (b x)) - ∫ x, B (a x) (b x) := by rw [pairing]
    _ = ∫ x, B (shift s a x) (b x) - B (a x) (b x) :=
      (integral_sub (integ (shift s a) b) (integ a b)).symm
    _ = _ := by
      apply integral_congr_ae
      filter_upwards [Lp.coeFn_sub (shift s a) a] with x hx
      simp only [hx, Pi.sub_apply, map_sub, sub_apply]

theorem shift_pair (s : Chart3) (A : Lp (V →L[ℝ] ℝ) 2 (volume : Measure Chart3))
    (G : Lp V 2 (volume : Measure Chart3)) :
    (∫ x, A x ((shift (-s) G - G) x)) = ∫ x, (shift s A - A) x (G x) :=
  shift_bilinear (ContinuousLinearMap.id ℝ _) s A G

theorem shift_scalar (s : Chart3) (a b : Lp ℝ 2 (volume : Measure Chart3)) :
    (∫ x, a x * ((shift (-s) b - b) x)) = ∫ x, (shift s a - a) x * b x :=
  shift_bilinear (ContinuousLinearMap.mul ℝ ℝ) s a b

end Penrose.Flat

open MeasureTheory

namespace Penrose.Flat

variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [NormedAddCommGroup W] [NormedSpace ℝ W]

/-- Integrating a continuous bilinear map against a fixed L² field gives a continuous functional. -/
theorem pairContinuous (M : V →L[ℝ] W →L[ℝ] ℝ)
    (A : Lp V 2 (volume : Measure Chart3)) :
    Continuous (fun u : Lp W 2 (volume : Measure Chart3) => ∫ x, M (A x) (u x)) := by
  simp_rw [← M.lpPairing_eq_integral A]
  exact (M.lpPairing volume 2 2 A).continuous

theorem evalInt (A : Lp (V →L[ℝ] ℝ) 2 (volume : Measure Chart3))
    (u : Lp V 2 (volume : Measure Chart3)) : Integrable (fun x => A x (u x)) volume :=
  memLp_one_iff_integrable.mp
    ((ContinuousLinearMap.id ℝ (V →L[ℝ] ℝ)).memLp_of_bilin 1 (Lp.memLp A) (Lp.memLp u))

theorem scalarCauchy (a b : Lp ℝ 2 (volume : Measure Chart3)) :
    |∫ x, a x * b x| ≤ ‖a‖ * ‖b‖ := by
  simpa only [L2.inner_def, Real.inner_apply] using abs_real_inner_le_norm a b

theorem evalContinuous (A : Lp (V →L[ℝ] ℝ) 2 (volume : Measure Chart3)) :
    Continuous (fun u : Lp V 2 (volume : Measure Chart3) => ∫ x, A x (u x)) :=
  pairContinuous (ContinuousLinearMap.id ℝ (V →L[ℝ] ℝ)) A

theorem scalarContinuous (a : Lp ℝ 2 (volume : Measure Chart3)) :
    Continuous (fun b : Lp ℝ 2 (volume : Measure Chart3) => ∫ x, a x * b x) :=
  pairContinuous (ContinuousLinearMap.mul ℝ ℝ) a

end Penrose.Flat

open MeasureTheory Filter

namespace Penrose.Flat

/-- The two L² classes are represented by a compactly supported C¹ function and its derivative. -/
def smoothPair (w : Lp ℝ 2 (volume : Measure Chart3))
    (G : Lp (Chart3 →L[ℝ] ℝ) 2 (volume : Measure Chart3)) : Prop :=
  ∃ φ : Chart3 → ℝ, ContDiff ℝ 1 φ ∧ HasCompactSupport φ ∧
    (∀ᵐ x ∂volume, w x = φ x) ∧ ∀ᵐ x ∂volume, G x = fderiv ℝ φ x

/-- Translation differences preserve smooth pairs and their L² size is bounded by
the displacement times the L² norm of the derivative. -/
theorem smoothDifference (w : Lp ℝ 2 (volume : Measure Chart3))
    (G : Lp (Chart3 →L[ℝ] ℝ) 2 (volume : Measure Chart3)) (hw : smoothPair w G)
    (s : Chart3) (u : Lp ℝ 2 (volume : Measure Chart3))
    (A : Lp (Chart3 →L[ℝ] ℝ) 2 (volume : Measure Chart3))
    (hu : ∀ᵐ x ∂volume, u x = w (x + s) - w x)
    (ha : ∀ᵐ x ∂volume, A x = G (x + s) - G x) : smoothPair u A ∧ ‖u‖ ≤ ‖s‖ * ‖G‖ := by
  obtain ⟨φ, hφ, hc, hwφ, hGφ⟩ := hw
  have ht := (measurePreserving_add_right (volume : Measure Chart3) s).quasiMeasurePreserving.tendsto_ae
  have hval : ∀ᵐ x ∂volume, u x = φ (x + s) - φ x := by
    filter_upwards [hu, ht.eventually hwφ, hwφ] with x hx h1 h2
    exact hx.trans (congrArg₂ (· - ·) h1 h2)
  have htrans : ContDiff ℝ 1 (fun x => φ (x + s)) :=
    hφ.comp (contDiff_id.add contDiff_const)
  constructor
  · refine ⟨(fun x => φ (x + s)) - φ, htrans.sub hφ,
      (hc.comp_homeomorph (Homeomorph.addRight s)).sub hc, hval, ?_⟩
    filter_upwards [ha, ht.eventually hGφ, hGφ] with x hx h1 h2
    rw [fderiv_sub (htrans.differentiable one_ne_zero x) (hφ.differentiable one_ne_zero x),
      fderiv_comp_add_right]
    exact hx.trans (congrArg₂ (· - ·) h1 h2)
  · have henergy {E : Type} [NormedAddCommGroup E] (d : Lp E 2 (volume : Measure Chart3)) :
        ‖d‖ ^ 2 = ∫ x, ‖d x‖ ^ 2 := by
      rw [Lp.norm_def, MemLp.eLpNorm_eq_integral_rpow_norm (by norm_num) (by norm_num) (Lp.memLp d)]
      simp only [ENNReal.toReal_ofNat, Real.rpow_two, ← one_div, ← Real.sqrt_eq_rpow,
        ENNReal.toReal_ofReal (Real.sqrt_nonneg _)]
      exact Real.sq_sqrt (integral_nonneg (fun x => sq_nonneg _))
    apply (sq_le_sq₀ (norm_nonneg u) (mul_nonneg (norm_nonneg s) (norm_nonneg G))).mp
    rw [mul_pow, henergy u, henergy G]
    calc
      (∫ x, ‖u x‖ ^ 2) = ∫ x, (φ (x + s) - φ x) ^ 2 := by
        apply integral_congr_ae
        filter_upwards [hval] with x hx
        rw [Real.norm_eq_abs, sq_abs, hx]
      _ ≤ _ := (Rellich.translateEnergy φ hφ hc s).trans_eq (by
        congr 1
        apply integral_congr_ae
        filter_upwards [hGφ] with x hx
        rw [hx])

end Penrose.Flat

open MeasureTheory Filter Set Metric
open scoped Topology

namespace Penrose.Flat

theorem testDerivativeLimit (g : Lp ℝ 2 (volume : Measure Chart3)) (v : Chart3)
    (φ : Chart3 → ℝ) (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    Tendsto (fun t : ℝ => ∫ x, g x * ((φ (x + t • v) - φ x) / t)) (𝓝[>] 0)
      (𝓝 (∫ x, g x * (fderiv ℝ φ x v))) := by
  obtain ⟨C, hLip⟩ := ContDiff.lipschitzWith_of_hasCompactSupport hc hφ one_ne_zero
  let K := cthickening ‖v‖ (tsupport φ)
  have hK : IsCompact K := hc.cthickening
  apply tendsto_integral_filter_of_dominated_convergence
    (K.indicator (fun x => ‖g x‖ * (C * ‖v‖)))
  · filter_upwards with t
    apply (Lp.aestronglyMeasurable g).mul
    exact (((hφ.continuous.comp (continuous_id.add continuous_const)).sub
      hφ.continuous).div_const t).aestronglyMeasurable
  · filter_upwards [Ioc_mem_nhdsGT (zero_lt_one : (0 : ℝ) < 1)] with t ht
    apply Eventually.of_forall
    intro x
    by_cases hx : x ∈ K
    · rw [indicator_of_mem hx, norm_mul]
      apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
      rw [norm_div, Real.norm_eq_abs t, abs_of_pos ht.1]
      apply (div_le_iff₀ ht.1).mpr
      calc
        ‖φ (x + t • v) - φ x‖ ≤ C * ‖(x + t • v) - x‖ := hLip.norm_sub_le _ _
        _ = (C * ‖v‖) * t := by simp [norm_smul, abs_of_pos ht.1, mul_right_comm, mul_assoc]
    · have hx₀ : φ x = 0 := by
        apply Function.notMem_support.mp
        exact fun h => hx (self_subset_cthickening _ (subset_tsupport _ h))
      have hx₁ : φ (x + t • v) = 0 := by
        apply Function.notMem_support.mp
        intro h
        apply hx
        apply mem_cthickening_of_dist_le _ _ _ _ (subset_tsupport _ h)
        simpa [dist_eq_norm, norm_smul, abs_of_pos ht.1] using
          (mul_le_of_le_one_left (norm_nonneg v) ht.2)
      simp [hx₀, hx₁, indicator_of_notMem hx]
  · apply IntegrableOn.integrable_indicator _ hK.measurableSet
    exact (integrableOn_Lp_of_measure_ne_top g (by norm_num) hK.measure_lt_top.ne).norm.mul_const _
  · apply Eventually.of_forall
    intro x
    apply tendsto_const_nhds.mul
    have h := ((hφ.differentiable one_ne_zero x).hasFDerivAt.hasLineDerivAt v).tendsto_slope_zero_right
    simpa only [smul_eq_mul, div_eq_inv_mul] using h

end Penrose.Flat

open MeasureTheory Set Filter Topology
open scoped RealInnerProductSpace

namespace Penrose.Flat

private noncomputable abbrev Space := Lp ℝ 2 (volume : Measure Chart3)

private def tests : Submodule ℝ Space where
  carrier := {w | ∃ φ : Chart3 → ℝ, ContDiff ℝ 1 φ ∧ HasCompactSupport φ ∧ ⇑w =ᵐ[volume] φ}
  zero_mem' := ⟨0, contDiff_const, HasCompactSupport.zero, Lp.coeFn_zero ℝ 2 volume⟩
  add_mem' := by
    rintro w u ⟨φ, hf, hc, hw⟩ ⟨ψ, hf', hc', hu⟩
    exact ⟨φ + ψ, hf.add hf', hc.add hc', (Lp.coeFn_add w u).trans (hw.add hu)⟩
  smul_mem' := by
    rintro c w ⟨φ, hf, hc, hw⟩
    refine ⟨c • φ, hf.const_smul c, hc.smul_left (f := fun _ => c), ?_⟩
    filter_upwards [Lp.coeFn_smul c w, hw] with x hx he
    exact hx.trans (congrArg (c • ·) he)

private noncomputable def rep (w : tests) : Chart3 → ℝ := Classical.choose w.property

private theorem rep_spec (w : tests) : ContDiff ℝ 1 (rep w) ∧ HasCompactSupport (rep w) ∧
    ⇑w.val =ᵐ[volume] rep w := Classical.choose_spec w.property

private theorem rep_eq (w : tests) {φ : Chart3 → ℝ} (hf : Continuous φ) (hw : ⇑w.val =ᵐ[volume] φ) :
    rep w = φ := (Continuous.ae_eq_iff_eq volume (rep_spec w).1.continuous hf).mp
      ((rep_spec w).2.2.symm.trans hw)

private theorem integrable_test_deriv (g : Space) (φ : Chart3 → ℝ) (v : Chart3)
    (hf : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ) :
    Integrable (fun x => g x * fderiv ℝ φ x v) volume := by
  have hm : MemLp (fun x => fderiv ℝ φ x v) 2 volume :=
    ((hf.continuous_fderiv one_ne_zero).clm_apply continuous_const).memLp_of_hasCompactSupport
      (hc.fderiv_apply ℝ v)
  exact (Lp.memLp g).integrable_mul hm

private noncomputable def functional (g : Space) (v : Chart3) : tests →ₗ[ℝ] ℝ where
  toFun w := -(∫ x, g x * fderiv ℝ (rep w) x v)
  map_add' w u := by
    have hw := rep_spec w
    have hu := rep_spec u
    have hre : rep (w+u) = rep w + rep u := rep_eq _ (hw.1.continuous.add hu.1.continuous)
      ((Lp.coeFn_add w.val u.val).trans (hw.2.2.add hu.2.2))
    have hsum (x : Chart3) := fderiv_add (hw.1.differentiable one_ne_zero x) (hu.1.differentiable one_ne_zero x)
    simp only [hre, hsum, add_apply, mul_add,
      integral_add (integrable_test_deriv g _ v hw.1 hw.2.1) (integrable_test_deriv g _ v hu.1 hu.2.1), neg_add]
  map_smul' c w := by
    have hw := rep_spec w
    have hre : rep (c • w) = c • rep w := by
      apply rep_eq _ (hw.1.continuous.const_smul c)
      filter_upwards [Lp.coeFn_smul c w.val, hw.2.2] with x hx he
      exact hx.trans (congrArg (c • ·) he)
    simp only [hre, fderiv_const_smul (hw.1.differentiable one_ne_zero _) c, smul_apply,
      smul_eq_mul, RingHom.id_apply]
    simp_rw [mul_left_comm (g _) c, integral_const_mul, mul_neg]

theorem weakL2Derivative (g : Lp ℝ 2 (volume : Measure Chart3)) (v : Chart3) (B : ℝ)
    (hB : 0 ≤ B) (h : ∀ φ : Chart3 → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ →
      ∀ w : Lp ℝ 2 (volume : Measure Chart3), (∀ᵐ x ∂volume, w x = φ x) →
        |∫ x, g x * fderiv ℝ φ x v| ≤ B * ‖w‖) :
    ∃ D : Lp ℝ 2 (volume : Measure Chart3), ‖D‖ ≤ B ∧
      ∀ φ : Chart3 → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ →
        (∫ x, D x * φ x) = -(∫ x, g x * fderiv ℝ φ x v) := by
  have hb (w : tests) : ‖functional g v w‖ ≤ B * ‖w‖ := by
    have hw := rep_spec w
    change ‖functional g v w‖ ≤ B * ‖w.val‖
    simpa only [functional, LinearMap.coe_mk, AddHom.coe_mk, Real.norm_eq_abs, abs_neg]
      using h (rep w) hw.1 hw.2.1 w.val hw.2.2
  obtain ⟨L, hL, hnorm⟩ := exists_extension_norm_eq tests ((functional g v).mkContinuous B hb)
  let D := (InnerProductSpace.toDual ℝ Space).symm L
  refine ⟨D, ?_, ?_⟩
  · exact ((InnerProductSpace.toDual ℝ Space).symm.norm_map L).le.trans
      (hnorm.le.trans ((functional g v).mkContinuous_norm_le hB hb))
  · intro φ hf hc
    have hm : MemLp φ 2 volume := hf.continuous.memLp_of_hasCompactSupport hc
    let w : tests := ⟨hm.toLp φ, φ, hf, hc, hm.coeFn_toLp⟩
    have hw : ⇑w.val =ᵐ[volume] φ := hm.coeFn_toLp
    have hre := rep_eq w hf.continuous hw
    calc
      (∫ x, D x * φ x) = inner ℝ D w.val := by
        rw [L2.inner_def]
        apply integral_congr_ae
        filter_upwards [hw] with x hx
        simp only [Real.inner_apply, hx]
      _ = L w.val := InnerProductSpace.toDual_symm_apply
      _ = functional g v w := hL w
      _ = -(∫ x, g x * fderiv ℝ φ x v) := by
        change -(∫ x, g x * fderiv ℝ (rep w) x v) = _
        rw [hre]

end Penrose.Flat

open MeasureTheory Filter

namespace Penrose.Flat

/-- An essentially measurable field of uniformly bounded linear maps acts on coordinate L². -/
theorem multMap {V W : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [NormedAddCommGroup W] [NormedSpace ℝ W] (M : Chart3 → V →L[ℝ] W)
    (hm : StronglyMeasurable M) (hb : ∃ C : ℝ, ∀ y, ‖M y‖ ≤ C) :
    ∃ L : Lp V 2 (volume : Measure Chart3) →L[ℝ] Lp W 2 (volume : Measure Chart3),
      ∀ u, ∀ᵐ y ∂volume, L u y = M y (u y) := by
  obtain ⟨C, hC⟩ := hb
  have hC₀ := (norm_nonneg (M 0)).trans (hC 0)
  have hcont : Continuous (fun p : (V →L[ℝ] W) × V => p.1 p.2) :=
    continuous_fst.clm_apply continuous_snd
  obtain ⟨L, hL, _, _⟩ := Sobolev.exists_continuous_Lp_multiplier (μ := volume)
    (fun (_ : Unit) y => M y) hC₀
    (fun _ u => hcont.comp_aestronglyMeasurable
      (hm.aestronglyMeasurable.prodMk (Lp.aestronglyMeasurable u)))
    (fun _ => Eventually.of_forall hC)
    (fun _ => ⟨id, strictMono_id, Eventually.of_forall fun _ _ => tendsto_const_nhds⟩)
  exact ⟨L (), hL ()⟩

/-- Multiplication by a compactly supported C¹ cutoff and by its differential on flat L². -/
theorem productValue (χ : Chart3 → ℝ) (hχ : ContDiff ℝ 1 χ) (hc : HasCompactSupport χ) :
    ∃ A : Lp ℝ 2 (volume : Measure Chart3) →L[ℝ] Lp ℝ 2 (volume : Measure Chart3),
    ∃ B : Lp ℝ 2 (volume : Measure Chart3) →L[ℝ]
      Lp (Chart3 →L[ℝ] ℝ) 2 (volume : Measure Chart3),
      ∀ u, ∀ᵐ y ∂volume, A u y = χ y * u y ∧ B u y = u y • fderiv ℝ χ y := by
  have hdχ := hχ.continuous_fderiv (by norm_num)
  let C := fun y => χ y • ContinuousLinearMap.id ℝ ℝ
  let D := fun y => ContinuousLinearMap.toSpanSingleton ℝ (fderiv ℝ χ y)
  have hC : Continuous C := hχ.continuous.smul continuous_const
  have hD : Continuous D :=
    ((ContinuousLinearMap.smulRightL ℝ ℝ (Chart3 →L[ℝ] ℝ))
      (ContinuousLinearMap.id ℝ ℝ)).continuous.comp hdχ
  obtain ⟨K, hK⟩ := hc.exists_bound_of_continuous hχ.continuous
  obtain ⟨H, hH⟩ := (hc.fderiv ℝ).exists_bound_of_continuous hdχ
  obtain ⟨A, hA⟩ := multMap C hC.stronglyMeasurable ⟨K, fun y => by
    simpa [C, norm_smul] using hK y⟩
  obtain ⟨B, hB⟩ := multMap D hD.stronglyMeasurable ⟨H, fun y => by
    simpa [D, ContinuousLinearMap.norm_toSpanSingleton] using hH y⟩
  exact ⟨A, B, fun u => (hA u).and (hB u)⟩

end Penrose.Flat

open MeasureTheory Set Filter

namespace Penrose.Flat

local instance : Fact ((1 : ENNReal) ≤ 6) := ⟨by norm_num⟩

theorem compactValue {M : Type} [MeasurableSpace M] (μ : Measure M) (K : Set M)
    (hk : MeasurableSet K) (hf : μ K < ⊤) :
    ∃ J : Lp ℝ 6 μ →L[ℝ] Lp ℝ 2 μ, ∀ u, ∀ᵐ x ∂μ,
      J u x = K.indicator (fun x => u x) x := by
  let w := K.indicator (fun _ => (1 : ℝ))
  have hw : Measurable w := measurable_const.indicator hk
  have hn (x : M) : 0 ≤ w x := indicator_nonneg (by simp) x
  have hint : Integrable w μ := memLp_one_iff_integrable.mp
    (memLp_indicator_const 1 hk (1 : ℝ) (Or.inr hf.ne))
  have hi : Integrable (fun x => w x ^ (3 / 2 : ℝ)) μ := by
    apply hint.congr (.of_forall fun x => ?_)
    by_cases hx : x ∈ K <;> simp [w, hx, Real.zero_rpow (by norm_num : (3 / 2 : ℝ) ≠ 0)]
  obtain ⟨J, hJ, _⟩ := Sobolev.weightedEmbedding μ w hw hn hi
  refine ⟨J, fun u => ?_⟩
  filter_upwards [hJ u] with x hx
  by_cases h : x ∈ K <;> simpa [w, h] using hx

theorem chartCutoffC1 (U : Set Chart3) (ho : IsOpen U) (χ f : Chart3 → ℝ)
    (hχ : ContDiff ℝ 1 χ) (hc : HasCompactSupport χ) (hs : tsupport χ ⊆ U)
    (hf : ContDiffOn ℝ 1 f U) :
    ContDiff ℝ 1 (χ * f) ∧ HasCompactSupport (χ * f) ∧
      ∀ y, fderiv ℝ (χ * f) y = χ y • fderiv ℝ f y + f y • fderiv ℝ χ y := by
  have outside (y : Chart3) (hy : y ∉ U) : y ∉ tsupport (χ * f) :=
    fun h => hy (hs (tsupport_mul_subset_left h))
  refine ⟨contDiff_iff_contDiffAt.mpr ?_, hc.mul_right, ?_⟩
  · intro y
    by_cases hy : y ∈ U
    · exact hχ.contDiffAt.mul (hf.contDiffAt (ho.mem_nhds hy))
    · exact contDiffAt_const.congr_of_eventuallyEq (notMem_tsupport_iff_eventuallyEq.mp (outside y hy))
  · intro y
    by_cases hy : y ∈ U
    · exact fderiv_mul (hχ.differentiable one_ne_zero y)
        ((hf.contDiffAt (ho.mem_nhds hy)).differentiableAt one_ne_zero)
    · have hχ₀ : y ∉ tsupport χ := fun h => hy (hs h)
      simp [fderiv_of_notMem_tsupport ℝ (outside y hy), fderiv_of_notMem_tsupport ℝ hχ₀,
        image_eq_zero_of_notMem_tsupport hχ₀]

end Penrose.Flat

open MeasureTheory Set Filter Topology
open scoped ENNReal NNReal

namespace Penrose.Flat
open Penrose.Sobolev

private theorem normSqIntegral {X V : Type} [MeasurableSpace X] [NormedAddCommGroup V]
    {μ : Measure X} (u : Lp V 2 μ) : ‖u‖^2 = ∫ x, ‖u x‖^2 ∂μ := by
  rw [Lp.norm_def, MemLp.eLpNorm_eq_integral_rpow_norm (by norm_num) (by norm_num) (Lp.memLp u)]
  norm_num only [ENNReal.toReal_ofNat, Real.rpow_two]
  rw [← Real.sqrt_eq_rpow,
    ENNReal.toReal_ofReal (Real.sqrt_nonneg _), Real.sq_sqrt (integral_nonneg (fun _ => sq_nonneg _))]

theorem chartRestriction (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V]
    {M : Type} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]
    (μ : Measure M) (e : OpenPartialHomeomorph M Chart3) (σ : Chart3 → ℝ)
    (hvol : μ.restrict e.source = Measure.map e.symm
      ((volume.restrict e.target).withDensity (fun y => ENNReal.ofReal (σ y))))
    (hm : Measurable σ) (hn : ∀ y, 0 ≤ σ y) (hp : ∀ y ∈ e.target, 0 < σ y)
    (hc : ContinuousOn σ e.target) (K : Set Chart3) (hk : IsCompact K) (hs : K ⊆ e.target) :
    ∃ J : Lp V 2 μ →L[ℝ] Lp V 2 (volume : Measure Chart3), ∀ u, ∀ᵐ y ∂volume,
      J u y = K.indicator (fun y => u (e.symm y)) y := by
  classical
  have hlocal (u : Lp V 2 μ) := chartLocalLp μ e σ hvol hp hc u K hk hs
  let cut (u : Lp V 2 μ) := K.indicator (fun y => u (e.symm y))
  have hcut (u : Lp V 2 μ) : MemLp (cut u) 2 volume :=
    (memLp_indicator_iff_restrict hk.measurableSet).mpr (hlocal u)
  let J (u : Lp V 2 μ) := (hcut u).toLp (cut u)
  have hJ (u : Lp V 2 μ) : ⇑(J u) =ᵐ[volume] cut u := (hcut u).coeFn_toLp
  have transfer {P : M → Prop} (h : ∀ᵐ x ∂μ, P x) : ∀ᵐ y ∂volume, y ∈ K → P (e.symm y) := by
    have he := (ae_restrict_iff' e.open_target.measurableSet).mp (chartTransportAe μ e σ hvol hm hp h)
    exact he.mono fun _ hy hK => hy (hs hK)
  let L : Lp V 2 μ →ₗ[ℝ] Lp V 2 (volume : Measure Chart3) := {
    toFun := J
    map_add' u w := by
      apply Lp.ext
      filter_upwards [hJ (u+w), hJ u, hJ w, Lp.coeFn_add (J u) (J w),
        transfer (Lp.coeFn_add u w)] with y hsum hu hw hout hin
      rw [hsum, hout, Pi.add_apply, hu, hw]
      by_cases hy : y ∈ K
      · simpa [cut, hy] using hin hy
      · simp [cut, hy]
    map_smul' c u := by
      apply Lp.ext
      filter_upwards [hJ (c • u), hJ u, Lp.coeFn_smul c (J u), transfer (Lp.coeFn_smul c u)]
        with y hsmul hu hout hin
      rw [hsmul, RingHom.id_apply, hout, Pi.smul_apply, hu]
      by_cases hy : y ∈ K
      · simpa [cut, hy] using hin hy
      · simp [cut, hy] }
  obtain ⟨D, hD, hlow⟩ : ∃ D : ℝ, 0 ≤ D ∧ ∀ y ∈ K, 1 ≤ D * σ y := by
    rcases K.eq_empty_or_nonempty with rfl | hne
    · exact ⟨1, zero_le_one, by simp⟩
    · obtain ⟨z, hz, hmin⟩ := hk.exists_isMinOn hne (hc.mono hs)
      have hpos := hp z (hs hz)
      refine ⟨(σ z)⁻¹, inv_nonneg.mpr hpos.le, fun y hy => ?_⟩
      rw [← div_eq_inv_mul, le_div_iff₀ hpos, one_mul]
      exact isMinOn_iff.mp hmin y hy
  have bound (u : Lp V 2 μ) : ‖L u‖ ≤ Real.sqrt D * ‖u‖ := by
    have hi : Integrable (fun p => ‖u p‖^2) μ := (Lp.memLp u).integrable_norm_pow (p := 2) (by norm_num)
    have hiK : IntegrableOn (fun y => ‖u (e.symm y)‖^2) K volume :=
      (hlocal u).integrable_norm_pow (p := 2) (by norm_num)
    have hlo := massLower μ e σ hvol hm hn (fun p => ‖u p‖^2) hi K hk.measurableSet hs hlow
      (fun _ => sq_nonneg _) hiK
    have hiu := setIntegral_le_integral (s := e.source ∩ e ⁻¹' K) hi (ae_of_all _ fun _ => sq_nonneg _)
    have hl : ‖L u‖^2 = ∫ y in K, ‖u (e.symm y)‖^2 := by
      rw [normSqIntegral, ← integral_indicator hk.measurableSet]
      apply integral_congr_ae
      filter_upwards [hJ u] with y hy
      change ‖(J u) y‖^2 = _
      rw [hy]
      by_cases hyK : y ∈ K <;> simp [cut, hyK]
    have hsq : ‖L u‖^2 ≤ (Real.sqrt D * ‖u‖)^2 := by
      rw [hl, mul_pow, Real.sq_sqrt hD, normSqIntegral]
      exact hlo.trans (mul_le_mul_of_nonneg_left hiu hD)
    exact le_of_sq_le_sq hsq (by positivity)
  exact ⟨L.mkContinuous (Real.sqrt D) bound, hJ⟩

end Penrose.Flat

namespace Penrose.Flat

/-- Coercivity of a principal flux increment persists after perturbing its
vector and covector arguments, up to quadratic errors in the perturbations. -/
theorem fluxIncrement {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (m L : ℝ) (hm : 0 < m) (hL : 0 ≤ L) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (A B : V →L[ℝ] ℝ) (p q : V),
      m * ‖p‖ ^ 2 ≤ A p → ‖A‖ ≤ L * ‖p‖ →
      m / 4 * ‖p + q‖ ^ 2 ≤ (A + B) (p + q) + C * (‖q‖ ^ 2 + ‖B‖ ^ 2) := by
  let C := m / 2 + L ^ 2 / m + 1 / m + 1
  have hC : 0 ≤ C := by dsimp [C]; positivity
  refine ⟨C, hC, ?_⟩
  intro A B p q hcoer hA
  have lower (T : V →L[ℝ] ℝ) (v : V) : -(‖T‖ * ‖v‖) ≤ T v := by
    have h := T.le_opNorm v
    rw [Real.norm_eq_abs] at h
    exact (abs_le.mp h).1
  have hAq : -(L * ‖p‖ * ‖q‖) ≤ A q :=
    (neg_le_neg (mul_le_mul_of_nonneg_right hA (norm_nonneg _))).trans (lower A q)
  have young (a b : ℝ) : a * b ≤ m / 4 * a ^ 2 + b ^ 2 / m := by
    apply le_of_mul_le_mul_left (a := m) _ hm
    field_simp
    nlinarith only [sq_nonneg (m * a - 2 * b)]
  have htri : ‖p + q‖ ^ 2 ≤ 2 * ‖p‖ ^ 2 + 2 * ‖q‖ ^ 2 := by
    have h := (sq_le_sq₀ (norm_nonneg _) (add_nonneg (norm_nonneg _) (norm_nonneg _))).mpr
      (norm_add_le p q)
    nlinarith only [h, sq_nonneg (‖p‖ - ‖q‖)]
  have hpos : 0 ≤ L ^ 2 / m := div_nonneg (pow_nonneg hL _) hm.le
  have hinv : 0 ≤ 1 / m := by positivity
  have hq : m / 2 + L ^ 2 / m + 1 / 2 ≤ C := by dsimp [C]; linarith
  have hB : 1 / m + 1 / 2 ≤ C := by dsimp [C]; linarith
  have hy := young ‖p‖ (L * ‖q‖)
  have hz := young ‖p‖ ‖B‖
  simp only [add_apply, map_add]
  linear_combination (norm := ring_nf)
    (mul_le_mul_of_nonneg_left htri (show 0 ≤ m / 4 by positivity)) +
    hcoer + hAq + lower B p + lower B q + hy + hz +
    (sq_nonneg (‖B‖ - ‖q‖)) / 2 +
    mul_le_mul_of_nonneg_right hq (sq_nonneg ‖q‖) +
    mul_le_mul_of_nonneg_right hB (sq_nonneg ‖B‖)
  exact le_rfl

end Penrose.Flat

open MeasureTheory

namespace Penrose.Flat

/-- Integrate a coercivity estimate with three real-valued square-integrable defect terms. -/
theorem integrateDefect
    (A : Lp ((Chart3 →L[ℝ] ℝ) →L[ℝ] ℝ) 2 (volume : Measure Chart3))
    (G : Lp (Chart3 →L[ℝ] ℝ) 2 (volume : Measure Chart3))
    (a b c : Lp ℝ 2 (volume : Measure Chart3)) (m C : ℝ) (hc : 0 ≤ C)
    (ht : ∀ᵐ x ∂volume, m * ‖G x‖ ^ 2 ≤ A x (G x) + C * (|a x| + |b x| + |c x|) ^ 2) :
    m * ‖G‖ ^ 2 ≤ (∫ x, A x (G x)) + 3 * C * (‖a‖ ^ 2 + ‖b‖ ^ 2 + ‖c‖ ^ 2) := by
  obtain ⟨hG, eG⟩ := Sobolev.lpEnergy G
  obtain ⟨ha, ea⟩ := Sobolev.lpEnergy a
  obtain ⟨hb, eb⟩ := Sobolev.lpEnergy b
  obtain ⟨hd, ed⟩ := Sobolev.lpEnergy c
  have hab : Integrable (fun x => ‖a x‖ ^ 2 + ‖b x‖ ^ 2) := ha.add hb
  have hsum : Integrable (fun x => ‖a x‖ ^ 2 + ‖b x‖ ^ 2 + ‖c x‖ ^ 2) := hab.add hd
  have heval := evalInt A G
  have hbound : ∀ᵐ x ∂volume, m * ‖G x‖ ^ 2 ≤
      A x (G x) + (3 * C) * (‖a x‖ ^ 2 + ‖b x‖ ^ 2 + ‖c x‖ ^ 2) := by
    filter_upwards [ht] with x hx
    apply hx.trans
    apply add_le_add_right
    rw [mul_comm 3 C, mul_assoc]
    apply mul_le_mul_of_nonneg_left _ hc
    simp only [Real.norm_eq_abs]
    nlinarith [sq_nonneg (|a x| - |b x|), sq_nonneg (|a x| - |c x|), sq_nonneg (|b x| - |c x|)]
  have hi : (∫ x, m * ‖G x‖ ^ 2) ≤
      ∫ x, A x (G x) + (3 * C) * (‖a x‖ ^ 2 + ‖b x‖ ^ 2 + ‖c x‖ ^ 2) :=
    integral_mono_ae (hG.const_mul m) (heval.add (hsum.const_mul (3 * C))) hbound
  rwa [integral_const_mul, integral_add heval (hsum.const_mul (3 * C)), integral_const_mul,
    integral_add hab hd, integral_add ha hb, eG, ea, eb, ed] at hi

end Penrose.Flat

open MeasureTheory Set

namespace Penrose.Flat

/-- Localize the flux, compose its inner-product functional with the chart
coefficient, and incorporate the chart density. -/
theorem fluxPull (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (K : Set Chart3) (hk : IsCompact K) (σ : Chart3 → ℝ) (hs : ContinuousOn σ K)
    (E : Chart3 → (Chart3 →L[ℝ] ℝ) →L[ℝ] V) (hem : StronglyMeasurable E)
    (heb : ∃ C : ℝ, ∀ y ∈ K, ‖E y‖ ≤ C) (A : Lp V 2 (volume : Measure Chart3)) :
    ∃ F : Lp ((Chart3 →L[ℝ] ℝ) →L[ℝ] ℝ) 2 (volume : Measure Chart3),
      ∀ᵐ y ∂volume, ∀ l : Chart3 →L[ℝ] ℝ,
        F y l = K.indicator (fun r => σ r * inner ℝ (A r) (E r l)) y := by
  classical
  let g : Chart3 → ℝ := K.piecewise σ (fun _ => 0)
  have hgm : Measurable g :=
    hs.measurable_piecewise continuousOn_const hk.isClosed.measurableSet
  let G (y : Chart3) := ((innerSL ℝ (A y)).comp (E y))
  have hG : AEStronglyMeasurable G volume :=
    (ContinuousLinearMap.compL ℝ (Chart3 →L[ℝ] ℝ) V ℝ).continuous₂.comp_aestronglyMeasurable₂
      ((innerSL ℝ).continuous.comp_aestronglyMeasurable (Lp.aestronglyMeasurable A))
      hem.aestronglyMeasurable
  let T := g • G
  have hT : AEStronglyMeasurable T volume := hgm.stronglyMeasurable.aestronglyMeasurable.smul hG
  obtain ⟨c, hc⟩ := hk.exists_bound_of_continuousOn hs
  obtain ⟨d, hd⟩ := heb
  have hmem : MemLp T 2 volume := by
    apply (Lp.memLp A).of_le_mul (f := T) (c := |c| * |d|) hT
    apply Filter.Eventually.of_forall
    intro y
    by_cases hy : y ∈ K
    · have hcomp : ‖G y‖ ≤ ‖A y‖ * |d| := by
        calc
          _ ≤ ‖innerSL ℝ (A y)‖ * ‖E y‖ := ContinuousLinearMap.opNorm_comp_le _ _
          _ ≤ ‖A y‖ * |d| := by
            rw [innerSL_apply_norm]
            exact mul_le_mul_of_nonneg_left ((hd y hy).trans (le_abs_self _)) (norm_nonneg _)
      change ‖g y • G y‖ ≤ _
      rw [show g y = σ y by simp [g, hy]]
      calc
        _ ≤ ‖σ y‖ * ‖G y‖ := ContinuousLinearMap.opNorm_smul_le _ _
        _ ≤ |c| * (‖A y‖ * |d|) := mul_le_mul ((hc y hy).trans (le_abs_self _))
          hcomp (G y).opNorm_nonneg (abs_nonneg _)
        _ = _ := by ring
    · change ‖g y • G y‖ ≤ _
      rw [show g y = 0 by simp [g, hy], zero_smul, ContinuousLinearMap.opNorm_zero]
      positivity
  refine ⟨hmem.toLp T, ?_⟩
  filter_upwards [MemLp.coeFn_toLp (f := T) hmem] with y hy
  intro l
  rw [hy]
  change (g y • G y) l = _
  by_cases h : y ∈ K <;> simp [g, G, h, innerSL_apply_apply]

end Penrose.Flat

open MeasureTheory

namespace Penrose.Sobolev.FilledFields

theorem heightData {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {M : Type} [TopologicalSpace M] [ChartedSpace Chart3 M] [MeasurableSpace M]
    {μ : Measure M} {P : CovectorFrame M V} {c : Compression} {u : EndCutoffs μ P}
    (g : FilledFields u) (f : SlopeCap c V) (d : CoreBound μ P)
    (z : ↥(energySpace μ P)) (h : Heights d) :
    ∃ (A : Lp V 2 μ) (b : Lp ℝ 2 μ), ∀ᵐ t ∂μ,
      A t = c.profile.flux (1 + d.values z t) ((heightScalar d.values h).val t) ∧
      b t = heightObservation d.values h t - g.trace f t (argument d z h t) +
        f.row (argument d z h t) (z.val t) := by
  let v := (heightScalar d.values h).val
  let F := fun t => c.profile.flux (1 + d.values z t) (v t)
  have hj : Continuous (fun q : ℝ × V => (q.1, jetPair 0 q.2)) :=
    continuous_fst.prodMk ((WithLp.prod_continuous_toLp 2 ℝ V).comp
      (continuous_const.prodMk continuous_snd))
  have hflux : Continuous (Function.uncurry (c.profile.flux (V := V))) :=
    (WithLp.continuous_snd 2 ℝ V).comp (c.profile.continuous_jet.comp hj)
  have harg : AEStronglyMeasurable (fun t : M => (1 + d.values z t, v t)) μ :=
    ((Lp.aestronglyMeasurable (d.values z)).const_add 1).prodMk (Lp.aestronglyMeasurable v)
  have hmeas : AEStronglyMeasurable F μ := hflux.comp_aestronglyMeasurable
    (f := fun t : M => (1 + d.values z t, v t)) harg
  have hLp : MemLp F 2 μ := by
    apply ((Lp.memLp v).norm.const_mul c.profile.L).mono' hmeas
    apply Filter.Eventually.of_forall
    intro t
    apply le_of_sq_le_sq _ (mul_nonneg (zero_le_one.trans c.profile.upperOne) (norm_nonneg _))
    have hb := (c.profile.fluxBounds (1 + d.values z t) (v t) 0).2
    have hzero : c.profile.flux (1 + d.values z t) (0 : V) = 0 := by
      simp [RadialProfile.flux]
    simpa [F, hzero, mul_pow] using hb
  obtain ⟨hT, hR⟩ := g.graphLocal f d
  obtain ⟨s, _, _, hs, _⟩ := (g.graph f d).source ((g.graph f d).stableOfLocal hT hR)
  let q := heightObservation d.values h
  let b := q - s ((0, h), z)
  refine ⟨hLp.toLp F, b, ?_⟩
  filter_upwards [hLp.coeFn_toLp, Lp.coeFn_sub q (s ((0, h), z)), hs (0, h) z] with t hA hb hs'
  refine ⟨hA, ?_⟩
  change b t = q t - (s ((0, h), z)) t at hb
  change (s ((0, h), z)) t = g.trace f t (argument d z h t) -
    f.row (argument d z h t) (z.val t) at hs'
  rw [hb, hs']
  ring

end Penrose.Sobolev.FilledFields

open MeasureTheory Set Function Filter Topology

namespace Penrose.Flat

theorem localEquation (U : Set Chart3) (hU : IsOpen U) (ψ : Chart3 → ℝ)
    (hψ : ContDiff ℝ 1 ψ) (hcψ : HasCompactSupport ψ) (hs : tsupport ψ ⊆ U)
    (σ : Chart3 → ℝ) (B : Chart3 → (Chart3 →L[ℝ] ℝ) →L[ℝ] ℝ) (b : Chart3 → ℝ)
    (he : Penrose.Sobolev.ChartEquation U σ (fun y w l => B y l + b y * w))
    (F : Lp ((Chart3 →L[ℝ] ℝ) →L[ℝ] ℝ) 2 (volume : Measure Chart3))
    (R : Lp ℝ 2 (volume : Measure Chart3))
    (hf : ∀ᵐ y ∂volume, (∀ l, F y l = σ y * ψ y * B y l) ∧
      R y = σ y * (B y (fderiv ℝ ψ y) + b y * ψ y))
    (φ : Chart3 → ℝ) (hφ : ContDiff ℝ 1 φ) (hcφ : HasCompactSupport φ) :
    (∫ y, F y (fderiv ℝ φ y)) + (∫ y, R y * φ y) = 0 := by
  have hm : MemLp (fderiv ℝ φ) 2 volume :=
    (hφ.continuous_fderiv one_ne_zero).memLp_of_hasCompactSupport (hcφ.fderiv ℝ)
  have hi : Integrable (fun y => F y (fderiv ℝ φ y)) volume := by
    have hdom := (Lp.memLp F).norm.integrable_mul hm.norm
    apply hdom.mono' ((continuous_fst.clm_apply continuous_snd).comp_aestronglyMeasurable
      ((Lp.memLp F).aestronglyMeasurable.prodMk hm.aestronglyMeasurable))
    exact ae_of_all _ fun y => (F y).le_opNorm _
  have hi' : Integrable (fun y => R y * φ y) volume :=
    (Lp.memLp R).integrable_mul (show MemLp φ 2 volume from hφ.continuous.memLp_of_hasCompactSupport hcφ)
  have htest := he (ψ * φ) (hψ.mul hφ) hcψ.mul_right (tsupport_mul_subset_left.trans hs)
  rw [← integral_add hi hi', ← htest.2, ← integral_indicator hU.measurableSet]
  apply integral_congr_ae
  filter_upwards [hf] with y hy
  rw [hy.1, hy.2]
  by_cases hyU : y ∈ U
  · rw [indicator_of_mem hyU]
    simp only [fderiv_mul (hψ.differentiable one_ne_zero y) (hφ.differentiable one_ne_zero y),
      map_add, map_smul, smul_eq_mul, Pi.mul_apply]
    ring
  · rw [indicator_of_notMem hyU]
    have hys : y ∉ tsupport ψ := fun hy => hyU (hs hy)
    simp [image_eq_zero_of_notMem_tsupport hys, fderiv_of_notMem_tsupport ℝ hys]

end Penrose.Flat

open MeasureTheory Set

namespace Penrose.Flat

private theorem evalBounded {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (A : Lp (V →L[ℝ] ℝ) 2 (volume : Measure Chart3)) {d : Chart3 → V}
    (hd : MemLp d ⊤ volume) : MemLp (fun x => A x (d x)) 2 volume :=
  (ContinuousLinearMap.apply (E := V) ℝ ℝ).memLp_of_bilin 2 hd (Lp.memLp A)

/-- Cutting off the principal field and the scalar load produces two L² fields,
including the derivative of the cutoff in the scalar load. -/
theorem localizedLoad (K : Set Chart3) (hk : IsCompact K) (σ : Chart3 → ℝ)
    (hs : ContinuousOn σ K) (χ : Chart3 → ℝ) (hχ : ContDiff ℝ 1 χ) (hc : HasCompactSupport χ)
    (A : Lp ((Chart3 →L[ℝ] ℝ) →L[ℝ] ℝ) 2 (volume : Measure Chart3))
    (b : Lp ℝ 2 (volume : Measure Chart3)) :
    ∃ (F : Lp ((Chart3 →L[ℝ] ℝ) →L[ℝ] ℝ) 2 (volume : Measure Chart3))
      (R : Lp ℝ 2 (volume : Measure Chart3)),
      ∀ᵐ y ∂volume, F y = χ y • A y ∧ R y = A y (fderiv ℝ χ y) +
        K.indicator (fun r => σ r * χ r * b r) y := by
  have hcut := hχ.continuous.memLp_top_of_hasCompactSupport hc volume
  let : IsBoundedSMul ℝ ((Chart3 →L[ℝ] ℝ) →L[ℝ] ℝ) :=
    NormedSpace.toIsBoundedSMul (𝕜 := ℝ) (E := (Chart3 →L[ℝ] ℝ) →L[ℝ] ℝ)
  have hF : MemLp (fun y => χ y • A y) 2 volume :=
    hcut.smul (Lp.memLp A)
  have hder : MemLp (fderiv ℝ χ) ⊤ (volume : Measure Chart3) := (hχ.continuous_fderiv one_ne_zero).memLp_top_of_hasCompactSupport (hc.fderiv ℝ) volume
  have hpair : MemLp (fun y => A y (fderiv ℝ χ y)) 2 volume :=
    evalBounded (V := Chart3 →L[ℝ] ℝ) A hder
  let k := K.indicator (fun y => σ y * χ y)
  have hsc := hs.mul hχ.continuous.continuousOn
  obtain ⟨C, hC⟩ := hk.exists_bound_of_continuousOn hsc
  have hkTop : MemLp k ⊤ volume := by
    apply memLp_top_of_bound ((aestronglyMeasurable_indicator_iff hk.measurableSet).mpr
      (hsc.aestronglyMeasurable hk.measurableSet)) (max C 0)
    apply ae_of_all
    intro x
    by_cases hx : x ∈ K
    · simpa only [indicator_of_mem hx] using (hC x hx).trans (le_max_left C 0)
    · simp [hx]
  have hkb : MemLp (fun y => k y * b y) 2 volume := hkTop.mul (Lp.memLp b)
  have hR := hpair.add hkb
  refine ⟨hF.toLp _, hR.toLp _, ?_⟩
  filter_upwards [MemLp.coeFn_toLp (E := (Chart3 →L[ℝ] ℝ) →L[ℝ] ℝ)
    (f := fun y => χ y • A y) (p := 2) hF, hR.coeFn_toLp] with y hFy hRy
  refine ⟨hFy, ?_⟩
  simpa only [Pi.add_apply, k, indicator_mul_left K (fun r => σ r * χ r) (⇑b)] using hRy

end Penrose.Flat

namespace Penrose.Flat

/-- Recover the covector norm from its inner products with the image of the chart directions. -/
theorem energyInner (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (G : (Chart3 →L[ℝ] ℝ) →L[ℝ] V) (R : Chart3 →L[ℝ] V)
    (h : ∀ (l : Chart3 →L[ℝ] ℝ) (v : Chart3), inner ℝ (G l) (R v) = l v) :
    ∀ l : Chart3 →L[ℝ] ℝ, ‖l‖ ≤ ‖R‖ * ‖G l‖ := by
  intro l
  apply l.opNorm_le_bound (mul_nonneg (norm_nonneg _) (norm_nonneg _))
  intro v
  calc
    ‖l v‖ = |inner ℝ (G l) (R v)| := by rw [h, Real.norm_eq_abs]
    _ ≤ ‖G l‖ * ‖R v‖ := abs_real_inner_le_norm _ _
    _ ≤ ‖G l‖ * (‖R‖ * ‖v‖) := mul_le_mul_of_nonneg_left (R.le_opNorm _) (norm_nonneg _)
    _ = ‖R‖ * ‖G l‖ * ‖v‖ := by ring

private theorem compactDerivativeBound {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (f : Chart3 → F) (hf : ContDiff ℝ 1 f) (hc : HasCompactSupport f) :
    ∃ C : ℝ, 0 ≤ C ∧ (∀ x, ‖fderiv ℝ f x‖ ≤ C) ∧
      ∀ x y, ‖f y - f x‖ ≤ C * ‖y - x‖ := by
  have hc' : HasCompactSupport (fderiv ℝ f) := hc.fderiv ℝ
  obtain ⟨C, hC⟩ := hc'.exists_bound_of_continuous (hf.continuous_fderiv (by norm_num))
  refine ⟨C, (norm_nonneg (fderiv ℝ f 0)).trans (hC 0), hC, fun x y => ?_⟩
  exact Convex.norm_image_sub_le_of_norm_fderiv_le (𝕜 := ℝ) (s := Set.univ) (f := f)
    (fun a _ => hf.differentiable (by norm_num) a) (fun a _ => hC a)
    convex_univ (Set.mem_univ x) (Set.mem_univ y)

/-- Compact support bounds the first two derivatives; the same bound is a Lipschitz
constant both for the cutoff and for its differential. -/
theorem cutoffBounds (χ : Chart3 → ℝ) (hχ : ContDiff ℝ 2 χ) (hc : HasCompactSupport χ) :
    ∃ L : ℝ, 0 ≤ L ∧ (∀ x y : Chart3, |χ y - χ x| ≤ L * ‖y - x‖) ∧
      (∀ y : Chart3, ‖fderiv ℝ χ y‖ ≤ L) ∧
      ∀ x y : Chart3, ‖fderiv ℝ χ y - fderiv ℝ χ x‖ ≤ L * ‖y - x‖ := by
  have hd : ContDiff ℝ 1 (fderiv ℝ χ) := hχ.fderiv_right (by norm_num)
  obtain ⟨B, hB₀, hB, hLip⟩ := compactDerivativeBound χ (hχ.of_le (by norm_num)) hc
  obtain ⟨C, _, _, hdLip⟩ := compactDerivativeBound (fderiv ℝ χ) hd (hc.fderiv ℝ)
  refine ⟨max B C, hB₀.trans (le_max_left B C), ?_, fun y => (hB y).trans (le_max_left B C), ?_⟩
  · intro x y
    exact (hLip x y).trans (mul_le_mul_of_nonneg_right (le_max_left B C) (norm_nonneg _))
  · intro x y
    exact (hdLip x y).trans (mul_le_mul_of_nonneg_right (le_max_right B C) (norm_nonneg _))

end Penrose.Flat

namespace Penrose.Flat

theorem smoothExtension {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (U : Set Chart3) (hu : IsOpen U) (η : Chart3 → ℝ) (hη : ContDiff ℝ 1 η)
    (hc : HasCompactSupport η) (hs : tsupport η ⊆ U) (F : Chart3 → V)
    (hf : ContDiffOn ℝ 1 F U) :
    ContDiff ℝ 1 (fun y => η y • F y) ∧ HasCompactSupport (fun y => η y • F y) ∧
      ∃ C : ℝ, 0 ≤ C ∧ (∀ y, ‖η y • F y‖ ≤ C) ∧
        ∀ x y, ‖η y • F y - η x • F x‖ ≤ C * ‖y - x‖ := by
  let G := fun y => η y • F y
  have hG : ContDiff ℝ 1 G := by
    apply contDiff_iff_contDiffAt.mpr
    intro x
    by_cases hx : x ∈ U
    · exact hη.contDiffAt.smul (hf.contDiffAt (hu.mem_nhds hx))
    · have hz : x ∉ tsupport G := fun h => hx (hs (tsupport_smul_subset_left η F h))
      exact contDiffAt_const.congr_of_eventuallyEq (notMem_tsupport_iff_eventuallyEq.mp hz)
  have hGc : HasCompactSupport G := hc.smul_right
  obtain ⟨B, hB⟩ := hGc.exists_bound_of_continuous hG.continuous
  obtain ⟨L, hL⟩ := ContDiff.lipschitzWith_of_hasCompactSupport hGc hG one_ne_zero
  refine ⟨hG, hGc, max B (L : ℝ), L.coe_nonneg.trans (le_max_right _ _),
    fun y => (hB y).trans (le_max_left _ _), ?_⟩
  intro x y
  exact (hL.norm_sub_le y x).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) (norm_nonneg _))

end Penrose.Flat

namespace Penrose.Flat

open Penrose.Sobolev

variable {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Frames inducing the same inner product determine the same radial flux pairing. -/
theorem frameInvariant {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    (E F : U →L[ℝ] V)
    (he : ∀ l r : U, inner ℝ (E l) (E r) = inner ℝ (F l) (F r))
    (p : RadialProfile) (t : ℝ) (l r : U) :
    inner ℝ (p.flux t (E l)) (E r) = inner ℝ (p.flux t (F l)) (F r) := by
  have hn : ‖E l‖ = ‖F l‖ := by
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    simpa only [real_inner_self_eq_norm_sq] using he l l
  simp only [RadialProfile.flux, real_inner_smul_left, hn, he]

/-- A scalar parameter estimate for each radius yields the same estimate for the vector flux. -/
theorem parameterOfRadius (p : RadialProfile) {L : ℝ}
    (h : ∀ y z r : ℝ, 0 ≤ r → |p.avg y r * r - p.avg z r * r| ≤ L * |y - z|)
    (y z : ℝ) (v : V) : ‖p.flux y v - p.flux z v‖ ≤ L * |y - z| := by
  rw [RadialProfile.flux, RadialProfile.flux, ← sub_smul, norm_smul, Real.norm_eq_abs]
  simpa only [← sub_mul, abs_mul, abs_of_nonneg (norm_nonneg v)] using h y z ‖v‖ (norm_nonneg v)

end Penrose.Flat

open Set

namespace Penrose.Sobolev.Compression

theorem speedParameter (c : Compression) (hc : c.LogSlope) (y z r : ℝ) (hr : 0 ≤ r) :
    |r * c.speed y r - r * c.speed z r| ≤ (c.P / c.y₀) * |y - z| := by
  let f (u : ℝ) := r * c.speed u r
  have hpairCont : Continuous (fun u : ℝ => (u, r)) := continuous_id.prodMk continuous_const
  have hspeed : Continuous (fun u : ℝ => c.speed u r) := by
    change Continuous (Function.uncurry c.speed ∘ fun u : ℝ => (u, r))
    exact c.continuous_speed.comp hpairCont
  have hcont : Continuous f := continuous_const.mul hspeed
  have hconst (u : ℝ) : f u = f (max u c.y₀) := by
    have ht : c.time u r = c.time (max u c.y₀) r := by
      apply (c.strict_lhs r).injective
      simp [c.time_eq]
    change r * (Real.sqrt ((c.η / c.l (c.time u r))^2 + r^2))⁻¹ = _
    rw [ht]
    rfl
  have hsegment {a b : ℝ} (ha : c.y₀ ≤ a) (hab : a ≤ b) :
      |f b - f a| ≤ (c.P / c.y₀) * |b - a| := by
    rcases hab.eq_or_lt with rfl | hlt
    · simp
    have hd (x : ℝ) (hx : x ∈ Ioo a b) : HasDerivAt f (r * c.rowFactor x r) x :=
      (c.rowFactor_hasDerivAt hc x r (ha.trans_lt hx.1)).const_mul r
    obtain ⟨w, _, hw⟩ := exists_hasDerivAt_eq_slope f _ hlt hcont.continuousOn hd
    have hval := (eq_div_iff (sub_ne_zero.mpr hlt.ne')).mp hw
    rw [← hval, abs_mul]
    apply mul_le_mul_of_nonneg_right _ (abs_nonneg _)
    simpa only [abs_mul, abs_of_nonneg hr, mul_comm r] using c.rowFactor_bound w r hr
  have hpair : |f (max y c.y₀) - f (max z c.y₀)| ≤ c.P / c.y₀ * |max y c.y₀ - max z c.y₀| := by
    rcases le_total (max z c.y₀) (max y c.y₀) with hz | hy
    · exact hsegment (le_max_right _ _) hz
    · simpa only [abs_sub_comm (f (max z c.y₀)), abs_sub_comm (max z c.y₀)] using
        hsegment (le_max_right _ _) hy
  change |f y - f z| ≤ _
  rw [hconst y, hconst z]
  exact hpair.trans (mul_le_mul_of_nonneg_left (abs_max_sub_max_le_abs y z c.y₀)
    (div_nonneg ((c.hp 0).1.trans (c.hp 0).2) c.hy.le))

end Penrose.Sobolev.Compression

open MeasureTheory Set

namespace Penrose.Flat

/-- A nonnegative decreasing weight starting at one preserves a uniform bound on
a primitive based at zero. -/
theorem weightedPrimitive (θ f g : ℝ → ℝ) (r B : ℝ)
    (hr : 0 ≤ r) (hb : 0 ≤ B) (hθ : ContDiff ℝ 1 θ) (ht : AntitoneOn θ (Ici 0))
    (hz : θ 0 = 1) (hp : 0 ≤ θ r) (hf : ∀ t ∈ Icc 0 r, HasDerivAt f (g t) t)
    (hg : Continuous g) (h0 : f 0 = 0) (hbound : ∀ t ∈ Icc 0 r, |f t| ≤ B) :
    |∫ t in (0 : ℝ)..r, θ t * g t| ≤ B := by
  have hd := hθ.differentiable one_ne_zero
  have hc := hθ.continuous_deriv le_rfl
  have hsign (t : ℝ) (ht0 : 0 ≤ t) : deriv θ t ≤ 0 := by
    rw [← (hd t).derivWithin (uniqueDiffOn_Ici 0 t ht0)]
    exact ht.derivWithin_nonpos
  have hθ' (t : ℝ) (_ : t ∈ uIcc 0 r) : HasDerivAt θ (deriv θ t) t :=
    (hd t).hasDerivAt
  have hf' (t : ℝ) (ht' : t ∈ uIcc 0 r) : HasDerivAt f (g t) t :=
    hf t (uIcc_of_le hr ▸ ht')
  have hfc : ContinuousOn f (Icc 0 r) :=
    fun t hmem => (hf t hmem).continuousAt.continuousWithinAt
  have hmass := intervalIntegral.integral_eq_sub_of_hasDerivAt hθ' (hc.intervalIntegrable 0 r)
  have hparts := intervalIntegral.integral_mul_deriv_eq_deriv_mul hθ' hf'
    (hc.intervalIntegrable 0 r) (hg.intervalIntegrable 0 r)
  have herror : |∫ t in (0 : ℝ)..r, deriv θ t * f t| ≤ B * (1 - θ r) := by
    calc
      _ ≤ ∫ t in (0 : ℝ)..r, |deriv θ t * f t| :=
        intervalIntegral.abs_integral_le_integral_abs hr
      _ ≤ ∫ t in (0 : ℝ)..r, B * -deriv θ t := by
        apply intervalIntegral.integral_mono_on hr
          (ContinuousOn.intervalIntegrable_of_Icc hr (hc.continuousOn.mul hfc).abs)
          ((continuous_const.mul hc.neg).intervalIntegrable 0 r)
        intro t hmem
        change |deriv θ t * f t| ≤ B * -deriv θ t
        rw [abs_mul, mul_comm |deriv θ t|]
        exact mul_le_mul (hbound t hmem) (abs_of_nonpos (hsign t hmem.1)).le (abs_nonneg _) hb
      _ = _ := by
        rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_neg, hmass, hz, neg_sub]
  rw [hparts, h0, mul_zero, sub_zero]
  calc
    _ ≤ |θ r * f r| + |∫ t in (0 : ℝ)..r, deriv θ t * f t| := abs_sub _ _
    _ ≤ θ r * B + B * (1 - θ r) := by
      rw [abs_mul, abs_of_nonneg hp]
      exact add_le_add (mul_le_mul_of_nonneg_left (hbound r ⟨hr, le_rfl⟩) hp) herror
    _ = B := by ring

end Penrose.Flat

namespace Penrose.Flat

open Penrose.Sobolev

/-- Variation of the density-weighted chart flux with the height and base point. -/
theorem metricVariation {V U : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    [NormedAddCommGroup U] [NormedSpace ℝ U] (p : RadialProfile)
    (w : Chart3 → ℝ) (E : Chart3 → U →L[ℝ] V) (L : ℝ) (hl : 0 ≤ L)
    (hw : ∀ y, ‖w y‖ ≤ L) (hw' : ∀ x y, ‖w y - w x‖ ≤ L * ‖y - x‖)
    (he : ∀ y, ‖E y‖ ≤ L) (he' : ∀ x y, ‖E y - E x‖ ≤ L * ‖y - x‖)
    (hp : ∀ t s : ℝ, ∀ v : V, ‖p.flux t v - p.flux s v‖ ≤ L * |t - s|) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ (x y : Chart3) (t s : ℝ) (l r : U),
      |w y * inner ℝ (p.flux t (E y l)) (E y r) -
        w x * inner ℝ (p.flux s (E x l)) (E x r)| ≤ B * (|t - s| + ‖y - x‖ * ‖l‖) * ‖r‖ := by
  have hLp : 0 ≤ p.L := zero_le_one.trans p.upperOne
  refine ⟨3 * p.L * L ^ 3, by positivity, ?_⟩
  intro x y t s l r
  have hEl (i : Chart3) (v : U) : ‖E i v‖ ≤ L * ‖v‖ :=
    ((E i).le_opNorm v).trans (mul_le_mul_of_nonneg_right (he i) (norm_nonneg _))
  have hEd (v : U) : ‖E y v - E x v‖ ≤ L * ‖y - x‖ * ‖v‖ := by
    rw [← sub_apply]
    exact ((E y - E x).le_opNorm v).trans
      (mul_le_mul_of_nonneg_right (he' x y) (norm_nonneg _))
  have lip (s : ℝ) (u v : V) : ‖p.flux s u - p.flux s v‖ ≤ p.L * ‖u - v‖ := by
    apply (sq_le_sq₀ (norm_nonneg _) (mul_nonneg hLp (norm_nonneg _))).mp
    simpa only [mul_pow] using (p.fluxBounds s u v).2
  have hflux (s : ℝ) (i : Chart3) : ‖p.flux s (E i l)‖ ≤ p.L * (L * ‖l‖) := by
    have h0 : p.flux s (0 : V) = 0 := by simp [RadialProfile.flux]
    have h := lip s (E i l) 0
    rw [h0, sub_zero, sub_zero] at h
    exact h.trans (mul_le_mul_of_nonneg_left (hEl i l) hLp)
  let fy := p.flux t (E y l)
  let fx := p.flux s (E x l)
  have hdf : ‖fy - fx‖ ≤ L * |t - s| + p.L * (L * ‖y - x‖ * ‖l‖) := by
    apply (norm_sub_le_norm_sub_add_norm_sub fy (p.flux s (E y l)) fx).trans
    exact add_le_add (hp t s _) ((lip s _ _).trans (mul_le_mul_of_nonneg_left (hEd l) hLp))
  have term {a c d e : ℝ} {u v : V} (ha : |a| ≤ c) (hu : ‖u‖ ≤ d) (hv : ‖v‖ ≤ e) :
      |a * inner ℝ u v| ≤ c * (d * e) := by
    rw [abs_mul]
    apply mul_le_mul ha _ (abs_nonneg _) ((abs_nonneg _).trans ha)
    exact (abs_real_inner_le_norm u v).trans
      (mul_le_mul hu hv (norm_nonneg _) ((norm_nonneg _).trans hu))
  have h₁ := term (hw' x y) (hflux t y) (hEl y r)
  have h₂ := term (hw x) hdf (hEl y r)
  have h₃ := term (hw x) (hflux s x) (hEd r)
  change |w y * inner ℝ fy (E y r) - w x * inner ℝ fx (E x r)| ≤ _
  calc
    _ = |(w y - w x) * inner ℝ fy (E y r) + w x * inner ℝ (fy - fx) (E y r) +
        w x * inner ℝ fx (E y r - E x r)| := by rw [inner_sub_left, inner_sub_right]; ring_nf
    _ ≤ |(w y - w x) * inner ℝ fy (E y r)| + |w x * inner ℝ (fy - fx) (E y r)| +
        |w x * inner ℝ fx (E y r - E x r)| :=
      (abs_add_le _ _).trans (add_le_add (abs_add_le _ _) le_rfl)
    _ ≤ _ := by
      apply (add_le_add (add_le_add h₁ h₂) h₃).trans
      have hExtra : 0 ≤ (3 * p.L - 1) * L ^ 3 * |t - s| * ‖r‖ :=
        mul_nonneg (mul_nonneg (mul_nonneg (by linarith only [p.upperOne]) (pow_nonneg hl _))
          (abs_nonneg _)) (norm_nonneg _)
      linarith only [hExtra]

end Penrose.Flat
namespace Penrose.Flat
open MeasureTheory Filter Function Set
open scoped Topology ContDiff
noncomputable section

abbrev Cov := Chart3 →L[ℝ] ℝ
abbrev Flux := Cov →L[ℝ] ℝ
abbrev Sq (E : Type) [NormedAddCommGroup E] := Lp E 2 (volume : Measure Chart3)

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

def diff (s : Chart3) (g : Sq V) := shift s g - g

theorem diff_ae (s : Chart3) (g : Sq V) :
    ∀ᵐ x ∂volume, diff s g x = g (x+s) - g x := by
  filter_upwards [shift_ae s g,Lp.coeFn_sub (shift s g) g] with x hx he
  exact he.trans (congrArg (fun a => a - g x) hx)

theorem diff_cont (s : Chart3) : Continuous (fun g : Sq V => diff s g) :=
  (shift s).continuous.sub continuous_id

def component (G : Sq Cov) (v : Chart3) : Sq ℝ :=
  (ContinuousLinearMap.apply ℝ ℝ v).compLp G

theorem component_ae (G : Sq Cov) (v : Chart3) :
    ∀ᵐ x ∂volume, component G v x = G x v :=
  (ContinuousLinearMap.apply ℝ ℝ v).coeFn_compLp G

theorem component_bound (G : Sq Cov) (v s : Chart3) :
    ‖diff s (component G v)‖ ≤ ‖v‖ * ‖diff s G‖ := by
  apply Lp.norm_le_mul_norm_of_ae_le_mul
  filter_upwards [diff_ae s (component G v),diff_ae s G,component_ae G v,
    (measurePreserving_add_right volume s).quasiMeasurePreserving.ae (component_ae G v)]
    with x h₁ h₂ h₃ h₄
  change component G v (x+s) = G (x+s) v at h₄
  rw [h₁,h₂,h₃,h₄,mul_comm]
  exact (G (x+s) - G x).le_opNorm v

theorem smoothShiftBound (g w : Sq ℝ) (φ : Chart3 → ℝ)
    (hw : ∀ᵐ x ∂volume, w x = φ x) (s : Chart3) (t : ℝ) (ht : 0 < t) :
    |∫ x, g x * ((φ (x+s)-φ x)/t)| ≤ ‖diff (-s) g‖ * ‖w‖ / t := by
  have he : (fun x => g x * ((φ (x+s)-φ x)/t)) =ᵐ[volume]
      (fun x => g x * (diff s w x) / t) := by
    filter_upwards [hw, (measurePreserving_add_right volume s).quasiMeasurePreserving.ae hw,
      diff_ae s w] with x hx hy hz
    change w (x+s) = φ (x+s) at hy
    rw [hz,hx,hy,mul_div_assoc]
  have h := shift_scalar (-s) g w
  rw [neg_neg] at h
  rw [integral_congr_ae he,integral_div,abs_div,abs_of_pos ht]
  apply div_le_div_of_nonneg_right _ ht.le
  rw [diff,h]
  exact scalarCauchy _ _

private theorem solveQuadratic {r t R C m : ℝ} (ht : 0 ≤ t)
    (hR : 0 ≤ R) (hC : 0 ≤ C) (hm : 0 < m)
    (h : m * r^2 ≤ R*(t*r) + C*t^2) : r ≤ (1 + (R+C)/m)*t := by
  rcases le_or_gt r t with hrt | hrt
  · rw [add_mul,one_mul]
    exact hrt.trans (le_add_of_nonneg_right (by positivity))
  · have hr' := ht.trans_lt hrt
    have he : m*r*r ≤ (R+C)*t*r := by
      linarith only [h,mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left hrt.le ht) hC]
    have hb := le_of_mul_le_mul_right he hr'
    rw [add_mul,one_mul,div_mul_eq_mul_div]
    exact ((le_div_iff₀ hm).mpr ((mul_comm _ _).le.trans hb)).trans (le_add_of_nonneg_left ht)

/-- L² closure of pairs of compactly supported smooth values and
their differentials on the entire coordinate space. -/
def Graph (u : Sq ℝ) (G : Sq Cov) : Prop :=
  (u,G) ∈ closure {w : Sq ℝ × Sq Cov | smoothPair w.1 w.2}

def Equation (A : Sq Flux) (b : Sq ℝ) : Prop :=
  ∀ (u : Sq ℝ) (G : Sq Cov), smoothPair u G →
    (∫ x, A x (G x)) + (∫ x, b x * u x) = 0

theorem Graph.difference {u : Sq ℝ} {G : Sq Cov} (h : Graph u G) (s : Chart3) :
    Graph (diff s u) (diff s G) ∧ ‖diff s u‖ ≤ ‖s‖ * ‖G‖ := by
  obtain ⟨v,hv,ht⟩ := mem_closure_iff_seq_limit.mp h
  have h₁ : Tendsto (fun n => diff s (v n).1) atTop (𝓝 (diff s u)) :=
    ((diff_cont s).tendsto _).comp ((continuous_fst.tendsto _).comp ht)
  have h₂ : Tendsto (fun n => diff s (v n).2) atTop (𝓝 (diff s G)) :=
    ((diff_cont s).tendsto _).comp ((continuous_snd.tendsto _).comp ht)
  have hp (n : ℕ) := smoothDifference _ _ (hv n) s _ _ (diff_ae s _) (diff_ae s _)
  constructor
  · exact mem_closure_iff_seq_limit.mpr
      ⟨_,fun n => (hp n).1, h₁.prodMk_nhds h₂⟩
  · exact le_of_tendsto_of_tendsto h₁.norm
      (((continuous_snd.tendsto _).comp ht).norm.const_mul ‖s‖)
      (Eventually.of_forall fun n => (hp n).2)

theorem Equation.test {A : Sq Flux} {b u : Sq ℝ} {G : Sq Cov}
    (h : Equation A b) (hg : Graph u G) :
    (∫ x, A x (G x)) + (∫ x, b x * u x) = 0 := by
  let f := fun w : Sq ℝ × Sq Cov => (∫ x, A x (w.2 x)) + (∫ x, b x * w.1 x)
  have hc : Continuous f := ((evalContinuous A).comp continuous_snd).add
    ((scalarContinuous b).comp continuous_fst)
  exact (closure_minimal (s := {w : Sq ℝ × Sq Cov | smoothPair w.1 w.2})
    (t := {w | f w = 0}) (fun w hw => h _ _ hw) (isClosed_eq hc continuous_const)) hg

theorem Equation.secondTest {A : Sq Flux} {b u : Sq ℝ} {G : Sq Cov}
    (h : Equation A b) (hg : Graph u G) (s : Chart3) :
    (∫ x, diff s A x (diff s G x)) ≤ ‖b‖ * (‖s‖ * ‖diff s G‖) := by
  have hp := ((hg.difference s).1.difference (-s))
  have hi := h.test hp.1
  have ht := shift_pair s A (diff s G)
  have hj : (∫ x, diff s A x (diff s G x)) = -(∫ x, b x * diff (-s) (diff s u) x) :=
    ht.symm.trans (eq_neg_of_add_eq_zero_left hi)
  rw [hj]
  refine (neg_le_abs _).trans ((scalarCauchy _ _).trans ?_)
  exact mul_le_mul_of_nonneg_left (by simpa only [norm_neg] using hp.2) (norm_nonneg _)

def Controlled (A : Sq Flux) (G : Sq Cov) (m C : ℝ) : Prop :=
  ∀ᶠ s in 𝓝 (0 : Chart3), m * ‖diff s G‖^2 ≤
    (∫ x, diff s A x (diff s G x)) + C * ‖s‖^2

theorem Equation.modulus {A : Sq Flux} {b u : Sq ℝ} {G : Sq Cov} {m C : ℝ}
    (h : Equation A b) (hg : Graph u G) (hm : 0 < m) (hc : 0 ≤ C) (hC : Controlled A G m C) :
    ∀ᶠ s in 𝓝 (0 : Chart3), ‖diff s G‖ ≤ (1 + (‖b‖ + C) / m) * ‖s‖ := by
  filter_upwards [hC] with s hs
  exact solveQuadratic (norm_nonneg _) (norm_nonneg _) hc hm
    (hs.trans (add_le_add (h.secondTest hg s) le_rfl))

/-- An L² bound for all mixed weak derivatives, uniform in the
increments used to obtain them. -/
def SecondDerivatives (G : Sq Cov) (B : ℝ) : Prop :=
  ∀ v w : Chart3, ∃ D : Sq ℝ, ‖D‖ ≤ B * ‖v‖ * ‖w‖ ∧
    ∀ φ : Chart3 → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ →
      (∫ x, D x * φ x) = -(∫ x, G x w * fderiv ℝ φ x v)

theorem secondOfModulus (G : Sq Cov) (B : ℝ) (hb : 0 ≤ B)
    (h : ∀ᶠ s in 𝓝 (0 : Chart3), ‖diff s G‖ ≤ B * ‖s‖) :
    SecondDerivatives G B := by
  intro v w
  have lim : Tendsto (fun t : ℝ => -(t • v)) (𝓝[>] 0) (𝓝 (0 : Chart3)) := by
    simpa using ((tendsto_nhdsWithin_of_tendsto_nhds
      (continuous_id.tendsto (0:ℝ)) (s := Ioi 0)).smul_const v).neg
  have hquot (φ : Chart3 → ℝ) (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ)
      (u : Sq ℝ) (hu : ∀ᵐ x ∂volume, u x = φ x) :
      |∫ x, component G w x * fderiv ℝ φ x v| ≤ (B * ‖v‖ * ‖w‖) * ‖u‖ := by
    refine le_of_tendsto (testDerivativeLimit (component G w) v φ hφ hc).abs ?_
    filter_upwards [self_mem_nhdsWithin,lim.eventually h] with t ht hs
    have hpos : 0 < t := ht
    refine (smoothShiftBound _ _ φ hu (t • v) t hpos).trans ?_
    have h₀ := (component_bound G w (-(t • v))).trans
      (mul_le_mul_of_nonneg_left hs (norm_nonneg w))
    rw [norm_neg, norm_smul,Real.norm_eq_abs,abs_of_pos hpos] at h₀
    rw [div_le_iff₀ hpos]
    exact (mul_le_mul_of_nonneg_right h₀ (norm_nonneg u)).trans_eq (by ring)
  obtain ⟨D,hD,hf⟩ := weakL2Derivative (component G w) v _ (by positivity) hquot
  refine ⟨D,hD,?_⟩
  intro φ hφ hc
  refine (hf φ hφ hc).trans (congrArg Neg.neg (integral_congr_ae ?_))
  filter_upwards [component_ae G w] with x hx
  rw [hx]

theorem Equation.regularity {A : Sq Flux} {b u : Sq ℝ} {G : Sq Cov} {m C : ℝ}
    (h : Equation A b) (hg : Graph u G) (hm : 0 < m) (hc : 0 ≤ C) (hC : Controlled A G m C) :
    SecondDerivatives G (1 + (‖b‖ + C) / m) :=
  secondOfModulus _ _ (by positivity) (h.modulus hg hm hc hC)

open Penrose.Sobolev
set_option synthInstance.maxSize 4096

variable {M W : Type} [TopologicalSpace M] [ChartedSpace Chart3 M] [MeasurableSpace M]
  [NormedAddCommGroup W] [InnerProductSpace ℝ W] {μ : Measure M} {P : CovectorFrame M W}
  {x : M}

private def readMap (W : Type) [NormedAddCommGroup W] [InnerProductSpace ℝ W] :
    (Chart3 →L[ℝ] W) →L[ℝ] W →L[ℝ] Cov :=
  ((ContinuousLinearMap.compL ℝ Chart3 W ℝ).comp
    (innerSL ℝ : W →L[ℝ] W →L[ℝ] ℝ)).flip

omit [MeasurableSpace M] in
set_option backward.isDefEq.respectTransparency false in
theorem gradientProduct (p : ChartFrame P x) (χ : Chart3 → ℝ)
    (hχ : ContDiff ℝ 1 χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ (chartAt Chart3 x).target) :
    ∃ T : Sq W →L[ℝ] Sq Cov, ∀ u, ∀ᵐ y ∂volume, T u y = χ y • p.decode y (u y) := by
  let B := fun y => χ y • readMap W (p.read y)
  have hm : StronglyMeasurable B := hχ.continuous.stronglyMeasurable.smul
    ((readMap W).continuous.comp_stronglyMeasurable p.readMeas)
  obtain ⟨D,hD⟩ := p.readBound _ hc hs
  obtain ⟨R,hR⟩ := IsCompact.exists_bound_of_continuousOn hc hχ.continuous.continuousOn
  have hb : ∃ L, ∀ y, ‖B y‖ ≤ L := by
    refine ⟨max 0 (R * D), fun y => ?_⟩
    apply ContinuousLinearMap.opNorm_le_bound _ (le_max_left _ _)
    intro w
    change ‖χ y • ((innerSL ℝ w).comp (p.read y))‖ ≤ _
    by_cases hy : y ∈ tsupport χ
    · rw [norm_smul]
      have h₁ := (innerSL ℝ w).opNorm_comp_le (p.read y)
      rw [innerSL_apply_norm] at h₁
      have h₂ := h₁.trans (mul_le_mul_of_nonneg_left (hD y hy) (norm_nonneg w))
      refine (mul_le_mul (hR y hy) h₂ (norm_nonneg _) ((norm_nonneg (χ y)).trans (hR y hy))).trans ?_
      rw [mul_comm ‖w‖,← mul_assoc]
      exact mul_le_mul_of_nonneg_right (le_max_right _ _) (norm_nonneg w)
    · have he : χ y = 0 := notMem_support.mp (fun h => hy (subset_tsupport χ h))
      rw [he,zero_smul,norm_zero]
      exact mul_nonneg (le_max_left _ _) (norm_nonneg _)
  obtain ⟨T,hT⟩ := multMap B hm hb
  exact ⟨T, hT⟩

local instance flatSix : Fact ((1 : ENNReal) ≤ 6) := ⟨by norm_num⟩
variable [T2Space M] [BorelSpace M] [IsFiniteMeasureOnCompacts μ] [IsManifold 𝓘(ℝ, Chart3) 1 M]

set_option maxHeartbeats 2000000 in
/-- A compact chart cutoff of any energy function belongs to the
flat closed graph. In particular every double translation of the
localized pair is an admissible test after passage to the closure. -/
theorem localizedGraph (d : CoreBound μ P) (g : VolumeAtlas μ P)
    (p : ChartFrame P x) (χ : Chart3 → ℝ) (hχ : ContDiff ℝ 1 χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ (chartAt Chart3 x).target) (z : ↥(energySpace μ P)) :
    ∃ u : Sq ℝ, ∃ G : Sq Cov, Graph u G ∧ ∀ᵐ y ∂volume,
      u y = χ y * d.values z ((chartAt Chart3 x).symm y) ∧
      G y = χ y • p.form z y + d.values z ((chartAt Chart3 x).symm y) • fderiv ℝ χ y := by
  let e := chartAt Chart3 x
  let K := tsupport χ
  have hk : IsCompact K := hc
  have hi : IsCompact (e.symm '' K) := hk.image_of_continuousOn (e.continuousOn_symm.mono hs)
  obtain ⟨J,hJ⟩ := compactValue μ _ hi.measurableSet hi.measure_lt_top
  obtain ⟨U,hU⟩ := chartRestriction ℝ μ e _ (g.volume x) (g.meas x) (g.sign x)
    (g.positiveDensity x) (g.densityCont x) K hk hs
  obtain ⟨D,hD⟩ := chartRestriction W μ e _ (g.volume x) (g.meas x) (g.sign x)
    (g.positiveDensity x) (g.densityCont x) K hk hs
  obtain ⟨A,B,hAB⟩ := productValue χ hχ hc
  obtain ⟨T,hT⟩ := gradientProduct p χ hχ hc hs
  let H := fun a : Lp W 2 μ × Lp ℝ 6 μ => (A (U (J a.2)), T (D a.1) + B (U (J a.2)))
  have hH : Continuous H :=
    (A.continuous.comp (U.continuous.comp (J.continuous.comp continuous_snd))).prodMk
      ((T.continuous.comp (D.continuous.comp continuous_fst)).add
        (B.continuous.comp (U.continuous.comp (J.continuous.comp continuous_snd))))
  have hr (a : Lp W 2 μ × Lp ℝ 6 μ) : ∀ᵐ y ∂volume,
      (H a).1 y = χ y * a.2 (e.symm y) ∧ (H a).2 y =
        χ y • p.decode y (a.1 (e.symm y)) + a.2 (e.symm y) • fderiv ℝ χ y := by
    have hh := chartTransportAe μ e _ (g.volume x) (g.meas x) (g.positiveDensity x) (hJ a.2)
    filter_upwards [hAB (U (J a.2)),hT (D a.1),hU (J a.2),hD a.1,
      Lp.coeFn_add (T (D a.1)) (B (U (J a.2))),ae_restrict_iff' e.open_target.measurableSet |>.mp hh]
      with y h1 h2 h3 h4 h5 h6
    simp only [H,h5, Pi.add_apply, h1.1,h1.2,h2,h3,h4]
    by_cases h : y ∈ K
    · rw [indicator_of_mem h, indicator_of_mem h, h6 (hs h), indicator_of_mem (mem_image_of_mem e.symm h)]
      exact ⟨rfl,rfl⟩
    · have hn : χ y = 0 := notMem_support.mp (fun hz => h (subset_tsupport χ hz))
      simp [hn, chartDerivativeOffSupport χ y h]
  have hsm : H '' (gradientGraph μ P : Set (Lp W 2 μ × Lp ℝ 6 μ)) ⊆
      {a | smoothPair a.1 a.2} := by
    rintro _ ⟨a,ha,rfl⟩
    obtain ⟨f,hf,_,hg,hv⟩ := ha
    have hloc : ContDiffOn ℝ 1 (f ∘ e.symm) e.target := by
      intro y hy
      have hu : ContMDiffAt 𝓘(ℝ, Chart3) 𝓘(ℝ, Chart3) 1 e.symm y :=
        (contMDiffOn_chart_symm (I := 𝓘(ℝ, Chart3)) (x := x)).contMDiffAt (e.open_target.mem_nhds hy)
      exact (contMDiffAt_iff_contDiffAt.mp ((hf _).comp y hu)).contDiffWithinAt
    obtain ⟨h₁,h₂,h₃⟩ := chartCutoffC1 _ e.open_target χ _ hχ hc hs hloc
    have ht := chartTransportAe μ e _ (g.volume x) (g.meas x) (g.positiveDensity x)
      (Eventually.and hg hv)
    refine ⟨_,h₁,h₂,eventually_and.mp ?_⟩
    filter_upwards [hr a,(ae_restrict_iff' e.open_target.measurableSet).mp ht] with y hy ht'
    rw [hy.1,hy.2,h₃ y,Pi.mul_apply]
    by_cases h : y ∈ K
    · obtain ⟨h₄,h₅⟩ := ht' (hs h)
      have he : p.decode y (a.1 (e.symm y)) = fderiv ℝ (f ∘ e.symm) y := by
        ext v
        rw [h₄]
        exact p.smoothRead hf y (hs h) v
      rw [h₅,he]
      exact ⟨rfl,rfl⟩
    · have hn : χ y = 0 := notMem_support.mp (fun hz => h (subset_tsupport χ hz))
      simp [hn, chartDerivativeOffSupport χ y h]
  let a := (z.val,d.values z)
  have hm : a ∈ closure (gradientGraph μ P : Set (Lp W 2 μ × Lp ℝ 6 μ)) := d.value_mem z
  exact ⟨(H a).1, (H a).2, closure_mono hsm (image_closure_subset_closure_image hH
    (mem_image_of_mem H hm)), hr a⟩

/-- A local divergence flux already multiplied by its chart cutoff.
These are estimates on the pointwise function of the independent
arguments, before any weak solution is chosen. -/
structure CutFlux (χ : Chart3 → ℝ) where
  F : Chart3 → ℝ → Cov → Flux
  m : ℝ
  L : ℝ
  pos : 0 < m
  nonneg : 0 ≤ L
  cutoff : ∀ x y, |χ y - χ x| ≤ L * ‖y-x‖
  slope : ∀ y, ‖fderiv ℝ χ y‖ ≤ L
  smooth : ∀ x y, ‖fderiv ℝ χ y - fderiv ℝ χ x‖ ≤ L * ‖y-x‖
  first : ∀ y t p q, m * ‖χ y • (p-q)‖^2 ≤ (F y t p - F y t q) (χ y • (p-q))
  second : ∀ y t p q, ‖F y t p - F y t q‖ ≤ L * ‖χ y • (p-q)‖
  change : ∀ x y t s p, ‖F y t p - F x s p‖ ≤ L * (|t-s| + ‖y-x‖ * ‖p‖)

def localizedCov (χ : Chart3 → ℝ) (x : Chart3) (t : ℝ) (q : Cov) :=
  χ x • q + t • fderiv ℝ χ x

namespace CutFlux
variable {χ : Chart3 → ℝ} (a : CutFlux χ)

set_option backward.isDefEq.respectTransparency false in
theorem covError (x y : Chart3) (u w : ℝ) (p q : Cov) :
    ‖localizedCov χ y w p - localizedCov χ x u q - χ y • (p-q)‖ ≤
      a.L * (|w-u| + ‖y-x‖ * (‖q‖ + |u|)) := by
  have he : localizedCov χ y w p - localizedCov χ x u q - χ y • (p-q) =
      ((χ y-χ x) • q + (w-u) • fderiv ℝ χ y) +
        u • (fderiv ℝ χ y - fderiv ℝ χ x) := by
    simp only [localizedCov,smul_sub]
    rw [sub_smul (χ y) (χ x) q, sub_smul w u (fderiv ℝ χ y)]
    abel
  rw [he]
  refine (norm_add_le _ _).trans ((add_le_add (norm_add_le _ _) le_rfl).trans ?_)
  simp only [norm_smul,Real.norm_eq_abs]
  linarith only [mul_le_mul_of_nonneg_right (a.cutoff x y) (norm_nonneg q),
    mul_le_mul_of_nonneg_left (a.slope y) (abs_nonneg (w-u)),
    mul_le_mul_of_nonneg_left (a.smooth x y) (abs_nonneg u)]

set_option maxHeartbeats 750000 in
theorem estimate :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (x y : Chart3) (u w r t : ℝ) (p q : Cov),
      let d := localizedCov χ y w p - localizedCov χ x u q
      a.m/4 * ‖d‖^2 ≤ (a.F y (1+t) p - a.F x (1+r) q) d +
        C * (|w-u| + |t-r| + ‖y-x‖ * (‖q‖ + |u|))^2 := by
  obtain ⟨C,hc,hi⟩ := fluxIncrement (V := Cov) a.m a.L a.pos a.nonneg
  refine ⟨2*C*a.L^2,by positivity,?_⟩
  intro x y u w r t p q d
  let v := χ y • (p-q)
  let e := d-v
  let B := a.F y (1+t) q - a.F x (1+r) q
  let E := |w-u| + |t-r| + ‖y-x‖ * (‖q‖ + |u|)
  have hh := hi _ B v e (a.first y (1+t) p q) (a.second y (1+t) p q)
  have hq : ‖e‖ ≤ a.L*E := by
    refine (a.covError x y u w p q).trans (mul_le_mul_of_nonneg_left ?_ a.nonneg)
    dsimp only [E]
    linarith only [abs_nonneg (t-r)]
  have hb : ‖B‖ ≤ a.L*E := by
    refine (a.change x y (1+t) (1+r) q).trans (mul_le_mul_of_nonneg_left ?_ a.nonneg)
    dsimp only [E]
    rw [add_sub_add_left_eq_sub]
    linarith only [abs_nonneg (w-u),mul_nonneg (norm_nonneg (y-x)) (abs_nonneg u)]
  have he : v+e = d := by dsimp [e]; abel
  have hB : a.F y (1+t) p - a.F y (1+t) q + B =
      a.F y (1+t) p - a.F x (1+r) q := by dsimp [B]; abel
  rw [he,hB] at hh
  refine hh.trans (add_le_add le_rfl ?_)
  exact (mul_le_mul_of_nonneg_left (add_le_add (pow_le_pow_left₀ (norm_nonneg _) hq 2)
    (pow_le_pow_left₀ (norm_nonneg _) hb 2)) hc).trans_eq (by dsimp [E]; ring)

end CutFlux
namespace CutFlux
variable {χ : Chart3 → ℝ} (a : CutFlux χ)

set_option maxHeartbeats 1600000 in
theorem controlled (h z : Sq ℝ) (H Z : Sq Cov) (hh : Graph h H) (hz : Graph z Z)
    (G : Sq Cov) (A : Sq Flux)
    (hg : ∀ᵐ x ∂volume, G x = localizedCov χ x (h x) (H x))
    (ha : ∀ᵐ x ∂volume, A x = a.F x (1+z x) (H x)) :
    ∃ C : ℝ, 0 ≤ C ∧ Controlled A G (a.m/4) C := by
  obtain ⟨C,hc,he⟩ := a.estimate
  have hi : MemLp (fun x => ‖H x‖ + |h x|) 2 (volume : Measure Chart3) :=
    (Lp.memLp H).norm.add (Lp.memLp h).norm
  let J := hi.toLp _
  let B := 3*C*(‖H‖^2+‖Z‖^2+‖J‖^2)
  refine ⟨B,by dsimp [B]; positivity,Eventually.of_forall ?_⟩
  intro s
  have ht : a.m / 4 * ‖diff s G‖^2 ≤ (∫ x, diff s A x (diff s G x)) +
      3*C*(‖diff s h‖^2 + ‖diff s z‖^2 + ‖‖s‖ • J‖^2) := by
    apply integrateDefect _ _ _ _ _ _ _ hc
    have tr := (measurePreserving_add_right (volume : Measure Chart3) s).quasiMeasurePreserving
    filter_upwards [diff_ae s A,diff_ae s G,diff_ae s h,diff_ae s z,hg,ha,tr.ae hg,tr.ae ha,
      Lp.coeFn_smul ‖s‖ J,hi.coeFn_toLp] with x hA hG hd hf hx hb hy ht hj hk
    change G (x+s) = localizedCov χ (x+s) (h (x+s)) (H (x+s)) at hy
    change A (x+s) = a.F (x+s) (1+z (x+s)) (H (x+s)) at ht
    change J x = ‖H x‖ + |h x| at hk
    change (‖s‖ • J) x = ‖s‖ * J x at hj
    rw [hA,hG,hd,hf,hx,hb,hy,ht,hj,hk,abs_of_nonneg (show 0 ≤ ‖s‖*(‖H x‖+|h x|) by positivity)]
    have hv := he x (x+s) (h x) (h (x+s)) (z x) (z (x+s)) (H (x+s)) (H x)
    rw [add_sub_cancel_left] at hv
    exact hv
  refine ht.trans (add_le_add le_rfl ?_)
  have hh' := pow_le_pow_left₀ (norm_nonneg _) (hh.difference s).2 2
  have hz' := pow_le_pow_left₀ (norm_nonneg _) (hz.difference s).2 2
  rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (norm_nonneg s)]
  refine (mul_le_mul_of_nonneg_left (add_le_add (add_le_add hh' hz') le_rfl)
    (by positivity : 0 ≤ 3*C)).trans_eq ?_
  dsimp [B]
  ring

/-- The weak divergence equation and the first derivatives of h
and z suffice. No derivative of its square-integrable source,
or a priori bound on the slope of h, occurs in the hypotheses. -/
theorem secondDerivatives (h z u : Sq ℝ) (H Z G : Sq Cov)
    (hh : Graph h H) (hz : Graph z Z) (hu : Graph u G)
    (A : Sq Flux) (b : Sq ℝ) (he : Equation A b)
    (hg : ∀ᵐ x ∂volume, G x = localizedCov χ x (h x) (H x))
    (ha : ∀ᵐ x ∂volume, A x = a.F x (1+z x) (H x)) :
    ∃ B : ℝ, 0 ≤ B ∧ SecondDerivatives G B := by
  obtain ⟨C,hc,hC⟩ := a.controlled h z H Z hh hz G A hg ha
  have hm : 0 < a.m/4 := div_pos a.pos (by norm_num)
  exact ⟨_, by positivity, he.regularity hu hm hc hC⟩

end CutFlux
variable {χ : Chart3 → ℝ}

omit [T2Space M] [IsManifold 𝓘(ℝ, Chart3) 1 M] [IsFiniteMeasureOnCompacts μ] in
set_option maxHeartbeats 1400000 in
theorem localizedData (g : VolumeAtlas μ P) (p : ChartFrame P x)
    (hχ : ContDiff ℝ 1 χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ (chartAt Chart3 x).target)
    (B : Chart3 → Flux) (b : Chart3 → ℝ)
    (A₀ : Lp W 2 μ) (b₀ : Lp ℝ 2 μ)
    (he : ∀ᵐ y ∂volume.restrict (chartAt Chart3 x).target,
      (∀ l, B y l = inner ℝ (A₀ ((chartAt Chart3 x).symm y)) (p.enc y l)) ∧
      b y = b₀ ((chartAt Chart3 x).symm y)) :
    ∃ (A : Sq Flux) (R : Sq ℝ), ∀ᵐ y ∂volume,
      (∀ l, A y l = g.σ x y * χ y * B y l) ∧
      R y = g.σ x y * (B y (fderiv ℝ χ y) + b y * χ y) := by
  let e := chartAt Chart3 x
  let K := tsupport χ
  have hk : IsCompact K := hc
  have hσ := (g.densityCont x).mono hs
  obtain ⟨T,hT⟩ := chartRestriction W μ e _ (g.volume x) (g.meas x) (g.sign x)
    (g.positiveDensity x) (g.densityCont x) K hk hs
  obtain ⟨U,hU⟩ := chartRestriction ℝ μ e _ (g.volume x) (g.meas x) (g.sign x)
    (g.positiveDensity x) (g.densityCont x) K hk hs
  obtain ⟨A,hA⟩ := fluxPull W K hk _ hσ p.enc p.encMeas (p.encBound K hk hs) (T A₀)
  obtain ⟨F,R,hR⟩ := localizedLoad K hk _ hσ χ hχ hc A (U b₀)
  refine ⟨F,R,?_⟩
  filter_upwards [hT A₀,hU b₀,hA,hR,(ae_restrict_iff' e.open_target.measurableSet).mp he]
    with y ht hu ha hr heq
  rw [hr.1,hr.2]
  by_cases hy : y ∈ K
  · obtain ⟨he₁,he₂⟩ := heq (hs hy)
    rw [indicator_of_mem hy] at ht hu
    have h₁ (l : Cov) : A y l = g.σ x y * B y l := by
      rw [ha l,indicator_of_mem hy,ht,he₁]
    constructor
    · intro l
      rw [smul_apply,smul_eq_mul,h₁]
      ring
    · rw [h₁, indicator_of_mem hy,hu,he₂]
      ring
  · have hn : χ y = 0 := notMem_support.mp (fun h => hy (subset_tsupport χ h))
    simp [indicator_of_notMem hy,hn,chartDerivativeOffSupport χ y hy]

omit [IsManifold 𝓘(ℝ, Chart3) 1 M] [BorelSpace M] [T2Space M] [IsFiniteMeasureOnCompacts μ] in
theorem localizedEquation {U : Set Chart3} (hu : IsOpen U)
    (hχ : ContDiff ℝ 1 χ) (hc : HasCompactSupport χ) (hs : tsupport χ ⊆ U)
    (σ : Chart3 → ℝ) (B : Chart3 → Flux) (b : Chart3 → ℝ)
    (he : ChartEquation U σ (fun y w l => B y l + b y * w))
    (F : Sq Flux) (R : Sq ℝ)
    (hf : ∀ᵐ y ∂volume, (∀ l, F y l = σ y * χ y * B y l) ∧
      R y = σ y * (B y (fderiv ℝ χ y) + b y * χ y)) : Equation F R := by
  intro u G h
  obtain ⟨φ,hφ,hk,hv,hg⟩ := h
  refine Eq.trans ?_ (localEquation _ hu _ hχ hc hs _ _ _ he F R hf φ hφ hk)
  congr 1
  · apply integral_congr_ae
    filter_upwards [hg] with y hy
    rw [hy]
  · apply integral_congr_ae
    filter_upwards [hv] with y hy
    rw [hy]

def graphFlux (c : Compression) (p : ChartFrame P x) (y : Chart3) (Y : ℝ) (l : Cov) : Flux :=
  (innerSL ℝ (c.profile.flux Y (p.enc y l))).comp (p.enc y)

variable {c : Compression} {u : EndCutoffs μ P}
  (d : CoreBound μ P) (g : VolumeAtlas μ P) (p : ChartFrame P x)
  (b : FilledFields u) (f : SlopeCap c W)

omit [T2Space M] [IsFiniteMeasureOnCompacts μ] in
set_option maxHeartbeats 1400000 in
theorem localizeGraphEquation (z : ↥(energySpace μ P)) (h : Heights d)
    (hχ : ContDiff ℝ 1 χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ (chartAt Chart3 x).target)
    (hh : b.ChartSystem f p (g.σ x)
      (fun y => 1 + d.values z ((chartAt Chart3 x).symm y))
      (fun y => heightObservation d.values h ((chartAt Chart3 x).symm y))
      (p.form z) (p.form (heightScalar d.values h))) :
    ∃ (A : Sq Flux) (R : Sq ℝ), Equation A R ∧
      ∀ᵐ y ∂volume, ∀ l : Cov, A y l = g.σ x y * χ y *
        graphFlux c p y (1+d.values z ((chartAt Chart3 x).symm y))
          (p.form (heightScalar d.values h) y) l := by
  let e := chartAt Chart3 x
  let D := heightScalar d.values h
  let Y := fun y => 1 + d.values z (e.symm y)
  let B := fun y => graphFlux c p y (Y y) (p.form D y)
  let r := fun y => heightObservation d.values h (e.symm y) -
    b.trace f (e.symm y) (Y y, p.enc y (p.form D y)) +
    f.row (Y y, p.enc y (p.form D y)) (p.enc y (p.form z y))
  obtain ⟨A₀,b₀,he⟩ := b.heightData f d z h
  have hr := chartTransportAe μ e _ (g.volume x) (g.meas x) (g.positiveDensity x) he
  obtain ⟨F,R,hF⟩ := localizedData g p hχ hc hs B r A₀ b₀ (by
    filter_upwards [hr,p.encode_form d g z,p.encode_form d g D] with y h₁ h₂ h₃
    constructor
    · intro l
      change inner ℝ (c.profile.flux (Y y) (p.enc y (p.form D y))) (p.enc y l) = _
      rw [h₃,h₁.1]
    · unfold r
      rw [h₃,h₂,h₁.2]
      rfl)
  refine ⟨F,R,localizedEquation e.open_target hχ hc hs _ B r ?_ F R hF,
    hF.mono fun _ ht => ht.1⟩
  exact hh.height

open scoped Manifold

theorem plateauCutoff {K U : Set Chart3} (hk : IsCompact K) (ho : IsOpen U) (hs : K ⊆ U) :
    ∃ η : Chart3 → ℝ, ContDiff ℝ 2 η ∧ HasCompactSupport η ∧ tsupport η ⊆ U ∧
      (∀ y, |η y| ≤ 1) ∧ ∀ y ∈ K, η y = 1 ∧ fderiv ℝ η y = 0 := by
  obtain ⟨O,hop,hko,hou,hc⟩ := exists_open_between_and_isCompact_closure hk ho hs
  have hsep : Disjoint Oᶜ K := disjoint_left.mpr fun _ hx hy => hx (hko hy)
  obtain ⟨η,h₀,h₁,hr⟩ := exists_contMDiffMap_zero_one_nhds_of_isClosed
    (n := 2) 𝓘(ℝ, Chart3) hop.isClosed_compl hk.isClosed hsep
  have hsub : tsupport (η : Chart3 → ℝ) ⊆ closure O := by
    intro y hy
    apply subset_closure
    by_contra hn
    exact (notMem_tsupport_iff_eventuallyEq.mpr (h₀.filter_mono (nhds_le_nhdsSet hn))) hy
  refine ⟨η,η.contMDiff.contDiff,hc.of_isClosed_subset (isClosed_tsupport _) hsub,
    hsub.trans hou, fun y => (abs_of_nonneg (hr y).1).trans_le (hr y).2, ?_⟩
  intro y hy
  have he : (η : Chart3 → ℝ) =ᶠ[𝓝 y] fun _ => (1:ℝ) := h₁.filter_mono (nhds_le_nhdsSet hy)
  exact ⟨he.eq_of_nhds, by rw [he.fderiv_eq]; simp⟩

theorem coverGraph (d : CoreBound μ P) (g : VolumeAtlas μ P)
    (p : ChartFrame P x) {K : Set Chart3} (hk : IsCompact K)
    (hs : K ⊆ (chartAt Chart3 x).target) (z : ↥(energySpace μ P)) :
    ∃ u : Sq ℝ, ∃ G : Sq Cov, Graph u G ∧
      ∀ᵐ y ∂volume, y ∈ K → u y = d.values z ((chartAt Chart3 x).symm y) ∧ G y = p.form z y := by
  obtain ⟨η,hη,hc,ht,_,he⟩ := plateauCutoff hk (chartAt Chart3 x).open_target hs
  obtain ⟨v,J,hJ,ha⟩ := localizedGraph d g p η (hη.of_le (by norm_num)) hc ht z
  refine ⟨v,J,hJ,?_⟩
  filter_upwards [ha] with y hy h
  rw [hy.1,hy.2,(he y h).1,(he y h).2,one_smul,smul_zero,add_zero,one_mul]
  exact ⟨rfl,rfl⟩

def cutOperator (g : VolumeAtlas μ P) (p : ChartFrame P x) (c : Compression)
    (χ : Chart3 → ℝ) (y : Chart3) (Y : ℝ) (l : Cov) : Flux :=
  (g.σ x y * χ y) • graphFlux c p y Y l

omit [T2Space M] [IsFiniteMeasureOnCompacts μ] [BorelSpace M] [IsManifold 𝓘(ℝ, Chart3) 1 M] in
set_option maxHeartbeats 600000 in
private theorem principalUpper (g : VolumeAtlas μ P) (p : ChartFrame P x)
    (c : Compression) (χ : Chart3 → ℝ) (y : Chart3) (Y : ℝ) (l r : Cov) :
    ‖cutOperator g p c χ y Y l - cutOperator g p c χ y Y r‖ ≤
       (g.σ x y * c.profile.L * ‖p.enc y‖^2) * ‖χ y • (l-r)‖ := by
  let v := c.profile.flux Y (p.enc y l) - c.profile.flux Y (p.enc y r)
  have hpos := zero_le_one.trans c.profile.upperOne
  have hi := g.sign x y
  refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) ?_
  intro q
  have he : (cutOperator g p c χ y Y l - cutOperator g p c χ y Y r) q =
      g.σ x y * χ y * inner ℝ v (p.enc y q) := by
    simp only [cutOperator,graphFlux,sub_apply,smul_apply,smul_eq_mul,
      ContinuousLinearMap.comp_apply,innerSL_apply_apply,v,inner_sub_left,mul_sub]
  have hl : ‖v‖ ≤ c.profile.L * (‖p.enc y‖ * ‖l-r‖) := by
    have h := (sq_le_sq₀ (norm_nonneg v) (mul_nonneg hpos (norm_nonneg (p.enc y l - p.enc y r)))).mp
      (by rw [mul_pow]; exact (c.profile.fluxBounds Y (p.enc y l) (p.enc y r)).2)
    refine h.trans (mul_le_mul_of_nonneg_left ?_ hpos)
    rw [← map_sub]
    exact (p.enc y).le_opNorm _
  rw [he, Real.norm_eq_abs,abs_mul,abs_mul,abs_of_nonneg hi,norm_smul,Real.norm_eq_abs]
  refine (mul_le_mul_of_nonneg_left ((abs_real_inner_le_norm _ _).trans
    (mul_le_mul hl ((p.enc y).le_opNorm q) (norm_nonneg _) (by positivity))) (by positivity)).trans_eq ?_
  ring

omit [T2Space M] [IsFiniteMeasureOnCompacts μ] [BorelSpace M] in
set_option maxHeartbeats 1000000 in
theorem cutFluxOfChange (g : VolumeAtlas μ P) (p : ChartFrame P x)
    (hχ : ContDiff ℝ 2 χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ (chartAt Chart3 x).target)
    (hchange : ∃ L : ℝ, ∀ x' y t s l,
      ‖cutOperator g p c χ y t l - cutOperator g p c χ x' s l‖ ≤
        L * (|t-s| + ‖y-x'‖ * ‖l‖)) :
    ∃ a : CutFlux χ, a.F = cutOperator g p c χ := by
  obtain ⟨D,hD,hd,he,hf⟩ := cutoffBounds χ hχ hc
  obtain ⟨S,hS⟩ := IsCompact.exists_bound_of_continuousOn hc ((g.densityCont x).mono hs)
  obtain ⟨B,hB⟩ := p.encBound _ hc hs
  obtain ⟨C,hC⟩ := hchange
  obtain ⟨R,hR,h⟩ := p.energyComparison g _ hc hs
  let L := max D (max C (S*c.profile.L*B^2))
  have hdL : D ≤ L := le_max_left _ _
  have hcL : C ≤ L := (le_max_left _ _).trans (le_max_right _ _)
  have hl : S*c.profile.L*B^2 ≤ L := (le_max_right _ _).trans (le_max_right _ _)
  have hm := c.profile.positive
  refine ⟨{ F := cutOperator g p c χ
            m := c.profile.m / R
            L := L
            pos := div_pos hm hR
            nonneg := hD.trans hdL
            cutoff := fun y z => (hd y z).trans (mul_le_mul_of_nonneg_right hdL (norm_nonneg _))
            slope := fun y => (he y).trans hdL
            smooth := fun y z => (hf y z).trans (mul_le_mul_of_nonneg_right hdL (norm_nonneg _))
            first := ?_
            second := ?_
            change := fun y z t s l => (hC y z t s l).trans
              (mul_le_mul_of_nonneg_right hcL (by positivity)) },rfl⟩
  · intro y t l r
    by_cases hy : y ∈ tsupport χ
    · have hA := (c.profile.fluxBounds t (p.enc y l) (p.enc y r)).1
      have hi := g.sign x y
      have hw := mul_le_mul_of_nonneg_left (h y hy (l-r)) (div_pos hm hR).le
      rw [← mul_assoc, div_mul_cancel₀ _ hR.ne', map_sub] at hw
      have hu := mul_le_mul_of_nonneg_left hA hi
      rw [mul_left_comm] at hw
      have hx := mul_le_mul_of_nonneg_left (hw.trans hu) (sq_nonneg (χ y))
      simp only [cutOperator, graphFlux, sub_apply, smul_apply, smul_eq_mul,
        ContinuousLinearMap.comp_apply, map_smul, map_sub,innerSL_apply_apply,
        norm_smul, Real.norm_eq_abs, mul_pow,sq_abs]
      rw [inner_sub_left,inner_sub_right,inner_sub_right] at hx
      linarith only [hx]
    · have he' : χ y = 0 := notMem_support.mp (fun h => hy (subset_tsupport χ h))
      simp [he']
  · intro y t l r
    by_cases hy : y ∈ tsupport χ
    · have h₁ : g.σ x y ≤ S := (le_abs_self _).trans (hS _ hy)
      have h₂ := zero_le_one.trans c.profile.upperOne
      refine (principalUpper g p c χ y t l r).trans (mul_le_mul_of_nonneg_right
        (le_trans ?_ hl) (norm_nonneg _))
      exact mul_le_mul (mul_le_mul_of_nonneg_right h₁ h₂)
        (pow_le_pow_left₀ (norm_nonneg (p.enc y)) (hB y hy) 2) (sq_nonneg _)
        (mul_nonneg ((g.sign x y).trans h₁) h₂)
    · have he' : χ y = 0 := notMem_support.mp (fun h => hy (subset_tsupport χ h))
      simpa only [he',zero_smul,norm_zero, mul_zero] using principalUpper g p c χ y t l r

/-- Distributional second derivatives of the actual height on the
part of a chart where the cutoff equals one. -/
def LocalHessian (K : Set Chart3) (D : Chart3 → Cov) : Prop :=
  ∀ v w : Chart3, ∃ H : Sq ℝ, ∀ φ : Chart3 → ℝ,
    ContDiff ℝ 1 φ → HasCompactSupport φ → tsupport φ ⊆ K →
      (∫ y, H y * φ y) = -(∫ y, D y w * fderiv ℝ φ y v)

omit [IsManifold 𝓘(ℝ, Chart3) 1 M] [T2Space M] [BorelSpace M] [IsFiniteMeasureOnCompacts μ] in
theorem recoverHessian (K : Set Chart3) (D : Chart3 → Cov)
    (G : Sq Cov) (B : ℝ) (h : SecondDerivatives G B)
    (he : ∀ᵐ y ∂volume, y ∈ K → G y = D y) : LocalHessian K D := by
  intro v w
  obtain ⟨H,_,hf⟩ := h v w
  refine ⟨H,?_⟩
  intro φ hφ hc hs
  refine (hf φ hφ hc).trans (congrArg Neg.neg (integral_congr_ae ?_))
  filter_upwards [he] with y hy
  by_cases hk : y ∈ K
  · rw [hy hk]
  · rw [chartDerivativeOffSupport _ _ (fun h => hk (hs h))]
    simp

set_option maxHeartbeats 2400000 in
/-- Local H² from the chart equations. The remaining coefficient
estimate concerns only spatial and scalar variation of the specified
flux, uniformly for every frozen covector. -/
theorem chartHessian (z : ↥(energySpace μ P)) (h : Heights d)
    (hχ : ContDiff ℝ 2 χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ (chartAt Chart3 x).target)
    (hh : b.ChartSystem f p (g.σ x)
      (fun y => 1 + d.values z ((chartAt Chart3 x).symm y))
      (fun y => heightObservation d.values h ((chartAt Chart3 x).symm y))
      (p.form z) (p.form (heightScalar d.values h)))
    (hchange : ∃ L : ℝ, ∀ x' y t s l,
      ‖cutOperator g p c χ y t l - cutOperator g p c χ x' s l‖ ≤
        L * (|t-s| + ‖y-x'‖ * ‖l‖))
    (K : Set Chart3) (hK : ∀ y ∈ K, χ y = 1 ∧ fderiv ℝ χ y = 0) :
    LocalHessian K (p.form (heightScalar d.values h)) := by
  obtain ⟨a,ha⟩ := cutFluxOfChange g p hχ hc hs hchange
  have hχ' : ContDiff ℝ 1 χ := hχ.of_le (by norm_num)
  let D := heightScalar d.values h
  obtain ⟨v,J,hv,hJ⟩ := coverGraph d g p hc hs D
  obtain ⟨z₀,Z,hz,hZ⟩ := coverGraph d g p hc hs z
  obtain ⟨w,G,hw,hG⟩ := localizedGraph d g p χ hχ' hc hs D
  obtain ⟨A,R,hA,he⟩ := localizeGraphEquation d g p b f z h hχ' hc hs hh
  have h₁ : ∀ᵐ y ∂volume, G y = localizedCov χ y (v y) (J y) := by
    filter_upwards [hJ,hG] with y hj hg
    rw [hg.2,localizedCov]
    by_cases hy : y ∈ tsupport χ
    · rw [(hj hy).1,(hj hy).2]
    · have hn : χ y = 0 := notMem_support.mp (fun h => hy (subset_tsupport χ h))
      simp [hn, chartDerivativeOffSupport χ y hy]
  have h₂ : ∀ᵐ y ∂volume, A y = a.F y (1+z₀ y) (J y) := by
    filter_upwards [he,hJ,hZ] with y hy hj ht
    ext l
    rw [hy,ha,cutOperator,smul_apply,smul_eq_mul]
    by_cases hk : y ∈ tsupport χ
    · rw [(hj hk).2,(ht hk).1]
    · have hn : χ y = 0 := notMem_support.mp (fun h => hk (subset_tsupport χ h))
      simp [hn]
  obtain ⟨B,_,hd⟩ := a.secondDerivatives v z₀ w J Z G hv hz hw A R hA h₁ h₂
  apply recoverHessian K _ G B hd
  filter_upwards [hG] with y hg hy
  rw [hg.2,(hK y hy).1,(hK y hy).2,one_smul,smul_zero,add_zero]

/-- The coordinate metric comes from a C¹ local orthonormal frame.
Only the Gram form is required to agree with the original frame.
The latter can change discontinuously from one chart to another. -/
structure RegularMetric (g : VolumeAtlas μ P) (p : ChartFrame P x) where
  smoothDensity : ContDiffOn ℝ 1 (g.σ x) (chartAt Chart3 x).target
  E : Chart3 → Cov →L[ℝ] W
  smooth : ContDiffOn ℝ 1 E (chartAt Chart3 x).target
  same : ∀ y ∈ (chartAt Chart3 x).target, ∀ l r,
    inner ℝ (p.enc y l) (p.enc y r) = inner ℝ (E y l) (E y r)

omit [T2Space M] [IsFiniteMeasureOnCompacts μ] [BorelSpace M] [IsManifold 𝓘(ℝ, Chart3) 1 M] in
set_option maxHeartbeats 1000000 in
theorem regularExtension (a : RegularMetric g p) (hχ : ContDiff ℝ 2 χ)
    (hc : HasCompactSupport χ) (hs : tsupport χ ⊆ (chartAt Chart3 x).target) :
    ∃ (w : Chart3 → ℝ) (E : Chart3 → Cov →L[ℝ] W) (L : ℝ), 0 ≤ L ∧
      (∀ y, ‖w y‖ ≤ L) ∧ (∀ y z, ‖w z-w y‖ ≤ L * ‖z-y‖) ∧
      (∀ y, ‖E y‖ ≤ L) ∧ (∀ y z, ‖E z-E y‖ ≤ L * ‖z-y‖) ∧
      ∀ (c : Compression) (y : Chart3) (t : ℝ) (l r : Cov),
        cutOperator g p c χ y t l r = w y * inner ℝ (c.profile.flux t (E y l)) (E y r) := by
  let e := chartAt Chart3 x
  obtain ⟨η,hη,hcη,hsη,_,heη⟩ := plateauCutoff hc e.open_target hs
  obtain ⟨_,_,C,hC,h₁,h₂⟩ := smoothExtension _ e.open_target χ (hχ.of_le (by norm_num))
    hc hs (g.σ x) a.smoothDensity
  obtain ⟨_,_,D,_,h₃,h₄⟩ := smoothExtension _ e.open_target η (hη.of_le (by norm_num))
    hcη hsη a.E a.smooth
  refine ⟨fun y => χ y • g.σ x y,fun y => η y • a.E y,max C D, hC.trans (le_max_left _ _),
    fun y => (h₁ y).trans (le_max_left _ _),
    fun y z => (h₂ y z).trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (norm_nonneg _)),
    fun y => (h₃ y).trans (le_max_right _ _),
    fun y z => (h₄ y z).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) (norm_nonneg _)),?_⟩
  intro c y t l r
  simp only [cutOperator,smul_apply,graphFlux,ContinuousLinearMap.comp_apply,
    innerSL_apply_apply,smul_eq_mul]
  by_cases hy : y ∈ tsupport χ
  · rw [(heη y hy).1,one_smul,one_smul,frameInvariant _ _ (a.same y (hs hy)) c.profile t l r,
      mul_comm (χ y)]
  · have hn : χ y = 0 := notMem_support.mp (fun h => hy (subset_tsupport χ h))
    simp [hn]

private theorem pairDerivative (c : Compression) (hp : c.LogSlope) (u w t : ℝ) :
    HasDerivAt (fun a => a * c.speed u a - a * c.speed w a)
      (c.radial u t - c.radial w t) t := by
  have h₁ (z : ℝ) : HasDerivAt (fun a => a * c.speed z a) (c.radial z t) t := by
    have ha := c.ratio_deriv hp z t
    simp only [div_eq_mul_inv] at ha
    exact ha
  exact (h₁ u).sub (h₁ w)

private theorem capDifference (c : Compression) (u w r : ℝ) :
    c.profile.avg u r*r - c.profile.avg w r*r =
    ∫ t in (0:ℝ)..r, c.θ t * (c.radial u t - c.radial w t) := by
  have hi (b : ℝ) : Continuous (c.profile.D b) :=
    c.profile.cont.comp (continuous_const.prodMk continuous_id)
  refine (congrArg₂ (· - ·) (c.profile.avg_eq u r) (c.profile.avg_eq w r)).trans ?_
  refine (intervalIntegral.integral_sub ((hi u).intervalIntegrable 0 r)
    ((hi w).intervalIntegrable 0 r)).symm.trans ?_
  apply intervalIntegral.integral_congr
  intro t _
  change c.capped u t - c.capped w t = c.θ t * (c.radial u t - c.radial w t)
  unfold Compression.capped
  ring

private theorem capRadius (c : Compression) (hp : c.LogSlope)
    (hθ : ContDiff ℝ 1 c.θ) (ht : AntitoneOn c.θ (Ici 0))
    (u w r : ℝ) (hr : 0 ≤ r) :
    |c.profile.avg u r * r - c.profile.avg w r * r| ≤ (c.P/c.y₀)*|u-w| := by
  have hh (b : ℝ) : Continuous (c.radial b) := by
    have hc := c.continuous_radial.comp (show Continuous (fun r : ℝ => (b,r)) from
      continuous_const.prodMk continuous_id)
    simp only [Function.comp_def,Function.uncurry] at hc
    exact hc
  have hl : 0 ≤ c.P/c.y₀ := div_nonneg ((c.hp 0).1.trans (c.hp 0).2) c.hy.le
  rw [capDifference c u w r]
  exact weightedPrimitive c.θ (fun t => t * c.speed u t - t * c.speed w t)
    (fun t => c.radial u t - c.radial w t) r (c.P/c.y₀*|u-w|) hr
    (mul_nonneg hl (abs_nonneg _)) hθ ht (c.core 0 le_rfl c.hK.le) (c.hθ r).1
    (fun t _ => pairDerivative c hp u w t) ((hh u).sub (hh w))
    (by rw [zero_mul,zero_mul,sub_self]) (fun t h => c.speedParameter hp u w t h.1)

/-- The capped graph flux inherits the parameter Lipschitz
constant of the original flux. The cutoff is nonincreasing and the
constant contribution to the radial derivative cancels in differences. -/
theorem cappedParameter (c : Compression) (hp : c.LogSlope)
    (hθ : ContDiff ℝ 1 c.θ) (ht : AntitoneOn c.θ (Ici 0))
    (y z : ℝ) (v : W) :
    ‖c.profile.flux y v - c.profile.flux z v‖ ≤ c.P / c.y₀ * |y-z| :=
  parameterOfRadius c.profile (L := c.P/c.y₀) (capRadius c hp hθ ht) y z v

omit [IsManifold 𝓘(ℝ, Chart3) 1 M] [T2Space M] [IsFiniteMeasureOnCompacts μ] [BorelSpace M] in
set_option maxHeartbeats 1100000 in
theorem coefficientBound (a : RegularMetric g p)
    (hp : c.LogSlope) (hθ : ContDiff ℝ 1 c.θ) (ht : AntitoneOn c.θ (Ici 0))
    (hχ : ContDiff ℝ 2 χ) (hc : HasCompactSupport χ)
    (hs : tsupport χ ⊆ (chartAt Chart3 x).target) :
    ∃ L : ℝ, ∀ x' y t s l,
      ‖cutOperator g p c χ y t l - cutOperator g p c χ x' s l‖ ≤
        L * (|t-s| + ‖y-x'‖ * ‖l‖) := by
  obtain ⟨w,E,D,hD,hw,hw',hE,hE',he⟩ := regularExtension g p a hχ hc hs
  let L := max D (c.P/c.y₀)
  have hd : D ≤ L := le_max_left _ _
  have hl : c.P/c.y₀ ≤ L := le_max_right _ _
  obtain ⟨B,hB,h⟩ := metricVariation c.profile w E L (hD.trans hd)
    (fun y => (hw y).trans hd)
    (fun y r => (hw' y r).trans (mul_le_mul_of_nonneg_right hd (norm_nonneg _)))
    (fun y => (hE y).trans hd)
    (fun y r => (hE' y r).trans (mul_le_mul_of_nonneg_right hd (norm_nonneg _)))
    (fun t s v => (cappedParameter c hp hθ ht t s v).trans
      (mul_le_mul_of_nonneg_right hl (abs_nonneg _)))
  refine ⟨B,?_⟩
  intro y y' t s l
  apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
  intro r
  rw [sub_apply,he,he,Real.norm_eq_abs]
  exact h y y' t s l r

set_option maxHeartbeats 1200000 in
/-- Local second derivatives of the height in every compact subdomain.
Only the geometric frame, smooth metric and the compression data
enter the bounds on the cutoff operator. -/
theorem heightHessian (a : RegularMetric g p)
    (hp : c.LogSlope) (hθ : ContDiff ℝ 1 c.θ) (ht : AntitoneOn c.θ (Ici 0))
    (z : ↥(energySpace μ P)) (h : Heights d)
    (hh : b.ChartSystem f p (g.σ x)
      (fun y => 1 + d.values z ((chartAt Chart3 x).symm y))
      (fun y => heightObservation d.values h ((chartAt Chart3 x).symm y))
      (p.form z) (p.form (heightScalar d.values h)))
    (K : Set Chart3) (hk : IsCompact K) (hs : K ⊆ (chartAt Chart3 x).target) :
    LocalHessian K (p.form (heightScalar d.values h)) := by
  obtain ⟨η,hη,hc,hsub,_,he⟩ := plateauCutoff hk (chartAt Chart3 x).open_target hs
  exact chartHessian d g p b f z h hη hc hsub hh
    (coefficientBound g p a hp hθ ht hη hc hsub) K he

omit [IsFiniteMeasureOnCompacts μ] in
set_option maxHeartbeats 1200000 in
/-- A single bounded weak pair with an L² height Hessian on compact
subsets of all charts. No extra differentiability of the unknowns
is included among the inputs. -/
theorem boundedSecondChartPair [CompleteSpace W] [PreconnectedSpace M]
    (a : LocalGeometry μ P) (r : EuclideanEnd μ P) (q : ∀ y, ChartFrame P y)
    (reg : ∀ y, RegularMetric (a.atlas r) (q y))
    (hp : c.LogSlope) (hθ : ContDiff ℝ 1 c.θ) (ht : AntitoneOn c.θ (Ici 0))
    (L : ℝ) (hL : 0 ≤ L) (hf : ∀ t, b.forcing t ∈ Icc 0 L) (hζ : ∀ t, 0 ≤ b.ζ t) :
    let d₀ := a.bound r
    ∃ (z : ↥(energySpace μ P)) (h : Heights d₀),
      (∀ᵐ t ∂μ, 1 + d₀.values z t ∈ Icc (0 : ℝ)
        (supBound d₀.C ((d₀.C * ‖z‖)^6) (b.supConstant c L))) ∧
      (∀ y : M, b.ChartSystem f (q y) (a.σ y)
        (fun u => 1 + d₀.values z ((chartAt Chart3 y).symm u))
        (fun u => heightObservation d₀.values h ((chartAt Chart3 y).symm u))
        ((q y).form z) ((q y).form (heightScalar d₀.values h))) ∧
      (∀ (y : M) (K : Set Chart3), IsCompact K → K ⊆ (chartAt Chart3 y).target →
         LocalHessian K ((q y).form (heightScalar d₀.values h))) := by
  intro d₀
  let _ := a.finite
  obtain ⟨z,h,hb,he⟩ := b.boundedChartPair f a r q L hL hf hζ
  exact ⟨z,h,hb,he, fun y => heightHessian d₀ (a.atlas r) (q y) b f
    (reg y) hp hθ ht z h (he y)⟩

end
end Penrose.Flat

namespace Penrose.Decay
open Set Filter Penrose.FixedPoint
open scoped Topology
noncomputable section

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]

/-- Subtract the solution with zero boundary values. S is the closed
space of gradients of the zero-boundary tests, and the RHS estimate
is in their energy dual norm. -/
theorem replacement (S : Submodule ℝ H) (hs : IsClosed (S : Set H))
    (A : H →L[ℝ] H) (u : H) {m F : ℝ} (hm : 0 < m) (hf : 0 ≤ F)
    (ha : ∀ w : S, m * ‖w‖^2 ≤ inner ℝ (A w.val) w.val)
    (hl : ∀ w : S, inner ℝ (A u) w.val ≤ F * ‖w‖) :
    ∃ v : H, u-v ∈ S ∧ ‖u-v‖ ≤ F/m ∧ ∀ w : S, inner ℝ (A v) w.val = 0 := by
  let _ : CompleteSpace S := hs.isComplete.completeSpace_coe
  let J := S.subtypeL
  let B := J.adjoint.comp (A.comp J)
  have he (w : S) : m * ‖w‖^2 ≤ inner ℝ (B w) w := by
    simp only [B,ContinuousLinearMap.comp_apply,ContinuousLinearMap.adjoint_inner_left]
    exact ha w
  obtain ⟨L,hL⟩ := coerciveEquiv B hm he
  let x := L.symm (J.adjoint (A u))
  have hx : B x = J.adjoint (A u) := by rw [← hL, show x = _ from rfl,L.apply_symm_apply]
  have hj (w : S) : inner ℝ (A x.val) w.val = inner ℝ (A u) w.val := by
    have h := congrArg (fun b : S => inner ℝ b w) hx
    simp only [B, ContinuousLinearMap.comp_apply, ContinuousLinearMap.adjoint_inner_left] at h
    exact h
  refine ⟨u - x.val,by rw [sub_sub_cancel]; exact x.property,?_,?_⟩
  · rw [sub_sub_cancel,Submodule.norm_coe]
    have hb := (ha x).trans ((hj x).le.trans (hl x))
    rcases (norm_nonneg x).eq_or_lt with h|h
    · rw [← h]
      exact div_nonneg hf hm.le
    rw [le_div_iff₀ hm,mul_comm]
    apply le_of_mul_le_mul_right _ h
    rwa [mul_assoc, ← sq]
  · intro w
    rw [map_sub,inner_sub_left,hj,sub_self]

/-- Transfer a homogeneous interior energy estimate to the full
equation without assuming any smallness of its lower order fields. -/
theorem comparison (S : Submodule ℝ H) (hs : IsClosed (S : Set H))
    (A P Q : H →L[ℝ] H) (u : H) {m F C : ℝ} (hm : 0 < m) (hf : 0 ≤ F) (hc : 0 ≤ C)
    (ha : ∀ w : S, m * ‖w‖^2 ≤ inner ℝ (A w.val) w.val)
    (hl : ∀ w : S, inner ℝ (A u) w.val ≤ F * ‖w‖)
    (hP : ∀ w, ‖P w‖ ≤ ‖w‖) (hQ : ∀ w, ‖Q w‖ ≤ ‖w‖)
    (hom : ∀ v, u-v ∈ S → (∀ w : S, inner ℝ (A v) w.val = 0) → ‖P v‖ ≤ C * ‖Q v‖) :
    ‖P u‖ ≤ C * ‖Q u‖ + (C+1)*(F/m) := by
  obtain ⟨v,hmem,he,hv⟩ := replacement S hs A u hm hf ha hl
  have hu : ‖P u‖ ≤ ‖P v‖ + F/m := by
    have h := (hP (u-v)).trans he
    rw [map_sub] at h
    linarith only [h,norm_sub_norm_le (P u) (P v)]
  have hw : ‖Q v‖ ≤ ‖Q u‖ + F/m := by
    have h := (hQ (u-v)).trans he
    rw [map_sub,norm_sub_rev] at h
    linarith only [h,norm_sub_norm_le (Q v) (Q u)]
  linarith only [hu,hom v hmem hv,mul_le_mul_of_nonneg_left hw hc]

private theorem contraction {a p C : ℝ} (ha : p < a) :
    ∃ t : ℝ, 0 < t ∧ t < 1 ∧ C*t^a ≤ t^p/2 := by
  have hp := sub_pos.mpr ha
  have h : Tendsto (fun t : ℝ => C * t^(a-p)) (𝓝[>] (0:ℝ)) (𝓝 0) := by
    have h₁ := Real.continuousAt_rpow_const 0 (a-p) (Or.inr hp.le)
    simpa only [Real.zero_rpow hp.ne',mul_zero] using
      (tendsto_nhdsWithin_of_tendsto_nhds (s := Ioi 0) h₁.tendsto).const_mul C
  obtain ⟨t,ht,ht',hh⟩ := (eventually_mem_nhdsWithin.and
    ((tendsto_nhdsWithin_of_tendsto_nhds (s := Ioi 0)
        (continuous_id.tendsto (0:ℝ))).eventually (gt_mem_nhds zero_lt_one) |>.and
      (h.eventually (gt_mem_nhds (by norm_num : (0:ℝ) < 1/2))))).exists
  change 0 < t at ht
  change C * t^(a-p) < 1/2 at hh
  rw [Real.rpow_sub ht,← mul_div_assoc,div_lt_iff₀ (Real.rpow_pos_of_pos ht _)] at hh
  exact ⟨t,ht,ht',by linarith only [hh]⟩

set_option maxHeartbeats 1000000 in
/-- A common power-decay constant for an entire family of centers.
E denotes the L² norm of the gradient, before squaring. -/
theorem scaleIteration {a b p C D N : ℝ} (hp : 0 < p) (ha : p < a) (hb : p ≤ b)
    (_hc : 0 ≤ C) (hd : 0 ≤ D) (hn : 0 ≤ N) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ E : ℝ → ℝ, (∀ r ∈ Ioc (0:ℝ) 1, 0 ≤ E r) →
      MonotoneOn E (Ioc 0 1) → E 1 ≤ N →
      (∀ r ∈ Ioc (0:ℝ) 1, ∀ t ∈ Ioo (0:ℝ) 1,
        E (t*r) ≤ C*t^a * E r + D*r^b) →
      ∀ r ∈ Ioc (0:ℝ) 1, E r ≤ B*r^p := by
  obtain ⟨t,ht,ht',hsmall⟩ := contraction (C := C) ha
  let A := N + 2*D/t^p
  have htp := Real.rpow_pos_of_pos ht p
  have hA : 0 ≤ A := by unfold A; positivity
  have hD : 2*D ≤ A*t^p := by
    unfold A
    rw [add_mul,div_mul_cancel₀ _ htp.ne']
    exact le_add_of_nonneg_left (mul_nonneg hn htp.le)
  refine ⟨A/t^p,div_nonneg hA htp.le,?_⟩
  intro E he hm h₁ hstep
  have hmem (i : ℕ) : t^i ∈ Ioc (0:ℝ) 1 :=
    ⟨pow_pos ht i,pow_le_one₀ ht.le ht'.le⟩
  have hi (i : ℕ) : E (t^i) ≤ A*(t^i)^p := by
    induction i with
    | zero =>
      simp only [pow_zero,Real.one_rpow,mul_one]
      exact h₁.trans (le_add_of_nonneg_right (by positivity))
    | succ i ih =>
      rw [pow_succ']
      have hpow := Real.rpow_le_rpow_of_exponent_ge (hmem i).1 (hmem i).2 hb
      refine (hstep _ (hmem i) t ⟨ht,ht'⟩).trans ?_
      rw [Real.mul_rpow ht.le (hmem i).1.le]
      have hfm := mul_le_mul hsmall ih (he _ (hmem i)) (by positivity)
      have hsm := mul_le_mul_of_nonneg_left hpow hd
      linarith only [hfm,hsm,mul_le_mul_of_nonneg_right hD
        (Real.rpow_nonneg (hmem i).1.le p)]
  intro r hr
  obtain ⟨i,hg,hl⟩ := exists_nat_pow_near_of_lt_one hr.1 hr.2 ht ht'
  have hh := Real.rpow_le_rpow (hmem (i+1)).1.le hg.le hp.le
  rw [pow_succ', Real.mul_rpow ht.le (hmem i).1.le] at hh
  calc
    E r ≤ E (t^i) := hm hr (hmem i) hl
    _ ≤ A*(t^i)^p := hi i
    _ = A / t^p * (t^p * (t^i)^p) := by rw [← mul_assoc,div_mul_cancel₀ _ htp.ne']
    _ ≤ A / t^p * r^p := mul_le_mul_of_nonneg_left hh (div_nonneg hA htp.le)

set_option maxHeartbeats 1000000 in
/-- Scale-transfer theorem. At each radius use the closed test
subspace of gradients supported on that ball. The decay premise
applies only to solutions of the homogeneous equation. -/
theorem transfer {a b p m C D N : ℝ} (hp : 0 < p) (ha : p < a) (hb : p ≤ b)
    (hm : 0 < m) (hc : 0 ≤ C) (hd : 0 ≤ D) (hn : 0 ≤ N) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ (A : H →L[ℝ] H) (u : H)
      (P : ℝ → H →L[ℝ] H) (S : ℝ → Submodule ℝ H),
      (∀ r ∈ Ioc (0:ℝ) 1, IsClosed (S r : Set H)) →
      (∀ r ∈ Ioc (0:ℝ) 1, ∀ z, ‖P r z‖ ≤ ‖z‖) →
      MonotoneOn (fun r => ‖P r u‖) (Ioc 0 1) → ‖P 1 u‖ ≤ N →
      (∀ r ∈ Ioc (0:ℝ) 1, ∀ w : S r, m * ‖w‖^2 ≤ inner ℝ (A w.val) w.val) →
      (∀ r ∈ Ioc (0:ℝ) 1, ∀ w : S r, inner ℝ (A u) w.val ≤ D*r^b * ‖w‖) →
      (∀ r ∈ Ioc (0:ℝ) 1, ∀ t ∈ Ioo (0:ℝ) 1, ∀ v, u-v ∈ S r →
        (∀ w : S r, inner ℝ (A v) w.val = 0) → ‖P (t*r) v‖ ≤ C*t^a * ‖P r v‖) →
      ∀ r ∈ Ioc (0:ℝ) 1, ‖P r u‖ ≤ B*r^p := by
  obtain ⟨B,hB,h⟩ := scaleIteration hp ha hb hc
    (show 0 ≤ (C+1)*(D/m) by positivity) hn
  refine ⟨B,hB,?_⟩
  intro A u P S hs hP hmono hU hell hload hscale
  refine h (fun r => ‖P r u‖) (fun _ _ => norm_nonneg _) hmono hU ?_
  intro r hr t ht
  have htr : t*r ∈ Ioc (0:ℝ) 1 :=
    ⟨mul_pos ht.1 hr.1, (mul_le_of_le_one_left hr.1.le ht.2.le).trans hr.2⟩
  have h₀ := mul_nonneg hd (Real.rpow_nonneg hr.1.le b)
  have h₁ := mul_nonneg hc (Real.rpow_nonneg ht.1.le a)
  have hi := comparison (S r) (hs r hr) A (P (t*r)) (P r) u hm h₀ h₁
    (hell r hr) (hload r hr) (hP (t*r) htr) (hP r hr) (hscale r hr t ht)
  have hx : C*t^a ≤ C := mul_le_of_le_one_right hc (Real.rpow_le_one ht.1.le ht.2.le (hp.trans ha).le)
  refine hi.trans (add_le_add le_rfl ?_)
  rw [mul_assoc (C+1), div_mul_eq_mul_div]
  exact mul_le_mul_of_nonneg_right (add_le_add hx le_rfl) (div_nonneg h₀ hm.le)

open MeasureTheory Metric

def ballMean (f : Chart3 → ℝ) (x : Chart3) (r : ℝ) : ℝ :=
  ⨍ y in closedBall x r, f y ∂volume

theorem ballVol (x : Chart3) {r : ℝ} (hr : 0 < r) :
    volume.real (closedBall x r) = (2*r)^3 := by
  rw [measureReal_def, Real.volume_pi_closedBall _ hr.le, Fintype.card_fin,
    ENNReal.toReal_ofReal (by positivity)]

/-- Compare a half-scale ball, even one with a displaced center,
to the mean on the larger ball. -/
theorem innerMean (f : Chart3 → ℝ) (hf : LocallyIntegrable f volume)
    (x y : Chart3) {r E : ℝ} (hr : 0 < r) (hd : dist y x ≤ r)
    (h : (∫ z in closedBall x (2*r), |f z - ballMean f x (2*r)|) ≤
      volume.real (closedBall x (2*r)) * E) :
    dist (ballMean f y r) (ballMean f x (2*r)) ≤ 8*E := by
  let b := ballMean f x (2*r)
  let U := closedBall x (2*r)
  let V := closedBall y r
  have hsub : V ⊆ U := closedBall_subset_closedBall' (by linarith)
  have hk : IsCompact U := isCompact_closedBall _ _
  have hi : IntegrableOn (fun z => f z - b) U volume :=
    (hf.integrableOn_isCompact hk).sub (integrableOn_const hk.measure_lt_top.ne)
  have hj := setIntegral_mono_set hi.norm (Eventually.of_forall fun _ => norm_nonneg _)
    (Eventually.of_forall fun _ h => hsub h)
  have h₁ : ‖∫ t in V, f t - b‖ ≤ volume.real U * E := by
    refine (norm_integral_le_integral_norm _).trans (hj.trans ?_)
    simpa only [Real.norm_eq_abs,b,U] using h
  have hv := isCompact_closedBall y r
  have hval : ∫ t in V, f t - b = volume.real V * (ballMean f y r - b) := by
    have hpos : 0 < volume.real V := by unfold V; rw [ballVol y hr]; positivity
    rw [integral_sub (hf.integrableOn_isCompact hv) (integrableOn_const hv.measure_lt_top.ne),
      setIntegral_const, smul_eq_mul, ballMean,setAverage_eq,smul_eq_mul,mul_sub]
    rw [← mul_assoc, mul_inv_cancel₀ hpos.ne',one_mul]
  rw [hval,Real.norm_eq_abs,abs_mul,abs_of_nonneg (show 0 ≤ volume.real V from ENNReal.toReal_nonneg)] at h₁
  change volume.real (closedBall y r) * |ballMean f y r - b| ≤
    volume.real (closedBall x (2*r)) * E at h₁
  rw [ballVol y hr, ballVol x (by positivity)] at h₁
  rw [Real.dist_eq]
  apply le_of_mul_le_mul_left _ (by positivity : 0 < (2*r)^3)
  exact h₁.trans_eq (by ring)

theorem dyadicLimit (f : Chart3 → ℝ) (hf : LocallyIntegrable f volume) :
    ∀ᵐ x ∂volume, Tendsto (fun i : ℕ => ballMean f x ((1/2 : ℝ)^i)) atTop (𝓝 (f x)) := by
  have ht : Tendsto (fun i : ℕ => (1/2 : ℝ)^i) atTop (𝓝[>] 0) :=
    tendsto_nhdsWithin_iff.mpr ⟨tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num),
      Eventually.of_forall fun i => show 0 < (1/2:ℝ)^i from by positivity⟩
  filter_upwards [IsUnifLocDoublingMeasure.ae_tendsto_average.{0,0,0} volume hf 1] with x hx
  exact hx (fun _ => x) _ ht (Eventually.of_forall fun i =>
    mem_closedBall.mpr (by rw [dist_self]; positivity))

set_option maxHeartbeats 800000 in
/-- A three-dimensional mean oscillation estimate produces a single
Hölder representative at every center, including the null exceptional
set of Lebesgue differentiation. Radii are normalized to at most two. -/
theorem representative (f : Chart3 → ℝ) (hf : LocallyIntegrable f volume)
    (U : Set Chart3) (p D : ℝ) (hp : 0 < p) (hD : 0 ≤ D)
    (ho : ∀ x ∈ U, ∀ r ∈ Ioc (0:ℝ) 2,
      (∫ z in closedBall x r, |f z - ballMean f x r|) ≤
        volume.real (closedBall x r) * (D*r^p)) :
    ∃ (u : Chart3 → ℝ) (B : ℝ), 0 ≤ B ∧
      (∀ᵐ x ∂volume, x ∈ U → u x = f x) ∧
      ∀ x ∈ U, ∀ y ∈ U, dist x y ≤ 1 → |u x - u y| ≤ B*(dist x y)^p := by
  classical
  let q := (1/2:ℝ)^p
  have hq : q < 1 := Real.rpow_lt_one (by norm_num) (by norm_num) hp
  let r := fun n : ℕ => (1/2:ℝ)^n
  let A := fun x n => ballMean f x (r n)
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  have hr' (n : ℕ) : r n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have hi (n : ℕ) : (r n)^p = q^n := by
    rw [show q = (1/2:ℝ)^p from rfl, ← Real.rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 1/2),
      mul_comm, Real.rpow_natCast_mul (by norm_num : (0:ℝ) ≤ 1/2)]
  have hs (x : Chart3) (hx : x ∈ U) (n : ℕ) :
      dist (A x n) (A x (n+1)) ≤ 8*D*q^n := by
    have ht : 2*r (n+1) = r n := by unfold r; rw [pow_succ]; ring
    have hh := innerMean f hf x x (hr (n+1)) (by rw [dist_self]; exact (hr _).le)
      (ho x hx _ ⟨by rw [ht]; exact hr _,by rw [ht]; linarith [hr' n]⟩)
    unfold A
    rw [ht,hi,dist_comm] at hh
    exact hh.trans_eq (by ring)
  have hc (x : Chart3) : ∃ t : ℝ, x ∈ U → Tendsto (A x) atTop (𝓝 t) := by
    by_cases hx : x ∈ U
    · obtain ⟨a,ha⟩ := cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric q (8*D) hq (hs x hx))
      exact ⟨a,fun _ => ha⟩
    exact ⟨0,fun hy => False.elim (hx hy)⟩
  choose u hu using hc
  let T := 8*D / (1-q)
  let L := 2*T + 16*D*(2:ℝ)^p
  have ht : 0 < 1-q := sub_pos.mpr hq
  have hl : 0 ≤ L := by unfold L T; positivity
  refine ⟨u,L*(2:ℝ)^p,by positivity,?_,?_⟩
  · filter_upwards [dyadicLimit f hf] with x hx h
    exact tendsto_nhds_unique (hu x h) hx
  have herr (x : Chart3) (hx : x ∈ U) (n : ℕ) : dist (A x n) (u x) ≤ T*(r n)^p := by
    have h := dist_le_of_le_geometric_of_tendsto q (8*D) hq (hs x hx) (hu x hx) n
    rw [hi]
    exact h.trans_eq (by unfold T; ring)
  intro x hx y hy hxy
  by_cases h : x = y
  · subst y
    rw [sub_self,abs_zero]
    positivity
  obtain ⟨n,hn,hN⟩ := exists_nat_pow_near_of_lt_one (dist_pos.mpr h) hxy
    (by norm_num : (0:ℝ) < 1/2) (by norm_num)
  have hb := ho x hx (2*r n) ⟨by linarith [hr n],by linarith [hr' n]⟩
  have h₁ := innerMean f hf x x (hr n) (by rw [dist_self]; exact (hr _).le) hb
  have h₂ := innerMean f hf x y (hr n) (by rw [dist_comm]; exact hN) hb
  have hd : r n ≤ 2*dist x y := by
    rw [pow_succ] at hn
    unfold r
    linarith
  have h₃ : dist (u x) (u y) ≤ L*(r n)^p := by
    let m := ballMean f x (2*r n)
    rw [Real.mul_rpow (by norm_num : (0:ℝ) ≤ 2) (hr n).le] at h₁ h₂
    have he := herr x hx n
    have he' := herr y hy n
    rw [dist_comm] at he
    rw [dist_comm] at h₂
    unfold L
    dsimp only [A,m] at *
    linarith only [he,he',h₁,h₂,dist_triangle (u x) (ballMean f x (r n)) (u y),
      dist_triangle (ballMean f x (r n)) (ballMean f x (2*r n)) (u y),
      dist_triangle (ballMean f x (2*r n)) (ballMean f y (r n)) (u y)]
  rw [← Real.dist_eq,mul_assoc,← Real.mul_rpow (by norm_num) dist_nonneg]
  exact h₃.trans (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (hr n).le hd hp.le) hl)

/-- One comparison criterion for the scalar and each differentiated
height equation. P x r restricts a gradient to the ball of radius
2r. S x r consists of gradients of zero-boundary tests on that ball.
The two analytic inputs are the energy decay of homogeneous
replacements and the local Poincaré estimate. -/
theorem holderFromHomogeneous (f : Chart3 → ℝ) (hf : LocallyIntegrable f volume)
    (U : Set Chart3) (A : H →L[ℝ] H) (u : H) (P : Chart3 → ℝ → H →L[ℝ] H)
    (S : Chart3 → ℝ → Submodule ℝ H)
    {α β γ m C D N K : ℝ} (hp : 0 < α) (hβ : α ≤ β) (hγ : α < γ)
    (hm : 0 < m) (hc : 0 ≤ C) (hd : 0 ≤ D) (hn : 0 ≤ N) (hk : 0 ≤ K)
    (hs : ∀ x ∈ U, ∀ r ∈ Ioc (0:ℝ) 1, IsClosed (S x r : Set H))
    (hP : ∀ x ∈ U, ∀ r ∈ Ioc (0:ℝ) 1, ∀ z, ‖P x r z‖ ≤ ‖z‖)
    (hmono : ∀ x ∈ U, MonotoneOn (fun r => ‖P x r u‖) (Ioc 0 1))
    (hu : ∀ x ∈ U, ‖P x 1 u‖ ≤ N)
    (hell : ∀ x ∈ U, ∀ r ∈ Ioc (0:ℝ) 1, ∀ w : S x r, m * ‖w‖^2 ≤ inner ℝ (A w.val) w.val)
    (hload : ∀ x ∈ U, ∀ r ∈ Ioc (0:ℝ) 1, ∀ w : S x r,
      inner ℝ (A u) w.val ≤ D*r^(1/2+β) * ‖w‖)
    (hscale : ∀ x ∈ U, ∀ r ∈ Ioc (0:ℝ) 1, ∀ t ∈ Ioo (0:ℝ) 1, ∀ v, u-v ∈ S x r →
      (∀ w : S x r, inner ℝ (A v) w.val = 0) →
        ‖P x (t*r) v‖ ≤ C*t^(1/2+γ) * ‖P x r v‖)
    (hmean : ∀ x ∈ U, ∀ r ∈ Ioc (0:ℝ) 1,
      (∫ z in closedBall x (2*r), |f z - ballMean f x (2*r)|) ≤
        volume.real (closedBall x (2*r)) * (K * ‖P x r u‖ / r^(1/2 : ℝ))) :
    ∃ B : ℝ, 0 ≤ B ∧ (∀ x ∈ U, ∀ r ∈ Ioc (0:ℝ) 1, ‖P x r u‖ ≤ B*r^(1/2+α)) ∧
    ∃ (g : Chart3 → ℝ) (L : ℝ), 0 ≤ L ∧ (∀ᵐ x ∂volume, x ∈ U → g x = f x) ∧
      ∀ x ∈ U, ∀ y ∈ U, dist x y ≤ 1 → |g x - g y| ≤ L*(dist x y)^α := by
  obtain ⟨B,hB,h⟩ := transfer (H := H) (p := 1/2+α) (a := 1/2+γ) (b := 1/2+β)
    (by linarith) (by linarith) (by linarith) hm hc hd hn
  have he (x) (hx : x ∈ U) := h A u (P x) (S x) (hs x hx) (hP x hx)
    (hmono x hx) (hu x hx) (hell x hx) (hload x hx) (hscale x hx)
  refine ⟨B,hB,he,representative f hf U α (K*B) hp (mul_nonneg hk hB) ?_⟩
  intro x hx s hₛ
  let r := s/2
  have hr : r ∈ Ioc (0:ℝ) 1 := ⟨by unfold r; linarith [hₛ.1],by unfold r; linarith [hₛ.2]⟩
  have ht := hmean x hx r hr
  rw [show 2*r = s by unfold r; ring] at ht
  refine ht.trans (mul_le_mul_of_nonneg_left ?_ ENNReal.toReal_nonneg)
  have hpos := Real.rpow_pos_of_pos hr.1 (1/2:ℝ)
  calc
    _ ≤ K * (B * r^(1/2+α)) / r^(1/2 : ℝ) :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (he x hx r hr) hk) hpos.le
    _ = K*B*r^α := by rw [Real.rpow_add hr.1]; field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow hr.1.le (by unfold r; linarith [hₛ.1]) hp.le) (mul_nonneg hk hB)

end
end Penrose.Decay

open MeasureTheory Set Metric

namespace Penrose.Decay

private theorem shiftedSquare {Q : Set Chart3} [IsFiniteMeasure (volume.restrict Q)]
    {f : Chart3 → ℝ} (h₁ : IntegrableOn f Q) (h₂ : IntegrableOn (fun t => f t ^ 2) Q)
    (c : ℝ) :
    (∫ t in Q, (f t - c) ^ 2) =
      (∫ t in Q, f t ^ 2) - 2 * c * (∫ t in Q, f t) + volume.real Q * c ^ 2 := by
  have he (t : Chart3) : (f t - c) ^ 2 = f t ^ 2 - 2 * c * f t + c ^ 2 := by ring
  simp_rw [he]
  have hd : IntegrableOn (fun t => f t ^ 2 - 2 * c * f t) Q := h₂.sub (h₁.const_mul _)
  rw [integral_add hd (integrable_const (c ^ 2)),
    integral_sub h₂ (h₁.const_mul (2 * c)), integral_const_mul, setIntegral_const, smul_eq_mul]

theorem cubeVariance (f : Chart3 → ℝ) (hf : Continuous f) (x : Chart3) (r : ℝ) (hr : 0 < r) :
    let Q := closedBall x r
    volume.real Q * (∫ y in Q, (f y - ballMean f x r) ^ 2) ≤
      (∫ y in Q, ∫ u in Q, (f u - f y) ^ 2) := by
  let Q := closedBall x r
  let V := volume.real Q
  let m := ballMean f x r
  have hQ : IsCompact Q := isCompact_closedBall x r
  let : IsFiniteMeasure (volume.restrict Q) := isFiniteMeasure_restrict.mpr hQ.measure_lt_top.ne
  have hV : 0 < V := by
    change 0 < volume.real (closedBall x r)
    rw [ballVol x hr]
    positivity
  have hm : V * m = ∫ t in Q, f t := by
    dsimp only [m, ballMean]
    rw [setAverage_eq, smul_eq_mul]
    change V * (V⁻¹ * _) = _
    field_simp
    rfl
  have h₁ := ContinuousOn.integrableOn_compact (μ := volume) hQ hf.continuousOn
  have h₂ := ContinuousOn.integrableOn_compact (μ := volume) hQ (hf.pow 2).continuousOn
  have hshift (c : ℝ) := shiftedSquare h₁ h₂ c
  let S := ∫ u in Q, (f u - m) ^ 2
  have hS : 0 ≤ S := integral_nonneg fun t => sq_nonneg _
  have hexpand (y : Chart3) :
      (∫ u in Q, (f u - f y) ^ 2) = S + V * (f y - m) ^ 2 := by
    dsimp only [S]
    rw [hshift, hshift, ← hm]
    change _ - _ + V * _ = _ - _ + V * _ + _
    ring
  change V * (∫ y in Q, (f y - m) ^ 2) ≤ ∫ y in Q, ∫ u in Q, (f u - f y) ^ 2
  simp_rw [hexpand]
  have hint : IntegrableOn (fun y => (f y - m) ^ 2) Q :=
    ContinuousOn.integrableOn_compact hQ ((hf.sub continuous_const).pow 2).continuousOn
  rw [integral_add (integrable_const S) (hint.const_mul V), integral_const_mul, setIntegral_const,
    smul_eq_mul]
  exact le_add_of_nonneg_left (mul_nonneg hV.le hS)

theorem meanL1 (f : Lp ℝ 2 (volume : Measure Chart3)) (x : Chart3) (r : ℝ) (hr : 0 < r) :
    let Q := closedBall x r
    (∫ t in Q, |f t - ballMean f x r|) ^ 2 ≤
      volume.real Q * (∫ t in Q, (f t - ballMean f x r) ^ 2) := by
  let Q := closedBall x r
  let V := volume.real Q
  let g := fun t => |f t - ballMean f x r|
  let I := ∫ t in Q, g t
  let m := I / V
  have hQ : IsCompact Q := isCompact_closedBall x r
  let : IsFiniteMeasure (volume.restrict Q) := isFiniteMeasure_restrict.mpr hQ.measure_lt_top.ne
  have hV : 0 < V := by
    change 0 < volume.real (closedBall x r)
    rw [ballVol x hr]
    positivity
  have hgm : MemLp g 2 (volume.restrict Q) :=
    (((Lp.memLp f).restrict Q).sub (memLp_const (ballMean f x r))).abs
  have hpos : 0 ≤ ∫ t in Q, (g t - m) ^ 2 := integral_nonneg fun t => sq_nonneg _
  rw [shiftedSquare (hgm.integrable (by norm_num)) hgm.integrable_sq m] at hpos
  have hm : V * m = I := by dsimp only [m]; field_simp
  change 0 ≤ (∫ t in Q, g t ^ 2) - 2 * m * I + V * m ^ 2 at hpos
  have hbound : I ^ 2 ≤ V * (∫ t in Q, g t ^ 2) := by
    rw [← hm] at hpos ⊢
    nlinarith only [mul_nonneg hV.le hpos]
  simpa only [I, g, V, Q, sq_abs] using hbound

end Penrose.Decay

open Metric MeasureTheory

namespace Penrose.Decay

/-- Local squared energy is continuous for the global L² norm. -/
theorem cubeNormContinuous (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V]
    (x : Chart3) (r : ℝ) : Continuous (fun f : Lp V 2 (volume : Measure Chart3) =>
      ∫ y in closedBall x r, ‖f y‖ ^ 2) := by
  let S := closedBall x r
  have hS : MeasurableSet S := measurableSet_closedBall
  let P := Sobolev.coreProjection volume S hS
  let n : Lp V 2 (volume : Measure Chart3) → Lp ℝ 2 volume :=
    lipschitzWith_one_norm.compLp (norm_zero : ‖(0 : V)‖ = 0)
  have hn : Continuous n := lipschitzWith_one_norm.continuous_compLp _
  apply ((P.continuous.comp hn).norm.pow 2).congr
  intro f
  change ‖P (n f)‖ ^ 2 = _
  rw [Sobolev.coreProjection_norm_sq]
  apply integral_congr_ae
  have hrep : ⇑(n f) =ᵐ[volume] (fun y => ‖f y‖) :=
    lipschitzWith_one_norm.coeFn_compLp _ f
  filter_upwards [hrep.restrict (s := S)] with y hy
  rw [hy]

/-- Local squared deviation from the local mean is continuous in L². -/
theorem cubeVarianceContinuous (x : Chart3) (r : ℝ) (hr : 0 < r) :
    Continuous (fun f : Lp ℝ 2 (volume : Measure Chart3) =>
      ∫ y in closedBall x r, (f y - ballMean f x r) ^ 2) := by
  let S := closedBall x r
  have hS : MeasurableSet S := measurableSet_closedBall
  have hfin : volume S ≠ ⊤ :=
    (lt_of_le_of_lt (measure_mono (closedBall_subset_ball (lt_add_of_pos_right r hr)))
      measure_ball_lt_top).ne
  let e : Lp ℝ 2 (volume : Measure Chart3) := indicatorConstLp 2 hS hfin (1 : ℝ)
  let m (f : Lp ℝ 2 (volume : Measure Chart3)) := ballMean f x r
  have hm : Continuous m := by
    have hin : Continuous (fun f : Lp ℝ 2 (volume : Measure Chart3) => inner ℝ e f) :=
      continuous_const.inner continuous_id
    apply (continuous_const.mul hin : Continuous (fun f => (volume.real S)⁻¹ * inner ℝ e f)).congr
    intro f
    change (volume.real S)⁻¹ * inner ℝ (indicatorConstLp 2 hS hfin 1) f = m f
    rw [L2.inner_indicatorConstLp_one]
    exact (setAverage_eq volume f S).symm
  let P := Sobolev.coreProjection volume S hS
  have hd : Continuous (fun f : Lp ℝ 2 (volume : Measure Chart3) => f - m f • e) :=
    continuous_id.sub (hm.smul continuous_const)
  apply ((P.continuous.comp hd).norm.pow 2).congr
  intro f
  change ‖P (f - m f • e)‖ ^ 2 = _
  rw [Sobolev.coreProjection_norm_sq]
  apply integral_congr_ae
  apply (ae_restrict_iff' hS).mpr
  have he : ⇑e =ᵐ[volume] S.indicator (fun _ => (1 : ℝ)) := indicatorConstLp_coeFn
  filter_upwards [Lp.coeFn_sub f (m f • e), Lp.coeFn_smul (m f) e, he] with y hsub hsm hye
  intro hy
  change (⇑(f - m f • e) y) ^ 2 = (f y - m f) ^ 2
  rw [hsub, Pi.sub_apply, hsm, Pi.smul_apply, hye, Set.indicator_of_mem hy, smul_eq_mul, mul_one]

end Penrose.Decay

namespace Penrose.Decay

open MeasureTheory Set Filter

private theorem segmentEnergy (f : Chart3 → ℝ) (hf : ContDiff ℝ 1 f) (x z : Chart3) :
    (f (x + z) - f x) ^ 2 ≤
      ‖z‖ ^ 2 * ∫ t in Ioc (0 : ℝ) 1, ‖fderiv ℝ f (x + t • z)‖ ^ 2 := by
  let a := f (x + z) - f x
  let u (t : ℝ) := x + t • z
  let J (t : ℝ) := fderiv ℝ f (u t) z
  let E (t : ℝ) := ‖fderiv ℝ f (u t)‖ ^ 2
  have hu (t : ℝ) : HasDerivAt u z t := by
    simpa only [u, one_smul] using ((hasDerivAt_id' t).smul_const z).const_add x
  have huc : Continuous u := continuous_iff_continuousAt.mpr fun t => (hu t).continuousAt
  have hF := (contDiff_one_iff_fderiv.mp hf).2.comp huc
  have hJ : Continuous J := hF.clm_apply continuous_const
  have hE : Continuous E := hF.norm.pow 2
  have hd (t : ℝ) : HasDerivAt (f ∘ u) (J t) t :=
    ((contDiff_one_iff_fderiv.mp hf).1 (u t)).hasFDerivAt.comp_hasDerivAt t (hu t)
  have hi : (∫ t in (0 : ℝ)..1, J t) = a := by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := f ∘ u)
      (fun t _ => hd t) (hJ.intervalIntegrable _ _)]
    simp [u, a]
  have hleft : Continuous (fun t => 2 * a * J t) := continuous_const.mul hJ
  have hright : Continuous (fun t => a ^ 2 + ‖z‖ ^ 2 * E t) :=
    continuous_const.add (continuous_const.mul hE)
  have hpoint (t : ℝ) : 2 * a * J t ≤ a ^ 2 + ‖z‖ ^ 2 * E t := by
    have h := pow_le_pow_left₀ (norm_nonneg _) ((fderiv ℝ f (u t)).le_opNorm z) 2
    rw [Real.norm_eq_abs, sq_abs, mul_pow, mul_comm] at h
    change J t ^ 2 ≤ ‖z‖ ^ 2 * E t at h
    nlinarith only [h, sq_nonneg (a - J t)]
  have h := intervalIntegral.integral_mono (μ := volume) zero_le_one
    (hleft.intervalIntegrable _ _) (hright.intervalIntegrable _ _) hpoint
  rw [intervalIntegral.integral_const_mul, hi,
    intervalIntegral.integral_add (f := fun _ => a ^ 2) (g := fun t => ‖z‖ ^ 2 * E t)
      intervalIntegrable_const
      ((continuous_const.mul hE).intervalIntegrable _ _),
    intervalIntegral.integral_const, sub_zero, one_smul,
    intervalIntegral.integral_const_mul, intervalIntegral.integral_of_le zero_le_one] at h
  change a ^ 2 ≤ ‖z‖ ^ 2 * ∫ t in Ioc (0 : ℝ) 1, E t
  linarith only [h]

theorem cubeSegment (f : Chart3 → ℝ) (hf : ContDiff ℝ 1 f) (x : Chart3) (r : ℝ)
    (hr : 0 < r) (z : Chart3) : let Q := Metric.closedBall x r
    (∫ y in Q, Q.indicator (fun u => (f u - f y)^2) (y+z)) ≤
      ‖z‖^2 * ∫ y in Q, ‖fderiv ℝ f y‖^2 := by
  classical
  let Q := Metric.closedBall x r
  let E (y : Chart3) := ‖fderiv ℝ f y‖^2
  let cut := Q.indicator E
  let s := Ioc (0 : ℝ) 1
  let B (y : Chart3) (t : ℝ) := cut (y + t • z)
  have hQ : MeasurableSet Q := Metric.isClosed_closedBall.measurableSet
  have hE : Continuous E := (hf.continuous_fderiv one_ne_zero).norm.pow 2
  have hcompact : IsCompact Q := by
    simpa only [abs_of_pos hr] using isCompact_closedBall x |r|
  have hcut : Integrable cut volume := (integrable_indicator_iff hQ).mpr
    (hE.continuousOn.integrableOn_compact hcompact)
  have hcut0 (y : Chart3) : 0 ≤ cut y := by
    by_cases hy : y ∈ Q <;> simp [cut, hy, E]
  have hB : Measurable (Function.uncurry B) :=
    (hE.measurable.indicator hQ).comp (continuous_fst.add (continuous_snd.smul continuous_const)).measurable
  have hprod : Integrable (Function.uncurry B) (volume.prod (volume.restrict s)) := by
    apply (integrable_prod_iff' hB.aestronglyMeasurable).mpr
    constructor
    · exact Eventually.of_forall fun t =>
        (measurePreserving_add_right volume (t • z)).integrable_comp_of_integrable hcut
    · have he (t : ℝ) : (∫ y, ‖B y t‖) = ∫ y, ‖cut y‖ :=
        integral_add_right_eq_self (fun y => ‖cut y‖) (t • z)
      simp only [Function.uncurry_apply_pair, he]
      exact integrableOn_const (by simp [s, Real.volume_Ioc])
  have hnon (y : Chart3) : 0 ≤ ‖z‖^2 * ∫ t in s, B y t :=
    mul_nonneg (sq_nonneg _) (integral_nonneg fun _ => hcut0 _)
  have hpoint (y : Chart3) (hy : y ∈ Q) : Q.indicator (fun u => (f u - f y)^2) (y+z) ≤
      ‖z‖^2 * ∫ t in s, B y t := by
    by_cases hend : y+z ∈ Q
    · rw [indicator_of_mem hend]
      have heq : (∫ t in s, B y t) = ∫ t in s, E (y + t • z) := by
        apply setIntegral_congr_fun measurableSet_Ioc
        intro t ht
        have hline := (convex_closedBall x r).lineMap_mem hy hend (show t ∈ Icc (0:ℝ) 1 from ⟨ht.1.le, ht.2⟩)
        have hmem : y + t • z ∈ Q := by simpa [Q, AffineMap.lineMap_apply_module', add_comm] using hline
        exact indicator_of_mem hmem E
      rw [heq]
      exact segmentEnergy f hf y z
    · simpa [hend] using hnon y
  change (∫ y in Q, Q.indicator _ (y+z)) ≤ ‖z‖^2 * ∫ y in Q, E y
  calc
    _ ≤ ∫ y in Q, ‖z‖^2 * ∫ t in s, B y t := by
      apply integral_mono_of_nonneg _ (hprod.integral_prod_left.const_mul _).integrableOn
      · filter_upwards [ae_restrict_mem hQ] with y hy using hpoint y hy
      · exact ae_of_all _ fun y => indicator_nonneg (fun u _ => sq_nonneg (f u - f y)) _
    _ ≤ ∫ y, ‖z‖^2 * ∫ t in s, B y t :=
      setIntegral_le_integral (hprod.integral_prod_left.const_mul _) (ae_of_all _ hnon)
    _ = ‖z‖^2 * ∫ t in s, ∫ y, B y t := by rw [integral_const_mul, integral_integral_swap hprod]
    _ = ‖z‖^2 * ∫ y in Q, E y := by
      have he (t : ℝ) : (∫ y, B y t) = ∫ y, cut y := integral_add_right_eq_self cut (t • z)
      simp_rw [he]
      rw [setIntegral_const]
      simp [s, cut, Real.volume_real_Ioc, integral_indicator hQ]

end Penrose.Decay

open MeasureTheory Set Metric

namespace Penrose.Decay

/-- An integrated displacement bound gives the pairwise oscillation bound on
a closed chart cube. The displacement ranges over the cube of twice the radius. -/
theorem cubeDisplacement (f : Chart3 → ℝ) (hf : Continuous f) (x : Chart3) (r : ℝ) (hr : 0 < r)
    (D : ℝ) (hd : 0 ≤ D)
    (h : ∀ z : Chart3, (∫ y in closedBall x r, (closedBall x r).indicator
      (fun u => (f u - f y) ^ 2) (y + z)) ≤ ‖z‖ ^ 2 * D) :
    let Q := closedBall x r
    (∫ y in Q, ∫ u in Q, (f u - f y) ^ 2) ≤ volume.real Q * (32 * r ^ 2 * D) := by
  classical
  let Q := closedBall x r
  let R := closedBall (0 : Chart3) (2 * r)
  have hQ : IsCompact Q := isCompact_closedBall _ _
  have hR : IsCompact R := isCompact_closedBall _ _
  let H (y z : Chart3) := Q.indicator (fun u => (f u - f y) ^ 2) (y + z)
  have hrew (y : Chart3) (hy : y ∈ Q) :
      (∫ u in Q, (f u - f y) ^ 2) = ∫ z in R, H y z := by
    rw [setIntegral_eq_integral_of_forall_compl_eq_zero (f := H y) (s := R) (by
      intro z hz
      apply indicator_of_notMem
      intro hyz
      apply hz
      apply mem_closedBall_zero_iff.mpr
      calc
        ‖z‖ = dist (y + z) y := by rw [dist_eq_norm, add_sub_cancel_left]
        _ ≤ dist (y + z) x + dist x y := dist_triangle _ _ _
        _ ≤ r + r := add_le_add (mem_closedBall.mp hyz) (by simpa [dist_comm] using mem_closedBall.mp hy)
        _ = _ := by ring)]
    exact (integral_indicator hQ.isClosed.measurableSet).symm.trans
      (integral_add_left_eq_self (Q.indicator (fun u => (f u - f y) ^ 2)) y).symm
  let U := (fun v : Chart3 × Chart3 => v.1 + v.2) ⁻¹' Q
  let J := fun v : Chart3 × Chart3 => (f (v.1 + v.2) - f v.1) ^ 2
  have hu : MeasurableSet U := (measurable_fst.add measurable_snd) hQ.isClosed.measurableSet
  have hj : Continuous J := ((hf.comp (continuous_fst.add continuous_snd)).sub
    (hf.comp continuous_fst)).pow _
  have hjint : Integrable J ((volume.restrict Q).prod (volume.restrict R)) := by
    rw [Measure.prod_restrict]
    exact ContinuousOn.integrableOn_compact (hQ.prod hR) hj.continuousOn
  have hint : Integrable (Function.uncurry H) ((volume.restrict Q).prod (volume.restrict R)) := by
    have heq : Function.uncurry H = U.indicator J := by
      funext v
      by_cases hv : v.1 + v.2 ∈ Q <;> simp [H, U, J, Function.uncurry, hv]
    rw [heq]
    exact hjint.indicator hu
  change (∫ y in Q, ∫ u in Q, (f u - f y) ^ 2) ≤ volume.real Q * _
  calc
    _ = ∫ y in Q, ∫ z in R, H y z := setIntegral_congr_fun hQ.isClosed.measurableSet hrew
    _ = ∫ z in R, ∫ y in Q, H y z := integral_integral_swap hint
    _ ≤ ∫ _z in R, (2 * r) ^ 2 * D := by
      apply setIntegral_mono_on hint.integral_prod_right (integrableOn_const hR.measure_lt_top.ne)
        hR.isClosed.measurableSet
      intro z hz
      exact (h z).trans (mul_le_mul_of_nonneg_right
        (pow_le_pow_left₀ (norm_nonneg _) (mem_closedBall_zero_iff.mp hz) _) hd)
    _ = _ := by
      rw [setIntegral_const, smul_eq_mul]
      dsimp [Q, R]
      rw [ballVol _ (by positivity : 0 < 2 * r), ballVol _ hr]
      ring

end Penrose.Decay

open MeasureTheory

namespace Penrose.Decay

/-- Translating the support cube by three radii gives a Dirichlet Poincaré estimate. -/
theorem cubeDirichlet (f : Chart3 → ℝ) (hf : ContDiff ℝ 1 f) (x : Chart3) (r : ℝ)
    (hr : 0 < r) (hs : tsupport f ⊆ Metric.closedBall x r) :
    (∫ y, (f y) ^ 2) ≤ 9 * r ^ 2 * ∫ y, ‖fderiv ℝ f y‖ ^ 2 := by
  have hc : HasCompactSupport f := (isCompact_closedBall x r).of_isClosed_subset (isClosed_tsupport f) hs
  obtain ⟨z, hz⟩ := exists_norm_eq Chart3 (show 0 ≤ 3 * r by positivity)
  have hc' : HasCompactSupport (fun y => f (y + z) - f y) :=
    (hc.comp_homeomorph (Homeomorph.addRight z)).sub hc
  have hf' : Continuous (fun y => f (y + z) - f y) :=
    (hf.continuous.comp (continuous_id.add continuous_const)).sub hf.continuous
  have hpoint (y : Chart3) : f y ^ 2 ≤ (f (y + z) - f y) ^ 2 := by
    by_cases hzero : f y = 0
    · simpa only [hzero, zero_pow (by decide : 2 ≠ 0)] using sq_nonneg (f (y + z) - f y)
    have hy := Metric.mem_closedBall.mp (hs (subset_tsupport f (Function.mem_support.mpr hzero)))
    have hout : y + z ∉ tsupport f := by
      intro hin
      have ht := dist_triangle_right y (y + z) x
      rw [dist_self_add_right, hz] at ht
      linarith [Metric.mem_closedBall.mp (hs hin)]
    rw [image_eq_zero_of_notMem_tsupport hout, zero_sub, neg_sq]
  calc
    _ ≤ ∫ y, (f (y + z) - f y) ^ 2 := integral_mono
      (hf.continuous.memLp_of_hasCompactSupport hc).integrable_sq
      (hf'.memLp_of_hasCompactSupport hc').integrable_sq hpoint
    _ ≤ ‖z‖ ^ 2 * ∫ y, ‖fderiv ℝ f y‖ ^ 2 := Rellich.translateEnergy f hf hc z
    _ = _ := by rw [hz]; ring

end Penrose.Decay

open MeasureTheory Filter

namespace Penrose.Decay

variable {M V : Type} [MeasurableSpace M] [NormedAddCommGroup V] [NormedSpace ℝ V]

private noncomputable def measurableProject (μ : Measure M) (S : Set M) (hs : MeasurableSet S) :
    {L : Lp V 2 μ →L[ℝ] Lp V 2 μ // ∀ z, (L z : M → V) =ᵐ[μ] S.indicator z} := by
  let cut (z : Lp V 2 μ) : Lp V 2 μ := ((Lp.memLp z).indicator hs).toLp _
  have hcut (z : Lp V 2 μ) : (cut z : M → V) =ᵐ[μ] S.indicator z :=
    ((Lp.memLp z).indicator hs).coeFn_toLp
  let L : Lp V 2 μ →ₗ[ℝ] Lp V 2 μ := {
    toFun := cut
    map_add' := by
      intro u v
      apply Lp.ext
      filter_upwards [hcut (u + v), Lp.coeFn_add (cut u) (cut v), Lp.coeFn_add u v,
        hcut u, hcut v] with t h₁ h₂ hsum hu hv
      rw [h₁, h₂, Pi.add_apply, hu, hv]
      by_cases ht : t ∈ S
      · simpa [ht] using hsum
      · simp [ht]
    map_smul' := by
      intro r u
      apply Lp.ext
      filter_upwards [hcut (r • u), Lp.coeFn_smul r (cut u), Lp.coeFn_smul r u, hcut u]
        with t h₁ h₂ hsmul hu
      change cut (r • u) t = (r • cut u) t
      rw [h₁, h₂, Pi.smul_apply, hu]
      by_cases ht : t ∈ S
      · simpa [ht] using hsmul
      · simp [ht] }
  refine ⟨L.mkContinuous 1 (fun z => ?_), hcut⟩
  rw [one_mul]
  apply Lp.norm_le_norm_of_ae_le
  filter_upwards [hcut z] with t ht
  change ‖cut z t‖ ≤ ‖z t‖
  rw [ht]
  exact norm_indicator_le_norm_self _ _

open Classical in
/-- The L² projection onto fields supported on a measurable set, with value zero for
nonmeasurable sets. -/
noncomputable def project (μ : Measure M) (S : Set M) : Lp V 2 μ →L[ℝ] Lp V 2 μ :=
  if hs : MeasurableSet S then (measurableProject μ S hs).val else 0

theorem project_ae (μ : Measure M) (S : Set M) (hs : MeasurableSet S) (z : Lp V 2 μ) :
    (project μ S z : M → V) =ᵐ[μ] S.indicator z := by
  simpa [project, hs] using (measurableProject μ S hs).property z

theorem project_norm_sq (μ : Measure M) (S : Set M) (hs : MeasurableSet S) (z : Lp V 2 μ) :
    ‖project μ S z‖ ^ 2 = ∫ t in S, ‖z t‖ ^ 2 ∂μ := by
  rw [← (Sobolev.lpEnergy (project μ S z)).2, ← integral_indicator hs]
  apply integral_congr_ae
  filter_upwards [project_ae μ S hs z] with t ht
  rw [ht]
  by_cases h : t ∈ S <;> simp [h]

theorem project_le (μ : Measure M) (S : Set M) (z : Lp V 2 μ) :
    ‖project μ S z‖ ≤ ‖z‖ := by
  by_cases hs : MeasurableSet S
  · apply Lp.norm_le_norm_of_ae_le
    filter_upwards [project_ae μ S hs z] with t ht
    rw [ht]
    exact norm_indicator_le_norm_self _ _
  · simp [project, hs]

theorem project_mono (μ : Measure M) (S T : Set M) (hs : MeasurableSet S) (ht : MeasurableSet T)
    (hst : S ⊆ T) (z : Lp V 2 μ) : ‖project μ S z‖ ≤ ‖project μ T z‖ := by
  apply Lp.norm_le_norm_of_ae_le
  filter_upwards [project_ae μ S hs z, project_ae μ T ht z] with t hS hT
  rw [hS, hT]
  by_cases h : t ∈ S
  · simp [h, hst h]
  · simp [h]

end Penrose.Decay

open MeasureTheory Set Metric

namespace Penrose.Decay

open Penrose.Sobolev

/-- Chart cubes contained in a fixed compact part of the chart target have
mass bounded uniformly by a constant times their coordinate radius cubed. -/
theorem cubeMass {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M]
    [MeasurableSpace M] [BorelSpace M] [T2Space M]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} [IsFiniteMeasureOnCompacts μ] {P : CovectorFrame M V}
    (g : VolumeAtlas μ P) (x : M) (K : Set Chart3) (hk : IsCompact K)
    (hs : K ⊆ (chartAt Chart3 x).target) :
    ∃ C : ℝ, 0 < C ∧ ∀ (y : Chart3) (r : ℝ), 0 < r → closedBall y r ⊆ K →
      let e := chartAt Chart3 x
      let S := e.source ∩ e ⁻¹' closedBall y r
      MeasurableSet S ∧ μ S < ⊤ ∧ μ.real S ≤ C * r ^ 3 := by
  classical
  let e := chartAt Chart3 x
  obtain ⟨c, hc⟩ := hk.exists_bound_of_continuousOn ((g.densityCont x).mono hs)
  refine ⟨8 * (|c| + 1), by positivity, ?_⟩
  intro y r hr hK
  let Q := closedBall y r
  let S := e.source ∩ e ⁻¹' Q
  have hQ : IsCompact Q := isCompact_closedBall y r
  have hqt : Q ⊆ e.target := hK.trans hs
  have hinv (z : Chart3) (hz : z ∈ Q) : e.symm z ∈ S :=
    ⟨e.map_target (hqt hz), by change e (e.symm z) ∈ Q; rwa [e.right_inv (hqt hz)]⟩
  have heq : S = e.symm '' Q := by
    ext u
    constructor
    · intro hu
      exact ⟨e u, hu.2, e.left_inv hu.1⟩
    · rintro ⟨z, hz, rfl⟩
      exact hinv z hz
  have hS : IsCompact S := heq ▸ hQ.image_of_continuousOn (e.symm.continuousOn.mono hqt)
  have hm := hS.isClosed.measurableSet
  refine ⟨hm, hS.measure_lt_top, ?_⟩
  let F : M → ℝ := S.indicator (fun _ => 1)
  have hi : Integrable F μ := (integrable_indicator_iff hm).mpr
    (integrableOn_const hS.measure_lt_top.ne)
  obtain ⟨_, hI, hmass⟩ := chartMass μ e (g.σ x) (g.volume x) (g.meas x) (g.sign x)
    F hi Q hQ.isClosed.measurableSet hqt
  change μ.real S ≤ _
  calc
    _ = ∫ u in S, F u ∂μ := by
      rw [show F = S.indicator (fun _ => (1 : ℝ)) from rfl, setIntegral_indicator hm,
        inter_self, setIntegral_const, smul_eq_mul, mul_one]
    _ = ∫ z in Q, g.σ x z * F (e.symm z) := hmass
    _ ≤ ∫ _z in Q, |c| + 1 := by
      apply setIntegral_mono_on hI (integrableOn_const hQ.measure_lt_top.ne)
        hQ.isClosed.measurableSet
      intro z hz
      simp only [F, indicator_of_mem (hinv z hz), mul_one]
      exact (le_abs_self _).trans ((hc z (hK hz)).trans ((le_abs_self c).trans (by linarith)))
    _ = _ := by
      rw [setIntegral_const, smul_eq_mul, show volume.real Q = (2 * r) ^ 3 from ballVol y hr]
      ring

end Penrose.Decay

open MeasureTheory Set Filter
open scoped ENNReal

namespace Penrose.Decay

private theorem normIntegralOn {M V : Type} [MeasurableSpace M] [NormedAddCommGroup V]
    {μ : Measure M} (S : Set M) (hf : μ S < ⊤) {p : ℝ≥0∞} (hp : 1 ≤ p) (a : ℝ) (ha : 0 ≤ a)
    (he : 1 - 1 / p.toReal = a) (w : Lp V p μ) :
    (∫ t in S, ‖w t‖ ∂μ) ≤ (μ.real S)^a * ‖w‖ := by
  have hw := (Lp.memLp w).aestronglyMeasurable.restrict (s := S)
  have h := eLpNorm_le_eLpNorm_mul_rpow_measure_univ hp hw
  rw [ENNReal.toReal_one, div_one, he, Measure.restrict_apply_univ] at h
  have h' := h.trans (mul_le_mul_of_nonneg_right (eLpNorm_mono_measure (⇑w) Measure.restrict_le_self) zero_le)
  have hpow := ENNReal.rpow_ne_top_of_nonneg ha hf.ne
  have hh := ENNReal.toReal_mono (ENNReal.mul_ne_top (Lp.eLpNorm_ne_top w) hpow) h'
  rw [integral_norm_eq_lintegral_enorm hw, ← eLpNorm_one_eq_lintegral_enorm hw, Lp.norm_def]
  simpa only [ENNReal.toReal_mul, ← ENNReal.toReal_rpow, Measure.real, mul_comm] using hh

theorem localLoad {M V : Type} [MeasurableSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} (S : Set M) (hm : MeasurableSet S) (hf : μ S < ⊤)
    (v : Lp V 2 μ) (u : Lp ℝ 6 μ) (q : M → V) (f : M → ℝ) (B : ℝ) (hb : 0 ≤ B)
    (hq : ∀ᵐ t ∂μ, ‖q t‖ ≤ B) (hF : ∀ᵐ t ∂μ, |f t| ≤ B)
    (hi : Integrable (fun t => inner ℝ (q t) (v t) + f t * u t) μ)
    (hs : ∀ᵐ t ∂μ, t ∉ S → v t = 0 ∧ u t = 0) :
    |∫ t, inner ℝ (q t) (v t) + f t * u t ∂μ| ≤
      B * ((μ.real S)^(1/2 : ℝ) * ‖v‖ + (μ.real S)^(5/6 : ℝ) * ‖u‖) := by
  let : Fact (1 ≤ (6 : ℝ≥0∞)) := ⟨by norm_num⟩
  have hz : ∀ᵐ t ∂μ, t ∉ S → inner ℝ (q t) (v t) + f t * u t = 0 := by
    filter_upwards [hs] with t ht htS
    simp [(ht htS).1, (ht htS).2]
  have hiv := (integrableOn_Lp_of_measure_ne_top v (by norm_num) hf.ne).norm
  have hiu := (integrableOn_Lp_of_measure_ne_top u (by norm_num) hf.ne).norm
  have hpoint : ∀ᵐ t ∂μ.restrict S, |inner ℝ (q t) (v t) + f t * u t| ≤ B * (‖v t‖ + ‖u t‖) := by
    apply (ae_restrict_iff' hm).mpr
    filter_upwards [hq, hF] with t hqt hft _
    apply (abs_add_le _ _).trans
    rw [abs_mul, mul_add]
    exact add_le_add ((abs_real_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_right hqt (norm_nonneg _)))
      (mul_le_mul_of_nonneg_right hft (abs_nonneg _))
  rw [← setIntegral_eq_integral_of_ae_compl_eq_zero hz]
  calc
    _ ≤ ∫ t in S, |inner ℝ (q t) (v t) + f t * u t| ∂μ := abs_integral_le_integral_abs
    _ ≤ ∫ t in S, B * (‖v t‖ + ‖u t‖) ∂μ :=
      integral_mono_ae hi.integrableOn.abs ((hiv.add hiu).const_mul B) hpoint
    _ = B * ((∫ t in S, ‖v t‖ ∂μ) + ∫ t in S, ‖u t‖ ∂μ) := by
      rw [integral_const_mul, integral_add hiv hiu]
    _ ≤ _ := mul_le_mul_of_nonneg_left (add_le_add
      (normIntegralOn S hf (by norm_num) _ (by norm_num) (by norm_num) v)
      (normIntegralOn S hf (by norm_num) _ (by norm_num) (by norm_num) u)) hb

end Penrose.Decay

open MeasureTheory Filter Topology

namespace Penrose.Decay
open Penrose.Sobolev Penrose.Sobolev.FilledFields

theorem principalField {V M : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    [TopologicalSpace M] [ChartedSpace Chart3 M] [MeasurableSpace M] {μ : Measure M}
    {P : CovectorFrame M V} {u : EndCutoffs μ P} {c : Compression} (_g : FilledFields u)
    (f : SlopeCap c V) (d : CoreBound μ P) (z : ↥(energySpace μ P)) (h : Heights d) :
    ∃ A : Lp V 2 μ →L[ℝ] Lp V 2 μ,
      (∀ w, ∀ᵐ t ∂μ, A w t = f.diffusion (argument d z h t) (w t)) ∧
      (∀ w, 2 * c.δ * c.gap * ‖w‖^2 ≤ inner ℝ (A w) w) := by
  let T (_ : Unit) (t : M) := f.diffusion (argument d z h t)
  have harg : StronglyMeasurable (argument d z h) := updatedFields_meas d ((0, h), z)
  have hcoef := f.diffusion_cont.comp_stronglyMeasurable harg
  have hmeas (p : Unit) (w : Lp V 2 μ) : AEStronglyMeasurable (fun t => T p t (w t)) μ :=
    ((continuous_fst.clm_apply continuous_snd).comp_stronglyMeasurable
      (hcoef.prodMk (Lp.stronglyMeasurable w))).aestronglyMeasurable
  have hbound : 0 ≤ 2 * c.warpMax := (norm_nonneg _).trans (f.diffusion_bound (0, 0))
  obtain ⟨D, hD, _, _⟩ := exists_continuous_Lp_multiplier T hbound hmeas
    (fun _ => ae_of_all _ fun _ => f.diffusion_bound _) (fun _ =>
      ⟨id, strictMono_id, ae_of_all _ fun _ _ => tendsto_const_nhds⟩)
  refine ⟨D (), hD (), ?_⟩
  intro w
  rw [← real_inner_self_eq_norm_sq w, L2.inner_def, L2.inner_def, ← integral_const_mul]
  apply integral_mono_ae ((L2.integrable_inner (𝕜 := ℝ) w w).const_mul _) (L2.integrable_inner _ _)
  filter_upwards [hD () w] with t ht
  rw [ht, real_inner_self_eq_norm_sq]
  exact f.ellipticity _ _

end Penrose.Decay

open MeasureTheory Set
open Penrose.Sobolev Penrose.Sobolev.FilledFields

namespace Penrose.Decay

variable {V X : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [TopologicalSpace X] [ChartedSpace Chart3 X] [MeasurableSpace X]
  {μ : Measure X} {P : CovectorFrame X V} {c : Compression} {u : EndCutoffs μ P}
  (g : FilledFields u) (f : SlopeCap c V) (d : CoreBound μ P)
  (z : ↥(energySpace μ P)) (h : Heights d) (L M : ℝ)
  (hL : 0 ≤ L) (hM : 0 ≤ M) (hf : ∀ t, |g.forcing t| ≤ L) (hρ : ∀ t, g.ρ t ≤ L)
  (hY : ∀ᵐ t ∂μ, 1 + d.values z t ∈ Icc 0 M)

include hL hM hf hρ hY in
theorem lowerTermsBound :
    let B := max (M * (c.warpMax * g.C)) (c.warpMax * L * M + L)
    0 ≤ B ∧
      (∀ᵐ t ∂μ, ‖(1 + d.values z t) • g.drift f t (argument d z h t)‖ ≤ B) ∧
      (∀ᵐ t ∂μ, |g.reaction f t (argument d z h t) * (1 + d.values z t) -
        g.load f t (argument d z h t)| ≤ B) := by
  have hw : 0 ≤ c.warpMax := zero_le_one.trans c.one_le_warpMax
  have hC : 0 ≤ g.C := zero_le_one.trans g.Cpos
  refine ⟨(mul_nonneg hM (mul_nonneg hw hC)).trans (le_max_left _ _), ?_, ?_⟩
  · filter_upwards [hY] with t ht
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg ht.1]
    have hD := (f.drift_bound (g.k t) (argument d z h t)).trans
      (mul_le_mul_of_nonneg_left (g.kBound t) hw)
    exact (mul_le_mul ht.2 hD (norm_nonneg _) hM).trans (le_max_left _ _)
  · filter_upwards [hY] with t ht
    let q := argument d z h t
    have hR : |g.reaction f t q| ≤ c.warpMax * L := by
      rw [reaction, abs_mul, abs_of_pos (H_pos f q), abs_of_nonneg (g.ρpos t)]
      exact mul_le_mul (f.H_bounds q).2 (hρ t) (g.ρpos t) hw
    have hF : |g.load f t q| ≤ L := by
      rw [load, abs_mul]
      exact (mul_le_of_le_one_right (abs_nonneg _) (g.switch _)).trans (hf t)
    apply (abs_sub _ _).trans
    rw [abs_mul, abs_of_nonneg ht.1]
    exact (add_le_add (mul_le_mul hR ht.2 ht.1 (mul_nonneg hw hL)) hF).trans (le_max_right _ _)

include hL hM hf hρ hY in
theorem lowerTerms :
    ∃ B : ℝ, 0 ≤ B ∧
      (∀ᵐ t ∂μ, ‖(1 + d.values z t) • g.drift f t (argument d z h t)‖ ≤ B) ∧
      (∀ᵐ t ∂μ, |g.reaction f t (argument d z h t) * (1 + d.values z t) -
        g.load f t (argument d z h t)| ≤ B) :=
  ⟨_, lowerTermsBound g f d z h L M hL hM hf hρ hY⟩

end Penrose.Decay

open MeasureTheory Set Penrose.Sobolev

namespace Penrose.Decay

/-- On a compact chart region the same comparison constant controls the coordinate
gradient on every measurable subset by the corresponding projected manifold energy. -/
theorem cubeGradient {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M]
    [MeasurableSpace M] [BorelSpace M] [IsManifold (modelWithCornersSelf ℝ Chart3) 1 M]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V] {μ : Measure M}
    {P : CovectorFrame M V} {x : M}
    (d : CoreBound μ P) (g : VolumeAtlas μ P) (p : ChartFrame P x)
    (K : Set Chart3) (hk : IsCompact K) (hs : K ⊆ (chartAt Chart3 x).target) :
    ∃ C : ℝ, 0 < C ∧ ∀ (z : ↥(energySpace μ P)) (G : Penrose.Flat.Sq Penrose.Flat.Cov),
      (∀ᵐ y ∂volume, y ∈ K → G y = p.form z y) →
      ∀ Q : Set Chart3, MeasurableSet Q → Q ⊆ K →
        (∫ y in Q, ‖G y‖ ^ 2) ≤
          (C * ‖project μ ((chartAt Chart3 x).source ∩ (chartAt Chart3 x) ⁻¹' Q) z.val‖) ^ 2 := by
  obtain ⟨D, hD, hcompare⟩ := ChartFrame.energyComparison g p K hk hs
  refine ⟨Real.sqrt D, Real.sqrt_pos.mpr hD, ?_⟩
  intro z G hG Q hm hK
  let e := chartAt Chart3 x
  have htarget : Q ⊆ e.target := hK.trans hs
  obtain ⟨hpre, hi, heq⟩ := chartMass μ e (g.σ x) (g.volume x) (g.meas x) (g.sign x)
    (fun t => ‖z.val t‖ ^ 2) (lpEnergy z.val).1 Q hm htarget
  have henc := (ChartFrame.encode_form d p g z).filter_mono
    (ae_mono (volume.restrict_mono_set htarget))
  calc
    (∫ y in Q, ‖G y‖ ^ 2) ≤
        ∫ y in Q, D * (g.σ x y * ‖z.val (e.symm y)‖ ^ 2) := by
      apply setIntegral_mono_ae_restrict (lpEnergy G).1.integrableOn (hi.const_mul D)
      filter_upwards [ae_restrict_mem hm, ae_restrict_of_ae hG, henc] with y hy hyG hyenc
      have hc := hcompare y (hK hy) (p.form z y)
      rw [hyenc] at hc
      change ‖G y‖ ^ 2 ≤ D * (g.σ x y * ‖z.val (e.symm y)‖ ^ 2)
      simpa only [hyG (hK hy)] using hc
    _ = _ := by
      rw [integral_const_mul, ← heq, mul_pow, Real.sq_sqrt hD.le, project_norm_sq μ _ hpre]

end Penrose.Decay

open MeasureTheory
open scoped Manifold

namespace Penrose.Decay

open Penrose.Flat Penrose.Sobolev

variable {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M] [MeasurableSpace M]
  [NormedAddCommGroup V] [InnerProductSpace ℝ V] [IsManifold 𝓘(ℝ, Chart3) 1 M]
  {μ : Measure M} {P : CovectorFrame M V} {x : M} {c : Compression}

/-- On a compact chart subset the weighted diffusion matrix is uniformly coercive and bounded,
with both constants independent of the scalar and vector parameters. -/
theorem matrixBounds (g : VolumeAtlas μ P) (p : ChartFrame P x) (f : SlopeCap c V)
    (K : Set Chart3) (hk : IsCompact K) (hs : K ⊆ (chartAt Chart3 x).target) :
    ∃ m B : ℝ, 0 < m ∧ 0 < B ∧ ∀ y ∈ K, ∀ (q : ℝ × V) (l r : Cov),
      m * ‖l‖ ^ 2 ≤ g.σ x y * inner ℝ (f.diffusion q (p.enc y l)) (p.enc y l) ∧
      |g.σ x y * inner ℝ (f.diffusion q (p.enc y l)) (p.enc y r)| ≤ B * ‖l‖ * ‖r‖ := by
  obtain ⟨m, _, hm, _, hlow⟩ := p.coordinateCoercivity g f K hk hs
  obtain ⟨D, hD⟩ := hk.exists_bound_of_continuousOn ((g.densityCont x).mono hs)
  obtain ⟨E, hE⟩ := p.encBound K hk hs
  let S := max 1 D
  let T := max 1 (2 * c.warpMax)
  let H := max 1 E
  have hS : 0 < S := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
  have hT : 0 < T := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
  have hH : 0 < H := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
  refine ⟨m, S * T * H * H, hm, by positivity, ?_⟩
  intro y hy q l r
  refine ⟨(hlow y hy q.1 q.2 l r).1, ?_⟩
  have hσ : |g.σ x y| ≤ S := (hD y hy).trans (le_max_right _ _)
  have hA : ‖f.diffusion q‖ ≤ T := (f.diffusion_bound q).trans (le_max_right _ _)
  have henc (a : Cov) : ‖p.enc y a‖ ≤ H * ‖a‖ :=
    ((p.enc y).le_opNorm a).trans (mul_le_mul_of_nonneg_right
      ((hE y hy).trans (le_max_right _ _)) (norm_nonneg _))
  calc
    _ = |g.σ x y| * |inner ℝ (f.diffusion q (p.enc y l)) (p.enc y r)| := abs_mul _ _
    _ ≤ S * (‖f.diffusion q (p.enc y l)‖ * ‖p.enc y r‖) :=
      mul_le_mul hσ (abs_real_inner_le_norm _ _) (abs_nonneg _) hS.le
    _ ≤ S * ((T * (H * ‖l‖)) * (H * ‖r‖)) := by
      apply mul_le_mul_of_nonneg_left _ hS.le
      apply mul_le_mul _ (henc r) (norm_nonneg _) (by positivity)
      exact ((f.diffusion q).le_opNorm _).trans (mul_le_mul hA (henc l) (norm_nonneg _) hT.le)
    _ = _ := by ring

end Penrose.Decay

open MeasureTheory

namespace Penrose.Decay
open Penrose.Sobolev Penrose.Sobolev.FilledFields

variable {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {c : Compression}

theorem diffusionSymm (f : SlopeCap c V) (q : ℝ × V) (v w : V) :
    inner ℝ (f.diffusion q v) w = inner ℝ (f.diffusion q w) v := by
  simp only [SlopeCap.diffusion, SlopeCap.axis, smul_apply, axialBlock_apply, real_inner_smul_left,
    inner_sub_left]
  rw [real_inner_comm v w]
  ring

theorem matrixMeas {M : Type} [TopologicalSpace M] [ChartedSpace Chart3 M] [MeasurableSpace M]
    [BorelSpace M] {μ : Measure M} {P : CovectorFrame M V} {x : M}
    (g : VolumeAtlas μ P) (p : ChartFrame P x) (f : SlopeCap c V) (d : CoreBound μ P)
    (z : ↥(energySpace μ P)) (h : Heights d) (l r : Flat.Cov) :
    AEStronglyMeasurable (fun y => g.σ x y * inner ℝ
      (f.diffusion (argument d z h ((chartAt Chart3 x).symm y)) (p.enc y l)) (p.enc y r))
      (volume.restrict (chartAt Chart3 x).target) := by
  let e := chartAt Chart3 x
  let ν := volume.restrict e.target
  have he : AEMeasurable e.symm ν :=
    (chartTransport μ e (g.σ x) (g.volume x) (g.meas x) (g.positiveDensity x)).1
  have harg : StronglyMeasurable (argument d z h) := updatedFields_meas d ((0,h),z)
  have hA := (f.diffusion_cont.comp_stronglyMeasurable harg).aestronglyMeasurable.comp_aemeasurable he
  have henc (s : Flat.Cov) : AEStronglyMeasurable (fun y => p.enc y s) ν :=
    ((continuous_id.clm_apply continuous_const).comp_stronglyMeasurable p.encMeas).aestronglyMeasurable
  have hvec := (continuous_fst.clm_apply continuous_snd).comp_aestronglyMeasurable (hA.prodMk (henc l))
  exact (g.meas x).aestronglyMeasurable.mul (hvec.inner (henc r))

end Penrose.Decay

open MeasureTheory Set Penrose.Sobolev

namespace Penrose.Decay

/-- On a compact chart region the density and the encoding map bound projected
manifold energy by coordinate energy, uniformly over measurable subsets. -/
theorem reverseCube {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M]
    [MeasurableSpace M] [BorelSpace M] [IsManifold (modelWithCornersSelf ℝ Chart3) 1 M]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V] {μ : Measure M}
    {P : CovectorFrame M V} {x : M}
    (d : CoreBound μ P) (g : VolumeAtlas μ P) (p : ChartFrame P x)
    (K : Set Chart3) (hk : IsCompact K) (hs : K ⊆ (chartAt Chart3 x).target) :
    ∃ C : ℝ, 0 < C ∧ ∀ (z : ↥(energySpace μ P)) (G : Penrose.Flat.Sq Penrose.Flat.Cov),
      (∀ᵐ y ∂volume, y ∈ K → G y = p.form z y) →
      ∀ Q : Set Chart3, MeasurableSet Q → Q ⊆ K →
        ‖project μ ((chartAt Chart3 x).source ∩ (chartAt Chart3 x) ⁻¹' Q) z.val‖ ^ 2 ≤
          C ^ 2 * (∫ y in Q, ‖G y‖ ^ 2) := by
  obtain ⟨D, hD⟩ := hk.exists_bound_of_continuousOn ((g.densityCont x).mono hs)
  obtain ⟨B, hB⟩ := p.encBound K hk hs
  let d₀ := max D 1
  let b₀ := max B 1
  have hd₀ : 0 < d₀ := zero_lt_one.trans_le (le_max_right D 1)
  have hb₀ : 0 < b₀ := zero_lt_one.trans_le (le_max_right B 1)
  refine ⟨Real.sqrt d₀ * b₀, mul_pos (Real.sqrt_pos.mpr hd₀) hb₀, ?_⟩
  intro z G hG Q hm hK
  let e := chartAt Chart3 x
  have htarget : Q ⊆ e.target := hK.trans hs
  obtain ⟨hpre, hi, heq⟩ := chartMass μ e (g.σ x) (g.volume x) (g.meas x) (g.sign x)
    (fun t => ‖z.val t‖ ^ 2) (lpEnergy z.val).1 Q hm htarget
  have henc := (ChartFrame.encode_form d p g z).filter_mono
    (ae_mono (volume.restrict_mono_set htarget))
  rw [project_norm_sq μ _ hpre, heq, mul_pow, Real.sq_sqrt hd₀.le, ← integral_const_mul]
  apply setIntegral_mono_ae_restrict hi ((lpEnergy G).1.integrableOn.const_mul _)
  filter_upwards [ae_restrict_mem hm, ae_restrict_of_ae hG, henc] with y hy hyG hyenc
  have hdens : g.σ x y ≤ d₀ :=
    (le_abs_self _).trans ((hD y (hK hy)).trans (le_max_left D 1))
  have hop : ‖p.enc y‖ ≤ b₀ := (hB y (hK hy)).trans (le_max_left B 1)
  have hv : ‖(p.enc y) (G y)‖ ≤ b₀ * ‖G y‖ :=
    ((p.enc y).le_opNorm _).trans (mul_le_mul_of_nonneg_right hop (norm_nonneg _))
  change g.σ x y * ‖z.val (e.symm y)‖ ^ 2 ≤ (d₀ * b₀ ^ 2) * ‖G y‖ ^ 2
  rw [← hyenc, ← hyG (hK hy)]
  calc
    _ ≤ d₀ * (b₀ * ‖G y‖) ^ 2 :=
      mul_le_mul hdens (pow_le_pow_left₀ (norm_nonneg _) hv 2) (sq_nonneg _) hd₀.le
    _ = _ := by ring

end Penrose.Decay

open Set

namespace Penrose.Decay

theorem meanScale (E : Chart3 → ℝ → ℝ) (D R B N α : ℝ) (U : Set Chart3)
    (hd : 0 ≤ D) (hr : 0 < R) (hb : 0 ≤ B) (hn : 0 ≤ N) (ha : 0 < α)
    (h₁ : ∀ x ∈ U, ∀ r ∈ Ioc (0 : ℝ) 2, E x r ≤ 2 * N / Real.sqrt r)
    (h₂ : ∀ x ∈ U, ∀ t ∈ Ioc (0 : ℝ) 1,
      E x (R * t) ≤ 2 * (D * (B * t ^ (1 / 2 + α))) / Real.sqrt (R * t)) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ U, ∀ r ∈ Ioc (0 : ℝ) 2, E x r ≤ C * r ^ α := by
  let A := 2 * (N + D * B) / Real.sqrt R
  have hA : 0 ≤ A := by dsimp [A]; positivity
  refine ⟨A / R ^ α, div_nonneg hA (Real.rpow_nonneg hr.le α), ?_⟩
  intro x hx r hrr
  let t := r / R
  have ht : 0 < t := div_pos hrr.1 hr
  have hRt : R * t = r := by dsimp [t]; field_simp
  have hrescale : A / R ^ α * r ^ α = A * t ^ α := by
    dsimp only [t]
    rw [Real.div_rpow hrr.1.le hr.le]
    ring
  rw [hrescale]
  by_cases hs : r ≤ R
  · have hsmall := h₂ x hx t ⟨ht, (div_le_one hr).mpr hs⟩
    rw [← hRt]
    apply hsmall.trans
    rw [Real.rpow_add ht, ← Real.sqrt_eq_rpow, Real.sqrt_mul hr.le]
    have hsqrt := Real.sqrt_pos_of_pos ht
    calc
      _ = (2 * (D * B) / Real.sqrt R) * t ^ α := by field_simp
      _ ≤ A * t ^ α := by
        apply mul_le_mul_of_nonneg_right _ (Real.rpow_nonneg ht.le α)
        exact div_le_div_of_nonneg_right (by linarith) (Real.sqrt_nonneg _)
  · have hlarge : 1 ≤ t := (le_div_iff₀ hr).mpr (by simpa using (le_of_not_ge hs))
    calc
      E x r ≤ 2 * N / Real.sqrt r := h₁ x hx r hrr
      _ ≤ 2 * N / Real.sqrt R := div_le_div_of_nonneg_left (by positivity)
        (Real.sqrt_pos_of_pos hr) (Real.sqrt_le_sqrt (le_of_not_ge hs))
      _ ≤ A := div_le_div_of_nonneg_right (by nlinarith [mul_nonneg hd hb]) (Real.sqrt_nonneg _)
      _ ≤ A * t ^ α := le_mul_of_one_le_right hA (Real.one_le_rpow hlarge ha.le)

end Penrose.Decay

open MeasureTheory Set

namespace Penrose.Decay

open Penrose.Sobolev Penrose.Flat

/-- The homogeneous weak chart equation, tested against compactly supported C¹ functions. -/
def Harmonic (Q : Set Chart3) (T : Chart3 → Cov → Cov → ℝ) (G : Sq Cov) : Prop :=
  ∀ φ : Chart3 → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ → tsupport φ ⊆ Q →
    (∫ y in Q, T y (G y) (fderiv ℝ φ y)) = 0

/-- Transfer a global variational orthogonality relation to the localized chart equation. -/
theorem chartHomogeneous {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M]
    [MeasurableSpace M] [BorelSpace M] [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    {μ : Measure M} {P : CovectorFrame M V} {x : M} (g : VolumeAtlas μ P)
    (p : ChartFrame P x) (A : Lp V 2 μ →L[ℝ] Lp V 2 μ) (B : M → V →L[ℝ] V)
    (hA : ∀ v : Lp V 2 μ, ∀ᵐ t ∂μ, A v t = B t (v t))
    (Q : Set Chart3) (hm : MeasurableSet Q) (hs : Q ⊆ (chartAt Chart3 x).target)
    (v : Lp V 2 μ) (G : Sq Cov)
    (hG : ∀ᵐ y ∂volume.restrict Q, p.enc y (G y) = v ((chartAt Chart3 x).symm y))
    (htest : ∀ φ : Chart3 → ℝ, ContDiff ℝ 1 φ → HasCompactSupport φ → tsupport φ ⊆ Q →
      ∃ w : Lp V 2 μ, inner ℝ (A v) w = 0 ∧
        (∀ᵐ t ∂μ, t ∉ ((chartAt Chart3 x).source ∩ (chartAt Chart3 x) ⁻¹' Q) → w t = 0) ∧
        (∀ᵐ y ∂volume.restrict Q, w ((chartAt Chart3 x).symm y) = p.enc y (fderiv ℝ φ y))) :
    Harmonic Q (fun y l r =>
      g.σ x y * inner ℝ (B ((chartAt Chart3 x).symm y) (p.enc y l)) (p.enc y r)) G := by
  let e := chartAt Chart3 x
  have hflux : ∀ᵐ y ∂volume.restrict Q, A v (e.symm y) = B (e.symm y) (v (e.symm y)) :=
    ae_restrict_of_ae_restrict_of_subset hs
      (chartTransportAe μ e (g.σ x) (g.volume x) (g.meas x) (g.positiveDensity x) (hA v))
  intro φ hφ hsup hloc
  obtain ⟨w, hw, hoff, hchart⟩ := htest φ hφ hsup hloc
  let F (t : M) := inner ℝ (A v t) (w t)
  obtain ⟨_, _, hmass⟩ := chartMass μ e (g.σ x) (g.volume x) (g.meas x) (g.sign x)
    F (L2.integrable_inner (𝕜 := ℝ) (A v) w) Q hm hs
  calc
    _ = ∫ y in Q, g.σ x y * F (e.symm y) := by
      apply integral_congr_ae
      filter_upwards [hflux, hG, hchart] with y hy hgy hwy
      change g.σ x y * inner ℝ (B (e.symm y) (p.enc y (G y))) (p.enc y (fderiv ℝ φ y)) =
        g.σ x y * inner ℝ (A v (e.symm y)) (w (e.symm y))
      rw [hy, hgy, hwy]
    _ = ∫ t in e.source ∩ e ⁻¹' Q, F t ∂μ := hmass.symm
    _ = ∫ t, F t ∂μ := by
      apply setIntegral_eq_integral_of_ae_compl_eq_zero
      filter_upwards [hoff] with t ht
      intro hout
      simp [F, ht hout]
    _ = inner ℝ (A v) w := (L2.inner_def (A v) w).symm
    _ = 0 := hw

end Penrose.Decay
namespace Penrose.Decay

open Set Metric Filter MeasureTheory Penrose.Sobolev Penrose.Flat
open scoped Topology ENNReal Manifold ContDiff

noncomputable section

/-- Poincaré on a single closed cube. Only energy in the same
cube is used, even for the Sobolev limit. -/
theorem graphPoincare (f : Sq ℝ) (G : Sq Cov) (h : Graph f G)
    (x : Chart3) (r : ℝ) (hr : 0 < r) :
    (∫ y in closedBall x r, (f y - ballMean f x r)^2) ≤
      32*r^2 * ∫ y in closedBall x r, ‖G y‖^2 := by
  let S := {a : Sq ℝ × Sq Cov |
    (∫ y in closedBall x r, (a.1 y - ballMean a.1 x r)^2) ≤
      32*r^2 * ∫ y in closedBall x r, ‖a.2 y‖^2}
  have hc : IsClosed S := isClosed_le ((cubeVarianceContinuous x r hr).comp continuous_fst)
    (continuous_const.mul ((cubeNormContinuous Cov x r).comp continuous_snd))
  suffices hsub : {a : Sq ℝ × Sq Cov | smoothPair a.1 a.2} ⊆ S from
    closure_minimal hsub hc h
  rintro ⟨u,v⟩ ⟨φ,hφ,_,hu,hv⟩
  have he : ballMean u x r = ballMean φ x r := by
    rw [ballMean,ballMean,setAverage_eq,setAverage_eq,integral_congr_ae (ae_restrict_of_ae hu)]
  have hv₀ : 0 < volume.real (closedBall x r) := by rw [ballVol x hr]; positivity
  have h₀ := le_of_mul_le_mul_left ((cubeVariance φ hφ.continuous x r hr).trans
    (cubeDisplacement φ hφ.continuous x r hr _ (integral_nonneg fun _ => sq_nonneg _)
      (cubeSegment φ hφ x r hr))) hv₀
  change (∫ y in closedBall x r, (u y - ballMean u x r)^2) ≤
    32*r^2 * ∫ y in closedBall x r, ‖v y‖^2
  rw [he]
  refine le_trans (le_of_eq ?_) (h₀.trans_eq ?_)
  · apply integral_congr_ae
    filter_upwards [ae_restrict_of_ae hu] with y hy
    rw [hy]
  · congr 1
    apply integral_congr_ae
    filter_upwards [ae_restrict_of_ae hv] with y hy
    rw [hy]

theorem graphMean (f : Sq ℝ) (G : Sq Cov) (h : Graph f G)
    (x : Chart3) (r : ℝ) (hr : 0 < r) {D : ℝ} (hd : 0 ≤ D)
    (he : (∫ y in closedBall x r, ‖G y‖^2) ≤ D^2) :
    (∫ y in closedBall x r, |f y - ballMean f x r|) ≤
      volume.real (closedBall x r) * (2*D / Real.sqrt r) := by
  have hm := (meanL1 f x r hr).trans (mul_le_mul_of_nonneg_left ((graphPoincare f G h x r hr).trans
    (mul_le_mul_of_nonneg_left he (by positivity))) (measureReal_nonneg))
  have hpos : 0 < Real.sqrt r := Real.sqrt_pos.mpr hr
  refine (sq_le_sq₀ (integral_nonneg fun _ => abs_nonneg _) (by positivity)).mp ?_
  refine hm.trans_eq ?_
  rw [ballVol x hr,mul_pow _ _ 2,div_pow,Real.sq_sqrt hr.le]
  field_simp
  ring

local instance localSixMean : Fact ((1:ENNReal) ≤ 6) := ⟨by norm_num⟩
local notation "I₃" => 𝓘(ℝ, Chart3)

variable {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M] [MeasurableSpace M]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V] {μ : Measure M} {P : CovectorFrame M V}
    {x : M}

def cell (x : M) (y : Chart3) (r : ℝ) : Set M :=
  (chartAt Chart3 x).source ∩ (chartAt Chart3 x) ⁻¹' closedBall y r

omit [MeasurableSpace M] in
theorem cell_mono (x : M) (y : Chart3) : Monotone (cell x y) :=
  fun _ _ hr => inter_subset_inter_right _ (preimage_mono (closedBall_subset_closedBall hr))

/-- The homogeneous replacement is tested in the closure of the
gradients of energy functions supported inside the cell. -/
def supported (d : CoreBound μ P) (S : Set M) : Submodule ℝ ↥(energySpace μ P) where
  carrier := {w | ∀ᵐ t ∂μ, t ∉ S → w.val t = 0 ∧ d.values w t = 0}
  zero_mem' := by
    change ∀ᵐ t ∂μ, t ∉ S → (0 : Lp V 2 μ) t = 0 ∧ d.values 0 t = 0
    rw [map_zero]
    filter_upwards [Lp.coeFn_zero V 2 μ,Lp.coeFn_zero ℝ 6 μ] with t ha hb _
    exact ⟨ha,hb⟩
  add_mem' := by
    intro u v hu hv
    change ∀ᵐ t ∂μ, t ∉ S → (u.val + v.val) t = 0 ∧ d.values (u+v) t = 0
    rw [map_add]
    filter_upwards [hu,hv,Lp.coeFn_add u.val v.val,Lp.coeFn_add (d.values u) (d.values v)]
      with t h₁ h₂ h₃ h₄ ht
    rw [h₃,h₄,Pi.add_apply,Pi.add_apply,(h₁ ht).1,(h₂ ht).1,(h₁ ht).2,(h₂ ht).2,zero_add,zero_add]
    exact ⟨rfl,rfl⟩
  smul_mem' := by
    intro a u hu
    change ∀ᵐ t ∂μ, t ∉ S → (a • u.val) t = 0 ∧ d.values (a • u) t = 0
    rw [map_smul]
    filter_upwards [hu,Lp.coeFn_smul a u.val,Lp.coeFn_smul a (d.values u)] with t h₁ h₂ h₃ ht
    rw [h₂,h₃,Pi.smul_apply,Pi.smul_apply,(h₁ ht).1,(h₁ ht).2,smul_zero,smul_zero]
    exact ⟨rfl,rfl⟩

def tests (d : CoreBound μ P) (S : Set M) : Submodule ℝ (Lp V 2 μ) :=
  ((supported d S).map (energySpace μ P).subtype).topologicalClosure

theorem tests_in_energy (d : CoreBound μ P) (S : Set M) : tests d S ≤ energySpace μ P := by
  apply Submodule.topologicalClosure_minimal _ _ (Submodule.isClosed_topologicalClosure _)
  rintro _ ⟨v,_,rfl⟩
  exact v.property

theorem test_bound (d : CoreBound μ P) (S : Set M) (a : Lp V 2 μ) (L : ℝ)
    (h : ∀ y : ↥(energySpace μ P), y ∈ supported d S → inner ℝ a y.val ≤ L * ‖y‖) :
    ∀ w : tests d S, inner ℝ a w.val ≤ L * ‖w‖ := by
  have hc : IsClosed {v : Lp V 2 μ | inner ℝ a v ≤ L*‖v‖} :=
    isClosed_le (continuous_const.inner continuous_id) (continuous_const.mul continuous_norm)
  intro w
  apply closure_minimal _ hc w.property
  rintro _ ⟨v,hv,rfl⟩
  exact h v hv

theorem cellTest [T2Space M] [BorelSpace M] [IsFiniteMeasureOnCompacts μ] [IsManifold I₃ 1 M]
    (d : CoreBound μ P) (p : ChartFrame P x) (y : Chart3) (r : ℝ)
    (hQ : closedBall y r ⊆ (chartAt Chart3 x).target)
    (φ : Chart3 → ℝ) (hφ : ContDiff ℝ 1 φ) (hc : HasCompactSupport φ)
    (hs : tsupport φ ⊆ closedBall y r) :
    ∃ (w : ↥(energySpace μ P)) (F : M → V),
      w.val ∈ tests d (cell x y r) ∧ (w.val : M → V) =ᵐ[μ] F ∧
      (∀ t ∉ (chartAt Chart3 x).source, F t = 0) ∧
      ∀ z ∈ (chartAt Chart3 x).target,
        F ((chartAt Chart3 x).symm z) = p.enc z (fderiv ℝ φ z) := by
  let e := chartAt Chart3 x
  obtain ⟨w,_,F,b,hw,hb,_,_,ho,he⟩ := p.realize d φ hφ hc (hs.trans hQ)
  refine ⟨w,F, ?_,hw,fun t ht => (ho t ht).1,fun z hz => (he z hz).1⟩
  apply Submodule.le_topologicalClosure
  refine ⟨w,?_,rfl⟩
  change ∀ᵐ t ∂μ, t ∉ cell x y r → w.val t = 0 ∧ d.values w t = 0
  filter_upwards [hw,hb] with t h₁ h₂ ht
  rw [h₁,h₂]
  by_cases h : t ∈ e.source
  · have hn : e t ∉ tsupport φ := fun hv => ht ⟨h,hs hv⟩
    have hv := he _ (e.map_source h)
    rw [e.left_inv h,chartDerivativeOffSupport φ _ hn,map_zero] at hv
    exact ⟨hv.1,hv.2.trans (notMem_support.mp (fun ha => hn (subset_tsupport φ ha)))⟩
  exact ho t h

open Penrose.Sobolev.FilledFields

variable {u : EndCutoffs μ P} {c : Compression}
    (b : FilledFields u) (f : SlopeCap c V) (d : CoreBound μ P)
    (z : ↥(energySpace μ P)) (h : Heights d)

/-- This is the actual diffusion at the solved pair. -/
def Principal (A : Lp V 2 μ →L[ℝ] Lp V 2 μ) :=
  ∀ w, ∀ᵐ t ∂μ, A w t = f.diffusion (argument d z h t) (w t)

theorem principalTest (A : Lp V 2 μ →L[ℝ] Lp V 2 μ)
    (hA : Principal f d z h A)
    (hz : ∀ y, Integrable (b.firstEq f d z h y) μ ∧
      (∫ t, b.firstEq f d z h y t ∂μ) = 0)
    (y : ↥(energySpace μ P)) :
    let J := fun t => inner ℝ ((1+d.values z t) • b.drift f t (argument d z h t)) (y.val t) +
      (b.reaction f t (argument d z h t) * (1+d.values z t) -
        b.load f t (argument d z h t)) * d.values y t
    Integrable J μ ∧ (∫ t, J t ∂μ) = -inner ℝ (A z.val) y.val := by
  intro J
  let F := fun t => inner ℝ (A z.val t) (y.val t)
  have hi : Integrable F μ := L2.integrable_inner _ _
  have he : (b.firstEq f d z h y - F) =ᵐ[μ] J := by
    filter_upwards [hA z.val] with t ht
    simp only [J,F,Pi.sub_apply,firstEq,ht,inner_add_left,argument]
    ring
  refine ⟨((hz y).1.sub hi).congr he,?_⟩
  refine (integral_congr_ae he.symm).trans ((integral_sub (hz y).1 hi).trans ?_)
  rw [(hz y).2,zero_sub,L2.inner_def]

private theorem scalePower {r D v p : ℝ} (hr : 0 < r) (hD : 0 ≤ D)
    (hv : 0 ≤ v) (h : v ≤ D*r^3) (hp : 0 ≤ p) :
    v^p ≤ D^p * r^(3*p) := by
  refine (Real.rpow_le_rpow hv h hp).trans_eq ?_
  rw [Real.mul_rpow hD (by positivity)]
  have hm := Real.rpow_natCast_mul hr.le 3 p
  norm_num at hm
  rw [hm]

set_option maxHeartbeats 1100000 in
theorem cellLoad (A : Lp V 2 μ →L[ℝ] Lp V 2 μ) (hA : Principal f d z h A)
    (hz : ∀ y, Integrable (b.firstEq f d z h y) μ ∧
      (∫ t, b.firstEq f d z h y t ∂μ) = 0)
    (L M₀ D : ℝ) (hL : 0 ≤ L) (hM : 0 ≤ M₀) (hD : 0 ≤ D)
    (hf : ∀ t, |b.forcing t| ≤ L) (hρ : ∀ t, b.ρ t ≤ L)
    (hY : ∀ᵐ t ∂μ, (1+d.values z t) ∈ Icc 0 M₀) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ (r : ℝ), r ∈ Ioc (0:ℝ) 1 →
      ∀ (S : Set M), MeasurableSet S → μ S < ⊤ → μ.real S ≤ D*r^3 →
        ∀ w : tests d S, inner ℝ (A z.val) w.val ≤ B*r^(1/2+1 : ℝ) * ‖w‖ := by
  obtain ⟨C,hC,hq,hF⟩ := lowerTerms b f d z h L M₀ hL hM hf hρ hY
  have h₀ := d.nonneg
  refine ⟨C*(D^(1/2:ℝ)+D^(5/6:ℝ)*d.C), by positivity, ?_⟩
  intro r hr S hm hfin hvol
  apply test_bound d S
  intro y hy
  obtain ⟨hi,he⟩ := principalTest b f d z h A hA hz y
  have hab := localLoad S hm hfin y.val (d.values y) _ _ C hC hq hF hi hy
  rw [he, abs_neg, Submodule.norm_coe] at hab
  have h₁ := scalePower hr.1 hD measureReal_nonneg hvol (by norm_num : (0:ℝ) ≤ 1/2)
  have h₂ := scalePower hr.1 hD measureReal_nonneg hvol (by norm_num : (0:ℝ) ≤ 5/6)
  rw [show (3:ℝ)*(1/2) = 1/2+1 by norm_num] at h₁
  have h₃ := h₂.trans (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_ge hr.1 hr.2 (by norm_num : (1:ℝ)/2+1 ≤ 3*(5/6)))
    (by positivity))
  refine ((le_abs_self _).trans hab).trans ?_
  refine (mul_le_mul_of_nonneg_left (add_le_add
    (mul_le_mul_of_nonneg_right h₁ (norm_nonneg y))
    (mul_le_mul h₃ (d.value_bound y) (norm_nonneg _) (by have := hr.1; positivity))) hC).trans_eq ?_
  ring

structure Elliptic (K : Set Chart3) (T : Chart3 → Cov → Cov → ℝ) : Prop where
  measurable : ∀ l r, AEStronglyMeasurable (fun y => T y l r) (volume.restrict K)
  symmetric : ∀ y l r, T y l r = T y r l
  additive : ∀ y l r q, T y (l+r) q = T y l q + T y r q
  scale : ∀ y (t : ℝ) l q, T y (t • l) q = t * T y l q
  bounds : ∃ m B : ℝ, 0 < m ∧ 0 < B ∧ ∀ y ∈ K, ∀ l r,
    m * ‖l‖^2 ≤ T y l l ∧ |T y l r| ≤ B*‖l‖*‖r‖

variable (g : VolumeAtlas μ P) (p : ChartFrame P x)

def scalarMatrix (y : Chart3) (l r : Cov) : ℝ :=
  g.σ x y * inner ℝ (f.diffusion (argument d z h ((chartAt Chart3 x).symm y))
    (p.enc y l)) (p.enc y r)

variable [BorelSpace M] [IsManifold I₃ 1 M]

theorem matrixElliptic (K : Set Chart3) (hk : IsCompact K) (hs : K ⊆ (chartAt Chart3 x).target) :
    Elliptic K (scalarMatrix f d z h g p) := by
  constructor
  · intro l r
    exact (matrixMeas g p f d z h l r).mono_measure (Measure.restrict_mono hs le_rfl)
  · intro y l r
    exact congrArg (g.σ x y * ·) (diffusionSymm f _ (p.enc y l) (p.enc y r))
  · intro y l r q
    simp only [scalarMatrix,map_add,inner_add_left,mul_add]
  · intro y t l q
    simp only [scalarMatrix,map_smul,real_inner_smul_left]
    ring
  · obtain ⟨m,B,hm,hB,hp⟩ := matrixBounds g p f K hk hs
    exact ⟨m,B,hm,hB,fun y hy => hp y hy _⟩

include g d in
theorem energyToMean (w : Sq ℝ) (G : Sq Cov) (hg : Graph w G)
    (K : Set Chart3) (hk : IsCompact K) (hs : K ⊆ (chartAt Chart3 x).target)
    (hG : ∀ᵐ y ∂volume, y ∈ K → G y = p.form z y) :
    ∃ D : ℝ, 0 < D ∧ ∀ y r, 0 < r → closedBall y r ⊆ K →
      (∫ t in closedBall y r, |w t - ballMean w y r|) ≤ volume.real (closedBall y r) *
        (2 * (D * ‖project μ (cell x y r) z.val‖) / Real.sqrt r) := by
  obtain ⟨D, hD, he⟩ := cubeGradient d g p K hk hs
  exact ⟨D, hD, fun y r hr ht => graphMean w G hg y r hr
    (mul_nonneg hD.le (norm_nonneg _)) (he z G hG _ measurableSet_closedBall ht)⟩

/-- The local estimate used from homogeneous elliptic
theory. Its statement involves only the flat equation on cubes.
The energy in this statement is squared. -/
def HomogeneousDecay (K : Set Chart3) (T : Chart3 → Cov → Cov → ℝ) : Prop :=
  ∃ C γ : ℝ, 0 < C ∧ 0 < γ ∧ ∀ (y : Chart3) (r : ℝ), 0 < r →
    closedBall y r ⊆ K → ∀ (w : Sq ℝ) (G : Sq Cov), Graph w G →
    Harmonic (closedBall y r) T G → ∀ t ∈ Ioo (0:ℝ) 1,
    (∫ a in closedBall y (t*r), ‖G a‖^2) ≤
      (C*t^(1/2+γ))^2 * ∫ a in closedBall y r, ‖G a‖^2

variable [T2Space M] [IsFiniteMeasureOnCompacts μ]

set_option maxHeartbeats 1400000 in
theorem harmonicTransfer (A : Lp V 2 μ →L[ℝ] Lp V 2 μ) (hA : Principal f d z h A)
    (K : Set Chart3) (hk : IsCompact K) (hs : K ⊆ (chartAt Chart3 x).target)
    (hyp : HomogeneousDecay K (scalarMatrix f d z h g p)) :
    ∃ C γ : ℝ, 0 < C ∧ 0 < γ ∧ ∀ (y : Chart3) (r : ℝ), 0 < r →
      closedBall y r ⊆ K → ∀ t ∈ Ioo (0:ℝ) 1, ∀ v : Lp V 2 μ,
      z.val-v ∈ tests d (cell x y r) →
      (∀ w : tests d (cell x y r), inner ℝ (A v) w.val = 0) →
      ‖project μ (cell x y (t*r)) v‖ ≤ C*t^(1/2+γ) * ‖project μ (cell x y r) v‖ := by
  obtain ⟨B,γ,hB,hγ,hh⟩ := hyp
  obtain ⟨D,hD,h₁⟩ := cubeGradient d g p K hk hs
  obtain ⟨E,hE,h₂⟩ := reverseCube d g p K hk hs
  refine ⟨E*B*D,γ,by positivity,hγ,?_⟩
  intro y r hr hK t ht v hv htest
  let e := chartAt Chart3 x
  have hsub : closedBall y r ⊆ e.target := hK.trans hs
  have hm : v ∈ energySpace μ P := by
    have hmem := tests_in_energy d _ hv
    simpa only [sub_sub_cancel] using (energySpace μ P).sub_mem z.property hmem
  let v₀ : ↥(energySpace μ P) := ⟨v,hm⟩
  obtain ⟨w,G,hg,hval⟩ := coverGraph d g p hk hs v₀
  have hG : ∀ᵐ a ∂volume, a ∈ K → G a = p.form v₀ a :=
    hval.mono fun _ h h' => (h h').2
  have ho : Harmonic (closedBall y r) (scalarMatrix f d z h g p) G := by
    refine chartHomogeneous g p A _ hA _ measurableSet_closedBall hsub v G ?_ ?_
    · filter_upwards [ae_restrict_mem measurableSet_closedBall,ae_restrict_of_ae hG,
        ae_restrict_of_ae_restrict_of_subset hsub (p.encode_form d g v₀)] with a ha he hd
      rw [he (hK ha)]
      exact hd
    · intro φ hφ hc hφQ
      obtain ⟨j,F,hj,hF,hzero,heq⟩ := cellTest d p y r hsub φ hφ hc hφQ
      refine ⟨j.val,htest ⟨j.val,hj⟩,?_,?_⟩
      · filter_upwards [hF] with a ha hn
        change j.val a = F a at ha
        rw [ha]
        by_cases h : a ∈ e.source
        · have ht' : e a ∉ tsupport φ := fun h' => hn ⟨h,hφQ h'⟩
          have hg' := heq (e a) (e.map_source h)
          rw [e.left_inv h,chartDerivativeOffSupport _ _ ht',map_zero] at hg'
          exact hg'
        exact hzero a h
      · have hav := chartTransportAe μ e _ (g.volume x) (g.meas x) (g.positiveDensity x) hF
        filter_upwards [ae_restrict_of_ae_restrict_of_subset hsub hav,
          ae_restrict_mem measurableSet_closedBall] with a ha hq
        exact ha.trans (heq a (hsub hq))
  have hsmall := h₂ v₀ G hG (closedBall y (t*r)) measurableSet_closedBall
    ((closedBall_subset_closedBall (mul_le_of_le_one_left hr.le ht.2.le)).trans hK)
  have hbig := h₁ v₀ G hG _ measurableSet_closedBall hK
  have hh' := hh y r hr hK w G hg ho t ht
  have ht' := ht.1
  apply (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp
  refine hsmall.trans ((mul_le_mul_of_nonneg_left
    (hh'.trans (mul_le_mul_of_nonneg_left hbig (sq_nonneg _))) (sq_nonneg _)).trans_eq ?_)
  change E^2 * ((B*t^(1/2+γ))^2 * (D * ‖project μ (cell x y r) v‖)^2) = _
  ring

variable [CompleteSpace V]

set_option maxHeartbeats 1800000 in
/-- The power bound on the local energy of the scalar is obtained
from its weak equation, the coefficient bounds and the homogeneous
estimate. The radius R here is a free chart scale. -/
theorem actualDecay (K U : Set Chart3) (hk : IsCompact K) (hs : K ⊆ (chartAt Chart3 x).target)
    (R : ℝ) (hr : R ∈ Ioc (0:ℝ) 1) (hU : ∀ y ∈ U, closedBall y R ⊆ K)
    (hz : ∀ y, Integrable (b.firstEq f d z h y) μ ∧ (∫ t, b.firstEq f d z h y t ∂μ) = 0)
    (L M₀ : ℝ) (hL : 0 ≤ L) (hM : 0 ≤ M₀)
    (hf : ∀ t, |b.forcing t| ≤ L) (hρ : ∀ t, b.ρ t ≤ L)
    (hY : ∀ᵐ t ∂μ, 1 + d.values z t ∈ Icc 0 M₀)
    (hyp : HomogeneousDecay K (scalarMatrix f d z h g p)) :
    ∃ α B : ℝ, 0 < α ∧ α < 1 ∧ 0 ≤ B ∧ ∀ y ∈ U, ∀ t ∈ Ioc (0:ℝ) 1,
      ‖project μ (cell x y (R*t)) z.val‖ ≤ B*t^(1/2+α) := by
  obtain ⟨A,hA,hco⟩ := principalField b f d z h
  obtain ⟨C,γ,hC,hγ,hcomp⟩ := harmonicTransfer f d z h g p A hA K hk hs hyp
  obtain ⟨D,hD,hvol⟩ := cubeMass g x K hk hs
  obtain ⟨F,hF,hload⟩ := cellLoad b f d z h A hA hz L M₀ D hL hM hD.le hf hρ hY
  let α := min γ 1/2
  have hp : 0 < α := by unfold α; positivity
  have ha : α < γ := by unfold α; linarith [min_le_left γ 1]
  have hb : α < 1 := by unfold α; linarith [min_le_right γ 1]
  have hell : 0 < 2*c.δ*c.gap := mul_pos (mul_pos (by norm_num) c.hδ) c.gap_pos
  obtain ⟨B,hB,hstep⟩ := transfer (H := Lp V 2 μ) (p := 1/2+α) (a := 1/2+γ) (b := 1/2+1)
    (by linarith) (by linarith) (by linarith) hell hC.le hF (norm_nonneg z.val)
  refine ⟨α,B,hp,hb,hB,?_⟩
  intro y hy
  have hp₀ (t) (ht : t ∈ Ioc (0:ℝ) 1) := mul_pos hr.1 ht.1
  have hp₁ (t) (ht : t ∈ Ioc (0:ℝ) 1) := mul_le_of_le_one_right hr.1.le ht.2
  have hsub (t) (ht : t ∈ Ioc (0:ℝ) 1) :=
    (closedBall_subset_closedBall (hp₁ t ht)).trans (hU y hy)
  have hv (t) (ht : t ∈ Ioc (0:ℝ) 1) := hvol y _ (hp₀ t ht) (hsub t ht)
  refine hstep A z.val (fun t => project μ (cell x y (R*t)))
    (fun t => tests d (cell x y (R*t))) (fun _ _ => Submodule.isClosed_topologicalClosure _)
    (fun _ _ => project_le μ _) ?_ (project_le μ _ _) (fun _ _ w => hco w.val) ?_ ?_
  · intro r hr' t ht' hrt
    exact project_mono μ _ _ (hv r hr').1 (hv t ht').1
      (cell_mono x y (mul_le_mul_of_nonneg_left hrt hr.1.le)) _
  · intro t ht w
    have h₁ := hload (R*t) ⟨hp₀ _ ht,(hp₁ _ ht).trans hr.2⟩ _ (hv t ht).1
      (hv t ht).2.1 (hv t ht).2.2 w
    exact h₁.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow (hp₀ t ht).le (mul_le_of_le_one_left ht.1.le hr.2)
        (by norm_num)) hF) (norm_nonneg w))
  · intro r hr' t ht' v hmem hh
    have hi := hcomp y _ (hp₀ _ hr') (hsub _ hr') t ht' v hmem hh
    rw [mul_left_comm R t r]
    exact hi


omit [CompleteSpace V] in
include g d p in
set_option maxHeartbeats 1100000 in
theorem meanToHolder (K U : Set Chart3) (hk : IsCompact K) (hs : K ⊆ (chartAt Chart3 x).target)
    (R : ℝ) (hr : 0 < R) (hU : ∀ y ∈ U, closedBall y R ⊆ K)
    (α B : ℝ) (hp : 0 < α) (hb : 0 ≤ B)
    (he : ∀ y ∈ U, ∀ t ∈ Ioc (0:ℝ) 1,
      ‖project μ (cell x y (R*t)) z.val‖ ≤ B*t^(1/2+α)) :
    ∃ (Y : Chart3 → ℝ) (L : ℝ), 0 ≤ L ∧
      (∀ᵐ y ∂volume, y ∈ U → Y y = 1 + d.values z ((chartAt Chart3 x).symm y)) ∧
      ∀ y ∈ U, ∀ w ∈ U, dist y w ≤ 1 → |Y y-Y w| ≤ L * dist y w^α := by
  obtain ⟨v,G,hv,ha⟩ := coverGraph d g p hk hs z
  obtain ⟨D,hD,h⟩ := energyToMean d z g p v G hv K hk hs (ha.mono fun _ he ht => (he ht).2)
  let E := fun y r => (∫ t in closedBall y r, |v t - ballMean v y r|) /
    volume.real (closedBall y r)
  have hvol (y : Chart3) (r : ℝ) (hr : 0 < r) : 0 < volume.real (closedBall y r) := by
    rw [ballVol y hr]
    positivity
  have h₁ (y : Chart3) (_ : y ∈ U) (r : ℝ) (hr : r ∈ Ioc (0:ℝ) 2) :
      E y r ≤ 2*‖G‖ / Real.sqrt r := by
    apply (div_le_iff₀ (hvol y r hr.1)).mpr
    rw [mul_comm _ (volume.real _)]
    have hi := lpEnergy G
    exact graphMean _ _ hv y r hr.1 (norm_nonneg _)
      ((setIntegral_le_integral hi.1 (Eventually.of_forall fun _ => sq_nonneg _)).trans_eq hi.2)
  have h₂ (y : Chart3) (hy : y ∈ U) (t : ℝ) (ht : t ∈ Ioc (0:ℝ) 1) :
      E y (R*t) ≤ 2*(D*(B*t^(1/2+α))) / Real.sqrt (R*t) := by
    have hr' := mul_pos hr ht.1
    have hsub := (closedBall_subset_closedBall (mul_le_of_le_one_right hr.le ht.2)).trans (hU y hy)
    apply (div_le_iff₀ (hvol y _ hr')).mpr
    rw [mul_comm _ (volume.real _)]
    refine (h y _ hr' hsub).trans (mul_le_mul_of_nonneg_left
      (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_left (he y hy t ht) hD.le) (by norm_num)) (by positivity))
        measureReal_nonneg)
  obtain ⟨C,hC,hce⟩ := meanScale E D R B ‖G‖ α U hD.le hr hb (norm_nonneg _) hp h₁ h₂
  obtain ⟨a,L,hL,hval,hholder⟩ := representative v ((Lp.memLp v).locallyIntegrable (by norm_num))
    U α C hp hC (by
      intro y hy r ht
      rw [mul_comm]
      exact (div_le_iff₀ (hvol y r ht.1)).mp (hce y hy r ht))
  refine ⟨fun y => 1 + a y,L,hL,?_,?_⟩
  · filter_upwards [ha,hval] with y he hh hy
    exact congrArg (1 + ·) ((hh hy).trans (he (hU y hy (mem_closedBall_self hr.le))).1)
  · intro y hy w hw ht
    rw [add_sub_add_left_eq_sub]
    exact hholder y hy w hw ht

/-- The Euclidean homogeneous interior energy-decay theorem. This
is proved in Penrose.Osc.homogeneousInput for symmetric
uniformly elliptic matrices on compact three-dimensional cubes. -/
def HomogeneousInput : Prop :=
  ∀ (y : Chart3) (r : ℝ), 0 < r → ∀ T : Chart3 → Cov → Cov → ℝ,
    Elliptic (closedBall y r) T → HomogeneousDecay (closedBall y r) T

def RegularScalar (d : CoreBound μ P) (z : ↥(energySpace μ P)) (x : M) : Prop :=
  ∀ y ∈ (chartAt Chart3 x).target, ∃ R α B : ℝ,
    R ∈ Ioc 0 1 ∧ closedBall y (2*R) ⊆ (chartAt Chart3 x).target ∧
    0 < α ∧ α < 1 ∧ 0 ≤ B ∧
    (∀ q ∈ closedBall y R, ∀ t ∈ Ioc (0:ℝ) 1,
      ‖project μ (cell x q (R*t)) z.val‖ ≤ B*t^(1/2+α)) ∧
    ∃ (Y : Chart3 → ℝ) (L : ℝ), 0 ≤ L ∧
      (∀ᵐ q ∂volume, q ∈ closedBall y R → Y q = 1+d.values z ((chartAt Chart3 x).symm q)) ∧
      ∀ q ∈ closedBall y R, ∀ v ∈ closedBall y R, dist q v ≤ 1 → |Y q-Y v| ≤ L*dist q v^α

include g p in
set_option maxHeartbeats 1500000 in
theorem scalarRegularity (hhom : HomogeneousInput)
    (hz : ∀ y, Integrable (b.firstEq f d z h y) μ ∧ (∫ t, b.firstEq f d z h y t ∂μ) = 0)
    (L M₀ : ℝ) (hL : 0 ≤ L) (hM : 0 ≤ M₀)
    (hf : ∀ t, |b.forcing t| ≤ L) (hρ : ∀ t, b.ρ t ≤ L)
    (hY : ∀ᵐ t ∂μ, 1 + d.values z t ∈ Icc 0 M₀) :
    RegularScalar d z x := by
  intro y hy
  obtain ⟨r,hr,hsub⟩ := nhds_basis_closedBall.mem_iff.mp
    ((chartAt Chart3 x).open_target.mem_nhds hy)
  let R := min 1 (r/2)
  have hR : R ∈ Ioc (0:ℝ) 1 := ⟨lt_min zero_lt_one (by positivity),min_le_left _ _⟩
  let K := closedBall y (2*R)
  let U := closedBall y R
  have hk : IsCompact K := isCompact_closedBall _ _
  have hs : K ⊆ (chartAt Chart3 x).target :=
    (closedBall_subset_closedBall (by unfold R; linarith [min_le_right (1:ℝ) (r/2)])).trans hsub
  have hU : ∀ v ∈ U, closedBall v R ⊆ K := by
    intro v hv
    exact closedBall_subset_closedBall' (by linarith [mem_closedBall.mp hv])
  have hdec := hhom y (2*R) (mul_pos (by norm_num) hR.1) _
    (matrixElliptic f d z h g p K hk hs)
  obtain ⟨α,B,hp,hα,hb,he⟩ := actualDecay b f d z h g p K U hk hs R hR hU hz L M₀ hL hM
    hf hρ hY hdec
  exact ⟨R,α,B,hR,hs,hp,hα,hb,he,meanToHolder d z g p K U hk hs R hR.1 hU α B hp hb he⟩

omit [IsFiniteMeasureOnCompacts μ] in
set_option maxHeartbeats 2000000 in
/-- The same bounded weak pair has all chart equations, local
L² second derivatives of the height, and, conditional on the
homogeneous interior theorem, scalar oscillation and energy decay. -/
theorem pairWithScalarDecay [PreconnectedSpace M]
    (a : LocalGeometry μ P) (r : EuclideanEnd μ P) (q : ∀ y, ChartFrame P y)
    (reg : ∀ y, RegularMetric (a.atlas r) (q y))
    (hp : c.LogSlope) (hθ : ContDiff ℝ 1 c.θ) (ht : AntitoneOn c.θ (Ici 0))
    (L : ℝ) (hL : 0 ≤ L) (hf : ∀ t, b.forcing t ∈ Icc 0 L) (hζ : ∀ t, 0 ≤ b.ζ t)
    (hρ : ∀ t, b.ρ t ≤ L) :
    let d₀ := a.bound r
    ∃ (z : ↥(energySpace μ P)) (h : Heights d₀),
      (∀ᵐ t ∂μ, 1 + d₀.values z t ∈ Icc (0 : ℝ)
        (supBound d₀.C ((d₀.C * ‖z‖)^6) (b.supConstant c L))) ∧
      (∀ y : M, b.ChartSystem f (q y) (a.σ y)
        (fun t => 1 + d₀.values z ((chartAt Chart3 y).symm t))
        (fun t => heightObservation d₀.values h ((chartAt Chart3 y).symm t))
        ((q y).form z) ((q y).form (heightScalar d₀.values h))) ∧
      (∀ (y : M) (K : Set Chart3), IsCompact K → K ⊆ (chartAt Chart3 y).target →
         LocalHessian K ((q y).form (heightScalar d₀.values h))) ∧
      (HomogeneousInput → ∀ y : M, RegularScalar d₀ z y) := by
  intro d₀
  let _ := a.finite
  obtain ⟨z,h,hb,hz,hh⟩ := b.boundedCappedPair f a r L hL hf hζ
  have he (y : M) := chartSystem d₀ b f (a.atlas r) (q y) z h hz hh
  refine ⟨z,h,hb,he,fun y => heightHessian d₀ (a.atlas r) (q y) b f (reg y) hp hθ ht
    z h (he y),?_⟩
  intro hhom y
  let M₀ := supBound d₀.C ((d₀.C * ‖z‖)^6) (b.supConstant c L)
  refine scalarRegularity b f d₀ z h (a.atlas r) (q y) hhom hz L (max 0 M₀) hL
    (le_max_left _ _) (fun t => (abs_of_nonneg (hf t).1).le.trans (hf t).2) hρ ?_
  exact hb.mono fun _ hv => ⟨hv.1,hv.2.trans (le_max_right _ _)⟩

end
end Penrose.Decay

open MeasureTheory Filter Set Topology
open scoped NNReal ENNReal

namespace Penrose.Osc
open Penrose.Flat Penrose.Sobolev

def CoreOn (Q : Set Chart3) (u : Sq ℝ) (G : Sq Cov) : Prop :=
  ∃ f : Chart3 → ℝ, ContDiff ℝ 1 f ∧ HasCompactSupport f ∧ tsupport f ⊆ Q ∧
    (∀ᵐ x ∂volume, u x = f x) ∧ ∀ᵐ x ∂volume, G x = fderiv ℝ f x

def ClosedOn (Q : Set Chart3) (u : Sq ℝ) (G : Sq Cov) : Prop :=
  (u,G) ∈ closure {p : Sq ℝ × Sq Cov | CoreOn Q p.1 p.2}

private theorem localizedValues (η : Chart3 → ℝ) (F : ℝ → ℝ) (hη : ContDiff ℝ 1 η)
    (hc : HasCompactSupport η) (hF : ContDiff ℝ 1 F) {C : ℝ} (hC : 0 ≤ C)
    (hb : ∀ t, |deriv F t| ≤ C) : ∃ (W : Sq ℝ → Sq ℝ) (D : Sq ℝ → Sq Cov),
    Continuous W ∧ Continuous D ∧ ∀ a, ∀ᵐ x ∂volume,
      W a x = η x * F (a x) ∧ D a x = F (a x) • fderiv ℝ η x := by
  let S (t : ℝ) := F t - F 0
  have hs : LipschitzWith ⟨C, hC⟩ S := by
    apply lipschitzWith_of_nnnorm_deriv_le ((hF.sub contDiff_const).differentiable one_ne_zero)
    intro t
    apply NNReal.coe_le_coe.mp
    change ‖deriv (fun t => F t - F 0) t‖ ≤ C
    simpa only [deriv_sub_const, Real.norm_eq_abs] using hb t
  have h0 : S 0 = 0 := sub_self _
  let offset : Sq ℝ := indicatorConstLp 2 hc.measurableSet hc.measure_lt_top.ne (F 0)
  have hoff : ⇑offset =ᵐ[volume] (tsupport η).indicator (fun _ => F 0) := indicatorConstLp_coeFn
  let T (a : Sq ℝ) := hs.compLp h0 a + offset
  have hT : Continuous T := (hs.continuous_compLp h0).add continuous_const
  obtain ⟨A,B,hAB⟩ := productValue η hη hc
  refine ⟨A ∘ T, B ∘ T, A.continuous.comp hT, B.continuous.comp hT, ?_⟩
  intro a
  filter_upwards [hAB (T a), Lp.coeFn_add (hs.compLp h0 a) offset, hs.coeFn_compLp h0 a, hoff]
    with x hx hax hv hz
  change A (T a) x = _ ∧ B (T a) x = _
  rw [hx.1, hx.2]
  by_cases hm : x ∈ tsupport η
  · have he : T a x = F (a x) := by
      change (hs.compLp h0 a + offset) x = _
      rw [hax, Pi.add_apply, hv, hz, indicator_of_mem hm]
      simp [S]
    simp only [he, and_self]
  · simp [image_eq_zero_of_notMem_tsupport hm, fderiv_of_notMem_tsupport ℝ hm]

theorem cutoffChain (u : Sq ℝ) (G : Sq Cov) (hu : Graph u G) (η : Chart3 → ℝ) (F : ℝ → ℝ)
    (hη : ContDiff ℝ 1 η) (hc : HasCompactSupport η) (hF : ContDiff ℝ 1 F)
    (hb : ∃ C : ℝ, ∀ t, |deriv F t| ≤ C) :
    ∃ w : Sq ℝ, ∃ H : Sq Cov, ClosedOn (tsupport η) w H ∧
      (∀ᵐ x ∂volume, w x = η x * F (u x)) ∧
      ∀ᵐ x ∂volume, H x = (η x * deriv F (u x)) • G x + F (u x) • fderiv ℝ η x := by
  obtain ⟨C,hC⟩ := hb
  have hC0 := (abs_nonneg _).trans (hC 0)
  obtain ⟨K,hK⟩ := hc.exists_bound_of_continuous hη.continuous
  have hK0 := (norm_nonneg _).trans (hK 0)
  obtain ⟨W,D,hW,hD,hval⟩ := localizedValues η F hη hc hF hC0 hC
  obtain ⟨s, hcore, hlim⟩ := mem_closure_iff_seq_limit.mp hu
  have hu' : Tendsto (fun n => (s n).1) atTop (𝓝 u) := (continuous_fst.tendsto _).comp hlim
  have hG' : Tendsto (fun n => (s n).2) atTop (𝓝 G) := (continuous_snd.tendsto _).comp hlim
  obtain ⟨φ,hφ,hae⟩ := lpSubsequence (by norm_num : (2 : ℝ≥0∞) ≠ ⊤) hu'
  let a (n : ℕ) := (s (φ n)).1
  let b (n : ℕ) := (s (φ n)).2
  let m (n : ℕ) (x : Chart3) := η x * deriv F (a n x)
  have hd := (contDiff_one_iff_deriv.mp hF).2
  have hmeas (n : ℕ) : AEStronglyMeasurable (m n) volume :=
    hη.continuous.aestronglyMeasurable.mul (hd.comp_aestronglyMeasurable (Lp.aestronglyMeasurable (a n)))
  have hbound (n : ℕ) : ∀ᵐ x ∂volume, |m n x| ≤ K*C := by
    apply ae_of_all
    intro x
    change |η x * deriv F (a n x)| ≤ _
    rw [abs_mul]
    exact mul_le_mul (hK x) (hC _) (abs_nonneg _) hK0
  obtain ⟨g,J,hg,hJ,ht⟩ := lpMultiplierLimit b G (hG'.comp hφ.tendsto_atTop) m
    (fun x => η x * deriv F (u x)) (mul_nonneg hK0 hC0) hmeas hbound
    (hae.mono fun x hx => ((hd.tendsto _).comp hx).const_mul (η x))
  have ha : Tendsto a atTop (𝓝 u) := hu'.comp hφ.tendsto_atTop
  refine ⟨W u,J + D u, ?_, (hval u).mono (fun _ he => he.1), ?_⟩
  · apply mem_closure_iff_seq_limit.mpr
    refine ⟨fun n => (W (a n), g n + D (a n)), ?_,
      ((hW.tendsto _).comp ha).prodMk_nhds (ht.add ((hD.tendsto _).comp ha))⟩
    intro n
    obtain ⟨v,hv,_,h1,h2⟩ := hcore (φ n)
    refine ⟨η * (F ∘ v), hη.mul (hF.comp hv), hc.mul_right, tsupport_mul_subset_left, ?_, ?_⟩
    · filter_upwards [hval (a n),h1] with x hx hvx
      exact hx.1.trans (congrArg (fun r => η x * F r) hvx)
    · filter_upwards [Lp.coeFn_add (g n) (D (a n)),hg n,hval (a n),h1,h2] with x he hg' hd' hvx hdx
      have hchain := ((hF.differentiable one_ne_zero (v x)).hasDerivAt.comp_hasFDerivAt x
        (hv.differentiable one_ne_zero x).hasFDerivAt).fderiv
      change a n x = v x at hvx
      change b n x = fderiv ℝ v x at hdx
      change (g n + D (a n)) x = _
      rw [he, Pi.add_apply, hg', hd'.2, fderiv_mul (hη.differentiable one_ne_zero x)
        ((hF.comp hv).differentiable one_ne_zero x), hchain]
      simp only [m, hvx, hdx, Function.comp_apply, smul_smul]
  · filter_upwards [Lp.coeFn_add J (D u), hJ, hval u] with x he hJx hDx
    rw [he, Pi.add_apply, hJx, hDx.2]

end Penrose.Osc

open MeasureTheory Set
open scoped BigOperators

namespace Penrose.Osc

open Penrose.Flat Penrose.Decay

/-- An elliptic measurable chart form with fixed first L² argument induces a
continuous linear functional on the second L² argument over any subset of K. -/
theorem formIntegral {K Q : Set Chart3} {T : Chart3 → Cov → Cov → ℝ}
    (ht : Elliptic K T) (hs : Q ⊆ K) (G : Sq Cov) :
    (∀ F : Sq Cov, IntegrableOn (fun y => T y (G y) (F y)) Q volume) ∧
      Continuous (fun F : Sq Cov => ∫ y in Q, T y (G y) (F y)) := by
  classical
  let b := Module.finBasis ℝ Cov
  let lin (y : Chart3) (r : Cov) : Cov →ₗ[ℝ] ℝ :=
    { toFun := fun l => T y l r
      map_add' := fun l v => ht.additive y l v r
      map_smul' := fun c l => ht.scale y c l r }
  have expand (y : Chart3) (l r : Cov) : T y l r = ∑ i, b.coord i l * T y (b i) r := by
    calc
      _ = lin y r (∑ i, b.repr l i • b i) := by rw [b.sum_repr]; rfl
      _ = _ := by simp only [map_sum, map_smul]; rfl
  let ν := volume.restrict Q
  have hcoord (F : Sq Cov) (i) : AEStronglyMeasurable (fun y => b.coord i (F y)) ν :=
    (b.coord i).continuous_of_finiteDimensional.comp_aestronglyMeasurable
      (Lp.aestronglyMeasurable F).restrict
  have first (F : Sq Cov) (S : Chart3 → Cov)
      (hS : ∀ i, AEStronglyMeasurable (fun y => T y (b i) (S y)) ν) :
      AEStronglyMeasurable (fun y => T y (F y) (S y)) ν := by
    have hsum : AEStronglyMeasurable (fun y => ∑ i, b.coord i (F y) * T y (b i) (S y)) ν :=
      Finset.aestronglyMeasurable_fun_sum _ fun i _ => (hcoord F i).mul (hS i)
    exact hsum.congr (Filter.Eventually.of_forall fun y => (expand y (F y) (S y)).symm)
  have hmeas (F : Sq Cov) : AEStronglyMeasurable (fun y => T y (G y) (F y)) ν := by
    apply first
    intro i
    have h := first F (fun _ => b i) fun j =>
      (ht.measurable (b j) (b i)).mono_measure (Measure.restrict_mono_set _ hs)
    exact h.congr (Filter.Eventually.of_forall fun y => ht.symmetric y (F y) (b i))
  obtain ⟨_, B, _, hB, hbound⟩ := ht.bounds
  have hprod (F : Sq Cov) : Integrable (fun y => B * (‖G y‖ * ‖F y‖)) volume :=
    ((Lp.memLp G).norm.integrable_mul (Lp.memLp F).norm).const_mul B
  have hdom (F : Sq Cov) : ∀ᵐ y ∂ν, ‖T y (G y) (F y)‖ ≤ B * (‖G y‖ * ‖F y‖) := by
    apply (ae_restrict_iff₀ (nullMeasurableSet_le (hmeas F).norm.aemeasurable
      (aemeasurable_const.mul (((Lp.aestronglyMeasurable G).norm.aemeasurable.restrict).mul
        ((Lp.aestronglyMeasurable F).norm.aemeasurable.restrict))))).mpr
    exact Filter.Eventually.of_forall fun y hy => by
      change |T y (G y) (F y)| ≤ B * (‖G y‖ * ‖F y‖)
      simpa only [mul_assoc] using (hbound y (hs hy) (G y) (F y)).2
  have integ (F : Sq Cov) : IntegrableOn (fun y => T y (G y) (F y)) Q volume :=
    (hprod F).integrableOn.mono' (hmeas F) (hdom F)
  refine ⟨integ, ?_⟩
  let I : Sq Cov →ₗ[ℝ] ℝ :=
    { toFun := fun F => ∫ y in Q, T y (G y) (F y)
      map_add' := by
        intro F J
        rw [← integral_add (integ F) (integ J)]
        apply integral_congr_ae
        filter_upwards [ae_restrict_of_ae (Lp.coeFn_add F J)] with y hy
        change T y (G y) ((F + J) y) = _
        rw [hy, Pi.add_apply, ht.symmetric y (G y), ht.additive]
        rw [ht.symmetric y (F y), ht.symmetric y (J y)]
      map_smul' := by
        intro c F
        change (∫ y in Q, T y (G y) ((c • F) y)) = c * ∫ y in Q, T y (G y) (F y)
        rw [← integral_const_mul]
        apply integral_congr_ae
        filter_upwards [ae_restrict_of_ae (Lp.coeFn_smul c F)] with y hy
        rw [hy, Pi.smul_apply, ht.symmetric y (G y), ht.scale, ht.symmetric y (F y)] }
  let n (F : Sq Cov) : Sq ℝ := (Lp.memLp F).norm.toLp (fun y => ‖F y‖)
  have nrep (F : Sq Cov) : ∀ᵐ y ∂volume, n F y = ‖F y‖ := (Lp.memLp F).norm.coeFn_toLp
  have nnorm (F : Sq Cov) : ‖n F‖ = ‖F‖ := by
    change ‖(Lp.memLp F).norm.toLp (fun y => ‖F y‖)‖ = _
    rw [Lp.norm_toLp, eLpNorm_norm _ (Lp.aestronglyMeasurable F), Lp.norm_def]
  apply (I.mkContinuous (B * ‖G‖) ?_).continuous
  intro F
  calc
    _ ≤ ∫ y in Q, ‖T y (G y) (F y)‖ := norm_integral_le_integral_norm _
    _ ≤ ∫ y in Q, B * (‖G y‖ * ‖F y‖) := integral_mono_ae (integ F).norm (hprod F).integrableOn (hdom F)
    _ ≤ ∫ y, B * (‖G y‖ * ‖F y‖) :=
      setIntegral_le_integral (hprod F) (Filter.Eventually.of_forall fun y =>
        mul_nonneg hB.le (mul_nonneg (norm_nonneg _) (norm_nonneg _)))
    _ = B * inner ℝ (n G) (n F) := by
      rw [integral_const_mul, L2.inner_def]
      congr 1
      apply integral_congr_ae
      filter_upwards [nrep G, nrep F] with y hy hy'
      simp only [Real.inner_apply, hy, hy']
    _ ≤ B * (‖n G‖ * ‖n F‖) := mul_le_mul_of_nonneg_left (real_inner_le_norm _ _) hB.le
    _ = _ := by rw [nnorm, nnorm, mul_assoc]

end Penrose.Osc

open MeasureTheory Filter Penrose.Flat
open scoped Topology

namespace Penrose.Osc

private theorem sqCovNorm (G : Sq Cov) : (∫ x, ‖G x‖ ^ 2) = ‖G‖ ^ 2 := by
  rw [Lp.norm_def, (Lp.memLp G).eLpNorm_eq_integral_rpow_norm (by norm_num) (by norm_num)]
  have hn : 0 ≤ ∫ x, ‖G x‖ ^ 2 := integral_nonneg fun x => sq_nonneg _
  norm_num [← Real.sqrt_eq_rpow, hn]

theorem graphSixth : ∃ C : ℝ, 0 < C ∧ ∀ (w : Sq ℝ) (G : Sq Cov), Graph w G →
    Integrable (fun x => |w x| ^ 6) volume ∧ (∫ x, |w x| ^ 6) ≤ C * ‖G‖ ^ 6 := by
  obtain ⟨C, hC, hS⟩ := Sobolev.flatSixth
  refine ⟨C, hC, ?_⟩
  intro w G hwG
  obtain ⟨s, hs, hlim⟩ := mem_closure_iff_seq_limit.mp hwG
  have hval : Tendsto (fun n => (s n).1) atTop (𝓝 w) := continuous_fst.continuousAt.tendsto.comp hlim
  obtain ⟨k, hk, hpt⟩ := (tendstoInMeasure_of_tendsto_Lp hval).exists_seq_tendsto_ae
  let F (i : ℕ) (x : Chart3) := ENNReal.ofReal (|(s (k i)).1 x| ^ 6)
  have hF (i : ℕ) : Measurable (F i) :=
    (((Lp.stronglyMeasurable (s (k i)).1).measurable.norm.pow_const 6).ennreal_ofReal)
  have hest (i : ℕ) : (∫⁻ x, F i x) ≤ ENNReal.ofReal (C * ‖(s (k i)).2‖ ^ 6) := by
    obtain ⟨φ, hφ, hc, h₁, h₂⟩ := hs (k i)
    have hc6 : HasCompactSupport ((fun v : ℝ => |v| ^ 6) ∘ φ) :=
      hc.comp_left (g := fun v : ℝ => |v| ^ 6) (by norm_num)
    have hi : Integrable (fun x => |φ x| ^ 6) volume :=
      (hφ.continuous.abs.pow 6).integrable_of_hasCompactSupport hc6
    have he : (∫⁻ x, F i x) = ∫⁻ x, ENNReal.ofReal (|φ x| ^ 6) := by
      apply lintegral_congr_ae
      filter_upwards [h₁] with x hx
      simp [F, hx]
    rw [he, ← ofReal_integral_eq_lintegral_ofReal hi (.of_forall fun x => by positivity)]
    apply ENNReal.ofReal_le_ofReal
    have hgrad : (∫ x, ‖fderiv ℝ φ x‖ ^ 2) = ‖(s (k i)).2‖ ^ 2 := by
      rw [← sqCovNorm]
      apply integral_congr_ae
      filter_upwards [h₂] with x hx
      rw [hx]
    have := hS φ hφ hc
    rw [hgrad] at this
    simpa only [← pow_mul] using this
  have hgradLim : Tendsto (fun n => (s n).2) atTop (𝓝 G) := continuous_snd.continuousAt.tendsto.comp hlim
  have hboundLim : Tendsto (fun i => ENNReal.ofReal (C * ‖(s (k i)).2‖ ^ 6))
      atTop (𝓝 (ENNReal.ofReal (C * ‖G‖ ^ 6))) :=
    ENNReal.continuous_ofReal.continuousAt.tendsto.comp
      (tendsto_const_nhds.mul ((hgradLim.comp hk.tendsto_atTop).norm.pow 6))
  have hfatou : (∫⁻ x, ENNReal.ofReal (|w x| ^ 6)) ≤ ENNReal.ofReal (C * ‖G‖ ^ 6) := by
    calc
      _ = ∫⁻ x, liminf (fun i => F i x) atTop := by
        apply lintegral_congr_ae
        filter_upwards [hpt] with x hx
        exact (ENNReal.continuous_ofReal.continuousAt.tendsto.comp (hx.abs.pow 6)).liminf_eq.symm
      _ ≤ _ := lintegral_liminf_le hF
      _ ≤ liminf (fun i => ENNReal.ofReal (C * ‖(s (k i)).2‖ ^ 6)) atTop :=
        liminf_le_liminf (.of_forall hest)
      _ = _ := hboundLim.liminf_eq
  have hnn : 0 ≤ᵐ[volume] (fun x => |w x| ^ 6) := .of_forall fun x => by positivity
  have hmeas : AEStronglyMeasurable (fun x => |w x| ^ 6) volume :=
    ((Lp.stronglyMeasurable w).measurable.norm.pow_const 6).aestronglyMeasurable
  have hi : Integrable (fun x => |w x| ^ 6) volume :=
    ⟨hmeas, (hasFiniteIntegral_iff_ofReal hnn).mpr (hfatou.trans_lt ENNReal.ofReal_lt_top)⟩
  refine ⟨hi, ?_⟩
  rw [← ofReal_integral_eq_lintegral_ofReal hi hnn] at hfatou
  exact (ENNReal.ofReal_le_ofReal_iff (by positivity)).mp hfatou

end Penrose.Osc

open Filter Set Real
open scoped Topology

namespace Penrose.Osc

private theorem rampLipschitz : ∃ C : NNReal, 0 < C ∧ LipschitzWith C Real.smoothTransition := by
  have h : ContDiff ℝ 1 Real.smoothTransition := Real.smoothTransition.contDiff
  obtain ⟨B, hB⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_bound_of_continuousOn
    ((h.continuous_fderiv (by norm_num)).continuousOn)
  let C : NNReal := ⟨max 1 B, (zero_le_one.trans (le_max_left _ _))⟩
  have hC : 0 < C := show 0 < max 1 B from zero_lt_one.trans_le (le_max_left _ _)
  refine ⟨C, hC, lipschitzWith_of_nnnorm_fderiv_le (h.differentiable (by norm_num)) (fun x => ?_)⟩
  change ‖fderiv ℝ Real.smoothTransition x‖ ≤ max 1 B
  by_cases hxl : x < 0
  · have heq : Real.smoothTransition =ᶠ[𝓝 x] fun _ => 0 :=
      (gt_mem_nhds hxl).mono fun _ hy => Real.smoothTransition.zero_of_nonpos hy.le
    rw [heq.fderiv_eq, fderiv_const_apply, norm_zero]
    exact C.2
  by_cases hxr : 1 < x
  · have heq : Real.smoothTransition =ᶠ[𝓝 x] fun _ => 1 :=
      (lt_mem_nhds hxr).mono fun _ hy => Real.smoothTransition.one_of_one_le hy.le
    rw [heq.fderiv_eq, fderiv_const_apply, norm_zero]
    exact C.2
  exact (hB x ⟨le_of_not_gt hxl, le_of_not_gt hxr⟩).trans (le_max_right _ _)

private abbrev Face := Fin 3 × Bool

private noncomputable def faceArg (x : Chart3) (r R : ℝ) (i : Face) (y : Chart3) : ℝ :=
  (R + if i.2 then y i.1 - x i.1 else x i.1 - y i.1) / (R - r)

private theorem faceSmooth (x : Chart3) (r R : ℝ) (i : Face) :
    ContDiff ℝ 1 (faceArg x r R i) := by
  rcases i with ⟨i, b⟩
  cases b
  · change ContDiff ℝ 1 (fun y : Chart3 => (R + (x i - y i)) / (R-r))
    fun_prop
  · change ContDiff ℝ 1 (fun y : Chart3 => (R + (y i - x i)) / (R-r))
    fun_prop

private theorem faceLipschitz (x : Chart3) (r R : ℝ) (hw : 0 < R - r) (i : Face) :
    LipschitzWith (⟨(R-r)⁻¹, inv_nonneg.mpr hw.le⟩ : NNReal) (faceArg x r R i) := by
  apply LipschitzWith.of_dist_le_mul
  intro y v
  have hi : |y i.1 - v i.1| ≤ dist y v := norm_le_pi_norm (y-v) i.1
  change dist (faceArg x r R i y) (faceArg x r R i v) ≤ (R-r)⁻¹ * dist y v
  rw [Real.dist_eq, faceArg, faceArg, ← sub_div, abs_div, abs_of_pos hw]
  rw [div_eq_inv_mul]
  apply mul_le_mul_of_nonneg_left _ (inv_nonneg.mpr hw.le)
  rcases i with ⟨i, b⟩
  cases b
  · simp only [Bool.false_eq_true, ↓reduceIte]
    rwa [show R + (x i - y i) - (R + (x i - v i)) = -(y i - v i) by ring, abs_neg]
  · simp only [↓reduceIte]
    rwa [show R + (y i - x i) - (R + (v i - x i)) = y i - v i by ring]

/-- A smooth cutoff for concentric closed chart cubes with derivative controlled by the
reciprocal of the gap between their radii. -/
theorem cubeCutoff : ∃ L : ℝ, 0 < L ∧ ∀ (x : Chart3) (r R : ℝ), 0 < r → r < R →
    ∃ η : Chart3 → ℝ, ContDiff ℝ 1 η ∧ HasCompactSupport η ∧
      tsupport η ⊆ Metric.closedBall x R ∧ (∀ y ∈ Metric.closedBall x r, η y = 1) ∧
      (∀ y, |η y| ≤ 1) ∧ ∀ y, ‖fderiv ℝ η y‖ ≤ L / (R-r) := by
  obtain ⟨C, hC, hLip⟩ := rampLipschitz
  refine ⟨6 * C, by exact_mod_cast (show (0 : NNReal) < 6 * C by positivity), ?_⟩
  intro x r R hr hR
  have hw : 0 < R - r := sub_pos.mpr hR
  let g (i : Face) := Real.smoothTransition ∘ faceArg x r R i
  let η (y : Chart3) := ∏ i : Face, g i y
  have hsm (i : Face) : ContDiff ℝ 1 (g i) :=
    (show ContDiff ℝ 1 Real.smoothTransition from Real.smoothTransition.contDiff).comp (faceSmooth x r R i)
  have hprod (s : Finset Face) (y : Chart3) : |∏ i ∈ s, g i y| ≤ 1 := by
    rw [Finset.abs_prod]
    apply Finset.prod_le_one₀ (fun _ _ => abs_nonneg _)
    intro i _
    change |Real.smoothTransition (faceArg x r R i y)| ≤ 1
    rw [abs_of_nonneg (Real.smoothTransition.nonneg _)]
    exact Real.smoothTransition.le_one _
  have hsupp : tsupport η ⊆ Metric.closedBall x R := by
    apply closure_minimal _ Metric.isClosed_closedBall
    intro y hy
    rw [Metric.mem_closedBall, dist_eq_norm, pi_norm_le_iff_of_nonneg (hr.trans hR).le]
    intro i
    change |y i - x i| ≤ R
    apply abs_le.mpr
    constructor
    · by_contra! h
      apply hy
      apply Finset.prod_eq_zero (i := (i,true)) (Finset.mem_univ _)
      apply Real.smoothTransition.zero_of_nonpos
      apply div_nonpos_of_nonpos_of_nonneg _ hw.le
      dsimp
      linarith
    · by_contra! h
      apply hy
      apply Finset.prod_eq_zero (i := (i,false)) (Finset.mem_univ _)
      apply Real.smoothTransition.zero_of_nonpos
      apply div_nonpos_of_nonpos_of_nonneg _ hw.le
      dsimp
      linarith
  refine ⟨η, contDiff_prod (fun i _ => hsm i),
    (isCompact_closedBall x R).of_isClosed_subset (isClosed_tsupport η) hsupp, hsupp, ?_,
    hprod Finset.univ, ?_⟩
  · intro y hy
    have hall : ∀ i, ‖(y-x) i‖ ≤ r := (pi_norm_le_iff_of_nonneg hr.le).mp
      (show ‖y-x‖ ≤ r by simpa only [Metric.mem_closedBall, dist_eq_norm] using hy)
    apply Finset.prod_eq_one
    rintro ⟨i,b⟩ _
    apply Real.smoothTransition.one_of_one_le
    apply (one_le_div hw).mpr
    have hi : |y i - x i| ≤ r := hall i
    rcases abs_le.mp hi with ⟨hi₁,hi₂⟩
    cases b <;> dsimp <;> linarith
  · intro y
    have hd (i : Face) : ‖fderiv ℝ (g i) y‖ ≤ (C : ℝ) / (R-r) := by
      rw [div_eq_mul_inv]
      exact norm_fderiv_le_of_lipschitz ℝ (x₀ := y) (hLip.comp (faceLipschitz x r R hw i))
    change ‖fderiv ℝ (fun v => ∏ i : Face, g i v) y‖ ≤ _
    rw [fderiv_finsetProd (fun i _ => (hsm i).differentiable (by norm_num) y)]
    calc
      _ ≤ _ := norm_sum_le _ _
      _ ≤ ∑ _i : Face, (C : ℝ) / (R-r) := by
        apply Finset.sum_le_sum
        intro i _
        rw [norm_smul, Real.norm_eq_abs]
        exact (mul_le_mul (hprod _ y) (hd i) (norm_nonneg _) zero_le_one).trans_eq (one_mul _)
      _ = _ := by simp [Face]; ring

end Penrose.Osc

open Filter Topology

namespace Penrose.Osc

/-- Energy vanishes on the limiting inner cube at the final level if the initial
energy is small enough relative to the radius and the level increment. -/
theorem levelDecay (X : ℝ → ℝ → ℝ) (R a D C : ℝ) (hr : 0 < R) (hd : 0 < D)
    (hc : 0 ≤ C) (hn : ∀ r k, 0 ≤ X r k)
    (hm : ∀ r s k l, 0 < r → r ≤ s → k ≤ l → X r l ≤ X s k)
    (hstep : ∀ r s k t, 0 < r → r < s → s ≤ R → 0 < t →
      (s - r) ^ 6 * t ^ 4 * (X r (k + t)) ^ 3 ≤ C * (X s k) ^ 5)
    (hsize : 2 ^ 31 * C * (X R a) ^ 2 ≤ R ^ 6 * D ^ 4) :
    X (R / 2) (a + D) = 0 := by
  let q (j : ℕ) := (1 / 2 : ℝ) ^ j
  let r (j : ℕ) := R * (1 / 2 + q j / 2)
  let k (j : ℕ) := a + D * (1 - q j)
  have hq (j : ℕ) : 0 < q j := by dsimp [q]; positivity
  have hqle (j : ℕ) : q j ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have hnext (j : ℕ) : q (j + 1) = q j / 2 := by dsimp [q]; rw [pow_succ]; ring
  have hrpos (j : ℕ) : 0 < r j := mul_pos hr (by have := hq j; positivity)
  have hrle (j : ℕ) : r j ≤ R := by
    calc
      _ ≤ R * 1 := mul_le_mul_of_nonneg_left (by have := hqle j; linarith) hr.le
      _ = _ := mul_one R
  have decay (j : ℕ) : X (r j) (k j) ≤ X R a * q j ^ 5 := by
    induction j with
    | zero => norm_num [r, k, q]
    | succ j ih =>
      have hgap : r j - r (j + 1) = R * q j / 4 := by dsimp [r]; rw [hnext]; ring
      have hinc : k (j + 1) = k j + D * q j / 2 := by dsimp [k]; rw [hnext]; ring
      have hdr : 0 < R * q j / 4 := by have := hq j; positivity
      have hdt : 0 < D * q j / 2 := by have := hq j; positivity
      have hstep' := hstep (r (j + 1)) (r j) (k j) (D * q j / 2) (hrpos _)
        (by linarith only [hgap, hdr]) (hrle j) hdt
      rw [hgap, ← hinc] at hstep'
      apply (pow_le_pow_iff_left₀ (hn _ _) (mul_nonneg (hn R a) (pow_nonneg (hq _).le _))
        (n := 3) (by decide)).mp
      apply le_of_mul_le_mul_left (a := (R * q j / 4) ^ 6 * (D * q j / 2) ^ 4) _
        (mul_pos (pow_pos hdr _) (pow_pos hdt _))
      calc
        _ ≤ C * X (r j) (k j) ^ 5 := hstep'
        _ ≤ C * (X R a * q j ^ 5) ^ 5 :=
          mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (hn _ _) ih _) hc
        _ ≤ _ := by
          rw [hnext]
          have hfactor := mul_le_mul_of_nonneg_right hsize
            (show 0 ≤ (X R a) ^ 3 * q j ^ 25 / 2 ^ 31 from
              div_nonneg (mul_nonneg (pow_nonneg (hn _ _) _) (pow_nonneg (hq _).le _)) (by positivity))
          linarith only [hfactor]
  have hqzero : Tendsto q atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have hlim : Tendsto (fun j => X R a * q j ^ 5) atTop (𝓝 0) := by
    simpa using (hqzero.pow 5).const_mul (X R a)
  apply le_antisymm _ (hn _ _)
  apply ge_of_tendsto' hlim
  intro j
  apply (hm _ _ _ _ (half_pos hr) _ _).trans (decay j)
  · dsimp [r]
    nlinarith only [mul_nonneg hr.le (hq j).le]
  · dsimp [k]
    nlinarith only [mul_nonneg hd.le (hq j).le]

end Penrose.Osc

open Set MeasureTheory

namespace Penrose.Osc

/-- Integrating a continuously extended slope gives a C¹ continuation of the
left branch, affine wherever the slope is held at its endpoint value. -/
private theorem extendSlope (M : ℝ) (f k : ℝ → ℝ) (hc : Continuous k)
    (hf : ∀ t ≤ M, HasDerivAt f (k t) t) (hk : ∀ t ≥ M, k t = k M) :
    ∃ F : ℝ → ℝ, ContDiff ℝ 1 F ∧ deriv F = k ∧
      (∀ t ≤ M, F t = f t) ∧ ∀ t ≥ M, F t = f M + (t - M) * k M := by
  let F (t : ℝ) := f M + ∫ s in M..t, k s
  have hd (t : ℝ) : HasDerivAt F (k t) t := by
    apply HasDerivAt.const_add
    exact intervalIntegral.integral_hasDerivAt_right (hc.intervalIntegrable _ _)
      hc.stronglyMeasurable.stronglyMeasurableAtFilter hc.continuousAt
  have he : deriv F = k := funext (fun t => (hd t).deriv)
  refine ⟨F, contDiff_one_iff_deriv.mpr ⟨fun t => (hd t).differentiableAt, he ▸ hc⟩, he, ?_, ?_⟩
  · intro t ht
    have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := M) (b := t) (f := f)
      (fun s hs => hf s (uIcc_of_ge ht ▸ hs : s ∈ Icc t M).2) (hc.intervalIntegrable _ _)
    simp [F, h]
  · intro t ht
    have h : (∫ s in M..t, k s) = ∫ _ in M..t, k M :=
      intervalIntegral.integral_congr (fun s hs => hk s (uIcc_of_le ht ▸ hs : s ∈ Icc M t).1)
    simp [F, h, intervalIntegral.integral_const, smul_eq_mul]

/-- Reciprocal and negative logarithm tests with bounded slopes on the whole real line. -/
theorem logProfiles (M δ : ℝ) (hδ : 0 < δ) :
    ∃ H W : ℝ → ℝ, ContDiff ℝ 1 H ∧ ContDiff ℝ 1 W ∧
      (∀ t, |deriv H t| ≤ 1 / δ ^ 2) ∧ (∀ t, |deriv W t| ≤ 1 / δ) ∧
      ∀ t ≤ M, H t = 1 / (M - t + δ) ∧ W t = -Real.log (M - t + δ) ∧
        deriv W t = H t ∧ deriv H t = (H t) ^ 2 := by
  let k (t : ℝ) := 1 / (max (M - t) 0 + δ)
  have hd (t : ℝ) : 0 < max (M - t) 0 + δ :=
    add_pos_of_nonneg_of_pos (le_max_right _ _) hδ
  have hc : Continuous k :=
    continuous_const.div (((continuous_const.sub continuous_id).max continuous_const).add
      continuous_const) (fun t => (hd t).ne')
  have hk (t : ℝ) (ht : M ≤ t) : k t = k M := by
    simp [k, max_eq_right (sub_nonpos.mpr ht)]
  have hleft (t : ℝ) (ht : t ≤ M) : k t = 1 / (M - t + δ) := by
    simp [k, max_eq_left (sub_nonneg.mpr ht)]
  have hlin (t : ℝ) : HasDerivAt (fun s => M - s + δ) (-1) t :=
    ((hasDerivAt_id t).const_sub M).add_const δ
  have hpos (t : ℝ) (ht : t ≤ M) : 0 < M - t + δ := add_pos_of_nonneg_of_pos (sub_nonneg.mpr ht) hδ
  obtain ⟨H, hH, dH, Hl, _⟩ := extendSlope M (fun t => 1 / (M - t + δ)) (fun t => k t ^ 2)
    (hc.pow 2) (fun t ht => by
      simpa only [hleft t ht, one_div, inv_pow, neg_neg, Pi.inv_def] using (hlin t).inv (hpos t ht).ne')
    (fun t ht => congrArg (· ^ 2) (hk t ht))
  obtain ⟨W, hW, dW, Wl, _⟩ := extendSlope M (fun t => -Real.log (M - t + δ)) k hc
    (fun t ht => by
      simpa only [hleft t ht, neg_div, neg_neg, Pi.neg_def] using ((hlin t).log (hpos t ht).ne').neg) hk
  have kn (t : ℝ) : 0 ≤ k t := one_div_nonneg.mpr (hd t).le
  have kb (t : ℝ) : k t ≤ 1 / δ :=
    one_div_le_one_div_of_le hδ (le_add_of_nonneg_left (le_max_right _ _))
  refine ⟨H, W, hH, hW, ?_, ?_, ?_⟩
  · intro t
    rw [dH, abs_of_nonneg (sq_nonneg (k t)), ← one_div_pow]
    exact pow_le_pow_left₀ (kn t) (kb t) 2
  · intro t
    rw [dW, abs_of_nonneg (kn t)]
    exact kb t
  · intro t ht
    exact ⟨Hl t ht, Wl t ht, by rw [dW, hleft t ht, Hl t ht],
      by rw [dH, Hl t ht, ← hleft t ht]⟩

end Penrose.Osc

open Set

namespace Penrose.Osc

noncomputable def ramp (k s t : ℝ) : ℝ := (max (t-k) 0)^2 / (s + max (t-k) 0)

private theorem ramp_hasDerivAt (k s t : ℝ) (hs : 0 < s) : HasDerivAt (ramp k s)
    (max (t-k) 0 * (2*s + max (t-k) 0) / (s + max (t-k) 0)^2) t := by
  let d (t : ℝ) := max (t-k) 0 * (2*s + max (t-k) 0) / (s + max (t-k) 0)^2
  change HasDerivAt (ramp k s) (d t) t
  have below (u : ℝ) (hu : u ∈ Iic k) : ramp k s u = 0 := by
    simp [ramp, max_eq_right (sub_nonpos.mpr (mem_Iic.mp hu))]
  have above (u : ℝ) (hu : u ∈ Ici k) : ramp k s u = (u-k)^2 / (s + (u-k)) := by
    simp only [ramp, max_eq_left (sub_nonneg.mpr (mem_Ici.mp hu))]
  have leftH (ht : t ≤ k) : HasDerivWithinAt (ramp k s) (d t) (Iic k) t := by
    rw [show d t = 0 by simp [d, max_eq_right (sub_nonpos.mpr ht)]]
    exact (hasDerivAt_const t (0 : ℝ)).hasDerivWithinAt.congr below (below t ht)
  have rightH (ht : k ≤ t) : HasDerivWithinAt (ramp k s) (d t) (Ici k) t := by
    have hden : 0 < s + (t-k) := by linarith
    have du : HasDerivAt (fun u : ℝ => u-k) 1 t := (hasDerivAt_id t).sub_const k
    have hd : HasDerivAt (fun u : ℝ => (u-k)^2 / (s + (u-k))) (d t) t := by
      apply ((du.pow 2).div (du.const_add s) hden.ne').congr_deriv
      simp only [Pi.pow_apply, Nat.cast_ofNat, Nat.reduceSub, pow_one, mul_one,
        d, max_eq_left (sub_nonneg.mpr ht)]
      ring
    exact hd.hasDerivWithinAt.congr above (above t ht)
  rcases lt_trichotomy t k with h | h | h
  · exact (leftH h.le).hasDerivAt (Iic_mem_nhds h)
  · simpa only [Iic_union_Ici, hasDerivWithinAt_univ] using (leftH h.le).union (rightH h.ge)
  · exact (rightH h.le).hasDerivAt (Ici_mem_nhds h)

theorem ramp_data (k s : ℝ) (hs : 0 < s) : ContDiff ℝ 1 (ramp k s) ∧ ∀ t : ℝ,
    0 ≤ deriv (ramp k s) t ∧ deriv (ramp k s) t ≤ 1 ∧
    (ramp k s t)^2 ≤ deriv (ramp k s) t * (max (t-k) 0)^2 ∧
    max (t-(k+s)) 0 ≤ ramp k s t := by
  have hd (t : ℝ) := (ramp_hasDerivAt k s t hs).deriv
  constructor
  · apply contDiff_one_iff_deriv.mpr
    refine ⟨fun t => (ramp_hasDerivAt k s t hs).differentiableAt, ?_⟩
    rw [show deriv (ramp k s) = _ from funext hd]
    exact Continuous.div (by fun_prop) (by fun_prop) (fun t => by positivity)
  intro t
  rw [hd, ramp]
  let q := max (t-k) 0
  have hq : 0 ≤ q := le_max_right _ _
  have hden : 0 < s + q := by linarith
  change 0 ≤ q * (2*s+q) / (s+q)^2 ∧ q * (2*s+q) / (s+q)^2 ≤ 1 ∧
    (q^2 / (s+q))^2 ≤ q * (2*s+q) / (s+q)^2 * q^2 ∧ max (t-(k+s)) 0 ≤ q^2/(s+q)
  refine ⟨by positivity, (div_le_iff₀ (sq_pos_of_pos hden)).mpr (by nlinarith [sq_nonneg s]), ?_, ?_⟩
  · rw [div_pow, div_mul_eq_mul_div]
    apply div_le_div_of_nonneg_right _ (sq_nonneg _)
    nlinarith [mul_nonneg hs.le (pow_nonneg hq 3)]
  · apply max_le _ (by positivity)
    have hle : t-(k+s) ≤ q-s := by linarith [le_max_left (t-k) (0 : ℝ)]
    apply hle.trans ((le_div_iff₀ hden).mpr ?_)
    nlinarith [sq_nonneg s]

end Penrose.Osc

open MeasureTheory Metric Penrose.Flat Penrose.Decay

namespace Penrose.Osc

/-- If the upper-level threshold is separated from the logarithmic mean by L,
the logarithmic variance bounds the squared upper-level excess. -/
theorem logTail (u w : Sq ℝ) (x : Chart3) (R M δ L : ℝ)
    (hr : 0 < R) (hd : 0 < δ) (hl : 0 < L)
    (hu : ∀ᵐ y ∂volume.restrict (closedBall x R), u y ≤ M)
    (hw : ∀ᵐ y ∂volume.restrict (closedBall x R), w y = -Real.log (M - u y + δ))
    (hmean : ballMean w x R + L ≤ -Real.log (2 * δ)) :
    L ^ 2 * (∫ y in closedBall x R, (max (u y - (M - δ)) 0) ^ 2) ≤
      δ ^ 2 * (∫ y in closedBall x R, (w y - ballMean w x R) ^ 2) := by
  let S := closedBall x R
  have hfin : volume S ≠ ⊤ :=
    (lt_of_le_of_lt (measure_mono (closedBall_subset_ball (lt_add_of_pos_right R hr)))
      measure_ball_lt_top).ne
  let : IsFiniteMeasure (volume.restrict S) := isFiniteMeasure_restrict.mpr hfin
  have he : MemLp (fun y => max (u y - (M - δ)) 0) 2 (volume.restrict S) :=
    (((Lp.memLp u).restrict S).sub (memLp_const (M - δ))).pos_part
  have hv : MemLp (fun y => w y - ballMean w x R) 2 (volume.restrict S) :=
    ((Lp.memLp w).restrict S).sub (memLp_const (ballMean w x R))
  rw [← integral_const_mul, ← integral_const_mul]
  apply integral_mono_ae (he.integrable_sq.const_mul _) (hv.integrable_sq.const_mul _)
  filter_upwards [hu, hw] with y huy hwy
  by_cases hs : u y ≤ M - δ
  · simpa only [max_eq_right (sub_nonpos.mpr hs), zero_pow (by norm_num : 2 ≠ 0), mul_zero] using
      mul_nonneg (sq_nonneg δ) (sq_nonneg (w y - ballMean w x R))
  · have hlog := Real.log_le_log (by linarith : 0 < M - u y + δ)
        (by linarith : M - u y + δ ≤ 2 * δ)
    have hdev : L ≤ w y - ballMean w x R := by linarith
    have hexc : max (u y - (M - δ)) 0 ≤ δ := max_le (by linarith) hd.le
    rw [mul_comm (L ^ 2)]
    exact mul_le_mul (pow_le_pow_left₀ (le_max_right _ _) hexc 2)
      (pow_le_pow_left₀ hl.le hdev 2) (sq_nonneg _) (sq_nonneg _)

end Penrose.Osc

open Penrose.Flat MeasureTheory Metric

namespace Penrose.Osc

noncomputable def excess (u : Sq ℝ) (x : Chart3) (r k : ℝ) : ℝ :=
  ∫ y in closedBall x r, (max (u y - k) 0) ^ 2

theorem excessInt (u : Sq ℝ) (x : Chart3) (r k : ℝ) :
    IntegrableOn (fun y => (max (u y - k) 0) ^ 2) (closedBall x r) volume := by
  let : IsFiniteMeasure (volume.restrict (closedBall x r)) :=
    isFiniteMeasure_restrict.mpr (isCompact_closedBall x r).measure_lt_top.ne
  have h : MemLp (fun y => max (u y - k) 0) 2 (volume.restrict (closedBall x r)) :=
    (((Lp.memLp u).restrict _).sub (memLp_const k)).sup (memLp_const 0)
  exact h.integrable_sq

theorem excess_nonneg (u : Sq ℝ) (x : Chart3) (r k : ℝ) : 0 ≤ excess u x r k :=
  integral_nonneg fun y => sq_nonneg (max (u y - k) 0)

theorem excess_mono (u : Sq ℝ) (x : Chart3) (r s k l : ℝ) (_hr : 0 < r) (hs : r ≤ s)
    (hkl : k ≤ l) : excess u x r l ≤ excess u x s k := by
  calc
    excess u x r l ≤ excess u x r k :=
      integral_mono (excessInt u x r l) (excessInt u x r k) fun y =>
        pow_le_pow_left₀ (le_max_right _ _) (max_le_max_right 0 (sub_le_sub_left hkl (u y))) 2
    _ ≤ excess u x s k := setIntegral_mono_set (excessInt u x s k)
      (.of_forall fun y => sq_nonneg (max (u y - k) 0))
      (.of_forall fun _ hy => closedBall_subset_closedBall hs hy)

theorem excess_zero (u : Sq ℝ) (x : Chart3) (r k : ℝ) :
    excess u x r k = 0 ↔ ∀ᵐ y ∂volume.restrict (closedBall x r), u y ≤ k := by
  unfold excess
  rw [integral_eq_zero_iff_of_nonneg (fun y => sq_nonneg _) (excessInt u x r k)]
  apply Filter.eventually_congr (.of_forall fun y => ?_)
  change (max (u y - k) 0) ^ 2 = 0 ↔ _
  rw [sq_eq_zero_iff, max_eq_right_iff, sub_nonpos]

end Penrose.Osc

open MeasureTheory Metric Set Filter

namespace Penrose.Osc

open Penrose.Flat

/-- The cubic moment bound on a finite measure space, obtained by integrating the
supporting line to the cube at the mean of a nonnegative function. -/
private theorem cubeMoment {α : Type*} [MeasurableSpace α] (μ : Measure α) [IsFiniteMeasure μ]
    (f : α → ℝ) (hf : Integrable f μ) (hf₃ : Integrable (fun x => f x ^ 3) μ)
    (hn : ∀ x, 0 ≤ f x) :
    (∫ x, f x ∂μ) ^ 3 ≤ (∫ x, f x ^ 3 ∂μ) * (μ.real univ) ^ 2 := by
  by_cases hzero : μ.real univ = 0
  · have hμ : μ = 0 := Measure.measure_univ_eq_zero.mp ((measureReal_eq_zero_iff (measure_ne_top _ _)).mp hzero)
    simp [hμ]
  let a := ∫ x, f x ∂μ
  let v := μ.real univ
  have ha : 0 ≤ a := integral_nonneg hn
  have hv : 0 < v := lt_of_le_of_ne measureReal_nonneg (Ne.symm hzero)
  have hd := (hf₃.const_mul (v^3)).add (integrable_const (μ := μ) (2*a^3))
  have h :
      (∫ x, (3*v*a^2) * f x ∂μ) ≤ ∫ x, v^3 * f x ^ 3 + 2*a^3 ∂μ := by
    apply integral_mono (hf.const_mul _) hd
    intro x
    have hsq := mul_nonneg (sq_nonneg (v * f x - a)) (add_nonneg (mul_nonneg hv.le (hn x)) (mul_nonneg (by norm_num : (0:ℝ) ≤ 2) ha))
    dsimp
    nlinarith only [hsq]
  rw [integral_add (hf₃.const_mul _) (integrable_const _), integral_const_mul,
    integral_const_mul, integral_const, smul_eq_mul] at h
  change (3*v*a^2)*a ≤ v^3 * (∫ x, f x ^ 3 ∂μ) + v * (2*a^3) at h
  apply (mul_le_mul_iff_of_pos_left hv).mp
  change v * a^3 ≤ _
  nlinarith only [h]

theorem stepMoment (u w : Sq ℝ) (x : Chart3) (r R k s : ℝ) (hr : 0 < r) (hR : r ≤ R)
    (hs : 0 < s) (hi : Integrable (fun t => |w t|^6) volume)
    (hw : ∀ᵐ t ∂volume.restrict (closedBall x r), max (u t-(k+s)) 0 ≤ w t) :
    s^4 * (∫ y in closedBall x r, (max (u y-(k+s)) 0)^2)^3 ≤
      (∫ t, |w t|^6) * (∫ y in closedBall x R, (max (u y-k) 0)^2)^2 := by
  let E := closedBall x r ∩ {t | k+s < u t}
  have hE : MeasurableSet E := measurableSet_closedBall.inter
    (measurableSet_lt measurable_const (Lp.stronglyMeasurable u).measurable)
  have hEr : E ⊆ closedBall x r := inter_subset_left
  let _ : IsFiniteMeasure (volume.restrict E) := isFiniteMeasure_restrict.mpr
    ((measure_mono hEr).trans_lt measure_closedBall_lt_top).ne
  have hind : (∫ y in closedBall x r, (max (u y-(k+s)) 0)^2) =
      ∫ y in E, (max (u y-(k+s)) 0)^2 := by
    apply setIntegral_eq_of_subset_of_forall_sdiff_eq_zero measurableSet_closedBall hEr
    intro y hy
    have hle : u y ≤ k+s := le_of_not_gt fun h => hy.2 ⟨hy.1, h⟩
    simp [max_eq_right (sub_nonpos.mpr hle)]
  have h2 : (∫ y in E, (max (u y-(k+s)) 0)^2) ≤ ∫ y in E, (w y)^2 := by
    apply integral_mono_ae ((excessInt u x r (k+s)).mono_set hEr) (Lp.memLp w).integrable_sq.integrableOn
    filter_upwards [hw.filter_mono (ae_mono (Measure.restrict_mono hEr le_rfl))] with y hy
    exact pow_le_pow_left₀ (le_max_right _ _) hy 2
  have heq (t : Chart3) : ((w t)^2)^3 = |w t|^6 := by
    rw [← pow_mul, ← abs_pow, abs_of_nonneg (by positivity)]
  have h6 : Integrable (fun t => ((w t)^2)^3) volume := by simpa only [heq] using hi
  have hc := cubeMoment (volume.restrict E) (fun t => (w t)^2)
    (Lp.memLp w).integrable_sq.integrableOn h6.integrableOn (fun t => sq_nonneg _)
  simp only [heq, measureReal_restrict_apply_univ] at hc
  have hex :
      s^2 * volume.real E ≤ ∫ y in closedBall x R, (max (u y-k) 0)^2 := calc
    _ = ∫ _ in E, s^2 := by rw [setIntegral_const, smul_eq_mul, mul_comm]
    _ ≤ ∫ y in E, (max (u y-k) 0)^2 := by
      apply integral_mono_ae (integrable_const _) ((excessInt u x r k).mono_set hEr)
      filter_upwards [ae_restrict_mem hE] with y hy
      have hy' : k+s < u y := hy.2
      exact pow_le_pow_left₀ hs.le ((by linarith : s ≤ u y-k).trans (le_max_left _ _)) 2
    _ ≤ ∫ y in closedBall x r, (max (u y-k) 0)^2 := setIntegral_mono_set (excessInt u x r k)
      (Eventually.of_forall fun _ => sq_nonneg _) (Eventually.of_forall hEr)
    _ ≤ _ := excess_mono u x r R k k hr hR le_rfl
  have hw6 : (∫ t in E, |w t|^6) ≤ ∫ t, |w t|^6 :=
    setIntegral_le_integral hi (Eventually.of_forall fun _ => by positivity)
  rw [hind]
  calc
    _ ≤ s^4 * (∫ y in E, (w y)^2)^3 :=
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (integral_nonneg fun _ => sq_nonneg _) h2 3)
        (by positivity)
    _ ≤ s^4 * ((∫ y in E, |w y|^6) * (volume.real E)^2) :=
      mul_le_mul_of_nonneg_left hc (by positivity)
    _ = (∫ y in E, |w y|^6) * (s^2 * volume.real E)^2 := by ring
    _ ≤ _ := mul_le_mul hw6 (pow_le_pow_left₀ (mul_nonneg (sq_nonneg _) measureReal_nonneg) hex 2)
      (sq_nonneg _) (integral_nonneg fun _ => by positivity)

end Penrose.Osc

open Set Filter MeasureTheory Topology

namespace Penrose.Osc
open Penrose.Decay Penrose.Flat

theorem graphNeg {u : Sq ℝ} {G : Sq Cov} (h : Graph u G) : Graph (-u) (-G) := by
  obtain ⟨s, hs, hlim⟩ := mem_closure_iff_seq_limit.mp h
  apply mem_closure_iff_seq_limit.mpr
  refine ⟨fun n => -(s n), ?_, hlim.neg⟩
  intro n
  obtain ⟨f,hf,hc,hv,hd⟩ := hs n
  refine ⟨-f,hf.neg,hc.neg,?_,?_⟩
  · filter_upwards [Lp.coeFn_neg (s n).1,hv] with x hx he
    exact hx.trans (congrArg Neg.neg he)
  · filter_upwards [Lp.coeFn_neg (s n).2,hd] with x hx he
    change (-(s n).2) x = fderiv ℝ (-f) x
    rw [hx, Pi.neg_apply, he, fderiv_neg]

theorem harmonicNeg {Q K : Set Chart3} {T : Chart3 → Cov → Cov → ℝ} {G : Sq Cov}
    (ht : Elliptic K T) (h : Harmonic Q T G) : Harmonic Q T (-G) := by
  intro φ hφ hc hs
  calc
    (∫ y in Q, T y ((-G) y) (fderiv ℝ φ y)) = ∫ y in Q, -T y (G y) (fderiv ℝ φ y) := by
      apply integral_congr_ae
      filter_upwards [ae_restrict_of_ae (Lp.coeFn_neg G)] with y hy
      rw [hy, Pi.neg_apply]
      have hneg : (-1 : ℝ) • G y = -G y := by
        ext v
        simp [smul_apply, smul_eq_mul]
      simpa only [hneg, neg_one_mul] using ht.scale y (-1) (G y) (fderiv ℝ φ y)
    _ = 0 := by rw [integral_neg, h φ hφ hc hs, neg_zero]

theorem energyNeg (G : Sq Cov) (Q : Set Chart3) :
    (∫ t in Q, ‖(-G) t‖^2) = ∫ t in Q, ‖G t‖^2 := by
  apply integral_congr_ae
  filter_upwards [ae_restrict_of_ae (Lp.coeFn_neg G)] with t ht
  rw [ht, Pi.neg_apply, norm_neg]

end Penrose.Osc

namespace Penrose.Osc

/-- Choose a discrete quarter-scale above the requested scale and express the
corresponding geometric contraction as a power law. -/
theorem geometricChoice (q : ℝ) (hq : 0 < q) (hl : q < 1) :
    ∃ γ : ℝ, 0 < γ ∧ ∀ t ∈ Set.Ioo (0 : ℝ) (1 / 4), ∃ n : ℕ,
      t ≤ (1 / 4 : ℝ) ^ n / 4 ∧ q ^ n ≤ (16 : ℝ) ^ γ * t ^ γ := by
  let γ := Real.log q / Real.log (1 / 4)
  have hb : Real.log (1 / 4) < 0 := Real.log_neg (by norm_num) (by norm_num)
  have hg : 0 < γ := div_pos_of_neg_of_neg (Real.log_neg hq hl) hb
  have hbase : (1 / 4 : ℝ) ^ γ = q := by
    rw [Real.rpow_def_of_pos (by norm_num)]
    have he : Real.log (1 / 4) * γ = Real.log q := by
      dsimp [γ]
      field_simp [ne_of_lt hb]
    rw [he, Real.exp_log hq]
  refine ⟨γ, hg, ?_⟩
  rintro t ⟨ht, ht'⟩
  obtain ⟨n, hlo, hhi⟩ := exists_nat_pow_near_of_lt_one (x := 4 * t) (y := 1 / 4)
    (by positivity) (by linarith) (by norm_num) (by norm_num)
  refine ⟨n, by linarith only [hhi], ?_⟩
  rw [pow_succ] at hlo
  calc
    q ^ n = ((1 / 4 : ℝ) ^ γ) ^ n := by rw [hbase]
    _ = ((1 / 4 : ℝ) ^ n) ^ γ := Real.rpow_pow_comm (by norm_num) _ _
    _ ≤ (16 * t) ^ γ := Real.rpow_le_rpow (by positivity) (by linarith only [hlo]) hg.le
    _ = _ := Real.mul_rpow (by norm_num) ht.le

end Penrose.Osc

open Set

namespace Penrose.Osc

/-- A single relative cutoff separates logarithmic levels at every positive scale. -/
theorem logThreshold (D L : ℝ) (hd : 0 ≤ D) (hl : 0 < L) :
    ∃ ε : ℝ, 0 < ε ∧ ε < 1 ∧ ∀ H : ℝ, 0 < H →
      -Real.log (H / 2) + 2 * D + L ≤ -Real.log (2 * (ε * H)) := by
  let ε := Real.exp (-(2 * D + L)) / 4
  have hle : Real.exp (-(2 * D + L)) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith)
  refine ⟨ε, div_pos (Real.exp_pos _) (by norm_num), ?_, ?_⟩
  · dsimp [ε]
    linarith
  · intro H hH
    have hprod : 2 * (ε * H) = (H / 2) * Real.exp (-(2 * D + L)) := by
      dsimp [ε]
      ring
    rw [hprod, Real.log_mul (ne_of_gt (by positivity)) (Real.exp_pos _).ne', Real.log_exp]
    linarith

/-- At each point of an interval, one endpoint lies at least half its length away.
The corresponding negative logarithm is bounded by the midpoint value. -/
theorem logAlternative (a b u δ : ℝ) (h : a < b) (hu : u ∈ Icc a b) (hd : 0 < δ) :
    min (-Real.log (b - u + δ)) (-Real.log (-a - (-u) + δ)) ≤
      -Real.log ((b - a) / 2) := by
  have hhalf : 0 < (b - a) / 2 := by linarith
  obtain ⟨hau, hub⟩ := hu
  rcases le_total (u - a) (b - u) with hleft | hright
  · exact (min_le_left _ _).trans (neg_le_neg (Real.log_le_log hhalf (by linarith)))
  · exact (min_le_right _ _).trans (neg_le_neg (Real.log_le_log hhalf (by linarith)))

end Penrose.Osc

open Penrose.Flat Penrose.Decay MeasureTheory Metric

namespace Penrose.Osc

theorem smallerMean (u v : Sq ℝ) (x : Chart3) (R D M : ℝ) (hr : 0 < R) (hd : 0 ≤ D)
    (hu : (∫ t in closedBall x R, (u t - ballMean u x R) ^ 2) ≤
      volume.real (closedBall x R) * D ^ 2)
    (hv : (∫ t in closedBall x R, (v t - ballMean v x R) ^ 2) ≤
      volume.real (closedBall x R) * D ^ 2)
    (h : ∀ᵐ t ∂volume.restrict (closedBall x R), min (u t) (v t) ≤ M) :
    min (ballMean u x R) (ballMean v x R) ≤ M + 2 * D := by
  let Q := closedBall x R
  let V := volume.real Q
  let m (f : Sq ℝ) := ballMean f x R
  let dev (f : Sq ℝ) (t : Chart3) := |f t - m f|
  have hV : 0 < V := by
    change 0 < volume.real (closedBall x R)
    rw [ballVol x hr]
    positivity
  have hfin : volume Q ≠ ⊤ := (isCompact_closedBall x R).measure_lt_top.ne
  let : IsFiniteMeasure (volume.restrict Q) := isFiniteMeasure_restrict.mpr hfin
  have hint (f : Sq ℝ) : IntegrableOn (dev f) Q :=
    ((integrableOn_Lp_of_measure_ne_top f (by norm_num) hfin).sub (integrable_const (m f))).abs
  have hdev (f : Sq ℝ) (hf : (∫ t in Q, (f t - m f) ^ 2) ≤ V * D ^ 2) :
      (∫ t in Q, dev f t) ≤ V * D := by
    apply le_of_sq_le_sq _ (mul_nonneg hV.le hd)
    calc
      _ ≤ V * (∫ t in Q, (f t - m f) ^ 2) := meanL1 f x R hr
      _ ≤ V * (V * D ^ 2) := mul_le_mul_of_nonneg_left hf hV.le
      _ = _ := by ring
  have hpoint : ∀ᵐ t ∂volume.restrict Q, min (m u) (m v) ≤ M + dev u t + dev v t := by
    filter_upwards [h] with t ht
    dsimp only [dev]
    rcases min_le_iff.mp ht with ht | ht
    · linarith only [min_le_left (m u) (m v), neg_le_abs (u t - m u), abs_nonneg (v t - m v), ht]
    · linarith only [min_le_right (m u) (m v), neg_le_abs (v t - m v), abs_nonneg (u t - m u), ht]
  have hplus : IntegrableOn (fun t => M + dev u t) Q := (integrable_const M).add (hint u)
  have hsum := integral_mono_ae (integrable_const (min (m u) (m v))) (hplus.add (hint v)) hpoint
  change (∫ _ in Q, min (m u) (m v)) ≤ ∫ t in Q, M + dev u t + dev v t at hsum
  rw [setIntegral_const, integral_add hplus (hint v), integral_add (integrable_const M) (hint u),
    setIntegral_const, smul_eq_mul, smul_eq_mul] at hsum
  change V * min (m u) (m v) ≤ V * M + _ + _ at hsum
  apply le_of_mul_le_mul_left (a := V) _ hV
  change V * min (m u) (m v) ≤ V * (M + 2 * D)
  linarith only [hsum, hdev u hu, hdev v hv]

end Penrose.Osc

open MeasureTheory Metric

namespace Penrose.Osc

open Penrose.Flat

/-- Almost-everywhere containment of a scalar field in an ordered interval on
a closed chart cube. -/
def Band (u : Sq ℝ) (x : Chart3) (R a b : ℝ) : Prop :=
  a ≤ b ∧ ∀ᵐ y ∂volume.restrict (closedBall x R), u y ∈ Set.Icc a b

theorem Band.mono {u : Sq ℝ} {x : Chart3} {R a b : ℝ}
    (h : Band u x R a b) {r : ℝ} (hr : r ≤ R) : Band u x r a b :=
  ⟨h.1, ae_restrict_of_ae_restrict_of_subset (closedBall_subset_closedBall hr) h.2⟩

/-- At the nth quarter-scale, a one-step oscillation contraction bounds the
essential range by an interval of width at most qⁿ times the initial width. -/
theorem bands (u : Sq ℝ) (x : Chart3) (R a b q : ℝ) (hr : 0 < R) (hq : 0 ≤ q)
    (h : Band u x (R / 2) a b)
    (hstep : ∀ r, 0 < r → r ≤ R / 2 → ∀ l m, Band u x r l m →
      ∃ l' m', Band u x (r / 4) l' m' ∧ m' - l' ≤ q * (m - l)) (n : ℕ) :
    ∃ l m, Band u x (R / 2 * (1 / 4 : ℝ) ^ n) l m ∧ m - l ≤ q ^ n * (b - a) := by
  induction n with
  | zero => exact ⟨a, b, by simpa using h, by simp⟩
  | succ n ih =>
    obtain ⟨l, m, hband, hwidth⟩ := ih
    have hrad : R / 2 * (1 / 4 : ℝ) ^ n ≤ R / 2 :=
      mul_le_of_le_one_right (half_pos hr).le (pow_le_one₀ (by norm_num) (by norm_num))
    obtain ⟨l', m', hband', hwidth'⟩ := hstep _ (by positivity) hrad l m hband
    refine ⟨l', m', ?_, ?_⟩
    · convert hband' using 2
      rw [pow_succ]
      ring
    · calc
        _ ≤ q * (m - l) := hwidth'
        _ ≤ q * (q ^ n * (b - a)) := mul_le_mul_of_nonneg_left hwidth hq
        _ = _ := by rw [pow_succ]; ring

end Penrose.Osc

namespace Penrose.Osc

/-- A fixed smallness constant suffices at all radii and level gaps. -/
theorem smallExcess (C D : ℝ) (hc : 0 < C) (hd : 0 < D) :
    ∃ L : ℝ, 0 < L ∧ ∀ (R δ X : ℝ), 0 < R → 0 < δ → 0 ≤ X →
      L^2 * X ≤ δ^2 * ((2*R)^3 * D^2) → C*X^2 ≤ R^6 * (δ/2)^4 := by
  let L := max 1 (1024*C*D^4)
  have hL : 1 ≤ L := le_max_left _ _
  have hL₀ : 0 < L := (show 0 < 1024*C*D^4 by positivity).trans_le (le_max_right _ _)
  have hL₄ : 1024*C*D^4 ≤ L^4 :=
    (le_max_right _ _).trans (le_self_pow₀ hL (by norm_num))
  refine ⟨L, hL₀, ?_⟩
  intro R δ X hR hδ hX hsmall
  have hs := pow_le_pow_left₀ (mul_nonneg (sq_nonneg L) hX) hsmall 2
  apply (mul_le_mul_iff_of_pos_right (pow_pos hL₀ 4)).mp
  calc
    C * X^2 * L^4 = C * (L^2 * X)^2 := by ring
    _ ≤ C * (δ^2 * ((2*R)^3 * D^2))^2 := mul_le_mul_of_nonneg_left hs hc.le
    _ = (R^6 * (δ/2)^4) * (1024*C*D^4) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hL₄ (by positivity)

/-- Uniform decay for all relative radii, using the energy bound on larger scales. -/
theorem geometricEnergy (J K γ : ℝ) (hj : 0 < J) (hk : 0 < K) (hg : 0 < γ) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ (R t Q E F W Δ : ℝ), 0 < R → 0 < t → t < 1 →
      0 ≤ Q → 0 ≤ E → 0 ≤ F → 0 ≤ W → 0 ≤ Δ → F ≤ E →
      (t < 1/4 → Q ≤ (16:ℝ)^γ*t^γ ∧ R*W^2 ≤ K*E ∧ Δ ≤ Q*W ∧ F ≤ J*(t*R)*Δ^2) →
      F ≤ (C*t^(1/2+γ))^2 * E := by
  let a : ℝ := 1/2+γ
  have ha : 0 ≤ a := by dsimp [a]; linarith
  let B : ℝ := Real.sqrt (J*K) * (16:ℝ)^γ
  have hB : 0 ≤ B := by dsimp [B]; positivity
  let C := max ((4:ℝ)^a) B
  have hlarge : (4:ℝ)^a ≤ C := le_max_left _ _
  have hsmall : B ≤ C := le_max_right _ _
  refine ⟨C, (Real.one_le_rpow (by norm_num) ha).trans hlarge, ?_⟩
  intro R t Q E F W Δ hR ht _ hQ hE _ _ hΔ hFE hcase
  have htₐ := Real.rpow_nonneg ht.le a
  by_cases ht' : t < 1/4
  · obtain ⟨h1, h2, h3, h4⟩ := hcase ht'
    have ht₂ : (t^a)^2 = t * (t^γ)^2 := by
      rw [show a = 1/2 + γ from rfl, Real.rpow_add ht, ← Real.sqrt_eq_rpow, mul_pow, Real.sq_sqrt ht.le]
    calc
      F ≤ J*(t*R)*(Q*W)^2 :=
        h4.trans (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hΔ h3 2) (by positivity))
      _ = J*t * Q^2 * (R*W^2) := by ring
      _ ≤ J*t * (((16:ℝ)^γ*t^γ)^2) * (K*E) :=
        mul_le_mul (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hQ h1 2) (by positivity))
          h2 (by positivity) (by positivity)
      _ = (B*t^a)^2 * E := by
        rw [mul_pow B, ht₂]
        dsimp [B]
        rw [mul_pow (Real.sqrt _), Real.sq_sqrt (mul_nonneg hj.le hk.le)]
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_right
        (pow_le_pow_left₀ (mul_nonneg hB htₐ) (mul_le_mul_of_nonneg_right hsmall htₐ) 2) hE
  · have h₄ : 1 ≤ 4*t := by linarith
    have hscale : 1 ≤ C*t^a := calc
      1 ≤ (4*t)^a := Real.one_le_rpow h₄ ha
      _ = (4:ℝ)^a*t^a := Real.mul_rpow (by norm_num) ht.le
      _ ≤ _ := mul_le_mul_of_nonneg_right hlarge htₐ
    exact hFE.trans (le_mul_of_one_le_left hE (hscale.trans (le_self_pow₀ hscale (by norm_num))))

end Penrose.Osc

open MeasureTheory Set Metric Filter

namespace Penrose.Osc
open Penrose.Flat Penrose.Decay

private theorem twoSidedExcess (u : Sq ℝ) (G : Sq Cov) (x : Chart3) (R : ℝ) (hr : 0 < R)
    (hg : Graph u G) : let m := ballMean (⇑u) x R
    let E := ∫ t in closedBall x R, ‖G t‖^2
    excess u x R m ≤ 32 * R^2 * E ∧ excess (-u) x R (-m) ≤ 32 * R^2 * E := by
  let m := ballMean (⇑u) x R
  let Q := closedBall x R
  let : IsFiniteMeasure (volume.restrict Q) :=
    isFiniteMeasure_restrict.mpr (isCompact_closedBall x R).measure_lt_top.ne
  have hi : IntegrableOn (fun y => (u y - m)^2) Q volume :=
    (show MemLp (fun y => u y - m) 2 (volume.restrict Q) from
      ((Lp.memLp u).restrict Q).sub (memLp_const m)).integrable_sq
  have sqmax (a : ℝ) : (max a 0)^2 ≤ a^2 := by
    rcases le_total a 0 with h | h
    · simpa only [max_eq_right h, zero_pow two_ne_zero] using sq_nonneg a
    · exact (congrArg (· ^ 2) (max_eq_left h)).le
  have hp := graphPoincare u G hg x R hr
  constructor
  · exact (integral_mono (excessInt u x R m) hi (fun y => sqmax _)).trans hp
  · apply LE.le.trans _ hp
    apply integral_mono_ae (excessInt (-u) x R (-m)) hi
    filter_upwards [ae_restrict_of_ae (Lp.coeFn_neg u)] with t ht
    rw [ht, Pi.neg_apply]
    calc
      _ ≤ (-u t - -m)^2 := sqmax _
      _ = (u t - m)^2 := by ring

private theorem threshold {C E R D e : ℝ} (hc : 0 < C) (hr : 0 < R)
    (hD : D^2 = 32 * (1+C) * (E/R)) (h0 : 0 ≤ e) (h : e ≤ 32*R^2*E) :
    C * e^2 ≤ R^6 * D^4 := by
  calc
    _ ≤ C * (32 * R^2 * E)^2 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h0 h 2) hc.le
    _ ≤ (1+C)^2 * (32 * R^2 * E)^2 :=
      mul_le_mul_of_nonneg_right (by nlinarith [sq_nonneg C]) (sq_nonneg _)
    _ = R^6 * D^4 := by
      rw [show D^4 = (D^2)^2 by ring, hD]
      field_simp

theorem initialBand (C : ℝ) (hc : 0 < C) : ∃ K : ℝ, 0 < K ∧
    ∀ (u : Sq ℝ) (G : Sq Cov) (x : Chart3) (R : ℝ), 0 < R → Graph u G →
    (∀ w ∈ ({u,-u} : Set (Sq ℝ)), ∀ k D : ℝ, 0 < D →
      C*(excess w x R k)^2 ≤ R^6 * D^4 →
      ∀ᵐ t ∂volume.restrict (closedBall x (R/2)), w t ≤ k+D) →
    ∃ a b, Band u x (R/2) a b ∧
      R*(b-a)^2 ≤ K*(∫ t in closedBall x R, ‖G t‖^2) := by
  refine ⟨128*(1+C), by positivity, ?_⟩
  intro u G x R hr hg hlevel
  let m := ballMean (⇑u) x R
  let E := ∫ t in closedBall x R, ‖G t‖^2
  have h0 : 0 ≤ E := integral_nonneg fun t => sq_nonneg _
  have ⟨hp,hn⟩ := twoSidedExcess u G x R hr hg
  change excess u x R m ≤ 32 * R^2 * E at hp
  change excess (-u) x R (-m) ≤ 32 * R^2 * E at hn
  have hneg := ae_restrict_of_ae (s := closedBall x (R/2)) (Lp.coeFn_neg u)
  rcases h0.eq_or_lt with hzero | hpos
  · have er : E = 0 := hzero.symm
    have h1 : excess u x R m = 0 := le_antisymm (by simpa only [er, mul_zero] using hp) (excess_nonneg ..)
    have h2 : excess (-u) x R (-m) = 0 := le_antisymm (by simpa only [er, mul_zero] using hn) (excess_nonneg ..)
    have hsub := ae_mono (Measure.restrict_mono_set volume (closedBall_subset_closedBall (by linarith : R/2 ≤ R) (x := x)))
    refine ⟨m,m,⟨le_rfl, ?_⟩, ?_⟩
    · filter_upwards [hsub ((excess_zero ..).mp h1), hsub ((excess_zero ..).mp h2), hneg] with t h₁ h₂ ht
      rw [ht, Pi.neg_apply] at h₂
      exact ⟨neg_le_neg_iff.mp h₂,h₁⟩
    · change R*(m-m)^2 ≤ 128*(1+C)*E
      simp [er]
  · let D := Real.sqrt (32 * (1+C) * (E/R))
    have hd : 0 < D := Real.sqrt_pos_of_pos (by positivity)
    have hd2 : D^2 = 32*(1+C)*(E/R) := Real.sq_sqrt (by positivity)
    have hup := hlevel u (by simp) m D hd (threshold hc hr hd2 (excess_nonneg ..) hp)
    have hdn := hlevel (-u) (by simp) (-m) D hd (threshold hc hr hd2 (excess_nonneg ..) hn)
    refine ⟨m-D,m+D,⟨by linarith, ?_⟩, ?_⟩
    · filter_upwards [hup,hdn,hneg] with t h₁ h₂ ht
      rw [ht, Pi.neg_apply] at h₂
      exact ⟨by linarith,h₁⟩
    · change R*(m+D-(m-D))^2 ≤ 128*(1+C)*E
      rw [show (m+D-(m-D))^2 = 4*D^2 by ring, hd2]
      apply le_of_eq
      field_simp
      ring

end Penrose.Osc
namespace Penrose.Osc
open Penrose.Flat Penrose.Decay Penrose.Sobolev
open Set Filter MeasureTheory Metric
open scoped Topology ContDiff ENNReal
noncomputable section

variable {K Q : Set Chart3} {T : Chart3 → Cov → Cov → ℝ} {u : Sq ℝ} {G : Sq Cov}

theorem ClosedOn.graph (h : ClosedOn Q u G) : Graph u G := by
  refine closure_mono ?_ h
  rintro _ ⟨f,hf,hc,_,hv,hg⟩
  exact ⟨f,hf,hc,hv,hg⟩

theorem ClosedOn.test (ht : Elliptic K T) (hs : Q ⊆ K) (hh : Harmonic Q T G)
    {w : Sq ℝ} {F : Sq Cov} {U : Set Chart3} (hU : U ⊆ Q) (h : ClosedOn U w F) :
    (∫ y in Q, T y (G y) (F y)) = 0 := by
  have hc := (formIntegral ht hs G).2
  have he : IsClosed {q : Sq ℝ × Sq Cov | (∫ y in Q, T y (G y) (q.2 y)) = 0} :=
    isClosed_eq (hc.comp continuous_snd) continuous_const
  refine closure_minimal ?_ he h
  rintro _ ⟨φ,hφ,hk,hsub,_,hg⟩
  refine (integral_congr_ae ?_).trans (hh φ hφ hk (hsub.trans hU))
  filter_upwards [ae_restrict_of_ae hg] with y hy
  rw [hy]

/-- Scalar part of the cutoff calculation, also valid at a zero
of the profile derivative. -/
private theorem youngCut (m B V D t q r a b : ℝ) (hm : 0 < m)
    (hB : 0 ≤ B) (hV : 0 ≤ V) (hD : 0 ≤ D)
    (hbound : |t| ≤ B * V * D) (hl : m * V^2 ≤ q)
    (hr : 0 ≤ r) (hb : b^2 ≤ r * a^2) (s : ℝ) :
    s^2*r*V^2 ≤ 2/m * (s^2*r*q + 2*s*b*t) + (4*B^2/m^2)*(a^2*D^2) := by
  have hq := mul_le_mul_of_nonneg_left hl (mul_nonneg (sq_nonneg s) hr)
  have hvt := (sq_le_sq.mpr (by rwa [abs_of_nonneg (mul_nonneg (mul_nonneg hB hV) hD)]
    : |t| ≤ |B*V*D|))
  have he := (mul_le_mul_of_nonneg_right hb (sq_nonneg t)).trans
    (mul_le_mul_of_nonneg_left hvt (mul_nonneg hr (sq_nonneg _)))
  have ha : -(B^2 * a^2 * D^2 * V^2 * r) ≤ -(b^2 * t^2) := by linarith only [he]
  have hcross : 0 ≤ m^2*s^2*r*V^2 + 4*m*s*b*t + 4*B^2*a^2*D^2 := by
    rcases (show 0 ≤ r*V^2 from mul_nonneg hr (sq_nonneg _)).eq_or_lt with hz|hz
    · have ht₀ : b*t = 0 := by
        apply sq_eq_zero_iff.mp
        have hv := congrArg (fun u => B^2*a^2*D^2*u) hz
        nlinarith only [ha,hv,sq_nonneg (b*t)]
      have hz' := congrArg (fun u => m^2*s^2*u) hz
      have ht' := congrArg (fun u => 4*m*s*u) ht₀
      linarith only [hz',ht',show 0 ≤ 4*B^2*a^2*D^2 by positivity]
    · apply nonneg_of_mul_nonneg_left _ hz
      linarith only [sq_nonneg (m*s*(r*V^2)+2*b*t),ha]
  field_simp
  linarith only [hcross,mul_le_mul_of_nonneg_left hq hm.le]

def Bounds (K : Set Chart3) (T : Chart3 → Cov → Cov → ℝ) (m B : ℝ) : Prop :=
  ∀ y ∈ K, ∀ l r, m * ‖l‖^2 ≤ T y l l ∧ |T y l r| ≤ B*‖l‖*‖r‖

variable {m B : ℝ}

private theorem expandTest (ht : Elliptic K T) (y : Chart3) (g v : Cov) (η q s : ℝ) :
    T y g (((η*η)*s) • g + q • (η • v + η • v)) =
      η^2*s*T y g g + 2*η*q*T y g v := by
  rw [ht.symmetric,ht.additive,ht.scale,ht.scale,ht.additive,ht.scale,ht.symmetric y v g]
  ring

set_option maxHeartbeats 1200000 in
/-- Caccioppoli for a nonlinear test. It only needs the profile
inequalities on the essential range of the particular solution. -/
theorem nonlinearEnergy (hqmeas : MeasurableSet Q) (ht : Elliptic K T) (hs : Q ⊆ K)
    (hm : 0 < m) (hb : 0 < B) (he : Bounds K T m B)
    (hu : Graph u G) (hh : Harmonic Q T G)
    (η : Chart3 → ℝ) (F : ℝ → ℝ) (J : Chart3 → ℝ)
    (hη : ContDiff ℝ 1 η) (hc : HasCompactSupport η) (hsub : tsupport η ⊆ Q)
    (hF : ContDiff ℝ 1 F) (hD : ∃ C : ℝ, ∀ t, |deriv F t| ≤ C)
    (L : ℝ) (hl : ∀ y, ‖fderiv ℝ η y‖ ≤ L)
    (hj : IntegrableOn (fun y => (J y)^2) Q volume)
    (hprof : ∀ᵐ y ∂volume.restrict Q, 0 ≤ deriv F (u y) ∧
      (F (u y))^2 ≤ deriv F (u y) * (J y)^2) :
    let E := fun y => (η y)^2 * deriv F (u y) * ‖G y‖^2
    IntegrableOn E Q volume ∧ (∫ y in Q, E y) ≤
      (4*B^2/m^2)*L^2 * ∫ y in Q, (J y)^2 := by
  intro E
  obtain ⟨w,H,hcl,_,hval⟩ := cutoffChain u G hu (η*η) F (hη.mul hη) hc.mul_right hF hD
  have heq := hcl.test ht hs hh (tsupport_mul_subset_left.trans hsub)
  have htI := (formIntegral ht hs G).1 H
  have hi := (htI.const_mul (2/m)).add (hj.const_mul (4*B^2/m^2*L^2))
  have hmeas : StronglyMeasurable E := by
    have hd := (hF.continuous_deriv le_rfl).comp_stronglyMeasurable (Lp.stronglyMeasurable u)
    have h₁ := hη.continuous.stronglyMeasurable
    have h₂ := (Lp.stronglyMeasurable G).norm
    simp only [E,sq]
    exact ((h₁.mul h₁).mul hd).mul (h₂.mul h₂)
  have hnon : 0 ≤ᵐ[volume.restrict Q] E := by
    filter_upwards [hprof] with y hy
    exact mul_nonneg (mul_nonneg (sq_nonneg _) hy.1) (sq_nonneg _)
  have hle : E ≤ᵐ[volume.restrict Q] (fun y => 2/m * T y (G y) (H y)) +
      (fun y => 4*B^2/m^2*L^2 * (J y)^2) := by
    filter_upwards [hprof,ae_restrict_of_ae hval,ae_restrict_mem hqmeas] with y hy h₀ hq
    have hy₁ := hη.differentiable one_ne_zero y
    rw [Pi.add_apply,h₀,Pi.mul_apply,fderiv_mul hy₁ hy₁,expandTest ht]
    obtain ⟨ha,hd⟩ := he y (hs hq) (G y) (fderiv ℝ η y)
    refine (youngCut _ _ _ _ _ _ _ _ _ hm hb.le (norm_nonneg _) (norm_nonneg _)
      hd ha hy.1 hy.2 (η y)).trans (add_le_add le_rfl ?_)
    rw [mul_assoc _ (L^2),mul_comm (L^2)]
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (norm_nonneg _) (hl y) 2) (sq_nonneg _)) (by positivity)
  have heI := hi.mono_nonneg hmeas.aestronglyMeasurable hnon hle
  refine ⟨heI,(integral_mono_ae heI hi hle).trans_eq ?_⟩
  simp only [Pi.add_apply]
  rw [integral_add (htI.const_mul (2/m)) (hj.const_mul (4*B^2/m^2*L^2)),
    integral_const_mul,integral_const_mul,heq,mul_zero,zero_add]

private theorem squarePair (v w : Cov) :
    ‖v+w‖^2 ≤ 2*‖v‖^2+2*‖w‖^2 := by
  apply (pow_le_pow_left₀ (norm_nonneg _) (norm_add_le _ _) 2).trans
  linarith only [sq_nonneg (‖v‖-‖w‖)]

def cost (m B : ℝ) := 4*B^2 / m^2

set_option maxHeartbeats 1200000 in
theorem rampEnergy {x : Chart3} {r R : ℝ}
    (ht : Elliptic K T) (hs : closedBall x R ⊆ K)
    (hm : 0 < m) (hb : 0 < B) (he : Bounds K T m B)
    (hu : Graph u G) (hh : Harmonic (closedBall x R) T G)
    (η : Chart3 → ℝ) (hη : ContDiff ℝ 1 η) (hc : HasCompactSupport η)
    (hsub : tsupport η ⊆ closedBall x R) (hone : ∀ y ∈ closedBall x r, η y = 1)
    (L : ℝ) (hl : ∀ y, ‖fderiv ℝ η y‖ ≤ L)
    (k s : ℝ) (hs' : 0 < s) :
    ∃ w : Sq ℝ, ∃ H : Sq Cov, Graph w H ∧
      (∀ᵐ y ∂volume.restrict (closedBall x r), max (u y-(k+s)) 0 ≤ w y) ∧
      ‖H‖^2 ≤ (2*cost m B+2)*L^2*excess u x R k := by
  let F := ramp k s
  let J := fun y => max (u y-k) 0
  obtain ⟨hF,hp⟩ := ramp_data k s hs'
  have hd : ∃ C, ∀ t, |deriv F t| ≤ C := ⟨1,fun t =>
    (abs_of_nonneg (hp t).1).le.trans (hp t).2.1⟩
  have hj := excessInt u x R k
  obtain ⟨hI,hE⟩ := nonlinearEnergy measurableSet_closedBall ht hs hm hb he hu hh η F J hη hc
    hsub hF hd L hl hj (Eventually.of_forall fun y => ⟨(hp _).1,(hp _).2.2.1⟩)
  obtain ⟨w,H,hc',hw,hg⟩ := cutoffChain u G hu η F hη hc hF hd
  refine ⟨w,H,hc'.graph,?_,?_⟩
  · filter_upwards [ae_restrict_mem measurableSet_closedBall,ae_restrict_of_ae hw] with y hy h
    rw [h,hone y hy,one_mul]
    exact (hp _).2.2.2
  have hoff : ∀ᵐ y ∂volume, y ∉ closedBall x R → ‖H y‖^2 = 0 := by
    filter_upwards [hg] with y hy h
    have hn : y ∉ tsupport η := fun a => h (hsub a)
    have hz : η y = 0 := notMem_support.mp fun a => hn (subset_tsupport η a)
    simp [hy,hz,chartDerivativeOffSupport _ _ hn]
  rw [← (lpEnergy H).2,← setIntegral_eq_integral_of_ae_compl_eq_zero hoff]
  let E := fun y => η y ^ 2 * deriv F (u y) * ‖G y‖^2
  have hpw : ∀ᵐ y ∂volume.restrict (closedBall x R),
      ‖H y‖^2 ≤ 2*E y + (2*L^2) * (J y)^2 := by
    filter_upwards [ae_restrict_of_ae hg] with y hy
    obtain ⟨h₁,h₂,h₃,_⟩ := hp (u y)
    have h₄ : deriv F (u y)^2 ≤ deriv F (u y) := by
      exact (sq _).le.trans (mul_le_of_le_one_right h₁ h₂)
    have h₅ : F (u y)^2 ≤ (J y)^2 :=
      h₃.trans (mul_le_of_le_one_left (sq_nonneg _) h₂)
    have h₆ := pow_le_pow_left₀ (norm_nonneg _) (hl y) 2
    rw [hy]
    refine (squarePair _ _).trans ?_
    simp only [E,norm_smul,Real.norm_eq_abs,sq_abs,mul_pow]
    linarith only [mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_right h₄ (sq_nonneg ‖G y‖)) (sq_nonneg (η y)),
      mul_le_mul h₅ h₆ (sq_nonneg _) (sq_nonneg _)]
  have hcmp := integral_mono_ae ((lpEnergy H).1.integrableOn (s := closedBall x R))
    ((hI.const_mul 2).add (hj.const_mul (2*L^2))) hpw
  refine hcmp.trans ?_
  simp only [Pi.add_apply]
  rw [integral_add (hI.const_mul _) (hj.const_mul _),integral_const_mul,integral_const_mul]
  unfold cost excess
  dsimp only [J] at *
  linarith only [hE]

theorem harmonicRestrict {S : Set Chart3} (ht : Elliptic K T) (hs : S ⊆ Q)
    (h : Harmonic Q T G) (_hm : MeasurableSet S) : Harmonic S T G := by
  intro φ hφ hc hsub
  have h₀ (y) (hy : y ∉ S) : T y (G y) (fderiv ℝ φ y) = 0 := by
    have hg := ht.scale y 0 (0:Cov) (G y)
    rw [zero_smul,zero_mul] at hg
    rw [chartDerivativeOffSupport _ _ (fun ht => hy (hsub ht)),ht.symmetric]
    exact hg
  have hzero := h φ hφ hc (hsub.trans hs)
  have ha : ∫ y in S, T y (G y) (fderiv ℝ φ y) =
      ∫ y, T y (G y) (fderiv ℝ φ y) := setIntegral_eq_integral_of_forall_compl_eq_zero h₀
  exact ha.trans ((setIntegral_eq_integral_of_forall_compl_eq_zero
    (f := fun y => T y (G y) (fderiv ℝ φ y)) (s := Q)
    (fun y hy => h₀ y (fun h => hy (hs h)))).symm.trans hzero)

def LevelControl (K : Set Chart3) (T : Chart3 → Cov → Cov → ℝ) (C : ℝ) : Prop :=
  ∀ (x : Chart3) (R : ℝ), 0 < R → closedBall x R ⊆ K →
    ∀ (u : Sq ℝ) (G : Sq Cov), Graph u G → Harmonic (closedBall x R) T G →
    ∀ k D : ℝ, 0 < D → C*(excess u x R k)^2 ≤ R^6*D^4 →
      ∀ᵐ y ∂volume.restrict (closedBall x (R/2)), u y ≤ k+D

set_option maxHeartbeats 950000 in
theorem levelControl (ht : Elliptic K T) : ∃ C : ℝ, 0 < C ∧ LevelControl K T C := by
  obtain ⟨m,B,hm,hb,hbds⟩ := ht.bounds
  obtain ⟨L,hL,hcut⟩ := cubeCutoff
  obtain ⟨S,hS,hSob⟩ := graphSixth
  let D₀ := 2*cost m B + 2
  let C := S * D₀^3 * L^6
  have hc : 0 < C := by dsimp only [C,D₀,cost]; positivity
  refine ⟨2^31*C,by positivity,?_⟩
  intro x R hr hs u G hu hh k D hd hsize
  rw [← excess_zero]
  refine levelDecay (excess u x) R k D C hr hd hc.le (excess_nonneg u x)
    (excess_mono u x) ?_ hsize
  intro r s a t h₁ h₂ h₃ h₄
  obtain ⟨η,hη,hcη,hsub,hone,_,hder⟩ := hcut x r s h₁ h₂
  have hs' : closedBall x s ⊆ closedBall x R := closedBall_subset_closedBall h₃
  obtain ⟨w,H,hg,hw,he⟩ := rampEnergy ht (hs'.trans hs) hm hb hbds hu
    (harmonicRestrict ht hs' hh measurableSet_closedBall) η hη hcη hsub hone _ hder a t h₄
  obtain ⟨hi,hI⟩ := hSob w H hg
  have hstep : t^4*(excess u x r (a+t))^3 ≤
      (∫ y, |w y|^6) * (excess u x s a)^2 :=
    stepMoment u w x r s a t h₁ h₂.le h₄ hi hw
  rw [show (‖H‖:ℝ)^6 = (‖H‖^2)^3 by ring] at hI
  have hmain := hI.trans (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (sq_nonneg _) he 3) hS.le)
  rw [mul_assoc ((s-r)^6)]
  refine (mul_le_mul_of_nonneg_left (hstep.trans (mul_le_mul_of_nonneg_right
    hmain (sq_nonneg _))) (by positivity : 0 ≤ (s-r)^6)).trans_eq ?_
  have hgap := sub_pos.mpr h₂
  dsimp only [C,D₀]
  field_simp


/-- One bound for both the linear and logarithmic tests. -/
def InteriorEnergy (K : Set Chart3) (T : Chart3 → Cov → Cov → ℝ) (A : ℝ) : Prop :=
  ∀ (x : Chart3) (R : ℝ), 0 < R → closedBall x R ⊆ K →
    ∀ (u : Sq ℝ) (G : Sq Cov), Graph u G → Harmonic (closedBall x R) T G →
    ∀ (F : ℝ → ℝ) (J : ℝ), ContDiff ℝ 1 F → (∃ C, ∀ t, |deriv F t| ≤ C) →
    (∀ᵐ y ∂volume.restrict (closedBall x R), 0 ≤ deriv F (u y) ∧
      (F (u y))^2 ≤ deriv F (u y) * J^2) →
    IntegrableOn (fun y => deriv F (u y) * ‖G y‖^2) (closedBall x (R/2)) volume ∧
    (∫ y in closedBall x (R/2), deriv F (u y) * ‖G y‖^2) ≤ A*R*J^2

theorem interiorEnergy (ht : Elliptic K T) : ∃ A : ℝ, 0 < A ∧ InteriorEnergy K T A := by
  obtain ⟨m,B,hm,hb,hbds⟩ := ht.bounds
  obtain ⟨L,hL,hcut⟩ := cubeCutoff
  refine ⟨32*cost m B * L^2,by unfold cost; positivity,?_⟩
  intro x R hr hs u G hu hh F J hF hd hprof
  obtain ⟨η,hη,hc,hsub,hone,_,hder⟩ := hcut x (R/2) R (by positivity) (by linarith)
  obtain ⟨hi,he⟩ := nonlinearEnergy measurableSet_closedBall ht hs hm hb hbds hu hh
    η F (fun _ => J) hη hc hsub hF hd _ hder
    (integrableOn_const (isCompact_closedBall x R).measure_lt_top.ne) hprof
  have hle : closedBall x (R/2) ⊆ closedBall x R := closedBall_subset_closedBall (by linarith)
  have heq : (fun y => (η y)^2 * deriv F (u y) * ‖G y‖^2) =ᵐ[volume.restrict (closedBall x (R/2))]
      (fun y => deriv F (u y) * ‖G y‖^2) := by
    filter_upwards [ae_restrict_mem measurableSet_closedBall] with y hy
    rw [hone y hy,one_pow,one_mul]
  refine ⟨(hi.mono_set hle).congr_fun_ae heq,?_⟩
  refine (integral_congr_ae heq.symm).trans_le ((setIntegral_mono_set hi ?_
    (Eventually.of_forall fun _ h => hle h)).trans (he.trans_eq ?_))
  · filter_upwards [hprof] with y hy
    exact mul_nonneg (mul_nonneg (sq_nonneg _) hy.1) (sq_nonneg _)
  · rw [setIntegral_const,smul_eq_mul,ballVol x hr,show R-R/2 = R/2 by ring]
    unfold cost
    field_simp
    ring

variable {x : Chart3} {R A : ℝ}

theorem linearEnergy (ha : InteriorEnergy K T A)
    (hr : 0 < R) (hs : closedBall x R ⊆ K)
    (hu : Graph u G) (hh : Harmonic (closedBall x R) T G)
    {l m : ℝ} (h : Band u x R l m) :
    (∫ y in closedBall x (R/2), ‖G y‖^2) ≤ A*R*(m-l)^2 := by
  have hF : ContDiff ℝ 1 (fun t : ℝ => t-l) := contDiff_id.sub contDiff_const
  have hd (t : ℝ) : deriv (fun t : ℝ => t-l) t = 1 := ((hasDerivAt_id' t).sub_const l).deriv
  have hb : ∀ᵐ y ∂volume.restrict (closedBall x R), 0 ≤ deriv (fun t => t-l) (u y) ∧
      (u y-l)^2 ≤ deriv (fun t => t-l) (u y) * (m-l)^2 := by
    filter_upwards [h.2] with y hy
    rw [hd,one_mul]
    exact ⟨zero_le_one,pow_le_pow_left₀ (sub_nonneg.mpr hy.1) (by linarith [hy.2]) 2⟩
  have h₁ := (ha x R hr hs u G hu hh _ (m-l) hF ⟨1,fun t => by rw [hd,abs_one]⟩ hb).2
  simpa only [hd,one_mul] using h₁

theorem logVariance (ha : InteriorEnergy K T A)
    (hr : 0 < R) (hs : closedBall x R ⊆ K)
    (hu : Graph u G) (hh : Harmonic (closedBall x R) T G)
    (M δ : ℝ) (hd : 0 < δ)
    (h : ∀ᵐ y ∂volume.restrict (closedBall x R), u y ≤ M) :
    ∃ w : Sq ℝ,
      (∀ᵐ y ∂volume.restrict (closedBall x (R/2)), w y = -Real.log (M-u y+δ)) ∧
      (∫ t in closedBall x (R/2), (w t - ballMean w x (R/2))^2) ≤
        volume.real (closedBall x (R/2)) * (8*A+1)^2 := by
  obtain ⟨F,W,hF,hW,h₁,h₂,hp⟩ := logProfiles M δ hd
  have hq : ∀ᵐ y ∂volume.restrict (closedBall x R), 0 ≤ deriv F (u y) ∧
      (F (u y))^2 ≤ deriv F (u y) * (1:ℝ)^2 := by
    filter_upwards [h] with y hy
    rw [(hp _ hy).2.2.2,one_pow,mul_one]
    exact ⟨sq_nonneg _,le_rfl⟩
  have he := (ha x R hr hs u G hu hh F 1 hF ⟨_,h₁⟩ hq).2
  have hr' : 0 < R/2 := by positivity
  have hsub := closedBall_subset_ball (x := x) (show R/2 < R by linarith)
  obtain ⟨η,hη,hc,_,_,hη₁⟩ := plateauCutoff (isCompact_closedBall _ _) isOpen_ball hsub
  obtain ⟨w,H,hcl,hw,hg⟩ := cutoffChain u G hu η W (hη.of_le (by norm_num)) hc hW ⟨_,h₂⟩
  have hm := ae_restrict_of_ae_restrict_of_subset (hsub.trans ball_subset_closedBall) h
  refine ⟨w,?_,?_⟩
  · filter_upwards [hm,ae_restrict_of_ae hw,ae_restrict_mem measurableSet_closedBall] with y hy hy' hq
    rw [hy',(hη₁ y hq).1,one_mul,(hp _ hy).2.1]
  · have heq : (fun y => ‖H y‖^2) =ᵐ[volume.restrict (closedBall x (R/2))]
        (fun y => deriv F (u y) * ‖G y‖^2) := by
      filter_upwards [hm,ae_restrict_of_ae hg,ae_restrict_mem measurableSet_closedBall] with y hy hy' hq
      rw [hy',(hη₁ y hq).1,(hη₁ y hq).2,smul_zero,add_zero,one_mul,norm_smul,
        Real.norm_eq_abs,mul_pow,sq_abs,(hp _ hy).2.2.1,(hp _ hy).2.2.2]
    refine (graphPoincare w H hcl.graph x (R/2) hr').trans
      ((mul_le_mul_of_nonneg_left ((integral_congr_ae heq).trans_le he) (by positivity)).trans ?_)
    rw [ballVol x hr']
    have hx : 8*A ≤ (8*A+1)^2 := by nlinarith [sq_nonneg (8*A+1/2)]
    linarith only [mul_le_mul_of_nonneg_left hx (pow_nonneg hr.le 3)]

/-- Convert one of the two logarithmic estimates into exclusion
of a fixed fraction of the upper level. -/
private theorem belowTop {C D L δ M : ℝ} (hc : LevelControl K T C)
    (hsmall : ∀ R δ X : ℝ, 0 < R → 0 < δ → 0 ≤ X →
      L^2 * X ≤ δ^2 * ((2*R)^3 * D^2) → C*X^2 ≤ R^6 * (δ/2)^4)
    (hr : 0 < R) (hd : 0 < δ) (hl : 0 < L) (hs : closedBall x R ⊆ K)
    (hu : Graph u G) (hh : Harmonic (closedBall x R) T G)
    (h : ∀ᵐ y ∂volume.restrict (closedBall x R), u y ≤ M)
    (w : Sq ℝ)
    (hw : ∀ᵐ y ∂volume.restrict (closedBall x R), w y = -Real.log (M-u y+δ))
    (hv : (∫ y in closedBall x R, (w y - ballMean w x R)^2) ≤ volume.real (closedBall x R)*D^2)
    (hm : ballMean w x R + L ≤ -Real.log (2*δ)) :
    ∀ᵐ y ∂volume.restrict (closedBall x (R/2)), u y ≤ M-δ/2 := by
  rw [ballVol _ hr] at hv
  have h₀ := (logTail u w x R M δ L hr hd hl h hw hm).trans
    (mul_le_mul_of_nonneg_left hv (sq_nonneg δ))
  have ht := hsmall R δ _ hr hd (excess_nonneg u x R (M-δ)) h₀
  have he := hc x R hr hs u G hu hh _ _ (half_pos hd) ht
  rw [show M-δ+δ/2 = M-δ/2 by ring] at he
  exact he

set_option maxHeartbeats 1500000 in
/-- The two endpoint logarithms have bounded variance. At each
point at least one logarithm is small. Hence one of the two means
is small, which gives a uniform contraction on the quarter cube. -/
theorem contractionBand {C : ℝ} (ht : Elliptic K T) (ha : InteriorEnergy K T A)
    (hA : 0 < A) (hC : 0 < C) (hc : LevelControl K T C) :
    ∃ q : ℝ, 0 < q ∧ q < 1 ∧ ∀ (x : Chart3) (R : ℝ), 0 < R →
      closedBall x R ⊆ K → ∀ (u : Sq ℝ) (G : Sq Cov), Graph u G →
      Harmonic (closedBall x R) T G → ∀ a b, Band u x R a b →
      ∃ a' b', Band u x (R/4) a' b' ∧ b'-a' ≤ q*(b-a) := by
  let D := 8*A+1
  have hD : 0 < D := by unfold D; positivity
  obtain ⟨L,hL,hsmall⟩ := smallExcess C D hC hD
  obtain ⟨ε,hε,hε',hε₀⟩ := logThreshold D L hD.le hL
  refine ⟨1-ε/2,by linarith,by linarith,?_⟩
  intro x R hr hs u G hu hh a b h
  rcases h.1.eq_or_lt with he|hab
  · exact ⟨a,b,h.mono (by linarith),by rw [he,sub_self,mul_zero]⟩
  let δ := ε*(b-a)
  have hd : 0 < δ := mul_pos hε (sub_pos.mpr hab)
  have hd' : δ ≤ b-a := mul_le_of_le_one_left (sub_nonneg.mpr hab.le) hε'.le
  have hPos : ∀ᵐ y ∂volume.restrict (closedBall x R), u y ≤ b := h.2.mono fun _ hy => hy.2
  have hNeg : ∀ᵐ y ∂volume.restrict (closedBall x R), (-u) y ≤ -a := by
    filter_upwards [h.2,ae_restrict_of_ae (Lp.coeFn_neg u)] with y hy he
    rw [he,Pi.neg_apply]
    exact neg_le_neg hy.1
  have hu' := graphNeg hu
  have hh' := harmonicNeg ht hh
  obtain ⟨wPos,hwPos,hvPos⟩ := logVariance ha hr hs hu hh b δ hd hPos
  obtain ⟨wNeg,hwNeg,hvNeg⟩ := logVariance ha hr hs hu' hh' (-a) δ hd hNeg
  have hi : closedBall x (R/2) ⊆ closedBall x R := closedBall_subset_closedBall (by linarith)
  have hj : closedBall x (R/4) ⊆ closedBall x R := closedBall_subset_closedBall (by linarith)
  have hmean := smallerMean wPos wNeg x (R/2) D (-Real.log ((b-a)/2))
    (half_pos hr) hD.le hvPos hvNeg (by
      filter_upwards [hwPos,hwNeg,ae_restrict_of_ae_restrict_of_subset hi h.2,
        ae_restrict_of_ae (Lp.coeFn_neg u)] with y h1 h2 hy he
      rw [h1,h2,he,Pi.neg_apply]
      exact logAlternative a b (u y) δ hab hy hd)
  have hsep := (add_le_add_left hmean L).trans (hε₀ _ (sub_pos.mpr hab))
  rcases min_choice (ballMean wPos x (R/2)) (ballMean wNeg x (R/2)) with he|he
  · rw [he] at hsep
    have hbound := belowTop hc hsmall (half_pos hr) hd hL (hi.trans hs) hu
      (harmonicRestrict ht hi hh measurableSet_closedBall)
      (ae_restrict_of_ae_restrict_of_subset hi hPos) wPos hwPos hvPos hsep
    rw [show R/2/2 = R/4 by ring] at hbound
    refine ⟨a,b-δ/2,⟨by linarith,?_⟩,by dsimp [δ]; linarith⟩
    filter_upwards [hbound,ae_restrict_of_ae_restrict_of_subset hj h.2] with y h1 h2
    exact ⟨h2.1,h1⟩
  · rw [he] at hsep
    have hbound := belowTop hc hsmall (half_pos hr) hd hL (hi.trans hs) hu'
      (harmonicRestrict ht hi hh' measurableSet_closedBall)
      (ae_restrict_of_ae_restrict_of_subset hi hNeg) wNeg hwNeg hvNeg hsep
    rw [show R/2/2 = R/4 by ring] at hbound
    refine ⟨a+δ/2,b,⟨by linarith,?_⟩,by dsimp [δ]; linarith⟩
    filter_upwards [hbound,ae_restrict_of_ae_restrict_of_subset hj h.2,
      ae_restrict_of_ae (Lp.coeFn_neg u)] with y h1 h2 he'
    rw [he',Pi.neg_apply] at h1
    exact ⟨by linarith,h2.2⟩

set_option maxHeartbeats 1700000 in
/-- The three-dimensional homogeneous interior estimate for
arbitrary bounded measurable symmetric uniformly elliptic forms.
The constants are fixed before the center, the radius, the
solution and the scale ratio are quantified. -/
theorem homogeneousDecay (ht : Elliptic K T) : HomogeneousDecay K T := by
  obtain ⟨C,hC,hc⟩ := levelControl ht
  obtain ⟨A,hA,ha⟩ := interiorEnergy ht
  obtain ⟨q,hq,hq',hs⟩ := contractionBand ht ha hA hC hc
  obtain ⟨γ,hγ,hi⟩ := geometricChoice q hq hq'
  obtain ⟨J,hJ,hj⟩ := initialBand C hC
  obtain ⟨B,hB,hb⟩ := geometricEnergy (2*A) J γ (by positivity) hJ hγ
  refine ⟨B,γ,zero_lt_one.trans_le hB,hγ,?_⟩
  intro x R hr hK u G hu hh t ht'
  let E := fun r => ∫ y in closedBall x r, ‖G y‖^2
  have hn (r : ℝ) : 0 ≤ E r := integral_nonneg fun _ => sq_nonneg _
  have ht₀ := ht'.1
  have htr : t*R ≤ R := mul_le_of_le_one_left hr.le ht'.2.le
  have he : E (t*R) ≤ E R := setIntegral_mono_set (lpEnergy G).1.integrableOn
    (Eventually.of_forall fun _ => sq_nonneg _)
    (Eventually.of_forall fun _ hv => closedBall_subset_closedBall htr hv)
  by_cases h : t < 1/4
  · obtain ⟨a,b,hab,hwidth⟩ := hj u G x R hr hu (by
      intro w hw
      simp only [mem_insert_iff,mem_singleton_iff] at hw
      rcases hw with rfl|rfl
      · exact hc x R hr hK _ _ hu hh
      · exact hc x R hr hK _ _ (graphNeg hu) (harmonicNeg ht hh))
    obtain ⟨n,hsn,hqn⟩ := hi t ⟨ht₀,h⟩
    have hshrink (r : ℝ) (hr' : 0 < r) (hrr : r ≤ R/2) :=
      hs x r hr' ((closedBall_subset_closedBall (by linarith : r ≤ R)).trans hK) u G hu
        (harmonicRestrict ht (closedBall_subset_closedBall (by linarith : r ≤ R)) hh
          measurableSet_closedBall)
    obtain ⟨l,m,hw,hm⟩ := bands u x R a b q hr hq.le hab hshrink n
    have hscale : 2*(t*R) ≤ R/2*(1/4:ℝ)^n := by
      linarith only [mul_le_mul_of_nonneg_right hsn hr.le]
    have hsmall : closedBall x (2*(t*R)) ⊆ closedBall x R :=
      closedBall_subset_closedBall (by nlinarith only [hr,h])
    have hl := linearEnergy ha (by positivity : 0 < 2*(t*R)) (hsmall.trans hK)
      hu (harmonicRestrict ht hsmall hh measurableSet_closedBall) (hw.mono hscale)
    rw [show 2*(t*R)/2 = t*R by ring] at hl
    exact hb R t (q^n) (E R) (E (t*R)) (b-a) (m-l) hr ht₀ ht'.2 (pow_nonneg hq.le n)
      (hn _) (hn _) (sub_nonneg.mpr hab.1) (sub_nonneg.mpr hw.1) he
      (fun _ => ⟨hqn,hwidth,hm,hl.trans_eq (by ring)⟩)
  · exact hb R t 0 (E R) (E (t*R)) 0 0 hr ht₀ ht'.2 le_rfl
      (hn _) (hn _) le_rfl le_rfl he (fun ht => False.elim (h ht))

theorem homogeneousInput : HomogeneousInput :=
  fun _ _ _ _ h => homogeneousDecay h

variable {M V : Type} [TopologicalSpace M] [ChartedSpace Chart3 M] [MeasurableSpace M]
    [BorelSpace M] [T2Space M] [IsManifold 𝓘(ℝ, Chart3) 1 M]
    [NormedAddCommGroup V] [InnerProductSpace ℝ V] [CompleteSpace V]
    {μ : Measure M} {P : CovectorFrame M V}
    {u₀ : EndCutoffs μ P} {c : Compression} (b : FilledFields u₀) (f : SlopeCap c V)

/-- One weak solution on the geometric filling. The scalar has a
local Hölder representative and quantitative gradient decay in
each chart. The height has square integrable second derivatives.
The homogeneous energy estimate is proved above. -/
theorem regularWeakPair [PreconnectedSpace M]
    (a : LocalGeometry μ P) (r : EuclideanEnd μ P) (q : ∀ y, ChartFrame P y)
    (reg : ∀ y, RegularMetric (a.atlas r) (q y))
    (hp : c.LogSlope) (hθ : ContDiff ℝ 1 c.θ) (ht : AntitoneOn c.θ (Ici 0))
    (L : ℝ) (hL : 0 ≤ L) (hf : ∀ t, b.forcing t ∈ Icc 0 L) (hζ : ∀ t, 0 ≤ b.ζ t)
    (hρ : ∀ t, b.ρ t ≤ L) :
    let d₀ := a.bound r
    ∃ (z : ↥(energySpace μ P)) (h : Heights d₀),
      (∀ᵐ t ∂μ, 1 + d₀.values z t ∈ Icc (0 : ℝ)
        (supBound d₀.C ((d₀.C * ‖z‖)^6) (b.supConstant c L))) ∧
      (∀ y : M, b.ChartSystem f (q y) (a.σ y)
        (fun t => 1 + d₀.values z ((chartAt Chart3 y).symm t))
        (fun t => heightObservation d₀.values h ((chartAt Chart3 y).symm t))
        ((q y).form z) ((q y).form (heightScalar d₀.values h))) ∧
      (∀ (y : M) (K : Set Chart3), IsCompact K → K ⊆ (chartAt Chart3 y).target →
         LocalHessian K ((q y).form (heightScalar d₀.values h))) ∧
      (∀ y : M, RegularScalar d₀ z y) := by
  intro d₀
  obtain ⟨z,h,hb,he,hh,hr⟩ := pairWithScalarDecay b f a r q reg hp hθ ht L hL hf hζ hρ
  exact ⟨z,h,hb,he,hh,hr homogeneousInput⟩

end
end Penrose.Osc