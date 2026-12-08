# Perturbation Method in Orlicz Sequence Spaces (`arXiv:2304.11647v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors:** Hristina Topalova and Nadia Zlateva
- **Title:** *Perturbation Method in Orlicz Sequence Spaces*
- **Source:** `arXiv:2304.11647v1` (*Set-Valued and Variational Analysis*, DOI:
  `10.1007/s11228-024-00715-5`)
- **Umbrella module:** `Papers/arxiv_2304_11647/` (`Papers.arxiv_2304_11647`)
- **Formalization notes & notes:** `## Formalization Notes`

## Formalization Notes

**Paper:** Hristina Topalova and Nadia Zlateva, *Perturbation Method in Orlicz Sequence Spaces*,
`arXiv:2304.11647v1` (DOI: `10.1007/s11228-024-00715-5`).

The notes below record three statement and proof-step discrepancies identified in the compiled TeX
source `main.tex` of `arXiv:2304.11647v1`, together with compiling
Lean counterexamples on genuine Banach and metric-cone spaces satisfying the paper's standing
assumptions and the corresponding amended statements proved in the formalization.

---

### 1. Unbounded Closed Domains in the Finite-Dimensional `wpmc` Remark (Section 2, line 154)

- **Source location (`arXiv:2304.11647v1`):** `main.tex`, Section 2,
  line 154 (immediately following equation `(2.3)`).
- **Printed statement:** *"Clearly, if $X$ is finite dimensional and $S$ is closed then for any
  proper lower semicontinuous function $f : S \to \mathbb{R} \cup \{+\infty\}$ bounded below on $S$
  the problem $(f, S)$ is wpmc."*
- **Statement discrepancy:** Definition 2.1 (lines 137–138) requires the exact
  minimizer set $\Omega_f^S(0) = \mathrm{argmin}_S\, f$ to be **compact**. On the 1-dimensional
  Banach space $X = \mathbb{R}$ with the nonempty closed subset $S = \mathbb{R}$ and the constant
  function $f \equiv 0$, $f$ is proper, continuous (hence lower semicontinuous), and bounded below
  on $S$, yet $\Omega_f^S(0) = \mathbb{R}$ is noncompact and $\alpha(\Omega_f^S(t)) = +\infty$ for
  all $t \ge 0$, so $(f, S)$ is not `wpmc`.
- **Lean counterexample:**
  `Papers.arxiv_2304_11647.not_isWPMC_const_zero_real_univ` and
  `Papers.arxiv_2304_11647.const_zero_real_univ_discrepancy`
  (`Papers/arxiv_2304_11647/AbstractPerturbation.lean`).
- **Amended statement:** Adding boundedness of $S$ (`Bornology.IsBounded S`) ensures compactness
  of $S$ in finite dimensions and yields `wpmc`:
  `Papers.arxiv_2304_11647.isWPMC_of_finiteDimensional`
  (`Papers/arxiv_2304_11647/AbstractPerturbation.lean`).

---

### 2. Level-Set Closedness and Difference-Shift Openness in Theorem 2.5 (Section 2, lines 240–279)

- **Source location (`arXiv:2304.11647v1`):** `main.tex`, Section 2,
  Theorem 2.5 (equations `(2.7)`–`(2.10)`,
  lines 240–272) and its proof sketch (lines 275–279).
- **Printed statement and proof step:** Given a nonempty closed subset $S$ of a Banach space $X$,
  a Cantor measure $\gamma$ on $S$ (Definition 2.4, defined on closed
  subsets of $S$), a complete metric semigroup with zero $(\mathcal{P}, +, \rho)$ inside a
  semigroup $(\mathcal{P}_1, +)$ with $\mathcal{P}_1 = \mathcal{P} \cup \{f\}$, and set-valued maps
  $T_\varepsilon : \mathcal{P}_1 \to 2^S$ ($\varepsilon > 0$) satisfying `(2.7)`–`(2.10)`,
  Theorem 2.5 asserts that the set $U \subset \mathcal{P}$ defined by
  $g \in U \iff \bigcap_{\varepsilon > 0} T_\varepsilon(f + g) \neq \varnothing$ (printed with
  swapped subscript/argument as $T_{f+g}(\varepsilon)$ on line 269, and as $T_s$ omitting $f + g$
  on line 277) is a dense $G_\delta$ subset of $\mathcal{P}$. Line 279 justifies openness of
  $A_n = \{g \in \mathcal{P} : \exists s > 0,\, \gamma(T_s(f + g)) < 1/n\}$ by stating that
  *"because the addition is continuous, the set $\{g + h : \rho(0, h) < \delta\}$ is a
  neighbourhood of $g$ in $\mathcal{P}$."*
- **Statement and proof-step discrepancy:**
  1. **Statement hypotheses:** Conditions `(2.7)`–`(2.10)` neither require the level sets
     $T_\varepsilon(f + g)$ to be nonempty and closed in $S$ (which Definition 2.4 requires in
     order to apply monotonicity and Cantor intersection of $\gamma$) nor relate general nearby
     perturbations $g' \in \mathcal{P}$ around an arbitrary $g \in \mathcal{P}$ via a small
     increment in $\mathcal{P}_1$ (condition `(2.9)` only constrains elements near $0 \in
     \mathcal{P}$). On the Hilbert space $X = \ell_2(\mathbb{N}, \mathbb{R})$ with closed unit ball
     $S = B_{\ell_2}$, Cantor measure $\gamma = \alpha$ (`eNetNoncompactness`), and the complete
     metric positive cone $\mathcal{P} = \ell_\infty^+(\mathbb{N}, \mathbb{R})$ (`LpPosCone`) with
     $f = 0$, the gated tail-argmin map `gatedTailArgmin` satisfies `(2.7)`–`(2.10)` verbatim, yet
     the solution set $U = \{a \in \ell_\infty^+ : a_0 = 0\}$ has empty interior and is not dense
     in $\mathcal{P}$.
  2. **Forward cone-translation step (line 279):** In a positive cone such as
     $\mathcal{P} = [0, \infty)$ (`{t : ℝ // 0 ≤ t}`) or $\ell_\infty^+$, forward translates
     $\{g + h : \rho(0, h) < \delta\}$ of $g = 1$ lie in $[1, \infty)$ and omit $(1 - r, 1)$, so
     they do not form a neighborhood of $g$ in $\mathcal{P}$. (In contrast, the concrete proof of
     Theorem 2.3 on line 195 works inside the ambient vector space $\mathrm{span}\,\mathcal{P}$
     using differences $h = g' - g \in \mathrm{span}\,\mathcal{P}$.)
- **Lean counterexamples:**
  `Papers.arxiv_2304_11647.gatedTailArgmin_satisfies_printed_axioms_and_not_dense` and
  `Papers.arxiv_2304_11647.not_mem_nhds_add_ball_nonnegReal`
  (`Papers/arxiv_2304_11647/CantorVariational.lean`).
- **Amended statements:** Requiring $T_\varepsilon(f + g)$ to be nonempty closed subsets of $S$
  (and $T_\varepsilon(g)$ closed in $S$) together with difference-shift smallness in the ambient
  semigroup $\mathcal{P}_1$ around each $g \in \mathcal{P}$ yields that the $\gamma$-well-posed
  locus $W = \{g \in \mathcal{P} : \lim_{s \downarrow 0} \gamma(T_s(f + g)) = 0\}$ is a dense
  $G_\delta$ subset of $\mathcal{P}$ contained in $U$, and recovers Theorem 2.3 directly:
  `Papers.arxiv_2304_11647.isGDelta_and_dense_cantorWellPosedSet`,
  `Papers.arxiv_2304_11647.cantorWellPosedSet_subset_nonempty_iInter`,
  `Papers.arxiv_2304_11647.PerturbationSpace.isGDelta_and_dense_wpmcSet_via_abstract`, and
  `Papers.arxiv_2304_11647.PerturbationSpace.exists_lt_and_isWPMC_via_abstract`
  (`Papers/arxiv_2304_11647/CantorVariational.lean`).

---

### 3. Equality on `ℓ₁` in the Exterior Norm–Modular Display `(3.3)` (Section 3, line 317)

- **Source location (`arXiv:2304.11647v1`):** `main.tex`, Section 3,
  equation `(3.3)` (line 317).
- **Printed statement:** For a non-degenerate Orlicz function $M$,
  $$\sigma_M(x) \le \|x\|,\text{ if }\|x\|\le 1;\qquad \sigma_M(x) > \|x\|,\text{ if }\|x\| > 1.$$
- **Statement discrepancy:** Convexity of $M$ on $[0, \infty)$ with $M(0) = 0$ yields the
  non-strict inequality $\|x\| \le \sigma_M(x)$ and the strict unit bound $1 < \sigma_M(x)$ for
  $\|x\| > 1$, rather than strict inequality $\sigma_M(x) > \|x\|$ when $M$ is linear. In
  particular, for the non-degenerate Orlicz function $M(t) = t$ (which satisfies $\Delta_2$ at zero
  and generates $\ell_1$, studied in Proposition 5.1) and $x = 2 e_0 \in \ell_M$, one has
  $\|x\| = 2 > 1$ while $\sigma_M(x) = 2 = \|x\|$.
- **Lean counterexample:**
  `Papers.arxiv_2304_11647.exists_one_lt_norm_and_sigma_eq_norm_l1`
  (`Papers/arxiv_2304_11647/OrliczSpaces.lean`).
- **Amended statements:** Every non-degenerate Orlicz function satisfies both
  $\|x\| \le \sigma_M(x)$ (`Papers.arxiv_2304_11647.norm_le_eSigma_of_one_lt_norm`) and
  $1 < \sigma_M(x)$ (`Papers.arxiv_2304_11647.one_lt_eSigma_of_one_lt_norm`) whenever $\|x\| > 1$,
  which suffices for every downstream step in Sections 3 and 4 (unit-sphere characterization
  `(3.9)`, norm convergence in Lemma 3.1, and coercivity $\sigma_M(x) \to \infty$ as
  $\|x\| \to \infty$ in Theorem 4.3); when $M$ is strictly convex on $[0, \infty)$, the strict
  exterior inequality $\|x\| < \sigma_M(x)$ also holds
  (`Papers.arxiv_2304_11647.norm_lt_eSigma_of_one_lt_norm_of_strictConvexOn`,
  `Papers/arxiv_2304_11647/OrliczSpaces.lean`).

## Source & Attribution

- **Title**: *Perturbation Method in Orlicz Sequence Spaces*
- **Author(s)**: Hristina Topalova, Nadia Zlateva
- **Copyright**: Copyright © 2023 Hristina Topalova, Nadia Zlateva (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11647 (`arXiv:2304.11647v1`); DOI:
  https://doi.org/10.1007/s11228-024-00715-5; *Set-Valued and Variational Analysis*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` /
  `## Formalization Notes` files are an AI-generated mathematical formalization adapted from the source
  preprint. No endorsement by or affiliation with the original authors or copyright holders is
  implied.

## Scope

This directory provides a complete, `sorry`-free Lean 4 formalization of `arXiv:2304.11647v1`
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Every definition,
characterization, lemma, theorem, proposition, corollary, and mathematical remark across
Sections 1–5 of `main.tex` is formalized directly on canonical
normed, Banach, Orlicz, and $\ell_p$ sequence-space carriers, with zero external megatheorems and
zero conditional conjecture assumptions.

## Mathematical Overview

Topalova and Zlateva develop a variational perturbation principle adapted to the coordinate modular
$\sigma_M(x) = \sum_{n=0}^\infty M(|x_n|)$ of an Orlicz sequence space $\ell_M$ whose Orlicz
function $M$ is non-degenerate and satisfies the $\Delta_2$ condition at zero:

1. **Abstract perturbation spaces and Cantor measures (Section 2):** Rather than perturbing a
   proper lower semicontinuous bounded-below functional $f : X \to \mathbb{R} \cup \{+\infty\}$ to
   achieve a singleton minimum (Tikhonov well-posedness), the problem $(f, S)$ on a nonempty closed
   set $S \subseteq X$ is perturbed within a complete positive cone $(\mathcal{P}, \|\cdot\|_{\mathcal{P}})$
   of bounded continuous functions so that $(f + g, S)$ becomes *well-posed modulo compact*
   (`wpmc`), characterized via Kuratowski's $\varepsilon$-net index of noncompactness by
   $\lim_{t \downarrow 0} \alpha(\Omega_{f+g}^S(t)) = 0$ (Theorem 2.3), together with an abstract
   Cantor-measure formulation (Definition 2.4 and Theorem 2.5).
2. **Orlicz sequence spaces and $\Delta_2$ at zero (Section 3):** On the Luxemburg-normed Orlicz
   sequence space $\ell_M$, non-degeneracy yields $\ell_M \subseteq c_0$, while $\Delta_2$ at zero
   implies boundedness and continuity of $\sigma_M$ on norm-bounded sets, characterizes Tikhonov
   well-posedness of $\sigma_M$ at the origin (Lemma 3.1), and gives Schauder basis convergence of
   the coordinate projections $P_N$.
3. **Weighted modular perturbations and variational principles on $\ell_M$ (Section 4):** Under
   $\Delta_2$ at zero, the cone $\mathcal{P} = \{g_a : a \in \ell_\infty^+\}$ of weighted modulars
   $g_a(x) = \sum_{n=0}^\infty a_n M(|x_n|)$ with $\|g_a\|_{\mathcal{P}} = \|a\|_\infty$ consists
   of locally Lipschitz convex functions (Lemma 4.1) and forms a perturbation space on every
   nonempty closed bounded subset of $\ell_M$ (Lemma 4.2). Coercive localization yields the global
   additive Orlicz variational principle (Theorem 4.3), the bounded-domain subtractive variational
   principle producing weights $a_n \in [\delta, \varepsilon]$ for which $f - g_a$ attains a global
   minimum (Theorem 4.4), and a weak Stegall supporting-hyperplane principle via convex
   subgradients of $g_a$.
4. **Smooth bump non-existence applications (Section 5 & Section 1):** Applying Theorem 4.4 to the
   reciprocal-square penalty $f(x) = b(x)^{-2}$ (with $f(x) = +\infty$ when $b(x) = 0$) rules out:
   - nontrivial Fréchet differentiable bumps on $\ell_1$ (Proposition 5.1) and on any $\ell_M$ with
     $\limsup_{t \downarrow 0} M(t)/t > 0$;
   - nontrivial Fréchet differentiable bumps with first-order remainder $O(\|h\|^p)$ ($p \in (1, 2]$)
     when $\limsup_{t \downarrow 0} M(t)/t^p = +\infty$ (Proposition 5.2), and hence $O(\|h\|^q)$
     ($q > p$) bumps on $\ell_p$ for all $p \in (1, 2]$;
   - nontrivial twice Gâteaux differentiable (and $C^2$) bumps on $\ell_M$ when
     $\lim_{t \downarrow 0} M''(t) = +\infty$ (Proposition 5.3), and in particular on $\ell_p$ for
     all $p \in (1, 2)$, contrasted with an explicit $C^\infty$ nontrivial bump on $\ell_2$.

## Module Architecture and Source Correspondence

| Module | Source coverage (`arXiv:2304.11647v1`) | Principal Lean declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2304_11647/AbstractPerturbation.lean` | Section 2 (lines 108–212): $\varepsilon$-net noncompactness $\alpha$, Kuratowski intersection theorem, $\Omega_f^S(\varepsilon)$, `(2.1)`, Definition 2.1 (`wpmc`), Tikhonov & finite-dimensional remarks, `(2.3)`, Definition 2.2, Theorem 2.3 | `eNetNoncompactness`, `kuratowski_iInter_of_eNetNoncompactness_tendsto_zero`, `epsArgmin`, `epsArgmin_add_subset`, `IsWPMC`, `IsTikhonovWellPosed`, `isWPMC_iff_tendsto_eNetNoncompactness`, `isWPMC_of_finiteDimensional`, `PerturbationSpace`, `PerturbationSpace.isGDelta_and_dense_wpmcSet`, `PerturbationSpace.exists_lt_and_isWPMC` |
| `Papers/arxiv_2304_11647/CantorVariational.lean` | Section 2 (lines 213–280): Definition 2.4 (Cantor measures & classical examples), $\gamma$-well-posedness, Theorem 2.5 & recovery of Theorem 2.3 | `IsCantorMeasure`, `isCantorMeasure_ediam`, `isCantorMeasure_eNetNoncompactness`, `isCantorMeasure_eKuratowskiMeasure`, `IsGammaWellPosed`, `IsGammaWellPosed.nonempty_epsArgmin_zero`, `isGDelta_and_dense_cantorWellPosedSet`, `PerturbationSpace.isGDelta_and_dense_wpmcSet_via_abstract` |
| `Papers/arxiv_2304_11647/OrliczSpaces.lean` | Section 3 (lines 281–318): general & degenerate Orlicz functions, $\ell_M$, projections $P_N, P_N^\perp$, modular $\sigma_M$, `(3.1)`–`(3.3)`, $\ell_p \simeq \ell_{t^p}$ | `IsGeneralOrliczFunction`, `IsDegenerateOrliczFunction`, `OrliczSeqSpace`, `eSigma`, `sigma`, `projN`, `projComplN`, `tendsto_coord_zero`, `lpLinearIsometryEquiv`, `l1LinearIsometryEquiv` |
| `Papers/arxiv_2304_11647/OrliczDelta2.lean` | Section 3 (lines 319–416): $\Delta_2$ at zero `(3.4)`–`(3.10)`, Lemma 3.1, `(3.11)`, Schauder basis convergence | `delta2AtZero_iff_liminf_pos`, `bddAbove_sigma_closedBall`, `continuous_sigma_of_delta2AtZero`, `norm_eq_one_iff_sigma_eq_one`, `delta2AtZero_iff_strong_min_sigma`, `tendsto_diam_sigma_sublevel_zero`, `tendsto_partialSum_basisVec` |
| `Papers/arxiv_2304_11647/OrliczVariational.lean` | Section 4 (lines 417–568) & Lemma 3.1 bridge: $\nu(t)$, $\varphi(t)$, weighted modular $g_a$, Lemma 4.1, Lemma 4.2, Theorem 4.3, Theorem 4.4, weak Stegall supporting-functional consequence | `delta2AtZero_iff_isTikhonovWellPosed_eSigma`, `ballSupSigma`, `diamSublevelSigma`, `weightedSigma`, `lipschitzOnWith_weightedSigma_closedBall`, `orliczPerturbationSpace`, `exists_lt_and_min_add_weightedSigma`, `exists_Icc_and_min_sub_weightedSigma`, `exists_subgradient_weightedSigma_and_min_sub_dual`, `exists_lt_and_min_sub_dual_of_delta2AtZero` |
| `Papers/arxiv_2304_11647/SmoothBumpPenalty.lean` | Section 5 (lines 569–644) & Section 1 (lines 91–95): nontrivial bumps, penalty `(5.1)`, Proposition 5.1 & linear-slope Orlicz generalization, Proposition 5.2 & $\ell_p$ ($p \in (1, 2]$, $q > p$) corollary | `IsNontrivialBump`, `bumpPenalty`, `not_exists_differentiable_nontrivialBump_of_limsup_div_id_pos`, `not_exists_differentiable_nontrivialBump_l1`, `isBigO_symmSecondDiff_inv_sq`, `not_exists_differentiable_isBigO_rpow_nontrivialBump`, `not_exists_differentiable_isBigO_rpow_nontrivialBump_lp` |
| `Papers/arxiv_2304_11647/SmoothBumpApplications.lean` | Section 5 (lines 647–668) & Section 1 (lines 95–99): Gâteaux & second Gâteaux derivatives, Proposition 5.3, $\ell_p$ ($p \in (1, 2)$) twice-Gâteaux / $C^2$ corollaries, $\ell_2$ $C^\infty$ bump & sharpness witnesses | `IsGateauxDifferentiable`, `IsTwiceGateauxDifferentiable`, `ContDiff.isTwiceGateauxDifferentiable`, `tendsto_symmSecondDiff_of_hasDerivAt_second`, `not_exists_twiceGateauxDifferentiable_nontrivialBump`, `not_exists_twiceGateauxDifferentiable_nontrivialBump_lp`, `exists_contDiff_top_nontrivialBump_l2`, `power_satisfies_smoothBump_obstruction_hypotheses` |

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2304_11647
```
