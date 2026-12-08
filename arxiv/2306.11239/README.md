# Representations of Flat Virtual Braids by Automorphisms of Free Group

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Bogdan Chuzhinov** and **Andrey Vesnin**,
*"Representations of flat virtual braids by automorphisms of free group"* (`arXiv:2306.11239v1`),
verified completely in Lean with standard Lean axioms (no `sorry` and no additional axioms).

## Source & Attribution

- **Title**: *Representations of flat virtual braids by automorphisms of free group*
- **Author(s)**: Bogdan Chuzhinov, Andrey Vesnin
- **Copyright**: Copyright © 2023 Bogdan Chuzhinov, Andrey Vesnin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.11239 (`arXiv:2306.11239v1`); arXiv math.GT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, lemma, theorem, and corollary in the compiled source `main.tex` (`arXiv:2306.11239v1`) is formalized in Lean with standard Lean axioms on the canonical `Braid.FlatVirtualBraidGroup` carrier from `PaperLib.GroupTheory.Braid.FlatVirtualBraid`, including the cited presentations of $FVK_n$ and $FVP_n$ and the normal-closure identification of $X_n$ in $FVP_n$.

One boundary-case divergence at $n = 2$ in the necessity direction of the local-homomorphism classification (Theorem 1) is documented in `## Formalization Notes` below together with a formal Lean counterexample and sharp characterizations for both $n \ge 3$ and $n = 2$.

## Formalization Notes

- **Two-strand boundary case ($n = 2$) in Theorem 1 (`main.tex:506-535`, `arXiv:2306.11239v1`)**:
  Theorem 1 is stated for all $n \ge 2$ and asserts in Part (1) that the local map $\Theta_n : FVB_n \to \mathrm{Aut}(\mathbb{F}_{2n})$ is a homomorphism if and only if $b_i(y_i, y_{i+1}) = a_i^{-1}(y_i, y_{i+1})$, $c_i(y_i, y_{i+1}) = y_{i+1}^{m_i}$, and $d_i(y_i, y_{i+1}) = y_i^{-m_i}$ for integers $m_i \in \mathbb{Z}$ (together with the recurrence for $a_j$ when $n \ge 3$). In the proof, deducing $c_i(y_i, y_{i+1}) = y_{i+1}^{m_i}$ relies on the three-strand virtual braid relation $\rho_i \rho_{i+1} \rho_i = \rho_{i+1} \rho_i \rho_{i+1}$ (Eq. (5)), which yields Eq. (16) (`main.tex:594-598`) for $1 \le i \le n - 2$. At $n = 2$, $FVB_2 = \langle \sigma_1, \rho_1 \mid \sigma_1^2 = \rho_1^2 = 1 \rangle \cong C_2 * C_2$ has no three-strand relations, so sufficiency holds for all $n \ge 2$, while necessity of $c_1(y_1, y_2) = y_2^{m_1}$ does not hold at $n = 2$:
  - **Counterexample & disproof**: `Papers.arxiv_2306_11239.definesLocalHom_two_counterexample` shows on `Braid.FlatVirtualBraidGroup 2` that $a_1(A, B) = 1$, $b_1(A, B) = 1$, $c_1(A, B) = A B$, $d_1(A, B) = A^{-1} B^{-1}$ defines a homomorphism $FVB_2 \to \mathrm{Aut}(\mathbb{F}_4)$ while $c_1 \neq B^m$ for all $m \in \mathbb{Z}$, and `Papers.arxiv_2306_11239.not_definesLocalHom_necessity_two_le` proves the formal negation of the unrestricted $n \ge 2$ necessity statement.
  - **Sharp characterizations**: `Papers.arxiv_2306_11239.definesLocalHom_iff_of_three_le` formalizes the exact equivalence of Theorem 1(1) for all $n \ge 3$, and `Papers.arxiv_2306_11239.definesLocalHom_two_iff` formalizes the sharp $n = 2$ necessary and sufficient condition $b_1(A, B) = a_1(A, B)^{-1}$ and $d_1(A, B) = c_1(B, A)^{-1}$.
- *(Minor typographical slips in surrounding prose/proof text—writing $S'_n \le FVK_n$ for $S_n \le FVK_n$ at `main.tex:736` before $FVK_n = X_n \rtimes S_n$, and writing $x_j \mapsto x_i w_{i,j} \mapsto x_i w_{i,j} w_{j,i}$ for $x_j \mapsto x_j w_{i,j} \mapsto x_j w_{i,j} w_{j,i}$ at `main.tex:1097`—do not affect the stated decompositions or theorem statements.)*

## Module Structure & Source Mapping

All declarations live in `namespace Papers.arxiv_2306_11239` under `Papers/arxiv_2306_11239/` (building on `Braid.FlatVirtualBraidGroup` in `PaperLib.GroupTheory.Braid.FlatVirtualBraid`):

| Module | Paper sections / items | Main formalized results |
| :--- | :--- | :--- |
| `Defs.lean` | §1 Def. 1; §3 Defs. 2–3, presentations | `FVP`, `sigmaSubgroup`, `rhoSubgroup`, `FVK`, `XSubgroup`, `FreeGroup2n`, `AutLR`, `KurePair`, `FVKPresented`, `PurePair`, `FVPPresented`, `FVPThreeGen`, `FVPThreePresented`, `GammaGen`, `GammaGroup`, `XThreeTarget` |
| `SemidirectDecompositions.lean` | §3 Defs. 2–3, semidirect decompositions, $\lambda_{i,j}$, $G_n$ | `piHom`, `nuHom`, `xiHom`, `fvbEquivSemidirectFVK`, `fvkEquivSemidirectX`, `fvbEquivIteratedSemidirect`, `lambda`, `tElem`, `dElem`, `eElem`, `GSubgroup` |
| `LocalRepresentations.lean` | §1 Eq. (11); §2 Thm. 1, Eqs. (17)–(18) | `DefinesLocalHom`, `definesLocalHom_iff_of_three_le`, `definesLocalHom_two_iff`, `definesLocalHom_two_counterexample`, `not_definesLocalHom_necessity_two_le`, `localAut_forbidden_one_ne`, `localAut_forbidden_two_ne`, `localHom_forbidden_one_ne`, `localHom_forbidden_two_ne`, `thetaWM`, `thetaW`, `etaHom` |
| `ThetaKernelAction.lean` | §3 Lemma 2, Lemma 5, $t_{1,2}^k$ action | `ker_thetaWM_le_XSubgroup`, action of $\Theta_n^w$ on $\lambda_{i,j}, t_{i,j}, d_{i,j,k}, e_{i,j,k}$, `applyAut_thetaWM_two_tElem_zpow_xGen_zero`, `applyAut_thetaWM_two_tElem_zpow_xGen_one` |
| `KurePresentation.lean` | §3 Lemma 1, Cor. 1 | `kureX`, `fvkGen`, `fvkPresentedEquiv`, `fvkPresentation`, `fvkCoxeterMatrix`, `fvkCoxeterSystem`, `isCoxeterGroup_FVK` |
| `PurePresentation.lean` | §3 Lemma 3 (Eqs. (22)–(23)), Lemma 4, rank-2 structure | `fvpPresentedEquiv`, `fvpTwoEquivInt`, `XSubgroup_two_eq_zpowers`, `xTwoEquivInt`, `normalClosure_GSubgroup_eq_subgroupOf_XSubgroup`, `map_normalClosure_GSubgroup_eq_XSubgroup` |
| `PureThreeStructure.lean` | §3 Eq. (24), Thm. 2; §4 projection $\psi$ | `fvpThreeA`, `fvpThreeB`, `fvpThreeC`, `fvpThreeEquiv`, `fvpThreePresentedEquiv`, `fvpRetractThree`, `fvpThreePsi`, `fvpToFreeGroupTwo`, `xThreeEquiv` |
| `KernelStructure.lean` | §3 Thm. 3; §4 Lemma 6, Thm. 4, Cor. 2 | `thetaWM_two_ne_one`, `IsNonExactTwoWord`, `not_injective_thetaWM_two_iff`, `injective_thetaWM_two_iff`, `kerThetaWMTwoEquivInt`, `etaHom_two_injective`, `QSubgroup`, `MSubgroup`, `PSubgroup`, `commutator_QSubgroup_MSubgroup_PSubgroup_le_ker_thetaW`, `hZeroElem`, `hOneElem`, `injective_lift_hZeroElem_hOneElem`, `ker_thetaW_contains_freeGroup_two`, `ker_thetaWM_contains_freeGroup_two` |

## Conventions

- **Indexing**: Lean uses $0$-based indices `Fin n` and `Fin (n - 1)`, so $1$-indexed generators $\sigma_i, \rho_i$ ($1 \le i \le n - 1$) correspond to `Braid.FlatVirtualBraidGroup.sigma i`, `Braid.FlatVirtualBraidGroup.rho i` for `i : Fin (n - 1)`, and $\lambda_{i,j}$ ($1 \le i < j \le n$) corresponds to `lambda i j hij` for `i j : Fin n` with `hij : i < j`.
- **Left-to-right automorphism composition**: Matching Section 1 of the paper ($\varphi \psi(f) = \psi(\varphi(f))$), automorphisms of $\mathbb{F}_{2n}$ are modeled in `AutLR (FreeGroup2n n) := (MulAut (FreeGroup2n n))ᵐᵒᵖ` with evaluation `applyAut`.
