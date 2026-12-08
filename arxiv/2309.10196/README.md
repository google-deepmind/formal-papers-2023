# On the Minimum Distance, Minimum Weight Codewords, and the Dimension of Projective Reed-Muller Codes

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Sudhir R. Ghorpade and Rati Ludhani, *"On the Minimum Distance, Minimum Weight Codewords, and the Dimension of Projective Reed-Muller Codes"* (`arXiv:2309.10196v2`).

## Formalization Notes

- In Theorem 5.1 (`thm:enum`), the paper comments out an earlier claim that $N_s = \frac{1}{s+1}\binom{q}{s}\binom{m-t}{1}_q$ is always an integer (`main.tex:1185`); indeed for $q = 3, m = 2, t = 1, s = 1$, $N_1 = 3/2 \notin \mathbb{Z}$, whereas the full count $(q^{m+1}-1)\binom{m}{t}_q N_s$ is always an integer (`dvd_prmMinWeightNumerator`, `prmMinWeightCount_pos_eq_div`), giving $156$ for $\mathsf{PRM}_3(4, 2)$ (`joint_nonvacuity_benchmark_zmod3`).
- All modules build cleanly under Lean 4 (`lake build`), pass `lake exe runLinter`, `lake exe module-system`, and `lake exe axioms --module` under standard Lean axioms.

Statement discrepancies and proof notes observed while formalizing Sudhir R. Ghorpade and Rati Ludhani, *"On the Minimum Distance, Minimum Weight Codewords, and the Dimension of Projective Reed-Muller Codes"* (`arXiv:2309.10196v2`, `main.tex`). All main theorem statements of the paper hold under standard reading of the definitions; the items below affect Lemma 3.1, an intermediate bound inside the proof of Theorem 3.2, a minor notation point in the proof of Theorem 4.3, and the fixed-lower-index binomial sums in Sections 2 and 6.

### 1. Lemma 3.1 (`lem:newlem3`, `main.tex:444-456`): divisibility fails for $d \ge q + 1$

- **Compiled claim (`arXiv:2309.10196v2`, `main.tex:444-449`)**:
  > Let $F$ be a nonzero projectively reduced polynomial in $\mathbb{F}_q[X_0, \dots, X_m]_d$. Suppose $L$ is a nonzero homogeneous linear polynomial in $\mathbb{F}_q[X_0, \dots, X_m]$ such that the hyperplane $V(L)$ is contained in $V(F)$. Then $L$ divides $F$.
- **Why the statement and proof (`main.tex:451-456`) do not hold for $d \ge q + 1$**:
  The proof performs a linear change of coordinates sending $L$ to $X_m$ and writes $F = X_m G + R$ with $R \in \mathbb{F}_q[X_0, \dots, X_{m-1}]_d$. However, projective reduction is coordinate-dependent: a monomial such as $X_0 X_1^q$ in $C_q(q + 1, m)$ is projectively reduced in the original coordinates (since the variable $X_1$ is the last variable appearing with positive exponent), yet after substituting $X_m \mapsto -X_0 + X_m'$ its pullback can introduce powers $\ge q$ in $X_1$ alongside nonzero $X_2$ or higher variables, so the remainder $R$ after setting $X_m = 0$ need no longer be projectively reduced in $\mathbb{F}_q[X_0, \dots, X_{m-1}]_d$. Consequently Lemma 2.1 (`lemp3`) does not force $R = 0$.
- **Verified counterexamples (`Papers/arxiv-2309.10196/Errata.lean`)**:
  - `erratum_lem_newlem3_zmod3` ($\mathbb{F}_3$, $m = 2$, $d = 4 = q + 1$): $F = X_1 X_2^3 + X_0 X_1^3 \in C_3(4, 2) \setminus \{0\}$ and $L = X_0 + X_2$ satisfy $V(L) \subseteq V(F)$, yet $L \nmid F$ (since substituting $X_0 \mapsto -X_2$ yields $X_1 X_2^3 - X_2 X_1^3 \ne 0$).
  - `erratum_lem_newlem3_zmod2_three` ($\mathbb{F}_2$, $m = 3$, $d = 3 = q + 1$): $F = X_2 X_3^2 + X_1 X_2^2 \in C_2(3, 3) \setminus \{0\}$ and $L = X_1 + X_3$ satisfy $V(L) \subseteq V(F)$, yet $L \nmid F$.
  - `erratum_lem_newlem3_zmod2_two` ($\mathbb{F}_2$, $m = 2$, $d = 3 = q + 1$): $F = X_1 X_2^2 + X_0 X_1^2 \in C_2(3, 2) \setminus \{0\}$ and $L = X_0 + X_2$ satisfy $V(L) \subseteq V(F)$, yet $L \nmid F$.
- **Adjusted formulations (`Papers/arxiv-2309.10196/MinimumDistance.lean`)**:
  1. **Coordinate hyperplanes** (`dvd_of_projZeroFinset_X_subset`, `dvd_of_projZeroFinset_X_last_subset`): when $L = X_j$, the remainder $R$ obtained by setting $X_j = 0$ *is* projectively reduced, so $V(X_j) \subseteq V(F)$ implies $X_j \mid F$.
  2. **Low degree $d \le q$** (`dvd_of_projZeroFinset_subset_of_le_card`): when $d \le q$, every homogeneous polynomial of degree $d$ is automatically projectively reduced in every coordinate system (`isProjectivelyReduced_of_isHomogeneous_of_le_card`), so $V(L) \subseteq V(F)$ implies $L \mid F$.
  3. **Codeword-level divisibility** (`exists_codeword_eq_mul_of_projZeroFinset_subset`): for arbitrary $d \ge 1$ and arbitrary nonzero linear $L$, $V(L) \subseteq V(F)$ implies there exists $H \in \mathbb{F}_q[X_0, \dots, X_m]_{d-1}$ such that $c_F = c_{LH}$ (equivalently, $F \equiv L H$ modulo the vanishing ideal of $\mathbb{P}^m(\mathbb{F}_q)$).

### 2. Theorem 3.2 (`maxzero`) proof step (`main.tex:529`): $|\Gamma| \le d$ can fail for $d \ge q + 1$

- **Compiled proof step (`arXiv:2309.10196v2`, `main.tex:524-533`)**:
  Letting $\Gamma := \{H \in \widehat{\mathbb{P}^m} : H \subseteq V(F)\}$ for $F \in C_q(d, m) \setminus \{0\}$, the proof writes at line 529:
  > In view of Lemma 3.1 (`lem:newlem3`), we see that $\Gamma$ can contain at most $d$ distinct hyperplanes in $\mathbb{P}^m(\mathbb{F}_q)$.
- **Why this step does not hold**:
  Because `lem:newlem3` fails for $d \ge q + 1$, distinct hyperplanes $H \subseteq V(F)$ need not correspond to linear factors dividing $F$, and $|\Gamma|$ can strictly exceed $d$.
- **Counterexample (`Papers/arxiv-2309.10196/Errata.lean`)**:
  - `erratum_thm_maxzero_gamma_gt_d_zmod3` ($\mathbb{F}_3$, $m = 2$, $d = 4$): the polynomial $G = X_0^2 X_1 X_2 - X_1 X_2^3$ belongs to $C_3(4, 2) \setminus \{0\}$ with $|V(G)| = 13 - 2 = 11$ (only $P_1 = (0:1:1)$ and $P_2 = (0:2:1)$ lie outside $V(G)$), yet $V(G)$ contains $|\Gamma| = 6 > 4$ distinct hyperplanes of $\mathbb{P}^2(\mathbb{F}_3)$, namely $V(X_2)$, $V(X_1)$, $V(X_0 + X_2)$, $V(X_0 + X_1)$, $V(2X_0 + X_2)$, and $V(2X_0 + X_1)$.
- **Resolution in Theorem 3.2 (`Papers/arxiv-2309.10196/MinimumDistance.lean`)**:
  The statement of Theorem 3.2 (`maxzero`) remains completely valid. In our formalization (`card_projZeroFinset_le`, `card_projZeroFinset_lt_of_not_subset_union_hyperplanes`, `exists_hyperplaneFinset_of_card_projZeroFinset_eq`), the Case 2 incidence argument never bounds $|\Gamma|$ by $d$, and the equality characterization (`V(F)` is a union of at most $d$ hyperplanes when $1 \le d \le m(q - 1)$ attains the bound) is proved directly from `card_projZeroFinset_lt_of_not_subset_union_hyperplanes` together with the Delsarte–Goethals–MacWilliams characterization (`ReedMuller.exists_isDgmMinWeightPoly_of_hammingNorm_eq`).

### 3. Minor Proof-Exposition Note in Theorem 4.3 (`prm:charmin`, `main.tex:932`)

- In the converse proof of Theorem 4.3 for the extreme case $d = m(q - 1) + 1$ (`main.tex:919-933`), line 922 establishes $c_F = c_{\omega_0 F_\nu}$ and line 932 concludes *"it is clear from (2.3) that $F$ is as in (4.1)"* rather than $Q := \omega_0 F_\nu$ (with $c_F = c_Q$). Since Theorem 4.3 (`main.tex:893`) only asserts $c = c_Q$, the theorem statement holds verbatim as written (`exists_isPrmMinWeightPoly_of_isMinWeightCodeword` in `MinimumWeight.lean`).

### 4. Fixed-Lower-Index Binomial Sums in Sections 2 and 6 (`main.tex:255, 1601, 1743, 1759, 1854`)

- **Compiled expressions (`arXiv:2309.10196v2`, `main.tex:206-213, 255, 1601, 1743, 1759, 1854`)**:
  Section 2 (`main.tex:206-213`) defines the binomial coefficient $\binom{a}{b}$ to vanish when $b < 0$ and to equal $\frac{a(a-1)\cdots(a-b+1)}{b!}$ when $b \ge 0$ (modeled by `Combinatorics.intChoose`). Under this convention:
  - The right-hand side of `(2.1)` (`eq:dimRM`, `main.tex:255`) and the display for $\rho_q(\nu, m)$ (`main.tex:1743`) write $\sum_{j=0}^{m} (-1)^j \binom{m}{j} \binom{m+\nu-jq}{m}$ with fixed lower index $m \ge 0$. Because the lower index $m$ is nonnegative, terms with $m + \nu - jq < 0$ do not vanish (contrary to the signed lower index $\nu - jq$, which reflects the conditional symmetry `binom2` only when $m + \nu - jq \ge 0$), so the $m$-th finite difference of a degree-$m$ polynomial evaluates identically to $q^m$ for all $\nu \in \mathbb{Z}$.
  - Equation `(6.3)` (`eq:RTdimPRM`, `main.tex:1601`) and the middle sum of `(6.11)` (`eq:deltaq`, `main.tex:1759`) write $\sum_{i=0}^{m} \sum_{j=0}^{i} (-1)^j \binom{i}{j} \binom{i+d-1-jq}{i}$ with fixed lower index $i \ge 0$, which evaluates identically to $\sum_{i=0}^{m} q^i = p_m$ for all $d \in \mathbb{Z}$.
  - In the proof of Proposition 6.5 (`main.tex:1854`), reading $\rho_q$ via `main.tex:1743` contradicts $A(-1, i) = \rho_q(-q + s + 1, i) = 0$ (which relies on the Remark 6.2 convention $\rho_q(k, n) = 0$ for $k < 0$).
- **Verified counterexamples (`Papers/arxiv-2309.10196/Errata.lean`)**:
  - `erratum_rmDim_fixed_lower_eq_pow`: proves the literal sum in `main.tex:255, 1743` equals $q^m$ for all $q, m \in \mathbb{N}$ and $\nu \in \mathbb{Z}$.
  - `erratum_rmDim_fixed_lower_ne_finrank_zmod3`: within the standing assumptions $1 \le m$ and $0 \le \nu \le m(q - 1)$ over $\mathbb{F}_3$, gives $3 \ne 2 = \dim \mathrm{RM}_3(1, 1)$ at $(m, \nu) = (1, 1)$ and $9 \ne 3 = \dim \mathrm{RM}_3(1, 2)$ at $(m, \nu) = (2, 1)$.
  - `erratum_prop65_neg_param_zmod3`: for $q = 3$, $s = 0$, $i = 1$ ($\nu = -2$), proves the literal `main.tex:1743` expression equals $3 \ne 0$, whereas `rmDimFormula 3 (-2) 1 = 0`.
  - `erratum_rtDim_fixed_lower_eq_projCard`: proves the literal double sum in `main.tex:1601, 1759` equals $p_m$ for all $q, m \in \mathbb{N}$ and $d \in \mathbb{Z}$.
  - `erratum_rtDim_fixed_lower_ne_finrank_zmod3`: within the standing assumptions $1 \le m$ and $1 \le d \le m(q - 1) + 1$ over $\mathbb{F}_3$, gives $4 \ne 3 = \dim \mathrm{PRM}_3(2, 1)$ at $(d, m) = (2, 1)$ and $13 \ne 6 = \dim \mathrm{PRM}_3(2, 2)$ at $(d, m) = (2, 2)$.
- **Repairs (`Papers/arxiv-2309.10196/Dimension.lean`)**:
  `rmDimFormula` ($\rho_q$) and `renteriaTapiaGamma` ($\gamma_q$) use the signed lower binomial indices $\nu - jq$ and $d - 1 - jq$, which agree with the truncated fixed-lower-index sums over $0 \le j \le \min(m, \lfloor \nu / q \rfloor)$ and $0 \le j \le \min(i, \lfloor (d - 1) / q \rfloor)$ (`rmDimFormula_eq_truncated_sum`, `renteriaTapiaGamma_eq_truncated`) and match $\dim \mathrm{RM}_q(\nu, m)$ and $\dim \mathrm{PRM}_q(d, m)$ identically.

## Source & Attribution

- **Title**: *On the Minimum Distance, Minimum Weight Codewords, and the Dimension of Projective Reed-Muller Codes*
- **Author(s)**: Sudhir R. Ghorpade, Rati Ludhani
- **Copyright**: Copyright © 2023 Sudhir R. Ghorpade, Rati Ludhani (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.10196 (`arXiv:2309.10196v2`); DOI: https://doi.org/10.3934/amc.2023035; arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, lemmas, propositions, theorems, corollaries, and mathematical remarks across Sections 2–6 and the Appendix of `arXiv:2309.10196v2` are formalized unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s, zero external axioms, and zero conjecture assumptions. Two proof-level discrepancies identified during formalization (compiled Lemma 3.1 `lem:newlem3` for degrees $d \ge q + 1$, and the $|\Gamma| \le d$ bound cited in Theorem 3.2's proof) and the fixed-lower-index binomial expressions in Section 2/6 (`eq:dimRM` RHS, `eq:RTdimPRM`, $\rho_q$, `eq:deltaq`, and $A(-1, i) = 0$) are documented with explicit finite-field counterexamples and adjusted formulations in `## Formalization Notes` and [`Errata.lean`](Papers/arxiv_2309_10196/Errata.lean).

## Module Map

| Module | Paper Section | Contents |
|:--- |:--- |:--- |
| [`Papers/arxiv_2309_10196/`](Papers/arxiv_2309_10196/) | Root export | Re-exports all paper modules under `Papers.arxiv_2309_10196` |
| [`Defs.lean`](Papers/arxiv_2309_10196/Defs.lean) | Section 2 | Projective coordinates `normRep`, $\mathsf{PRM}_q(d, m)$, projective reduction $C_q(d, m)$, evaluation isomorphism `projReducedEvalEquiv` (`lemp3`, `cor:lem1`), saturation (`lemp4`) |
| [`MinimumDistance.lean`](Papers/arxiv_2309_10196/MinimumDistance.lean) | Section 3 | Point-hyperplane incidence, sharp Lemma 3.1 repairs, Theorem 3.2 (`maxzero`) bound & equality union of hyperplanes, Corollary 3.3 (`mindis`), Remark 3.4 |
| [`MinimumWeight.lean`](Papers/arxiv_2309_10196/MinimumWeight.lean) | Section 4 | Lemma 4.1 (`lem:LineLem`), Lemma 4.2 (`lem:Lem-cFcG`), canonical form `prmMinWeightPoly`, Theorem 4.3 (`prm:charmin`) |
| [`EnumerationFibers.lean`](Papers/arxiv_2309_10196/EnumerationFibers.lean) | Section 5 (Part 1) | Support-size factor $q - 1$ (`eq:MphiM`), Lemma 5.2 (`lem:thetaTrick`), $s = 0$ count (`lem:EnumZero-s`), tuple space `EnumTuple`, map `psiMap`, fiber lemmas (`lem:PsiLem1`–`lem:PsiLem4`) |
| [`Enumeration.lean`](Papers/arxiv_2309_10196/Enumeration.lean) | Section 5 (Part 2) | Divisibility `dvd_prmMinWeightNumerator`, Theorem 5.1 (`thm:enum`), Remark 5.8 (`rmk:Nathan`) & bijection with `collinearKSubsets` |
| [`Dimension.lean`](Papers/arxiv_2309_10196/Dimension.lean) | Section 6 | Affine Reed-Muller dimension $\rho_q$, bounded block counts (`lem:SorComb`, `rmk:Nrho`), equivalence of $\alpha_q, \beta_q, \gamma_q, \delta_q$ (`pro:equality`, `newdimformula`, `pro:equalitywithnew`) |
| [`Quercia.lean`](Papers/arxiv_2309_10196/Quercia.lean) | Appendix | Left-bounded integer sequences, shift/transfer operators $T^k, \Delta, L$, Quercia's Proposition ($\alpha_q = \beta_q$) |
| [`Errata.lean`](Papers/arxiv_2309_10196/Errata.lean) | Formalization notes & Benchmark | Counterexamples over $\mathbb{F}_3$ and $\mathbb{F}_2$ to `lem:newlem3`, $|\Gamma| \le d$, and fixed-index binomial sums, plus joint benchmark on $\mathsf{PRM}_3(4, 2)$ |

Shared mathematical infrastructure from `Mathlib`, `TauCeti` (`LinearCode`, `reedMullerCode`), and `PaperLib` (including `ReedMullerDistance`, `ReedMullerWeight`, `ReedMuller.HyperplaneSlice`, `ReedMuller.DgmCharacterization`, `Grassmannian.FiniteCard`, `Projectivization.Subspace`, `GaussianBinomial`, and `BoundedCompositionFormula`) is reused directly on canonical carriers.

## Statement Coverage

| Source Item | Lean Declaration(s) (`Papers.arxiv_2309_10196.*`) |
|:--- |:--- |
| Section 2 setup ($\mathsf{PRM}_q(d, m)$, $C_q(d, m)$, $V(F)$) | `projCard`, `normRep`, `codeword`, `projectiveReedMullerCode`, `projReduce`, `IsProjectivelyReduced`, `projReducedSubmodule`, `projZeroFinset` |
| Lemma 2.1 (`lemp3`) | `projEval_injOn_projReducedSubmodule`, `map_projReducedSubmodule_eq_projectiveReedMullerCode`, `projReducedEvalEquiv` |
| Corollary 2.2 (`cor:lem1`) | `card_projZeroFinset_le_projCard_sub_one` |
| Lemma 2.3 (`lemp4`) | `lagrangeHomogPoly`, `projectiveReedMullerCode_eq_top_of_ge`, `projectiveReedMullerCode_eq_of_ge` |
| Section 3 incidence counts | `card_projHyperplaneFinset`, `card_projHyperplaneFinset_mem`, `card_projHyperplaneFinset_mem_pair` |
| Lemma 3.1 (`lem:newlem3`, repaired) | `dvd_of_projZeroFinset_X_subset`, `dvd_of_projZeroFinset_subset_of_le_card`, `exists_codeword_eq_mul_of_projZeroFinset_subset` (counterexamples in `Errata.lean`) |
| Theorem 3.2 (`maxzero`) & Claim | `card_projZeroFinset_inter_hyperplane_le`, `card_projZeroFinset_le`, `card_projZeroFinset_le_ceil`, `exists_hyperplanes_of_card_projZeroFinset_eq`, `projZeroFinset_card_le_and_eq_union_hyperplanes` |
| Corollary 3.3 (`mindis`) | `projMinWeightPoly`, `hammingMinDist_projectiveReedMullerCode_eq_minDistFormula`, `hammingMinDist_projectiveReedMullerCode`, `hammingNorm_codeword_projMinWeightPoly_eq_hammingMinDist` |
| Remark 3.4 | `exists_linearForm_mem_and_notMem`, `exists_prod_linearForm_projZeroFinset_eq_erase` |
| Lemma 4.1 (`lem:LineLem`) | `exists_homog1_mem_notMem_explicit` |
| Lemma 4.2 (`lem:Lem-cFcG`) | `projZeroFinset_eq_iff_codewordSupport_eq_and_exists_smul` |
| Theorem 4.3 (`prm:charmin`) | `prmMinWeightPoly`, `IsPrmMinWeightPoly`, `isMinWeightCodeword_of_isPrmMinWeightPoly`, `exists_isPrmMinWeightPoly_of_isMinWeightCodeword`, `isMinWeightCodeword_projectiveReedMullerCode_iff` |
| Eq. (5.2) (`eq:MphiM`) | `minWeightCodewords`, `minWeightSupports`, `card_minWeightCodewords_eq_sub_one_mul_card_minWeightSupports` |
| Lemma 5.2 (`lem:thetaTrick`) | `surjective_eval_of_linearIndependent` |
| Lemma 5.3 (`lem:EnumZero-s`) | `card_minWeightCodewords_of_s_eq_zero` |
| Lemmas 5.4–5.7 (`lem:PsiLem1`–`4`) | `EnumTuple`, `psiMap`, `natCard_enumTuple`, `psi_fst_eq_of_eq`, `psi_set_eq_of_eq`, `natCard_psiMap_fiber_Lnext`, `natCard_psiMap_fiber` |
| Theorem 5.1 (`thm:enum`) | `prmMinWeightCount`, `dvd_prmMinWeightNumerator`, `card_minWeightCodewords_eq`, `card_minWeightCodewords_eq_rat` |
| Remark 5.8 (`rmk:Nathan`) | `dvd_sub_one_mul_sub_one`, `prmMinWeightCount_pos_eq_div`, `prmMinWeightCount_pos`, `card_minWeightCodewords_of_sub_one_rat`, `collinearKSubsets`, `card_collinearKSubsets`, `card_minWeightCodewords_eq_sub_one_mul_card_collinearKSubsets` |
| Lemma 6.1, Remark 6.2, Proposition 6.3 (`lem:SorComb`, `rmk:Nrho`, `pro:equality`) | `boundedBlockCount`, `boundedBlockCount_eq_sum`, `boundedBlockCount_eq_rmDimFormula_sub`, `rmDimFormula_eq_min`, `sorensenAlpha_eq_mercierRollandBeta` |
| Theorem 6.4, Proposition 6.5 (`newdimformula`, `pro:equalitywithnew`) | `projReducedBasis`, `finrank_projectiveReedMullerCode_eq_renteriaTapiaGamma`, `sorensenAlpha_eq_renteriaTapiaGamma`, `finrank_projectiveReedMullerCode_eq_all_four_formulas` |
| Appendix (Quercia's Proposition) | `LeftBoundedSeq`, `transferPow`, `deltaOp`, `querciaOp`, `quercia_sorensenAlpha_eq_mercierRollandBeta` |
