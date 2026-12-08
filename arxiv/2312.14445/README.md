# Formalization of *Superhedging Supermartingales* (`arXiv:2312.14445`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of C. Bender, S. E. Ferrando, K. Gajewski, and A. L. Gonzalez, *Superhedging Supermartingales* (`arXiv:2312.14445`, single staged version).

## Scope

- **Scope**: Formalizes all compiled definitions, lemmas, propositions, theorems, corollaries, examples, and remarks in `main.tex` (Sections 2–7 and Appendices A–C). Two local finiteness omissions in Proposition B.1(d) and Corollary 3.6(b) are documented in `## Formalization Notes` with formal counterexamples and sharp amended theorems; all downstream results are unaffected and proved in full.

## Module Map

### Paper Modules (`Papers/arxiv_2312_14445/`)

- `Papers/arxiv_2312_14445/`: top-level umbrella re-exporting all seven paper modules.
- `Papers/arxiv_2312_14445/Conditions.lean`: structural trajectory-space hypotheses `(H.1)`–`(H.5)` and good/bad node predicates (`ConditionH1`–`ConditionH5`, `IsGoodNode`, `IsBadNode`).
- `Papers/arxiv_2312_14445/Foundations.lean`: Sections 2–4 and Appendices A–B (elementary spaces, basic properties of `Ī_j` and `σ̄_j`, continuity from below `(L)`-a.e., supermartingale examples, stopping-time portfolios, tower inequality, martingale criteria, supermartingale decomposition Theorem 4.1, Finite Maturity Lemma 4.3, Aggregation Lemma 4.4, partition portfolios, and sharpness counterexamples `prop_required_properties_d_counterexample` and `cor_martingale_b_counterexample`).
- `Papers/arxiv_2312_14445/Convergence.lean`: Section 5 — nonnegativity of the decomposition portfolio (`lemma_positive_martingale`) and Doob's pointwise supermartingale convergence theorem (`theorem_doob_convergence`).
- `Papers/arxiv_2312_14445/Duality.lean`: Section 6 — supermartingale modification lemma (`lemma_sigma_is_correct`), finite-maturity superhedging characterization and infimum formula (`theorem_sigma_is_correct_forward`, `theorem_sigma_is_correct_converse`, `theorem_sigma_is_correct_inf`), and equivalence of `Ī_j = σ̄_j` with nodewise continuity from below (`theorem_K`).
- `Papers/arxiv_2312_14445/ContinuityCriteria.lean`: Section 7 and Appendix C — good-node characterization of `(L_{(S, j)})` under `(H.4)`–`(H.5)` (`theorem_proofOfL`, `cor_L_ae_of_H4_H5`), trajectorial-completeness criteria under `(H.2)` and `(H.3)` (`theorem_L`, `cor_L`), and invariance of node classifications under trajectorial completion.
- `Papers/arxiv_2312_14445/Examples.lean`: Section 7 Example 2 (`ex2Space` with `(L)`-a.e., no martingale measure, martingale without zero-error decomposition, and strict gap `σ̄ f = 0 < 1/2 = Ī f`), Remark 7.3 (three-point down-branch variant with unique Dirac martingale measure), and Remark 7.4 (incomplete trajectory space satisfying `(H.4)`–`(H.5)` and `(L)`-a.e.).
- `Papers/arxiv_2312_14445/Counterexamples.lean`: Section 7 second example (`ex3Space` satisfying `(L)` while `(L)`-a.e. and supermartingale decomposition fail) and an intended-domain witness (`h3WitnessSpace`) containing a genuine type II arbitrage node and satisfying `(H.3)`, `(L)`-a.e., and `(H.1)`.

### Supporting Library Modules (`PaperLib/Probability/Superhedging/`)

- `PaperLib/Probability/Superhedging/Basic.lean`: trajectory spaces, conditional spaces, node classifications, portfolios, stopping times, arbitrage sets, and trajectorial completion.
- `PaperLib/Probability/Superhedging/Operators.lean`: conditional superhedging operators `Ī_j`, `σ̄_j`, `σ̲_j`, null sets, continuity from below `(L_{(S, j)})` and `(L)`-a.e., and conditional integrability.
- `PaperLib/Probability/Superhedging/Supermartingale.lean`: trajectorial supermartingales, submartingales, martingales, tower inequality, martingale transforms, stopped processes, and linearity of `σ̄_j`.
- `PaperLib/Probability/Superhedging/Decomposition.lean`: Finite Maturity Lemma, Aggregation Lemma, and constructive supermartingale decomposition.
- `PaperLib/Probability/Superhedging/Upcrossing.lean`: trajectorial maximal and upcrossing inequalities and almost-everywhere convergence of nonnegative and bounded-below portfolios.

## Formalization Notes

Source checked: `main.tex` (`arXiv:2312.14445`, single staged version).

Both discrepancies below are local, repairable omissions of finiteness hypotheses under the paper's explicit extended-real conventions (`main.tex:311`: $0 \cdot \infty = 0$, $\infty + (-\infty) = \infty$, $u - v = u + (-v)$). Each entry is witnessed by a formal counterexample and accompanied by a sharp amended theorem proved under standard Lean axioms.

### 1. Proposition B.1(d) (`main.tex:1569-1570`)

- **Compiled statement**: For $f \in Q$ ($[-\infty, \infty]$-valued) and $g \in P$ ($[0, \infty]$-valued) constant on $\mathcal{S}_{(S, j)}$, $\overline{\sigma}_j(g f)(S) \le g \overline{\sigma}_j f(S)$.
- **Note**: Because $P$ allows the value $+\infty$, taking $g \equiv +\infty$ on a space where $\overline{\sigma}_j f(S) = 0$ while $f$ takes positive values on a non-null set violates the inequality under the paper's convention $0 \cdot \infty = 0$: specifically, on the two-trajectory binary model $\mathcal{S} = \{(0, 1, 1, \dots), (0, -1, -1, \dots)\}$ (which satisfies Assumption `(L)`-a.e.), taking $f(S) = S_1$ and $g \equiv +\infty$ yields $\overline{\sigma}_0 f = 0$, hence $g \overline{\sigma}_0 f = \infty \cdot 0 = 0$, whereas $(g f)(0, 1, 1, \dots) = +\infty$ forces $\overline{\sigma}_0(g f) = +\infty > 0$. The paper's proof (`main.tex:1579-1589`) divides by $g(S)$, implicitly assuming $g(S) < \infty$.
- **Counterexample**: `Papers.arxiv_2312_14445.prop_required_properties_d_counterexample` (`Papers/arxiv_2312_14445/Foundations.lean`).
- **Formalization**: Assuming additionally $g(S) \neq +\infty$ (so $g(S) \in [0, \infty)$), the bound $\overline{\sigma}_j(g f)(S) \le g(S) \overline{\sigma}_j f(S)$ holds, with equality whenever $0 < g(S) < \infty$. Proved in `Papers.arxiv_2312_14445.prop_required_properties_d`.

### 2. Corollary 3.6(b) (`main.tex:636-642`)

- **Compiled statement**: Assuming `(L)`-a.e., if $f \in Q$ is integrable ($\underline{\sigma}_0 f = \overline{\sigma}_0 f$, Definition 2.14 at `main.tex:458-466`) and $\overline{I} = \overline{\sigma}$ on nonnegative functions with finite maturity, then $(\overline{\sigma}_j f)_{j \ge 0}$ is a martingale.
- **Note**: Definition 2.14 defines integrability solely by $\underline{\sigma}_0 f = \overline{\sigma}_0 f$, allowing the common value $\pm\infty$. However, the proof (`main.tex:659-661`) invokes Corollary B.5, whose hypothesis $\overline{\sigma}_0 f - \underline{\sigma}_0 f = 0$ requires finiteness since $\infty - \infty = \infty \neq 0$ (`main.tex:311`). On a five-trajectory arbitrage-free tree satisfying Assumption `(L)`-a.e. and $\overline{I}_0 = \overline{\sigma}_0$ on all nonnegative functions, the payoff equal to $+\infty$ on $(0, 1, 2, 2, \dots)$, $1$ on $(0, -1, -1, -1, \dots)$, and $0$ elsewhere satisfies $\underline{\sigma}_0 f = \overline{\sigma}_0 f = +\infty$ (hence is integrable under Definition 2.14), yet $(\overline{\sigma}_j f)_{j \ge 0}$ is not a martingale because at $j = 1$ on the non-null trajectory $(0, -1, -1, -1, \dots)$, $\underline{\sigma}_1(\overline{\sigma}_2 f) \le 0 < 1 \le \overline{\sigma}_1 f$.
- **Counterexample**: `Papers.arxiv_2312_14445.cor_martingale_b_counterexample` (`Papers/arxiv_2312_14445/Foundations.lean`).
- **Formalization**: Assuming $\overline{\sigma}_0 f - \underline{\sigma}_0 f = 0$ (equivalently $\underline{\sigma}_0 f = \overline{\sigma}_0 f \in \mathbb{R}$, matching Corollary B.5), $(\overline{\sigma}_j f)_{j \ge 0}$ is a martingale. Proved in `Papers.arxiv_2312_14445.cor_martingale_b`.

## Source & Attribution

- **Title**: *Superhedging Supermartingales*
- **Author(s)**: C. Bender, S. E. Ferrando, K. Gajewski, A. L. Gonzalez
- **Copyright**: Copyright © 2023 C. Bender, S. E. Ferrando, K. Gajewski, A. L. Gonzalez (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.14445 (`arXiv:2312.14445v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
