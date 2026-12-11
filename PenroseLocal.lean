import PenroseEstimates
import Mathlib.Analysis.FunctionalSpaces.SobolevInequality
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Compactness.Compact
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Tactic.Linarith

/-! Analytic tools for the Sobolev construction in the spacetime Penrose working paper.
These results concern the indicated normed spaces, measures and weights. -/

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end
