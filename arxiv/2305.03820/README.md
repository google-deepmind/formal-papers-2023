# Modeling Model Predictive Control: A Category Theoretic Framework for Multistage Control Problems

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Modeling Model Predictive Control: A Category Theoretic Framework for Multistage Control Problems* (`arXiv:2305.03820v2`).

## Formalization Notes

Source paper: Tyler Hanks, Baike She, Matthew Hale, Evan Patterson, Matthew Klawonn, and James Fairbanks, *Modeling Model Predictive Control: A Category Theoretic Framework for Multistage Control Problems*, `arXiv:2305.03820v2` (2023-05-05).

### Formalization notes

None.

All compiled mathematical definitions, propositions, theorems, and examples in `arXiv:2305.03820v2` hold as stated under the paper's standing conventions (in particular, the extended-real convention $+\infty + (-\infty) = +\infty$ stated explicitly in the proof of the category theorem for $\mathbf{Conv}$, formalized via Moreau's upper addition `EReal.upperAdd`).

## Source & Attribution

- **Title**: *Modeling Model Predictive Control: A Category Theoretic Framework for Multistage Control Problems*
- **Author(s)**: Tyler Hanks, Baike She, Matthew Hale, Evan Patterson, Matthew Klawonn, James Fairbanks
- **Copyright**: Copyright © 2023 Tyler Hanks, Baike She, Matthew Hale, Evan Patterson, Matthew Klawonn, James Fairbanks (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.03820 (`arXiv:2305.03820v2`, submitted 2023-05-05); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical definitions, constructions, propositions, theorems, string-diagram compositions, and examples in `arXiv:2305.03820v2` are formalized inside `namespace Papers.arxiv_2305_03820` and verified completely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no `sorry`, no custom axioms, and no external axiomatic pillars.

- **Mathematical results covered**:
  - Section II: receding horizon and moving horizon MPC problems (`def:mpc`), single-stage MPC subproblems, deterministic rollout equivalence, and the constrained finite-horizon LQR running example (`ex:running`).
  - Section III: categorical background (`def:cat`, `def:functor`), relational composition in `Rel` (`eq:relcomp`), and the graph functor `Set ⥤ Rel`.
  - Section IV: Rockafellar convex bifunctions on Euclidean spaces (`def:bifunction`), general parameterized convex program encoding and representation uniqueness (`remark:representation`), linear transformation and convex-relation embeddings, the category `Conv`, the direct-sum functor `⊕ : Conv × Conv ⥤ Conv`, the strict symmetric monoidal category `(Conv, ⊕, ℝ^0)` (`def:product`, `def:monoidal`, `thm:convSMC`), string-diagram composite evaluation, and the parameterized category `Para(Conv)` (`def:para`).
  - Section V: the one-step MPC bifunction (`def:onestep`), convexity lifting into `Para(Conv)` (`prop:genconv`), $N$-fold composition representation of multistage MPC problems (`thm:nfoldcomp`), convexity of the finite-horizon MPC problem, initial and terminal cost/constraint morphisms (Section V.A), copy/merge wiring and cross-timestep/periodicity constraints (Section V.B), and hierarchical composition of the one-step bifunction from cost, inequality, and dynamics components (Section V.C).
  - Section VI: the mathematical formulation, convexity/affinity verification, `Para(Conv)` instantiation, and concrete $n = 2$, $m = 1$, $N = 10$ constrained LQR instance from Example VI.1 / Listing 1 (proved feasible with explicit finite optimal-value bounds $50 \le V^* \le 55003/1000$).
- **Non-mathematical boundary**: Section VI also describes a prototype Julia library (`AlgebraicControl.jl`, calling `Catlab.jl`, `Convex.jl`, and `SCS.Optimizer`). That software implementation and numerical solver execution lie outside formal mathematical statements; all mathematical objects and theorems invoked in Section VI are formalized.

## Module Structure

All paper-specific declarations live in `Papers/arxiv_2305_03820/` under `namespace Papers.arxiv_2305_03820` under `Papers/arxiv_2305_03820/`:

| Module | Paper sections / labels | Main contents |
|:--- |:--- |:--- |
| `Papers/arxiv_2305_03820/MpcProblem.lean` | Sec. II.A (`def:mpc`, Eq. (1)) | Receding/moving/`Fin`-indexed MPC values, `rolloutState`, single-stage subproblem equivalences |
| `Papers/arxiv_2305_03820/ConvCategory.lean` | Sec. III–IV.B (`def:cat`, `eq:relcomp`, `def:functor`, `def:bifunction`, `remark:representation`, `def:product`, `def:monoidal`, `thm:convSMC`) | `RelCat` background, Euclidean convex bifunctions, program representation uniqueness, `ConvObj` category, strict symmetric monoidal structure, string-diagram evaluation |
| `Papers/arxiv_2305_03820/ParaConv.lean` | Sec. IV.C (`def:para`) | `ParaConv := CategoryTheory.Para ConvObj`, sequential and parallel composition formulas, control-sequence equivalence `iterParamEquiv` |
| `Papers/arxiv_2305_03820/MpcInParaConv.lean` | Sec. V (`def:onestep`, `prop:genconv`, `thm:nfoldcomp`) | `oneStepRawBifunction`, `oneStepParaHom`, $N$-fold composition `mpcParaPow`, trajectory/interior-state/rollout representations, recovery of `mpcHorizonValue`/`movingHorizonValue`/`recedingHorizonValue`, MPC convexity |
| `Papers/arxiv_2305_03820/BoundaryAndWiring.lean` | Sec. V.A–V.C | `initialStateParaHom`, `terminalCostParaHom`, `totalMpcParaHom`, `convDuplicate`/`convMerge`, `paraCrossCouple`, `crossTimestepMpcParaHom` (including periodicity), `hierarchicalOneStepConvHom` |
| `Papers/arxiv_2305_03820/RunningLqr.lean` | Sec. II.A (`ex:running`), Sec. VI (`l:good_impl`) | General constrained LQR (`lqrDynamics`, `lqrStageCost`, `lqrBoxConstraint`, PSD quadratic convexity, `lqrOneStepParaHom`), concrete $N = 10$ witness `listingLqr_horizon10_bounds` |

### Reusable Mathematical Libraries Used

In addition to `Mathlib` (`EuclideanSpace`, `CategoryTheory`, `AffineMap`, `ConvexOn`, `Matrix.PosSemidef`, `CategoryTheory.RelCat`), this formalization uses three general, paper-independent library modules in `PaperLib/`:

- `PaperLib.Optimization.ConvexBifunction.UpperAdd`: Moreau upper addition on `EReal`, min-plus quantale distributivity over arbitrary infima, and epigraphical convexity preservation.
- `PaperLib.Optimization.ConvexBifunction.Basic`: Rockafellar convex bifunctions over real modules, inf-multiplication, direct-sum products, linear/affine/relational/program embeddings, and Frobenius wiring operators.
- `PaperLib.CategoryTheory.Monoidal.Parameterized`: `CategoryTheory.IsStrictMonoidal`, the parameterized category `CategoryTheory.Para`, the faithful embedding `Para.lift`, and iterated endomorphism powers.

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2305_03820'
```
