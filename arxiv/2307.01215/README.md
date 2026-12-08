# Functional Donoho–Stark Approximate Support Uncertainty Principle (`arXiv:2307.01215v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of K. Mahesh Krishna, *Functional Donoho-Stark Approximate Support Uncertainty Principle* (`arXiv:2307.01215v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record two statement discrepancies in K. Mahesh Krishna, *Functional Donoho-Stark Approximate Support Uncertainty Principle* (`arXiv:2307.01215v1`, `APPROXIMATE.tex`), together with formalized counterexamples and adjusted formulations.

### 1. Missing $\varepsilon + \delta \le 1$ Hypothesis in Theorems 1.1, 1.3, and Corollary 2.5

- **Compiled location**: `APPROXIMATE.tex:113-117` (Theorem 1.1), `APPROXIMATE.tex:126-131` (Theorem 1.3), and `APPROXIMATE.tex:258-270` (Corollary 2.5).
- **Note**: Theorem 1.1 states that for $f \in L^2(\mathbb{R}^d) \setminus \{0\}$ $\varepsilon$-supported on $E$ and $\widehat{f}$ $\delta$-supported on $F$ ($0 \le \varepsilon, \delta < 1$),
  $$m(E) m(F) \ge (1 - \varepsilon - \delta)^2,$$
  and Theorem 1.3 and Corollary 2.5 similarly write $(1 - \varepsilon - \delta)^2$ on the right-hand side without requiring $\varepsilon + \delta \le 1$ (unlike Theorem 2.4, which uses $\max\{1 - \varepsilon - \delta, 0\}$, and Corollary 2.6, which explicitly assumes $\varepsilon + \delta \le 1$). When $\varepsilon + \delta > 1$, the quantity $(1 - \varepsilon - \delta)^2$ is strictly positive, whereas the support-size product can be arbitrarily small.
- **Counterexamples**:
  - **Continuous case** (`Papers.arxiv_2307_01215.donohoStark_approximateSupport_counterexample` in `Papers/arxiv_2307_01215/ApproximateSupport.lean`): take $d = 1$, $f = \mathbf{1}_{[-1, 1]} \in L^2(\mathbb{R})$, $E = [-1/2, 1/2]$, and $\varepsilon = 1/\sqrt{2}$. Choosing $0 < R \le 1/64$ small enough that $|\widehat{f}(\xi)| \ge 1$ on $F = [-R, R]$ yields $\delta > 3/4$, so $\varepsilon + \delta > 5/4 > 1$ while
    $$m(E) m(F) = 2R \le \frac{1}{32} < \frac{1}{16} < (1 - \varepsilon - \delta)^2.$$
  - **Finite-dimensional / Hilbert case** (`Papers.arxiv_2307_01215.finite_donohoStark_counterexample` in `Papers/arxiv_2307_01215/ApproximateSupport.lean`): take $d = 3$, $a = (1, 0, 0) \in \mathbb{C}^3$, $M = \{0\}$, $N = \{0\}$, and $\varepsilon = \delta = 17/20$. Then $\varepsilon + \delta = 17/10 > 1$, $a$ is $\varepsilon$-supported on $M$, and the unitary discrete Fourier transform $\widehat{a}$ is $\delta$-supported on $N$, yet
    $$o(M) o(N) = 1 < \frac{147}{100} = 3 (1 - \varepsilon - \delta)^2.$$
- **Formalization**: The unconditional versions `donohoStark_approximateSupport_unconditional`, `finite_donohoStark_approximateSupport_unconditional`, and `functional_donohoStark_hilbert` replace $(1 - \varepsilon - \delta)^2$ by $\max(1 - \varepsilon - \delta, 0)^2$ for all $0 \le \varepsilon, \delta < 1$, while `donohoStark_approximateSupport`, `finite_donohoStark_approximateSupport`, and `functional_donohoStark_hilbert_le_one` preserve $(1 - \varepsilon - \delta)^2$ under the explicit hypothesis $\varepsilon + \delta \le 1$.

### 2. Exponent Range $1 < p < \infty$ vs. $0 < p < 1$ in Definition 2.11

- **Compiled location**: `APPROXIMATE.tex:315-324` (Definition 2.11).
- **Note**: Immediately after introducing $\ell^p([n])$ for $0 < p < 1$ with $\|(a_j)_{j=1}^n\|_p := \sum_{j=1}^n |a_j|^p$ (`APPROXIMATE.tex:300-303`) and defining disc-Banach spaces (`APPROXIMATE.tex:305-314`, Definition 2.10), Definition 2.11 defines a $p$-orthonormal basis of a finite-dimensional disc-Banach space via $\left\|\sum_{j=1}^n a_j \tau_j\right\| = \sum_{j=1}^n |a_j|^p$ while writing the parenthetical range $1 < p < \infty$ (a carryover from Definition 2.1, immediately followed by Question 2.12 asking about $0 < p < 1$ at `APPROXIMATE.tex:327`).
- **Counterexample**: For any $p > 1$ and positive dimension $n \ge 1$, no disc-Banach space $\mathcal{X}$ admits a $p$-orthonormal basis satisfying $\left\|\sum_{j=1}^n a_j \tau_j\right\| = \sum_{j=1}^n |a_j|^p$: evaluating at $a = (2, 0, \dots, 0)$ gives $\|2 \tau_1\| = 2^p > 2 = 2 \|\tau_1\|$, violating the disc-norm scaling condition $\|\lambda x\| \le |\lambda| \|x\|$ for $|\lambda| \ge 1$ (Definition 2.10(iii)).
- **Formalization**: `Papers.arxiv_2307_01215.no_discPOrthonormalBasis_of_one_lt_p` in `Papers/arxiv_2307_01215/DiscBanach.lean` formally proves `IsEmpty (DiscPOrthonormalBasis n D p)` whenever $1 < p$ and $0 < n$, while `DiscPOrthonormalBasis` and `discLpDiscPOrthonormalBasis` formalize the intended $0 < p < 1$ regime.

## Source & Attribution

- **Title**: *Functional Donoho-Stark Approximate Support Uncertainty Principle*
- **Author(s)**: K. Mahesh Krishna
- **Copyright**: Copyright © 2023 K. Mahesh Krishna (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.01215 (`arXiv:2307.01215v1`, submitted 2023-07-01); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, propositions, theorems, and corollaries in `APPROXIMATE.tex` are formalized and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Section 1**: `ε`-approximate support on $L^2(\mathbb{R}^d)$ and $\mathbb{C}^d$ (Definition 1.2), together with the continuous and finite Donoho–Stark approximate support uncertainty principles (Theorems 1.1 and 1.3).
- **Section 2**: `p`-orthonormal bases (Definition 2.1), analysis/synthesis linear isometry equivalences $\theta_f$ and $\theta_\tau$ (Proposition 2.2), `ε`-approximate support in $\ell^p([n])$ (Definition 2.3), intermediate operator-norm bounds (Equations (5)–(8)), the Functional Donoho–Stark Approximate Support Uncertainty Principle (Theorem 2.4, Equations (3)–(4)), Hilbert-space and exact-support corollaries (Corollaries 2.5–2.7), derivation of the finite Fourier bound (Theorem 1.3) from Corollary 2.5, and the $0 < p < 1$ disc-Banach framework (Definitions 2.10–2.11).
- **Open questions & statement notes**: Questions 2.8, 2.9, 2.12, and 2.13 in Section 2 are posed as open research problems in the source preprint and are not asserted as theorems. Two minor boundary/exponent discrepancies in `arXiv:2307.01215v1` (the $\varepsilon + \delta \le 1$ hypothesis in Theorems 1.1, 1.3, and Corollary 2.5, and the $0 < p < 1$ parameter range in Definition 2.11) are documented with disproofs and adjusted formulations in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2307_01215/` — Root module re-exporting all formalization leaves.
- `Papers/arxiv_2307_01215/ApproximateSupport.lean` — Section 1 definitions (`IsEpsSupportedL2`, `IsEpsSupportedFin`), unitary DFT Plancherel and entrywise bounds, continuous and finite Donoho–Stark approximate support inequalities (`donohoStark_approximateSupport`, `finite_donohoStark_approximateSupport`), and $\varepsilon + \delta > 1$ counterexamples.
- `Papers/arxiv_2307_01215/POrthonormalBasis.lean` — Section 2 `p`-orthonormal bases (`POrthonormalBasis`), analysis/synthesis isometries (`thetaFₗᵢ`, `thetaTauₗᵢ`), `ε`-approximate support in $\ell^p([n])$ (`IsEpsSupportedLp`), coordinate projections (`coordProj`), and canonical basis instantiation (`canonicalPOrthonormalBasis`).
- `Papers/arxiv_2307_01215/FunctionalUncertainty.lean` — Section 2 coherence functional (`maxPairingAbs`), operator-norm bounds (`operatorV_norm_le`, `le_operatorV_norm`, `operatorW_norm_le`, `le_operatorW_norm`), Theorem 2.4 (`functional_donohoStark_approximateSupport`), Corollaries 2.5–2.7 (`functional_donohoStark_hilbert`, `functional_donohoStark_le_one`, `functional_donohoStark_exactSupport`), derivation of Theorem 1.3 (`finite_donohoStark_from_functional`), and an intended-domain witness on $\ell^3([2])$ (`nonHilbert_p3_nonvacuity_witness`).
- `Papers/arxiv_2307_01215/DiscBanach.lean` — Section 2 $0 < p < 1$ quasi-norm (`discLpNorm`), disc-Banach spaces (`DiscNormSpace`, `DiscBanachSpace`, `discLpDiscBanachSpace`), disc `p`-orthonormal bases (`DiscPOrthonormalBasis`, `discLpDiscPOrthonormalBasis`), and non-existence for $p > 1$ (`no_discPOrthonormalBasis_of_one_lt_p`).
- `## Formalization Notes` — Detailed formalization notes and counterexamples for source-statement discrepancies in `arXiv:2307.01215v1`.
