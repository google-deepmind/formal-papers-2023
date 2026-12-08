# Continuous Convexity Measures (`arXiv:2306.02041v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Abel Douzal and Ferdinand Jacobé de Naurois, *Continuous Convexity Measures* (`arXiv:2306.02041`, version `v1`). All theorems, lemmas, and counterexamples are proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), and all declarations live inside `namespace Papers.arxiv_2306_02041`.

## Formalization Notes

The following discrepancies were identified when formalizing Abel Douzal and Ferdinand Jacobé de Naurois, *Continuous Convexity Measures* (`arXiv:2306.02041`, version `v1`, compiled source `main_eng.tex`). All referenced counterexamples and amended statements are formalized and verified in `Papers/arxiv_2306_02041/`.

### 1. Strict vs. Non-Strict Hausdorff Inequality with Closed Neighborhoods (Section 2.2, lines 183–185)

- **Source statement**: Defining the closed $\varepsilon$-neighborhood $V_\varepsilon(K) = \{x \in \mathbb{R}^n \mid d(x, K) \le \varepsilon\}$, the text states that $d_H(A, B) < \varepsilon$ is equivalent to $A \subset V_\varepsilon(B)$ and $B \subset V_\varepsilon(A)$.
- **Note**: With closed neighborhoods $V_\varepsilon(K)$, mutual containment $A \subseteq V_\varepsilon(B) \land B \subseteq V_\varepsilon(A)$ is equivalent to the non-strict bound $d_H(A, B) \le \varepsilon$, whereas strict inequality $d_H(A, B) < \varepsilon$ requires strict neighborhoods $\{x \in \mathbb{R}^n \mid d(x, K) < \varepsilon\}$.
- **Counterexample & Repair (`HausdorffTheory.lean`)**: For every $n \ge 1$, the singletons $A_0 = \{0\}$ and $B_0 = \{e_0\}$ in $\mathbf{C}(\mathbb{R}^n)$ at $\varepsilon = 1$ satisfy $A_0 \subseteq V_1(B_0)$, $B_0 \subseteq V_1(A_0)$, and $d_H(A_0, B_0) = 1$, so $\neg(d_H(A_0, B_0) < 1)$ (`Papers.arxiv_2306_02041.ConvexityMeasure.erratum_one_euclidean_witness`). The exact equivalences are `Papers.arxiv_2306_02041.ConvexityMeasure.dist_le_iff_subset_closedEpsNbhd` and `Papers.arxiv_2306_02041.ConvexityMeasure.dist_lt_iff_subset_openEpsNbhd`.

### 2. Proximity and Remoteness Stability of $m_{\mathrm{cihi}}$ (Section 3.4, lines 256–284; Table 1, line 424)

- **Source statement**: Section 2.1 (line 164) includes the proximity axiom $\exists (A_n)_n,\; m(A_n) \to 0$, and Table 1 (line 424) marks $m_{\mathrm{cihi}}$ as remotely stable (`\cmark`).
- **Note**:
  1. For every $A \in \mathbf{C}'(E)$ and any $x_0 \in A$, the closed ball $\overline{B}(x_0, \mathrm{diam}(A)/2)$ is compact and convex and satisfies $d_H(A, \overline{B}(x_0, \mathrm{diam}(A)/2)) \le \mathrm{diam}(A)/2$, forcing $m_{\mathrm{cihi}}(A) \ge 2/3$. Hence no sequence in $\mathbf{C}'(\mathbb{R}^n)$ converges to $0$ under $m_{\mathrm{cihi}}$.
  2. For $n \ge 1$ and $t \ge 2$, the two separated translates $A_t = [0, 1]^n \cup ([0, 1]^n + t e_0) \in \mathbf{C}'(\mathbb{R}^n)$ satisfy $\mathrm{diam}(A_t) = \sqrt{n - 1 + (t + 1)^2}$ and $d_{H, \mathbf{C}_{\mathrm{Conv}}(\mathbb{R}^n)}(A_t) = (t - 1)/2$, so $m_{\mathrm{cihi}}(A_t)$ decreases strictly toward $2/3$ as $t \to \infty$ instead of becoming eventually constant.
- **Counterexamples & Repair (`Measures.lean`, `HausdorffTheory.lean`)**: Proved in `Papers.arxiv_2306_02041.ConvexityMeasure.two_div_three_le_cihi`, `Papers.arxiv_2306_02041.ConvexityMeasure.not_hasProximityNontrivial_cihi`, and `Papers.arxiv_2306_02041.ConvexityMeasure.not_isRemotelyStableNontrivial_cihi`. The positive theorem on $\mathbf{C}'(E)$ is `Papers.arxiv_2306_02041.ConvexityMeasure.isConvexityMeasureWithoutProximityNontrivial_cihi`.

### 3. Printed Definitions of $m_{\mathrm{maxdist}}$ and $m_{\mathrm{CI}}$ (Section 4.1, lines 308 and 312)

- **Source statements**:
  - Line 308 prints $m_{\mathrm{maxdist}}(A) = \frac{-1}{1 + \sup_{x \in \mathrm{co}(A) \setminus A} d(x, A)} + 1$.
  - Line 312 prints $m_{\mathrm{CI}}(A) = \inf_{E \text{ convex},\, E \subseteq A} \frac{\lambda(E)}{\lambda(A)}$.
- **Note**:
  - $\frac{-1}{1 + D} + 1 = \frac{D}{1 + D} = 1 - \frac{1}{1 + D}$ equals $0$ on convex sets ($D = 0$) rather than $1$.
  - Taking the infimum over convex subsets $E \subseteq A$ yields $0$ identically in $\mathbb{R}^n$ ($n \ge 1$), since every singleton $\{x\} \subseteq A$ is convex with $\lambda(\{x\}) = 0$.
- **Counterexamples & Repairs (`Measures.lean`)**: `Papers.arxiv_2306_02041.ConvexityMeasure.maxdistPrinted_eq_one_sub_maxdist` and `Papers.arxiv_2306_02041.ConvexityMeasure.ciPrinted_eq_zero` evaluate the printed formulas, while `Papers.arxiv_2306_02041.ConvexityMeasure.maxdist` ($\frac{1}{1 + d_H(A, \mathrm{co}(A))}$) and `Papers.arxiv_2306_02041.ConvexityMeasure.ci` ($\sup_{E \text{ convex},\, E \subseteq A} \frac{\lambda(E)}{\lambda(A)}$) satisfy Standardisation 2 (`Papers.arxiv_2306_02041.ConvexityMeasure.maxdist_eq_one_iff_convex`, `Papers.arxiv_2306_02041.ConvexityMeasure.ci_eq_one_of_convex`).

### 4. Formulas and Asymptotics on Planar $\ell^p(\mathbb{R}^2)$ Unit Balls (Section 4.2, lines 329 and 363–367)

- **Source statements**: Section 4.2 states $\lim_{p \to 0^+} m_{\mathrm{prob}}(L_p) = 1/2$ (line 329) and lists closed-form expressions for $m_{\mathrm{cihi}}(L_p)$, $m_{\mathrm{CE}}(L_p)$, $m_{\mathrm{maxdist}}(L_p)$, $m_{\mathrm{env}}(L_p)$, and $m_{\mathrm{CI}}(L_p)$ (lines 363–367).
- **Discrepancies & Counterexamples (`LpBalls.lean`, `LpBallsExtremal.lean`, `LpBallsProb.lean`)**:
  1. **Limit of $m_{\mathrm{prob}}(L_p)$**: $m_{\mathrm{prob}}(L_p) \to 0$ as $p \to 0^+$ rather than $1/2$ (`Papers.arxiv_2306_02041.ConvexityMeasure.tendsto_prob_lpBall_zero`, witnessed explicitly by `Papers.arxiv_2306_02041.ConvexityMeasure.erratum_prob_lpBall_limit_witness`).
  2. **Printed formula for $m_{\mathrm{cihi}}(L_p)$ (line 363)**: Refuted at $p = 1/4$ by `Papers.arxiv_2306_02041.ConvexityMeasure.erratum_cihi_lpBall_witness` (using the exact bound `Papers.arxiv_2306_02041.ConvexityMeasure.six_div_seven_le_cihi_lpBall`).
  3. **Printed formula for $m_{\mathrm{CE}}(L_p)$ (line 364)**: The printed formula $\frac{\Gamma(1/p)^2}{\Gamma(2/p)}$ does not match the definition; the exact value is $\frac{1 - \Gamma(1/p)^2 / (p\,\Gamma(2/p))}{4}$ (`Papers.arxiv_2306_02041.ConvexityMeasure.ce_lpBall`), refuted at $p \in \{1, 1/3\}$ by `Papers.arxiv_2306_02041.ConvexityMeasure.erratum_ce_lpBall_witness`.
  4. **Printed formula for $m_{\mathrm{maxdist}}(L_p)$ (line 365)**: $4^{1 - 1/p} \to 0$ as $p \to 0^+$, whereas $d_H(L_p, \mathrm{co}(L_p)) \le 1/2$ implies $m_{\mathrm{maxdist}}(L_p) \ge 2/3$ (`Papers.arxiv_2306_02041.ConvexityMeasure.two_div_three_le_maxdist_lpBall`), refuted at $p = 1/2$ by `Papers.arxiv_2306_02041.ConvexityMeasure.erratum_maxdist_lpBall_witness`.
  5. **Printed formula for $m_{\mathrm{env}}(L_p)$ (line 366)**: The printed formula $\frac{1}{2^{1/p} - 1}$ does not match the area ratio $\mathrm{Area}(L_p)/\mathrm{Area}(\mathrm{co}(L_p))$; the exact value is $\frac{\Gamma(1/p)^2}{p\,\Gamma(2/p)}$ (`Papers.arxiv_2306_02041.ConvexityMeasure.env_lpBall`), refuted at $p = 1/3$ by `Papers.arxiv_2306_02041.ConvexityMeasure.erratum_env_lpBall_witness`.
  6. **Second printed expression for $m_{\mathrm{CI}}(L_p)$ (line 367)**: The first expression $\frac{2^{2 - 2/p} p\,\Gamma(2/p)}{\Gamma(1/p)^2}$ is exact (`Papers.arxiv_2306_02041.ConvexityMeasure.ci_lpBall`), whereas the rewritten expression $\frac{2^{2 - 1/p} p}{m_{\mathrm{CE}}(L_p)}$ has exponent $2 - 1/p$ instead of $2 - 2/p$ and differs from $m_{\mathrm{CI}}(L_{1/2})$ (`Papers.arxiv_2306_02041.ConvexityMeasure.erratum_ci_lpBall_second_witness`).

### 5. Continuity, Remoteness Stability, and Domain Conditions (Section 4.3, lines 375–431; Table 1)

- **Source statements**: Section 4.3 lists continuity properties of auxiliary operators (lines 370–395) and summarizes continuity, remoteness stability, and domain size for all six measures (lines 396–431, Table 1).
- **Discrepancies, Counterexamples & Amended Statements (`ContinuityAnalysis.lean`, `CeContinuity.lean`, `InvariancesAndStability.lean`)**:
  1. **Ball operator (line 375)**: Line 375 writes the open ball $\{y \in \mathbb{R}^n \mid d(x, y) < r\}$, which is neither compact nor nonempty when $r = 0$; the Hausdorff-continuous operator on $\mathbf{C}(E)$ is the closed ball `NonemptyCompacts.closedBall` (`Papers.arxiv_2306_02041.ConvexityMeasure.continuous_closedBall_compacts`).
  2. **Lebesgue volume on compacts (line 385)**: $\lambda$ is continuous on convex bodies `ConvexBody E` (`Papers.arxiv_2306_02041.ConvexityMeasure.continuous_volumeReal_convexBody`), but for every $n \ge 1$ it is discontinuous on $\mathbf{C}(\mathbb{R}^n)$ and $\mathbf{C}'(\mathbb{R}^n)$ along finite $\varepsilon$-nets converging to $[0, 1]^n$ (`Papers.arxiv_2306_02041.ConvexityMeasure.not_continuous_volumeReal_compacts`, `Papers.arxiv_2306_02041.ConvexityMeasure.not_continuous_volumeReal_nontrivialCompacts`).
  3. **Supremum over convex subsets (lines 387–394)**: $A \mapsto \sup_{E \text{ convex} \subseteq A} \varphi(E)$ is discontinuous on $\mathbf{C}'(\mathbb{R}^n)$ ($n \ge 1$) for $\varphi = \mathrm{diam}$ along finite nets converging to $[0, 1]^n$ (`Papers.arxiv_2306_02041.ConvexityMeasure.not_continuous_sSup_convex_diam`).
  4. **Continuity of $m_{\mathrm{env}}$, $m_{\mathrm{CE}}$, and $m_{\mathrm{CI}}$ (lines 407, 411, 413, 421)**:
     - $m_{\mathrm{env}}$ is discontinuous on $\mathbf{C}'(\mathbb{R}^n)$ for every $n \ge 1$ along finite nets converging to $[0, 1]^n$ (`Papers.arxiv_2306_02041.ConvexityMeasure.not_continuous_env_nontrivial`).
     - $m_{\mathrm{CE}}$ is continuous on $\{A \mid \lambda(\mathrm{co}(A)) > 0\}$ in every dimension (`Papers.arxiv_2306_02041.ConvexityMeasure.continuousOn_ce_pos_hull_volume`) and on all of $\mathbf{C}'(\mathbb{R})$ in dimension $1$ (`Papers.arxiv_2306_02041.ConvexityMeasure.continuous_ce_nontrivial_real`), but discontinuous on $\mathbf{C}'(\mathbb{R}^n)$ for $n \ge 2$ along thin rectangular frames converging to a unit segment (`Papers.arxiv_2306_02041.ConvexityMeasure.not_continuous_ce_nontrivial`).
     - $m_{\mathrm{CI}}$ is discontinuous even on $\{A \in \mathbf{C}'(\mathbb{R}^n) \mid \lambda(A) > 0\}$ ($n \ge 1$) along two half-cubes separated by a vanishing gap (`Papers.arxiv_2306_02041.ConvexityMeasure.not_continuousOn_ci_pos_volume`).
  5. **Remoteness stability prose slip for $m_{\mathrm{CI}}$ (line 413 vs. line 396 and line 424)**: Line 413 writes *"unstable by remoteness"*, contradicting line 396 and Table 1 (line 424, `\cmark`). Formalization proves remoteness stability (`Papers.arxiv_2306_02041.ConvexityMeasure.isRemotelyStable_ci`, `Papers.arxiv_2306_02041.ConvexityMeasure.isRemotelyStableNontrivial_ci`).
  6. **Measure-zero domain degeneracy (line 413 and line 425)**: Table 1 restricts the domain column only for $m_{\mathrm{CI}}$, whereas all four volume-ratio measures ($m_{\mathrm{CI}}$, $m_{\mathrm{prob}}$, $m_{\mathrm{env}}$, $m_{\mathrm{CE}}$) vanish on line segments in $\mathbb{R}^n$ ($n \ge 2$) via $0/0 = 0$ (`Papers.arxiv_2306_02041.ConvexityMeasure.euclidean_segment_degeneracy`, `Papers.arxiv_2306_02041.ConvexityMeasure.euclidean_segment_domain_contrast`).

## Source & Attribution

- **Title**: *Continuous Convexity Measures*
- **Author(s)**: Abel Douzal, Ferdinand Jacobé de Naurois
- **Copyright**: Copyright © 2023 Abel Douzal, Ferdinand Jacobé de Naurois (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.02041 (`arXiv:2306.02041`, version `v1`); arXiv math.GT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, axiomatic properties, existence/nonexistence theorems, continuity analyses, invariance and remoteness-stability classifications, and $\ell^p(\mathbb{R}^2)$ unit-ball evaluations in `main_eng.tex` (`arXiv:2306.02041v2`):

1. **Hyperspace Carriers & Convexity Measure Axioms (Sections 2.1, 3.1)**:
   - Compact hyperspace `TopologicalSpace.NonemptyCompacts E` ($\mathbf{C}(E)$) and non-point compact subtype `Papers.arxiv_2306_02041.ConvexityMeasure.NontrivialCompacts E` ($\mathbf{C}'(E)$).
   - Standardisation 1 (`Papers.arxiv_2306_02041.ConvexityMeasure.IsStandardisedOne`), Standardisation 2 (`Papers.arxiv_2306_02041.ConvexityMeasure.IsStandardisedTwo`), Hausdorff continuity (`Continuous`), invariance under isometries (`Papers.arxiv_2306_02041.ConvexityMeasure.IsIsometryInvariant`), homotheties (`Papers.arxiv_2306_02041.ConvexityMeasure.IsHomothetyInvariant` / `Papers.arxiv_2306_02041.ConvexityMeasure.IsNonzeroHomothetyInvariant`), translations (`Papers.arxiv_2306_02041.ConvexityMeasure.IsTranslationInvariant`), and similarities (`Papers.arxiv_2306_02041.ConvexityMeasure.IsSimilarityInvariant`), proximity (`Papers.arxiv_2306_02041.ConvexityMeasure.HasProximity`), and remoteness stability (`Papers.arxiv_2306_02041.ConvexityMeasure.IsRemotelyStable`).
2. **Hausdorff Topology, Nonexistence on $\mathbf{C}(\mathbb{R}^n)$, and Construction of $m_{\mathrm{cihi}}$ (Sections 2.2, 3.1–3.4)**:
   - $\varepsilon$-neighborhood characterizations of the Hausdorff metric and density of finite subsets.
   - Nonexistence of continuous homothety-invariant convexity measures satisfying Standardisation 2 on all nonempty compacts $\mathbf{C}(\mathbb{R}^n)$ (`Papers.arxiv_2306_02041.ConvexityMeasure.not_exists_standardisedTwo_continuous_homothety_euclidean`).
   - Hausdorff-closedness of convex compacts (`Papers.arxiv_2306_02041.ConvexityMeasure.isClosed_setOf_convex_compacts`), $2$-Lipschitz continuity of diameter (`Papers.arxiv_2306_02041.ConvexityMeasure.lipschitzWith_two_diam_compacts`), and construction of the continuous similarity-invariant measure `Papers.arxiv_2306_02041.ConvexityMeasure.cihi` on $\mathbf{C}'(E)$ (`Papers.arxiv_2306_02041.ConvexityMeasure.isConvexityMeasureWithoutProximityNontrivial_cihi`).
3. **Catalogue & Comparison of Six Measures (Sections 4.1–4.3, Table 1)**:
   - Definitions, $[0, 1]$ range bounds, and convex-set characterizations of `cihi`, `prob`, `env`, `maxdist`, `ce`, and `ci`.
   - Exact Gamma/Beta area formulas, monotonicity/anti-monotonicity on $(0, 1]$, and $p \to 0^+$ asymptotics on planar $\ell^p(\mathbb{R}^2)$ unit balls $L_p$ (`Papers.arxiv_2306_02041.ConvexityMeasure.lpBall`).
   - Complete classification of Hausdorff continuity, invariance under similarities, remoteness stability, and measure-zero domain degeneracy across all six measures, together with sharp domain restrictions and compiling counterexamples documented in `## Formalization Notes`.

## Module Overview

| Module | Source Sections | Contents |
|:--- |:--- |:--- |
| [`Papers/arxiv_2306_02041/`](Papers/arxiv_2306_02041/) | All | Top-level module re-exporting all formalization leaves |
| [`Defs.lean`](Papers/arxiv_2306_02041/Defs.lean) | Sec. 2.1, 3.1 | Hyperspace operations, Mazur–Ulam affine isometries, `NontrivialCompacts`, and axiomatic predicates |
| [`Measures.lean`](Papers/arxiv_2306_02041/Measures.lean) | Sec. 3.4, 4.1 | Definitions, $[0, 1]$ bounds, and convex-set identities for `cihi`, `prob`, `env`, `maxdist`, `ce`, `ci` |
| [`HausdorffTheory.lean`](Papers/arxiv_2306_02041/HausdorffTheory.lean) | Sec. 2.2, 3.1–3.4 | Hausdorff neighborhoods, finite density, nonexistence on $\mathbf{C}(\mathbb{R}^n)$, `cihi` properties, proximity/remoteness witnesses |
| [`ContinuityAnalysis.lean`](Papers/arxiv_2306_02041/ContinuityAnalysis.lean) | Sec. 4.3, Table 1 | Continuity of closed balls, convex hulls, `ConvexBody` volume, and `maxdist`; discontinuity of `prob`, `env`, `ci` |
| [`CeContinuity.lean`](Papers/arxiv_2306_02041/CeContinuity.lean) | Sec. 4.3, Table 1 | Continuity of `ce` on positive-hull-volume compacts and in dimension $1$; discontinuity in dimensions $n \ge 2$ |
| [`InvariancesAndStability.lean`](Papers/arxiv_2306_02041/InvariancesAndStability.lean) | Sec. 2.1, 4.1, 4.3, Table 1 | Similarity, homothety, translation, and isometry invariance, plus remoteness stability/instability |
| [`DomainDegeneracy.lean`](Papers/arxiv_2306_02041/DomainDegeneracy.lean) | Sec. 4.1, 4.3, Table 1 | Positive-volume two-cube evaluations and measure-zero segment domain degeneracy contrasts |
| [`LpBalls.lean`](Papers/arxiv_2306_02041/LpBalls.lean) | Sec. 4.2, Table 1 | Planar $\ell^p$ unit balls $L_p$, area via Beta/Gamma functions, and `cihi`, `env`, `maxdist`, `ce` behavior |
| [`LpBallsExtremal.lean`](Papers/arxiv_2306_02041/LpBallsExtremal.lean) | Sec. 4.2, Table 1 | Exact Gamma/Beta value, strict monotonicity, and $p \to 0^+$ limit of `ci` on $L_p$ via Steiner symmetrization |
| [`LpBallsProb.lean`](Papers/arxiv_2306_02041/LpBallsProb.lean) | Sec. 4.2, Table 1 | Segment-containment probability `prob` on $L_p$: $m_{\mathrm{prob}}(L_1) = 1$, $m_{\mathrm{prob}}(L_p) < 1$, and $\lim_{p \to 0^+} m_{\mathrm{prob}}(L_p) = 0$ |
