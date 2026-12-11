import PenroseEstimates
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Sequences
import Mathlib.Topology.MetricSpace.Cauchy
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Function.LpSpace.Basic
import Mathlib.MeasureTheory.Function.LpSpace.Complete
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Function.ConvergenceInMeasure

/-! Analytic tools for the Sobolev construction in the spacetime Penrose working paper.
These results concern the indicated normed spaces, measures and weights. -/

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end

section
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
end
