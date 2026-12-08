# Parameterized Shadowing for Nonautonomous Dynamics (`arXiv:2302.12603`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Parameterized shadowing for nonautonomous dynamics* by Lucas Backes,
Davor Dragičević, and Xiao Tang (`arXiv:2302.12603`), verified under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms and zero external
megatheorems.

## Formalization Notes

The notes below record three minor statement discrepancies encountered while formalizing
`main.tex` (`arXiv:2302.12603`, DOI:
`10.1016/j.jmaa.2023.127584`) in Lean 4 under standard Lean axioms. None of these items affects
the validity of the paper's main shadowing and $C^k$ regularity theorems (Theorem 1, Theorem 2,
Lemma 4, Corollary 1, Corollary 2, Theorem 3, Theorem 4, and Lemma 8), all of which are proved
unconditionally under their exact source hypotheses.

---

### 1. Top-Order Case $i = k + 1$ in Auxiliary Estimates (Lemma 5 and Lemma 9)

- **Source location** (`arXiv:2302.12603`, `main.tex` lines 616–654 and 1166–1178):
  Auxiliary Lemma 5 and its discrete counterpart Lemma 9 state that for $2 \le i \le k + 1$, under
  the $C^{k+1}$ mixed partial bound and the local parameter-derivative bound on $y_\lambda$
  (respectively $y^\lambda_n$) in Theorem 2 and Theorem 4, there exists $N > 0$ such that for
  sufficiently small $\mu$,
  $$
  \left\| \left. \left\{ \frac{\mathrm{d}^i}{\mathrm{d}\lambda^i} f_\lambda(\tau, y_\lambda(\tau) + z(\tau))
    - \frac{\mathrm{d}^i}{\mathrm{d}\lambda^i} f_\lambda(\tau, y_\lambda(\tau)) \right\}
    \right|_{\lambda_* + \mu} \right\|
    \le C \varepsilon(\tau) N M_*^i \|z\|_\infty
  $$
  (and analogously with $\varepsilon_n$ and $\|\mathbf{z}\|_\infty$ in discrete time).
- **Observation**:
  In the proof (`main.tex` line 645), applying the mean value theorem in $x$ to the $m$-th mixed
  partial $\frac{\partial^m f_\lambda}{\partial \lambda^{m-\ell}\partial x^\ell}$ differentiates
  $f_\lambda$ to order $m + 1$. Since the Faà di Bruno expansion of order $i$ contains terms up to
  $m = i$, the mixed partial bound of Theorem 2 (which controls mixed partials of order
  $2 \le r \le k + 1$) covers $m + 1 \le k + 1$ for all $1 \le i \le k$, yielding the stated
  Lipschitz factor $\|z\|_\infty$ for $1 \le i \le k$. At the top index $i = k + 1$, the term
  $m = k + 1$ would require $(k + 2)$-nd mixed partials; under $C^{k+1}$ regularity alone, a second
  derivative can be continuous and bounded without being Lipschitz (for instance
  $H''(u) = \sqrt{|u|} / (1 + u^2)$ at $k = 1$, $i = 2$), so the difference scales like
  $\sqrt{\|z\|_\infty}$ as $\|z\|_\infty \to 0$ rather than $O(\|z\|_\infty)$, while remaining
  uniformly bounded by $C \varepsilon(\tau) N M_*^{k+1} (1 + \|z\|_\infty)$.
- **Impact on downstream proofs**:
  In the proofs of Lemma 4 and Lemma 8, the Lipschitz factor $\|z\|_\infty$ is needed only up to
  order $i \le k$, whereas at order $k + 1$ only local uniform boundedness of the $(k + 1)$-st
  parameter derivative on bounded balls in $z$ is needed to justify Taylor remainders under the
  Green integral or series. Consequently, Lemma 4, Theorem 2, Corollary 2, Lemma 8, and Theorem 4
  hold under their exact source hypotheses.
- **Lean 4 formalization**:
  - Verified $1 \le i \le k$ Lipschitz estimates:
    `Papers.arxiv_2302_12603.norm_iteratedFDeriv_odeComp_sub_le`,
    `Papers.arxiv_2302_12603.exists_norm_iteratedFDeriv_odeComp_sub_le`
    (`ContinuousRegularity.lean`), and
    `Papers.arxiv_2302_12603.norm_iteratedFDeriv_discreteComp_sub_le`,
    `Papers.arxiv_2302_12603.exists_const_norm_iteratedFDeriv_discreteComp_sub_le`
    (`DiscreteRegularity.lean`).
  - Verified $i = k + 1$ boundedness estimates with $(1 + \|z\|_\infty)$:
    `Papers.arxiv_2302_12603.norm_iteratedFDeriv_odeComp_sub_le_top`
    (`ContinuousRegularity.lean`) and
    `Papers.arxiv_2302_12603.norm_iteratedFDeriv_discreteComp_sub_le_top`
    (`DiscreteRegularity.lean`).
  - Formal counterexamples at $k = 1$, $i = 2$:
    `Papers.arxiv_2302_12603.lemma5Counterex_satisfies_hyps` and
    `Papers.arxiv_2302_12603.lemma5Counterex_violates_topOrder` (`ContinuousExamples.lean`), and
    `Papers.arxiv_2302_12603.exists_discrete_counterexample_order_two`
    (`DiscreteRegularity.lean`).

---

### 2. Parameter-Derivative Bound in Section 3.3 Example 2

- **Source location** (`arXiv:2302.12603`, `main.tex` lines 907–950, equation at line 935):
  In Section 3.3 Example 2, $\rho : \mathbb{R} \to (0, \infty)$ is $C^1$, increasing, and satisfies
  $\lim_{t \to -\infty} \rho(t) = 0$ (`main.tex` line 908), and the approximate solution family is
  defined on $\Sigma = (-1, 1)$ by
  $$
  y_\lambda(t) = \frac{\lambda}{2 \rho(t)}, \quad t \in \mathbb{R}.
  $$
  Line 941 states that the $C^{k+1}$ mixed partial bound, the parameter-derivative residual bound,
  and the local parameter-derivative bound on $y_\lambda$ in Theorem 2 hold for every
  $k \in \mathbb{N}$.
- **Observation**:
  Differentiating $y_\lambda(t) = \frac{\lambda}{2 \rho(t)}$ once with respect to $\lambda$ gives
  $\frac{\partial y_\lambda}{\partial \lambda}(t) = \frac{1}{2 \rho(t)}$, which is independent of
  $\lambda$. Because $\lim_{t \to -\infty} \rho(t) = 0$ and $\rho(t) > 0$, we have
  $\sup_{t \in \mathbb{R}} \left|\frac{\partial y_\lambda}{\partial \lambda}(t)\right| = +\infty$
  for every $\lambda \in (-1, 1)$, so the local parameter-derivative bound on $y_\lambda$ in
  Theorem 2 does not hold for $y_\lambda(t) = \frac{\lambda}{2 \rho(t)}$.
- **Adjustment**:
  Replacing $y_\lambda(t) = \frac{\lambda}{2 \rho(t)}$ by the parameter-independent approximate
  solution $y_\lambda(t) = \frac{1}{2 \rho(t)}$ preserves the residual estimate
  $|y_\lambda'(t) - A(t) y_\lambda(t) - f_\lambda(t, y_\lambda(t))| \le \tilde{c}(t) \le
  \varepsilon(t)$ and satisfies all hypotheses of Theorem 2 for every $k \ge 1$
  while keeping the linear system $x'(t) = -(\rho'(t)/\rho(t)) x(t)$ free of any exponential
  dichotomy for $\rho(t) = 1 + t$ ($t \ge 0$), $(1 - t)^{-1}$ ($t < 0$).
- **Lean 4 formalization**:
  - Counterexample to the local parameter-derivative bound for $y_\lambda(t) = \lambda / (2 \rho(t))$:
    `Papers.arxiv_2302_12603.example2_paper_approx_violates_locBound`
    (`ContinuousExamples.lean`).
  - Absence of exponential dichotomy for the rational slow-growth rate:
    `Papers.arxiv_2302_12603.isSlowGrowthRate_ratGrowthRate` and
    `Papers.arxiv_2302_12603.not_hasODEExponentialDichotomy_ratGrowth`
    (`ContinuousExamples.lean`).
  - Verified $C^k$ shadowing for $y_\lambda(t) = 1 / (2 \rho(t))$:
    `Papers.arxiv_2302_12603.example2Repaired_contDiffOn_odeShadowedSol`
    (`ContinuousExamples.lean`).

---

### 3. First-Order Case $i = 1$ in the Section 3.1 Constant-$y_\lambda$ Remark

- **Source location** (`arXiv:2302.12603`, `main.tex` lines 267–269):
  The remark immediately following Theorem 2 notes that if $\lambda \mapsto y_\lambda$ is constant
  ($y_\lambda = y_0$) and the $C^{k+1}$ mixed partial bound of Theorem 2 holds, then the
  parameter-derivative residual bound and the local parameter-derivative bound on $y_\lambda$ in
  Theorem 2 are automatically satisfied.
- **Observation**:
  When $y_\lambda = y_0$ is independent of $\lambda$ on open $\Sigma$, all parameter derivatives of
  $y_\lambda$ of order $i \ge 1$ vanish, so the local parameter-derivative bound on $y_\lambda$ and
  the parameter-derivative residual bound for $2 \le i \le k + 1$ follow globally from the mixed
  partial bound of Theorem 2 (which bounds mixed partials of order $2 \le i \le k + 1$). At $i = 1$,
  however, the parameter-derivative residual bound asks for a single constant $C > 0$ bounding
  $\|\partial_\lambda f_\lambda(t, y_0(t))\| \le C \varepsilon(t)$ uniformly over all
  $\lambda \in \Sigma$. On a general connected open domain $\Sigma$ with narrowing boundary reach —
  such as $\Sigma = \{(\lambda_1, \lambda_2) \in \mathbb{R}^2: \lambda_1 > 1,\;
  2 \lambda_1 |\lambda_2| < 1\}$ with $y_0 \equiv 0$ and
  $f_{(\lambda_1, \lambda_2)}(t, x) = \lambda_1 \lambda_2 e^{-|t|}$ — both the Theorem 1
  pseudo-trajectory bound and the Theorem 2 mixed partial bound hold globally on $\Sigma$, whereas
  $\|\partial_\lambda f_\lambda(0, 0)\| \ge \lambda_1$ along $(\lambda_1, 0) \in \Sigma$ admits no
  single global constant $C$ across $\Sigma$.
- **Local validity and unconditional $C^k$ conclusion**:
  Because $\Sigma$ is open, combining the Theorem 1 pseudo-trajectory bound with the
  second-derivative bound ($i = 2, j = 0$ of Theorem 2) via Taylor's theorem on open balls inside
  $\Sigma$ yields the parameter-derivative residual bound for all $1 \le i \le k + 1$ locally on a
  ball around every $\lambda_0 \in \Sigma$. Since `ContDiffOn` is local on open sets, the $C^k$
  regularity conclusion of Theorem 2 for constant $y_\lambda = y_0$ holds unconditionally on every
  open $\Sigma \subseteq E$ without any extra first-derivative assumption.
- **Lean 4 formalization**:
  - Global $i \ge 2$ and local ball $1 \le i \le k + 1$ bounds, plus unconditional $C^k$ regularity
    for constant $y_\lambda = y_0$:
    `Papers.arxiv_2302_12603.odePseDerivatives_and_locBound_of_const_y`,
    `Papers.arxiv_2302_12603.exists_ball_odePseDerivatives_of_const_y`, and
    `Papers.arxiv_2302_12603.contDiffOn_odeShadowedSol_of_const_y`
    (`ContinuousRegularity.lean`).
  - Connected-open-domain counterexample to a single global constant at $i = 1$, paired with proof
    that $\lambda \mapsto x_\lambda(t)$ is still $C^k$ on the entire domain:
    `Papers.arxiv_2302_12603.remark1Counterex_violates_global_firstDeriv` and
    `Papers.arxiv_2302_12603.remark1Counterex_contDiffOn_odeShadowedSol`
    (`ContinuousExamples.lean`).

## Source & Attribution

- **Title**: *Parameterized shadowing for nonautonomous dynamics*
- **Author(s)**: Lucas Backes, Davor Dragičević, Xiao Tang
- **Copyright**: Copyright © 2023 Lucas Backes, Davor Dragičević, Xiao Tang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.12603 (`arXiv:2302.12603v1`); DOI: https://doi.org/10.1016/j.jmaa.2023.127584; *Journal of Mathematical Analysis and Applications*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Carriers

All general theorems in `namespace Papers.arxiv_2302_12603` are stated and proved on arbitrary
real Banach state and parameter spaces `(X E : Type*)` (`[NormedAddCommGroup X] [NormedSpace ℝ X]
[CompleteSpace X]`, `[NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]`) and open parameter
subsets `S : Set E` (`IsOpen S`), without finite-dimensionality or separability restrictions:

- **Continuous-time dynamics (Sections 2–3)**: bounded continuous trajectories `ℝ →ᵇ X`
  (`BoundedContinuousFunction`), the nonautonomous linear evolution family `Dynamics.linearODEEvol`
  (`PaperLib.Dynamics.NonautonomousDichotomy.LinearPropagator`), Bochner Green integrals on `ℝ`,
  iterated Fréchet derivatives `iteratedFDeriv`, formal Taylor series `HasFTaylorSeriesUpToOn`, and
  Faà di Bruno ordered partitions `OrderedFinpartition`.
- **Discrete-time dynamics (Section 4)**: bounded two-sided sequences `ℤ →ᵇ X`, two-sided invertible
  linear propagators `discretePropagator` built from `X ≃L[ℝ] X`, unconditionally summable Green
  series on `ℤ`, and Banach contraction fixed-point smoothness via the Banach-space implicit
  function theorem (`ContDiffAt.contDiffAt_implicitFunction`).
- **Axiomatic footprint**: every declaration in `Papers.arxiv_2302_12603` depends solely on
  standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Architecture

All declarations live in `namespace Papers.arxiv_2302_12603` and are re-exported by
`Papers/arxiv_2302_12603/`:

| Module | Contents & Source Correspondence (`main.tex`) |
|:--- |:--- |
| `ContinuousShadowing.lean` | Section 2 (linear ODEs, variation of constants, and Theorem 1): Green kernel `odeGreenKernel`, Bochner Green integral `odeGreenIntegral`, variation-of-constants equivalence, contraction shadowing operator `odeShadowingOp` on `ℝ →ᵇ X`, unique shadowing theorem `existsUnique_isSemilinearODESol` (`odeShadowedSol_spec`), Section 3.2 Definition 1 (`HasODEExponentialDichotomy`), Corollary 1 (`existsUnique_isSemilinearODESol_of_exponentialDichotomy`), and canonical two-sided hyperbolic Banach dichotomy `hasODEExponentialDichotomy_prodMap_neg_id_id`. |
| `ContractionSmoothness.lean` | Section 3.1 partial $C^k$ regularity (`IsPartialContDiffOnFst`, `IsPartialContDiffOnSnd`), mixed partial Fréchet derivatives (`mixedPartialFDeriv`), Lemma 1 (`continuousOn_fixedPoint_of_contracting`), explicit first derivative `hasStrictFDerivAt_fixedPoint_of_contracting`, and Lemma 2 / Remark 2 (`contDiffOn_fixedPoint_of_contracting`). |
| `ResidualJets.lean` | Pointwise Faà di Bruno difference estimates (`highDerivConst`, `norm_iteratedFDeriv_comp_add_sub_le` for $1 \le i \le k$, `norm_iteratedFDeriv_comp_add_sub_le_of_top` for $i = k + 1$) and unified joint residual jet bounds (`jointPointwiseResidual`, `contDiffOn_and_norm_iteratedFDeriv_jointPointwiseResidual_le`). |
| `ContinuousRegularity.lean` | Section 3.1 Lemma 3 (`exists_isOpen_isPartialContDiffOnSnd_odeShadowingOp`, `iteratedFDeriv_odeShadowingOp_snd_apply`), Lemma 4 (`exists_isOpen_isPartialContDiffOnFst_odeShadowingOp`, `iteratedFDeriv_odeShadowingOp_fst_apply`), Lemma 5 (`norm_iteratedFDeriv_odeComp_sub_le`, `exists_norm_iteratedFDeriv_odeComp_sub_le`, `norm_iteratedFDeriv_odeComp_sub_le_top`), Theorem 2 (`contDiffOn_odeShadowedSol`, `odeShadowedSol_spec_and_contDiffOn`), the constant-$y_\lambda$ specialization (`odePseDerivatives_and_locBound_of_const_y`, `exists_ball_odePseDerivatives_of_const_y`, `contDiffOn_odeShadowedSol_of_const_y`), and Section 3.2 Corollary 2 (`contDiffOn_odeShadowedSol_of_exponentialDichotomy`). |
| `ContinuousExamples.lean` | Section 3.2 Example 1 (`example1_contDiffOn_odeShadowedSol`), infinite-dimensional Banach witness on `(ℕ →ᵇ ℝ) × (ℕ →ᵇ ℝ)` (`infDimWitness_contDiffOn_odeShadowedSol`), Section 3.3 slow-growth non-hyperbolic dynamics without exponential dichotomy (`not_hasODEExponentialDichotomy_ratGrowth`, `example2Repaired_contDiffOn_odeShadowedSol`), and counterexamples documented in [Formalization Notes](#formalization-notes). |
| `DiscreteShadowing.lean` | Section 4 (linear difference equations, discrete Green kernel, and Theorem 3): invertible discrete cocycle `discretePropagator`, Green kernel `discreteGreenKernel`, Green series `discreteGreenSum` on `ℤ →ᵇ X`, contraction operator `discreteShadowingOp`, Theorem 3 (`existsUnique_isSemilinearDiffSol`), discrete exponential dichotomy (`HasDiscreteExponentialDichotomy`), discrete Hyers–Ulam shadowing (`existsUnique_isSemilinearDiffSol_of_exponentialDichotomy`), and infinite-dimensional witness on `ℕ →ᵇ ℝ`. |
| `DiscreteRegularity.lean` | Section 4 Lemma 6 (`contDiffOn_discreteFixedPoint_of_contracting`), Lemma 7 (`isPartialContDiffOnSnd_discreteShadowingOp`, `iteratedFDeriv_discreteShadowingOp_snd_apply`), Lemma 8 (`isPartialContDiffOnFst_discreteShadowingOp`, `iteratedFDeriv_discreteShadowingOp_fst_apply`), Lemma 9 (`norm_iteratedFDeriv_discreteComp_sub_le`, `exists_const_norm_iteratedFDeriv_discreteComp_sub_le`, `norm_iteratedFDeriv_discreteComp_sub_le_top`), Theorem 4 (`contDiffOn_discreteShadowedSol`, `discreteShadowedSol_spec_and_contDiffOn`), Remark 3 discrete $C^k$ Hyers–Ulam stability (`contDiffOn_discreteShadowedSol_of_exponentialDichotomy`), discrete top-order counterexample, and infinite-dimensional discrete $C^k$ witness on `ℕ →ᵇ ℝ`. |
