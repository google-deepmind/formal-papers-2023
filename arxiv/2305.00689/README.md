# General Distance Balancing for Quantum Locally Testable Codes (`arXiv:2305.00689`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of *General Distance Balancing for Quantum Locally Testable Codes* by Adam Wills, Ting-Chun Lin, and Min-Hsiu Hsieh (`arXiv:2305.00689`).

Every compiled definition, lemma, fact, theorem, and corollary of `main.tex` is formalized and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), building on canonical shared carriers from `Mathlib`, `TauCeti`, `CslibFrontier`, and `PaperLib`.

## Source & Attribution

- **Title**: *General Distance Balancing for Quantum Locally Testable Codes*
- **Author(s)**: Adam Wills, Ting-Chun Lin, Min-Hsiu Hsieh
- **Copyright**: Copyright © 2023 Adam Wills, Ting-Chun Lin, Min-Hsiu Hsieh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.00689 (`arXiv:2305.00689v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2305_00689` under `Papers/arxiv_2305_00689/`:

- **`Papers/arxiv_2305_00689/Defs.lean`**: Classical and CSS code locality (`classicalLocality`, `cssLocality`), co-complexes (`coComplex`), independent checks (`HasIndependentChecks`), classical LTC soundness (`IsClassicalLTC`), the distance-balancing chain complex (`dbHX`, `dbHZ`, `dbPartial3`, `distanceBalanced`), chain identities ($\partial_1 \partial_2 = 0$, $\partial_2 \partial_3 = 0$), exact weight and locality bounds, and Fact 3.1 (`fact_convex_comb`, `fact_convex_comb_two`, `fact_counterexample_signed_weights`).
- **`Papers/arxiv_2305_00689/QuantumLTC.lean`**: Genuine Hilbert-space formulation of quantum LTCs on `InformationTheory.Coding.QubitHilbert Q` (`checkProjector`, `cssHamiltonian`, `cssCodespace`, tensor-product $t$-fattening `fattening`, distance observable `distanceObservable`, and `IsQuantumLTC`), exact syndrome-eigenspace decomposition (`isQuantumLTC_iff_syndrome`), co-complex soundness invariance (`isQuantumLTC_coComplex_iff`), and Lemma 2.1 (`componentSoundness_forward`, `componentSoundness_forward_sharp`, `componentSoundness_converse_repaired`, `componentSoundness_converse_equal`).
- **`Papers/arxiv_2305_00689/Witness.lean`**: Explicit `[[4, 2, 2]]` CSS code `fourTwoTwoCSS` (`hX = hZ = (1 1 1 1)`) with verified parameters (`logicalDim = 2`, `cssLocality = 4`, `xDist = zDist = 2`, classical soundness `4`, quantum soundness `2`) and disproof of the literal converse of Lemma 2.1 (`componentSoundness_converse_counterexample`).
- **`Papers/arxiv_2305_00689/DistanceBalancingParams.lean`**: Systematic pivot decomposition (`PivotData`, `exists_pivotData`) for full-row-rank binary matrices and Lemma 2.2 (`logicalDim_distanceBalanced`, `xDistENat_distanceBalanced`, `xDist_distanceBalanced`, `zDistENat_distanceBalanced`, `zDist_distanceBalanced`).
- **`Papers/arxiv_2305_00689/Soundness.lean`**: Lemma 3.1 (`kerd2tSoundness`), Lemma 3.2 (`kerd1Soundness`), and combined quantum LTC soundness (`distanceBalanced_isQuantumLTC`, `distanceBalanced_soundness_le_cap`).
- **`Papers/arxiv_2305_00689/MainResults.lean`**: Unconditional construction of a good classical LDPC code family with independent checks (`exists_good_ldpc_independent_checks`) via `CslibFrontier` expanders, graph powers, bipartite Tanner codes, and Varshamov local codes, followed by Theorem 1.1 (`genDBthm`), Corollary 1.1 (`cor_iterated_distance_balancing`), and the concrete joint non-vacuity witness (`nonvacuity_genDBthm_and_cor`).

## Statement Correspondence

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2305_00689` | Notes |
| :--- | :--- | :--- |
| Theorem 1.1 (`\label{genDBthm}`, `main.tex:67-70`) | `genDBthm` | General distance balancing `[[\Theta(t n), \Theta(t K), \Theta(t d_X), d_Z]]`, locality `\Theta(w)` (`w ≤ w' ≤ w + w₀`), soundness `\Omega(\rho / t)` for all `t ≥ 1` |
| Corollary 1.1 (`\label{cor}`, `main.tex:128-130`) | `cor_iterated_distance_balancing` | Iterated distance balancing `[[\Theta(n t^2), \Theta(K t^2), \Theta(D t)]]`, locality `\Theta(w)` (`w ≤ w'' ≤ w + w₁`), soundness `\Omega(\rho / t^2)` for all `t ≥ 1` |
| Lemma 2.1 (`\label{componentSoundness}`, `main.tex:233-238`) | `componentSoundness_forward`, `componentSoundness_forward_sharp`, `componentSoundness_converse_repaired`, `componentSoundness_converse_equal`, `componentSoundness_converse_counterexample` | Forward direction proved verbatim (and sharply without `1/2`); literal converse disproved on `fourTwoTwoCSS` and repaired sharply (see Formalization Notes) |
| Lemma 2.2 (`\label{DBresults}`, `main.tex:313-319`) | `logicalDim_distanceBalanced`, `xDistENat_distanceBalanced`, `xDist_distanceBalanced`, `zDistENat_distanceBalanced`, `zDist_distanceBalanced` | Direct linear-algebraic proof of `dim(C') = dim(C) dim(ker H)`, `d_X(C') = d_X(C) d(ker H)`, and `d_Z(C') = d_Z(C)` (for nontrivial `ker H`) |
| Fact 3.1 (`\label{fact}`, `main.tex:327-330`) | `fact_convex_comb`, `fact_convex_comb_two`, `fact_counterexample_signed_weights` | Repaired with explicit `0 ≤ λ_i`, with counterexample for signed weights (see Formalization Notes) |
| Lemma 3.1 (`\label{kerd2tSoundness}`, `main.tex:337-477`) | `kerd2tSoundness` | Exact soundness lower bound for `dbHZ C H` ($\partial_2^T$) |
| Lemma 3.2 (`\label{kerd1Soundness}`, `main.tex:479-636`) | `kerd1Soundness` | Exact soundness lower bound for `dbHX C H` ($\partial_1$) |
| Good classical LDPC family (`main.tex:641`) | `exists_good_ldpc_independent_checks` | Unconditional constant-rate, linear-distance, constant-locality family with `HasIndependentChecks` |
| Joint non-vacuity witness | `nonvacuity_genDBthm_and_cor` | Instantiates all hypotheses of `genDBthm` and `cor_iterated_distance_balancing` on `fourTwoTwoCSS` |

## Upstream Libraries Used

- **`PaperLib.InformationTheory.Coding.CSSCode.Basic`**: `QuantumCoding.CSSCode`, `Commutes`, `logicalDim`, `xDistENat`, `zDistENat`, `xDist`, `zDist`, `dist`, and quotient-homology dimension identities.
- **`PaperLib.InformationTheory.Coding.StabilizerCode.Defs`**: `InformationTheory.Coding.QubitHilbert`, `PauliOp`, `pauliX`, `pauliZ`, `toMatrix`, `toLin`, and `weight`.
- **`PaperLib.InformationTheory.Coding.SpherePacking`**: `TauCeti.hammingDistInf` and distance-to-code lemmas.
- **`TauCeti.InformationTheory.Coding.{Matrix,EuclideanDual,MinimumDistance.Basic}`**: `Matrix.checkedBy`, `Matrix.generatedBy`, `Submodule.euclideanDual`, and `Set.hammingMinDist`.
- **`CslibFrontier.Foundations.Combinatorics.Expander.{Existence,Power,BipartiteTanner}` & `CslibFrontier.Foundations.Data.Code.Varshamov`**: `Cslib.RotationMap.expander`, `pow`, `doubleCover`, `Cslib.BipartiteTanner.checkMatrix`, `relDist_mul_sub_le_hammingNorm_of_submodule`, and `Cslib.Code.exists_linearMap_injective_and_le_hammingDist`.

## Formalization Notes

During formalization of `arXiv:2305.00689`, two minor missing hypotheses/factors in intermediate statements of `main.tex` were identified, witnessed with compiling counterexamples under standard Lean axioms, and sharply repaired with zero impact on the main results (Theorem 1.1 and Corollary 1.1):

1. **Lemma 2.1 converse (`\label{componentSoundness}`, `main.tex:235`, `arXiv:2305.00689`)**:
   - The second sentence of Lemma 2.1 in `main.tex:235` states that if the classical codes $H_X$ and $H_Z$ each have soundness $\rho$, then $CSS(H_X, H_Z)$ has quantum soundness at least $\rho$. Under the normalized Hamiltonian $H_C = \frac{1}{n_X + n_Z} \sum_i \Pi_i$ (`main.tex:230`), a pure $X$-error activates only $Z$-checks while normalizing by $n_X + n_Z$, introducing a check-count factor $\min(n_X, n_Z)/(n_X + n_Z)$ (equal to $1/2$ when $n_X = n_Z$).
   - **Compiling counterexample**: `Papers.arxiv_2305_00689.componentSoundness_converse_counterexample` shows that for the `[[4, 2, 2]]` CSS code `Papers.arxiv_2305_00689.fourTwoTwoCSS` ($H_X = H_Z = (1\ 1\ 1\ 1)$, $n = 4$, $n_X = n_Z = 1$), both $H_X$ and $H_Z$ have classical soundness $4$, yet `¬ IsQuantumLTC fourTwoTwoCSS 4` (its exact quantum soundness is $2$, proved in `Papers.arxiv_2305_00689.isQuantumLTC_fourTwoTwoCSS_two`).
   - **Sharp repair**: `Papers.arxiv_2305_00689.componentSoundness_converse_repaired` proves that if $H_X$ has soundness $\rho_X$ and $H_Z$ has soundness $\rho_Z$, then $CSS(H_X, H_Z)$ has quantum soundness at least $\min(n_X \rho_X, n_Z \rho_Z)/(n_X + n_Z)$ (`Papers.arxiv_2305_00689.componentSoundness_converse_equal` specializes to $\frac{\min(n_X, n_Z)}{n_X + n_Z} \rho$ for $\rho_X = \rho_Z = \rho \ge 0$). When combined with Lemmas 3.1 and 3.2 in `Papers.arxiv_2305_00689.distanceBalanced_isQuantumLTC`, the factors $n_X'$ and $n_Z'$ cancel cleanly and yield the full $\Omega(\rho / t)$ and $\Omega(\rho / t^2)$ bounds of Theorem 1.1 and Corollary 1.1.

2. **Fact 3.1 (`\label{fact}`, `main.tex:328`, `arXiv:2305.00689`)**:
   - Fact 3.1 in `main.tex:328` states that if $a \ge b_1, \dots, b_k$ and $\sum_{i=1}^k \lambda_i = 1$, then $a \ge \sum_{i=1}^k \lambda_i b_i$, omitting the nonnegativity hypothesis $\lambda_i \ge 0$ (which is satisfied in all convex-combination applications in the proofs).
   - **Compiling counterexample**: `Papers.arxiv_2305_00689.fact_counterexample_signed_weights` exhibits $a = 1$, $b = (1, 0)$, and $\lambda = (2, -1)$ satisfying $b_i \le a$ and $\sum_i \lambda_i = 1$ while $a < \sum_i \lambda_i b_i = 2$.
   - **Sharp repair**: `Papers.arxiv_2305_00689.fact_convex_comb` (and two-term form `Papers.arxiv_2305_00689.fact_convex_comb_two`) proves the inequality with the explicit hypothesis `∀ i ∈ s, 0 ≤ lam i`.
