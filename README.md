# Penrose

## A fixed-filling approach to the spacetime Penrose inequality

**[Read revision 4 (PDF, 28 pages)](Spacetime-Penrose.pdf)** · [LaTeX](Spacetime-Penrose.tex) · [Companion Lean development](PenroseEstimates.lean)

This working manuscript presents a proposed argument for the sharp invariant-mass bound and Schwarzschild rigidity. It uses one filling throughout the approximation, develops a coupled fixed-point construction and treats equality using minimizing enclosures. The final section lists the unverified geometric steps. The full proof remains open to review.

## What Lean checks

The main file now includes all the earlier Sobolev estimates. Its 236 public theorem and lemma declarations include the conditional existence theorem [`Penrose.Sobolev.coupledOnCompletion`](PenroseEstimates.lean#L9263). It constructs the scalar and height spaces from an assumed bound on a core of test functions, proves the clipping and multiplier rules, and gives the two weak equations in integral form. The height equation uses a map recording both the value and gradient of a function.

The missing step is to supply all the required data and estimates for the particular filled metric. The remaining geometric questions include boundary barriers, comparison of enclosing areas, preservation of the sharp mass coefficient and the equality case. The source compiled with warnings treated as errors and passed kernel replay with the versions below. These checks apply to the formal statements under their listed hypotheses.

[Revision 3 and its separate Sobolev development](https://github.com/cosmosgeek0/Penrose/tree/5e8f4bae4d7a267865a2bf160574078cb3470b61) remain available. [PenroseSobolev.lean](PenroseSobolev.lean) now imports the integrated development for compatibility.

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
```

On 11 December 2026 the earlier supporting module compiled with warnings treated as errors and its compiled module replayed successfully with `leanchecker` against mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`. The graph estimates use the positive-square identity from [The spacetime Penrose inequality with charge and original-data rigidity](https://github.com/openai/math/tree/main/preprints/The-spacetime-Penrose-inequality-with-charge-and-original-data-rigidity-October-5-2026). The Lean file identifies its mathematical inputs.

This formalization and its verification were developed with Codex. Correspondence: admin@cosmosgeek.org · b321014@iiit-bh.ac.in.
