# Doeblin measures: uniqueness and mixing properties (`arXiv:2303.13891`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Doeblin measures: uniqueness and mixing properties*
- **Author(s)**: Noam Berger, Diana Conache, Anders Johansson, Anders Öberg
- **Copyright**: Copyright © 2023 Noam Berger, Diana Conache, Anders Johansson, Anders Öberg (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.13891 (`arXiv:2303.13891v2`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope

All declarations in `Papers/arxiv_2303_13891/` live inside `namespace Papers.arxiv_2303_13891`:

- **Verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)**:
  - **Theorem 1 (`thm_main`)**: Every regular Doeblin function $g : A^{\mathbb{N}} \to \mathbb{R}$ on a nonempty finite discrete alphabet $A$ satisfying
    $$\limsup_{n \to \infty} \mathrm{var}_n(\log g)\sqrt{n} < 2$$
    admits a unique Doeblin measure.
  - **Section 3 & Appendix A theorems**: Involution symmetry (`lem_commute`, Lemma 7), majority-agreement induction (`majority_agreement_induction`, Lemma 9), the finite-horizon Dobrushin coupling (`BHSYMarginal.lean`, `BHSXStep.lean`, `BHSGChainCoupling.lean`), equal-signature `g`-chain uniqueness (`bhs_eq_of_isGChain_tailSignature`), the Appendix A extremal-chain characterization (`bhs_sole_of_witness`, Theorem 8 / Equation (31)), `bhsSystem_of_witness`, the parameterized Section 3 consequences (`counterexample_of_bhs_system`, `not_pointwise_convergent_transferOp_of_bhs_system`, `not_weaklyMixing_of_bhs_system`), and the closed Section 3 results `bhsSystem`, Theorem 5 (`thm_counter`), Corollary 6 (`thm_noptwise`), and Theorem 2 (`thm_main2`) — instantiating `BHSSystem BHSAlphabet` via `SymbolicDynamics.FullShift.bhs_exists_block_tail_witness` and the unconditionally proved Berger–Hoffman–Sidoravicius theorem (`SymbolicDynamics.FullShift.bhs_l2_plus_eps_nonuniqueness`, `PaperLib/Dynamics/SymbolicDynamics/DoeblinNonuniqueness.lean`) — are all proved strictly under standard Lean axioms.
  - **Appendix A disproof & sharp repair**: `disproof_appendixA_openings_intersect_interval` refutes the literal Appendix A event $A_N(k) = \{O_k \neq \emptyset\} \cap \{O_k \cap [-N, N] \neq \emptyset\}$ and literal Lemma 9 (`main.tex:1216, 1230-1258`) under standard Lean axioms, while `appendixA_repaired_event_tendsto_one` and `majority_agreement_on_repaired_interval` verify the sharp repair; see [Formalization Notes](#formalization-notes).

---

## Module Map

Shared symbolic-dynamics and BHS definitions (`prependSymbol`, `agreementLength`, `variation`, `IsDoeblinFunction`, `IsRegularDoeblinFunction`, `transferOp`, `dualTransferOp`, `isGChain`, `IsDoeblinMeasure`, `twoSidedGChainLaw`, `BHSAlphabet`, `bhsInvM`, `bhsInvF`, `majoritySign`, `bhsTransitionFun`, `IsBHSRule`, `HasBHSBlockDecomposition`, `IsBHSTailSignature`) and `bhs_l2_plus_eps_nonuniqueness` live in `PaperLib.Dynamics.SymbolicDynamics.DoeblinMeasure` and `PaperLib.Dynamics.SymbolicDynamics.DoeblinNonuniqueness`.

| Module | Paper Section | Key Declarations |
| :--- | :--- | :--- |
| `Papers/arxiv_2303_13891/` | Root re-export | Re-exports all modules below |
| `Papers/arxiv_2303_13891/BlockCoupling.lean` | §2.1–2.2 | `blockWeight`, `blockExtensionMeasure`, `maxBlockCoupling`, `hellingerAffinitySum_sq_div_two_le_maxBlockCoupling_diagonal`, `lem_dtv_exists_lower_bound`, `lem_dtv` (Lemma 3) |
| `Papers/arxiv_2303_13891/AssociatedMarkovChain.lean` | §2.1, §2.3 | `breakingState`, `stepLen`, `yStepMeasure`, `yKernel`, `yChainLaw`, `returnTime`, `excursionLen`, `not_integrable_excursionLen`, `prop_limsupY_frequently`, `prop_limsupY` (Proposition 4) |
| `Papers/arxiv_2303_13891/ErgodicDecomposition.lean` | §2.4 | `exists_isDoeblinMeasure`, `isCompact_doeblinProbMeasures`, `ergodic_of_mem_extremePoints_doeblinProbMeasures`, `exists_ergodic_isDoeblinMeasure_ne_of_ne`, `ae_tendsto_birkhoffAverage_markovChainLaw` |
| `Papers/arxiv_2303_13891/CoupledProcess.lean` | §2.1, §2.4 | `CoupState`, `blockExtensionKernel`, `blockJointMeasure`, `coupStepMeasure`, `coupKernel`, `initCoupMeasure`, `coupledLaw` |
| `Papers/arxiv_2303_13891/CoupledMarginals.lean` | §2.1, §2.4 | `GoodState`, `ae_forall_goodState`, `ae_forall_agreementLength_ge`, `map_coupledLaw_y` |
| `Papers/arxiv_2303_13891/CoupledMarginalsX.lean` | §2.1, §2.4 | `map_coupledLaw_x`, `map_coupledLaw_x'` |
| `Papers/arxiv_2303_13891/Uniqueness.lean` | §1.3, §2.4 | `thm_main` (Theorem 1) |
| `Papers/arxiv_2303_13891/NonMixing.lean` | §3, Appendix A | `gTilde`, `νTildePos`, `νTildeNeg`, `BHSSystem`, `lem_commute` (Lemma 7), `counterexample_of_bhs_system`, `not_pointwise_convergent_transferOp_of_bhs_system`, `not_weaklyMixing_of_bhs_system`, `majority_agreement_induction` (Lemma 9) |
| `Papers/arxiv_2303_13891/BHSYMarginal.lean` | Appendix A (`main.tex:1207-1226`) | `eq_of_map_prefixProj_eq`, `isGChain_map_y`, `spliceY`, `twoSidedGChainLaw_map_backward_and_y`, `twoSidedGChainLaw_map_y` |
| `Papers/arxiv_2303_13891/BHSXStep.lean` | Appendix A (`main.tex:1207-1244`) | `xOfBackward`, `bhsXStepMeasure`, `bind_bhsXStepMeasure_eq_transferKernel`, `bhsXStepMeasure_eq_of_majoritySign`, `dobrushinStepKernel`, `bhsPastCondKernel` |
| `Papers/arxiv_2303_13891/BHSGChainCoupling.lean` | Appendix A (`main.tex:1207-1244`) | `coupledHorizonLaw`, `map_y_coupledHorizonLaw`, `map_w1_coupledHorizonLaw`, `map_w2_coupledHorizonLaw`, `map_w1_y_coupledHorizonLaw`, `map_w2_y_coupledHorizonLaw`, `ae_causal_agreement_coupledHorizonLaw` |
| `Papers/arxiv_2303_13891/UniqueExtremals.lean` | Appendix A (`main.tex:1158-1265`), §1.3, §3 | `disproof_appendixA_openings_intersect_interval`, `appendixA_repaired_event_tendsto_one`, `majority_agreement_on_repaired_interval`, `bhs_eq_of_isGChain_tailSignature`, `bhs_sole_of_witness` (Theorem 8, Equation (31)), `bhsSystem_of_witness`, `bhsSystem`, `thm_counter` (Theorem 5), `thm_noptwise` (Corollary 6), `thm_main2` (Theorem 2) |

## Formalization Notes

### Appendix A (`main.tex:1216, 1230-1258`) — Event $A_N(k)$, Conditioning Index, and Block Upper Bound

In Appendix A (*Exactly two extremal measures in Theorem 8*, `main.tex`, `arXiv:2303.13891`), the proof of Lemma 9 and Equation (33) (`main.tex:1216-1258`) contain four literal slips relative to the underlying hierarchical block decomposition (Berger–Hoffman–Sidoravicius 2018, Lemma 7) and the induction used downstream:

1. **Block-opening location event (`main.tex:1216`)**: The source defines
   $$A_N(k) = \{O_k \neq \emptyset\} \cap \{O_k \cap [-N, N] \neq \emptyset\},$$
   requiring the opening trigger $O_k$ to intersect $[-N, N]$ rather than lying strictly to the left of $-N$ ($O_k \subseteq (-\infty, -N)$) with right endpoint $R_k \ge N$. Under any hierarchical block decomposition (`HasBHSBlockDecomposition`), $O_k \subseteq (-\infty, -N)$ with probability tending to $1$ as $k \to \infty$, so the literal event $A_N(k)$ has limiting probability $0$, preventing Equation (33) ($\mu(A_N(k_0)^c) < \epsilon$) for large $k_0$. Furthermore, when $O_{k_0} \cap [-N, N] \neq \emptyset$, the opening $C_{k_0} \subseteq (-\infty, j_0]$ can overlap $[-N, j_0]$, where $x^{(1)}$ and $x^{(2)}$ are coupled independently and need not agree on $[-N, j_0]$.
2. **Boundary site $j_0 = \max(O_{k_0})$ (`main.tex:1230-1231`)**: The coupling samples $(x^{(1)}_j)_{j < j_0}$ and $(x^{(2)}_j)_{j < j_0}$ independently and then $(x^{(1)}_j, x^{(2)}_j)_{j = j_0 + 1}^\infty$, omitting $j = j_0$, even though $C_{k_0} \subseteq (-\infty, j_0]$ can contain $j_0$.
3. **Self-comparison typo (`main.tex:1233-1235, 1247`)**: The conditioning event is written as $X^{(1)}_{k_0} = X^{(1)}_{k_0}$ (tautological) rather than $X^{(1)}_{k_0} = X^{(2)}_{k_0}$ (from $X^{(1)}_{k_0} = X^{(2)}_{k_0} = 1$).
4. **Right block-endpoint bound in Lemma 9 (`main.tex:1245-1258`)**: The induction claims $S_j = C_{k_0}$ or $S_j \subseteq [j_0 + 1, \infty) \cap \mathbb{Z}$ and $x^{(1)}_j = x^{(2)}_j$ for *all* $j > j_0$, whereas the block causal property only holds on $(j_0, R_{k_0}]$.

- **Disproof under standard Lean axioms**: `Papers.arxiv_2303_13891.disproof_appendixA_openings_intersect_interval` in `Papers/arxiv_2303_13891/UniqueExtremals.lean` proves (strictly under `propext`, `Classical.choice`, `Quot.sound`) both that the literal event $A_N(k)$ has limiting probability $0$ for every `HasBHSBlockDecomposition`, and an explicit valid BHS rule (`emptyBHSRuleS`, `halfBHSBias`) with a concrete `HasBHSBlockDecomposition` at $N = 1, k_0 = 0$ where literal $A_1(0)$ holds with probability $1$ ($j_0 = 0 \in [-1, 1]$, $R_0 = 0 < 1$) while Lemma 9 fails on $[-1, 1]$.
- **Sharp repair and downstream completion**: `appendixA_repaired_event_tendsto_one`, `majority_agreement_on_repaired_interval`, and `bhs_sole_of_witness` (`Papers/arxiv_2303_13891/UniqueExtremals.lean`) replace $A_N(k)$ with the sharp event $\{O_k \neq \emptyset\} \cap \{O_k \subseteq (-\infty, -N)\} \cap \{N \le R_k\}$, condition at $j \le j_0$ on $X^{(1)}_{k_0} = X^{(2)}_{k_0}$, and carry out a deterministic finite-horizon $M$-step Dobrushin maximal coupling on $(-M, 0] \subseteq (j_0, R_{k_0}]$ to complete Equation (31) (Theorem 8) and all downstream Section 3 theorems (`thm_counter`, `thm_noptwise`, `thm_main2`).
