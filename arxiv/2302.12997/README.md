# Baramidze–Persson–Tephnadze (`arXiv:2302.12997`) — Lean 4 Formalization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of *Some new restricted maximal operators of Fejér means of Walsh–Fourier series in the space $H_{1/2}$* by Davit Baramidze, Lars-Erik Persson, and George Tephnadze (`arXiv:2302.12997`, submitted `2023-02-18`).

## Source & Attribution

- **Title**: *Some new restricted maximal operators of Fej\'er means of Walsh-Fourier series in the space $H_{1/2}$*
- **Author(s)**: Davit Baramidze, Lars-Erik Persson, George Tephnadze
- **Copyright**: Copyright © 2023 Davit Baramidze, Lars-Erik Persson, George Tephnadze (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.12997 (`arXiv:2302.12997v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, theorems, propositions, and corollaries formalized in [`Papers/arxiv_2302_12997/`](Papers/arxiv_2302_12997/) and its supporting [`PaperLib/Analysis/CantorDyadicGroup/`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/CantorDyadicGroup/FejerKernel.lean) modules are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms or megatheorems:

- **Auxiliary prerequisites (`PaperLib`)**: Weisz's dyadic atomic decomposition (Lemma 1) and atomic criterion (Lemma 2), Gát's $K_{2^n}$ formula (Lemma 3), and Goginava–Tephnadze's localized $L^1$ bound (Lemma 4).
- **Compiled paper results (`Papers/arxiv_2302_12997/`)**: Proposition 1, Corollary 5, and Proposition 2 on Walsh–Fejér kernels; Theorem 1(a) and 1(b), establishing $H_{1/2}(G) \to L_{1/2}(G)$ boundedness under $\sup_{s \in \mathbb{N}} |A_s| < \infty$ and sharpness via an explicit counterexample martingale when $\sup_{s \in \mathbb{N}} |A_s| = \infty$; Corollary 2 for $\{2^k\}$, $\{2^k + 1\}$, and $\{2^k + 2^{\lfloor k/2 \rfloor}\}$; Corollary 3 for $\{\alpha_k^s\}$, Corollary 4 for $\{\beta_k^s\}$, and the uniform variation bounds $V(\alpha_k^s) \le 6$ and $V(\beta_k^s) \le 4$ stated in Remarks 2–4.
- **Literature context remarks**: Remark 1 and the external single-operator $H_{1/2} \to H_{1/2}$ bound cited from Tephnadze 2016 in Remark 4 summarize literature results without proofs in `main.tex` and are noted rather than re-proved beyond the explicit variation bounds $V(\alpha_k^s) \le 6$ and $V(\beta_k^s) \le 4$.

## Formalization Notes

1. **Missing uniformity quantifier in shell finiteness (Corollary 1, `main.tex:295-297`, `main.tex:437-444`, `arXiv:2302.12997`)**:
   The compiled text states that $\sup_{s \in \mathbb{N}} \lvert A_s \rvert < \infty$ (and boundedness of $\widetilde{\sigma}^{\ast,\nabla}$ from $H_{1/2}(G)$ to $L_{1/2}(G)$) holds if and only if $\{n_k : 2^s \le n_k < 2^{s+1}\}$ is finite for each $s \in \mathbb{N}_+$ and $\sup_{k \in \mathbb{N}} V(n_k) < \infty$. Pointwise finiteness for each fixed shell $s$ does not force the shell cardinalities to be uniformly bounded as $s \to \infty$: for `seq` enumerating $\{\beta_k^s = \sum_{j=k}^s 2^j : 1 \le s,\, 0 \le k < s\}$, every term satisfies $1 \le n_m$ and $V(n_m) \le 4$ and each shell is finite, yet $\lvert A_s \rvert = s + 1 \to \infty$ and $\widetilde{\sigma}^{\ast,\nabla}$ is unbounded from $H_{1/2}(G)$ to $L_{1/2}(G)$ (proved in [`Papers.arxiv_2302_12997.not_corollary1_pointwise_finite`](Papers/arxiv_2302_12997/Sharpness.lean)). The sharp repaired characterization [`Papers.arxiv_2302_12997.bounded_restrictedFejerMaximal_iff`](Papers/arxiv_2302_12997/Sharpness.lean) (and [`bddAbove_card_shellEndpointSet_iff`](Papers/arxiv_2302_12997/BinaryBlocks.lean)) replaces pointwise finiteness with the uniform shell cardinality bound $\exists C_1 \in \mathbb{N},\, \forall s \in \mathbb{N},\, \lvert \{n_k \in [2^s, 2^{s+1})\} \rvert \le C_1$.

2. **Boundary case $l_i = 0$ in Lemma 5 (`main.tex:598-608`) and Corollary 5 (`main.tex:715-730`, `arXiv:2302.12997`)**:
   Both statements assert $n \lvert K_n(x) \rvert \ge 2^{2l_i - 4}$ (resp. $2^{2l_i - 5}$) for all $x \in E_{l_i}$ with $E_0 := I_2(e_0 + e_1)$ when $l_i = 0$. When $l_i = 0$ and $t_i \ge 1$ ($n = 3 = 2^0 + 2^1$, block $(0, 1)$), $3 \lvert K_3(e_0 + e_1) \rvert = 0 < 2^{-4}, 2^{-5}$ on $e_0 + e_1 \in E_0$, proved in [`Papers.arxiv_2302_12997.not_lower_bound_fejerKernel_lowerTestSet_three`](Papers/arxiv_2302_12997/KernelEstimates.lean). The repaired statements [`lower_bound_fejerKernel_lowerTestSet`](Papers/arxiv_2302_12997/KernelEstimates.lean) and [`lower_bound_fejerKernel_endpoints`](Papers/arxiv_2302_12997/KernelEstimates.lean) add the sharp hypothesis $1 \le l_i \lor t_i = 0$; downstream applications in Proposition 1 ($t_i + 2 = l_{i+1} \ge 2$) and Theorem 1(b) ($l \ge 3$) avoid $l = 0$ and hold unconditionally.

3. **Dyadic shell upper inequality (`main.tex:241`, `416`, `1139`, `1181`, `arXiv:2302.12997`)**:
   Four display lines write the $s$-th shell with a closed right endpoint $2^s \le n_{s_j} \le 2^{s+1}$, whereas `main.tex:220`, `259`, `440`, `857`, `909`, and `942` use the half-open shell $2^s \le n_{s_j} < 2^{s+1}$ (since at $n_{s_j} = 2^{s+1}$ the highest nonzero bit is $s + 1 \notin \{0, \dots, s\}$). Formalized consistently with the half-open shell $2^s \le m < 2^{s+1}$ (`shellValues`).

4. **Minor index slips in remarks and proof calculations (`arXiv:2302.12997`)**:
   - In Remark 2 (`main.tex:487-492`), for $s \ge 2$ the term $\alpha_{s-1}^s = 2^{s+1} - 1$ forms a single block $[0, s]$, so the upper endpoints are $\{0, \dots, s\} \setminus \{s - 1\}$ and $\lvert A_s \rvert = s$ (still giving $\sup_s \lvert A_s \rvert = \infty$, [`card_shellEndpointSet_alphaSeq`](Papers/arxiv_2302_12997/BinaryBlocks.lean)).
   - In Remark 3 (`main.tex:509-510`), the lower- and upper-endpoint sets $\{0, \dots, s-1\}$ and $\{s\}$ are swapped (`card_shellEndpointSet_betaSeq`).
   - In the proofs of Proposition 1 (`main.tex:674`, `681`, `703`, `709`), Theorem 1(b) (`main.tex:1164-1167`), and `main.tex:1058`, minor $l_i$/$t_i$ index swaps and numerical power constants are tracked accurately in [`KernelEstimates.lean`](Papers/arxiv_2302_12997/KernelEstimates.lean) and [`Sharpness.lean`](Papers/arxiv_2302_12997/Sharpness.lean). Also note the title typo *"Some now restricted..."* in `main.tex:36` vs. *"Some new restricted..."* in the paper metadata.

5. **Statement typo in $E_{t_i}$ in Proposition 1 (`main.tex:620`) and Corollary 5 (`main.tex:720`, `arXiv:2302.12997`)**:
   The statements of Proposition 1 and Corollary 5 write $E_{t_i} := I_{t_i+1}(e_{t_i+1} + e_{t_i+2})$, whereas the proof of Proposition 1 (`main.tex:624`) and the proof of Theorem 1(b) (`main.tex:1199`, where $\mu(E_{t_i}) \ge 2^{-(t_i+3)}$) use $I_{t_i+3}(e_{t_i+1} + e_{t_i+2})$. The formalization defines `upperTestSet` as $I_{t_i+3}(e_{t_i+1} + e_{t_i+2})$ in [`KernelEstimates.lean`](Papers/arxiv_2302_12997/KernelEstimates.lean).

## Module Map

- [`Papers/arxiv_2302_12997/`](Papers/arxiv_2302_12997/) — Root entry point re-exporting all paper modules.
- [`Papers/arxiv_2302_12997/BinaryBlocks.lean`](Papers/arxiv_2302_12997/BinaryBlocks.lean) — Binary digit characters $[n]$, $|n|$, $d(n)$, dyadic variation $V(n)$, shell endpoint sets $A_s$, the bound $|E_s| \le 2^{|A_s|(|A_s|+1)/2} - 1$, characterization of $\sup_{s \in \mathbb{N}} |A_s| < \infty$, and evaluations on `seqTwoPow`, `seqTwoPowAddOne`, `seqTwoPowAddHalf`, `alphaSeq`, and `betaSeq`.
- [`Papers/arxiv_2302_12997/KernelEstimates.lean`](Papers/arxiv_2302_12997/KernelEstimates.lean) — Canonical basis vectors `basisElem`, shell decomposition of $G \setminus I_M$ (Equation (3)), test sets $E_{l_i}$ and $E_{t_i}$, Tephnadze's kernel lower bound (Lemma 5) with $(0, t_i)$ counterexample for $n = 3$, Proposition 1, Corollary 5, and Proposition 2 with its localized $I_M$-integral estimate (Equation (30)).
- [`Papers/arxiv_2302_12997/AtomKernels.lean`](Papers/arxiv_2302_12997/AtomKernels.lean) — Restricted maximal operator `restrictedFejerMaximal`, $\sigma$-sublinearity on $H_{1/2}(G)$ atomic series, $L^\infty$ bound on atoms, and off-support $L^{1/2}$ estimates for `atomKernelI` and `atomKernelII`.
- [`Papers/arxiv_2302_12997/Boundedness.lean`](Papers/arxiv_2302_12997/Boundedness.lean) — Off-support $1/2$-atom estimate (Equation (29)), Theorem 1(a), Corollary 2, and joint non-vacuity witness `nonvacuity_theorem1a`.
- [`Papers/arxiv_2302_12997/Sharpness.lean`](Papers/arxiv_2302_12997/Sharpness.lean) — Test martingale construction, Theorem 1(b), repaired characterization for Corollary 1 plus counterexample `not_corollary1_pointwise_finite`, Corollaries 3–4, and the variation bounds in Remark 4.

### Supporting `PaperLib` Modules

- [`PaperLib/Analysis/CantorDyadicGroup/FejerKernel.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/CantorDyadicGroup/FejerKernel.lean) — Rademacher functions, Paley–Walsh Dirichlet kernels, Walsh–Fejér kernels, Fine's theorem, and Yano's uniform $L^1$ bound.
- [`PaperLib/Analysis/CantorDyadicGroup/FejerMean.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/CantorDyadicGroup/FejerMean.lean) — Binary-splitting decomposition for `fejerKernel`, Gát's $K_{2^n}$ formula (Lemma 3), Rademacher expansion for $K_{2^n - 1}$, Goginava–Tephnadze's localized $L^1$ bound (Lemma 4), and Walsh–Fejér means.
- [`PaperLib/Analysis/CantorDyadicGroup/DyadicHardy.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/CantorDyadicGroup/DyadicHardy.lean) — Dyadic martingales, maximal operator $F^*$, Hardy quasi-norm $H_p(G)$ ($0 < p \le 1$), dyadic $p$-atoms, and $\ell^p$-summable atomic series.
- [`PaperLib/Analysis/CantorDyadicGroup/DyadicAtomicDecomp.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/CantorDyadicGroup/DyadicAtomicDecomp.lean) — Weisz's dyadic atomic decomposition (Lemma 1) and Weisz's atomic criterion (Lemma 2).
