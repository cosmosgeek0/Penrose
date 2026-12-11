# Penrose

## A fixed-filling approach to the spacetime Penrose inequality

**[Read revision 4 (PDF, 28 pages)](Spacetime-Penrose.pdf)** · [LaTeX](Spacetime-Penrose.tex) · [Companion Lean development](PenroseEstimates.lean)

This working manuscript presents a proposed argument for the sharp invariant-mass bound and Schwarzschild rigidity. It uses one filling throughout the approximation, develops a coupled fixed-point construction and treats equality using minimizing enclosures. The final section lists the unverified geometric steps. The full proof remains open to review.

## When two enclosures have the same area

**[Minimum Enclosing Area on Schwarzschild Slices](schwarzschild-companion.pdf)** · [LaTeX](schwarzschild-companion.tex)

A compact deformation leaves the horizon area and ADM charges fixed. At a critical parameter an interior minimal surface ties the horizon. After that point the least enclosing area decreases. The two one-sided derivatives differ, so differentiating the horizon alone misses the change. This example distinguishes cuts that allow contact from strictly exterior cuts. A separate calculation treats regular second-order perturbations with a fixed trapping sign.

## What Lean checks

The main file now includes all the earlier Sobolev estimates. Its 236 public theorem and lemma declarations include the conditional existence theorem [`Penrose.Sobolev.coupledOnCompletion`](PenroseEstimates.lean#L9263). It constructs the scalar and height spaces from an assumed bound on a core of test functions, proves the clipping and multiplier rules, and gives the two weak equations in integral form. The height equation uses a map recording both the value and gradient of a function.

The missing step is to supply all the required data and estimates for the particular filled metric. The remaining geometric questions include boundary barriers, comparison of enclosing areas, preservation of the sharp mass coefficient and the equality case. The source compiled with warnings treated as errors and passed kernel replay with the versions below. These checks apply to the formal statements under their listed hypotheses.

[Revision 3 and its separate Sobolev development](https://github.com/cosmosgeek0/Penrose/tree/5e8f4bae4d7a267865a2bf160574078cb3470b61) remain available. [PenroseSobolev.lean](PenroseSobolev.lean) now imports the integrated development for compatibility.

### Additional estimates after Revision 4

[PenroseLocal.lean](PenroseLocal.lean) contains 22 further theorems. In particular, [the exterior Hardy estimate](PenroseLocal.lean#L557) controls the integral of $u^2/|x|^2$ outside a ball by 36 times the exterior gradient energy under the stated integrability conditions. [The end estimate](PenroseLocal.lean#L605) controls a sixth-power integral beyond a larger radius. [The positive weight construction](PenroseLocal.lean#L1074) supplies a continuous positive weight with integrable $3/2$ power. These estimates compiled and passed kernel replay. They address some of the analytic inputs and leave the full geometric application open.

## Mass comparison at a finite radius

[Brown–York mass on a finite outer sphere](Finite-radius-comparison.pdf) ([LaTeX](Finite-radius-comparison.tex)) derives an exact conformal collar identity and the corresponding one-sided graph estimate. It explains why a reflected two-ended region and a single exterior have different volume coefficients. The interior geometry is an explicit additional hypothesis.

## Two useful calculations for boundary variations

### Folding cuts across a mirror

Let $M$ have one end and smooth compact boundary $S$. On the unsmoothed metric double, take a finite-perimeter separator which is constant on each end outside a compact set, with opposite values there. Let $a,b$ be its two characteristic functions pulled back to $M$. Its perimeter is

$$
|Da|(M^\circ)+|Db|(M^\circ)+\int_S |Ta-Tb|\,dA,
$$

where $T$ denotes the one-sided trace. In the original exterior define $u=1-|a-b|$ and take the value one inside the filled obstacle. This set vanishes near infinity. The BV contraction inequality gives $|Du|(M^\circ)\leq |Da|(M^\circ)+|Db|(M^\circ)$. The area charged at the obstacle is exactly $\int_S |1-Tu|\,dA=\int_S |Ta-Tb|\,dA$. Thus folding cannot increase the full perimeter, including contact. Conversely, any compactly supported exterior indicator $u$ gives a separator by taking $a=u$ and $b=1$ everywhere on the other copy, with identical full perimeter. The two infima therefore agree in these finite-perimeter classes.

The trace calculation uses the [BV gluing formula](https://cvgmt.sns.it/media/doc/paper/6536/TV_phi_mu.pdf#page=7) in boundary charts. The identity alone makes no assertion about preserving the energy condition during smoothing.

### Varying the second fundamental form at fixed area

For smooth compactly supported $\chi$ put $k_t=k+t\chi g$ and keep the three-dimensional metric fixed. In the conventions of the working paper,

$$
\mu_t=\mu+2t\chi\,\mathrm{tr}_g k+3t^2\chi^2,\qquad J_t=J-2t\,d\chi.
$$

Indeed the trace increases by $3t\chi$, the squared norm increases by $2t\chi\,\mathrm{tr}_g k+3t^2\chi^2$, and the momentum tensor changes by $-2t\chi g$. The ADM charges and the areas of every fixed cut stay unchanged. On a fixed two-surface the tangential trace changes by $2t\chi$. A uniform strict dominant-energy margin on the support survives small $|t|$. These statements concern a fixed obstacle. Choosing a new outermost boundary requires a separate argument.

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
