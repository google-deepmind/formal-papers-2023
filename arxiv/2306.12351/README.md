# Progress on the Union-Closed Conjecture and Offsprings in Winter 2022–2023

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Stijn Cambie, *"Progress on the union-closed conjecture and offsprings in
winter 2022-2023"* (`arXiv:2306.12351v1`).

## Formalization Notes

This document records verified mathematical discrepancies in the compiled source
`NAW.tex` (`arXiv:2306.12351v1`), together with compiling Lean 4
witnesses and the amended statements proved in this formalization.

1. **Section 6, Poonen blocks (`NAW.tex:330–331`, `arXiv:2306.12351v1`)**:
   - *Source statement*: After noting that duplicating an element creates blocks of size at least
     $2$, the text states that Poonen observed it is sufficient to focus on families *"for which no
     block is a singleton"* and that the construction of $\mathcal{P}^{12}_4$ extends *"to such
     families"*.
   - *Discrepancy*: The intended condition is the opposite — families in which **every** block is a
     singleton (i.e., no block has size $\ge 2$, preventing element duplication).
   - *Compiling witness & repair*: In `Papers/arxiv_2306_12351/AbundantConstructions.lean`,
     `Papers.arxiv_2306_12351.poonenBlock_kptFamily12_4` and
     `Papers.arxiv_2306_12351.poonenBlock_kptGeneralFamily_two_mul` prove that every Poonen block
     of $\mathcal{P}^{12}_4$ and of $\mathcal{P}^{2m}_k$ ($m \ge 2$, $k \le m$) is a singleton
     `{x}`, providing a counterexample to the literal *"no block is a singleton"* phrasing and establishing the intended
     singleton-block property (bundled into the unconditional Section 6 theorem
     `Papers.arxiv_2306_12351.kptGeneralFamily_main_of_five_mul_le`).

2. **Sections 3 and 4, variance vs. standard deviation in the approximate union-closed construction
   (`NAW.tex:208, 239`, `arXiv:2306.12351v1`)**:
   - *Source statement*: For independent uniform random sets drawn from
     $\mathcal{F}_1 = \binom{[n]}{\psi n + n^{2/3}}$ (Section 3, `NAW.tex:208`) and
     $\mathcal{F}_1 = \binom{[n]}{\psi_k n + n^{2/3}}$ (Section 4, `NAW.tex:239`), the text states
     that *"the variance on the size is $O(n^{1/2})$"*.
   - *Discrepancy*: For two independent uniform $s$-subsets $A, B \in \binom{[n]}{s}$,
     $|A \cup B| = 2s - |A \cap B|$ follows a shifted hypergeometric distribution with exact
     variance $\mathrm{Var}(|A \cup B|) = \frac{s^2 (n - s)^2}{n^2 (n - 1)} = \Theta(n)$, which
     grows linearly in $n$ rather than as $O(n^{1/2})$. It is the **standard deviation**
     $\sqrt{\mathrm{Var}(|A \cup B|)}$ that is $O(n^{1/2})$ (matching the general upper bound
     $\mathrm{Var}(|A_1 \cup \dots \cup A_k|) \le n / 4$). Since the excess of the expected union
     size over $(1 - \psi_k) n$ is $\Theta(g(n))$, Chebyshev's inequality still gives
     $\Pr[A_1 \cup \dots \cup A_k \notin \mathcal{F}] \le O(n / g(n)^2) \to 0$ whenever
     $n^{1/2} \ll g(n) \ll n$.
   - *Compiling witness & repair*: In `Papers/arxiv_2306_12351/ApproximateUnionClosed.lean`,
     `Papers.arxiv_2306_12351.varianceKUnionCard_two_eq` establishes the exact formula
     $\frac{s^2 (n - s)^2}{n^2 (n - 1)}$ and
     `Papers.arxiv_2306_12351.tendsto_varianceKUnionCard_two_div_sqrt_atTop` proves that
     $\mathrm{Var}(|A_1 \cup A_2|) / \sqrt{n} \to +\infty$ for $s_n = \lfloor \psi n + g(n) \rfloor$
     with $g(n) = o(n)$ (counterexample to $O(n^{1/2})$ variance). The repaired Chebyshev proof via
     `Papers.arxiv_2306_12351.varianceKUnionCard_le` ($\mathrm{Var} \le n / 4$) yields
     `Papers.arxiv_2306_12351.tendsto_kUnionClosedProb_yusterApproxFamily`.

3. **Section 2, Example 4 probability notation (`NAW.tex:157–158`, `arXiv:2306.12351v1`)**:
   - *Source statement*: For $\mathcal{F} = \binom{[3]}{\le 2}$ and i.i.d. uniform $A, B \in \mathcal{F}$,
     the display writes $\Pr(|A \cup B| = 1) = \frac{3}{49}$ and
     $\Pr(|A \cup B| = 2) = \frac{9}{49}$.
   - *Discrepancy*: As reflected by the multipliers of $3$ in the subsequent entropy calculation at
     `NAW.tex:163`, $\frac{3}{49}$ and $\frac{9}{49}$ are the probabilities of each *individual*
     $1$-element and $2$-element subset, whereas the total size-class probabilities are
     $\Pr(|A \cup B| = 1) = \frac{9}{49}$ and $\Pr(|A \cup B| = 2) = \frac{27}{49}$.
   - *Compiling witness & repair*: In `Papers/arxiv_2306_12351/UnionClosed.lean`,
     `Papers.arxiv_2306_12351.pmfUnion_example4UniformPMF_of_card_eq_one` and
     `pmfUnion_example4UniformPMF_of_card_eq_two` verify the per-set probabilities $\frac{3}{49}$ and
     $\frac{9}{49}$, while `Papers.arxiv_2306_12351.prob_card_pmfUnion_example4_one` and
     `prob_card_pmfUnion_example4_two` verify the total size-class probabilities $\frac{9}{49}$ and
     $\frac{27}{49}$.

## Source & Attribution

- **Title**: *Progress on the union-closed conjecture and offsprings in winter 2022-2023*
- **Author(s)**: Stijn Cambie
- **Copyright**: Copyright © 2023 Stijn Cambie (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.12351 (`arXiv:2306.12351`, `arXiv:2306.12351v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every theorem, lemma, worked example, figure (Figures 1, 2, and 3), and
construction proved or defined in `NAW.tex` (`arXiv:2306.12351v1`)
is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
The two open conjectures stated in the paper — Frankl's Union-Closed Sets Conjecture (Conjecture 1)
and the Cui–Hu Conjecture (Conjecture 7) — are
represented as canonical `Prop` definitions (`Finset.FranklUnionClosedConjecture` in
`PaperLib.Combinatorics.SetFamily.UnionClosed` and `Finset.CuiHuConjecture` in
`PaperLib.Combinatorics.SetFamily.CuiHu`). Brief expository prose summaries of external
literature in Sections 4 and 6 (Sawin, Yu, Cambie 2022, Yuster's $k \le 4$ theorem,
Ellis–Ivan–Leader, Pulaj–Wood, and Liu), whose proofs are not given in `NAW.tex`, are outside the
scope of this paper formalization. Three minor compiled-source discrepancies are documented with
compiling witnesses in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2306_12351/`: Top-level umbrella module exporting all sections of the
  formalization.
- `Papers/arxiv_2306_12351/UnionClosed.lean`:
  - Section 1 & Section 2 combinatorial foundations: pairwise union families
    $\mathcal{F} \cup \mathcal{F}$ (`pairwiseUnion`), characterization of union-closed families via
    $\mathcal{F} \cup \mathcal{F} = \mathcal{F}$ and $|\mathcal{F} \cup \mathcal{F}| =
    |\mathcal{F}|$.
  - Figure 1 union-closed family (`fig1Family`), its cardinality $7$,
    union-closure, element frequencies, and abundance.
  - Parametric family $\mathcal{F}_m$ (`intervalExtensionFamily`), its union-closure, cardinality
    $2^m + m^2 - m$, and characterization of abundant elements ($i < m$ abundant, $i \ge m$
    non-abundant for $m \ge 3$, so only $m$ out of $m^2$ ground-set elements are abundant).
  - Conjecture 1 (`franklUnionClosedConjecture_iff_paper`), its contrapositive
    formulation (`franklUnionClosedConjecture_iff_contrapositive`), bitstring OR-closed formulation
    (`finsetEquivBitstring`, `IsOrClosed`, `exampleBitstringFamily`), and intersection-closed dual
    formulation (`franklUnionClosedConjecture_iff_intersectionClosed`).
  - Base-2 Shannon entropy framework on canonical `InformationTheory.pmfEntropyBase 2`
    (`pmfEntropyBase_two_eq_neg_sum_mul_logb`, `pmfEntropyBase_two_uniformOfFinset`,
    `pmfEntropyBase_two_le_logb_card_of_support_subset`, `pmfUnion`), Gilmer's entropy criterion
    (`card_lt_card_pairwiseUnion_of_logb_lt_entropy`, `not_isUnionClosed_of_logb_lt_entropy`),
    Example 3 (`example3Family`, including the Section 5 proof that no independent random variables
    on $\mathcal{F} = \{\{1\}, \{2\}\}$ have uniform union on $\mathcal{F} \cup \mathcal{F}$),
    Example 4 (`example4Family` on $\binom{[3]}{\le 2}$, including both single-set and total
    size-class probabilities), and the $\binom{[5]}{\le 3}$ Note (`example5Family`,
    `pmfEntropyBase_two_example5UniformPMF`, `pmfEntropyBase_two_pmfUnion_example5UniformPMF_lt`).
- `Papers/arxiv_2306_12351/RolleMultiplicity.lean`:
  - Theorem 6 (`IsRootMultiplicityOn`, `rolle_rootMultiplicitySum_le`,
    `rolle_rootMultiplicitySum_iterated_three`, `isRootMultiplicityOn_nonempty_witness`): Rolle's
    theorem with within-interval iterated-derivative root multiplicities on convex `UniqueDiffOn`
    intervals ($m(f') \ge m(f) - 1$), its three-fold iteration $m(f) \le m(f''') + 3$, and a
    non-empty piecewise closed-interval witness.
- `Papers/arxiv_2306_12351/BoppanaEntropyBound.lean`:
  - Section 3 analytic foundations using canonical `Real.goldenRatio` ($\phi =
    \frac{\sqrt{5}+1}{2}$) and `InformationTheory.binEntropyBase2` ($h$), threshold
    $\psi = \frac{3-\sqrt{5}}{2}$ (`gilmerThreshold`), Gilmer's observation
    $h(p) \le h(2p - p^2)$ for $0 \le p \le \psi$ (`binEntropyBase2_le_binEntropyBase2_two_mul_sub_sq`),
    and Lemma 5 (`binEntropy_sq_ge_goldenRatio_mul`,
    `binEntropyBase2_sq_ge_goldenRatio_mul`: $h(x^2) \ge \phi x h(x)$ on $[0, 1]$).
- `Papers/arxiv_2306_12351/BinaryEntropyStep.lean`:
  - Chase–Lovett bivariate extension on `Real.binEntropy` (`binEntropy_mul_ge_half_goldenRatio`),
    homogeneous entropy step $\Delta(a, b)$ (`binEntropyStep`, concavity and product bounds), and
    Yuster's $k$-union-closed root $\psi_k \in [0, 1]$ of $(1 - x)^k = x$
    (`existsUnique_kUnionClosedThreshold`, `kUnionClosedThreshold`).
- `Papers/arxiv_2306_12351/BinaryEntropyBound.lean`:
  - Base-2 (`InformationTheory.binEntropyBase2`) forms of Gilmer's observation, Lemma 5, and the
    Chase–Lovett bivariate extension (`binEntropyBase2_mul_ge_half_goldenRatio`,
    `half_goldenRatio_le_binEntropyBase2_mul_div`), plus Figure 3
    properties of $h'$: `hasDerivAt_binEntropyBase2`, `deriv_binEntropyBase2_eq`,
    `continuousOn_deriv_binEntropyBase2`, `strictAntiOn_deriv_binEntropyBase2`, and
    `tendsto_deriv_binEntropyBase2_nhdsGT_zero`.
- `Papers/arxiv_2306_12351/ApproximateUnionClosed.lean`:
  - Figure 2 Chase–Lovett sharpness family (`chaseLovettApproxFamily`,
    `chaseLovettStandardFamily`) and Section 4 Yuster $k$-union generalization
    (`yusterApproxFamily`): asymptotic layer dominance $|\mathcal{F}_2| / |\mathcal{F}_1| \to 0$
    (`tendsto_card_layerGe_div_layerEq_zero`), uniform element frequency converging to $\psi_k$
    (`eventually_memberFreq_yusterApproxFamily_close`), exact expectation
    (`expectedKUnionCard_eq`), negative-correlation variance upper bound $\le n / 4$
    (`varianceKUnionCard_le`), exact $k = 2$ hypergeometric variance
    (`varianceKUnionCard_two_eq`, `tendsto_varianceKUnionCard_two_div_sqrt_atTop`), Chebyshev
    approximate $k$-union-closure (`tendsto_kUnionClosedProb_yusterApproxFamily`), and concrete
    $g(n) = n^{2/3}$ main theorems (`yusterStandardFamily_main`, `chaseLovettStandardFamily_main`).
- `Papers/arxiv_2306_12351/GilmerEntropy.lean`:
  - Section 2 Theorem 2 (`gilmer_entropy_bound`, `gilmer_entropy_bound_iid`
    on canonical `PMF.prod` and `InformationTheory.pmfEntropyBase 2`): $H(A \cup B) \ge 1.26 H(A)$
    for i.i.d. random subsets $A, B \subseteq [n]$ with $\Pr[i \in A] \le 0.01$, together with its
    corollaries $|\mathcal{F} \cup \mathcal{F}| \ge |\mathcal{F}|^{1.26}$
    (`gilmer_card_pairwiseUnion_ge_rpow`) and $0.01$-abundance for union-closed families with
    $|\mathcal{F}| \ge 2$ (`gilmer_exists_one_percent_abundant`).
  - Section 3 constant-$\psi$ refinement (`pmfEntropyBase_two_pmfUnion_ge_half_goldenRatio`,
    `chase_lovett_entropy_bound`, `exists_gilmerThreshold_abundant_of_isUnionClosed`): full proof
    via the prefix entropy chain rule that every union-closed family $\mathcal{F} \subseteq 2^{[n]}$
    with $|\mathcal{F}| \ge 2$ contains an element of frequency at least
    $\psi |\mathcal{F}| = \frac{3 - \sqrt{5}}{2} |\mathcal{F}|$.
  - Section 5 Scandone perturbation $A^\delta$ (`scandonePMF`,
    `exists_pos_scandonePMF_entropy_gt_of_not_isUnionClosed`): for any non-union-closed family
    $\mathcal{F}$, the mixture distribution $A^\delta = (1 - \delta) A + \delta (A \cup B)$ has
    strictly larger Shannon entropy than uniform sampling on $\mathcal{F}$ for all sufficiently
    small $\delta > 0$.
- `Papers/arxiv_2306_12351/AbundantConstructions.lean`:
  - Section 6 Conjecture 7 (`cuiHuConjecture_iff_paper`) and proof that the
    Cui–Hu Conjecture implies Frankl's Union-Closed Conjecture
    (`cuiHuConjecture_implies_franklUnionClosedConjecture`).
  - Kabela–Polák–Teska family $\mathcal{P}^{12}_4$ (`kptFamily12_4`): proof of union-closure,
    minimum member size $\ge 4$, cardinality $|\mathcal{P}^{12}_4| = 1045$, frequencies $1029$ for
    $0, 1$ and $522$ for $2 \le i \le 11$, and that $\mathcal{P}^{12}_4$ has only $2$ abundant
    elements (`strictAbundantElements_kptFamily12_4`, `abundantElements_kptFamily12_4`).
  - Poonen blocks (`poonenBlock`, `poonenBlock_kptFamily12_4`, `poonenBlock_kptGeneralFamily_two_mul`),
    the general even-ground-set family $\mathcal{P}^n_k$ (`kptGeneralFamily`,
    `not_abundant_kptGeneralFamily_iff`), proof of the binomial non-abundance criterion for all
    $k \ge 3$ and $n = 2m \ge 10k$ (`kptGeneralFamily_criterion_of_five_mul_le`), and the
    unconditional Section 6 theorems (`kptGeneralFamily_main_of_five_mul_le`,
    `exists_unionClosed_minCard_singletonBlocks_two_abundant`).
