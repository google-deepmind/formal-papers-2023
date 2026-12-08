# Weak Degeneracy of Regular Graphs (`arXiv:2309.12670v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Author**: Yuxuan Yang
- **Title**: *Weak degeneracy of regular graphs*
- **Source**: `arXiv:2309.12670v2` (`main.tex`), published in *Discrete Mathematics* **347** (2024), 114023 (`https://doi.org/10.1016/j.disc.2024.114023`)
- **Umbrella module**: `Papers.arxiv_2309_12670` (`Papers/arxiv_2309_12670/`)

## Formalization Notes

The notes below record one boundary-degree statement discrepancy identified while formalizing Yuxuan Yang, *Weak degeneracy of regular graphs* (`arXiv:2309.12670v2`, `main.tex`). Standard graph-theoretic standing conventions—such as finite simple graphs having nonempty vertex sets (`[Nonempty V]`) and Section 3's explicit $A \cup B \cup C \cup V_2$ construction targeting positive $k \ge 1$ while $K_2$ supplies the $k = 0$ case of Theorem 3—are made explicit directly in the Lean signatures without being treated as formalization notes.

### 1. Boundary Degree $d = 0$ in Theorem 1 and Theorem 2

- **Source location (`arXiv:2309.12670v2`, `main.tex`)**:
  - Theorem 1 (Section 1) and its proof for even $d$ (Section 3): *"There exists a $d$-regular graph with weak degeneracy $\lfloor d/2 \rfloor + 1$."*
  - Theorem 2 (Section 1) and the final step of its proof (Section 2): *"Every $d$-regular graph $G$ satisfies $\mathrm{wd}(G) \ge \lfloor d/2 \rfloor + 1$."*
- **Note**:
  In Section 1, threshold functions take values in $\mathbb{N} = \{0, 1, 2, \dots\}$ and $d$-regularity is defined for any degree $d \in \mathbb{N}$. The paper implicitly restricts Theorems 1 and 2 to positive degrees $d \ge 1$ (consistent with the introductory remark in Section 1 that $\chi(G)$ varies from $2$ to $d + 1$). At the boundary value $d = 0$, every finite $0$-regular simple graph $G$ has no edges, so deleting vertices one by one via $\mathrm{Delete}$ starting from the constant zero function $f \equiv 0$ is legal at every step and yields $\mathrm{wd}(G) = 0$, whereas $\lfloor 0/2 \rfloor + 1 = 1$:
  1. On the two-vertex edgeless simple graph $\overline{K_2}$ (`⊥ : SimpleGraph (Fin 2)`), which is finite, simple, nonempty ($n = 2 \ge 2$), and $0$-regular, one has $\mathrm{wd}(\overline{K_2}) = 0 < 1 = \lfloor 0/2 \rfloor + 1$. In the proof of Theorem 2 (Section 2), equality $s_1 = n d / 2 = 0$ holds with $k = 0$, where the step $f_1(v_1) = k \ne 0 = x_1$ does not apply.
  2. No finite $0$-regular simple graph has weak degeneracy $\lfloor 0/2 \rfloor + 1 = 1$; in the proof of Theorem 1 (Section 3), reducing even $d$ to a $(d - 1)$-regular graph via Theorem 3 requires $d \ge 2$.
- **Lean counterexamples (`Papers/arxiv_2309_12670/LowerBound.lean`)**:
  - `Papers.arxiv_2309_12670.weakDegeneracy_eq_zero_of_isRegularOfDegree_zero`: every finite $0$-regular simple graph $G$ satisfies `G.weakDegeneracy = 0`.
  - `Papers.arxiv_2309_12670.not_weakDegeneracy_ge_at_zero_fin_two`: `(⊥ : SimpleGraph (Fin 2))` is $0$-regular on $2 \ge 2$ vertices with `(⊥ : SimpleGraph (Fin 2)).weakDegeneracy = 0` and `¬ (0 / 2 + 1 ≤ (⊥ : SimpleGraph (Fin 2)).weakDegeneracy)`.
  - `Papers.arxiv_2309_12670.not_exists_regular_zero_weakDegeneracy_eq_one`: no finite $0$-regular simple graph has `weakDegeneracy = 0 / 2 + 1`.
- **Amended statements (`Papers/arxiv_2309_12670/LowerBound.lean`, `Papers/arxiv_2309_12670/MainTheorems.lean`)**:
  - `Papers.arxiv_2309_12670.weakDegeneracy_ge_of_isRegularOfDegree`: proves `d / 2 + 1 ≤ G.weakDegeneracy` for every nonempty finite $d$-regular simple graph $G$ with `1 ≤ d`.
  - `Papers.arxiv_2309_12670.exists_regular_weakDegeneracy_eq` and `Papers.arxiv_2309_12670.isLeast_weakDegeneracy_of_isRegularOfDegree`: prove existence and tightness of `d / 2 + 1` for every `d` with `1 ≤ d`.
  - `Papers.arxiv_2309_12670.isLeast_weakDegeneracy_of_isRegularOfDegree_all`: characterizes the exact minimum weak degeneracy over nonempty finite $d$-regular simple graphs for all `d : ℕ` as `if d = 0 then 0 else d / 2 + 1`.

## Source & Attribution

- **Title**: *Weak degeneracy of regular graphs*
- **Author(s)**: Yuxuan Yang
- **Copyright**: Copyright © 2023 Yuxuan Yang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.12670v2 (`arXiv:2309.12670v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Verification

This directory provides a complete, `sorry`-free formalization of `arXiv:2309.12670v2` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and zero conditional or unformalized results.

Every definition, cited background proposition, intermediate lemma, theorem, and conjecture refutation in `main.tex` is proved unconditionally on canonical `SimpleGraph` carriers:

- The Bernshteyn–Lee `Delete` and `DeleteSave` vertex-removal operations (Eq. (1.1), Eq. (1.2)), `f`-degeneracy, weak `f`-degeneracy, classical degeneracy $\mathrm{d}(G)$, and weak degeneracy $\mathrm{wd}(G)$, together with Dvořák–Postle correspondence coloring $\chi_{\mathrm{DP}}(G)$ and Kim–Kostochka–Li–Zhu online DP-paintability $\chi_{\mathrm{DPP}}(G)$.
- Bernshteyn and Lee's full coloring-parameter inequality chain $\chi(G) \le \chi_\ell(G) \le \chi_{\mathrm{DP}}(G) \le \chi_{\mathrm{DPP}}(G) \le \mathrm{wd}(G) + 1 \le \mathrm{d}(G) + 1$ (Proposition 1) and their double-counting regular lower bound $\mathrm{wd}(G) \ge d - \sqrt{2n}$ for $n \ge 2$ (Proposition 2).
- The tight lower bound $\mathrm{wd}(G) \ge \lfloor d/2 \rfloor + 1$ for every nonempty finite $d$-regular simple graph with $d \ge 1$ via removal-sequence suffix sums (Theorem 2, Eq. (2.1), Eq. (2.2), Eq. (2.3)).
- Yang's explicit $(2k + 1)$-regular graph construction on $18k^3 + 21k^2 + 9k$ vertices for $k \ge 1$ (Eq. (3.1)–Eq. (3.4), Figures 1–2), its greedy `DeleteSave` schedule and Lemmas 1–3, and the existence of a $(2k + 1)$-regular graph of weak degeneracy $k + 1$ for every $k \in \mathbb{N}$ (Theorem 3).
- The degree-lifting construction $G \mapsto G'$ on $V(G) \times \{0, 1, \dots, d + 1\}$ (Figure 3) turning any $d$-regular graph into a $(d + 1)$-regular graph with $\mathrm{wd}(G') \le \mathrm{wd}(G) + 1$ (Theorem 4), establishing tight $(d \ge 1)$-regular graphs with $\mathrm{wd}(G) = \lfloor d/2 \rfloor + 1$ (Theorem 1) and refuting Bernshteyn and Lee's conjecture $\mathrm{wd}(G) \ge d - O(\sqrt{d})$ (Conjecture 1).

One boundary note at degree $d = 0$ in Theorems 1 and 2 (where every nonempty finite $0$-regular graph is edgeless and satisfies $\mathrm{wd}(G) = 0$ rather than $\lfloor 0/2 \rfloor + 1 = 1$) is documented with Lean counterexamples and sharp all-$d$ characterizations in `## Formalization Notes`.

## Module Mapping

| Source section & items (`arXiv:2309.12670v2`) | Module | Main Lean declarations |
|:--- |:--- |:--- |
| Section 1: `Delete` (Eq. (1.1)), `DeleteSave` (Eq. (1.2)), `f`-degeneracy, weak `f`-degeneracy, $\mathrm{d}(G)$, $\mathrm{wd}(G)$ | `PaperLib.Combinatorics.SimpleGraph.WeakDegeneracy` | `SimpleGraph.deleteFuncZ`, `SimpleGraph.IsLegalDelete`, `SimpleGraph.deleteNext`, `SimpleGraph.deleteSaveFuncZ`, `SimpleGraph.IsLegalDeleteSave`, `SimpleGraph.deleteSaveNext`, `SimpleGraph.IsFDegenerate`, `SimpleGraph.IsWeaklyFDegenerate`, `SimpleGraph.IsWeaklyDegenerate`, `SimpleGraph.weakDegeneracy`, `SimpleGraph.isFDegenerate_const_iff_isDegenerate` |
| Section 1: $\chi_{\mathrm{DP}}(G)$, $\chi_{\mathrm{DPP}}(G)$, and Proposition 1 | `PaperLib.Combinatorics.SimpleGraph.DPColoring`, `Papers.arxiv_2309_12670.LowerBound` | `SimpleGraph.DPCover`, `SimpleGraph.dpChromaticNumber`, `SimpleGraph.IsDPPaintable`, `SimpleGraph.dpPaintNumber`, `Papers.arxiv_2309_12670.IsWeaklyFDegenerate.isDPPaintable_succ`, `Papers.arxiv_2309_12670.dpPaintNumber_le_weakDegeneracy_add_one`, `Papers.arxiv_2309_12670.coloring_bounds_of_weakDegeneracy` |
| Section 1: Proposition 2 | `Papers.arxiv_2309_12670.LowerBound` | `Papers.arxiv_2309_12670.bernshteyn_lee_regular_lower_bound` |
| Sections 1–2: Eq. (2.1), Eq. (2.2), Eq. (2.3), and Theorem 2 | `Papers.arxiv_2309_12670.LowerBound` | `Papers.arxiv_2309_12670.weakSuffixSum`, `Papers.arxiv_2309_12670.saveIndicator_le_weakStepVal_diag`, `Papers.arxiv_2309_12670.weakSuffixSum_sub_succ_eq`, `Papers.arxiv_2309_12670.weakSuffixSum_sub_succ_ge`, `Papers.arxiv_2309_12670.weakSuffixSum_last_ge`, `Papers.arxiv_2309_12670.weakDegeneracy_ge_of_isRegularOfDegree`, `Papers.arxiv_2309_12670.weakDegeneracy_eq_zero_of_isRegularOfDegree_zero` |
| Section 3: $(2k + 1)$-regular construction (Eq. (3.1)–Eq. (3.4), Figures 1–2), Lemma 1, Lemma 2, Lemma 3, upper bound | `Papers.arxiv_2309_12670.OddRegularConstruction` | `Papers.arxiv_2309_12670.yangV2Card`, `Papers.arxiv_2309_12670.yangParamS`, `Papers.arxiv_2309_12670.YangOddVertex`, `Papers.arxiv_2309_12670.yangOddGraph`, `Papers.arxiv_2309_12670.yangOddGraph_isRegularOfDegree`, `Papers.arxiv_2309_12670.yangDeletionOrder`, `Papers.arxiv_2309_12670.yangSaveTarget`, `Papers.arxiv_2309_12670.yangOddGraph_V1_earlier_neighbors_le`, `Papers.arxiv_2309_12670.yangOddGraph_interior_A_stepVal_eq_two`, `Papers.arxiv_2309_12670.yangOddGraph_isIndepSet_V2`, `Papers.arxiv_2309_12670.yangOddGraph_V2_stepVal_pos_after_interior`, `Papers.arxiv_2309_12670.yangOddGraph_isWeakRemovalSchedule`, `Papers.arxiv_2309_12670.yangOddGraph_weakDegeneracy_le`, `Papers.arxiv_2309_12670.exists_odd_regular_weakDegeneracy_le` |
| Section 3: Degree-lifting graph $G'$ (Figure 3) and Theorem 4 | `Papers.arxiv_2309_12670.DegreeLift` | `Papers.arxiv_2309_12670.yangLiftGraph`, `Papers.arxiv_2309_12670.yangLiftGraph_isRegularOfDegree_succ`, `Papers.arxiv_2309_12670.yangLiftGraph_isWeaklyDegenerate_succ`, `Papers.arxiv_2309_12670.yangLiftGraph_weakDegeneracy_le_succ`, `Papers.arxiv_2309_12670.exists_succ_regular_weakDegeneracy_le` |
| Sections 1 & 3: Theorem 3, Theorem 1, Conjecture 1 & refutation | `Papers.arxiv_2309_12670.MainTheorems` | `Papers.arxiv_2309_12670.degeneracy_eq_of_isRegularOfDegree`, `Papers.arxiv_2309_12670.yangOddGraph_weakDegeneracy_eq`, `Papers.arxiv_2309_12670.exists_odd_regular_weakDegeneracy_eq`, `Papers.arxiv_2309_12670.yangTightRegularGraph`, `Papers.arxiv_2309_12670.exists_regular_weakDegeneracy_eq`, `Papers.arxiv_2309_12670.isLeast_weakDegeneracy_of_isRegularOfDegree`, `Papers.arxiv_2309_12670.isLeast_weakDegeneracy_of_isRegularOfDegree_all`, `Papers.arxiv_2309_12670.BernshteynLeeConjecture`, `Papers.arxiv_2309_12670.not_bernshteynLeeConjecture`, `Papers.arxiv_2309_12670.yangOddGraph_one_witness`, `Papers.arxiv_2309_12670.yangLiftOddOne_witness` |
