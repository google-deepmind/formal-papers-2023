# 4-Strand Burau is Unfaithful Modulo 5 (`arXiv:2310.02403v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

### 1. Index Range and Strict Inequality in the Section 4 Displayed Algorithm

- **Source location**: `main.tex`, Section 4 (*The algorithm*), displayed `algorithmic` block, lines 777–791 (`arXiv:2310.02403v1`).
- **Note**: In the displayed pseudocode for placing an element $\sigma\tilde{u}$ into bucket $\mathcal{B}_{(\ell, m)}$ of capacity $k$, the counter $N_m$ is initialized to $0$ before the loops (line 777) and incremented to $N_m := N_m + 1$ at the end of the loop body (line 791). In the `\Else` branch ($M = |\mathcal{B}_{(\ell, m)}| \ge k$, lines 785–786), the pseudocode draws $j \in \{1, \dots, N_m\}$ and replaces the $j$-th element only when $j < k$:
  - On the $(k + 1)$-st arrival to bucket $(\ell, m)$, $N_m = k$ before line 791, so drawing $j \in \{1, \dots, k\}$ and testing strict $j < k$ gives replacement probability $(k - 1)/k$ instead of Vitter's Algorithm R probability $k / (k + 1)$ (described in prose on lines 754–763, which draws $j \in \{1, \dots, k + 1\}$ and replaces when $j \le k$).
  - In particular, for $k = 1$ on the second arrival ($M = 1$, $N_m = 1$), $\{1, \dots, N_m\} = \{1\}$ and $1 < 1$ is always false, so the second arrival is never inserted into $\mathcal{B}_{(\ell, m)}$ (inclusion probability $0$ instead of $1 / 2$).
- **Lean counterexample and repaired formalization** (`Papers/arxiv_2310_02403/ReservoirSampling.lean`):
  - `literalPseudocodeElseStep`, `literalPseudocodeSecondArrival`, `literalPseudocodeSecondArrival_eq_pure`, and `literalPseudocodeSecondArrival_inclusion_one_ne_half` prove that for $k = 1$ and $N = 2$, the literal pseudocode transition yields `PMF.pure {0}` with inclusion probability $0 \ne 1/2$ for the second arrival.
  - `reservoirOneFin_eq_uniformOfFintype`, `reservoirSubset_eq_uniformOfFintype`, `bucketInclusionProb_eq`, and `toReal_trajectoryInclusionProb_eq` formalize Vitter's Algorithm R with $0$-indexed draw $j \in \{0, \dots, N_m\}$ (equivalently $1$-indexed $j \in \{1, \dots, N_m + 1\}$ with $j \le k$), establishing uniform reservoir distribution and the inclusion probability $\frac{k}{\max(r(\beta_i), k)}$ used in Section 6.2.

## Source & Attribution

- **Title**: *4-Strand Burau is Unfaithful Modulo 5*
- **Author(s)**: Joel Gibson, Geordie Williamson, Oded Yacobi
- **Copyright**: Copyright © 2023 Joel Gibson, Geordie Williamson, Oded Yacobi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.02403 (`arXiv:2310.02403v1`); arXiv math.RT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization establishes the theoretical and algorithmic results of Joel Gibson, Geordie Williamson, and Oded Yacobi, *4-strand Burau is unfaithful modulo 5* (`arXiv:2310.02403v1`), under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Main Theorem (Section 1, `main.tex`, lines 533–535)**: The reduced $4$-strand Burau representation modulo $5$, $\pi_4 \otimes \mathbb{F}_5 : B_4 \to \mathrm{GL}_3(\mathbb{F}_5[v, v^{-1}])$, is not injective (`Papers.arxiv_2310_02403.burauModRep_four_five_not_injective`).
- **Recollections & Garside Normal Forms (Section 2, `main.tex`, lines 578–627)**: Reduced Burau matrices $\pi_n(\sigma)$ over $R[v, v^{-1}]$ and $\mathbb{F}_p[v, v^{-1}]$, the half-twist matrix $\pi_n(\Delta_n)$, and Garside normal forms $\sigma = \Delta_n^d \tilde{w}_1 \cdots \tilde{w}_\ell$ with Garside length $\ell_G(\sigma)$, Garside prefixes, and suffix concatenation.
- **Projective Length & 3-Strand Faithfulness (Section 3, `main.tex`, lines 629–720)**: Matrix degree $\deg(A)$, valuation $\mathrm{val}(A)$, projective length $\mathsf{projlen}(A) = \deg(A) - \mathrm{val}(A)$, left and right $\Delta_n^d$-invariance of $\mathsf{projlen}$, the column-degree/valuation trichotomy on $B_3$, the identity $\mathsf{projlen}(\pi_3(\sigma)) = 2\ell_G(\sigma)$ and injectivity of $\pi_3$ over every nontrivial commutative ring $R$, and the $4$-strand counterexample $\sigma = \widetilde{s_1 s_2 s_1 s_3}$ with $\mathsf{projlen}(\pi_4(\sigma)) = 3$.
- **Reservoir Sampling & Trajectory Inclusion Probabilities (Section 4 & Section 6.2, `main.tex`, lines 723–796, 935–944)**: Uniformity of Vitter's reservoir sampling for $k = 1$ and $k \ge 1$ over finite streams, bucket invariants for $\mathcal{B}_{(\ell, m)}$, and the product inclusion probability formula $P(\beta) = \prod_{i=1}^{16} \frac{k}{\max(r(\beta_i), k)}$.
- **Explicit Kernel Elements Modulo 5 (Section 5, `main.tex`, lines 798–888)**: Verification that $\kappa = \Delta^{-27}\sigma$ (Artin length $162$, Garside length $54$), $\kappa_1 = \Delta^{-29}\sigma_1$ (Artin length $174$, Garside length $59$), and $\kappa_2 = \Delta^{-33}\sigma_2$ (Artin length $198$, Garside length $65$) are nontrivial, pairwise distinct braids in $\ker(\pi_4 \otimes \mathbb{F}_5)$ whose integral Burau matrices over $\mathbb{Z}[v, v^{-1}]$ are non-identity.

Empirical runtime plots, exploratory neural-network/Monte Carlo search experiments in Section 6, and external computer-algebra software (`Python`/`Magma` scripts) are outside the scope of formal mathematical statements.

## Module Structure

- `Papers/arxiv_2310_02403/` — Root export module for `Papers.arxiv_2310_02403`.
- `Papers/arxiv_2310_02403/BurauProjlen.lean` — Reduced Burau representation $\pi_n$, $\pi_n(\Delta_n^d)$, $\mathsf{projlen}$, $\Delta_n$-invariance, and kernel $\Delta$-cancellation (Sections 2–3).
- `Papers/arxiv_2310_02403/ThreeStrandFaithful.lean` — Column degree/valuation trichotomy, Proposition 3.4 ($\mathsf{projlen}(\pi_3(\sigma)) = 2\ell_G(\sigma)$ and injectivity of $\pi_3$), and the $4$-strand counterexample $\widetilde{s_1 s_2 s_1 s_3}$ (Section 3).
- `Papers/arxiv_2310_02403/ReservoirSampling.lean` — Uniformity of reservoir sampling ($k = 1$ and $k \ge 1$), bucket invariants, trajectory inclusion probabilities, and the Section 4 pseudocode indexing note (Sections 4 and 6.2).
- `Papers/arxiv_2310_02403/FourStrandWordEval.lean` — Executable sparse Laurent matrix evaluator and $25$-letter chunk evaluation traces over $\mathbb{F}_5$ for $\sigma$, $\sigma_1$, and $\sigma_2$ (Section 5).
- `Papers/arxiv_2310_02403/FourStrandWordEvalModSeven.lean` — $5$-letter chunk evaluation trace over $\mathbb{F}_7$ for $\sigma$ (Section 5).
- `Papers/arxiv_2310_02403/FourStrandWordEvalModSevenOne.lean` — $5$-letter chunk evaluation trace over $\mathbb{F}_7$ for $\sigma_1$, Part I (Section 5).
- `Papers/arxiv_2310_02403/FourStrandWordEvalModSevenOneB.lean` — $5$-letter chunk evaluation trace over $\mathbb{F}_7$ for $\sigma_1$, Part II (Section 5).
- `Papers/arxiv_2310_02403/FourStrandWordEvalModSevenTwo.lean` — $5$-letter chunk evaluation trace over $\mathbb{F}_7$ for $\sigma_2$, Part I (Section 5).
- `Papers/arxiv_2310_02403/FourStrandWordEvalModSevenTwoB.lean` — $5$-letter chunk evaluation trace over $\mathbb{F}_7$ for $\sigma_2$, Part II (Section 5).
- `Papers/arxiv_2310_02403/FourStrandKernelModFive.lean` — Sparse Laurent matrix semantics, Garside normal forms for $\kappa$, $\kappa_1$, $\kappa_2$, integral non-triviality, and Theorem 1 ($\pi_4 \otimes \mathbb{F}_5$ is unfaithful) (Sections 1 and 5).
- `## Formalization Notes` — Formalization notes and counterexample for the Section 4 displayed pseudocode indexing bounds.
