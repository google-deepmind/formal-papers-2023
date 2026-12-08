# Arbitrariness Lies Beyond the Fairness-Accuracy Frontier (`arXiv:2306.09425v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of all definitions, illustrative constructions, propositions, and theorems in
Carol Xuan Long, Hsiang Hsu, Wael Alghamdi, and Flavio P. Calmon, *Arbitrariness Lies Beyond the
Fairness-Accuracy Frontier* (`arXiv:2306.09425v1`). All declarations live inside
`namespace Papers.arxiv_2306_09425` and are proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record minor boundary conditions and formalization refinements identified while
formalizing results from Carol Xuan Long, Hsiang Hsu, Wael Alghamdi, and Flavio P. Calmon,
*Arbitrariness Lies Beyond the Fairness-Accuracy Frontier* (`arXiv:2306.09425v1`).

### 1. Proposition 3.1 (Section 3)

Proposition 3.1 states that for any dataset distribution $\mathcal{D}$, empirical loss
$\epsilon \in [0, 0.5]$, and number of models $m > 0$, there exists an unrestricted empirical
Rashomon set $\hat{\mathcal{R}}_m$ satisfying Overall Accuracy Equality (Definition 3, Section 2)
with ambiguity $\alpha_{\hat{\mathcal{R}}_m} = \min\{1, m\epsilon\}$. On finite datasets, the
formalization makes three implicit boundary conditions explicit (in addition to distinct feature
vectors `Function.Injective x` so deterministic functions $X \to \mathbb{R}$ can separate sample
points):

1. **At least two models ($m \ge 2$)**: By Definition 1 (Section 2),
   $\alpha_{\hat{\mathcal{R}}_m} = \frac{1}{n}\sum_{i=1}^n \max_{g, g' \in \hat{\mathcal{R}}_m} \mathbb{1}[g(\boldsymbol{x}_i) \ne g'(\boldsymbol{x}_i)]$.
   When $m = 1$, $\hat{\mathcal{R}}_1$ consists of a single classifier, so
   $\alpha_{\hat{\mathcal{R}}_1} = 0$ identically, whereas $\min\{1, 1 \cdot \epsilon\} = \epsilon > 0$
   for $\epsilon \in (0, 0.5]$.
   - **Formalized counterexample**: `Papers.arxiv_2306_09425.counterexample_prop_worst_case_m_eq_one`
     in [`Orthogonality.lean`](Papers/arxiv_2306_09425/Orthogonality.lean) (`m = 1`, `n = 4`, `K = 1`, `ε = 1 / 4`).

2. **Integer divisibility of group error counts ($n_g \epsilon \in \mathbb{N}$)**: On a finite
   dataset of size $n = \sum_{g=1}^K n_g$, any classifier makes an integer number of errors
   $e_g \in \{0, \dots, n_g\}$ on group $g$. Consequently, exact OAE with group error rate
   $\epsilon$ and exact ambiguity $\min\{1, m\epsilon\}$ hold whenever $n_g \epsilon \in \mathbb{N}$
   for every nonempty group $g$, whereas for general group sizes $n_g$ integer floor rounding gives
   $\alpha_{\hat{\mathcal{R}}_m} = \frac{1}{n}\sum_{g=1}^K \min\{n_g, m\lfloor n_g \epsilon\rfloor\} \le \min\{1, m\epsilon\}$
   (with exact OAE whenever all nonempty groups have equal size).
   - **Formalized counterexample**: `Papers.arxiv_2306_09425.counterexample_prop_worst_case_nondivisible`
     in [`Orthogonality.lean`](Papers/arxiv_2306_09425/Orthogonality.lean) (`m = 2`, `n = 3`, `K = 1`, `ε = 1 / 4`, where any
     model with empirical 0-1 loss $\le 1/4$ makes $0$ errors and hence $\alpha_{\hat{\mathcal{R}}_2} = 0 \ne 1/2$).
   - **Formalized sharp theorems**: `Papers.arxiv_2306_09425.exists_rashomon_oae_maximal_ambiguity`
     (exact OAE and $\alpha_{\hat{\mathcal{R}}_m} = \min\{1, m\epsilon\}$ for $m \ge 2$ and
     $n_g \epsilon \in \mathbb{N}$),
     `Papers.arxiv_2306_09425.exists_inEmpiricalRashomonSet_oae_maximal_ambiguity`, and
     `Papers.arxiv_2306_09425.exists_rashomon_floor_ambiguity` (general finite-sample
     floor-rounding formula for arbitrary $n_g$) in [`Orthogonality.lean`](Papers/arxiv_2306_09425/Orthogonality.lean).

### 2. Theorem 4.1 (Section 4.1)

In the main text of Theorem 4.1, the uniform validation-set concentration bound (Eq. (9)) is stated
with a strict inequality:
$$\mathbb{P}\!\left(\left|\boldsymbol{h}^{\mathrm{ens},\boldsymbol{\lambda}}(\boldsymbol{x}) - \tilde{\boldsymbol{h}}^{\mathrm{ens},\boldsymbol{\gamma}}(\boldsymbol{x})\right| < \nu \text{ for all } \boldsymbol{x} \in \mathcal{D}_{\mathrm{valid.}}\right) > 1 - 4 n e^{-\nu^2 m / (2c)}.$$
When $\mathcal{D}_{\mathrm{valid.}} = \emptyset$ ($n = 0$), both sides equal $1$, so the strict
inequality does not hold; furthermore, the paper's own proof in Appendix A establishes the
non-strict inequality $\ge 1 - 4 n e^{-\nu^2 m / (2c)}$ via McDiarmid's bounded-differences
inequality and a union bound. The formalization proves the non-strict bound $\ge$, makes explicit
the implicit positivity hypotheses `1 ≤ m` and `0 < c` (together with measurability and $[0, 1]$
score bounds), and generalizes the sampling law from $\mathrm{Unif}(\mathcal{T}(\mathcal{D}))$ to
any probability measure $P$ on the hypothesis space $H$.
- **Formalized theorems**: `Papers.arxiv_2306_09425.ensemble_score_concentration_pointwise`,
  `Papers.arxiv_2306_09425.ensemble_score_concentration_uniform`, and
  `Papers.arxiv_2306_09425.uniform_ensemble_score_concentration` (Remark 1 specialization, $c = 1$)
  in [`EnsembleConcentration.lean`](Papers/arxiv_2306_09425/EnsembleConcentration.lean).

### 3. Theorem 4.2 (Section 4.2)

In Section 4.2, Theorem 4.2 assumes that both ensembled classifiers
$\boldsymbol{h}^{\mathrm{ens},\boldsymbol{\lambda}}$ and
$\tilde{\boldsymbol{h}}^{\mathrm{ens},\boldsymbol{\gamma}}$ are $(P_{\boldsymbol{X}}, \delta, \theta)$-confident
in the sense of Definition 5, $\mathbb{P}_{\boldsymbol{X} \sim P_{\boldsymbol{X}}}(|h(\boldsymbol{X}) - \tfrac{1}{2}| < \delta) < \theta$.
As stated, Definition 5 leaves the feature measure $P_{\boldsymbol{X}}$ uncoupled from the
evaluation set $\mathcal{D}_0$ and from the randomness of the $2m$ model draws (for instance, if
$P_{\boldsymbol{X}}$ assigns zero mass to $\mathcal{D}_0$, confidence under $P_{\boldsymbol{X}}$
does not constrain scores on $\mathcal{D}_0$), whereas the Appendix A proof bounds the
model-draw probability $\mathbb{P}(|\boldsymbol{h}^{\mathrm{ens}}(\boldsymbol{x}) - \tfrac{1}{2}| \le \delta) \le \theta$
pointwise for each $\boldsymbol{x} \in \mathcal{D}_0$. The formalization addresses this cleanly via
two theorems in [`EnsembleConcentration.lean`](Papers/arxiv_2306_09425/EnsembleConcentration.lean) (under `1 ≤ m`, `0 < c`,
`0 ≤ δ`, measurability, and $[0, 1]$-valued scores):

1. **Empirical confidence on $\mathcal{D}_0$**: `Papers.arxiv_2306_09425.ensemble_prediction_agreement_of_confident`
   instantiates $P_{\boldsymbol{X}}$ in Definition 5 (`IsConfidentClassifier`) as the uniform
   empirical measure `Papers.arxiv_2306_09425.empiricalSetMeasure D₀` on $\mathcal{D}_0$ uniformly
   in the model-draw realization $\omega$, yielding the stated agreement probability
   $\ge 1 - (4 e^{-2\delta^2 m / c} + 2\theta)|\mathcal{D}_0|$.
2. **Pointwise margin over model randomness**: `Papers.arxiv_2306_09425.ensemble_prediction_agreement_of_pointwise_margin`
   directly assumes the pointwise margin bound over the i.i.d. model draws for each
   $\boldsymbol{x} \in \mathcal{D}_0$ (matching the Appendix A proof) and proves the same lower
   bound $\ge 1 - (4 e^{-2\delta^2 m / c} + 2\theta)|\mathcal{D}_0|$.

## Source & Attribution

- **Title**: *Arbitrariness Lies Beyond the Fairness-Accuracy Frontier*
- **Author(s)**: Carol Xuan Long, Hsiang Hsu, Wael Alghamdi, Flavio P. Calmon
- **Copyright**: Copyright © 2023 Carol Xuan Long, Hsiang Hsu, Wael Alghamdi, Flavio P. Calmon (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.09425 (`arXiv:2306.09425v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification Status

- **Formalized results (under standard Lean axioms)**:
  - **Section 2 (Problem Formulation)**: Empirical Rashomon sets
    $\hat{\mathcal{R}}_m(\mathcal{H}, \mathcal{D}, \epsilon)$, ambiguity
    $\alpha_{\hat{\mathcal{R}}_m}$ (Definition 1), universal upper bound
    $\alpha_{\hat{\mathcal{R}}_m} \le \min\{1, m\epsilon\}$, per-sample score standard deviation
    $s_{\boldsymbol{x}}$ and empirical quantiles (Definition 2), straddling-threshold bound when
    $s_{\boldsymbol{x}} > \frac{1}{4}\sqrt{m/(m-1)}$ and its $s_{\boldsymbol{x}} \ge \frac{1}{2}$
    corollary, Overall Accuracy Equality (Definition 3), Statistical Parity, Equalized Odds, and
    Mean Equalized Odds (Eq. (6)).
  - **Section 3 (Orthogonality of Fairness and Arbitrariness)**:
    - Example 1 (`Ambiguity ≠ OAE`, Figure 2): concrete constructions of OAE-satisfying classifiers
      with ambiguity $2\epsilon$ (up to $1$) and OAE-violating classifiers with ambiguity $0$.
    - Proposition 3.1: sharp achievability of exact OAE and maximal ambiguity $\min\{1, m\epsilon\}$
      under $m \ge 2$ and integer group error counts $n_g \epsilon \in \mathbb{N}$, the general
      floor-rounding ambiguity formula $\frac{1}{n}\sum_g \min\{n_g, m\lfloor n_g \epsilon\rfloor\}$,
      and explicit counterexamples for the $m = 1$ and non-divisible finite-sample boundary
      conditions (see `## Formalization Notes`).
    - Example 2 (Figure 3): symmetric two-group one-dimensional Gaussian mixture threshold
      classifiers, proving reflection symmetry of error and Mean EO, uniqueness of the
      unconstrained optimal threshold $t = 0$, and splitting into two symmetric
      constrained-optimal thresholds $\pm t^*$ ($t^* > 0$) under $\textsc{Mean EO} \le \tau$
      (instantiated concretely on $\mu = (1/2, 1)$, $\sigma = (1, 1/2)$, $\tau = 0.1$).
  - **Section 4 (Ensemble Algorithm for Arbitrariness Reduction)**:
    - Definition 4: probability-simplex ensemble classifiers
      $\boldsymbol{h}^{\mathrm{ens}, \boldsymbol{\lambda}}(\boldsymbol{x}) = \sum_{i=1}^m \lambda_i h_i(\boldsymbol{x})$.
    - Theorem 4.1: pointwise and validation-set uniform exponential score concentration between two
      independent $m$-model ensembles via McDiarmid's bounded-differences inequality, plus Remark
      1's uniform-weight specialization ($c = 1$).
    - Definition 5 and Theorem 4.2: high-probability agreement of thresholded predictions across
      $\mathcal{D}_0$ with rate $1 - (4 e^{-2\delta^2 m / c} + 2\theta)|\mathcal{D}_0|$, proved
      both under Definition 5 with respect to the empirical distribution on $\mathcal{D}_0$ and
      under pointwise ensemble margin confidence.
- **Boundary of formalization**: Section 5 (Experimental Results) reports empirical experiments on
  the HSLS, ENEM, and UCI Adult datasets and contains no mathematical theorems.

## Module Map

- [`Papers/arxiv_2306_09425/`](Papers/arxiv_2306_09425/): Root umbrella importing all modules
  in the formalization.
- [`Papers/arxiv_2306_09425/Defs.lean`](Papers/arxiv_2306_09425/Defs.lean): Definitions 1–5, fairness metrics (`OAE`, `SP`,
  `EO`, `Mean EO`), and basic ambiguity and variance bounds.
- [`Papers/arxiv_2306_09425/Orthogonality.lean`](Papers/arxiv_2306_09425/Orthogonality.lean): Section 3 Example 1,
  Proposition 3.1 sharp achievability and finite-sample boundary counterexamples, and OAE bridge.
- [`Papers/arxiv_2306_09425/GaussianThresholds.lean`](Papers/arxiv_2306_09425/GaussianThresholds.lean): Section 3 Example 2
  symmetric two-group Gaussian threshold classifier analysis and concrete instantiation.
- [`Papers/arxiv_2306_09425/EnsembleConcentration.lean`](Papers/arxiv_2306_09425/EnsembleConcentration.lean): Section 4
  McDiarmid concentration bounds for ensembled scores (Theorem 4.1) and thresholded predictions
  (Theorem 4.2).
- `## Formalization Notes`: Notes on boundary conditions and refinements in Proposition 3.1,
  Theorem 4.1, and Theorem 4.2.
