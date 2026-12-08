# Existence of Solution to a New Class of Coupled Variational-Hemivariational Inequalities

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Yunru Bai, Stanislaw Migórski, Van Thien Nguyen, and Jianwen Peng**, *Existence of solution to a new class of coupled variational-hemivariational inequalities* (`arXiv:2309.04597v1`).

## Formalization Notes

The notes below record statement discrepancies identified while formalizing **Yunru Bai, Stanislaw Migórski, Van Thien Nguyen, and Jianwen Peng**, *Existence of solution to a new class of coupled variational-hemivariational inequalities*, `arXiv:2309.04597v1` (`main.tex`).

### 1. Operator Hypothesis Labels `(iv)'` and `(iv)''` in Corollaries 3.1 and 3.3

- **Compiled source location (`arXiv:2309.04597v1`)**:
  - `main.tex`, Section 3, Corollary 3.1 (lines 932–935), together with the preceding primed hypothesis definitions (lines 886–930) and `H(A)(iv)` / `H(B)(iv)` (lines 441–445 and 484–488).
  - `main.tex`, Section 3, Corollary 3.3 (lines 992–995), together with the preceding double-primed hypothesis definitions (lines 945–990) and Remark 3.1 (lines 997–1000, noting coincidence with Liu–Yang–Zeng–Zhao [11, Theorem 7]).
- **Note**:
  In Theorem 2 (lines 508–512), each operator assumption `H(A)` and `H(B)` consists of five conditions `(i)`–`(v)`, where `(iv)` is the affine-linear dual-norm growth bound (`‖A(w, u)‖ ≤ b_A (1 + ‖u‖ + ‖w‖)`) and `(v)` is the coupled coercivity condition. Before Corollary 3.1, the paper defines the unparameterized specializations `H(A)(ii)'`, `H(A)(v)'`, `H(B)(ii)'`, and `H(B)(v)'` (lines 886–930), and before Corollary 3.3 it defines the pure variational specializations `H(A)(ii)''`, `H(A)(v)''`, `H(B)(ii)''`, and `H(B)(v)''` (lines 945–990); no condition labeled `(iv)'` or `(iv)''` is defined in the paper. However, Corollary 3.1 states:
  > *"Suppose that $H(A)$(i), (ii)', (iii), (iv)', $H(B)$(i), (ii)', (iii), (iv)', $H(0)$, $H(1)$, $H(2')$, $H(J')$, $H(H')$, $H(\psi)$ and $H(\theta)$ hold."*

  and Corollary 3.3 analogously states:
  > *"Suppose that $H(A)$(i), (ii)'', (iii), (iv)'', $H(B)$(i), (ii)'', (iii), (iv)'', $H(0)$, $H(1)$, $H(\psi)$ and $H(\theta)$ are satisfied."*

  writing a single fourth label `(iv)'` (resp. `(iv)''`) in place of the pair `(iv), (v)'` (resp. `(iv), (v)''`). Under either four-condition reading (retaining `(iv)` without coercivity `(v)'`/`(v)''`, or reading `(iv)'`/`(iv)''` as a renumbering of `(v)'`/`(v)''` while omitting the growth bound `(iv)`), the conclusion fails in general on infinite-dimensional reflexive Hilbert spaces satisfying all standing assumptions of the paper.
- **Lean 4 counterexamples (`Papers/arxiv_2309_04597/Witnesses.lean`)**:
  Both four-condition interpretations are refuted on the infinite-dimensional real Hilbert space `SeqHilbert` ($\ell^2(\mathbb{N}, \mathbb{R})$), satisfying reflexivity (`surjective_inclusionInDoubleDual_seqHilbert`), infinite-dimensionality (`not_finiteDimensional_seqHilbert`), and all standing constraint, compact-operator, Clarke-regularity, and proper convex lower-semicontinuous potential hypotheses:
  1. `Papers.arxiv_2309_04597.corollary_discrepancy_without_coercivity_seqHilbert`: with `C = D = Set.univ`, `A = B = 0`, `J' = H' = 0`, `γ₁ = γ₂ = seqProjCLM 0`, and `ψ = θ = 0`, operator conditions `(i)`, `(ii)'`, `(ii)''`, `(iii)`, and `(iv)` (`b_A = 1 > 0`) hold, yet for `h = l = seqCoordCLM 0` both `unparamCoupledVHISolSet` and `coupledVariationalSolSet` are empty, and for `h = l = 0` neither solution set is weakly compact.
  2. `Papers.arxiv_2309_04597.corollary_discrepancy_without_linear_growth_seqHilbert`: with the closed convex affine hyperplane `C = D = {u : SeqHilbert | seqCoordCLM 0 u = 1}`, `J' = H' = 0`, `γ₁ = γ₂ = seqProjCLM 0`, `ψ = θ = 0`, `h = l = 0`, skew-symmetric plane rotation `S₀`, and `A w u = B w u = ⟪u, ·⟫ - (seqCoordCLM 1 w + 1) • ⟪S₀ u, ·⟫`, operator conditions `(i)`, `(ii)'`, `(ii)''`, `(iii)`, and coercivity `(v)'` / `(v)''` (`A w u u = ‖u‖^2`) all hold (only affine-linear growth `(iv)` fails), yet both `unparamCoupledVHISolSet` and `coupledVariationalSolSet` are empty.
- **Amended statements (`Papers/arxiv_2309_04597/MainResults.lean`)**:
  `IsUnparamCoupledOperatorRegular` includes both `(iv)` and `(v)'`, and `IsVariationalCoupledOperatorRegular` includes both `(iv)` and `(v)''`, yielding the sharp theorems `Papers.arxiv_2309_04597.unparamCoupledVHISolSet_nonempty_and_weaklyCompact` (Corollary 3.1) and `Papers.arxiv_2309_04597.coupledVariationalSolSet_nonempty_and_weaklyCompact` (Corollary 3.3) as specializations of `Papers.arxiv_2309_04597.coupledVHISolSet_nonempty_and_weaklyCompact` (Theorem 2).

## Source & Attribution

- **Title**: *Existence of solution to a new class of coupled variational-hemivariational inequalities*
- **Author(s)**: Yunru Bai, Stanislaw Migórski, Van Thien Nguyen, Jianwen Peng (`YR. Bai, S. Migorski, VT. Nguyen, JW. Peng`)
- **Copyright**: Copyright © 2023 YR. Bai, S. Migorski, VT. Nguyen, JW. Peng (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.04597 (`arXiv:2309.04597v1` / `arXiv:2309.04597`); *J. Nonlinear Var. Anal.* 6 (2022), No. 5, pp. 499–516
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` form an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All definitions, problem formulations, special-case reductions, preliminary propositions, fixed-point theorems, main existence and weak compactness theorems, and specialization corollaries from Sections 1–3 of `arXiv:2309.04597v1` are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no imported megatheorems or unproved assumptions. All paper-specific declarations reside inside `namespace Papers.arxiv_2309_04597`.

The formalization models:
- Reflexive real normed/Banach spaces `V` and `E` via surjectivity of `NormedSpace.inclusionInDoubleDual ℝ`, weak topologies via `WeakSpace ℝ`, and compact bounded linear operators `γ₁, γ₂, δ₁, δ₂` via `IsCompactOperator`.
- Locally Lipschitz nonsmooth potentials via Clarke generalized directional derivatives (`TauCeti.clarkeDirDeriv`) and Clarke generalized subgradients (`TauCeti.clarkeSubdiff`).
- Proper convex lower-semicontinuous extended-real potentials `ψ : V → EReal` and `θ : E → EReal` avoiding `⊥`, together with $\psi$-pseudomonotonicity and stable $\psi$-pseudomonotonicity.
- Concrete infinite-dimensional non-vacuity and sharpness witnesses on the sequence Hilbert space $\ell^2(\mathbb{N}, \mathbb{R})$ (`SeqHilbert`).

See [Formalization Notes](#formalization-notes) for a statement discrepancy note regarding the operator hypothesis labels `(iv)'` and `(iv)''` in Corollaries 3.1 and 3.3 of `arXiv:2309.04597v1`.

## Section-to-Module Mapping

| Paper Section | Content in `arXiv:2309.04597v1` | Lean 4 Module | Key Declarations |
|:--- |:--- |:--- |:--- |
| **Section 1** | Problem 1.1 (equations (1.1)–(1.2)) and special cases `(i)`–`(vii)` (equations (1.3)–(1.9)) | `Papers/arxiv_2309_04597/ProblemHypotheses.lean` | `IsFirstInequalitySol`, `IsSecondInequalitySol`, `IsCoupledVHISol`, `coupledVHISolSet`, `coupledFixedPointMap`, `unparamCoupledVHISolSet`, `coupledHemivariationalSolSet`, `coupledVariationalSolSet`, `constrainedVHIEquationSolSet`, `coupledNonlinearEqSolSet`, `paramControlVHISolSet`, `ellipticVHISolSet` |
| **Section 2** | Multivalued u.s.c. and closed graphs (Definition 2.1, Proposition 2.1), $\psi$-pseudomonotonicity (Definition 2.2), Clarke calculus (Definition 2.3, Proposition 2.2), multivalued Tychonoff fixed-point principle (Theorem 1), decoupled VHI engine | `Papers/arxiv_2309_04597/Background.lean` | `multivaluedGraph`, `IsMultivaluedClosedAt`, `IsSeqWeaklyWeaklyClosed`, `IsMultivaluedUSCOn`, `usc_tfae`, `IsPsiPseudomonotone`, `IsStablePsiPseudomonotone`, `clarkeDirDeriv_posHom`, `clarkeDirDeriv_subadd`, `isCompact_weakDual_clarkeSubdiff`, `mem_clarkeSubdiff_of_tendsto_weakDual`, `tychonoff_multivalued_fixedPoint`, `decoupled_vhi_nonempty_bounded_closed_convex` |
| **Section 3** | Data hypotheses `H(0)`–`H(B)` and primed/double-primed variants, Theorem 2 (Steps 1–5), Corollaries 3.1–3.3 | `Papers/arxiv_2309_04597/ProblemHypotheses.lean`, `Papers/arxiv_2309_04597/MainResults.lean` | `IsClosedConvexNonempty`, `IsProperConvexLSCOn`, `IsParamClarkeRegular`, `IsUnparamClarkeRegular`, `IsCoercivityRate`, `IsCoupledOperatorRegular`, `IsUnparamCoupledOperatorRegular`, `IsVariationalCoupledOperatorRegular`, `isBounded_coupledVHISolSet`, `exists_invariant_coupledBallBox`, `isSeqWeaklyWeaklyClosed_coupledFixedPointMap`, `coupledVHISolSet_nonempty_and_weaklyCompact`, `unparamCoupledVHISolSet_nonempty_and_weaklyCompact`, `coupledHemivariationalSolSet_nonempty_and_weaklyCompact`, `coupledVariationalSolSet_nonempty_and_weaklyCompact` |
| **Section 3 (Witnesses & Sharpness)** | Infinite-dimensional $\ell^2(\mathbb{N}, \mathbb{R})$ intended-domain witness and hypothesis-sharpness counterexamples for Corollaries 3.1 and 3.3 | `Papers/arxiv_2309_04597/Witnesses.lean` | `SeqHilbert`, `seqHilbert_intended_domain_nonempty_and_weaklyCompact`, `corollary_discrepancy_without_coercivity_seqHilbert`, `corollary_discrepancy_without_linear_growth_seqHilbert` |
| **Umbrella** | Re-export of all paper modules | `Papers/arxiv_2309_04597/` | Exports `Papers.arxiv_2309_04597.*` |
