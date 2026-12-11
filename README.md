# Penrose

## A fixed-filling approach to the spacetime Penrose inequality

**[Read revision 3 (PDF, 26 pages)](Spacetime-Penrose.pdf)** · [LaTeX](Spacetime-Penrose.tex) · [Companion Lean development](PenroseEstimates.lean)

This working manuscript presents a proposed argument for the sharp invariant-mass bound and Schwarzschild rigidity. It uses one filling throughout the approximation, develops a coupled fixed-point construction and treats equality using minimizing enclosures. Section 12 lists the unverified geometric steps. The full proof remains open to review.

The companion source contains 188 top-level theorem declarations, including the chart compactness results and the conditional coupled existence theorem. The published source passed compilation with warnings treated as errors and kernel replay using the project’s pinned Lean and mathlib versions. Those checks cover the formalized implications under their stated hypotheses.

## Sobolev estimates accompanying Section 12

[PenroseSobolev.lean](PenroseSobolev.lean) collects eleven further results in the namespace `Penrose.Sobolev`. They control passage to the limit in the analysis of the scalar and height equations. For example, `lpMultiplierLimit` allows both a uniformly bounded multiplier and the field it multiplies to vary. Only the fixed limiting field needs to supply a majorant. The theorem `weightedEmbedding` represents a weighted square integral by a continuous linear map into L², including weights that vanish. The file also proves the graph closure bounds, subsequence convergence, Lipschitz composition and clipping estimates.

This module builds on the revision 3 estimates. Both modules compiled with warnings treated as errors and passed kernel replay. Applying these results to the actual filled manifold still requires the geometric identifications in Section 12.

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
