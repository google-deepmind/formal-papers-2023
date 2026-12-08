# An Efficient Algorithm for Computational Protein Design Problem

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical results in:

- **Title**: An Efficient Algorithm for Computational Protein Design Problem
- **Authors**: Yukai Zheng, Weikun Chen, Qingna Li
- **Source**: [https://arxiv.org/abs/2308.00360](https://arxiv.org/abs/2308.00360) (`arXiv:2308.00360v2`, 2023-08-01)

## Formalization Notes

Statement discrepancies identified during the formalization of Yukai Zheng, Weikun Chen, and
Qingna Li, *An Efficient Algorithm for Computational Protein Design Problem*
(`arXiv:2308.00360v2`, `interactnlmsample.tex`).

### 1. Theorem 4.3(iii) — Tied blockwise argmax does not force strict argmax equality along a subsequence

- **Source location**: Section 4, Theorem 4.3(iii) (`interactnlmsample.tex`, lines 394–397) and
  Appendix A (`interactnlmsample.tex`, lines 886–896).
- **Note**: Theorem 4.3(iii) assumes Assumption 4.2 (`x^k \to z` along an infinite subset
  `K \subseteq \{1, 2, \dots\}` for a global minimizer `z` of RQSAP), `\Vert z\Vert_0 > n`, and
  `\lvert J_i(z)\rvert > 1` for at least one block `i \in [n]`. It asserts that there exist an
  infinite subsequence `K' \subseteq K`, an integer `k_0 > 0`, and a QSAP-optimal solution `x^*`
  such that `J^k = \Gamma^*` for all `k \ge k_0`, `k \in K'`.

  However, even when `x^k` is a sequence of exact global minimizers of the quadratic penalty
  subproblem (Eq. (11)) under a geometric penalty schedule (`\sigma_k = 2 \cdot 2^k`)
  converging to `z`, the iterates `x^k` can preserve an exact tie between two rotamers in block
  `i` (`(x^k)^{(i)}_1 = (x^k)^{(i)}_2 > 0`) for every `k \ge 1`. In that situation
  `\lvert J_i^k\rvert \ge 2` for all `k \in K`, whereas every QSAP-feasible point `x^*` satisfies
  `\lvert \Gamma_i^*\rvert = 1`. Hence equality `J^k = \Gamma^*` cannot hold for any `k \in K`.
  (In Appendix A, lines 887–892, the proof simultaneously treats `J_{q_1}^k` as a single rotamer
  index `p_1` and claims `\Vert J_i^k\Vert_0 = 1` along `K'`, which assumes away persistent
  blockwise ties.)
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2308_00360.theorem3_iii_counterexample` in
  [`Papers/arxiv_2308_00360/PenaltyCounterexample.lean`](Papers/arxiv_2308_00360/PenaltyCounterexample.lean)
  exhibits an unequal-block interacting CPD instance (`l = ![2, 3]`, symmetric block-hollow
  nonzero `B`, `σ k = 2 * 2 ^ k`) with an exact global penalty-minimizer sequence `x^k`
  converging to a fractional relaxation optimum `z = (1/2, 1/2; 1, 0, 0)`, such that `x^k` has a
  block-`0` argmax tie `{0, 1}` for every `k` and no infinite `K' \subseteq \{k \mid k \ge 1\}`,
  threshold `k_0`, and QSAP-optimal `x^*` satisfy `argmaxSupport (x k) = posSupport xStar`.
- **Amended statements**:
  1. **Unconditional inclusion (`Papers.arxiv_2308_00360.theorem3_iii_subset_repair`)**: Under
     Assumption 4.2 (`x^k \to z` along an infinite `K` for a relaxation optimum `z`) and symmetric
     block-hollow `B`, there always exist an infinite subsequence `K' \subseteq K`, `k_0 > 0`, and
     a QSAP-optimal basis vector `basisVec sel` such that
     `posSupport (basisVec sel) \subseteq argmaxSupport (x k)` for all `k \ge k_0`, `k \in K'`
     (confirmed on the counterexample sequence by
     `Papers.arxiv_2308_00360.theorem3_iii_counterexample_subset_repair`). Selecting one rotamer
     per block from `J_i^k` therefore still yields a QSAP-optimal solution via Theorem 3.2 and
     Algorithm 1.
  2. **Necessary and sufficient condition for equality (`Papers.arxiv_2308_00360.theorem3_iii_eq_iff`)**:
     Under Assumption 4.2 and symmetric block-hollow `B`, equality
     `argmaxSupport (x k) = posSupport xStar` along an infinite tail of some `K' \subseteq K`
     holds if and only if `\forall i, (blockArgmax (x k) i).card = 1` holds infinitely often in
     `K`.

## Source & Attribution

- **Title**: *An Efficient Algorithm for Computational Protein Design Problem*
- **Author(s)**: Yukai Zheng, Weikun Chen, Qingna Li
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: [https://arxiv.org/abs/2308.00360](https://arxiv.org/abs/2308.00360) (`arXiv:2308.00360v2`); arXiv math.OC (2023-08-01)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication ([https://creativecommons.org/publicdomain/zero/1.0/](https://creativecommons.org/publicdomain/zero/1.0/), legal code: [https://creativecommons.org/publicdomain/zero/1.0/legalcode](https://creativecommons.org/publicdomain/zero/1.0/legalcode))
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see [https://creativecommons.org/publicdomain/zero/1.0/legalcode](https://creativecommons.org/publicdomain/zero/1.0/legalcode)).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2308_00360/` and `Papers/arxiv_2308_00360/**/*.lean`), and `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

The formalization proves all mathematical results from Sections 2–4 and Appendix A of
`arXiv:2308.00360v2` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`),
using no external axioms or custom assumptions.

- **Covered**:
  - Section 2: Computational protein design (CPD) energy model, quadratic semi-assignment problem
    (QSAP) matrix formulation, blockwise decomposition, simplex-product compactness/convexity, and
    coordinate flattening to $\mathbb{R}^m$ with $m = \sum_{i=1}^n l_i$.
  - Section 3: Continuous relaxation (RQSAP) over products of standard simplices, blockwise affine
    decomposition (Proposition 3.1), exact equivalence of QSAP and RQSAP optimal values and
    existence of an optimal discrete point (Theorem 3.2), and the finite-step rounding algorithm
    (Algorithm 1 and Remark 2).
  - Section 4 and Appendix A: Quadratic penalty subproblems with nonnegativity constraints, global
    attainment for sufficiently large penalty parameters, geometric penalty schedules (Algorithm 2),
    accumulation-point convergence to relaxation optima (Theorem 4.1), support and argmax
    identification under unit-simplex sparsity (Theorem 4.3(i), Theorem 4.4) and unique blockwise
    maxima (Theorem 4.3(ii)), and a formal counterexample plus adjusted formulations for the
    tied-argmax case (Theorem 4.3(iii); see `## Formalization Notes`). Note that `theorem3_i` and
    `theorem3_ii` omit redundant hypotheses from the source statements (`K.Infinite` and
    `‖z‖₀ > n`, respectively) and hence strictly generalize those statements while remaining
    equivalent on the paper's domain.
- **Omitted**:
  - Section 5: Numerical MATLAB/Gurobi timing and objective tables on external benchmark datasets
    (`1HZ5`, `1CSK`, etc.), which are empirical benchmark experiments rather than formal
    theorems.

## Module Structure

| Paper Section | Module | Main Contents |
|:--- |:--- |:--- |
| Entrypoint | [`Papers/arxiv_2308_00360/`](Papers/arxiv_2308_00360/) | Umbrella exporting all nine modules |
| Section 2, notation | [`Papers/arxiv_2308_00360/Formulation.lean`](Papers/arxiv_2308_00360/Formulation.lean) | Block vectors, $\ell_0$/support/argmax sets, CPD energy & QSAP matrix models |
| Sections 2–3 | [`Papers/arxiv_2308_00360/Feasibility.lean`](Papers/arxiv_2308_00360/Feasibility.lean) | QSAP/RQSAP feasible sets, simplex-product compactness, global attainment, flattening to $\mathbb{R}^m$ |
| Section 3 | [`Papers/arxiv_2308_00360/Relaxation.lean`](Papers/arxiv_2308_00360/Relaxation.lean) | Proposition 3.1 (`blockGrad`, `hasGradientAt_qsapObj`, `qsapObj_eq_blockGrad_dot_add_blockRest`, `blockUpdateAffineMap`) |
| Section 3 | [`Papers/arxiv_2308_00360/Rounding.lean`](Papers/arxiv_2308_00360/Rounding.lean) | Theorem 3.2 (`exists_isRelaxationOptimal_and_isQSAPOptimal`, `sInf_qsapObj_qsapFeasibleSet_eq_relaxationFeasibleSet`), Algorithm 1 (`alg1`), Remark 2 |
| Section 4 | [`Papers/arxiv_2308_00360/PenaltySubproblem.lean`](Papers/arxiv_2308_00360/PenaltySubproblem.lean) | Quadratic penalty objective, attainment above threshold, `IsGeometricPenaltySeq`, `IsPenaltyMinimizerSeq`, Algorithm 2 |
| Section 4, Appendix A | [`Papers/arxiv_2308_00360/PenaltyConvergence.lean`](Papers/arxiv_2308_00360/PenaltyConvergence.lean) | Theorem 4.1 (`theorem2_penalty_convergence`, `theorem2_cluster_pt`, `theorem2_of_isGeometricPenaltySeq`), Theorem 4.3(i)–(ii), Theorem 4.4, adjusted formulations for Theorem 4.3(iii) |
| Section 4, Appendix A | [`Papers/arxiv_2308_00360/PenaltyCounterexample.lean`](Papers/arxiv_2308_00360/PenaltyCounterexample.lean) | Unequal-block (`l = ![2, 3]`) exact penalty-minimizer counterexample to Theorem 4.3(iii) equality (`theorem3_iii_counterexample`) and subset repair instance |
| Concrete instances | [`Papers/arxiv_2308_00360/Examples.lean`](Papers/arxiv_2308_00360/Examples.lean) | Unequal-block (`l = ![2, 3]`) interacting CPD/QSAP instance in the `‖z‖₀ = n` regime and flattened realization |
| Concrete instances | [`Papers/arxiv_2308_00360/TieExamples.lean`](Papers/arxiv_2308_00360/TieExamples.lean) | Unequal-block (`l = ![2, 3]`) interacting instance exhibiting `‖z‖₀ > n` unique-argmax and tied-argmax fractional optima |
