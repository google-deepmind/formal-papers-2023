# Two-Dimensional $Z$-Complementary Array Quads with Low Column Sequence PMEPRs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Authors**: Shibsankar Das, Adrish Banerjee, and Udaya Parampalli
- **Title**: *Two-Dimensional $Z$-Complementary Array Quads with Low Column Sequence PMEPRs*
- **Source**: `arXiv:2308.06690v1` (<https://arxiv.org/abs/2308.06690>)

All definitions, propositions, lemmas, examples, and theorems from the paper are formalized under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside
`namespace Papers.arxiv_2308_06690`, building directly on the canonical 1D sequence carriers in
`PaperLib.InformationTheory.GolayComplementary.Basic` and
`PaperLib.InformationTheory.ComplementaryCode.CrossZComplementary`.

## Mathematical Scope

This formalization covers Sections II, III, and IV of `arXiv:2308.06690v1`, including all
definitions, theorems, propositions, remarks, examples, tables, and correlation/PMEPR figures,
together with parametric infinite-family constructions of the cited seed 1D-GCPs and 1D-ZCPs:

1. **Background and Signal Model (Section II)**:
   - $q$-PSK phase modulation $\xi_q = \exp(-2\pi i / q)$ mapping $\mathbb{Z}_q$-valued 1D
     sequences and 2D arrays to unimodular complex sequences and arrays (`qpskRoot`,
     `qpskModulate1D`, `qpskModulate2D`, `IsUnimodular2D`, `IsQaryArray`), bridged to canonical
     `InformationTheory.GolayComplementary.IsConstantUnitNorm` and `IsQarySequence`.
   - 1D and 2D aperiodic cross-correlation and auto-correlation functions (reusing
     `InformationTheory.GolayComplementary.aperiodicCrossCorr` / `aperiodicAutoCorr` and defining
     2D `aperiodicCrossCorr2D` / `aperiodicAutoCorr2D`), 1D Golay complementary pairs (reusing
     `InformationTheory.GolayComplementary.IsGolayComplementaryPair`), admissible binary and
     four-phase Golay sequence lengths (`IsBinaryGolayLength`, `IsComplexGolayLength`), 1D
     $Z$-complementary pairs (reusing `InformationTheory.IsZComplementaryPair`, bridged via
     `isZComplementaryPair_iff_golay` and `isZComplementaryPair_self_iff_golay`), and 2D
     $Z$-complementary array quads (`Is2DZCAQ`, Definition 3).
   - Multi-carrier CDMA column sequence OFDM signal, instantaneous envelope power ratio
     $\mathrm{IEPR}_{\mathbf{X}_k}(t)$, and peak-to-mean envelope power ratio
     $\mathrm{PMEPR}(\mathbf{X}_k)$ on canonical
     `InformationTheory.GolayComplementary.ofdmEnvelope` and `pmepr` for arbitrary carrier
     frequency $f_0$ and subcarrier spacing $\Delta f$ (`colSeq`, `iepr`,
     `pmepr_eq_sSup_iepr_Icc`, `pmepr_eq_pmepr_zero_one`).
   - Conjugate-reversal $\tilde{\mathbf{x}}$ (`conjRev`) and 1D/2D Laurent generating polynomials
     (`genPoly1D`, `genPolyConj1D`, `aperiodicAutoCorrPoly1D`, `genPoly2D`, `genPolyConj2D`,
     `aperiodicAutoCorrPoly2D`) together with their product identities
     $x(z) x^*(z^{-1}) = \rho_{\mathbf{x}}(z)$ and
     $X(z_1, z_2) X^*(z_1^{-1}, z_2^{-1}) = \rho_{\mathbf{X}}(z_1, z_2)$, plus the repaired
     positive-exponent ZCP polynomial identity and counterexample to the literal $z^{-\tau}$ sign
     in Eq. (10) (`counterexample_zcp_genPoly_neg_exp`; see `## Formalization Notes`).

2. **Outer-Product Construction of 2D-ZCAQs (Section III)**:
   - Outer-product construction of four $L \times N$ arrays
     $\mathbf{X}_1 = \mathbf{a}^T \cdot \mathbf{x}$,
     $\mathbf{X}_2 = \mathbf{b}^T \cdot \mathbf{y}$,
     $\mathbf{X}_3 = -\mathbf{a}^T \cdot \tilde{\mathbf{y}}$, and
     $\mathbf{X}_4 = \mathbf{b}^T \cdot \tilde{\mathbf{x}}$ from a length-$N$ 1D-GCP
     $(\mathbf{x}, \mathbf{y})$ and a 1D $(L, Z)$-ZCP $(\mathbf{a}, \mathbf{b})$
     (`outerProdArray`, `constructedArray1`, `constructedArray2`, `constructedArray3`,
     `constructedArray4`).
   - **Theorem 1** (`theore_2_2D_ZCAQ`) and its $z$-domain identity
     (`sum_aperiodicAutoCorrPoly2D_constructedArrays`, with counterexample
     `counterexample_zcaq_genPoly_neg_exp` to the literal $z_1^{-\tau_1}$ sign in Eq. (14)): the
     four constructed $L \times N$ arrays form a 2D-ZCAQ with array size $L \times N$ and 2D-ZCZ
     width $Z \times N$.
   - **Remark 1 and Table I** (`even_of_isGolayComplementaryPair_isQarySequence`,
     `isQaryArray_constructedArrays_lcm`, `table1_proposed_binary_gcp`,
     `table1_proposed_complex_gcp`): any $q_0$-phase length-$N \ge 2$ 1D-GCP automatically has
     even $q_0$, and the constructed 2D-ZCAQ has $q = \mathrm{lcm}(q_0, q_1)$ phases.
   - **Example 1 and Figure 1** (`is2DZCAQ_example1`, `example1Arrays_transpose_entries`,
     `example1Arrays_pairwise_ne`, `example1_sum_aperiodicAutoCorr2D_outOfZone`): explicit
     certification of the $7 \times 3$ four-phase 2D-ZCAQ with 2D-ZCZ width $4 \times 3$, all
     four displayed matrices, and its 2D-AACF sum profile.

3. **Column Sequence PMEPR Upper Bounds, Examples, and Parametric Seed Families (Section IV)**:
   - General sequence-pair autocorrelation PMEPR bound (`pmepr_any_pair`, Eq. (15)) for arbitrary
     $(f_0, \Delta f)$.
   - Column sequence IEPR and PMEPR invariance across all columns of $\mathbf{X}_1, \mathbf{X}_2,
     \mathbf{X}_3, \mathbf{X}_4$ (`iepr_colSeq_constructedArrays`,
     `pmepr_colSeq_constructedArrays`).
   - **Theorem 2 and Remark 2** (`th_PMEPR`, `th_PMEPR_zcz`, Eqs. (16)–(20)):
     $$\mathrm{PMEPR}(X_{m,j}^T) \le 2 + \frac{2}{L} \sum_{\tau=1}^{L-1}
       \lvert \rho_{\mathbf{a}}(\tau) + \rho_{\mathbf{b}}(\tau) \rvert
       = 2 + \frac{2}{L} \sum_{\tau=Z}^{L-1}
       \lvert \rho_{\mathbf{a}}(\tau) + \rho_{\mathbf{b}}(\tau) \rvert.$$
   - **Proposition 1, Example 2, and Figures 2–3** (`IsLiuParampalliGuanZCP`, `prop_pmepr_3_33`,
     `isLiuParampalliGuanZCP_example2AB`, `is2DZCAQ_example2`,
     `example2_sum_aperiodicAutoCorr2D_profile`, `example2_column_pmepr_bound`,
     `exists_isLiuParampalliGuanZCP`, `exists_prop_pmepr_3_33_zcaq`): exact rational column
     sequence PMEPR upper bound $2 + 4/3 = 10/3$ (rounded as $\approx 3.33$ in the paper) for
     Liu–Parampalli–Guan [9, Th. 3] seed ZCPs with $L = 2^{n+1} + 2^n$ and $Z = 2^{n+1}$,
     proved for all $n \in \mathbb{N}$ and certified on the $24 \times 32$ binary 2D-ZCAQ of
     Example 2.
   - **Proposition 2, Example 3, and Figures 4–5** (`IsAdhikaryEtAlZCP`, `prop_pmepr_4`,
     `isAdhikaryEtAlZCP_example3AB`, `is2DZCAQ_example3`,
     `example3_sum_aperiodicAutoCorr2D_outOfZone`, `example3_column_pmepr_bound`,
     `exists_isAdhikaryEtAlZCP_of_binary_gcp`, `exists_isAdhikaryEtAlZCP_two_pow`,
     `exists_prop_pmepr_4_zcaq`): column sequence PMEPR upper bound $< 4$ for Adhikary et al. [14]
     seed ZCPs with $L = 2N_0 + 2$ and $Z = 3N_0/2 + 1$ ($N_0 = 2M$), proved for all binary GCP
     lengths $M$ (in particular $M = 2^k$) and certified on the $18 \times 26$ binary 2D-ZCAQ of
     Example 3.
   - **Proposition 3 and Parametric Xie–Sun Family** (`IsXieSunZCP`, `prop_pmepr_3_714`,
     `isXieSunZCP_zero`, `xieSun0_2DZCAQ_and_column_pmepr_bound`, `exists_isXieSunZCP`,
     `exists_prop_pmepr_3_714_zcaq`): exact rational column sequence PMEPR upper bound
     $2 + 12/7 = 26/7$ (rounded as $\approx 3.714$ in the paper) for Xie–Sun [13, Th. 1] seed
     ZCPs with $L = 2^{n+3} + 2^{n+2} + 2^{n+1}$ and $Z = 2^{n+3}$, proved for all
     $n \in \mathbb{N}$ and certified on an explicit binary $(14, 8)$-ZCP ($n = 0$).

Note on numerical plot values in Examples 2–3: the decimal maxima reported from Figs. 3 and 5
(`3.197`/`2.851` in Example 2 and `2.797`/`2.706` in Example 3) are discrete-grid plot samples
rather than exact continuous-time suprema, while the analytical upper bounds of Propositions 1–3
($2 + 4/3$, $< 4$, and $2 + 12/7$) are proved in full for continuous time $t$ and arbitrary
$(f_0, \Delta f)$. See `## Formalization Notes` for the verified $z^{-\tau}$ vs. $z^{+\tau}$
exponent-sign adjustment in Eqs. (10), (13), and (14) and the exact rational bounds in
Propositions 1 and 3.

## Section-to-Module Mapping

| Paper Section / Item | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section II-A: 1D/2D Correlations, 1D-GCPs, 1D-ZCPs, Definition 3 (2D-ZCAQ) | `Papers/arxiv_2308_06690/Preliminaries.lean` | `qpskRoot`, `qpskModulate1D`, `qpskModulate2D`, `IsUnimodular2D`, `IsQaryArray`, `isZComplementaryPair_iff_golay`, `aperiodicCrossCorr2D`, `aperiodicAutoCorr2D`, `IsBinaryGolayLength`, `IsComplexGolayLength`, `Is2DZCAQ` |
| Section II-B: MC-CDMA Column Sequence OFDM Signal, IEPR, and PMEPR | `Papers/arxiv_2308_06690/Preliminaries.lean` | `colSeq`, `iepr`, `pmepr_eq_sSup_iepr_Icc`, `iepr_eq_iepr_zero_one`, `pmepr_eq_pmepr_zero_one` |
| Section II-C: 1D and 2D Generating Polynomials & Eq. (10) Counterexample | `Papers/arxiv_2308_06690/Preliminaries.lean` | `conjRev`, `genPoly1D`, `genPolyConj1D`, `aperiodicAutoCorrPoly1D`, `aperiodicAutoCorrPoly1D_eq_mul`, `aperiodicAutoCorrPoly1D_add_of_isZCP`, `counterexample_zcp_genPoly_neg_exp`, `genPoly2D`, `genPolyConj2D`, `aperiodicAutoCorrPoly2D`, `aperiodicAutoCorrPoly2D_eq_mul` |
| Section III: Outer-Product Construction, Theorem 1, Remark 1, Example 1, Figure 1 | `Papers/arxiv_2308_06690/Construction.lean` | `outerProdArray`, `constructedArray1`, `constructedArray2`, `constructedArray3`, `constructedArray4`, `sum_aperiodicAutoCorr2D_constructedArrays`, `sum_aperiodicAutoCorrPoly2D_constructedArrays`, `counterexample_zcaq_genPoly_neg_exp`, `theore_2_2D_ZCAQ`, `even_of_isGolayComplementaryPair_isQarySequence`, `isQaryArray_constructedArrays_lcm`, `is2DZCAQ_example1`, `example1Arrays_transpose_entries`, `example1_sum_aperiodicAutoCorr2D_outOfZone` |
| Section IV: Eq. (15), Theorem 2, Remark 2, Propositions 1–3 | `Papers/arxiv_2308_06690/ColumnPMEPR.lean` | `pmepr_any_pair`, `iepr_colSeq_constructedArrays`, `pmepr_colSeq_constructedArrays`, `th_PMEPR`, `th_PMEPR_zcz`, `IsLiuParampalliGuanZCP`, `prop_pmepr_3_33`, `IsAdhikaryEtAlZCP`, `prop_pmepr_4`, `IsXieSunZCP`, `prop_pmepr_3_714` |
| Table I, Examples 2–3, Figures 2–5, Concrete Seed Witnesses | `Papers/arxiv_2308_06690/SeedExamples.lean` | `table1_proposed_binary_gcp`, `table1_proposed_complex_gcp`, `isLiuParampalliGuanZCP_example2AB`, `isGolayComplementaryPair_example2XY`, `is2DZCAQ_example2`, `example2_sum_aperiodicAutoCorr2D_profile`, `example2_column_pmepr_bound`, `isAdhikaryEtAlZCP_example3AB`, `isGolayComplementaryPair_example3XY`, `is2DZCAQ_example3`, `example3_sum_aperiodicAutoCorr2D_outOfZone`, `example3_column_pmepr_bound`, `isXieSunZCP_zero`, `xieSun0_2DZCAQ_and_column_pmepr_bound` |
| Parametric Infinite-Family Seed Constructions (Propositions 1–3) | `Papers/arxiv_2308_06690/SeedFamilies.lean` | `exists_binary_golayComplementaryPair_two_pow`, `isLiuParampalliGuanZCP_of_gcp`, `exists_isLiuParampalliGuanZCP`, `exists_prop_pmepr_3_33_zcaq`, `exists_isAdhikaryEtAlZCP_of_binary_gcp`, `exists_isAdhikaryEtAlZCP_two_pow`, `exists_prop_pmepr_4_zcaq`, `exists_isXieSunZCP`, `exists_prop_pmepr_3_714_zcaq` |

## Formalization Notes

1. **Exponent sign in the $z$-domain ZCP and 2D-ZCAQ autocorrelation polynomial identities**
   (Section II-C, Eq. (10), and Section III, proof of Theorem 1, Eqs. (13)–(14),
   `arXiv:2308.06690v1`):

   - **Literal paper statement**: With the generating polynomial
     $x(z) = \sum_{j=0}^{N-1} x_j z^{-j}$ (Section II-C, Eq. (8) in 1D form), 1D aperiodic
     autocorrelation $\rho_{\mathbf{x}}(\tau) = \sum_{j=0}^{N-1-\tau} x_j x_{j+\tau}^*$
     (Section II-A, Eq. (2)), and $\rho_{\mathbf{x}}(z) = x(z) \cdot x^*(z^{-1})$ (Section II-C,
     Eq. (9) in 1D form), Eq. (10) writes
     $$\rho_{\mathbf{x}}(z) + \rho_{\mathbf{y}}(z) =
       2N + \sum_{Z \le |\tau| < N} (\rho_{\mathbf{x}}(\tau) + \rho_{\mathbf{y}}(\tau)) z^{-\tau},$$
     and the proof of Theorem 1 repeats this $z^{-\tau}$ sign in Eq. (13) and Eq. (14) (with
     $z_1^{-\tau_1}$).
   - **Note**: Expanding $x(z) x^*(z^{-1}) = \sum_{j,k} x_j x_k^* z^{k - j}$ places
     $\rho_{\mathbf{x}}(\tau)$ as the coefficient of $z^{+\tau}$ rather than $z^{-\tau}$. For
     real-valued (e.g., binary) sequences, $\rho_{\mathbf{x}}(-\tau) = \rho_{\mathbf{x}}(\tau)$ so
     the two sums coincide (`Papers.arxiv_2308_06690.aperiodicAutoCorrPoly1D_add_neg_exp_of_real`),
     but for general non-real polyphase (e.g., $4$-phase) ZCPs the literal $z^{-\tau}$ form fails
     when $\rho_{\mathbf{x}}(\tau) + \rho_{\mathbf{y}}(\tau)$ has a nonzero imaginary part.
   - **Formal counterexamples (standard Lean axioms)**:
     - `Papers.arxiv_2308_06690.counterexample_zcp_genPoly_neg_exp`
       (`Papers/arxiv_2308_06690/Preliminaries.lean`): witnesses the $4$-phase $(4, 2)$-ZCP
       $\mathbf{a} = [1, 1, i, i]$, $\mathbf{b} = [1, -1, i, -i]$ at $z = 2$, where
       $a(z) a^*(z^{-1}) + b(z) b^*(z^{-1}) = 8 - 15i \ne 8 + 15i$.
     - `Papers.arxiv_2308_06690.counterexample_zcaq_genPoly_neg_exp`
       (`Papers/arxiv_2308_06690/Construction.lean`): pairs this $4$-phase $(4, 2)$-ZCP with the
       binary length-$2$ GCP $(\mathbf{x}, \mathbf{y}) = ([1, 1], [1, -1])$ at $(z_1, z_2) = (2, 1)$
       to refute the literal $z_1^{-\tau_1}$ sign in Eq. (14).
   - **Repair and downstream impact**: Replacing $z^{-\tau}$ by $z^{+\tau}$ (and $z_1^{-\tau_1}$ by
     $z_1^{+\tau_1}$) restores the exact identities for all complex unimodular ZCPs and GCPs
     (`Papers.arxiv_2308_06690.aperiodicAutoCorrPoly1D_add_of_isZCP`,
     `Papers.arxiv_2308_06690.sum_aperiodicAutoCorrPoly2D_constructedArrays`), and Theorem 1
     (`Papers.arxiv_2308_06690.theore_2_2D_ZCAQ`) and all downstream results in Sections III–IV
     hold unconditionally as stated.

2. **Exact rational upper bounds in Propositions 1 and 3** (Section IV, Eqs. (22) and (28),
   `arXiv:2308.06690v1`):

   - In Proposition 1, the proof derives the exact upper bound $2 + \frac{4}{3} = \frac{10}{3}$
     in Eq. (22) and rounds it to $3.33$ in the statement prose; because $3.33 < \frac{10}{3}$,
     `Papers.arxiv_2308_06690.prop_pmepr_3_33` (`Papers/arxiv_2308_06690/ColumnPMEPR.lean`) states
     and proves the exact rational bound $2 + 4/3 = 10/3$.
   - In Proposition 3, the proof derives the exact upper bound $2 + \frac{12}{7} = \frac{26}{7}$
     in Eq. (28) and rounds it to $3.714$ in the statement prose; because $3.714 < \frac{26}{7}$,
     `Papers.arxiv_2308_06690.prop_pmepr_3_714` (`Papers/arxiv_2308_06690/ColumnPMEPR.lean`) states
     and proves the exact rational bound $2 + 12/7 = 26/7$.

## Source & Attribution

- **Title**: *Two-Dimensional $Z$-Complementary Array Quads with Low Column Sequence PMEPRs*
- **Authors**: Shibsankar Das, Adrish Banerjee, Udaya Parampalli
- **Source**: <https://arxiv.org/abs/2308.06690> (`arXiv:2308.06690v1`, submitted 2023-08-13)
- **Copyright**: Copyright © 2023 Shibsankar Das, Adrish Banerjee, Udaya Parampalli. Retained
  under CC BY 4.0.
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  <https://creativecommons.org/licenses/by/4.0/> (full legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The original work and this adaptation are provided "as-is" without
  representations or warranties of any kind, as set forth in Section 5 of CC BY 4.0.
- **Modification / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2308_06690/`,
  `Papers/arxiv_2308_06690/`, and `README.md` are an AI-generated formalization adapted from
  the source preprint `arXiv:2308.06690v1`.
- **Non-Endorsement**: Nothing in this formalization constitutes or implies endorsement by the
  original authors or licensors.
