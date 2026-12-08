# Self-Assessment of Confidence Scoring Rules and Hierarchical Bayesian Model (`arXiv:2309.15822v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Methods of self-assessment of confidence for secondary school maths students, and the benefits or otherwise of using such methods*
- **Author(s)**: Roger Sewell
- **Copyright**: Copyright © 2023 Roger Sewell (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.15822 (`arXiv:2309.15822v1`); arXiv stat.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all mathematical definitions, characterization theorems, examples, and generative-model properties in Sections 1, 2, 3.1–3.4, and 3.6.1 of `arXiv:2309.15822v1` (`ms.tex`):

- **Section 1 (Foster's linear scoring rule)**: Exact characterization of maximizers of $E(s) = p q + (1 - p)(-q)$ on $[0, 1]$ (`q = 1` for $p > 1/2$, `q = 0` for $p < 1/2$, constant $0$ at $p = 1/2$), showing non-truthfulness for all $p \in (0, 1) \setminus \{1/2\}$.
- **Section 2.2 (Question 1)**: Impossibility of continuously differentiable (or arbitrary) symmetric scoring rules $h(p, q) = p f(q) + (1 - p) f(1 - q)$ satisfying both strict local optimality at $q = p$ on $I = (0, 1)$ (Condition (a)) and strict monotonicity of $p \mapsto h(p, p)$ on $J = (0, 1)$ (Condition (b)), together with the $C^1$ necessary symmetry condition $p f'(p) = (1 - p) f'(1 - p)$.
- **Section 2.3 (Question 2)**: Complete necessary-and-sufficient characterization of $C^1$ symmetric scoring rules satisfying Condition (a) on $(0, 1)$ and Condition (b) on $J = (1/2, 1)$ via $f(p) = c + \int_{1/2}^p \frac{m(t)}{t}\,dt$, the diagonal derivative formula $\frac{d}{dp} h(p, p) = f(p) - f(1 - p) = \int_{1-p}^p \frac{m(t)}{t}\,dt > 0$, and verification of the Shannon logarithmic rule $f(q) = \log_2(2q)$ and quadratic rule $f(q) = 2q - q^2$.
- **Section 2.4 (Question 3)**: Complete necessary-and-sufficient characterization of $C^1$ asymmetric scoring pairs $(f, g)$ with $h(p, q) = p f(q) + (1 - p) g(q)$ satisfying Conditions (a) and (b) on $J = (0, 1)$ via $g'(q) = -\frac{q}{1-q} f'(q)$ and $f(p) > g(p)$, the constant-shift condition for $f + C > g$, and verification of the quadratic asymmetric examples.
- **Section 2.5 (Question 4)**: Negative truthful expected score for $p \in (0, 1/5]$ under the combined $\pm 1$ correctness plus Shannon SAC score (versus $0$ limit when answering wrongly and reporting $q \to 0^+$), affine equivalence between the Shannon SAC score and expected log-probability of random self-marking, and strict propriety of the multi-choice logarithmic scoring rule on the probability simplex.
- **Sections 3.1–3.4 & 3.6.1 (Bayesian generative model)**: Resistive ammeter radiated-power sensitivity $dW/dI = 2 I R$ and Jeffreys prior density $\propto |I|$, normalization identities for the Binomial likelihood, Beta ability density, categorical component assignment, symmetric Dirichlet simplex density, geometric component-count prior, student log-odds gain, default hyperparameter validity, and joint log-concavity of the `proBeta` prior density on $(0, \infty)^2$.

Sections 3.5–3.7 report software testing, numerical MCMC outputs on Foster's classroom dataset, and pedagogical discussion rather than formal mathematical theorems and are not formalized as empirical tables.

## Module Map

- [`Papers/arxiv_2309_15822/`](Papers/arxiv_2309_15822/): Root module importing and re-exporting all paper modules.
- [`Papers/arxiv_2309_15822/Defs.lean`](Papers/arxiv_2309_15822/Defs.lean): Intervals $(0, 1)$ and $(1/2, 1)$, expected score definitions, and Conditions (a) and (b).
- [`Papers/arxiv_2309_15822/SymmetricScoring.lean`](Papers/arxiv_2309_15822/SymmetricScoring.lean): Foster's linear scoring rule (Section 1), Question 1 impossibility (Section 2.2), and Question 2 classification and examples (Section 2.3).
- [`Papers/arxiv_2309_15822/AsymmetricScoring.lean`](Papers/arxiv_2309_15822/AsymmetricScoring.lean): Question 3 classification and examples (Section 2.4) and Question 4 properties (Section 2.5).
- [`Papers/arxiv_2309_15822/BayesianModel.lean`](Papers/arxiv_2309_15822/BayesianModel.lean): Ammeter Jeffreys prior (Section 3.1) and hierarchical Bayesian generative model definitions, normalizations, hyperparameter validity, `proBeta` log-concavity, and log-odds gains (Sections 3.2–3.4 and 3.6.1).
- [`Papers/arxiv_2309_15822/Errata.lean`](Papers/arxiv_2309_15822/Errata.lean): Counterexamples and sharp repairs for three statement discrepancies in `arXiv:2309.15822v1` (see [Formalization Notes](#formalization-notes)).
- [`PaperLib/InformationTheory/Entropy/ProperScoring.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/InformationTheory/Entropy/ProperScoring.lean): Reusable library theorems establishing Gibbs' inequality and strict propriety for finite and binary logarithmic scoring rules.

## Formalization Notes

All items below refer to the compiled preprint `ms.tex` (`arXiv:2309.15822v1`) and are accompanied by compiling counterexamples and sharp repairs in [`Papers/arxiv_2309_15822/Errata.lean`](Papers/arxiv_2309_15822/Errata.lean).

### 1. Isolated Zeros of the Weight Function in Questions 2 and 3 (`ms.tex:278-282`, `ms.tex:310-314`)

- **Compiled statement**: In Section 2.3 (Question 2, `ms.tex:278-282`), the summary states that continuously differentiable functions $f : (0, 1) \to \mathbb{R}$ satisfying Conditions (a) and (b) for $J = (1/2, 1)$ are *precisely* the integrals of $p \mapsto m(p) / p$ for functions $m : (0, 1) \to \mathbb{R}$ satisfying $m(x) = m(1 - x) > 0$ for *all* $x \in (0, 1)$ (captured by `IsValidSymWeight` in `Defs.lean`). Analogously, Section 2.4 (Question 3, `ms.tex:310-314`) states that valid pairs $(f, g)$ are *precisely* the integrals of functions with $f'(q) > 0$ for *all* $q \in (0, 1)$ and $g'(q) = -\frac{q}{1-q} f'(q)$.
- **Discrepancy**: Everywhere-strict positivity $m(x) > 0$ (respectively $f'(q) > 0$) is sufficient for Conditions (a) and (b), but not necessary: an isolated zero of $m$ (or $f'$) produces a horizontal inflection point of $q \mapsto h(p, q)$ when $q \neq p$ and a higher-order strict local maximum when $q = p$, preserving strict monotonicity on $(0, p]$ and $[p, 1)$ and thus preserving a unique strict local (and global) maximum at $q = p$.
- **Counterexample (`Errata.lean`)**:
  - Symmetric case (`erratum1SymWeight`, `erratum1SymScore`): $m(x) = (x - 1/2)^2$ and $f(x) = \frac{1}{2} x^2 - x + \frac{1}{4}\log x$ satisfy $f \in C^1((0, 1))$ (`erratum1SymScore_contDiffOn`), Condition (a) on $(0, 1)$, and Condition (b) on $(1/2, 1)$, while $m(1/2) = 0$ and no positive symmetric weight represents $f$ (`not_exists_isValidSymWeight_erratum1SymScore`).
  - Asymmetric case (`erratum1AsymF`, `erratum1AsymG`): $f(x) = \frac{1}{3}(x - 1/2)^3 + 1$ and $g(x) = -\int_{1/2}^x \frac{t(t - 1/2)^2}{1 - t}\,dt$ satisfy $f, g \in C^1((0, 1))$, $g'(q) = -\frac{q}{1-q} f'(q)$, and Conditions (a) and (b) on $(0, 1)$, while $f'(1/2) = 0$ (`not_all_pos_deriv_erratum1AsymF`).
- **Sharp repair**: Replace $m(x) > 0$ everywhere (`IsValidSymWeight`) (respectively $f'(q) > 0$ everywhere) by $m(x) \ge 0$ (respectively $f'(q) \ge 0$) on $(0, 1)$ together with strict positivity on every nonempty open subinterval $(a, b) \subseteq (0, 1)$ (i.e., $\{x \in (0, 1) \mid 0 < m(x)\}$ dense in $(0, 1)$), formalized as `IsSharpSymWeight` and `IsSharpAsymDeriv` and proved exact in `question2_characterization_sharp` and `question3_characterization_sharp`.

### 2. Constant-Shift Sufficient Condition in Question 3 (`ms.tex:301-303`)

- **Compiled statement**: In Section 2.4 (Question 3, `ms.tex:301-303`), after choosing continuous $f' > 0$ and setting $g'(p) = -\frac{p}{1-p} f'(p)$, the text states: *"So long as the $g$ resulting is bounded above we can achieve the last inequality [$f(p) > g(p)$ for all $p \in (0, 1)$] by simply adding a constant to $f$."*
- **Discrepancy**: Because $f' > 0$ implies $f$ is strictly increasing on $(0, 1)$, $f$ can still diverge to $-\infty$ as $p \to 0^+$ even when $g$ is bounded above, in which case no constant shift $f + C$ dominates $g$ on all of $(0, 1)$.
- **Counterexample (`Errata.lean`)**: `erratum2AsymF` ($f(p) = \log p$) and `erratum2AsymG` ($g(p) = \log(1 - p)$) satisfy $f, g \in C^1((0, 1))$, $f'(q) = 1/q > 0$, $g'(q) = -\frac{q}{1-q} f'(q) = -\frac{1}{1-q}$, and $g(p) < 0$ (so $g$ is bounded above by $0$ on $(0, 1)$), yet for every $C \in \mathbb{R}$, $(f(p) + C) - g(p) = \log\frac{p}{1-p} + C \to -\infty$ as $p \to 0^+$ (`not_exists_const_shift_erratum2`).
- **Sharp repair**: A constant $C \in \mathbb{R}$ satisfies $f(p) + C > g(p)$ for all $p \in (0, 1)$ if and only if $g - f$ is bounded above on $(0, 1)$ (in particular, whenever $g$ is bounded above *and* $f$ is bounded below on $(0, 1)$, proved in `question3_shift_iff` and `exists_shift_of_bddAbove_bddBelow`).

### 3. Sign of the Exponent in the Integer-Valued Exponential Prior (`ms.tex:575-576`, `ms.tex:583`)

- **Compiled statement**: In Section 3.2 (`ms.tex:575-576` and `ms.tex:583`), the prior probability mass function on the number of mixture components $K \in \{1, 2, \dots\}$ for $\lambda \in (0, 1)$ is written as
  $$P(K \mid \lambda) = \frac{\lambda^{-(K-1)}}{1 - \lambda}.$$
- **Discrepancy**: For $\lambda \in (0, 1)$ (including $\lambda = 0.5$ used at `ms.tex:604`), $\lambda^{-(K-1)} = (1/\lambda)^{K-1}$ grows exponentially with $K$, so $\sum_{K=1}^\infty \frac{\lambda^{-(K-1)}}{1 - \lambda}$ diverges (`not_summable_literalPriorTerm`, `not_summable_literalPriorTerm_half`).
- **Sharp repair**: The normalized geometric probability mass function on $\{1, 2, \dots\}$ with parameter $\lambda \in (0, 1)$ is $P(K \mid \lambda) = (1 - \lambda)\lambda^{K-1}$, which sums to $1$ (`geometricComponentCountPMF`, `hasSum_geometricComponentCountPMF`).
