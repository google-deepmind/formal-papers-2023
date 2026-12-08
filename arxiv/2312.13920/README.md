# Orthogonality of Invariant Measures for Weighted Shifts (`arXiv:2312.13920v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of every definition, lemma, proposition, theorem, corollary, fact, example,
and proof-bearing remark in *Orthogonality of invariant measures for weighted shifts* by Sophie
Grivaux, Étienne Matheron, and Quentin Menet (`arXiv:2312.13920v1`).

## Formalization Notes

Source: Sophie Grivaux, Étienne Matheron, Quentin Menet, *Orthogonality of invariant measures for
weighted shifts*, `arXiv:2312.13920v1` (`Orthogonal-Shifts-Grivaux-Matheron-Menet.tex`).

During formalization, three minor statement discrepancies were noted in compiled passages of
`arXiv:2312.13920v1`. Each item below records the compiled location, the mathematical point, a
compiling counterexample on the canonical space `lp (fun _ : ℕ ↦ 𝕜) p` ($1 \le p < \infty$) under
all standing assumptions of the paper, and the corresponding sharp amended statement proved in
`namespace Papers.arxiv_2312_13920`.

---

### 1. Section 4 Example (`Orthogonal-Shifts-Grivaux-Matheron-Menet.tex`, lines 623–624)

- **Compiled statement**: For $u_j = 2$ ($j \ge 1$) and $v_1 = 3$, $v_j = 2$ ($j \ge 2$), the text
  writes that $B_{\pmb u}$ and $B_{\pmb v}$ have a non-trivial common fixed point on $\ell_p$ (and
  are therefore non-orthogonal and similar).
- **Observation**: Any common fixed point $x = (x_0, x_1, \dots) \in \ell_p$ of $B_{\pmb u}$ and
  $B_{\pmb v}$ satisfies both $2 x_1 = x_0$ and $3 x_1 = x_0$, which forces $x_1 = 0$, hence
  $x_0 = 0$, and inductively $x_k = 0$ for every $k \ge 0$. On the other hand, since
  $u_1 \cdots u_{2m} = \frac{2}{3}\, v_1 \cdots v_{2m}$ for all $m \ge 1$, Theorem `pershift`
  (with $d = 2$, $j = 1$, $C = 2/3$) produces a non-zero common periodic point of period $2$, so
  the intended conclusion that $B_{\pmb u}$ and $B_{\pmb v}$ are non-orthogonal and similar holds
  unchanged.
- **Lean counterexample & amended statements** (`Papers/arxiv-2312.13920/PeriodicPoints.lean`):
  - Disproof of a non-zero common fixed point:
    `eq_zero_of_fixedPoint_exampleFixed` and `not_exists_nonzero_common_fixedPoint_exampleFixed`.
  - Repaired period-$2$ witness, non-orthogonality, and similarity:
    `exists_periodicPoint_two_exampleFixed`, `not_areOrthogonalOps_exampleFixed`, and
    `areSimilarCLM_exampleFixed`.

---

### 2. Section 5.4 Theorem `gauss2` (2), (3) and Remark 2 (`Orthogonal-Shifts-Grivaux-Matheron-Menet.tex`, lines 887–895, 1021, 1128–1129)

- **Compiled statement**: In Theorem `gauss2` (2) and (3), under the hypotheses that $B_{\pmb u}$
  and $B_{\pmb v}$ admit invariant product measures $m_{\pmb u}, m_{\pmb v}$ on $\ell_p$ with
  zeroth marginals $d\mu_{\pmb u, 0} = p(t)\,dt$ and $d\mu_{\pmb v, 0} = q(t)\,dt$ satisfying
  $q(t) = a\, p(a t)$ a.e. for some $a > 0$, non-singularity $m_{\pmb u} \not\perp m_{\pmb v}$ is
  stated to be equivalent solely to convergence of $\sum_n (1 - a^{-1} \lambda_n)^2 < \infty$ in
  part (2) (or $\sum_n \lvert 1 - a^{-1} \lambda_n \rvert < \infty$ in part (3), specialized in
  Remark 2 to uniform distributions on $[c, d]$ and $[a^{-1} c, a^{-1} d]$ for arbitrary $c < d$).
  At line 1021 of the proof, Kakutani's criterion is quoted as
  $m_{\pmb u} \not\perp m_{\pmb v} \iff \sum_{n=1}^\infty (1 - H(\mu_{\pmb u, n}, \mu_{\pmb v, n})) < \infty$.
- **Observation**: By Kakutani's dichotomy (Theorem `kakutbis`, lines 751–755), non-singularity of
  two product probability measures requires **both** convergence of the Hellinger defect series
  **and** factorwise non-singularity $H(\mu_{\pmb u, n}, \mu_{\pmb v, n}) > 0$ for every $n \ge 0$
  (noting also that at $n = 0$, $H(\mu_{\pmb u, 0}, \mu_{\pmb v, 0}) = \Theta(a^{-1})$, whereas for
  $n \ge 1$ the scaling ratio is $a^{-1} \lambda_n$ with $\lambda_n = u_1\cdots u_n / (v_1\cdots v_n)$).
  When $p$ vanishes on a neighborhood of $0$ — for instance in Remark 2 when $0 \notin [c, d]$, say
  $[c, d] = [1, 2]$ and $a = 3$, with $u = (6, 2, 2, \dots)$ and $v = (2, 2, 2, \dots)$ — one has
  $a^{-1} \lambda_n = 1$ for every $n \ge 1$, so the series $\sum_{n \ge 1} \lvert 1 - a^{-1} \lambda_n \rvert = 0$
  converges trivially, yet $\mu_{\pmb u, 0} = \mathrm{Unif}([1, 2])$ and
  $\mu_{\pmb v, 0} = \mathrm{Unif}([1/3, 2/3])$ have disjoint supports, making
  $m_{\pmb u} \perp m_{\pmb v}$. An analogous compactly supported $C^1$-spline density on $[1, 3]$
  shows the same phenomenon for part (2).
- **Lean counterexamples & amended statements** (`Papers/arxiv-2312.13920/AbsContProduct.lean`):
  - Genuine $\ell_p$ counterexample for part (3) and Remark 2:
    `exists_counterexample_gauss2_part3_and_remark2`.
  - Genuine $\ell_p$ counterexample for part (2):
    `exists_counterexample_gauss2_part2`.
  - Exact characterizations including factorwise non-singularity (equivalently
    $\forall n,\, \Theta(a^{-1} \lambda_n) > 0$, or unconditional under $p > 0$ a.e. on $\mathbb{R}$
    or $(0, \infty)$, and $0 \in [c, d]$ in Remark 2):
    `not_mutuallySingular_iff_summable_sq_of_continuousOn_compl_zero`,
    `not_mutuallySingular_iff_summable_sq_of_continuousOn_compl_zero_of_ae_pos`,
    `not_mutuallySingular_iff_summable_abs_of_not_continuousOn_compl_zero`,
    `not_mutuallySingular_iff_summable_abs_of_not_continuousOn_compl_zero_of_ae_pos_Ioo`,
    `not_mutuallySingular_iff_summable_abs_of_uniformInterval`, and
    `not_mutuallySingular_iff_summable_abs_of_uniformInterval_of_zero_mem`.

---

### 3. Section 5.4 Corollary `bien` and Section 6.4 Corollary `bien2` (`Orthogonal-Shifts-Grivaux-Matheron-Menet.tex`, lines 899–905 and 1464–1471)

- **Compiled statement**: Corollary `bien` states that for arbitrary shifts $B_{\pmb u}, B_{\pmb v}$
  with positive weights on real $\ell_p$, the following are equivalent: (a) non-orthogonality with
  respect to absolutely continuous invariant product measures, (b) existence of $\kappa > 0$ such
  that $\sum_{n=1}^\infty (1 - \kappa\, \frac{u_1\cdots u_n}{v_1\cdots v_n})^2 < \infty$, and
  (c) existence of equivalent invariant Gaussian product measures on $\ell_p$. Corollary `bien2`
  states the analogous 4-way equivalence over $\mathbb{K} \in \{\mathbb{R}, \mathbb{C}\}$ adding the
  class of invariant product measures with atomless marginals satisfying $\log \lvert t \rvert \in L^2$.
- **Observation**: Unlike Corollary `gauss'` (lines 782–787), which explicitly assumes
  $\sum_{n=1}^\infty \|u_1\cdots u_n\|^{-p} < \infty$ and
  $\sum_{n=1}^\infty \|v_1\cdots v_n\|^{-p} < \infty$, Corollaries `bien` and `bien2` omit this
  $\ell_p$-summability hypothesis (or equivalently, by Proposition `existe`, existence of
  non-trivial invariant probability measures on $\ell_p$). For the unweighted backward shift
  $u_n = v_n = 1$, the series condition holds trivially with $\kappa = 1$, whereas every invariant
  Borel probability measure on $\ell_p$ ($1 \le p < \infty$) is $\delta_0$ (which is not absolutely
  continuous and does not leave $\{0\}$ of measure zero), so no invariant AC, log-$L^2$, or Gaussian
  product measures exist on $\ell_p$. Note that the measure-class equivalences `(a) ↔ (c)` in `bien`
  and `(a) ↔ (b) ↔ (d)` in `bien2`, as well as the forward implications into the series condition,
  hold unconditionally for all weight sequences; only the converse from the series condition
  requires $\ell_p$-summability of one (hence both) weight sequences.
- **Lean counterexamples & amended statements** (`Papers/arxiv-2312.13920/ProductEquivalences.lean`):
  - Unconditional equivalences and forward implications:
    `not_areOrthogonalWRT_ac_iff_exists_equiv_gaussian_real`,
    `exists_pos_summable_of_not_areOrthogonalWRT_ac_real`,
    `not_areOrthogonalWRT_ac_iff_exists_equiv_gaussian`,
    `not_areOrthogonalWRT_logSq_iff_exists_equiv_gaussian`,
    `not_areOrthogonalWRT_ac_iff_not_areOrthogonalWRT_logSq`,
    `exists_pos_summable_of_not_areOrthogonalWRT_ac`, and
    `exists_pos_summable_of_not_areOrthogonalWRT_logSq`.
  - Genuine $\ell_p$ counterexamples when $\ell_p$-summability is omitted:
    `exists_counterexample_bien_without_summable` and
    `exists_counterexample_bien2_without_summable`.
  - Sharp repaired `List.TFAE` equivalences (under $\ell_p$-summability of either shift, both
    shifts, or existence of non-trivial invariant probability measures):
    `corollary_bien_tfae_of_or_summable`, `corollary_bien_tfae`,
    `corollary_bien_tfae_of_exists_nonTrivialInvariantProbMeasure`,
    `corollary_bien2_tfae_of_or_summable`, `corollary_bien2_tfae`, and
    `corollary_bien2_tfae_of_exists_nonTrivialInvariantProbMeasure`.

## Source & Attribution

- **Title**: *Orthogonality of invariant measures for weighted shifts*
- **Author(s)**: Sophie Grivaux, Étienne Matheron, Quentin Menet
- **Copyright**: Copyright © 2023 Sophie Grivaux, Étienne Matheron, Quentin Menet (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.13920 (`arXiv:2312.13920v1` / `arXiv:2312.13920`); arXiv math.FA (submitted 2023-12-21)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace**: Every declaration resides inside `namespace Papers.arxiv_2312_13920` and is exported through `Papers/arxiv_2312_13920/`.
- **Axioms**: Proved entirely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), including full proofs of Kakutani's dichotomy for infinite product probability measures (Section 6.5), Shepp's convolution theorem and Dudley's finite-variance criterion (Section 6.4), the Bayart–Ruzsa / Charpentier–Grosse-Erdmann–Menet correlation-syndeticity lemma (Section 2), and the Plancherel/Sobolev autocorrelation asymptotics (Section 5.4). Zero external megatheorems or conditional conjecture hypotheses are used.
- **Canonical Carriers**: Weighted backward shifts `weightedShiftCLM` act on Mathlib's `lp (fun _ : ℕ ↦ 𝕜) p` ($1 \le p < \infty$, `RCLike 𝕜`), product measures use `MeasureTheory.Measure.infinitePi`, Hellinger integrals use `InformationTheory.hellingerAffinity`, Sobolev regularity uses `TauCeti.W1p` and `TauCeti.HasWeakLineDerivOn`, upper natural density uses `Dynamics.upperNaturalDensity`, and the Banach-space basis generalization uses `UnconditionalSchauderBasis` and `SchauderBasis.IsBoundedlyComplete`.
- **Open Questions (Section 7)**: Section 7 consists of open problems posed by the authors together with the deduction that a positive answer to Question 2 (`q2`) implies a positive answer to Question 3 (`q3`); that deduction is formalized as a standalone implication theorem `question_q2_imp_question_q3` without introducing conjecture axioms.

## Module Structure

| Module | Sections in `arXiv:2312.13920v1` | Highlights |
|:--- |:--- |:--- |
| `Papers/arxiv-2312.13920/Defs.lean` | Sec. 1–6 | `weightedShiftCLM` on `lp`, `weightProd`, Shields similarity `AreSimilarCLM`, `IsInvariantProbMeasure`, `AreOrthogonalWRT`, `AreOrthogonalOps`, `centeredIsoGaussian`, `IsProductMeasureOnLp`, `IsGaussianProductMeasureOnLp`, `IsFrequentlyHypercyclic` |
| `Papers/arxiv-2312.13920/Existence.lean` | Sec. 2 | Correlation-syndeticity lemma, Lemma `summability`, Proposition `existe` ($\sum_n \|w_0\cdots w_{n-1}\|^{-p} < \infty$), unweighted shift corollary, and Remark on boundedly complete unconditional Schauder bases |
| `Papers/arxiv-2312.13920/GeneralOrthogonality.lean` | Sec. 3 | Theorem `Th1`, Fact `factCharge`, Remarks (i)–(v) with explicit counterexamples, Remark `unpeuutile`, and scalar-multiple orthogonality (`ab`, $\|a\| \ne \|b\|$) |
| `Papers/arxiv-2312.13920/ShiftOrthogonality.lean` | Sec. 3 | Complete Corollary `ab` ($\|a\| = 1 \ne \|b\|$ vs. otherwise), scalar-multiple similarity remark, Proposition `presque`, norm-preimage remark, Theorem `presquebis`, Corollary `bdedbelow`, and blockwise `liminf`/`limsup` reformulation |
| `Papers/arxiv-2312.13920/PeriodicPoints.lean` | Sec. 4 | Fact `per`, Theorem `pershift`, Corollary, Example ($u=(2,2,\dots)$, $v=(3,2,2,\dots)$), Example `non` (non-orthogonal, non-similar shifts), and bounded-below remark |
| `Papers/arxiv-2312.13920/ProductMeasures.lean` | Sec. 5.1 | Borel restriction-invariance Fact, Lemma `invar` (coordinate scaling $t \mapsto (w_0\cdots w_{n-1})^{-1} t$), Lebesgue-density Corollary, Corollary `charge` (Kolmogorov moment sufficiency), Fact `ergprod` (full support and ergodicity via Birkhoff's theorem) |
| `Papers/arxiv-2312.13920/Kakutani.lean` | Sec. 5.2, 6.5 | Kakutani's product-measure theorem and mutual-singularity dichotomy (`kakutbis`) via Hellinger affinities and tilted product measures |
| `Papers/arxiv-2312.13920/GaussianProduct.lean` | Sec. 3, 5.3, 6.1, 7 | Fact `calcul`, Theorem `gauss`, unimodular orthogonality/non-orthogonality (`unitary`), Corollaries `gauss'` and `debile`, Remark `same`, non-similar Gaussian example, and Section 7 unitary-similarity consequence |
| `Papers/arxiv-2312.13920/SobolevAutocorr.lean` | Sec. 5.4 | Lemma `bizarre` and its Corollary on additive autocorrelation asymptotics in $W^{1,2}(\mathbb{R})$ and under piecewise-$C^1$ jump discontinuities |
| `Papers/arxiv-2312.13920/DilationAutocorr.lean` | Sec. 5.4 | Exponential half-line $L^2$-isometries reducing multiplicative dilation overlaps on $\mathbb{R} \setminus \{0\}$ to additive autocorrelations on $\mathbb{R}$ |
| `Papers/arxiv-2312.13920/DilationHellinger.lean` | Sec. 5.4 | Facts `Psi` and `F1prime`, Remark 1 ($\Theta'(1) = 0$ via $\Theta(\lambda^{-1}) = \Theta(\lambda)$), and similarity-induced coordinate scaling for absolutely continuous invariant product measures |
| `Papers/arxiv-2312.13920/AbsContProduct.lean` | Sec. 5.4 | Theorem `gauss2` (parts (1i), (1ii), (2), and (3)), Remark 2 (uniform interval densities), Remark 3 (distributional $t f'(t) \in L^2(\mathbb{R})$ criterion), and counterexamples when factorwise non-singularity is omitted |
| `Papers/arxiv-2312.13920/DiscreteAndShepp.lean` | Sec. 5.5, 6.3, 6.4 | Proposition `gauss3` (a)(b) on discrete invariant product measures, its Corollary and Remark, Charpentier–Menet frequent-hypercyclicity Proposition, and Theorem `Shepp` (1)(2) on product sequence spaces |
| `Papers/arxiv-2312.13920/ProductEquivalences.lean` | Sec. 5.4, 6.4, 7 | `lp` forms of Theorem `Shepp` (1)(2), Gaussian $\log \|t\| \in L^2$, Corollary `bien`, Corollary `bien2`, and Section 7 deduction `question_q2_imp_question_q3` |
| `Papers/arxiv-2312.13920/Symmetry.lean` | Sec. 6.1 | Proposition `symm` (compact-group Haar averaging), symmetry Corollaries, and isometric/unitary conjugacy iff $\forall n,\, \|u_n\| = \|v_n\|$ |
| `Papers/arxiv-2312.13920/SmallSubspaces.lean` | Sec. 6.2 | Proposition (a)(b)(c) and two Corollaries on shift-invariant product measures concentrating on or assigning measure zero to $\ell_p$, $\ell_1$, $c_0$, and $\ell_\infty$ |
| `Papers/arxiv-2312.13920/SheppDudley.lean` | Sec. 6.4 | Theorem `known` (1) (Shepp's convolution theorem on $\mathbb{R}$) and (2) (Dudley's mutual-singularity proof under finite second moments) |
