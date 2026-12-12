# Penrose

## A fixed-filling approach to the spacetime Penrose inequality

**[Read revision 25 (PDF, 47 pages)](Spacetime-Penrose.pdf)** · [LaTeX](Spacetime-Penrose.tex) · [Companion Lean development](PenroseEstimates.lean)

This working manuscript presents a proposed argument for the sharp invariant-mass bound and Schwarzschild rigidity. It uses one filling throughout the approximation, develops a coupled fixed-point construction and treats equality using minimizing enclosures. The appendix gives a finite proof of the fixed-point theorem used in the construction. The full proof remains open to review.

## When two enclosures have the same area

**[Minimum Enclosing Area on Schwarzschild Slices](schwarzschild-companion.pdf)** · [LaTeX](schwarzschild-companion.tex)

A compact deformation leaves the horizon area and ADM charges fixed. At a critical parameter an interior minimal surface ties the horizon. After that point the least enclosing area decreases. The two one-sided derivatives differ, so differentiating the horizon alone misses the change. This example distinguishes cuts that allow contact from strictly exterior cuts. A separate calculation treats regular second-order perturbations with a fixed trapping sign.

## What Lean checks

The integrated development contains 902 theorem and lemma declarations. [`Penrose.Sobolev.geometricSobolev`](PenroseEstimates.lean#L11053) derives the core Sobolev bound from the chart and end data. [`Penrose.Sobolev.coupledOnEuclideanEnd`](PenroseEstimates.lean#L11168) uses the bound and a constructed positive weight to obtain the two coupled weak equations under explicit coefficient, continuity, measurability and exterior estimates. The argument includes an [exterior Hardy estimate](PenroseEstimates.lean#L9771), a [sixth-power estimate on the end](PenroseEstimates.lean#L10368) and the [positive weight construction](PenroseEstimates.lean#L10601).

[The radial flux theorem](PenroseEstimates.lean#L12580) specializes the coupled system to a compressed radial profile. It constructs the weak solution under the stated coefficient and geometric bounds. The height equation contains a gradient cutoff.

[`FilledFields.boundedCappedPair`](PenroseEstimates.lean#L14093) gives a pair of weak solutions and bounds the scalar above and below. [`FilledFields.uniformScalar`](PenroseEstimates.lean#L14174) gives a common upper bound at fixed data and fixed slope cap. This scalar estimate depends on the cap.

[The two-point slope estimate](PenroseEstimates.lean#L14763) chooses the slope bound before the cap and approximation parameter. Its assumptions include distance variation, decay and a smooth frame at each relevant pair of points. Establishing these inputs for the weak solution is a separate step.

[The lower bound](PenroseEstimates.lean#L14988) excludes the lower plateau assuming the local critical-point data and compact sublevel set. [The plane area estimate](PenroseEstimates.lean#L15022) compares rank-one determinant factors. Applying them still requires the corresponding geometric data.

[The chart formulation](PenroseEstimates.lean#L15911) identifies the two distributional equations in local coordinates for a single weak solution pair. The argument uses the chart and frame hypotheses. [The local second-derivative theorem](PenroseEstimates.lean#L17824) gives square-integrable mixed second derivatives of the height on compact chart subdomains under additional assumptions. Higher regularity and a smooth solution remain separate steps.

[The local Hölder criterion](PenroseEstimates.lean#L18149) constructs a representative using averages on balls. [The homogeneous energy estimate](PenroseEstimates.lean#L21117) supplies the decay input. Under the chart, coefficient and cap assumptions, [the regular weak pair theorem](PenroseEstimates.lean#L21135) now gives one pair with a locally Hölder scalar, quantitative gradient decay and locally square-integrable second derivatives of the height. The cap remains part of this step.

With an additional bounded trace hypothesis, [the translated height equation argument](PenroseEstimates.lean#L22897) gives local Hölder representatives for the components of the weak height differential of that same pair.

[Recovery from cube averages](PenroseEstimates.lean#L23230) produces a local C¹ height. The [divergence estimate](PenroseEstimates.lean#L24239) and [coupled regularity theorem](PenroseEstimates.lean#L24651) give local C¹ representatives of both fields under the stated chart and coefficient hypotheses. At this step the height equation still uses a slope cap.

The [graph regularity estimate](PenroseEstimates.lean#L25634) supplies a second derivative. Under the additional regularity hypotheses on the coordinate coefficients, [the second-order height theorem](PenroseEstimates.lean#L25993) gives a local C² height for the same weak pair.

[Pointwise representatives](PenroseEstimates.lean#L27165) connect the estimates to the geometric height equation. The [uncapped pair theorem](PenroseEstimates.lean#L28124) bounds the slope strictly below the cutoff under the controlled end chart, strip geometry, coefficient and parameter hypotheses.

[The reciprocal test estimate](PenroseEstimates.lean#L28666) gives a positive lower bound on the scalar and a lower bound on the time variable from the stated test identities and integrability assumptions. The [weak scalar identity](PenroseEstimates.lean#L28736), [compact exhaustion](PenroseEstimates.lean#L28790) and [weight test](PenroseEstimates.lean#L28850) supply steps toward this bound.

[The classical solution theorem](PenroseEstimates.lean#L29562) uses the same representatives in the weak scalar identity and the height equation. [The chart argument for the lower bound](PenroseEstimates.lean#L30048) uses three divergence identities, alignment of the slope data and a normalization hypothesis.

Revision 25 proves a [weak curvature identity](PenroseEstimates.lean#L31125) and derives [the three divergences](PenroseEstimates.lean#L31447) from explicit geometric data. The resulting [lower bound for the pair](PenroseEstimates.lean#L31473) still requires [the realization hypothesis](PenroseEstimates.lean#L31435). In particular, one must identify the moving frame, metric derivatives and momentum tensor on the proposed filling.

The supplied chart and end assumptions must still be established for the intended geometry. Further obligations include higher regularity, boundary barriers, comparison of enclosing areas, preservation of the sharp mass coefficient and the equality case. Compilation with warnings treated as errors and kernel replay succeeded for the integrated source. Those checks cover the formal statements under their listed assumptions.

See [the paper’s revision history](https://github.com/cosmosgeek0/Penrose/commits/main/Spacetime-Penrose.pdf) for earlier versions. [PenroseSobolev.lean](PenroseSobolev.lean) and [PenroseLocal.lean](PenroseLocal.lean) preserve the earlier import paths.

## Mass comparison at a finite radius

[Brown–York mass on a finite outer sphere](Finite-radius-comparison.pdf) ([LaTeX](Finite-radius-comparison.tex)) derives an exact conformal collar identity and the corresponding one-sided graph estimate. It explains why a reflected two-ended region and a single exterior have different volume coefficients. The interior geometry is an explicit additional hypothesis.

## Two useful calculations for boundary variations

### Folding cuts across a mirror

Let $M$ have one end and smooth compact boundary $S$. On the unsmoothed metric double, take a finite-perimeter separator which is constant on each end outside a compact set, with opposite values there. Let $a,b$ be its two characteristic functions pulled back to $M$. Its perimeter is

$$
|Da|(M^\circ)+|Db|(M^\circ)+\int_S |Ta-Tb| dA,
$$

where $T$ denotes the one-sided trace. In the original exterior define $u=1-|a-b|$ and take the value one inside the filled obstacle. This set vanishes near infinity. The BV contraction inequality gives $|Du|(M^\circ)\leq |Da|(M^\circ)+|Db|(M^\circ)$. The area charged at the obstacle is exactly $\int_S |1-Tu| dA=\int_S |Ta-Tb| dA$. Thus folding cannot increase the full perimeter, including contact. Conversely, any compactly supported exterior indicator $u$ gives a separator by taking $a=u$ and $b=1$ everywhere on the other copy, with identical full perimeter. The two infima therefore agree in these finite-perimeter classes.

The trace calculation uses the [BV gluing formula](https://cvgmt.sns.it/media/doc/paper/6536/TV_phi_mu.pdf#page=7) in boundary charts. The identity alone makes no assertion about preserving the energy condition during smoothing.

### Varying the second fundamental form at fixed area

For smooth compactly supported $\chi$ put $k_t=k+t\chi g$ and keep the three-dimensional metric fixed. In the conventions of the working paper,

$$
\mu_t=\mu+2t\chi \mathrm{tr}_g k+3t^2\chi^2,\qquad J_t=J-2t d\chi.
$$

Indeed the trace increases by $3t\chi$, the squared norm increases by $2t\chi \mathrm{tr}_g k+3t^2\chi^2$, and the momentum tensor changes by $-2t\chi g$. The ADM charges and the areas of every fixed cut stay unchanged. On a fixed two-surface the tangential trace changes by $2t\chi$. A uniform strict dominant-energy margin on the support survives small $|t|$. These statements concern a fixed obstacle. Choosing a new outermost boundary requires a separate argument.

## Earlier supporting estimates

**Supporting estimates for the spacetime Penrose inequality.** The paper derives the Maxwell flux estimate, the cutoff argument and the conditional vanishing criterion for the stationary twist. It identifies the geometric assumptions used by the Lean proofs. [Read the PDF](penrose-supporting-estimates.pdf) · [LaTeX](penrose-supporting-estimates.tex).

[PenroseEstimates.lean](PenroseEstimates.lean) formalizes supporting estimates for a spacetime Penrose inequality argument. The file includes a positive-square Maxwell flux identity with arbitrary spatial shift, a cutoff integration-by-parts argument, and a sufficient flux criterion for vanishing stationary twist. The geometric Stokes balance and horizon-collar hypotheses are explicit inputs. The existence step needed for the global mass–area comparison and its equality rigidity lie outside these results.

## Reproduce the formal check

Use Lean 4.34.1 with the mathlib revision pinned in the Lake configuration. In an environment with those dependencies available, run:

```sh
lake build
lake env lean -DwarningAsError=true PenroseEstimates.lean
lake env lean -DwarningAsError=true PenroseSobolev.lean
lake env leanchecker -v PenroseEstimates
lake env leanchecker -v PenroseSobolev
lake env lean -DwarningAsError=true PenroseLocal.lean
lake env leanchecker -v PenroseLocal
```

On 11 December 2026 the earlier supporting module compiled with warnings treated as errors and its compiled module replayed successfully with `leanchecker` against mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. The graph estimates use the positive-square identity from [The spacetime Penrose inequality with charge and original-data rigidity](https://github.com/openai/math/tree/main/preprints/The-spacetime-Penrose-inequality-with-charge-and-original-data-rigidity-October-5-2026). The Lean file identifies its mathematical inputs.

This formalization and its verification were developed with Codex. Correspondence: admin@cosmosgeek.org · b321014@iiit-bh.ac.in.
