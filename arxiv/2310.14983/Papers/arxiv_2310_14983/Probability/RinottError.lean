/-
Copyright (c) 2026 Jeffrey Arnold. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jeffrey Arnold
-/

module

/- Source paper attribution (adapted work):
   Adapted (AI-generated Lean 4 formalization) from: Davide Viviano, Lihua Lei, Guido Imbens,
   Brian Karrer, Okke Schrijvers, Liang Shi, "Causal clustering: design of cluster experiments
   under network interference", arXiv:2310.14983 (v4), https://arxiv.org/abs/2310.14983. Public
   domain dedication under CC0 1.0 (https://creativecommons.org/publicdomain/zero/1.0/), provided
   without warranties (see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
   Modifications: mathematical statements and proofs translated and formalized in Lean 4; no
   endorsement by the original authors is implied. See README.md.
-/

public import Papers.arxiv_2310_14983.Causalean.Mathlib.Probability.SteinMethod.DepGraphCLT

/-!
# Rinott's Kolmogorov error for dependency graphs

Rinott's theorem bounds the Kolmogorov distance between a standardized sum of `N` bounded, locally
dependent summands and the standard normal by `(2π)^{-1/2} k B + 16 √N k^{3/2} B² + 10 N k² B³`,
where `k` bounds the dependency neighborhoods and `B` the standardized summands
(`abs_map_depSum_Iic_sub_le`). `rinottErr` names that error term, and `rinottErr_mono` says
it is monotone in `B`.

## References

* Y. Rinott, "On normal approximation rates for certain sums of dependent random variables",
  Journal of Computational and Applied Mathematics 55 (1994).
-/

@[expose] public section

namespace Papers.arxiv_2310_14983

open scoped Topology
open Filter

namespace Probability

/-- Rinott's Kolmogorov error `(2π)^{-1/2} k B + 16 √N k^{3/2} B² + 10 N k² B³` for a
neighbourhood size, a number of summands and a bound on the summands. -/
noncomputable def rinottErr (k N B : ℝ) : ℝ :=
  (Real.sqrt (2 * Real.pi))⁻¹ * k * B + 16 * Real.sqrt N * k ^ ((3 : ℝ) / 2) * B ^ 2
    + 10 * N * k ^ 2 * B ^ 3

lemma rinottErr_mono {k N B B' : ℝ} (hk : 0 ≤ k) (hN : 0 ≤ N) (hB : 0 ≤ B) (hBB : B ≤ B') :
    rinottErr k N B ≤ rinottErr k N B' := by
  unfold rinottErr
  gcongr

end Probability

end Papers.arxiv_2310_14983
