# Spectral Gap of the Symmetric Inclusion Process (`arXiv:2303.16607v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Seonwoo Kim and Federico Sau, *"Spectral gap of the symmetric inclusion
process"*, verified entirely under **standard Lean axioms** (`[propext, Classical.choice,
Quot.sound]`) with zero `sorry`s and zero external axiomatized pillars.

## Formalization Notes

The notes below record localized formula and proof-step discrepancies encountered while
formalizing `main.tex` (Kim and Sau, *"Spectral gap of the
symmetric inclusion process"*, `arXiv:2303.16607v2`, DOI `10.1214/24-aap2085`). None of the three
items below affects the main theorems (Theorems 1.1 and 1.3, Corollary 1.2), all of which are
proved in full under standard Lean axioms.

### 1. Missing Factorial Factor $(k - \ell)!$ in Iterated Annihilation Identities

- **Source location**: `main.tex`, Eq. (2.2) (line 407) and Lemma 2.2 proof, Eq. (2.4)
  (lines 453 and 457).
- **Source statement**: For $k > \ell \in \mathbb{N}$, $g \in \mathbb{R}^{\Xi_\ell}$, and
  $\eta \in \Xi_k$, Eq. (2.2) writes
  $$(\mathfrak{a}_k \circ \cdots \circ \mathfrak{a}_{\ell+1}) g(\eta) =
    \sum_{\zeta \in \Xi_\ell} \left(\prod_{x \in V} \binom{\eta_x}{\zeta_x}\right) g(\zeta),$$
  and for $\ell = 1$, $g(\delta_x) = \psi(x)$, lines 453 and 457 identify
  $(\mathfrak{a}_k \circ \cdots \circ \mathfrak{a}_2) g(\eta)$ with
  $f_{\psi, k}(\eta) = \sum_{x \in V} \psi(x) \eta_x$.
- **Mathematical note**: Removing $m = k - \ell$ particles sequentially with multiplicity weights
  $\eta_x$ counts each unordered choice of $\ell$ particles (leaving $m$ removed particles)
  $(k - \ell)!$ times rather than once. Thus the exact combinatorial identity carries a prefactor
  $(k - \ell)!$:
  $$(\mathfrak{a}_k \circ \cdots \circ \mathfrak{a}_{\ell+1}) g(\eta) =
    (k - \ell)! \sum_{\zeta \in \Xi_\ell}
      \left(\prod_{x \in V} \binom{\eta_x}{\zeta_x}\right) g(\zeta),$$
  and for $\ell = 1$,
  $(\mathfrak{a}_k \circ \cdots \circ \mathfrak{a}_2) g(\eta) = (k - 1)! \, f_{\psi, k}(\eta)$.
- **Formalization resolution & witnesses**:
  - Amended identities proved in [`Lookdown.lean`](Papers/arxiv_2303_16607/Lookdown.lean) (`annIter_apply_eq`,
    `annIter_one_apply`) and [`SIPBounds.lean`](Papers/arxiv_2303_16607/SIPBounds.lean) (`liftOneEigenfun_eq_annIter`,
    `neg_sipGen_liftOneEigenfun`).
  - Compiling connected-graph counterexamples ($K_2$, $k = 3$, $\ell = 1$, $\alpha \equiv 1$,
    $\psi = (1, -1)$) in [`SIPExamples.lean`](Papers/arxiv_2303_16607/SIPExamples.lean):
    - `erratum_annIter_missing_factorial_counterexample` (`annIter` evaluates to `6`, whereas the
      unscaled binomial sum evaluates to `3`);
    - `erratum_liftOne_missing_factorial_counterexample` (`annIter` evaluates to `6`, whereas
      `liftOneEigenfun` evaluates to `3`).

### 2. Literal Equivalence Claim in Eigenfunction Subspace Decomposition (Lemma 3.2)

- **Source location**: `main.tex`, Lemma 3.2 (lines 565–570).
- **Source statement**: *"For $k \in \mathbb{N}$, we have $-L_k f = \lambda f$ if and only if
  $f \in \mathrm{Im}\,\mathfrak{a}_k$ or $f \in \mathrm{Ker}\,\mathfrak{a}_{k-1}^\dagger$."*
- **Mathematical note**: Because $L^2(\mu_{\alpha, k}) = \mathrm{Im}\,\mathfrak{a}_k \oplus_\perp
  \mathrm{Ker}\,\mathfrak{a}_{k-1}^\dagger$ is an orthogonal $-L_k$-invariant direct-sum
  decomposition (Proposition 3.1, Eqs. (2.3) and (3.3)), both literal
  directions of the stated "if and only if" fail when $\lambda$ is not tracked across the direct
  summands:
  - **($\Leftarrow$) direction**: an arbitrary vector $f \in \mathrm{Im}\,\mathfrak{a}_k$ (or in
    $\mathrm{Ker}\,\mathfrak{a}_{k-1}^\dagger$) need not be an eigenfunction for any $\lambda$; for
    instance, summing eigenfunctions with distinct eigenvalues produces a non-eigenfunction inside
    $\mathrm{Im}\,\mathfrak{a}_k$.
  - **($\Rightarrow$) direction**: whenever $\mathrm{Im}\,\mathfrak{a}_k$ and
    $\mathrm{Ker}\,\mathfrak{a}_{k-1}^\dagger$ share a common eigenvalue $\lambda$, summing nonzero
    $\lambda$-eigenfunctions from each summand gives a $\lambda$-eigenfunction $f = f_1 + f_2$
    lying in neither $\mathrm{Im}\,\mathfrak{a}_k$ nor $\mathrm{Ker}\,\mathfrak{a}_{k-1}^\dagger$.
  The valid statement needed for Section 3.3 is: for any nonzero $\lambda$-eigenfunction $f$ of
  $-L_k$, its orthogonal projections onto $\mathrm{Im}\,\mathfrak{a}_k$ and
  $\mathrm{Ker}\,\mathfrak{a}_{k-1}^\dagger$ are each $\lambda$-eigenfunctions, so if $f$ is
  nonzero (respectively nonconstant), at least one projection is a nonzero (respectively
  nonconstant) $\lambda$-eigenfunction lying in $\mathrm{Im}\,\mathfrak{a}_k$ or in
  $\mathrm{Ker}\,\mathfrak{a}_{k-1}^\dagger$.
- **Formalization resolution & witnesses**:
  - Repaired equivalence and projection theorems proved in [`SIPBounds.lean`](Papers/arxiv_2303_16607/SIPBounds.lean)
    (`neg_sipGen_add_eq_smul_iff`, `exists_eigenfunction_in_range_annOp_or_ker_creOp`,
    `exists_nonconst_eigenfunction_in_range_annOp_or_ker_creOp`).
  - Compiling connected-graph counterexamples in [`SIPExamples.lean`](Papers/arxiv_2303_16607/SIPExamples.lean):
    - `erratum_eigenfunction_decomposition_mpr_counterexample` ($K_2$, $k = 2$, $\alpha \equiv 1$):
      exhibits $f \in \mathrm{Im}\,\mathfrak{a}_2 \setminus \{0\}$ such that
      $-L_2 f \ne \lambda f$ for every $\lambda \in \mathbb{R}$;
    - `erratum_eigenfunction_decomposition_mp_counterexample` (unweighted $4$-cycle $C_4$,
      $k = 2$, $\alpha \equiv 1$): exhibits nonzero $f_1 \in \mathrm{Im}\,\mathfrak{a}_2$ and
      nonzero $f_2 \in \mathrm{Ker}\,\mathfrak{a}_1^\dagger$ both with eigenvalue $\lambda = 4$,
      so $f = f_1 + f_2$ satisfies $-L_2 f = 4 f$ while $f \notin \mathrm{Im}\,\mathfrak{a}_2$
      and $f \notin \mathrm{Ker}\,\mathfrak{a}_1^\dagger$.

### 3. Mixed-Degree Simplex Uniqueness Step in Proof of Lemma 4.2

- **Source location**: `main.tex`, proof of Lemma 4.2 (lines 780–792).
- **Source statement**: After writing a polynomial eigenfunction $f$ of $\mathcal{L}$ on
  $\Delta_V$ as a mixed-degree Poisson expansion
  $f(\zeta) = \sum_{\ell=0}^k \Lambda_\ell g_\ell(\zeta)$, the proof deduces from
  $$\sum_{\ell=0}^k \sum_{\eta \in \Xi_\ell}
      \{L_\ell g_\ell(\eta) + \lambda g_\ell(\eta)\} \prod_{x \in V} \frac{\zeta_x^{\eta_x}}{\eta_x!}
    = 0 \qquad (\forall \zeta \in \Delta_V)$$
  that this *"holds for all $\zeta \in \Delta_V$ if and only if each term in the bracket equals
  zero."*
- **Mathematical note**: While $\Lambda_\ell$ is injective on $\Delta_V$ for each single
  homogeneous degree $\ell$ (`bepLambda_injOn_simplexSet`), polynomials of different homogeneous
  degrees are linearly dependent on $\Delta_V$ because $\sum_{x \in V} \zeta_x = 1$ on $\Delta_V$.
  Thus a vanishing sum $\sum_{\ell=0}^k \Lambda_\ell h_\ell = 0$ on $\Delta_V$ does not imply
  $h_\ell = 0$ for each $\ell$. Lemma 4.2 itself remains valid: multiplying lower-degree monomials
  by powers of $\sum_{x \in V} \zeta_x$ homogenizes any polynomial of degree at most $k$ on
  $\Delta_V$ into the single homogeneous image $\Lambda_k(\mathbb{R}^{\Xi_k})$, where single-degree
  injectivity (`bepLambda_injOn_simplexSet`) applies directly.
- **Formalization resolution & witness**:
  - Repaired proof by simplex homogenization proved in [`BEPOperator.lean`](Papers/arxiv_2303_16607/BEPOperator.lean)
    (`exists_bepLambda_eq_eval_on_simplex_of_totalDegree_le`) and [`BEPSpectral.lean`](Papers/arxiv_2303_16607/BEPSpectral.lean)
    (`exists_sipGen_eigenfunction_of_bepL2Op_eigenfunction`).
  - Compiling connected-graph counterexample in [`BEPTheorem.lean`](Papers/arxiv_2303_16607/BEPTheorem.lean):
    `erratum_lemma42_mixed_degree_counterexample` exhibits the genuine nonconstant eigenfunction
    $f(\zeta) = \zeta_0 - \zeta_1$ of $\mathcal{L}$ with eigenvalue $-2 < 0$ on $K_2$
    ($\alpha \equiv 1$) expanded as $f = \Lambda_0 g_0 + \Lambda_1 g_1$ on $\Delta_{\mathrm{Fin}\,2}$,
    where $\sum_{\ell=0}^1 \Lambda_\ell (L_\ell g_\ell + 2 g_\ell) = 0$ on $\Delta_{\mathrm{Fin}\,2}$
    yet both $L_0 g_0 + 2 g_0 \ne 0$ and $L_1 g_1 + 2 g_1 \ne 0$.

## Source & Attribution

- **Title**: *Spectral gap of the symmetric inclusion process*
- **Author(s)**: Seonwoo Kim, Federico Sau
- **Copyright**: Copyright © 2023 Seonwoo Kim, Federico Sau (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.16607 (`arXiv:2303.16607v2`); DOI: https://doi.org/10.1214/24-aap2085; The Annals of Applied Probability
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Highlights

All compiled mathematical theorems, propositions, lemmas, corollaries, concrete graph examples,
and Appendix A lookdown results from `main.tex` are formalized inside
`namespace Papers.arxiv_2303_16607` on shared `Mathlib`, `TauCeti`, and `PaperLib` carriers
under standard Lean axioms:

- **Main Theorem 1.1 & Corollary 1.2 (`SIPBounds.lean`)**: `spectral_gap_SIP`,
  `spectral_gap_SIP_of_connected`, `aldous_identity_SIP`, and `aldous_identity_SIP_of_connected`,
  establishing $(1 \wedge \alpha_{\min})\,\mathrm{gap}_{\mathrm{RW}}(G, \alpha) \le
  \mathrm{gap}_{\mathrm{SIP}}(G, \alpha) \le \mathrm{gap}_{\mathrm{RW}}(G, \alpha)$ and the
  identity $\mathrm{gap}_{\mathrm{SIP}} = \mathrm{gap}_{\mathrm{RW}}$ when $\alpha_{\min} \ge 1$.
- **Main Theorem 1.3 (`BEPTheorem.lean`)**: `spectral_gap_BEP`, `spectral_gap_BEP_of_connected`,
  `aldous_identity_BEP`, `aldous_identity_BEP_of_connected`, and `gapBEP_pos`, proving the same
  spectral gap inequalities and Aldous-type identity for $\mathrm{gap}_{\mathrm{BEP}}(G, \alpha)$
  together with the sandwich $\mathrm{gap}_{\mathrm{SIP}} \le \mathrm{gap}_{\mathrm{BEP}} \le
  \mathrm{gap}_{\mathrm{RW}}$ (`gapSIP_le_gapBEP`, `gapBEP_le_gapRW`).
- **Concrete Examples (`SIPExamples.lean`)**: full explicit spectrum
  $\frac{\ell}{n}(|\alpha| + \ell - 1)$ ($0 \le \ell \le k$) and unconditional all-$\alpha > 0$
  spectral gap identity on the complete graph (`isEigenvalue_neg_sipGen_completeGraphWeight_iff`,
  `aldous_identity_SIP_completeGraphWeight`), plus two-sided $O(1/m)$ sharpness of Lemma 3.4 on
  the 4-vertex path $P_4$ (`inf_gapRW_p4Weight_sharpness`).
- **Appendix A Lookdown Construction (`Lookdown.lean`)**: full general-$k$ proof of
  $\mathcal{S}_k \widehat{\mathcal{L}}_k = \mathcal{L}_k \mathcal{S}_k$ (`symmOp_lookdownGen`),
  $\mathfrak{a}_k L_{k-1} = L_k \mathfrak{a}_k$ (`annOp_sipGen`), non-reversibility of the lookdown
  process (`lookdown_not_reversible_counterexample`), and time-reversal intertwining
  (`topCreOp_lookdownRevGen`).

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2303_16607/`](Papers/arxiv_2303_16607/) | Umbrella import exporting all nine modules |
| [`Defs.lean`](Papers/arxiv_2303_16607/Defs.lean) | Support graph `supportGraph`, configuration space `Xi`, `rwGen`, `sipGen`, `sipMeasure` |
| [`ReversibleGap.lean`](Papers/arxiv_2303_16607/ReversibleGap.lean) | Reversible jump spectral gap, Rayleigh quotient, Courant--Fischer comparison |
| [`ReversibleMixing.lean`](Papers/arxiv_2303_16607/ReversibleMixing.lean) | Continuous-time $L^2$ contraction and two-sided total-variation mixing bounds |
| [`Lookdown.lean`](Papers/arxiv_2303_16607/Lookdown.lean) | Annihilation operators `annOp`/`annIter`, general-$k$ lookdown coupling, time-reversal |
| [`BEPOperator.lean`](Papers/arxiv_2303_16607/BEPOperator.lean) | Simplex $\Delta_V$, `bepPolyOp`/`bepGen`, Dirichlet IBP, Poisson intertwining `bepLambda` |
| [`SIPBounds.lean`](Papers/arxiv_2303_16607/SIPBounds.lean) | `creOp`, $\mathrm{Im}\,\mathfrak{a}_k \oplus_\perp \mathrm{Ker}\,\mathfrak{a}_{k-1}^\dagger$, Lemmas 3.3–3.4, Theorem 1.1, Corollary 1.2 |
| [`BEPSpectral.lean`](Papers/arxiv_2303_16607/BEPSpectral.lean) | Self-adjoint closure `bepNegL2Op`, polynomial eigenbasis, Lemmas 4.1–4.2 |
| [`BEPTheorem.lean`](Papers/arxiv_2303_16607/BEPTheorem.lean) | `gapBEP`, variational & spectral characterizations, Theorem 1.3, Note 3, `Fin 3` witnesses |
| [`SIPExamples.lean`](Papers/arxiv_2303_16607/SIPExamples.lean) | Complete-graph spectrum, $P_4$ sharpness, Formalization notes 1–2 counterexamples |

## Statement Notes & Discrepancies

Three localized discrepancies in intermediate formulas and proof steps of
`main.tex` are documented with compiling counterexamples and repaired
proofs in `## Formalization Notes` (`erratum_annIter_missing_factorial_counterexample`,
`erratum_liftOne_missing_factorial_counterexample`,
`erratum_eigenfunction_decomposition_mpr_counterexample`,
`erratum_eigenfunction_decomposition_mp_counterexample`, and
`erratum_lemma42_mixed_degree_counterexample`).
