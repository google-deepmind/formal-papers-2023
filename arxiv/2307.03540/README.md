# Formalization of `arXiv:2307.03540`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Francesco Catino, Marzia Mazzotta, and Paola Stefanelli, *"Solutions of the Yang-Baxter equation and strong semilattices of skew braces"* (`arXiv:2307.03540`, published in *Mediterr. J. Math.* 2024, DOI `10.1007/s00009-024-02611-6`).

## Source & Attribution

- **Title**: *Solutions of the Yang-Baxter equation and strong semilattices of skew braces*
- **Author(s)**: Francesco Catino, Marzia Mazzotta, Paola Stefanelli
- **Copyright**: Copyright © 2023 Francesco Catino, Marzia Mazzotta, Paola Stefanelli (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03540 (`arXiv:2307.03540v1`); DOI: https://doi.org/10.1007/s00009-024-02611-6; Mediterr. J. Math. 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the companion [Formalization Notes](#formalization-notes) section are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, constructions, lemmas, propositions, theorems, corollaries, examples, and counterexample repairs in `arXiv.tex` (`arXiv:2307.03540`) are formalized in `Papers.arxiv_2307_03540` with zero `sorry`s under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) and zero external megatheorems. Eight subtle discrepancies in the source text (order-isomorphism vs. homomorphism in the semilattice isomorphism criterion, odd LCM period $1$ on degenerate one-element fibers in `cor_period_index`, image/injectivity conditions in `teo_omo`, missing inverse-closure or finiteness in the Section 4 endomorphism-invariant subsemigroup example, boundedness hypotheses for infinite semilattices in `pro_right_balpha` and its Section 6 analogue, the $\{0,1,2\}$ vs. $\{0,2,4\}$ ideal typo in $\mathbb{Z}_6$, and the 1-off indexing of $\Gamma_c(S)$ vs. $\Gamma_{c+1}(S)$) are formalized with explicit Lean counterexamples (for the seven counterexample items), convention resolution (for $\Gamma_c$ vs. $\Gamma_{c+1}$), and sharp repaired theorems; see [Formalization Notes](#formalization-notes).

## Module Map

- [`Papers/arxiv_2307_03540/`](Papers/arxiv_2307_03540/): Top-level entry module exporting all eight paper modules below.
- [`Section1Basics.lean`](Papers/arxiv_2307_03540/Section1Basics.lean): Section 1 — weak left brace identities (`lemma_prop_weak`), idempotent actions (`lemma_pro_dual_idemp`), weak sub-braces, idempotent sub-brace $E(S)$, and the binary dot operation $a \cdot b = -a + a \circ b - b$ (`lemma_idemp_puntino`, `idemp_punt`, `prop_cdot_circ`, `cor_braceDot_idem_distrib`).
- [`Section2StructureYBE.lean`](Papers/arxiv_2307_03540/Section2StructureYBE.lean): Section 2 — fiber decomposition `DualFiber` and strong semilattice structure theorem (`theo_dual_skew_forward`, `theo_dual_skew_converse`), isomorphism theorem repair (`StrongSemilatticeSkewBraceEquiv`, `strongSemilattice_equiv_iff`, `iso_prop_homomorphism_counterexample`), `ExC3Sym3` (`ex_C3_sym3`), strong semilattice Yang–Baxter solutions (`th_sol_sss`, `toBraidSolution_solEquiv`), period corollary repair (`cor_period_index_unconditional`, `cor_period_index`, `cor_period_index_subsingleton_counterexample`), and cubic solutions (`cor_cubic_of_leftBrace`, `cor_cubic_of_add_comm`).
- [`Section3IdealsQuotients.lean`](Papers/arxiv_2307_03540/Section3IdealsQuotients.lean): Section 3 — ideals of dual weak braces (`IsDualWeakBraceIdeal`, $I \sqcup J = I + J = I \circ J$), ideal-family structure theorem (`teo_descr_ideali`), socle inclusion and `ExC3Sym3` gap (`socle_subset_fiberSocle`, `socle_eq_of_isIdeal`, `exC3Sym3_socle_strict_subset`), quotient congruence and First Isomorphism Theorem repair (`teo_omo_ker_ideal`, `range_eq_weakSubbrace_iff`, `teo_omo_factorization`, `teo_omo_part1_counterexample`, `teo_omo_part3_counterexample`), and Second, Third, and Correspondence Isomorphism Theorems (`secondIsoTheorem`, `thirdIsoTheorem`, `idealCorrespondenceOrderIso`).
- [`Section4LeftIdeals.lean`](Papers/arxiv_2307_03540/Section4LeftIdeals.lean): Section 4 — left ideals and strong left ideals (`IsLeftIdeal`, `IsStrongLeftIdeal`, `prop_strongSemilattice_strongLeftIdeal`), endomorphism-invariant additive subsemigroup repairs (`strongLeftIdealOfEndInvariant`, `strongLeftIdealOfEndInvariant_of_finite`), fixed left ideal $\mathrm{Fix}(S)$ (`fixLeftIdeal`), left center $Zl(S)$ (`leftCenterStrongLeftIdeal`), dot-closure ideal criteria (`lemma_ideali_1`, `lemma_ideali_2`, `lemma_ideali_3`, `th_prop_divorante`), and left ideals $I \cdot J$, $I \cdot J + J \cdot I$, and $[I, J]_+$ (`prop_leftIdeals_of_ideals`).
- [`Section4Counterexample.lean`](Papers/arxiv_2307_03540/Section4Counterexample.lean): Section 4 counterexample — infinite dual weak brace construction (`1 + J_1 \subset \mathbb{Z}\langle x, y \rangle / J_9`) and endomorphism-invariant additive subsemigroup generated by an $8$-fold commutator refuting the unpatched Example 2 (`endInvariant_not_strongLeftIdeal_counterexample`).
- [`Section5RightNilpotency.lean`](Papers/arxiv_2307_03540/Section5RightNilpotency.lean): Section 5 — right powers $S^{(n)}$ and right nilpotency (`rightPowerIdeal`, `IsRightNilpotent`, `rightNilpotencyIndex`, `isRightNilpotent_ideal`, `isRightNilpotent_quotient`, `isRightNilpotent_socle`, `isRightNilpotent_of_quotient_socle`), upper socle series $\mathrm{Soc}_n(S)$ and $s$-series (`upperSocleSeries`, `IsSSeries`, `IsLeftAnnihilatorNilpotent`, `isRightNilpotent_of_isLeftAnnihilatorNilpotent`), nilpotent Clifford equivalence (`isRightNilpotent_iff_isLeftAnnihilatorNilpotent_of_isNilpotentClifford`), and strong semilattice characterization (`lemma_sock`, `pro_right_balpha_forward`, `pro_right_balpha_infinite_counterexample`, `pro_right_balpha_converse_of_bddAbove`, `pro_right_balpha_of_finite`).
- [`Section6Annihilator.lean`](Papers/arxiv_2307_03540/Section6Annihilator.lean): Section 6 (Part I) — annihilator ideal $\mathrm{Ann}(S)$ (`annihilator`, `annihilator_eq_socle_inf_mulCenter`, `mem_annihilator_iff_braceDot`, `annihilator_subset_fiberCenter`, `annihilator_eq_of_isIdeal`, `exC3Sym3_annihilator_strict_subset`), upper annihilator series $\mathrm{Ann}_k(S)$ (`upperAnnSeries`, `IsAnnihilatorNilpotent`, `IsAnnihilatorNilpotent.ideal`, `IsAnnihilatorNilpotent.quotient`), skew brace central-series bridge (`mem_upperAnnSeries_asWeakBrace_iff`, `isAnnihilatorNilpotent_asWeakBrace_iff`), and the six-element brace example (`ZMod6FlipBrace`, `zmod6_example_counterexample`, `zmod6Ideal`, `zmod6_example_repaired`).
- [`Section6LowerSeries.lean`](Papers/arxiv_2307_03540/Section6LowerSeries.lean): Section 6 (Part II) — lower annihilator series $\Gamma_k(I)$ (`gammaStep`, `lowerAnnIdeal`, `lemma_MN`, `lemma_GAMMA_somma`), annihilator series bounds (`IsAnnihilatorSeries`, `teo_nilp`, `upperAnnSeries_isAnnihilatorSeries`, `exists_isAnnihilatorSeries_iff`), index correspondence (`lowerAnnIdeal_eq_bot_iff_upperAnnSeries_eq_top`, `annihilatorNilpotencyIndex_eq_sInf_lowerAnnIdeal_succ`), and strong semilattice annihilator nilpotency (`mem_upperAnnSeries_strongSemilattice_iff`, `annihilator_nilp_balpha_forward`, `annihilator_nilp_balpha_infinite_counterexample`, `annihilator_nilp_balpha_converse_of_bddAbove`, `annihilator_nilp_balpha_of_finite`, `exists_nontrivial_isAnnihilatorSeries_witness`).

## Supporting Reusable Infrastructure (`PaperLib`)

Paper-independent carriers and background theorems added during this formalization live in reusable `PaperLib` modules:

- `PaperLib.Algebra.WeakBrace.DualExt`: dual weak left braces (`WeakLeftBrace.IsDual`), weak sub-braces, left ideals, strong left ideals, two-sided ideals, quotient braces (`WeakLeftBrace.Ideal.Quotient`), socle, strong semilattices of skew left braces (`StrongSemilatticeBundle`, `StrongSemilattice`), and the ideal order isomorphism.
- `PaperLib.Algebra.YangBaxter.StrongSemilatticeExt`: strong semilattices of set-theoretic Yang–Baxter solutions (`YangBaxter.SolutionBundle`, `StrongSemilatticeSolution`), LCM period bounds (`iterate_lcm_orderOf`), and even-period parity for nontrivial skew left braces.
- `PaperLib.GroupTheory.Semigroup.CliffordNilpotent`: Petrich strong semilattice decomposition of Clifford semigroups (`Semigroup.StrongSemilattice.GroupBundleEquiv`) and Meldrum's lower central series / nilpotent Clifford semigroup API (`AddInverseSemigroup.addCommClosure`, `IsNilpotentClifford`).

## Formalization Notes

Formalization notes for Francesco Catino, Marzia Mazzotta, and Paola Stefanelli, *"Solutions of the Yang-Baxter equation and strong semilattices of skew braces"* (`arXiv:2307.03540`). All counterexamples and repaired statements below are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `Papers.arxiv_2307_03540`.

1. **Isomorphism of strong semilattices of skew braces** (Section 2, Proposition at `arXiv.tex:547-552`):
   - **Original statement**: Claims that two dual weak braces $S = [Y; B_\alpha; \phi_{\alpha,\beta}]$ and $T = [Z; C_i; \psi_{i,j}]$ are isomorphic if and only if there exists a semilattice homomorphism $\eta : Y \to Z$ and compatible skew brace isomorphisms $\Theta_\alpha : B_\alpha \to C_{\eta(\alpha)}$ ($\alpha \in Y$).
   - **Discrepancy**: Compatibility with a non-bijective semilattice homomorphism $\eta$ is insufficient for an isomorphism of the total weak braces; $\eta$ must be a semilattice **isomorphism** (order isomorphism `Y ≃o Z`).
   - **Counterexample**: `Papers.arxiv_2307_03540.iso_prop_homomorphism_counterexample` (`Y₁ = PUnit`, `Y₂ = Bool`, constant fiber `TrivialSkewLeftBrace (ZMod 2)`, `η(*) = false`).
   - **Repaired statement**: `Papers.arxiv_2307_03540.StrongSemilatticeSkewBraceEquiv`, `Papers.arxiv_2307_03540.strongSemilatticeEquivEquivWeakLeftBraceEquiv`, and `Papers.arxiv_2307_03540.strongSemilattice_equiv_iff`.

2. **Evenness of the LCM period on degenerate finite fibers** (Section 2, Corollary `cor_period_index` at `arXiv.tex:618-619`):
   - **Original statement**: States that for a finite dual weak brace $S = [Y; B_\alpha; \phi_{\alpha,\beta}]$, the associated solution $r$ satisfies $r^{2k+1} = r$ with $2k = \mathrm{lcm}\{p(r_\alpha) \mid \alpha \in Y\}$.
   - **Discrepancy**: When every fiber $B_\alpha$ is a one-element (trivial subsingleton) skew brace, $p(r_\alpha) = 1$ for every $\alpha \in Y$, so $\mathrm{lcm}_\alpha\, p(r_\alpha) = 1$ is odd rather than even ($2k = 1$ has no solution in $\mathbb{N}$).
   - **Counterexample**: `Papers.arxiv_2307_03540.cor_period_index_subsingleton_counterexample` ($Y = \mathrm{PUnit}$, single subsingleton fiber, giving $m = 1$ and $\neg \exists k,\, 2k = m$).
   - **Repaired statements**: `Papers.arxiv_2307_03540.cor_period_index_unconditional` (general identity $r^{m+1} = r$ for $m = \mathrm{lcm}_\alpha\, p(r_\alpha) \ge 1$) and `Papers.arxiv_2307_03540.cor_period_index` ($2k = m$ whenever `∃ α : Y, Nontrivial (B α)`).

3. **First Isomorphism Theorem: image fullness and quotient injectivity** (Section 3, Theorem `teo_omo` parts (1) and (3) at `arXiv.tex:737-751`):
   - **Original statement**: States unconditionally for a homomorphism $\phi : S \to T$ of dual weak braces that (1) $\mathrm{Im}\,\phi$ is a dual weak sub-brace of $T$ (which by definition contains all idempotents $E(T)$), and (3) the induced homomorphism $\widetilde{\phi} : S / \ker\phi \to T$ is injective (a monomorphism).
   - **Discrepancy**:
     - Part (1): $\mathrm{Im}\,\phi$ is always a dual weak brace in its own right (`HomRange f`), and is a full dual weak sub-brace of $T$ if and only if $E(T) \subseteq \mathrm{Im}\,\phi$.
     - Part (3): Since the congruence $\sim_{\ker\phi}$ only identifies elements sharing the same idempotent ($a^0 = b^0$), $\widetilde{\phi}$ is injective if and only if $\phi$ separates distinct idempotents of $S$.
   - **Counterexamples**: `Papers.arxiv_2307_03540.teo_omo_part1_counterexample` and `Papers.arxiv_2307_03540.teo_omo_part3_counterexample`.
   - **Repaired statements**: `Papers.arxiv_2307_03540.rangeWeakLeftBrace`, `Papers.arxiv_2307_03540.range_eq_weakSubbrace_iff`, `Papers.arxiv_2307_03540.teo_omo_lift_injective_iff`, `Papers.arxiv_2307_03540.teo_omo_factorization`, and `Papers.arxiv_2307_03540.quotientKerEquivHomRange`.

4. **Missing inverse-closure or finiteness hypothesis for endomorphism-invariant subsemigroups** (Section 4, Example 2 at `arXiv.tex:818-820`):
   - **Original statement**: States unconditionally that every full endomorphism-invariant subsemigroup $I$ of $(S, +)$ in a dual weak brace $(S, +, \circ)$ is a strong left ideal of $S$.
   - **Discrepancy**: Unlike the rest of Section 4 (which specifies *inverse* additive subsemigroups), Example 2 omits closure under additive negation $-a \in I$ (or finiteness of $S$, which implies negation closure for any additively closed subset). Over an infinite non-abelian group such as the unit group $1 + J_1 \subset \mathbb{Z}\langle x, y \rangle / J_9$ viewed as a trivial skew brace, the full additive subsemigroup $I = \mathbb{N} \cdot z$ generated by the $8$-fold group commutator $z = [[x,y],[[x,[x,y]],[y,[x,y]]]]$ is invariant under every additive endomorphism $\varphi \in \mathrm{End}(S, +)$ (since $\varphi(z) = z^{D^4}$ with $D^4 \ge 0$), yet $-z \notin I$ because $z$ has infinite order, so $I$ is neither a left ideal nor a strong left ideal.
   - **Counterexample**: `Papers.arxiv_2307_03540.endInvariant_not_strongLeftIdeal_counterexample`.
   - **Repaired statements**: `Papers.arxiv_2307_03540.strongLeftIdealOfEndInvariant` (assuming closure under `-`), `Papers.arxiv_2307_03540.neg_mem_of_add_mem_of_finite`, and `Papers.arxiv_2307_03540.strongLeftIdealOfEndInvariant_of_finite` (assuming `[Finite S]`).

5. **Unbounded fiber indices in strong semilattices: left annihilator nilpotency** (Section 5, Proposition `pro_right_balpha` at `arXiv.tex:1058-1061`):
   - **Original statement**: Claims without a boundedness or finiteness assumption on $Y$ that if each skew brace $B_\alpha$ is left annihilator nilpotent of index $k_\alpha$, then $S = [Y; B_\alpha; \phi_{\alpha,\beta}]$ is left annihilator nilpotent of index $\max_{\alpha \in Y} k_\alpha$.
   - **Discrepancy**: Over an infinite semilattice $Y$ with unbounded fiber indices $\{k_\alpha \mid \alpha \in Y\}$, $\max_{\alpha \in Y} k_\alpha$ does not exist and $S$ fails to be left annihilator nilpotent (moreover, $Y$ must be nonempty for the index formula).
   - **Counterexample**: `Papers.arxiv_2307_03540.dihedralCounterexampleBundle` and `Papers.arxiv_2307_03540.pro_right_balpha_infinite_counterexample` over $Y = (\mathbb{N}, \min)$ with fibers $\mathrm{TrivialSkewLeftBrace}(\mathrm{Additive}(D_{2^{n+1}}))$ and trivial connecting maps for $m < n$.
   - **Repaired statements**: `Papers.arxiv_2307_03540.pro_right_balpha_converse_of_bddAbove` (under `Nonempty Y` and `BddAbove`), `Papers.arxiv_2307_03540.pro_right_balpha_of_finite`, and `Papers.arxiv_2307_03540.pro_right_balpha_index_of_finite`.

6. **Six-element brace ideal typo** (Section 6, Example at `arXiv.tex:1148-1150`):
   - **Original statement**: On the six-element brace $B = (\mathbb{Z}_6, +, \circ)$ with $a \circ b = a + (-1)^a b$, writes $I := \{0, 1, 2\}$ as an ideal with $\mathrm{Ann}(I) = I$ and $\mathrm{Ann}(B/I) = B/I$.
   - **Discrepancy**: $\{0, 1, 2\} \subseteq \mathbb{Z}_6$ is not closed under addition ($1 + 2 = 3 \notin \{0, 1, 2\}$) and is therefore not an ideal; the intended three-element ideal is $\{0, 2, 4\}$.
   - **Counterexample**: `Papers.arxiv_2307_03540.zmod6_example_counterexample` on `ZMod6FlipBrace`.
   - **Repaired construction & theorem**: `Papers.arxiv_2307_03540.zmod6Ideal` ($\{0, 2, 4\}$) and `Papers.arxiv_2307_03540.zmod6_example_repaired`.

7. **Lower annihilator series indexing convention** (Section 6, Definition at `arXiv.tex:1251-1264`):
   - **Original statement**: Defines the nilpotency index $c$ via $\mathrm{Ann}_c(S) = S$ while writing the lower annihilator series as $E(S) = \Gamma_{c+1}(S) \subseteq \Gamma_c(S) \subseteq \cdots \subseteq \Gamma_0(S) = S$.
   - **Discrepancy**: By the adjunction $\Gamma_i(S) \le \mathrm{Ann}_m(S) \iff S = \mathrm{Ann}_{m+i}(S)$, $\mathrm{Ann}_c(S) = S$ holds if and only if $\Gamma_c(S) = E(S)$ (so $c$ is already the minimal $c$ with $\Gamma_c(S) = E(S)$, whereas $c+1$ is off by $1$; $\Gamma_{c+1}(S) = E(S)$ follows a fortiori by antitonicity).
   - **Formalized resolution**: `Papers.arxiv_2307_03540.lowerAnnIdeal_eq_bot_iff_upperAnnSeries_eq_top` and `Papers.arxiv_2307_03540.annihilatorNilpotencyIndex_eq_sInf_lowerAnnIdeal_succ` (under `IsAnnihilatorNilpotent S hD`).

8. **Unbounded fiber indices in strong semilattices: annihilator nilpotency** (Section 6, final Proposition at `arXiv.tex:1270-1274`):
   - **Original statement**: Claims unconditionally that if each fiber $B_\alpha$ is annihilator nilpotent of index $k_\alpha$, then $S = [Y; B_\alpha; \phi_{\alpha,\beta}]$ is annihilator nilpotent of index $\max_{\alpha \in Y} k_\alpha$.
   - **Discrepancy**: As in item 5, over an infinite semilattice $Y$ with unbounded fiber indices $\{k_\alpha \mid \alpha \in Y\}$, $\max_{\alpha \in Y} k_\alpha$ does not exist and $S$ fails to be annihilator nilpotent.
   - **Counterexample**: `Papers.arxiv_2307_03540.dihedralBundle` and `Papers.arxiv_2307_03540.annihilator_nilp_balpha_infinite_counterexample` over $Y = (\mathbb{N}, \min)$ with dihedral fibers and cast homomorphisms.
   - **Repaired statements**: `Papers.arxiv_2307_03540.annihilator_nilp_balpha_converse_of_bddAbove` (under `Nonempty Y` and `BddAbove`) and `Papers.arxiv_2307_03540.annihilator_nilp_balpha_of_finite`.

No compiled claims from `arXiv:2307.03540` are omitted; every claim is formalized together with explicit counterexamples, convention resolution, and sharp repairs for all eight items above.
