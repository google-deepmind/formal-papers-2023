# `arXiv:2312.04006v2`: A representation theorem for set-valued submartingales

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below are to the compiled LaTeX source
`Tuyen_2023_V6_final.tex` of Luc T. Tuyen and Vu T. Luan,
*"A representation theorem for set-valued submartingales"* (`arXiv:2312.04006v2`, 2023-12-06).

### 1. Bochner $L^2$ Stochastic Integral Representation in M-Type 2 Banach Spaces (`Tuyen_2023_V6_final.tex:206, 220, 250`)

- **Source text (`Theorems 2.3, 2.4, and 3.1`, lines 206, 220, and 250)**:
  The source paper states stochastic integral representation theorems (Theorems 2.3, 2.4, and 3.1)
  for a general separable reflexive M-type 2 Banach space $\mathfrak{X}$ using Bochner
  square-integrable integrands $\mathcal{L}_{\mathbb{F}}^2(\mathfrak{X})$.
- **Issue**: While separable real Hilbert spaces $H$ are separable reflexive M-type 2 Banach spaces
  and admit the Bochner $L^2$ martingale representation theorem (`MultiHilbertIto.lean`), a
  general separable reflexive M-type 2 Banach space without cotype 2 (such as $\mathfrak{X} =
  \ell^4(\mathbb{N})$) does **not** admit Bochner $L^2([0, T] \times \Omega; \mathfrak{X})$
  representation for all $\mathfrak{X}$-valued $L^2$-martingales (van Neerven–Weis / Pisier:
  Banach-space Brownian stochastic integration requires $\gamma$-radonifying integrands rather
  than Bochner $L^2$ integrands unless $\mathfrak{X}$ is isomorphic to a Hilbert space).
- **Counterexample (`Preliminaries.lean`)**: `Papers.arxiv_2312_04006.l4_mtype2_inequality`
  verifies the 2-smoothness / M-type 2 inequality
  $\|x + y\|_{\ell^4}^2 + \|x - y\|_{\ell^4}^2 \le 2\|x\|_{\ell^4}^2 + 6\|y\|_{\ell^4}^2$ on
  $\ell^4(\mathbb{N})$, `Papers.arxiv_2312_04006.l4_dyadic_step_energy_diverges` proves
  that on dyadic intervals $I_n = (1 - 2^{-n}, 1 - 2^{-(n+1)}]$ with weights $c_n = (n + 1)^{-1/3}$,
  the terminal $\ell^4$-energy $\sum_{n=0}^\infty c_n^4 = \sum_{n=0}^\infty (n + 1)^{-4/3} < \infty$
  converges (yielding an $L^4(\Omega; \ell^4) \subseteq L^2(\Omega; \ell^4)$ martingale) whereas the
  Bochner $L^2((0, 1); \ell^4)$-energy $\sum_{n=0}^\infty 2^{-(n+1)} \|c_n 2^{(n+1)/2} e_n\|_{\ell^4}^2
  = \sum_{n=0}^\infty (n + 1)^{-2/3} = +\infty$ diverges, and
  `Papers.arxiv_2312_04006.l4_mtype2_not_bochner_integrable_of_dyadic_increments` proves directly
  that no process $Z : \mathbb{R}_{\ge 0} \to \Omega \to \ell^4(\mathbb{N})$ whose coordinatewise
  Brownian Itô integrals reproduce $\int_0^t \varphi_n(s)\,dB_s$ can lie in
  $\mathcal{L}_{\mathbb{F}}^2(\ell^4(\mathbb{N}))$ (`HilbertBrownianIntegrable ℱ P Z`).
  Accordingly, Theorems 2.3, 2.4, and 3.1
  are formalized in full separable real Hilbert space generality `H` (and Section 3.2 is likewise
  generalized from $\mathbb{R}^d$ to arbitrary separable real Hilbert spaces `H`), while all
  selection, Castaing, conditional expectation (`section_2_conditional_expectation_spec`),
  singleton degeneracy (`remark_2_1_singleton_degeneracy`), and Lemma 3.1 results are formalized in
  full separable (and reflexive) Banach space generality `E`.

### 2. Density Overstatement in Example 3.2 (`Tuyen_2023_V6_final.tex:340`)

- **Source text (`Example 3.2`, line 340)**:
  > *"We denote by $\mathbf{B}$ a countable set in $\mathfrak{X} = \mathbb{R} \times \mathbb{R}$ that $B = \{(i, j) \in \mathbb{Q} \times \mathbb{Q} : i^2 + j^2 \le 1\}$. Then, $\mathbf{B}$ is dense in $\mathfrak{X}$ and $\mathrm{cl}(\mathbf{B})$ is the unit ball in $\mathfrak{X}$."*
- **Issue**: While $\mathrm{cl}(\mathbf{B})$ is indeed the closed unit ball $\overline{B(0, 1)}$ in $\mathbb{R}^2$ (so $\mathbf{B}$ is dense in the closed unit ball), $\mathbf{B}$ is **not** dense in all of $\mathfrak{X} = \mathbb{R}^2$.
- **Counterexample (`SubmartingaleRepresentation.lean`)**: `Papers.arxiv_2312_04006.ratUnitDisk2D_not_dense_in_R2` proves `!₂[(2 : ℝ), 0] ∉ closure ratUnitDisk2D`, while `closure_ratUnitDisk2D_eq_closedBall` and `example_3_2_ball_submartingale` verify $\mathrm{cl}(\mathbf{B}) = \overline{B(0, 1)}$ and all remaining submartingale/representation conclusions of Example 3.2.

### 3. Standing Hypotheses & Domain Notes (Non-Formalization notes Clarifications)

- **Square-integrably bounded assumption in Theorem 2.3 and Theorem 2.4 (`Tuyen_2023_V6_final.tex:206, 220`)**: Following the paper's convention for set-valued stochastic integrals in $\mathcal{L}_{\mathbb{F}}^2$, Theorems 2.3 and 2.4 (as well as Theorem 3.2) are formalized with explicit $L^2$-integrable boundedness hypotheses `(hF_ib : ∀ t : ℝ≥0, IsIntegrablyBounded (ℱ t) P 2 (F t))` matching the source's intended class (`L^2[\Omega; \mathbf{K}_c]`). `Papers.arxiv_2312_04006.non_l2_martingale_no_ito_integral` demonstrates why $L^2$-integrability is necessary: any process $(M_t)_{t \ge 0}$ with $\neg \mathrm{MemLp}(M_{t_0}, 2, P)$ cannot admit a representation $\{M_t\} = \int_0^t G\,dB_s$ $P$-a.s. for any $G \subseteq \mathcal{L}_{\mathbb{F}}^2(H)$. Similarly, the Castaing sequence $(f_t^k)$ in Theorem 3.1 and Corollary 3.1 lies in $S_{F_t}^2(\mathcal{F}_t)$ with conditional expectations in $S_{F_s}^2(\mathcal{F}_s)$.

## Source & Attribution

- **Title**: *A representation theorem for set-valued submartingales*
- **Author(s)**: Luc Tri Tuyen, Vu Thai Luan (listed in the TeX source as Luc T. Tuyen, Vu T. Luan)
- **Copyright**: Copyright © 2023 Luc Tri Tuyen, Vu Thai Luan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.04006 (`arXiv:2312.04006v2`, 2023-12-06); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, theorems, lemmas, corollaries, remarks, and concrete
examples in the compiled LaTeX source `Tuyen_2023_V6_final.tex`
(619 lines, `\end{document}` at line 619), strictly inside `namespace Papers.arxiv_2312_04006`.

All results are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`),
with zero `sorry`s, zero `axiom` declarations, zero external megatheorems, and zero conjectured
hypotheses.

**Domain & source notes:**
- Set-family inclusions, closed-hit vs. Effros measurability, Theorem 2.1
  (Li–Ogura–Kreinovich / Hiai–Umegaki selection characterization), Theorem 2.2 (Castaing
  representation), set-valued conditional expectation (`section_2_conditional_expectation_spec`),
  singleton degeneracy (`remark_2_1_singleton_degeneracy`), and Lemma 3.1 (Castaing
  martingale-selector family) are proved in full separable (and reflexive, where required) real
  Banach space generality `E`.
- The Brownian stochastic integral representation theorems (Theorems 2.3, 2.4, 3.1, Remarks 2.1,
  2.2, 3.1, and Examples 3.1–3.2) are stated and proved in arbitrary separable real Hilbert spaces
  `H` (which form a subclass of separable reflexive M-type 2 Banach spaces; see `## Formalization Notes`
  and the $\ell^4(\mathbb{N})$ counterexamples `l4_mtype2_inequality`,
  `l4_dyadic_step_energy_diverges`, and `l4_mtype2_not_bochner_integrable_of_dyadic_increments` in
  [`Preliminaries.lean`](Papers/arxiv_2312_04006/Preliminaries.lean) for why Bochner $L^2$ martingale representation fails
  in general separable reflexive M-type 2 Banach spaces).
- Section 3.2 (Definition 3.1, Remark 3.2, Theorem 3.2, Remark 3.3, Corollary 3.1) is stated in the
  paper for $\mathfrak{X} = \mathbb{R}^d$ and is formalized here for arbitrary separable real
  Hilbert spaces `H`, generalizing $\mathbb{R}^d$.

## Module Map

| Module | Paper section & items | Key Lean declarations |
|:--- |:--- |:--- |
| [`Preliminaries.lean`](Papers/arxiv_2312_04006/Preliminaries.lean) | Section 2: notations, Theorems 2.1–2.4, Eq. (2.1), Remarks 2.1–2.2, & counterexamples | `InFamilyK`, `InFamilyKc`, `InFamilyKbc`, `InFamilyKkc`, `theorem_2_1_closed_set_selection`, `theorem_2_2_castaing_representation`, `section_2_conditional_expectation_spec`, `theorem_2_3_kisielewicz2014`, `remark_2_1_singleton_degeneracy`, `remark_2_1_integral_is_submartingale`, `theorem_2_4_zhang2020remarks`, `remark_2_2_special_case`, `l4_mtype2_inequality`, `l4_dyadic_step_energy_diverges`, `l4_mtype2_not_bochner_integrable_of_dyadic_increments`, `non_l2_martingale_no_ito_integral` |
| [`SubmartingaleRepresentation.lean`](Papers/arxiv_2312_04006/SubmartingaleRepresentation.lean) | Section 3.1: Lemma 3.1, Theorem 3.1, Remark 3.1, Examples 3.1–3.2 | `lemma_3_1_submartingale_castaing`, `theorem_3_1_submartingale_representation`, `remark_3_1_recovers_kisielewicz`, `remark_3_1_hukuhara_difference`, `example_3_1_interval_submartingale`, `remark_3_1_non_degenerate_submartingale`, `ratUnitDisk2D`, `ratUnitDisk2D_not_dense_in_R2`, `example_3_2_ball_submartingale` |
| [`NonTrivialInitial.lean`](Papers/arxiv_2312_04006/NonTrivialInitial.lean) | Section 3.2: Definition 3.1 (extended set-valued integral), Remark 3.2 (Eqs. (3.3)–(3.5), conditional-expectation decomposability & submartingale property), Theorem 3.2, Remark 3.3, Corollary 3.1 (Eq. (3.6)) | `InExtendedIntegrandSpace`, `extendedItoMap`, `definition_3_1_ext_set_valued_ito_integral`, `remark_3_2_singleton_prod`, `remark_3_2_decomposable_condExp`, `remark_3_2_is_submartingale`, `theorem_3_2_non_trivial_martingale_representation`, `remark_3_3_zero_origin_reduction`, `corollary_3_1_non_singleton_submartingale_representation` |
| [`Papers/arxiv_2312_04006/`](Papers/arxiv_2312_04006/) | Root re-export | Re-exports all three submodules |
