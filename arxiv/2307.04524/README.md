# Some remarks on expansive mappings in metric spaces (`arXiv:2307.04524`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below are to the compiled source `main.tex` (`arXiv:2307.04524`).

### 1. Theorem 2.2 (`main.tex`, lines 294–351, equation `(*)`)

- **Source claim**: Let $(M, d)$ be a complete metric space and $U : M \to M$ a continuous surjective $\varphi$-expansive mapping (with non-decreasing $\varphi : (0, \infty) \to (1, \infty)$ and $\eta > 1$) satisfying
  $$\varphi(d(Ux, Uz)) \ge \bigl[\varphi\bigl(\min\{d(x, z), d(x, Ux), d(z, Uz)\}\bigr)\bigr]^\eta$$
  for all $x, z \in M \setminus \{t \in M : Ut = t\}$ with $Ux \neq Uz$. Then $U$ has a fixed point.
- **Note**: In the Cauchy-sequence step of the proof (`main.tex`, lines 335–338), the argument observes that $d(x_{n(k)+1}, x_{n(k)}) < \varepsilon$ and $d(x_{m(k)+1}, x_{m(k)}) < \varepsilon$ for large $k$, and concludes that
  $$\min\bigl\{d(x_{n(k)+1}, x_{m(k)+1}),\, d(x_{n(k)+1}, U x_{n(k)+1}),\, d(x_{m(k)+1}, U x_{m(k)+1})\bigr\} = d(x_{n(k)+1}, x_{m(k)+1}).$$
  Because $d(x_{n(k)+1}, x_{m(k)+1}) \ge \varepsilon$ while the other two terms are strictly less than $\varepsilon$ and tend to $0$, the minimum is $\min\{d(x_{n(k)+1}, x_{n(k)}), d(x_{m(k)+1}, x_{m(k)})\} \to 0$ rather than $d(x_{n(k)+1}, x_{m(k)+1})$. As a consequence, the theorem does not hold as stated when $\varphi$ only satisfies monotonicity and $\varphi((0, \infty)) \subseteq (1, \infty)$ (or even when $\varphi$ is strictly increasing with $\lim_{t \to 0^+} \varphi(t) = 1$).
- **Counterexample**: Let $M = \{a_k : k \in \mathbb{Z}\} \subset \mathbb{R}$ with the Euclidean metric, where $a_0 = 0$ and $a_{k+1} - a_k = d_k$ with $d_k = \frac{1}{k+2}$ for $k \ge 0$ and $d_k = -k$ for $k < 0$ (so $a_{-m} = -\frac{m(m+1)}{2}$ for $m \ge 1$). Because $a_k \to +\infty$ as $k \to +\infty$ and $a_k \to -\infty$ as $k \to -\infty$, $M$ is a closed discrete (hence complete) nonempty metric space. The left shift $U(a_k) = a_{k-1}$ is continuous, surjective, and fixed-point-free, and for $\eta = 2$ and the continuous strictly increasing function
  $$\varphi(t) = \begin{cases} \exp\bigl(\exp(2 - 1/t)\bigr), & 0 < t \le 1, \\ \exp\bigl(\exp(t)\bigr), & t > 1, \end{cases}$$
  the min-type inequality `(*)` holds for every pair $x, z \in M$ with $Ux \neq Uz$.
  - Formalized in `Papers.arxiv_2307_04524.theorem_2_2_counterexample` and `Papers.arxiv_2307_04524.not_unrepaired_theorem_2_2` (`MainResults.lean`), backed by `exists_min_phi_expansive_fixedPt_free` (`PaperLib/Topology/FixedPoint/MinExpansive.lean`).
- **Amended statements**: Adding either a lower polynomial growth bound $\varphi(t) - 1 \ge c t^r$ on $(0, \delta)$ for some $r, c, \delta > 0$ (which holds in particular whenever $\varphi \in \Theta$ satisfies Jleli–Samet's $(\theta_3)$ condition, recovering Theorem 1.4) or compactness of $(M, d)$ yields a fixed point.
  - Formalized in `Papers.arxiv_2307_04524.theorem_2_2_repaired_growth`, `Papers.arxiv_2307_04524.theorem_2_2_repaired_theta`, and `Papers.arxiv_2307_04524.theorem_2_2_repaired_compact` (`MainResults.lean`).

### 2. Example 2.1 (`main.tex`, line 286)

- **Source claim**: For $Y = \{1 / (r + 1) : r \in \mathbb{N} \cup \{0\}\} \cup \{0\}$ with $U(0) = 0$, $U(1) = 1$, and $U(1 / (r + 1)) = 1 / r$ ($r \ge 1$), the text writes: *"Thus, $U$ satisfies the hypothesis of Theorem 2.1 which implies that it has a unique fixed point in $Y$."*
- **Note**: Theorem 2.1 concludes only that $U$ has a fixed point (not uniqueness, since the contractive/expansive inequality is restricted to $\preccurlyeq$-comparable pairs). Indeed, the constructed mapping $U$ satisfies $U(0) = 0$ and $U(1) = 1$ with $0 \neq 1$, so it has two distinct fixed points in $Y$.
- **Formal verification**: `Papers.arxiv_2307_04524.exists_fixedPt_ex1U` verifies the hypotheses and fixed-point existence from Theorem 2.1, while `Papers.arxiv_2307_04524.ex1U_not_unique_fixedPt` and `Papers.arxiv_2307_04524.not_existsUnique_fixedPt_ex1U` (`Examples.lean`) prove that `ex1Zero` and `ex1One` are two distinct fixed points of `ex1U`.

## Source & Attribution

- **Title**: *Some remarks on expansive mappings in metric spaces*
- **Author(s)**: Ovidiu Popescu, Cristina Maria Pacurar
- **Copyright**: Copyright © 2023 Ovidiu Popescu, Cristina Maria Pacurar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.04524 (`arXiv:2307.04524v1`); DOI: https://doi.org/10.37193/CJM.2024.03.11; Carpathian Journal of Mathematics 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory formalizes Ovidiu Popescu and Cristina Maria Păcurar, *Some remarks on expansive mappings in metric spaces* (`arXiv:2307.04524`, `main.tex`), under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All definitions, theorems, corollaries, and illustrative examples from Sections 1 and 2 of the paper are formalized on Mathlib metric spaces and partial orders together with reusable expansive fixed-point infrastructure in `PaperLib.Topology.FixedPoint`:

- Standard tacit assumptions in metric fixed-point theory (nonemptiness of the ambient metric space `Nonempty M` where points are chosen, and restricting $\varphi$/$\theta$-expansive inequalities to strictly positive distances where $\varphi, \theta : (0, \infty) \to (1, \infty)$ are defined) are stated explicitly.
- Two statement discrepancies in `arXiv:2307.04524` (the min-type claim in Theorem 2.2 and the uniqueness claim in Example 2.1) are documented in `## Formalization Notes` with verified Lean counterexamples and amended statements.

## Module Structure

| Source section | Lean module | Summary |
|:--- |:--- |:--- |
| Umbrella | [`Papers/arxiv_2307_04524/`](Papers/arxiv_2307_04524/) | Re-exports all paper modules under `Papers.arxiv_2307_04524`. |
| Section 1 (`lines 70–160`) | [`Preliminaries.lean`](Papers/arxiv_2307_04524/Preliminaries.lean) | Sessa coincidences, Jungck weak compatibility, Wang (1984), Ran–Reurings (2004), Jleli–Samet class $\Theta$, Górnicki's right-inverse lemma, regular ordered spaces, Yeşilkaya–Aydın Theorems 1.3–1.5, and Popescu's Lemma 1.2. |
| Section 2 (`lines 161–422`) | [`MainResults.lean`](Papers/arxiv_2307_04524/MainResults.lean) | Ordered $(\varphi, \eta)$-expansive mappings, Theorem 2.1, Corollary 2.1, Theorem 2.3, the counterexample to unmodified Theorem 2.2, and repaired min-type fixed-point theorems under $(\theta_3)$/polynomial growth or compactness. |
| Section 2 (`lines 255–290, 428–433`) | [`Examples.lean`](Papers/arxiv_2307_04524/Examples.lean) | Example 2.1 (ultrametric ordered space $Y$, $\varphi(t) = e^{e^{-1/t}}$, failure of $q$-expansiveness, and two distinct fixed points $0, 1$) and Example 2.2 ($[0,1]$ with $U(x)=x/4$, $V(x)=x/12$, $\theta(t)=e^t \notin \Theta$). |
| Reusable metric/expansive theory | `PaperLib.Topology.FixedPoint.{ExpansiveBase,Expansive,MinExpansive}` | Popescu's simultaneous right-limit Cauchy extraction, `IsRegularOrderedSpace`, `IsJleliSametTheta`, expansive fixed-point theorems, min-type repairs, and counterexample. |

## Verification

Verified via scoped `lake build`, `lake exe runLinter --no-build`, `lake exe module-system Papers.arxiv_2307_04524`, and `lake exe axioms --module Papers.arxiv_2307_04524` (only standard axioms `propext`, `Classical.choice`, `Quot.sound`).
