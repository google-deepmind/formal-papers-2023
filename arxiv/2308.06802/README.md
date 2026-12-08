# Locally Repairable Convertible Codes With Optimal Access Costs (`arXiv:2308.06802`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Xiangliang Kong, *"Locally Repairable Convertible Codes With Optimal Access
Costs"*, `arXiv:2308.06802` (DOI: `10.1109/tit.2024.3435346`, *IEEE Transactions on Information
Theory*, 2024).

## Scope & Verification Summary

Every definition, construction, example, lemma, theorem, and corollary in the compiled source
`main.tex` is formalized in `namespace Papers.arxiv_2308_06802`
(built on reusable locally repairable code and Tamo–Barg good-polynomial foundations in
`PaperLib/InformationTheory/Coding/LocallyRepairable/`) and verified under **standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `megatheorem`s, zero assumed
conjectures, and zero `sorry`s. Two compiled-source discrepancies (omitted parity-locus
disjointness in Lemma 2.3 and the final block-length formula $n^F = (\zeta k + l^F)(r + 1)$ vs.
$(k + l^F)(r + 1)$ in Section III) are documented with machine-checked counterexamples and sharp
repairs in `## Formalization Notes`.

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2308_06802/`](Papers/arxiv_2308_06802/) | Top-level umbrella re-exporting all modules of `Papers.arxiv_2308_06802`. |
| [`Defs.lean`](Papers/arxiv_2308_06802/Defs.lean) | Section I.A definitions: `EncodedCode`, `LinearEncodedCode`, `MessagePartition`, `ConversionProcedure`, `ConvertibleCode`, merge-regime `MergeConvertibleCode` and `LinearMergeConvertibleCode`, read/write/total access costs, `IsLRCC`, `IsOptimalLRCC`, `IsMDSConvertible`, `HasOptimalMDSAccessCost`, `HasOptimalLRCCAccessCost`, and Singleton-type LRC bounds (`lrc_rate_and_singleton_bound`). |
| [`AccessBounds.lean`](Papers/arxiv_2308_06802/AccessBounds.lean) | Section IV & Theorem 1.2 lower bounds on write and read access costs: remaining-coordinate bound (Lemma 4.1), read-coordinate lower bound (Lemma 4.2), repair-independent subset selection (Lemma 4.3), general access-cost lower bound for linear $r$-LRC final codes (Theorem 4.4), optimal LRCC specialization (Corollary 4.1), general and linear MDS convertible code read-cost bounds (Theorem 4.5 and Theorem 1.2), and access-cost optimality bridges. |
| [`MDSConstruction.lean`](Papers/arxiv_2308_06802/MDSConstruction.lean) | Section II Generalized Reed–Solomon merge constructions of MDS convertible codes: Vandermonde/polynomial transforms, `IsMDSConversionMatrix`, `mdsPolyMergeEquiv`, Constructions I and II (`mdsConstructionI`, `mdsConstructionII`, Theorems 2.1 and 2.2), `ZMod 5` counterexamples and amended Lemma 2.3 (`exists_mdsConversionMatrix`) + Corollary 2.1 (`exists_mdsConversionMatrix_family`), multiplicative-coset family `mdsCosetConvertibleCode` (Corollary 2.2), and Example 2.1 over `ZMod 19` (`mdsExampleConvertibleCode`). |
| [`LRCConversionMatrix.lean`](Papers/arxiv_2308_06802/LRCConversionMatrix.lean) | Appendix A bivariate evaluation-vector properties (`goodPolyEvalVec_properties`, Lemma A.1) and Section III block-value map `lrcBlockVal`, polynomial transforms `lrcPolyTransform`, nodal ratios `lrcNodalRatio`, and `IsLRCConversionMatrix` (note: in `main.tex:723, 742, 828` and `1322`, the prose writes $[0, l-1]$ for $[0, k-1]$ on $\mathbf{c}_{i,j} \in \mathbb{F}_q^{kr}$ and $\mathbf{0}_{kr \times r}$ for $\mathbf{0}_{(k-1)r \times r}$; Lean's dependent matrix/vector indices track exact dimensions `Fin r × Fin k` and `(Fin (k - 1) × Fin r) × Fin r`). |
| [`LRCMerge.lean`](Papers/arxiv_2308_06802/LRCMerge.lean) | Section III.C good-polynomial merge isomorphism (`lrcPolyMergeMap`, `lrcPolyMergeEquiv`), Constructions III and IV (`lrcConstructionIII`, `lrcConstructionIV`), Theorems 3.1 and 3.2, and counterexamples to the literal prose length $n^F = (k + l^F)(r + 1)$ (`erratum_section_3_no_lrc_of_literal_nF`, `erratum_section_3_zmod_19_counterexample`). |
| [`LRCMatrixExists.lean`](Papers/arxiv_2308_06802/LRCMatrixExists.lean) | Section III.B & III.D LRC conversion-matrix existence (`lrcConversionMatrixOfEval`, `exists_lrcConversionMatrix`, Lemma 3.3), multi-block family corollary (`exists_lrcConversionMatrix_family`, Corollary 3.1), and Example 3.1 conversion matrix over `ZMod 19` (`lrcExampleMatrix`, `isLRCConversionMatrix_lrcExample`). |
| [`LRCFamily.lean`](Papers/arxiv_2308_06802/LRCFamily.lean) | Section III.B, Section III.D & Remark 4.1 explicit multiplicative-coset family of optimal LRCCs with optimal access cost (`lrcCosetConvertibleCode`, `lrcCosetConvertibleCode_isOptimalLRCC_and_costs`, Corollary 3.2; `lrcCosetConvertibleCode_attains_accessCost_lower_bound`, Remark 4.1) and Example 3.1 `[9, 4, 2; 15, 8, 2]` optimal LRCC over `ZMod 19` (`lrcExampleConvertibleCode`). |

Shared paper-independent prerequisites live in
`PaperLib/InformationTheory/Coding/LocallyRepairable/GoodPolynomial.lean` (annihilator
polynomials, good polynomials `IsGoodPoly`, bivariate basis `goodPolyBasis`, block Vandermonde
vanishing, and Tamo–Barg codes `tamoBargCode`) and
`PaperLib/InformationTheory/Coding/LocallyRepairable/Basic.lean` (symbol locality, recoverable
closures, Singleton-type rate and distance bounds, dual-codeword repair sets, and Tamo–Barg code
optimality).

## Formalization Notes

The notes below record discrepancies in the compiled LaTeX source of Xiangliang Kong, *"Locally
Repairable Convertible Codes With Optimal Access Costs"*, `arXiv:2308.06802`
(`main.tex`), together with the corresponding Lean 4 counterexamples
and amended theorem statements formalized in `Papers.arxiv_2308_06802`.

### 1. Disjointness of Parity Locus $C$ from $A$ and $B$ in Lemma 2.3

- **Source location**: `main.tex`, lines 419–430
  (Lemma 2.3) and lines 459–463 (Equation (5) in the proof of Lemma 2.3).
- **Source statement**: For $k \ge 2$, $l < k$, and disjoint $k$-subsets $A, B \subseteq \mathbb{F}_q$
  satisfying $\mathbf{B}^{(l)} = \mathbf{T}\mathbf{A}^{(l)}$ for an invertible $l \times l$ matrix
  $\mathbf{T}$, Lemma 2.3 quantifies over *"any $C = \{c_1, \ldots, c_l\} \subseteq \mathbb{F}_q$"*
  without assuming $C \cap A = \emptyset$ and $C \cap B = \emptyset$. In the proof (Equation (5)),
  the identities $h_{B \cup C \setminus \{b_i\}}(b_i) = h_{B \setminus \{b_i\}}(b_i)\,h_C(b_i)$ and
  $h_{A \cup C \setminus \{a_i\}}(a_i) = h_{A \setminus \{a_i\}}(a_i)\,h_C(a_i)$ (and cancellation of
  $h_C(a_i)$) require $b_i \notin C$ and $a_i \notin C$ (which hold in Corollary 2.1,
  where $A_1, \ldots, A_\zeta, C$ are mutually disjoint).
- **Verified counterexamples (`MDSConstruction.lean`)**:
  - `Papers.arxiv_2308_06802.erratum_lemma_2_3_counterexample_overlap_B`: over `ZMod 5` with
    $k = 2$, $l = 1$, $A = \{1, 2\}$, $B = \{3, 4\}$, $C = \{3\} \subseteq B$, and $\mathbf{T} = (1)$,
    all hypotheses of Lemma 2.3 hold, yet no $2 \times 2$ matrix $\mathbf{M}$ satisfies
    `IsMDSConversionMatrix`.
  - `Papers.arxiv_2308_06802.erratum_lemma_2_3_counterexample_overlap_A`: analogous `ZMod 5`
    counterexample with $C = \{1\} \subseteq A$ (and $B \cap C = \emptyset$).
- **Amended formalization (`MDSConstruction.lean`)**:
  `Papers.arxiv_2308_06802.exists_mdsConversionMatrix` includes the hypotheses
  `Disjoint (Finset.univ.image a) (Finset.univ.image c)` and
  `Disjoint (Finset.univ.image b) (Finset.univ.image c)` (matching Corollary 2.1 and Constructions I
  and II).

### 2. Final Code Length Formula $n^F = (\zeta k + l^F)(r + 1)$ in Section III (Theorems 3.1–3.2 and Corollary 3.2)

- **Source location**: `main.tex`, lines 524, 730,
  759–761 (Theorem 3.1), 807–809 (Theorem 3.2), and 1031–1033
  (Corollary 3.2).
- **Source statement**: The standing notation in Section III (`main.tex:524, 730`) and Corollary 3.2
  (`main.tex:1032`) writes $n^F = (k + l^F)(r + 1)$ (omitting the merge factor $\zeta$ multiplying
  $k$, and Corollary 3.2 also writes unindexed $l(r + 1)$ and $\zeta l r$ for $l^F(r + 1)$ and
  $\zeta l^F r$). By contrast, Construction III (Equation (13), `main.tex:755`) defines
  $\mathcal{C}^F$ by evaluating over $(\bigcup_{s=1}^{\zeta} A_s) \cup C$, which consists of
  $\zeta k + l^F$ pairwise disjoint $(r + 1)$-blocks and therefore has length
  $n^F = (\zeta k + l^F)(r + 1)$ (consistent with Remark 3.1 at $\zeta = 2$ and Example 3.1 where
  $\zeta = 2, k = 2, l^F = 1, r = 2$ gives $n^F = 15$). When $1 \le r$ and $l^F < (\zeta - 1)k$,
  the LRC rate bound $\zeta k r / n^F \le r / (r + 1)$ rules out the existence of any
  $((k + l^F)(r + 1), \zeta k r, r)$-LRC.
- **Verified counterexamples (`LRCMerge.lean`)**:
  - `Papers.arxiv_2308_06802.erratum_section_3_no_lrc_of_literal_nF`: over any nontrivial finite
    alphabet $F$, whenever $1 \le r$ and $l^F < (\zeta - 1)k$, no $((k + l^F)(r + 1), \zeta k r, r)$
    locally repairable code exists.
  - `Papers.arxiv_2308_06802.erratum_section_3_zmod_19_counterexample`: at the parameters
    $q = 19, \zeta = 2, r = 2, k = 2, l^I = l^F = 1$ (satisfying every divisibility and field-size
    hypothesis of Section III), Construction III yields an optimal `[9, 4, 2; 15, 8, 2]` LRCC with
    optimal access cost over `ZMod 19`, whereas no merge-regime `(9, 4, 2; 9, 8, 2)` LRCC exists at
    the literal length $(k + l^F)(r + 1) = 9$.
- **Amended formalization (`LRCMerge.lean`, `LRCFamily.lean`)**:
  `Papers.arxiv_2308_06802.lrcConstructionIII_isOptimalLRCC_and_costs`,
  `Papers.arxiv_2308_06802.lrcConstructionIII_hasOptimalLRCCAccessCost`,
  `Papers.arxiv_2308_06802.lrcConstructionIV_isOptimalLRCC_and_costs`,
  `Papers.arxiv_2308_06802.lrcConstructionIV_hasOptimalLRCCAccessCost`, and
  `Papers.arxiv_2308_06802.lrcCosetConvertibleCode_isOptimalLRCC_and_costs` prove the optimal LRCC
  and access-cost optimality results at the constructed block length
  $n^F = (\zeta k + l^F)(r + 1)$ with write access cost $l^F(r + 1)$ and read access cost
  $\zeta l^F r$.

## Source & Attribution

- **Title**: *Locally Repairable Convertible Codes With Optimal Access Costs*
- **Author(s)**: Xiangliang Kong
- **Copyright**: Copyright © 2024 Xiangliang Kong (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.06802 (`arXiv:2308.06802v1`); DOI: https://doi.org/10.1109/tit.2024.3435346; *IEEE Transactions on Information Theory*, 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
