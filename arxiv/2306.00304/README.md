# Flagged $K$-Theoretic Symmetric Polynomials (`arXiv:2306.00304v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Shinsuke Iwao, *On flagged $K$-theoretic symmetric polynomials* (`arXiv:2306.00304v1`, published in *RIMS Kokyuroku*, 2258, 48–56, 2023). All declarations and proofs hold strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Formalization Notes

The notes below record source-level discrepancies between the compiled LaTeX source `main.tex` (`arXiv:2306.00304v1`, *On flagged $K$-theoretic symmetric polynomials* by Shinsuke Iwao) and its formalization in `Papers/arxiv_2306_00304/` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Missing `+ 1` on `f_{r-1}` in `\eqref{eq:des_Glm}` (Section 3.3, `main.tex:764`)

- **Source location**: Section 3.3 ("Remarks"), equation `\eqref{eq:des_Glm}` at `main.tex:752-767` (specifically line 764, `arXiv:2306.00304v1`).
- **Printed expression**: The final primal factor of `\eqref{eq:des_Glm}` is printed as
  `e^{H(x^{[f_r/f_{r-1}]})}\psi_{\lambda_r-r}e^{-H^\ast(-\beta)}`
  (without `+ 1` in the lower interval bound `f_{r-1}`).
- **Discrepancy and counterexample**: By comparison with `\eqref{eq:main_expression}` (`main.tex:473`), the lower bound for factor `i` (`1 \le i \le r`) is `f_{i-1} + 1`, so that `H(x^{[f_i/(f_{i-1}+1)]}) = H(x^{[f_i]}) - H(x^{[f_{i-1}]})`. Omitting `+ 1` leaves an uncancelled `H(x_{f_{i-1}})` factor whenever `i \ge 2` (or when interpreted uniformly across `i \ge 2`). In `Papers/arxiv_2306_00304/Remarks.lean`, `desGlmLiteralVev` transcribes the printed `f_{i-1}` convention (`desGlmLiteralPrimFactor` uses `expPosVertex x (f i) (fPrev f i)` for `i \ge 1`), and `Papers.arxiv_2306_00304.desGlmLiteralVev_ne_flaggedSkewGrothendieck` proves under standard Lean axioms that at `r = 2`, `\lambda = (2, 1)`, `\mu = (1, 0)`, `f = (1, 1)`, `g = (1, 1)`, and `x_k = 1` over any nontrivial commutative `\mathbb{Q}`-algebra `R`,
  - the `[\beta^0]` coefficient of `desGlmLiteralVev` equals `2`, whereas
  - the `[\beta^0]` coefficient of `G_{\lambda/\mu, f}(x)` (`flaggedSkewGrothendieck`) equals `1`,
  refuting the literal display `\eqref{eq:des_Glm}`.
- **Formalization**: Replacing `x^{[f_i/f_{i-1}]}` with `x^{[f_i/(f_{i-1}+1)]}` for `i \ge 2` (`desGlmRepairedOp` / `desGlmRepairedVev` in `Papers/arxiv_2306_00304/Remarks.lean`) restores the identity cleanly: `Papers.arxiv_2306_00304.flaggedSkewGrothendieck_eq_desGlmRepairedVev` (and `YoungDiagram` form `flaggedSkewGrothendieckYD_eq_desGlmRepairedVev`) proves that `G_{\lambda/\mu, f}(x) = desGlmRepairedVev` for all `r : \mathbb{N}`, `\lambda, \mu`, and `f : Fin r \to \mathbb{Z}` with `0 \le f_i`, and yields the constant-flag skew Grothendieck specialization `flaggedSkewGrothendieck_eq_skewGrothendieckVev`.

### 2. Variable-Name Typo `u` vs. `z` in Generating Series `(1)` and `\eqref{eq:gen1}` (Section 1, `main.tex:93-97, 111-118`)

- **Source location**: Section 1, displays `(1)` (`main.tex:93-97`) and `\eqref{eq:gen1}` (`main.tex:111-118`, `arXiv:2306.00304v1`).
- **Printed expression**: The left-hand sides use `z^n`, while the rational functions on the right-hand sides write `u` in place of `z` (for example `(1 + \beta u^{-1})^{-1} \prod (1+\beta x_k)/(1 - x_k u)`).
- **Formalization note**: Following Section 3.1 onward (`main.tex:350, 372`), `u` denotes the same formal variable `z`; `GenFun.lean` defines `genSeriesBracket` and `genSeriesDoubleBracket` uniformly in `R((z))[[β]]`.

## Source & Attribution

- **Title**: *On flagged $K$-theoretic symmetric polynomials*
- **Author(s)**: Shinsuke Iwao
- **Copyright**: Copyright © 2023 Shinsuke Iwao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.00304 (`arXiv:2306.00304v1`); *RIMS Kokyuroku*, 2258, 48–56, (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

This formalization covers all compiled definitions, lemmas, main theorem, and Section 3.3 remarks in `main.tex` (`arXiv:2306.00304v1`), over an arbitrary commutative ring `R` (or commutative `ℚ`-algebra `R` for exponential vertex operators) using the free-fermion algebra, Fock space, Wick's theorem, current operators, and bosonic vertex operators in `PaperLib.Algebra.Vertex.FreeFermion.*`:

- **Section 1 (Generating series & Matsumura determinants)**: `G_n^{[p/q]}(x)` (`(1)`), `G_n^{[[p/q]]}(x)` (`\eqref{eq:gen1}`), Matsumura determinants `G_{\lambda/\mu,f/g}(x)` (`(2)`) and `G_{\lambda/\mu,[[f/g]]}(x)` (`\eqref{eq:def_det}`), and the coincidence theorem when `f_i + \lambda_i - i \ge g_j + \mu_j - j` for all `f_i < g_j - 1` (together with a concrete separation witness when the condition fails, and the `g = (1, \dots, 1)` specialization). Note: in `(1)` and `\eqref{eq:gen1}` of `main.tex`, `u` appears on the right-hand side as a notational variant for `z` (unified as `z` from Section 3.1 onward).
- **Section 2 (Free fermions, Wick's theorem, and vertex operators)**: formalized upstream in `PaperLib.Algebra.Vertex.FreeFermion.{Algebra,Fock,Wick,Currents,ExpSeries,PosVertexOperators,NegVertexOperators}` under standard Lean axioms (`thm:Wick`, `\eqref{eq:relation_added}`, `\eqref{eq:comm1}`–`\eqref{eq:comm4}`).
- **Section 3.1 (Grothendieck vertex commutation & fermionic one-row lemma)**: operator-level and `Laurentβ R` (`R((z))[[β]]`) generating-series commutation identities `\eqref{eq:comm_Groth}` and `\eqref{eq:comm_dual_Groth}`, and the Section 3.1 Lemma `GDoubleBracket_eq_vevSeries`.
- **Section 3.2 (Main Theorem `\ref{thm:main}`, `\eqref{eq:main_expression}`)**: `flaggedSkewGrothendieckDouble_eq_mainFermionicVev` (and `YoungDiagram` form `flaggedSkewGrothendieckDoubleYD_eq_mainFermionicVev`) proved via telescoping interval conjugation, adjoint `Ad` mode expansions, finite Fock-space truncation, multilinear Wick's theorem, and formal algebraic residue extraction in `R((t))((z))[[β]]`, verified on a concrete `r = 2` non-vacuity witness (`theoremMain_nonvacuity_witness`).
- **Section 3.3 (Remarks & `\eqref{eq:des_Glm}`)**: `g = 1` specialization (`flaggedSkewGrothendieck_eq_desGlmRepairedVev`) and constant-flag skew Grothendieck specialization (`flaggedSkewGrothendieck_eq_skewGrothendieckVev`), together with an explicit `r = 2` counterexample (`desGlmLiteralVev_ne_flaggedSkewGrothendieck`) showing that the literal `\eqref{eq:des_Glm}` display at `main.tex:764` omits `+ 1` on `f_{r-1}` and documenting its adjusted formulation (see `## Formalization Notes`).

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2306_00304/` | Umbrella export importing all 8 paper leaves |
| `Papers/arxiv_2306_00304/GenFun.lean` | `intervalProdUnit`, `Laurentβ`, `genSeriesBracket`, `genSeriesDoubleBracket`, `flaggedSkewGrothendieck`, `flaggedSkewGrothendieckDouble`, coincidence theorem + separation witness, formal residue lemma in `DoubleLaurentβ` |
| `Papers/arxiv_2306_00304/VertexInterval.lean` | Extended interval couplings `intervalCoupling`, `expPosVertex`, `expNegBetaUnit`, Weyl & fermion conjugations, `grothBetaUnit`/`grothZUnit` factorizations, Fock mode-vanishing bounds |
| `Papers/arxiv_2306_00304/VertexComm.lean` | Operator-level mode commutation laws `\eqref{eq:comm_Groth}` and `\eqref{eq:comm_dual_Groth}` with arbitrary sandwich factors |
| `Papers/arxiv_2306_00304/VertexSeries.lean` | `psiVevLaurent`, `psiStarInvVevLaurent`, `Laurentβ` forms of `\eqref{eq:comm_Groth}`/`\eqref{eq:comm_dual_Groth}`, and Section 3.1 Lemma `GDoubleBracket_eq_vevSeries` |
| `Papers/arxiv_2306_00304/MainFermionic.lean` | Boundary helpers `fPrev`/`gPrev`/`gLast`, `mainDualFactor`/`mainPrimFactor`, `mainFermionicVev`, and Step 1 telescoping/`Ad` reduction `mainFermionicVev_eq_conj` |
| `Papers/arxiv_2306_00304/MainModes.lean` | Step 2 `laurentA`/`laurentB` generating series, `z`-degree lower bounds, and exact `FockSpace` actions of `conjA`/`conjB` |
| `Papers/arxiv_2306_00304/MainTheorem.lean` | Finite Fock truncation, multilinear Wick expansion, algebraic residue entry identity, and Theorem `\ref{thm:main}` (`flaggedSkewGrothendieckDouble_eq_mainFermionicVev`, `flaggedSkewGrothendieckDoubleYD_eq_mainFermionicVev`) |
| `Papers/arxiv_2306_00304/Remarks.lean` | Section 3.3 `g = 1` specialization (`desGlmRepairedVev`), constant-flag skew Grothendieck specialization (`skewGrothendieckVev`), `\eqref{eq:des_Glm}` counterexample (`desGlmLiteralVev_ne_flaggedSkewGrothendieck`), and `r = 2` non-vacuity witness (`theoremMain_nonvacuity_witness`) |

## Upstream Reusable Modules (`PaperLib`)

- `PaperLib/Algebra/Vertex/FreeFermion/Algebra.lean`: CAR algebra, `dagger`, vacuum shift, normal ordering
- `PaperLib/Algebra/Vertex/FreeFermion/Fock.lean`: fermion Fock space, dual pairing, shifted vacua, vacuum expectation values
- `PaperLib/Algebra/Vertex/FreeFermion/Wick.lean`: ordered products `prodFin`/`revProdFin`, Wick's theorem (`thm:Wick`), shifted two-point generating series (`\eqref{eq:comm4}`)
- `PaperLib/Algebra/Vertex/FreeFermion/Currents.lean`: normal-ordered current operators `a_m` (`\eqref{eq:relation_added}`)
- `PaperLib/Algebra/Vertex/FreeFermion/ExpSeries.lean`: formal exponential, logarithm, central series, and BCH lemmas
- `PaperLib/Algebra/Vertex/FreeFermion/PosVertexOperators.lean`: positive Hamiltonians `e^{H(t)}` and `\eqref{eq:comm1}`
- `PaperLib/Algebra/Vertex/FreeFermion/NegVertexOperators.lean`: negative Hamiltonians `e^{H^*(y)}`, `\eqref{eq:comm2}`, and `\eqref{eq:comm3}`
