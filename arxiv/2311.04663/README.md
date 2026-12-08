# Most Iterations of Projections Converge

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical discrepancies identified when formalizing Daylen K. Thimm, *Most Iterations of Projections Converge* (`arXiv:2311.04663`, `arXiv:2311.04663v1`, compiled source `MostIterationsOfProjectionsConverge.tex`).

### 1. Section 3.2 (Condition (F3), affecting Lemma 3.8, Theorem 3.11, and Corollary 3.12): Divergent Weight-Family Hypothesis

- **Source location**: `MostIterationsOfProjectionsConverge.tex`, Section 3.2, condition `(F3)` on the parametrized weight family $f = (f^L_r \colon \mathbb{N} \to (0, \infty))_{N \le L \in \mathbb{N},\, r \in \mathcal{P}_L}$:
  > $\forall r \in \mathcal{P}_N \colon \forall k \in \mathbb{N} \colon \sum_{i \in \mathbb{N}} f^L_r(k + iN) = \infty$.
- **Note**: Under condition `(F1)` ($\lim_{t \to \infty} f^L_r(t) = \infty$), the literal sum $\sum_{i \in \mathbb{N}} f^L_r(k + iN) = \infty$ holds automatically (and carries a superscript slip $f^L_r$ for $f^N_r$). Without a divergence condition on the weighted reciprocal series along arithmetic progressions of step $N$, Lemma 3.8 (nowhere-denseness of $\mathcal{A}_{N,M}$), Theorem 3.11 (co-meagreness of $\mathcal{N}_f$), and Corollary 3.12 (existence of a dense $G_\delta$ subset of $\mathcal{N}_f$) do not hold for fast-growing weights such as $f^L_r(t) = t$. The proof of Lemma 3.8 specifically relies on the divergence of the weighted reciprocal sum $\sum_{i=0}^\infty \frac{1}{(k + iN + 1)\, f^N_r(k + iN)} = \infty$ for the densely packed tail blocks.
- **Lean 4 formalization (`Papers/arxiv_2311_04663/Defs.lean`, `Papers/arxiv_2311_04663/Extensions.lean`)**:
  - `Papers.arxiv_2311_04663.IsDivergentWeightFamily` replaces the literal `(F3)` condition with the intended reciprocal-series divergence hypothesis `¬ Summable (fun i : ℕ ↦ 1 / (((k + i * N : ℝ) + 1) * f N r (k + i * N)))` for all $r \in \mathcal{P}_N$ and $k \in \mathbb{N}$ (which is non-vacuous, e.g., witnessed by $f^L_r(t) = \log(t + 2)$).
  - Under `IsDivergentWeightFamily`, Lemma 3.8 (`Papers.arxiv_2311_04663.isNowhereDense_weightedSmallSumSet`), Theorem 3.11 (`Papers.arxiv_2311_04663.isMeagre_compl_weightedQuasiNormalSet`), and Corollary 3.12 (`Papers.arxiv_2311_04663.exists_isGδ_dense_weightedQuasiNormalSet`) are proved in `Papers/arxiv_2311_04663/Extensions.lean`.

### 2. Section 4 (Theorem 4.1): $\sigma$-Porosity of $\mathcal{F}$ vs. Co-$\sigma$-Porosity of $\mathcal{F}^c$

- **Source location**: `MostIterationsOfProjectionsConverge.tex`, Section 4, Theorem 4.1:
  > The set $\mathcal{F} \coloneqq \{x \in K \colon \exists n \in I \colon \exists M \in \mathbb{N} \colon |\{k \in \mathbb{N} \colon x_k = n\}| < M\}$ of all sequences in $K$ in which some index $n \in I$ appears only finitely often is co-$\sigma$-porous.
- **Note**: Under the paper's standing setting ($N \ge 2$), the set $\mathcal{F}$ of sequences in which at least one symbol occurs finitely often is **$\sigma$-lower porous** (hence meagre), while its **complement** $\mathcal{F}^c$—the set of sequences in which every symbol occurs infinitely often, as described in the preceding paragraph—is **co-$\sigma$-lower porous**. Both the preceding prose ("the sequences with infinite index occurrence form a co-$\sigma$-porous subset") and the proof ("$\mathcal{F}_{n,M}$ is porous... as $\mathcal{F}$ may be written as a countable union of porous sets") establish $\sigma$-porosity of $\mathcal{F}$ and co-$\sigma$-porosity of $\mathcal{F}^c$; the phrase "is co-$\sigma$-porous" in the statement of Theorem 4.1 swaps $\mathcal{F}$ and $\mathcal{F}^c$. Since `SeqSpace N` ($N \ge 2$) is a complete metric space, $\mathcal{F}$ and $\mathcal{F}^c$ cannot both be meagre by the Baire category theorem, so $\mathcal{F}$ is not co-$\sigma$-lower porous.
- **Lean 4 counterexample and amended statement (`Papers/arxiv_2311_04663/Extensions.lean`)**:
  - **Disproof of literal wording**: `Papers.arxiv_2311_04663.not_isCoSigmaLowerPorous_finiteOccSet` proves `¬ Metric.IsCoSigmaLowerPorous (finiteOccSet N)` for every $N \ge 2$ on `SeqSpace N`.
  - **Sharp amended statements**: `Papers.arxiv_2311_04663.isSigmaLowerPorous_finiteOccSet` proves `Metric.IsSigmaLowerPorous (finiteOccSet N)` ($\mathcal{F}$ is $\sigma$-lower porous), and `Papers.arxiv_2311_04663.isCoSigmaLowerPorous_compl_finiteOccSet` proves `Metric.IsCoSigmaLowerPorous (finiteOccSet N)ᶜ` ($\mathcal{F}^c$ is co-$\sigma$-lower porous).

## Source & Attribution

- **Title**: *Most Iterations of Projections Converge*
- **Author(s)**: Daylen K. Thimm
- **Copyright**: Copyright © 2023 Daylen K. Thimm (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.04663 (`arXiv:2311.04663`, `arXiv:2311.04663v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, lemmas, propositions, theorems, and corollaries in Sections 1–4 of `MostIterationsOfProjectionsConverge.tex` (`arXiv:2311.04663v1`), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Sequence space carrier**: Infinite sequences $K = \{0, \dots, N-1\}^{\mathbb{N}}$ are modeled canonically as `ℕ → Fin N` equipped with the complete ultrametric `PiNat.metricSpace` (`Mathlib.Topology.MetricSpace.PiNat`). Topological and porosity statements assume $N \ge 2$ (for $N = 0$ the space is empty, and for $N = 1$ it is a singleton with an isolated point).
- **Lower porosity & Dymond's equivalence**: Lower porosity, $\sigma$-lower porosity, gauge-modulated $\phi$-lower porosity, $\sigma$-$\phi$-lower porosity, Dymond's concave-gauge exterior-hole equivalence, and Baire category consequences are developed generally on pseudometric/metric spaces in `PaperLib/Topology/MetricSpace/LowerPorosity.lean`.
- **Section 3.2 weight-family adjustment**: Condition `(F3)` for weight families is formalized as divergence of the weighted reciprocal series along arithmetic progressions of step $N$ (`IsDivergentWeightFamily`); see `## Formalization Notes`.
- **Section 4 discrepancy**: In Section 4 (Theorem 4.1), the theorem prose writes that the finite-occurrence set $\mathcal{F}$ is co-$\sigma$-porous, whereas the surrounding text and proof establish that $\mathcal{F}$ is $\sigma$-lower porous and its complement $\mathcal{F}^c$ (sequences where every symbol occurs infinitely often) is co-$\sigma$-lower porous. Both the amended theorems and a formal disproof of the literal wording for $N \ge 2$ are included; see `## Formalization Notes`.

## Module Map

- [Papers/arxiv_2311_04663/](Papers/arxiv_2311_04663/): Public umbrella re-exporting all modules of the formalization.
- [Papers/arxiv_2311_04663/Defs.lean](Papers/arxiv_2311_04663/Defs.lean): Ultrametric sequence space `SeqSpace N`, quasi-periodic and quasi-normal sequences, greedy $L$-partitions, decomposition sets $\mathcal{A}_{L,M}$ and $\mathcal{B}_{L,k}$, gap-bounded sets $\mathcal{N}_{L,c}$ and $\mathcal{N}_0$, weight families $f^L_r$, and finite-occurrence sets $\mathcal{F}_{n,M}$ and $\mathcal{F}$.
- [Papers/arxiv_2311_04663/GaugeFunction.lean](Papers/arxiv_2311_04663/GaugeFunction.lean): Inverse gauge $\psi(t) = t^{1/t}$ and implicit gauge $\phi : (0, 1) \to (0, 1)$, first and second derivative bounds, convexity of $\psi$ on $(0, 1/3)$, concavity and strict monotonicity of $\phi$ on $(0, 1/27)$, and the dyadic floor estimate $\psi(\varepsilon) \le 2^{-\lfloor -\log_2(\varepsilon)/\varepsilon \rfloor}$.
- [Papers/arxiv_2311_04663/GreedyPartition.lean](Papers/arxiv_2311_04663/GreedyPartition.lean): Index-wise minimality and reciprocal-sum optimality of the greedy $L$-partition (unweighted and for weight families), simplified characterizations of quasi-normality, complement decompositions of $\mathcal{N}$ and $\mathcal{N}_f$, prefix-preserving buffer-and-cycle sequences, and lower porosity of $\mathcal{B}_{N,k}$.
- [Papers/arxiv_2311_04663/MainTheorem.lean](Papers/arxiv_2311_04663/MainTheorem.lean): $\phi$-lower porosity of $\mathcal{A}_{N,M}$, co-$\sigma$-$\phi$-lower porosity of $\mathcal{N}$, residuality, and extraction of a dense $G_\delta$ subset of quasi-normal sequences.
- [Papers/arxiv_2311_04663/Extensions.lean](Papers/arxiv_2311_04663/Extensions.lean): Sufficiency of linear gap bounds for quasi-normality, nowhere-denseness of $\mathcal{N}_{L,c}$ and meagreness of $\mathcal{N}_0$, nowhere-denseness of $\mathcal{A}_{N,M,f}$ and $\mathcal{B}_{N,k}$, residuality and dense $G_\delta$ extraction for $\mathcal{N}_f$, and $\sigma$-lower porosity of $\mathcal{F}$ (with co-$\sigma$-lower porosity of $\mathcal{F}^c$).
- [PaperLib/Topology/MetricSpace/LowerPorosity.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Topology/MetricSpace/LowerPorosity.lean): Reusable library development of lower porosity, $\phi$-lower porosity, Dymond's concave-gauge equivalence, and Baire category consequences.
