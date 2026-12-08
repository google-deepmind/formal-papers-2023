# Formalization of *A short note on cospectral and integral chain graphs for Seidel matrix* (`arXiv:2308.00340v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A short note on cospectral and integral chain graphs for Seidel matrix*
- **Author(s)**: Santanu Mandal
- **Copyright**: Copyright © 2023 Santanu Mandal (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.00340 (`arXiv:2308.00340v1`, `arXiv:2308.00340`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization translates the definitions, constructions, sound lemmas, theorems, examples,
and tabulated spectra of `arXiv:2308.00340v1` (`main.tex`) inside
`namespace Papers.arxiv_2308_00340` on canonical `SimpleGraph` and `Matrix` carriers under
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms,
zero external megatheorems, and zero unproved conjecture or preprint hypotheses — while
formally disproving the negative switching-class claim in Corollary 3.7
as well as documenting counterexamples or repairs to three additional statements (`Remark 2.3`,
`Remark 3.2`, and `Corollary 3.3`) in [Formalization Notes](#formalization-notes). Both cited
spectral results in Section 1 — the Mandal–Mehatari theorem that no finite threshold graph has
precisely three distinct Seidel eigenvalues and the Mandal–Mehatari–Das `-1` multiplicity formula
and quotient multiplicity bound for chain graphs — are proved directly from equitable-partition
and eigenspace recurrences under standard Lean axioms.

## Module Map

- [`Papers/arxiv_2308_00340/`](Papers/arxiv_2308_00340/): top-level umbrella module exporting
  the formalization.
- [`Defs.lean`](Papers/arxiv_2308_00340/Defs.lean): binary-string chain graphs `chainGraph s t`, canonical bridges to
  `SimpleGraph.IsChainGraph` and `completeBipartiteGraph`, Seidel cospectrality, Seidel switching
  equivalence up to graph isomorphism, Seidel integrality, switching-class regularity, distinct
  Seidel eigenvalue counts, and extremal-eigenvalue root characterizations.
- [`Quotient.lean`](Papers/arxiv_2308_00340/Quotient.lean): the $2k \times 2k$ Seidel equitable quotient matrix
  `chainQuotient s t`, characteristic polynomial reduction, real splitting, equality of algebraic
  and geometric multiplicities via the symmetrized equitable quotient, and universal $k = 2$ Seidel
  characteristic polynomial formulas.
- [`ChainSpectral.lean`](Papers/arxiv_2308_00340/ChainSpectral.lean): proof that no finite threshold graph has precisely
  three distinct Seidel eigenvalues (`distinctSeidelEigenvalues_ne_three_of_isThresholdGraph`), its
  switching-class regularity corollary, the diamond-graph benchmark, the exact $-1$ Seidel
  multiplicity formula $n - 2k + 1$ (`count_neg_one_charpoly_seidelMatrix_chainGraph`), and the
  quotient multiplicity bound $\le 2$ (`count_roots_charpoly_chainQuotient_le_two`) with sharpness
  on $0 1^2 0^2 1$.
- [`CospectralFamilies.lean`](Papers/arxiv_2308_00340/CospectralFamilies.lean): the Lint–Seidel equiangular line
  construction (`exists_isEquiangular_of_seidelMatrix`), switching-inequivalence of
  $0 1^{a_1} 0^{a_1} 1^{b_1}$ and $0 1^{a_2} 0^{a_2} 1^{b_2}$ ($a_1 \ne a_2$), the Seidel-cospectral
  switching-inequivalent family $0 1^m 0^m 1^{2m+r}$ and $0 1^{2m} 0^{2m} 1^r$ ($2m = 3(r + 1)$, $r$
  odd), spectral radius and simple least eigenvalue formulas, resulting equiangular line systems in
  $\mathbb{R}^{4m+r}$, and all ten explicit pairs in Table 1 ($n = 14, 28, \dots, 140$).
- [`IntegralFamilies.lean`](Papers/arxiv_2308_00340/IntegralFamilies.lean): Seidel integrality and $(3s)$-regular switching
  of $0^s 1^{2s} 0^{2s} 1^s$, discriminant-square Seidel integrality and minimum Seidel eigenvalue
  of $0 1^m 0^m 1^{n - 2m - 1}$ across all parametric and sporadic families, Seidel integrality of
  the cospectral family, all twenty concrete graph entries of Table 2, and the spectral and
  switching analysis of $0 1^5 0^5 1^4$ alongside $(2r)$-regular switching on
  $0 1^r 0^r 1^{r - 1}$.

## Formalization Notes

Source: Santanu Mandal, *"A short note on cospectral and integral chain graphs for Seidel matrix"*,
`arXiv:2308.00340v1` (`main.tex`).

All counterexamples below are proved on canonical `SimpleGraph` and `Matrix` carriers under the
paper's standing assumptions on binary-string chain graphs ($k \ge 1$ and positive block sizes
$s_i, t_i \ge 1$).

1. **Section 2, Remark 2.3 (`main.tex:173-175`) — global vs. ansatz-restricted four-eigenvalue
   remark.**
   Following Theorem 2.2 (`main.tex:148-152`), Remark 2.3 states: *"This classifies
   the chain graphs with exactly four distinct Seidel eigenvalues."* Within the two-parameter
   cospectral ansatz $b_1 = 0 1^m 0^m 1^{2m+r}$ and $b_2 = 0 1^{2m} 0^{2m} 1^r$ ($m, r \ge 1$), the
   relation $2m = 3(r + 1)$ (with $r$ odd) is indeed necessary and sufficient for Seidel
   cospectrality (`Papers.arxiv_2308_00340.areSeidelCospectral_th1_iff`), and both graphs have
   exactly four distinct Seidel eigenvalues (`Papers.arxiv_2308_00340.distinctSeidelEigenvalues_th1_left`,
   `Papers.arxiv_2308_00340.distinctSeidelEigenvalues_th1_right`). Read over all binary-string
   chain graphs, however, every graph satisfying $2m = 3(r + 1)$ has vertex count
   $4m + r + 1 = 7(r + 1)$ divisible by $14$, whereas the $31$-vertex chain graph $0 1^3 0^3 1^{24}$
   (`chainGraph ![1, 3] ![3, 24]`, listed in Row 2 of Table 2 on `main.tex:313`) has Seidel
   eigenvalues $-1^{28}, -6, 5, 29$ and hence four distinct Seidel eigenvalues while $14 \nmid 31$
   (`Papers.arxiv_2308_00340.distinctSeidelEigenvalues_counterexample_one_three_three_twentyfour`,
   and full standing-hypothesis/non-isomorphism witness
   `Papers.arxiv_2308_00340.not_iso_th1_counterexample_one_three_three_twentyfour`).

2. **Section 3, Remark 3.2 (`main.tex:236-238`) — converse of the $(3s)$-regular three-eigenvalue
   classification.**
   Remark 3.2 states: *"Theorem 3.1 classifies the chain graphs with exactly three distinct
   (rational) Seidel eigenvalues such that its switching class contains a regular graph of valency
   $3s$."* Every graph $0^s 1^{2s} 0^{2s} 1^s$ ($s \ge 1$) in Theorem 3.1 indeed has
   exactly three distinct rational Seidel eigenvalues
   (`Papers.arxiv_2308_00340.distinctSeidelEigenvalues_s_twoS_twoS_s`) and switches on $2s$
   vertices (`middleHalfSwitchFinset s`) to a $(3s)$-regular graph
   (`Papers.arxiv_2308_00340.isRegularOfDegree_three_mul_switch_s_twoS_twoS_s`). Conversely, every
   graph of the form $0^s 1^{2s} 0^{2s} 1^s$ has order $6s$, whereas the $9$-vertex chain graph
   $0 1^3 0^3 1^2$ (`chainGraph ![1, 3] ![3, 2]`, listed in Row 1 of Table 2 on `main.tex:311`) also
   has positive block sizes, three distinct rational Seidel eigenvalues ($-1^6, -4, 5^2$), and a
   $6$-regular ($3 \cdot 2$) graph in its switching class while not being isomorphic to
   $0^s 1^{2s} 0^{2s} 1^s$ for any $s \in \mathbb{N}$
   (`Papers.arxiv_2308_00340.counterexample_remark_th2_classify`).

3. **Section 3, Corollary 3.3 (`main.tex:239-241`) — multiplicity of $\lambda_{\min} = -(2s + 1)$ in
   $0^s 1^{2s} 0^{2s} 1^s$.**
   Corollary 3.3 states: *"For the chain graph $0^s 1^{2s} 0^{2s} 1^s$, $\lambda_{\min} = -(2s + 1)$
   with multiplicity $2$."* As shown in the eigenvalue list of Theorem 3.1 (`main.tex:233`,
   $-1^{6s-3}, -2s - 1, 4s - 1, 4s - 1$) and Table 2 (`main.tex:311-330`), for every $s \ge 1$ the
   minimum Seidel eigenvalue is indeed $\lambda_{\min} = -(2s + 1)$
   (`Papers.arxiv_2308_00340.minEigenvalue_s_twoS_twoS_s`), but its algebraic multiplicity is $1$
   (`Papers.arxiv_2308_00340.count_minEigenvalue_s_twoS_twoS_s`), whereas the largest Seidel
   eigenvalue $4s - 1$ has multiplicity $2$
   (`Papers.arxiv_2308_00340.count_maxEigenvalue_s_twoS_twoS_s`). The concrete disproof at $s = 1$
   ($0 1^2 0^2 1$, spectrum $-1^3, -3, 3^2$) is given in
   `Papers.arxiv_2308_00340.counterexample_cor_mult_two_s_one`.

4. **Section 3, Corollary 3.7 (`main.tex:336-339`; also referenced in Abstract `main.tex:55`
   and Subsection 1.2 `main.tex:77`) — existence of a $10$-regular graph in the switching class of
   $0 1^5 0^5 1^4$.**
   Corollary 3.7 considers the $15$-vertex chain graph $G = 0 1^5 0^5 1^4$
   (`chainGraph ![1, 5] ![5, 4]`), states that its Seidel eigenvalues are $-1^{12}, -6, 9^2$ and
   that switching on $7$ vertices ($2$ from $1^5$, $3$ from $0^5$, and $2$ from $1^4$) produces a
   $\{7, 8\}$-biregular graph, and concludes that the switching class of $G$ contains no regular
   graph (proposing $G$ as a counterexample to Question 1 of Greaves). The order $15$
   (`Papers.arxiv_2308_00340.card_cor4`), exact Seidel spectrum $-1^{12}, -6, 9^2$ with three
   distinct rational eigenvalues (`Papers.arxiv_2308_00340.charpoly_cor4`,
   `Papers.arxiv_2308_00340.isSeidelIntegral_cor4`,
   `Papers.arxiv_2308_00340.distinctSeidelEigenvalues_cor4`), and $\{7, 8\}$-biregularity of the
   specified $7$-vertex switching (`Papers.arxiv_2308_00340.biregularSevenSwitchFinset`,
   `Papers.arxiv_2308_00340.degree_seidelSwitch_biregularSevenSwitchFinset`,
   `Papers.arxiv_2308_00340.exists_degree_seven_and_eight_cor4`) all hold. However, switching
   $0 1^5 0^5 1^4$ on the $6$-vertex union of its first two blocks ($1$ vertex from $0^1$ and all
   $5$ vertices from $1^5$, `firstTwoBlocksSwitchFinset 5`) yields a $10$-regular graph
   (`Papers.arxiv_2308_00340.isRegularOfDegree_ten_switch_cor4`,
   `Papers.arxiv_2308_00340.counterexample_cor4_hasRegularInSwitchingClass`,
   `Papers.arxiv_2308_00340.disproof_cor4_no_regular_switching`, and the joint
   standing-hypothesis disproof `Papers.arxiv_2308_00340.cor4_standing_hypotheses_and_refutation`),
   corresponding to the simple Seidel eigenvalue $n - 1 - 2d = 14 - 20 = -6$. Thus $G$ does not
   provide a counterexample to Question 1 of Greaves. More generally, for
   every $r \ge 2$, switching $0 1^r 0^r 1^{r - 1}$ on the union of its first two blocks ($r + 1$
   vertices) yields a $(2r)$-regular graph
   (`Papers.arxiv_2308_00340.isRegularOfDegree_two_mul_switch_one_r_r_pred`). No downstream
   theorems or corollaries in `arXiv:2308.00340v1` depend on Corollary 3.7 (Corollary 3.7 is the
   concluding corollary of Section 3; all valid spectral and `{7, 8}`-biregular switching claims
   of Corollary 3.7 itself and all preceding results in Sections 1–3 are formalized).
