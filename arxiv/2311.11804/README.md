# Robust Multidimentional Chinese Remainder Theorem for Integer Vector Reconstruction (`arXiv:2311.11804v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Li Xiao, Haiye Huo, and Xiang-Gen Xia, *Robust Multidimentional Chinese Remainder Theorem for Integer Vector Reconstruction* ([arXiv:2311.11804v1](https://arxiv.org/abs/2311.11804), compiled source `two-column.tex`).

## Verification Scope

All theorems, definitions, algorithms, corollaries, worked examples, and multidimensional DFT identities in `arXiv:2311.11804v1` are formalized and verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms or `sorry`:

- **Exact & cascaded MD-CRT**: Smith-form `gcld`/Bezout and `lcrm` constructions, congruence uniqueness on integer fundamental parallelepipeds (`Proposition 1`), multi-stage Bezout cascade reconstruction, and closed-form commuting coprime reconstruction.
- **Robust MD-CRT for general moduli**: canonical pairwise `gcld` minimum-distance bounds, optimal reference selection, dynamic range equivalences (`InRobustRange`) and non-diagonal inequivalence witnesses, `Algorithm 1`, `Lemma 1`, `Theorem 1` (including the explicit Case A / Case B necessity decomposition, unique-CVP equivalence, and quarter-minimum-distance sufficient bound), reduction to `Proposition 2`, and `Corollary 2` channel-dependent error bounds.
- **Redundant modulus deletion**: left-divisor monotonicity (`Corollary 1`), non-redundant optimal reference existence preserving dynamic range, 2D Lagrange–Gauss Euclidean SVP evaluation, and two concrete `2 × 2` counterexamples clarifying boundary statements in `Corollary 1` (documented in `## Formalization Notes`).
- **Real-valued generalization**: shifted real fundamental parallelepiped tiling of $\mathbb{R}^D$, real-scaled moduli, real range equivalences, real `Algorithm 1`, and `Corollary 3` (with a concrete non-integer `2 × 2` witness).
- **Worked examples & MD-DFT sub-Nyquist frequency estimation**: step-by-step verification of `Example 1` (`Steps (i)–(v)`), `Example 2`, the multidimensional DFT remainder-peak orthogonality identity (`Section 6`) with noisy peak detection and sub-Nyquist frequency recovery, and exact verification of the deterministic `2 × 2` sub-Nyquist sampling experiments (`Strategy I` vs. `Strategy II`).

The Monte Carlo numerical simulation curves plotted in `Figs. 1–5` (`Section 6`) are empirical performance plots rather than mathematical claims and are outside formal proof scope (the deterministic modulus setups, robustness bounds, dynamic ranges, and sub-Nyquist sampling densities for all cases in `Section 6` are verified).

## Formalization Notes

All discrepancies below refer strictly to the compiled preprint `arXiv:2311.11804v1` (`two-column.tex`) under the paper's standing hypotheses (arbitrary nonsingular integer moduli $\{\mathbf{M}_i\}_{i=1}^L \subset \mathbb{Z}^{D \times D}$).

### 1. Non-uniqueness of non-redundant optimal reference indices (`Corollary 1` / `\label{cor2}`, proof line 839)

- **Compiled claim (`two-column.tex`, line 839)**: In the proof of Corollary 1, assuming $\mathbf{M}_1 = \mathbf{M}_L \mathbf{P}$ for an integer matrix $\mathbf{P}$, the text states that *"it is straightforward that $\mathbf{M}_L$ is impossible to be a reference modulus (i.e., $l_0 \neq L$ in Theorem 1), on account of $\lambda_{\mathcal{L}(\mathbf{M}_{1j})} \geq \lambda_{\mathcal{L}(\mathbf{M}_{Lj})}$ for any $2 \leq j \leq L-1$."*
- **Note**: Because the pairwise minimum-distance inequalities $\lambda_{\mathcal{L}(\mathbf{M}_{1j})} \geq \lambda_{\mathcal{L}(\mathbf{M}_{Lj})}$ are weak, equality can hold across all indices, allowing $\mathbf{M}_L$ itself to satisfy the optimal-reference criterion $\min_{j \neq l_0} \lambda_{\mathcal{L}(\mathbf{M}_{l_0 j})} = \max_i \min_{j \neq i} \lambda_{\mathcal{L}(\mathbf{M}_{ij})}$.
- **Verified Lean counterexample (`cor2_counterexample_redundant_isOptimalRef` in `RedundantModuli.lean`)**: For $D = 2$, $L = 3$, and the three distinct, non-commuting, nonsingular integer matrices
  $$\mathbf{M}_0 = \begin{pmatrix} 6 & 2 \\ 0 & 6 \end{pmatrix}, \qquad \mathbf{M}_1 = \begin{pmatrix} 10 & 0 \\ 2 & 10 \end{pmatrix}, \qquad \mathbf{M}_2 = \begin{pmatrix} 2 & 0 \\ 0 & 2 \end{pmatrix},$$
  $\mathbf{M}_2$ is a left divisor of $\mathbf{M}_0$ ($\mathbf{M}_0 = \mathbf{M}_2 \begin{pmatrix} 3 & 1 \\ 0 & 3 \end{pmatrix}$), yet every pair $(\mathbf{M}_i, \mathbf{M}_j)$ ($i \neq j$) has Euclidean GCLD minimum distance $2$, so `IsOptimalRef (l2Seminorm 2) M 2` holds.
- **Proved repair (`cor2_exists_optimalRef_ne_unchanged_range` in `RedundantModuli.lean`)**: Replacing `"l_0 \neq L"` by existence yields the true statement: whenever $\mathbf{M}_{i_2}$ left-divides $\mathbf{M}_{i_1}$ ($i_1 \neq i_2$, $L \geq 3$), *there exists* a non-redundant optimal reference $l_0 \neq i_2$ (taking $l_0 = i_1$ if $i_2$ attains the maximum) that retains optimality on the full family.

### 2. Dynamic range after re-optimizing the reference modulus upon deleting a redundant modulus (`Corollary 1` / `\label{cor2}`, lines 823–824 and 839–841)

- **Compiled claim (`two-column.tex`, lines 823–824 and 839–841)**: Corollary 1 states that when $\mathbf{M}_{i_1} = \mathbf{M}_{i_2} \mathbf{P}$, deleting $\mathbf{M}_{i_2}$ *"does not help increase (and might even decrease) the reconstruction robustness bound, meanwhile keeping the reconstruction range unchanged."*
- **Note**: Deleting $\mathbf{M}_{i_2}$ indeed preserves $\mathrm{lcrm}$ (`cor2_isLcrmFamily_erase_iff`) and cannot decrease the max-min robustness bound (`cor2_robustnessBound_le`). However, the dynamic reconstruction range $\lfloor \mathbf{M}_{l_0}^{-1} \mathbf{m} \rfloor \in \mathcal{N}(\mathbf{M}_{l_0}^{-1}\mathbf{R})$ in Theorem 1 depends on the choice of reference modulus $\mathbf{M}_{l_0}$ when moduli are non-diagonal. Whenever deleting $\mathbf{M}_{i_2}$ *strictly increases* the max-min robustness bound on the reduced family $\{\mathbf{M}_i\}_{i \neq i_2}$, re-optimizing the reference index $l_0'$ on the reduced family can choose a reference modulus distinct from every full-family optimal reference $l_0$, thereby altering the dynamic range.
- **Verified Lean counterexample (`cor2_counterexample_reoptimized_range_ne` in `RedundantModuli.lean`)**: For $D = 2$, $L = 4$, and the four distinct nonsingular integer matrices
  $$\mathbf{M}_0 = \begin{pmatrix} 6 & 0 \\ 0 & 6 \end{pmatrix}, \quad \mathbf{M}_1 = \begin{pmatrix} 10 & 0 \\ 0 & 10 \end{pmatrix}, \quad \mathbf{M}_2 = \begin{pmatrix} 15 & 15 \\ 0 & 15 \end{pmatrix}, \quad \mathbf{M}_3 = \begin{pmatrix} 2 & 0 \\ 0 & 2 \end{pmatrix}$$
  with shared LCRM $\mathbf{R} = 30 \mathbf{I}$, $\mathbf{M}_3$ left-divides $\mathbf{M}_0$. On the full family, the Euclidean robustness bound is $1/2$ with optimal references $l_0 \in \{0, 1\}$; after deleting $\mathbf{M}_3$, the reduced robustness bound increases to $3/4$ with unique optimal reference $l_0' = 2$. For $\mathbf{m} = (0, 1)^T$, `InRobustRange (M l₀) R m` holds for every full-family optimal reference $l_0$, whereas `¬ InRobustRange (M l₀') R m` holds for every reduced-family optimal reference $l_0'$.
- **Proved repair (`cor2_inRobustRange_erase_iff` and `cor2_exists_optimalRef_ne_unchanged_range` in `RedundantModuli.lean`)**: Retaining a non-redundant full-family optimal reference $l_0 \neq i_2$ preserves `InRobustRange (M l₀) R m` exactly across deletion of $\mathbf{M}_{i_2}$ while guaranteeing a reduced-family reference robustness bound of at least the full-family bound `robustnessBound ν M`.

## Source & Attribution

- **Title**: *Robust Multidimentional Chinese Remainder Theorem for Integer Vector Reconstruction*
- **Author(s)**: Li Xiao, Haiye Huo, Xiang-Gen Xia
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2311.11804 (`arXiv:2311.11804v1`); arXiv eess.SP (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| Module | Scope |
|:--- |:--- |
| `PaperLib.LinearAlgebra.Matrix.IntegerDivisibility` | General left/right integer matrix divisibility, `gcld`, `lcrm`, Bezout identities, and coprimeness over $\mathbb{Z}^{D \times D}$ |
| `Papers.arxiv_2311_11804.Defs` | Real/integer lattices, `Seminorm` SVP/CVP API, fundamental parallelepipeds, remainders, `ModCongr`, and exact adjugate remainders |
| `Papers.arxiv_2311_11804.ExactMdCrt` | Smith-form `gcld`/`lcrm` constructions, `Proposition 1`, `mdCrtSolve`, `cascadedMdCrt`, and closed-form MD-CRT |
| `Papers.arxiv_2311_11804.ReferenceRange` | Canonical pairwise `gcld`, `refMinDist`/`maxMinDist`/`robustnessBound`, `IsOptimalRef`, `InRobustRange`, and diagonal/general comparisons |
| `Papers.arxiv_2311_11804.RedundantModuli` | 2D Lagrange–Gauss Euclidean SVP, `Corollary 1` deletion bounds, non-redundant optimal reference existence, and `2 × 2` counterexamples |
| `Papers.arxiv_2311_11804.RobustMdCrt` | `Algorithm 1`, `Lemma 1`, `Theorem 1`, `Proposition 2` reduction, `Corollary 2`, and `2 × 2` joint non-vacuity witness |
| `Papers.arxiv_2311_11804.RealModuli` | Real fundamental parallelepiped tiling, real-scaled moduli, real range equivalences, real `Algorithm 1`, and `Corollary 3` |
| `Papers.arxiv_2311_11804.Examples` | Complete numerical verification of `Example 1`, `Example 2`, and the first `Section 6` simulation setup |
| `Papers.arxiv_2311_11804.MdDftFrequency` | Clean and noisy MD-DFT remainder-peak theorems, exact/robust sub-Nyquist frequency recovery, and `Section 6` sampling experiments |
| [Papers/arxiv_2311_11804/](Papers/arxiv_2311_11804/) | Public module export aggregating all modules above |
