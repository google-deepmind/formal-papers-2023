# Rainbow Greedy Matching Algorithms (`arXiv:2307.00657`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Patrick Bennett, Colin Cooper, and Alan Frieze,
*Rainbow Greedy Matching Algorithms* (`arXiv:2307.00657v1`).

## Scope

This formalization covers every compiled mathematical definition, algorithm, differential
equation analysis, asymptotic lemma, and main theorem in `main.tex`
(lines 1–777, up to `\end{document}`), including:

- **GREEDY and MODIFIED GREEDY algorithms** on the uniform `m`-edge Erdős–Rényi random graph
  `SimpleGraph.uniformRandom (Fin n) m` (`m = ⌊c n / 2⌋`) with independent uniform edge coloring
  from `Fin q` (`q = ⌊κ n⌋`), together with deterministic rainbow-matching invariants and
  counting identities (Equation (13)).
- **Warnke's differential equation method** (Theorem 3, citing Theorem 2 and Lemma 11 of Warnke),
  proved from scratch under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in
  `PaperLib.Probability.Combinatorics.DifferentialEquationMethod`.
- **Deferred decisions and trajectory concentration** (Equations (6) and (22)) for both
  algorithms.
- **Theorem 1(a)–(c)** and the **amended Theorem 1(d)** (see [Formalization Notes](#formalization-notes)
  for the typographical factor `2c + 1` vs. `c + 1` in `main.tex:256`, its formal disproof
  `Papers.arxiv_2307_00657.theorem1_d_literal_false`, and the adjusted formulation
  `Papers.arxiv_2307_00657.theorem1_d_repaired` matching Lemma 5).
- **Lemmas 4, 5, and 6** and **Lemma 7** (the Section 3.1 convexity lemma).
- **Theorem 2(a)–(b)**, with Theorem 2(b) established in its literal form
  `μ ≤ ((c - 1 + e^{-c}) / (2c - 1 + e^{-c})) * n` w.h.p. (and strengthened to all `κ > 0`).
- **Comparison conjecture** (`main.tex:311`) formalized as the proposition
  `Papers.arxiv_2307_00657.greedyLeModifiedGreedyConjecture` on the coupled probability space
  `Papers.arxiv_2307_00657.coupledMeasure`. The numerical illustration table (`main.tex:296-310`)
  and prose remarks in Section 4 (`Final thoughts`) contain no additional theorems.

## Module Map

- `Papers/arxiv_2307_00657/` — Umbrella module exporting all submodules below.
- `Papers/arxiv_2307_00657/Algorithm.lean` — Rainbow matching predicates, finite Markov-chain
  models for GREEDY and MODIFIED GREEDY (`greedyMeasure`, `modGreedyMeasure`, `coupledMeasure`),
  deterministic invariants (`greedy_before_stop`, `modGreedy_before_stop`, termination, and
  final-matching bounds), and `greedyLeModifiedGreedyConjecture`.
- `Papers/arxiv_2307_00657/CombinatorialBounds.lean` — Exact uniform-graph and uniform-coloring
  one-step expectations (`greedyStepAvg_id`, `modGreedyStepAvg_verts`, `modGreedyStepAvg_edges`),
  the isolated-vertex exponential approximation (`abs_isoProb_sub_exp_le`), and binomial/hypergeometric
  one-step tail bounds (`greedyStepAvg_tail_le`, `modGreedyStepAvg_tail_le`).
- `Papers/arxiv_2307_00657/DeferredDecisions.lean` — Deferred-decisions filtration
  (`exposedFiltration`) and exact conditional uniformity reductions (`greedy_condExp_step_eq`,
  `modGreedy_condExp_step_eq`).
- `Papers/arxiv_2307_00657/GreedyODE.lean` — Closed-form GREEDY ODE solution `greedyM`, unique
  positive root `greedyTau0`, and asymptotic lemmas (`lemma_k_near_half`, `lemma_k_large`,
  `lemma_k_large_all`, `lemma_k_small`).
- `Papers/arxiv_2307_00657/ModifiedGreedyODE.lean` — MODIFIED GREEDY integral/ODE solution
  (`modGreedyN`, `modGreedyM`, `modGreedyTau0`), uniqueness (`modGreedyN_unique`), 2D ODE system
  (`hasDerivWithinAt_modGreedySystem`), Lemma 7 convexity (`modGreedyF_convexOn`,
  `modGreedyF_strictConvexOn`), and strict chord bound (`one_sub_modGreedyTau0_lt`).
- `Papers/arxiv_2307_00657/GreedyConcentration.lean` — Trajectory concentration
  (`greedy_trajectory_whp`) and final matching-size concentration (`greedy_finalMatchingSize_whp`,
  `greedy_finalMatchingSize_ratio_whp`) via Warnke's differential equation method.
- `Papers/arxiv_2307_00657/ModGreedyConcentration.lean` — Simultaneous trajectory concentration
  (`modGreedy_trajectory_whp`) and final matching-size concentration
  (`modGreedy_finalMatchingSize_whp`, `modGreedy_finalMatchingSize_ratio_whp`).
- `Papers/arxiv_2307_00657/MainTheorems.lean` — Headline theorems (`theorem1_a`, `theorem1_b`,
  `theorem1_c`, `theorem1_d_literal_false`, `theorem1_d_repaired`, `theorem1_d_uncolored_limit`,
  `theorem2_a`, `theorem2_b`, `theorem2_b_pos`, and `exists_joint_paper_witness`).
- `PaperLib/Probability/Combinatorics/DifferentialEquationMethod.lean` — Paper-independent
  formalization of the maximal two-sided Azuma–Hoeffding inequality, local Picard–Lindelöf
  existence and uniqueness on open domains, and Warnke's differential equation method.

## Formalization Notes

1. **Theorem 1(d) (`main.tex:256`, `arXiv:2307.00657v1`) —
   Typographical factor `2c + 1` instead of `c + 1` in the denominator (repairable).**

   - **Compiled statement**: Theorem 1(d) states that for $\kappa \gg 1$, w.h.p.
     $$
       \mu \sim \tfrac{1}{2}\!\left(1 - \frac{1}{2c + 1 + \varepsilon_\kappa}\right) n,
       \qquad
       \varepsilon_\kappa = \frac{\log(c+1)}{2\kappa - 1} - \frac{c}{2\kappa} + O\!\left(\frac{c}{\kappa^2}\right).
     $$
   - **Note**: In the denominator, $2c + 1 + \varepsilon_\kappa$ has an extraneous factor of
     $2$ multiplying $c$. Lemma 5 (`main.tex:508`) and the surrounding discussion
     (`main.tex:228, 452-453`) correctly derive the denominator
     $c + 1 - \frac{c}{2\kappa} + \frac{\log(c+1)}{2\kappa - 1} + O(c/\kappa^2)$, whose
     $\kappa \to \infty$ limit recovers the uncolored greedy matching fraction
     $\frac{1}{2}\left(1 - \frac{1}{c + 1}\right) = \frac{c}{2(c + 1)}$ of Dyer, Frieze, and
     Pittel. By contrast, the literal denominator $2c + 1 + \varepsilon_\kappa$ tends to the
     strictly larger value $\frac{1}{2}\left(1 - \frac{1}{2c + 1}\right)$ for every $c > 0$.
   - **Formal disproof (standard Lean axioms)**:
     `Papers.arxiv_2307_00657.theorem1_d_literal_false` proves that for every $c > 0$, no
     constants $C \ge 0$ and $\kappa_0 \ge 1$ make the literal $2c + 1 + \varepsilon_\kappa$
     asymptotic hold w.h.p. for all $\kappa \ge \kappa_0$.
   - **Formalization**:
     `Papers.arxiv_2307_00657.theorem1_d_repaired` (via
     `Papers.arxiv_2307_00657.lemma_k_large_all`) establishes the corrected statement with
     denominator $c + 1 + \varepsilon_\kappa$ for all $c > 0$ and all $\kappa \ge 1$ with explicit
     remainder bound $|r| \le c / \kappa^2$, and
     `Papers.arxiv_2307_00657.theorem1_d_uncolored_limit` confirms convergence to
     $c / (2(c + 1))$ as $\kappa \to \infty$.

## Source & Attribution

- **Title**: *Rainbow Greedy Matching Algorithms*
- **Author(s)**: Patrick Bennett, Colin Cooper, Alan Frieze
- **Copyright**: Copyright © 2023 Patrick Bennett, Colin Cooper, Alan Frieze (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.00657 (`arXiv:2307.00657v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
