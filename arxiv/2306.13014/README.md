# The Binomial Random Graph is a Bad Inducer (`arXiv:2306.13014`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of *The Binomial Random Graph is a Bad Inducer* by Vishesh Jain,
Marcus Michelen, and Fan Wei (`arXiv:2306.13014`). Every definition, fact, lemma, proposition,
corollary, worked example, and main theorem in `main.tex` is proved
with zero `sorry`s under standard Lean axioms (no external megatheorems or conjecture hypotheses).

## Source & Attribution

- **Title**: *The Binomial Random Graph is a Bad Inducer*
- **Author(s)**: Vishesh Jain, Marcus Michelen, Fan Wei
- **Copyright**: Copyright © 2026 Vishesh Jain, Marcus Michelen, Fan Wei (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.13014 (`arXiv:2306.13014v2`); DOI: https://doi.org/10.1002/rsa.70067; Random Structures & Algorithms
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live in `namespace Papers.arxiv_2306_13014` and are re-exported by
`Papers/arxiv_2306_13014/`:

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2306_13014/Defs.lean` | Finite-graph densities ($N(F, G)$, $\rho(F, G)$, $I(F, p)$, $\mathrm{rand}(F, p)$), unit-interval graphon/kernel perturbations (`addKernel`, `IsKernelBoundedBy`), and `UnlabeledSubgraph`. |
| `Papers/arxiv_2306_13014/GraphonBridge.lean` | Finite-graph to graphon variational characterization $I(F, p) = \sup_W \{ \rho_F(W) : \rho(W) = p \}$ via `GraphonSpaceI` compactness and `infiniteSampleLaw_ae_tendsto_cutDist` sampling. |
| `Papers/arxiv_2306_13014/UnlabeledSubgraph.lean` | Non-empty isolated-free subgraphs, canonical cliques `cliqueSubgraph` / `topClique`, and degree-1 vanishing for `0`-regular kernels (`SymmKernel.IsRegularOf 0`). |
| `Papers/arxiv_2306_13014/KernelExpansion.lean` | Split counts $n_j(H, F)$, expansion polynomials $P_{H, F}$, and the full kernel expansion. |
| `Papers/arxiv_2306_13014/LowEdgeSubgraphs.lean` | Low-edge subgraph classification ($e \in \{1, 2, 4\}$), `cherrySubgraph` ($P_2$), `cycleFourSubgraph` ($C_4$), and the cubic balanced expansion. |
| `Papers/arxiv_2306_13014/LinearPerturbation.lean` | Sharpness for $|V(F)| \le 2$, universal $3 \times 3$ `0`-regular step kernel, and worked example $P_4 \sqcup K_1$ at $p = 3/10$. |
| `Papers/arxiv_2306_13014/CycleFiveLimitation.lean` | Self-complementary odd-edge vanishing, $t(P_2, \Delta)$ and $t(C_4, \Delta)$ positivity, exact $C_5$ split counts, and the linear-perturbation barrier for $C_5$ at $p = 1/2$. |
| `Papers/arxiv_2306_13014/KeyKernelAlgebra.lean` | Finite step kernels (`SymmKernel.ofMatrix`/`SymmKernel.comap`), rank/quadratic-form linear algebra, and the $z = 3$ constant kernel (`threeCliqueKernel` via `SymmKernel.rankOne`). |
| `Papers/arxiv_2306_13014/EvenCliqueKernel.lean` | The even-$z$ Jagger–Šťovíček–Thomason $\mathbb{F}_2^2$ symplectic quadratic-form kernel (`evenCliqueKernel`). |
| `Papers/arxiv_2306_13014/OddKernelExpansion.lean` | Odd-$z$ $\mathbb{F}_p^k$ quadratic Gauss-sum kernel (`oddQuadKernel`), and `\label{cor:hom-rank-expansion}`. |
| `Papers/arxiv_2306_13014/KeyKernel.lean` | Signed incidence rank classification and unified assembly of `\label{prop:key}` (`keyKernel`, `exists_keyKernel_lt_zero`). |
| `Papers/arxiv_2306_13014/MainProof.lean` | Kernel tensor product via `SymmKernel.tensor`/`comap`/`unitIntervalPairCoding`, rank-1 `0`-regular kernel, and `\label{thm:main}`. |

## Correspondence with Paper Statements

| Paper item (`main.tex`) | Lean declaration (`Papers.arxiv_2306_13014.*`) |
| --- | --- |
| Theorem 1.1 (`\label{thm:main}`, L163–165) | `randInducedDensity_lt_maxInducedDensityAtEdgeDensity` |
| $|V(F)| \le 2$ sharpness (L167) | `inducedCopyDensity_eq_randInducedDensity_edgeDensityFin_of_card_le_two`, `maxInducedDensityAtEdgeDensity_eq_randInducedDensity_of_card_le_two` |
| Fact 1.2 (`\label{fact:graphons}`, L187–190) | `isAchievableInducedDensity_iff_exists_graphon`, `maxInducedDensityAtEdgeDensity_eq_sSup_graphon` |
| Theorem 1.3 (`\label{thm:main-local}`, L194–201) | `exists_local_perturbation_gt_randInducedDensity` |
| Proposition 2.1 (`\label{prop:three-points}`, L239–241) | `exists_universal_linear_perturbation` |
| Proposition 2.2 (`\label{fact:C5}`, L247–249) | `exists_linear_perturbation_upper_bound_cycleGraph_five`, `exists_linear_perturbation_strict_upper_bound_cycleGraph_five` |
| Lemma 2.3 (`\label{lem:expansion}`, L266–272) | `indHomDensity_addKernel_constGraphon`, `expansionPoly_eval_eq_div`, `expansionPoly_topClique` |
| Corollary 2.4 (`\label{cor:local-zero}`, L281–286) | `abs_indHomDensity_addKernel_smul_sub_cubic_le` |
| Example 2.5 (`\label{example}`, L302–305) | `pathFourDisjointOne`, `subgraphSplitCount_pathFourDisjointOne`, `setOf_mem_Ioo_expansionPoly_pathFourDisjointOne_eq_zero`, `randInducedDensity_pathFourDisjointOne_three_tenths_lt` |
| Definition 3.1 (`\label{def:tensor-product}`, L335–339) | `kernelTensorWith`, `kernelTensor`, `kernelTensorPow` |
| Fact 3.2 (`\label{fact:tensor-product-hom}`, L346–350) | `kernelHomDensity_kernelTensorWith`, `kernelHomDensity_kernelTensor`, `kernelHomDensity_kernelTensorPow` |
| Lemma 3.3 (`\label{lem:balanced-kernel}`, L354–357) | `balancedKernel`, `isRegularOf_zero_balancedKernel`, `exists_balanced_kernel_clique_ne_zero` |
| Proposition 3.4 (`\label{prop:key}`, L365–368) | `keyKernel`, `keyKernel_lt_zero`, `exists_keyKernel_lt_zero` |
| Lemma 4.1 (`\label{lem:hom-U-expansion}`, L432–436) | `oddQuadKernel_homDensity_expansion` |
| Fact 4.2 (`\label{fact:gauss-sum}`, L468–479) | `quadGaussSum_eq_legendreSym_mul` |
| Corollary 4.3 (`\label{cor:hom-rank-expansion}`, L481–487) | `norm_oddQuadKernel_homDensity_sub_rank_one_le` |
| Lemma 4.4 (`\label{lem:rank}`, L494–504) | `two_le_rank_signedIncidenceMatrix`, `rank_signedIncidenceMatrix_top_const_true`, `rank_signedIncidenceMatrix_top_const_false`, `exists_congr_diag_of_rank_eq_one_top` |

## Formalization Notes

The following minor boundary, notation, and intermediate-computation points were noted while formalizing `main.tex` (`arXiv:2306.13014`). None affects the main theorems or the overall proof strategy.

1. **Boundary $\delta = 0$ in Theorem 1.3 (`\label{thm:main-local}`, `main.tex:196`, `arXiv:2306.13014`)**:
   - The source statement quantifies over all $\delta \le \min\{p, 1 - p\}$ without stating $0 < \delta$ and asserts the strict inequality $\rho_F(W_p + \Delta) > \rho_F(W_p)$ for some $\Delta : [0, 1]^2 \to [-\delta, \delta]$.
   - At $\delta = 0$, every $[0, 0]$-valued kernel is identically zero, so $W_p + \Delta = W_p$ and strict inequality fails (`Papers.arxiv_2306_13014.not_exists_local_perturbation_at_delta_zero`).
   - Requiring $0 < \delta \le \min\{p, 1 - p\}$ yields the repaired statement proved in `Papers.arxiv_2306_13014.exists_local_perturbation_gt_randInducedDensity`, and Theorem 1.1 follows unchanged.

2. **Boundary $\delta = 0$ in Proposition 2.1 (`\label{prop:three-points}`, `main.tex:240`, `arXiv:2306.13014`) and Section 1 (`main.tex:206-207`, `arXiv:2306.13014`)**:
   - Proposition 2.1 writes $0 \le \delta \le \delta_0$ with strict inequality $\rho_F(W_p + \sigma \delta \Delta) > \rho_F(W_p)$, and lines 206–207 write $\delta \le \delta_0$ with strict inequality $\rho_{C_5}(W_p + \delta \Delta) < \rho_{C_5}(W_p)$.
   - At $\delta = 0$, $W_p + 0 \cdot \Delta = W_p$, yielding equality rather than strict inequality (`Papers.arxiv_2306_13014.not_strict_ineq_at_delta_zero`).
   - Restricting to $0 < \delta \le \delta_0$ (`Papers.arxiv_2306_13014.exists_universal_linear_perturbation`) and $0 < |\varepsilon| \le \varepsilon_0$ (`Papers.arxiv_2306_13014.exists_linear_perturbation_strict_upper_bound_cycleGraph_five`) repairs both statements.

3. **Intermediate $C_5$ expansion coefficients in Section 2.2 (`main.tex:316`, `main.tex:325-326`, `arXiv:2306.13014`)**:
   - Line 316 transcribes the $t(P_2, \Delta)$ coefficient as $-5 / 32$, whereas line 314 computes the exact value $P_{P_2, C_5}(1 / 2) = -5 / 128$ (`Papers.arxiv_2306_13014.expansionPoly_cycleGraph_five_cherry_eval_half`).
   - Lines 325–326 state $n_2(C_4, C_5) = 0$ and $P_{C_4, C_5}(1 / 2) = -5 / 32$. Counting the five crossed $4$-cycles in $K_5$ with two non-adjacent edges of $C_5$ and two non-adjacent non-edges gives the exact values $n_2(C_4, C_5) = 5$ (`Papers.arxiv_2306_13014.subgraphSplitCount_cycleGraph_five_cycleFour`) and $P_{C_4, C_5}(1 / 2) = -5 / 64$ (`Papers.arxiv_2306_13014.expansionPoly_cycleGraph_five_cycleFour_eval_half`).
   - Because both $-5 / 128 < 0$ and $-5 / 64 < 0$, Proposition 2.2 holds unchanged (`Papers.arxiv_2306_13014.exists_linear_perturbation_upper_bound_cycleGraph_five`).

4. **Notation in $\mathrm{rand}(F, p)$ (`main.tex:158`, `arXiv:2306.13014`)**:
   - Line 158 defines $\mathrm{rand}(F, p) := p^{|E(F)|}(1 - p)^{\binom{n}{2} - |E(F)|}$, where $n$ refers to $|V(F)|$ (cf. line 184, $\rho_F(W_p) = \mathrm{rand}(F, p)$). `Papers.arxiv_2306_13014.randInducedDensity` uses `(Fintype.card V).choose 2`, matching `indHomDensity_const_unitInterval`.
