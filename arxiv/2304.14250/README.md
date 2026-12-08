# Formalization of *Discrete Rubio de Francia extrapolation theorem via factorization of weights and iterated algorithms* (`arXiv:2304.14250v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of S. H. Saker, A. I. Saied, and R. P. Agarwal,
*"Discrete Rubio de Francia extrapolation theorem via factorization of weights and iterated
algorithms"* (`arXiv:2304.14250v1`), inside `namespace Papers.arxiv_2304_14250` and exported via
`Papers/arxiv_2304_14250/`.

## Formalization Notes

The notes below record mathematical statement discrepancies identified while formalizing S. H. Saker,
A. I. Saied, and R. P. Agarwal, *"Discrete Rubio de Francia extrapolation theorem via factorization
of weights and iterated algorithms"* (`arXiv:2304.14250v1`, `main.tex`).
For each item, the Lean 4 modules include both a counterexample satisfying the standing positivity
and Muckenhoupt hypotheses of the paper and a proof of the amended statement in Lean with standard
axioms.

---

### 1. Lemma 1.2, Part `2)` — Log-Convex Interpolation of $\mathcal{A}_p$ Norms

- **Source location**: `arXiv:2304.14250v1`, `main.tex`, lines 585–592 (Lemma 1.2, part
  `2)`).
- **Source statement**: For $w_1, w_2 \in \mathcal{A}_p$ ($1 < p < \infty$) and $0 < \alpha \le 1$,
  $w_1^\alpha w_2^{1-\alpha} \in \mathcal{A}_p$ with exact equality
  $$[w_1^\alpha w_2^{1-\alpha}]_{\mathcal{A}_p} = [w_1]_{\mathcal{A}_p}^\alpha [w_2]_{\mathcal{A}_p}^{1-\alpha}.$$
- **Note**: Applying Hölder's inequality to each prefix interval $\{1, \dots, n\}$ yields the
  log-convex upper bound $\le$, whereas equality fails whenever $0 < \alpha < 1$ and $w_1, w_2$
  attain their prefix characteristics asymmetrically. Setting $p = 2$, $\alpha = 1/2$,
  $w_1 = (4, 1, 1, \dots)$, and $w_2 = (1/4, 1, 1, \dots)$ gives $w_1, w_2 \in \mathcal{A}_2$ with
  $[w_1]_{\mathcal{A}_2}, [w_2]_{\mathcal{A}_2} \ge 25/16$, while $w_1^{1/2} w_2^{1/2} \equiv 1$
  has $[w_1^{1/2} w_2^{1/2}]_{\mathcal{A}_2} = 1 < 25/16$.
- **Counterexample declarations**:
  `Papers.arxiv_2304_14250.counterexample_lemma1_2_part2_lt` and
  `Papers.arxiv_2304_14250.counterexample_lemma1_2_part2_eq` in `WeightStructure.lean`.
- **Amended declarations**:
  `Papers.arxiv_2304_14250.IsPrefixAp.mul_rpow_one_sub` and
  `Papers.arxiv_2304_14250.prefixApNorm_mul_rpow_one_sub_le` in `WeightStructure.lean` (replacing
  $=$ by $\le$ for $0 \le \alpha \le 1$).

---

### 2. Theorems 3.3 and 3.4 — Endpoint $p = 1$, Power-Sum Scaling, and Operator Exponent

- **Source location**: `arXiv:2304.14250v1`, `main.tex`, lines 1467–1497 (Theorem 3.3)
  and lines 1501–1535 (Theorem 3.4).
- **Source statements**:
  1. Theorem 3.3 combines Theorems 3.1 and 3.2 in $p_0$-th and $p$-th power-sum form
     ($\sum_{k=1}^\infty w_0(k) f(k)^{p_0} \le \varphi_{p_0}([w_0]_{\mathcal{A}_{p_0}})
     \sum_{k=1}^\infty w_0(k) g(k)^{p_0} \implies \sum_{k=1}^\infty w(k) f(k)^p \le
     \varphi_p(p_0, p, [w]_{\mathcal{A}_p}) \sum_{k=1}^\infty w(k) g(k)^p$) over $1 \le p < \infty$,
     retaining the norm-level expressions $\varphi_p$ from `(3.3)` and `(3.15)` for $p < p_0$ and
     $p > p_0$ (and omitting the diagonal case $p = p_0$).
  2. Theorem 3.4 writes $[w]_{\mathcal{A}_{p_0}}$ in place of $[w_0]_{\mathcal{A}_{p_0}}$ in the
     hypothesis (`main.tex`, line 1507) and retains exponent $p_0$ rather than $p$ in the
     conclusion $\sum_{k=1}^\infty |\mathcal{T}f(k)|^{p_0} w(k) \le \varphi_p
     \sum_{k=1}^\infty |f(k)|^{p_0} w(k)$ for $w \in \mathcal{A}_p$ (`main.tex`, lines 1513–1517).
- **Discrepancies**:
  1. *Target endpoint $p = 1$*: consistent with the restriction $1 < p < \infty$ noted in the
     Abstract (`main.tex`, line 101) and Introduction (`main.tex`, line 490), extrapolation to
     $p = 1$ fails when $p_0 > 1$. For $p_0 = 2$, $p = 1$, $w \equiv 1 \in \mathcal{A}_1$,
     $g = \delta_1$, and $f = \mathcal{M}\delta_1(k) = 1/k$, the weighted $\ell_2(w_0)$ bound holds
     for every $w_0 \in \mathcal{A}_2$ with a strictly positive, strictly increasing function
     $\varphi_2$ on $[1, \infty)$, yet $\sum_{k=1}^\infty w(k) g(k) = 1$ while
     $\sum_{k=1}^\infty w(k) f(k) = \sum_{k=1}^\infty \frac{1}{k} = \infty$.
  2. *Power-sum vs. norm-level constant scaling*: an initial $p_0$-th power-sum factor
     $\varphi_{p_0}([w_0]_{\mathcal{A}_{p_0}})$ corresponds to norm factor
     $\varphi_{p_0}([w_0]_{\mathcal{A}_{p_0}})^{1/p_0}$, and raising the extrapolated
     $\ell_p(w)$-norm bound to the $p$-th power raises the constant to power $p$. Using the
     un-exponentiated norm constants in power-sum form fails on $w \equiv 1$ with strictly positive,
     strictly increasing $\varphi_{p_0}$ both for $1 < p_0 < p$ ($p_0 = 2, p = 4$) and for
     $1 < p < p_0$ ($p_0 = 4, p = 2$).
  3. *Operator target exponent*: keeping exponent $p_0$ in the conclusion of Theorem 3.4 fails for
     $\mathcal{T} = \mathcal{M}$, $p_0 = 3/2$, $p = 2$, $w(k) = k^{1/2} \in \mathcal{A}_2$, and
     $f = \delta_1$, where $\sum_{k=1}^\infty |f(k)|^{3/2} w(k) = 1$ while
     $\sum_{k=1}^\infty |\mathcal{M}f(k)|^{3/2} w(k) = \sum_{k=1}^\infty \frac{1}{k} = \infty$.
- **Counterexample declarations** (in `Applications.lean`):
  - `Papers.arxiv_2304_14250.counterexample_theorem3_3_endpoint_one`
  - `Papers.arxiv_2304_14250.counterexample_theorem3_3_power_const_up`
  - `Papers.arxiv_2304_14250.counterexample_theorem3_3_power_const_down`
  - `Papers.arxiv_2304_14250.counterexample_theorem3_4_printed_exponent`
- **Repaired declarations** (in `Extrapolation.lean`):
  - Norm-level full-range extrapolation (`1 ≤ p₀ < ∞`, `1 < p < ∞`, preserving the printed
    $\varphi_p$ formulas for $p < p_0$ and $p > p_0$ and adding $\varphi_{p_0}([w]_{\mathcal{A}_p})$
    at $p = p_0$): `Papers.arxiv_2304_14250.weightedLpENorm_le_extrapolationNormConst`,
    `Papers.arxiv_2304_14250.weightedLpNorm_le_extrapolationNormConst`,
    `Papers.arxiv_2304_14250.operator_weightedLpENorm_le_extrapolationNormConst`, and
    `Papers.arxiv_2304_14250.operator_weightedLpNorm_le_extrapolationNormConst`.
  - Power-sum full-range extrapolation (`1 ≤ p₀ < ∞`, `1 < p < ∞`, with `extrapolationPowerConst`
    and target exponent $p$):
    `Papers.arxiv_2304_14250.weightedPowerSum_le_extrapolationPowerConst`,
    `Papers.arxiv_2304_14250.tsum_weighted_rpow_le_extrapolationPowerConst`,
    `Papers.arxiv_2304_14250.operator_weightedPowerSum_le_extrapolationPowerConst`, and
    `Papers.arxiv_2304_14250.operator_tsum_rpow_le_extrapolationPowerConst`.

---

### 3. Theorem 3.5, Part `(3)` — Prefix $\mathcal{A}_\infty$ vs. $\bigcup_{p > 1} \mathcal{A}_p$

- **Source location**: `arXiv:2304.14250v1`, `main.tex`, lines 1556–1559 (Theorem 3.5,
  part `(3)`).
- **Source statement**: $\mathcal{A}_\infty = \bigcup_{1 < p} \mathcal{A}_p$ with
  $[w]_{\mathcal{A}_\infty} = \lim_{p \to \infty} [w]_{\mathcal{A}_p}$.
- **Note**: On Euclidean spaces (where Muckenhoupt conditions are tested over all cubes or
  subintervals), Hruščev's $\mathcal{A}_\infty$ class coincides with $\bigcup_{p > 1} \mathcal{A}_p$
  via reverse Hölder self-improvement. When restricted purely to anchored discrete prefix intervals
  $J = \{1, \dots, n\} \subset \mathbb{Z}_+$ (`main.tex`, lines 407–409, 455–458), sparse deep
  troughs have negligible logarithmic prefix average while making $w(k)^{-1/(p-1)}$ grow faster than
  any polynomial in $n$. Specifically, the positive weight
  $$w(k) = \begin{cases} e^{-k} & \text{if } k = 2^m \text{ for some } m \ge 1, \\ 1 & \text{otherwise} \end{cases}$$
  satisfies $[w]_{\mathcal{A}_\infty} \le e^2 < \infty$, yet at $n = 2^m$ its prefix average is at
  least $1/2$ while $\left(\frac{1}{n}\sum_{k=1}^n w(k)^{-1/(p-1)}\right)^{p-1} \ge e^n / n^{p-1}
  \to \infty$ as $m \to \infty$ for every $p > 1$, so $w \notin \bigcup_{p > 1} \mathcal{A}_p$.
- **Counterexample declarations**:
  `Papers.arxiv_2304_14250.dyadicExpSpikeWeight`,
  `Papers.arxiv_2304_14250.isPrefixAInfty_dyadicExpSpikeWeight`,
  `Papers.arxiv_2304_14250.not_isPrefixAp_dyadicExpSpikeWeight`, and
  `Papers.arxiv_2304_14250.counterexample_theorem3_5_part3` in `WeightStructure.lean`.
- **Amended declarations**:
  `Papers.arxiv_2304_14250.iUnion_isPrefixAp_subset_isPrefixAInfty` (proving the containment
  $\bigcup_{p > 1} \mathcal{A}_p \subseteq \mathcal{A}_\infty$),
  `Papers.arxiv_2304_14250.tendsto_prefixApNorm_atTop_of_isPrefixAp` (proving the Hruščev limit
  $\lim_{p \to \infty} [w]_{\mathcal{A}_p} = [w]_{\mathcal{A}_\infty}$ for every
  $w \in \bigcup_{p > 1} \mathcal{A}_p$) in `WeightStructure.lean`, and
  `Papers.arxiv_2304_14250.IsPrefixAInfty.exists_factorization_isPrefixAp` (factoring every
  $w \in \mathcal{A}_\infty$ as $w = v \cdot \sigma$ with $v \in \mathcal{A}_q$ and bounded
  logarithmic prefix averages of $1/\sigma$) in `Applications.lean`.

---

### 4. Corollaries 3.1 and 3.2 — Constant Dependence and Endpoint $p = r$

- **Source location**: `arXiv:2304.14250v1`, `main.tex`, lines 1566–1598 (Corollary 3.1)
  and lines 1600–1638 (Corollary 3.2).
- **Source statements**:
  1. Corollary 3.1 states that if $\sum_{k=1}^\infty w_0(k) f(k)^{p_0} \le C
     \sum_{k=1}^\infty w_0(k) g(k)^{p_0}$ for all $w_0 \in \mathcal{A}_{p_0/r}$ ($0 < r \le p_0$),
     then $\sum_{k=1}^\infty w(k) f(k)^p \le C \sum_{k=1}^\infty w(k) g(k)^p$ for all
     $r \le p < \infty$ and $w \in \mathcal{A}_{p/r}$ with the same symbol $C$ (whereas its proof at
     lines 1591–1596 applies Theorem 3.3 to $q = p/r > 1$, i.e., $p > r$).
  2. Corollary 3.2 states the analogous $\mathcal{A}_\infty$ implication across all
     $0 < p_0, p < \infty$ and $w \in \mathcal{A}_\infty$ with the same symbol $C$, invoking
     $w \in \bigcup_{s > 1} \mathcal{A}_s$ from Theorem 3.5 `(3)` in its proof (`main.tex`, lines
     1632–1636).
- **Discrepancies**:
  1. Retaining the identical numerical constant $C$ fails when $p \ne p_0$: for $r = 1$, $p_0 = 2$,
     $p = 4$, $C = 100$, $f = 10 \delta_1$, $g = \delta_1$, and $w \equiv 1$, the hypothesis holds
     with $C = 100$ for all $w_0$, while $\sum w f^4 = 10000 > 100 = C \sum w g^4$.
  2. At the endpoint $p = r$ ($q = p/r = 1$) in Corollary 3.1, rescaled weight-dependent
     extrapolation fails via the $r = 1, p_0 = 2, p = 1$ harmonic maximal example.
  3. Although the proof step $w \in \mathcal{A}_\infty \implies \exists s > 1, w \in \mathcal{A}_s$
     in Corollary 3.2 fails on anchored prefix intervals (Item 3 above), Corollary 3.2 itself holds
     across the entire class $w \in \mathcal{A}_\infty$ and all $0 < p_0, p < \infty$ with an
     explicit constant `aInftyExtrapolationConst p₀ p φ [w]_{A_∞}` via the dyadic-shell
     factorization $w = v \cdot \sigma$ (`IsPrefixAInfty.exists_factorization_isPrefixAp`).
- **Counterexample declarations** (in `Applications.lean`):
  `Papers.arxiv_2304_14250.counterexample_corollary3_1_same_const`,
  `Papers.arxiv_2304_14250.counterexample_corollary3_1_endpoint`, and
  `Papers.arxiv_2304_14250.counterexample_corollary3_2_same_const`.
- **Repaired declarations** (in `Applications.lean`):
  `Papers.arxiv_2304_14250.corollary3_1_weightedPowerSum_le`,
  `Papers.arxiv_2304_14250.corollary3_1_const_weightedPowerSum_le`,
  `Papers.arxiv_2304_14250.corollary3_1_tsum_weighted_rpow_le`,
  `Papers.arxiv_2304_14250.corollary3_2_weightedPowerSum_le`,
  `Papers.arxiv_2304_14250.corollary3_2_const_weightedPowerSum_le`, and
  `Papers.arxiv_2304_14250.corollary3_2_tsum_weighted_rpow_le`.

## Source & Attribution

- **Title**: *Discrete Rubio de Francia extrapolation theorem via factorization of weights and iterated algorithms*
- **Author(s)**: S. H. Saker, A. I. Saied, R. P. Agarwal
- **Copyright**: Copyright © 2023 S. H. Saker, A. I. Saied, R. P. Agarwal (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.14250 (`arXiv:2304.14250v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, theorems, corollaries, counterexamples, and concrete benchmarks in this
formalization are proved unconditionally under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with zero custom axioms, zero external megatheorems, and zero
open-conjecture hypotheses. In particular, cited prerequisite pillars from the discrete harmonic
analysis literature—including the quantitative $\ell_p(w)$-boundedness characterization of the
discrete prefix Hardy–Littlewood maximal operator $\mathcal{M}$, the discrete Peter Jones
factorization $\mathcal{A}_p = \mathcal{A}_1 \cdot \mathcal{A}_1^{1-p}$, the power-weight
characterizations on $\mathbb{Z}_+$, the Hruščev norm limit
$\lim_{p \to \infty} [w]_{\mathcal{A}_p} = [w]_{\mathcal{A}_\infty}$ on
$\bigcup_{p > 1} \mathcal{A}_p$, and a dyadic-shell factorization $w = v \cdot \sigma$ extending
$\mathcal{A}_\infty$ extrapolation across the entire discrete prefix $\mathcal{A}_\infty$
class—are proved from first principles under standard Lean axioms.

### Standing Mathematical Conventions

- **Index set and prefix intervals**: $\mathbb{Z}_+ = \{1, 2, 3, \dots\}$ is modeled by `ℕ+`
  (`PNat`), and anchored prefix intervals $J = \{1, \dots, n\}$ (`main.tex`, lines 407–409) are
  modeled by `prefixInterval n = Finset.Icc 1 n`. Following Sections 2–3 (`main.tex`, lines
  831–1026), Muckenhoupt characteristics take the supremum over all $n \ge 1$ and the discrete
  prefix maximal operator is $\mathcal{M}f(k) = \sup_{n \ge k} \frac{1}{n}\sum_{j=1}^n |f(j)|$.
- **Strict positivity of weights**: Because the $\mathcal{A}_p$ and $\mathcal{A}_\infty$
  definitions evaluate $w(k)^{-1/(p-1)}$, $\log(1/w(k))$, and division by $w(k)$ in
  $\mathcal{M}'h = \mathcal{M}(wh)/w$, Muckenhoupt weights carry the standing positivity predicate
  `IsPositiveWeight w` ($\forall k \in \mathbb{Z}_+, 0 < w(k)$). Similarly, in the Rubio de Francia
  algorithms $\mathcal{N}h$ and $\mathcal{N}'h$, $\mathcal{A}_1$ membership of $\mathcal{N}h$ and
  $(\mathcal{N}'h) w$ makes explicit that $h \in \ell_p(w)$ (or $\ell_{p'}(w)$) is not identically
  zero.
- **Monotonicity of bound functions**: Consistent with Corollaries 3.1 and 3.2 (which specialize
  extrapolation to constant bounds), "increasing on $[1, \infty)$" is formalized as
  `MonotoneOn φ (Set.Ici 1)` ($\forall x \le y \text{ in } [1, \infty),\; \varphi(x) \le
  \varphi(y)$), while all counterexamples in `## Formalization Notes` satisfy strict positivity and
  `StrictMonoOn φ (Set.Ici 1)`.

## Module Architecture

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv-2304.14250/Defs.lean` | `prefixInterval`, `IsPositiveWeight`, `kroneckerSeq`; weighted spaces `weightedPowerSum`, `weightedLpENorm`, `MemWeightedLp`, `weightedLpNorm`; finite/countable Hölder, Minkowski, and $\ell_p(w)$ duality; `prefixMaximalENorm` and `prefixMaximal`. |
| `Papers/arxiv-2304.14250/Weights.lean` | Discrete prefix Muckenhoupt classes and norms `IsPrefixA1`/`prefixA1Norm`, `IsPrefixAp`/`prefixApNorm`, and `IsPrefixAInfty`/`prefixAInftyNorm`; lower bounds $\ge 1$, constant evaluations, and pointwise finiteness of $\mathcal{M}$ on $\ell_p(w)$. |
| `Papers/arxiv-2304.14250/WeightStructure.lean` | Lemma 1.1 (power contraction and conjugate duality), Lemma 1.2 parts `2)`–`3)` and $\mathcal{A}_1$ synthesis, power weights $k^\lambda$ and asymptotic constant $\Phi(p, \lambda)$, Theorem 3.5 ($\mathcal{A}_1 \subset \mathcal{A}_p \subset \mathcal{A}_\infty$ and Hruščev limit), and counterexamples for Lemma 1.2 `2)` and Theorem 3.5 `(3)`. |
| `Papers/arxiv-2304.14250/MaximalBounds.lean` | Operator norms `prefixMaximalOpENorm` and `prefixMaximalOpNorm`, quantitative dyadic-shell bound `prefixMaximalBound`, and the full equivalence `prefixMaximal_bounded_iff_isPrefixAp` ($1 < p < \infty$). |
| `Papers/arxiv-2304.14250/JonesFactorization.lean` | Lemma 1.2 part `1)`: full discrete Peter Jones factorization $w \in \mathcal{A}_p \iff \exists w_1, w_2 \in \mathcal{A}_1,\; w = w_1 w_2^{1-p}$ (`isPrefixAp_iff_exists_isPrefixA1_mul_rpow`) and witnesses on non-$\mathcal{A}_1$ power weights. |
| `Papers/arxiv-2304.14250/RubioAlgorithms.lean` | Theorem 2.1 (`rescaledDualMaximal`), Lemma 2.1 (`rubioAlgo`), Lemma 2.2 and `(3.19)` (`dualPrefixMaximal`, `dualPrefixMaximalOpNorm_eq`), Lemma 2.3 (`dualRubioAlgo`), and Lemmas 2.4–2.5 (reverse factorization bounds). |
| `Papers/arxiv-2304.14250/Extrapolation.lean` | Explicit extrapolation constants (`extrapolationNormConstDown`, `extrapolationNormConstUp`, `extrapolationNormConst`, `extrapolationPowerConst`) and Theorems 3.1–3.4 (downward, upward, full-range sequence-pair, and non-sublinear operator extrapolation in both norm and power-sum forms). |
| `Papers/arxiv-2304.14250/Applications.lean` | Dyadic-shell $\mathcal{A}_\infty$ factorization (`IsPrefixAInfty.exists_factorization_isPrefixAp`), Corollaries 3.1–3.2 (rescaled $\mathcal{A}_{p/r}$ and unconditional $\mathcal{A}_\infty$ extrapolation across $0 < p_0, p < \infty$), statement-discrepancy counterexamples, and `benchmark_extrapolation_geometricMeanMaximalOp` / `benchmark_corollary3_2_dyadicExpSpikeWeight`. |
| `Papers/arxiv_2304_14250/` | Top-level umbrella module re-exporting all eight submodules. |

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Key Lean declarations |
|:--- |:--- |
| §1 Maximal boundedness (`lines 431–444`) | `prefixMaximal_bounded_iff_isPrefixAp`, `IsPrefixAp.prefixMaximalOpNorm_le` |
| §1 Power weights (`eq. (1.12)`, `lines 461–472`) | `powerWeight`, `powerWeightAsympConst`, `isPrefixAp_powerWeight_iff`, `isPrefixA1_powerWeight_iff`, `tendsto_powerWeightAsympConst_one_right` |
| Lemma 1.1 `(i)`–`(ii)` (`lines 562–576`) | `IsPrefixAp.rpow`, `prefixApNorm_rpow_le`, `isPrefixAp_dual_iff`, `prefixApNorm_dual` |
| Lemma 1.2 `1)` (`lines 582–583`) | `IsPrefixAp.exists_isPrefixA1_mul_rpow`, `isPrefixAp_iff_exists_isPrefixA1_mul_rpow` |
| Lemma 1.2 `2)`–`3)` (`lines 585–597`) | `IsPrefixAp.mul_rpow_one_sub`, `prefixApNorm_mul_rpow_one_sub_le`, `counterexample_lemma1_2_part2_eq`, `IsPrefixAp.mono`, `prefixApNorm_le_of_le` |
| Theorem 2.1 (`lines 646–659`) | `rescaledDualMaximal`, `weightedLpENorm_rescaledDualMaximal_le`, `exists_rescaledDualMaximal_bound` |
| Lemma 2.1 (`lines 661–680`) | `rubioAlgo`, `le_rubioAlgo`, `weightedLpNorm_rubioAlgo_le`, `isPrefixA1_rubioAlgo_of_exists_pos`, `prefixA1Norm_rubioAlgo_le_of_exists_pos` |
| Lemma 2.2 & `(3.19)` (`lines 685–713`, `1370–1376`) | `dualPrefixMaximal`, `exists_dualPrefixMaximal_bound`, `dualPrefixMaximalOpNorm_eq` |
| Lemma 2.3 (`lines 715–743`) | `dualRubioAlgo`, `le_dualRubioAlgo`, `weightedLpNorm_dualRubioAlgo_le`, `isPrefixA1_dualRubioAlgo_mul_of_exists_pos`, `prefixA1Norm_dualRubioAlgo_mul_le_of_exists_pos` |
| Lemma 2.4 (`lines 815–825`) | `isPrefixAp_mul_rubioAlgo_rpow_neg`, `prefixApNorm_mul_rubioAlgo_rpow_neg_le` |
| Lemma 2.5 (`lines 900–912`) | `isPrefixAp_mul_dualRubioAlgo_rpow`, `prefixApNorm_mul_dualRubioAlgo_rpow_le`, `isPrefixAp_mul_dualRubioAlgo_rpow_of_one_le`, `prefixApNorm_mul_dualRubioAlgo_rpow_le_of_one_le` |
| Theorem 3.1 (`lines 1036–1059`) | `extrapolationNormConstDown`, `weightedLpENorm_le_extrapolationNormConstDown`, `weightedLpNorm_le_extrapolationNormConstDown` |
| Theorem 3.2 (`lines 1232–1257`) | `extrapolationNormConstUp`, `weightedLpENorm_le_extrapolationNormConstUp`, `weightedLpNorm_le_extrapolationNormConstUp` |
| Theorem 3.3 (`lines 1467–1497`) | `extrapolationPowerConst`, `weightedPowerSum_le_extrapolationPowerConst`, `tsum_weighted_rpow_le_extrapolationPowerConst`, `weightedLpENorm_le_extrapolationNormConst` |
| Theorem 3.4 (`lines 1501–1535`) | `operator_weightedPowerSum_le_extrapolationPowerConst`, `operator_tsum_rpow_le_extrapolationPowerConst`, `operator_weightedLpNorm_le_extrapolationNormConst`, `benchmark_extrapolation_geometricMeanMaximalOp` |
| Theorem 3.5 (`lines 1547–1560`) | `IsPrefixA1.isPrefixAp`, `IsPrefixAp.isPrefixAInfty`, `tendsto_prefixApNorm_atTop_of_isPrefixAp`, `counterexample_theorem3_5_part3` |
| Corollary 3.1 (`lines 1566–1578`) | `corollary3_1_weightedPowerSum_le`, `corollary3_1_const_weightedPowerSum_le`, `corollary3_1_tsum_weighted_rpow_le` |
| Corollary 3.2 (`lines 1600–1612`) | `IsPrefixAInfty.exists_factorization_isPrefixAp`, `aInftyExtrapolationConst`, `corollary3_2_weightedPowerSum_le`, `corollary3_2_const_weightedPowerSum_le`, `corollary3_2_tsum_weighted_rpow_le` |
