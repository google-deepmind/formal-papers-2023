# Optimal design of vaccination policies: A case study for Newfoundland and Labrador (`arXiv:2308.05204`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical formulations, polyhedral theorems, aggregated valid
inequalities, and analytical examples from Faraz Khoshbakhtian, Hamidreza Validi, Mario Ventresca,
and Dionne Aleman, *Optimal design of vaccination policies: A case study for Newfoundland and
Labrador* (`arXiv:2308.05204`).

## Formalization Notes

The notes below record minor mathematical statement discrepancies and implicit conventions clarified
while formalizing Faraz Khoshbakhtian, Hamidreza Validi, Mario Ventresca, and Dionne Aleman,
*Optimal design of vaccination policies: A case study for Newfoundland and Labrador*
(`arXiv:2308.05204`, `main.tex`). All main propositions, lemmas, and theorems in Section 2 hold
under these clarified conventions.

### 1. Initial 2-Hop Pair Count on the $3 \times 3$ Grid in Figure 1(b)

- **Source location**: `main.tex`, Section 1, Figure 1(b) caption.
- **Note**: The caption states that in the $3 \times 3$ grid graph on $9$ vertices
  ($12$ edges), *"removing vertex 5 decreases the number of connections with length at most two from
  24 to 16."* Before vertex removal, the $3 \times 3$ grid actually has **$26$** unordered pairs at
  hop distance at most $2$, not $24$:
  - $12$ edges at distance $1$;
  - $4$ diagonal pairs at distance $2$ ($\{1,5\}, \{3,5\}, \{5,7\}, \{5,9\}$);
  - $4$ diamond pairs around the center at distance $2$ ($\{2,4\}, \{2,6\}, \{4,8\}, \{6,8\}$);
  - $4$ boundary-corner pairs at distance $2$ ($\{1,3\}, \{7,9\}, \{1,7\}, \{3,9\}$);
  - **$2$ opposite-midpoint pairs at distance $2$ routed through center vertex $5$**
    ($\{2,8\}$ via $2 - 5 - 8$ and $\{4,6\}$ via $4 - 5 - 6$), which were omitted from the TikZ
    overlay in Figure 1(b).
  Removing center vertex $5$ eliminates both $\{2,8\}$ and $\{4,6\}$ alongside the $8$ pairs
  incident to vertex $5$, leaving **$16$** surviving pairs at distance at most $2$. Consequently,
  removing vertex $5$ remains uniquely optimal for $2$-DCNDP with budget $b = 1$, decreasing the
  objective from $26$ to $16$.
- **Lean formalization**: `Papers/arxiv_2308_05204/ExamplesAndReproduction.lean` proves the exact
  initial count `dcndpObjective_grid3x3Graph_two_empty : dcndpObjective grid3x3Graph 2 ∅ = 26`, the
  post-deletion count `dcndpObjective_grid3x3Graph_two_center : dcndpObjective grid3x3Graph 2 {4} = 16`,
  and optimality `isDCNDPOptimal_grid3x3Graph_two` (with `4 : Fin 9` representing vertex $5$).

### 2. Integrality of $x_e$ in Theorem 1 (Aggregated 2-DCNDP Formulation)

- **Source location**: `main.tex`, Section 2.2, Theorem 1 (following Lemma 2 and Eq. (3f)).
- **Note**: In the disaggregated 2-DCNDP formulation (Eq. (3)), integrality of the connection
  variables $x_e$ can be relaxed to $x_e \in \mathbb{R}_+$ (Eq. (3f)) because constraints (3b)–(3c)
  with binary $y_v \in \{0,1\}$ imply $x_e \ge 1$ whenever a 1-hop or 2-hop connection remains,
  ensuring binary $x_e$ at optimality. When replacing constraints (3b) with the aggregated
  inequalities (Eq. (4)) in Theorem 1, however, equivalence between the disaggregated and aggregated
  2-DCNDP formulations relies on Lemma 2's hypothesis that $(\hat{x}, \hat{y})$ is an *integer*
  feasible solution: integrality on $x_e$ must be restored rather than keeping Eq. (3f)'s continuous
  relaxation $x_e \ge 0$. Retaining continuous $x_e \ge 0$ admits strictly fractional solutions to
  Eq. (4) that violate Eq. (3b); for instance, on the 4-cycle $C_4$ with vertices $\{0,1,2,3\}$
  and edges $0-1-2-3-0$, setting $y = (0, 1, 0, 0)$ and $x_{\{0,2\}} = \frac{1}{2}$ satisfies
  Eq. (4) for $\{0,2\}$ ($\frac{(1 - y_1) + (1 - y_3)}{2} - y_0 - y_2 = \frac{1}{2} \le x_{\{0,2\}}$)
  while violating Eq. (3b) for common neighbor $3$ ($1 - y_0 - y_2 - y_3 = 1 > \frac{1}{2}$).
- **Lean formalization**: `Papers/arxiv_2308_05204/TwoDCNDP.lean` formalizes Theorem 1 over
  `IsTwoDCNDPAggIntFeasible` (binary $y$ and nonnegative integer $x$) in
  `isTwoDCNDPDisaggInt_iff_aggIntFeasible`, `exists_twoDCNDPAggIntFeasible_obj_le_iff`,
  `isDCNDPOptimal_two_of_isTwoDCNDPAggIntOptimal`, and `isTwoDCNDPAggIntOptimal_solOfFinset`.
  `Papers/arxiv_2308_05204/ExamplesAndReproduction.lean` formalizes the $C_4$ fractional
  counterexample as `cycle4SepPoint` (`aggregatedIneqHolds_cycle4SepPoint`,
  `not_disagg_ineq_cycle4SepPoint`, and `not_isTwoDCNDPLPRelaxFeasible_cycle4SepPoint`).

## Source & Attribution

- **Title**: *Optimal design of vaccination policies: A case study for Newfoundland and Labrador*
- **Author(s)**: Faraz Khoshbakhtian, Hamidreza Validi, Mario Ventresca, Dionne Aleman
- **Copyright**: Copyright © 2023 Faraz Khoshbakhtian, Hamidreza Validi, Mario Ventresca, Dionne Aleman (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.05204 (`arXiv:2308.05204v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every mathematical definition, proposition, lemma, theorem, and analytical example in Sections 1–3
  of `arXiv:2308.05204` is formalized and proved **under standard Lean axioms** (`propext`,
  `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2308_05204`.
- Empirical computational experiments in Section 3 (Gurobi MIP solve times on partitioned morPOP
  contact networks of Newfoundland and Labrador and `scikit-learn` decision-tree training) are
  outside the scope of formal mathematical theorem proving.

## Module Structure

- `Papers/arxiv_2308_05204/`: Top-level umbrella re-exporting all modules below.
- `Papers/arxiv_2308_05204/CombinatorialDCNDP.lean`: Combinatorial $k$-DCNDP on induced subgraphs
  $G[V \setminus D]$, 1-hop and 2-hop pair characterizations, the edge-squared set $E^2$, common
  neighbor sets, and binary deletion-vector extraction (Section 2).
- `Papers/arxiv_2308_05204/OneDCNDP.lean`: Mixed-integer linear programming formulation Eq. (1)
  for 1-DCNDP, LP-relaxation polyhedron $\mathcal{P}_1$ (Eq. (2)), convexity and polyhedrality of
  $\mathcal{P}_1$, and exact objective/optimality equivalence with combinatorial 1-DCNDP
  (Section 2.1).
- `Papers/arxiv_2308_05204/TwoDCNDP.lean`: Disaggregated (Eq. (3)) and aggregated (Eq. (4))
  2-DCNDP MIP formulations, validity of Eq. (4) on the LP relaxation (Lemma 1), equivalence of
  Eq. (4) and Eq. (3b) on integer points (Lemma 2 and Theorem 1), and exact equivalence with
  combinatorial 2-DCNDP (Section 2.2).
- `Papers/arxiv_2308_05204/PolyhedralFullDim.lean`: Affine-independence dimension and facet criteria,
  compactness characterization of $\mathcal{P}_1$, full-dimensionality of $\mathcal{P}_1$ for
  $b \ge 1$ (Proposition 1), and sharpness at $b \le 0$ (Section 2.1).
- `Papers/arxiv_2308_05204/PolyhedralFacets.lean`: Facet-defining proofs for the trivial box and
  nonnegativity inequalities $x_{uv} \ge 0$ ($b \ge 2$), $y_v \ge 0$ ($b \ge 1$), and $y_v \le 1$
  ($b \ge 2$) (Proposition 2), the non-trivial edge inequalities $1 - y_u - y_v \le x_{uv}$
  ($b \ge 1$) (Proposition 3), and sharpness witnesses on $P_3$ at $b = 1$ (Section 2.1).
- `Papers/arxiv_2308_05204/ExamplesAndReproduction.lean`: The $3 \times 3$ grid benchmark instance
  (Figure 1), graph density (Table 11), the basic reproduction number $R_0$ (Eq. (5)) with its
  degree-distribution identity and a 5-vertex witness proving non-monotonicity under vertex
  deletion, and a $C_4$ fractional LP separation witness (`cycle4SepPoint`) illustrating why
  Lemma 2 and Theorem 1 require integer feasibility on $x_e$ (Sections 1, 2.2, and 3).

## Source Notes

See `## Formalization Notes` for a minor counting discrepancy noted in the caption of Figure 1(b)
and the integrality convention on $x_e$ in Theorem 1.
