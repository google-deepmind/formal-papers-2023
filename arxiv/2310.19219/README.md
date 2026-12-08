# On the Poisson Equation for Nonreversible Markov Jump Processes (`arXiv:2310.19219v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Faezeh Khodabandehlou, Christian Maes, and Karel Netočný**, *"On the
Poisson equation for nonreversible Markov jump processes"*, `arXiv:2310.19219v1` (*Journal of
Mathematical Physics* **65**, 043301 (2024)).

## Formalization Notes

The notes below record statement discrepancies identified in the compiled LaTeX source
`version1.tex` (`arXiv:2310.19219v1`, Faezeh Khodabandehlou,
Christian Maes, and Karel Netočný, *On the Poisson equation for nonreversible Markov jump
processes*, J. Math. Phys. 65, 043301 (2024), DOI: https://doi.org/10.1063/5.0184909), together
with compiling counterexamples on the intended finite irreducible Markov jump process carriers and
the corresponding amended statements proved under standard Lean axioms.

---

### 1. Theorem V.3 (Section V.B, Eq. (5.8), `version1.tex` lines 803–816): Omitted Two-Tree Forest Multiplicity

- **Source location**: Section V.B (*Via graphical representation*), `version1.tex`
  lines 800–816 (Eq. (5.7), Theorem V.3, Eq. (5.8)).
- **Compiled statement**: With $\|f\| := \max_y |f(y)|$, $\|k\| := \max_{(u, u')} k(u, u')$, and
  $W := \sum_y w(y)$ denoting the total weight of all rooted spanning trees (Eq. (4.1)),
  Theorem V.3 states that for every state $x \in K$, the centered solution $V$ of $LV + f = 0$
  satisfies
  $$|V(x)| \le \frac{n \, \|k\|^{n - 2}}{W} \, \|f\|,$$
  where $n = |K|$.
- **Origin of discrepancy**: In the proof (`version1.tex` line 813), the displayed estimate
  $$w(x \to y)\, f(y) \le \|f\| \, \|k\|^{n - 2}$$
  bounds the edge-weight product $\prod_{(u, u') \in F} k(u, u') \le \|k\|^{n - 2}$ of a single
  spanning two-tree forest $F \in \mathcal{F}^{x \to y}$, omitting the number of forests
  $|\mathcal{F}^{x \to y}|$ summed in $w(x \to y) = \sum_{F \in \mathcal{F}^{x \to y}} w(F)$
  (Eq. (4.2)). When $n \ge 4$ (and on graphs where $|\mathcal{F}_{n - 2}| > n$), a pair
  $(x, y)$ can admit multiple spanning two-tree forests, so $w(x \to y)$ can exceed $\|k\|^{n - 2}$
  and $|V(x)|$ can exceed $\frac{n \, \|k\|^{n - 2}}{W} \, \|f\|$.
- **Compiling counterexample**: Formalized in
  `Papers/arxiv_2310_19219/GraphicalBounds.lean` (`counterexample_literal_th5_fin4`,
  `exists_counterexample_literal_th5_fin4`) and connected directly to the semigroup quasipotential
  in `Papers/arxiv_2310_19219/QuasipotentialAndFirstPassage.lean`
  (`counterexample_quasipotential_th5_fin4`).
  Take the $n = 4$ state space $K = \mathrm{Fin}\, 4$ with unit off-diagonal transition rates
  $k(u, u') = 1$ for $u \ne u'$ and $k(u, u) = 0$ (`unitCompleteRates (Fin 4)`):
  - The induced loopless digraph is the complete digraph $K_4$, which is strongly connected
    (`isIrreducibleJumpRates_unitCompleteRates`), with unique stationary distribution
    $\rho^s = (1/4, 1/4, 1/4, 1/4)$ and $\|k\| = 1$ (`maxRateNorm_unitCompleteRates_fin4`).
  - By Cayley's formula (`totalTreeWeight_unitCompleteRates_fin4`), each vertex has $4^2 = 16$
    rooted spanning trees of weight $1$, so $W = 4 \times 16 = 64$.
  - Take the centered source $f = (3, -1, -1, -1)$ (`counterexampleSourceFin4`,
    $\langle f \rangle^s = 0$, $\|f\| = 3$). The unique centered solution of $LV + f = 0$ is
    $V = (3/4, -1/4, -1/4, -1/4)$ (`counterexamplePotentialFin4`,
    `graphicalQuasipotential_counterexampleFin4`).
  - At state $x = 0$, $|V(0)| = \frac{3}{4} = \frac{48}{64}$, whereas the literal right-hand side
    of Eq. (5.8) equals
    $$\frac{4 \cdot 1^{4 - 2}}{64} \cdot 3 = \frac{12}{64} = \frac{3}{16} < \frac{3}{4}.$$
- **Proved adjusted formulations**: Formalized in `GraphicalBounds.lean` and
  `QuasipotentialAndFirstPassage.lean`:
  1. **Two-tree weight bound** (`abs_poisson_le_totalTwoTreeWeight_div`,
     `abs_quasipotential_le_totalTwoTreeWeight_div`): using $\sum_{y \in K} w(x \to y) = W_2$,
     $$|V(x)| \le \frac{W_2}{W} \, \|f\|.$$
  2. **Graph-dependent two-tree forest-count bound**
     (`abs_poisson_le_twoTreeForestCount_mul_pow_div`,
     `abs_quasipotential_le_twoTreeForestCount_mul_pow_div`): accounting for the cardinality
     $|\mathcal{F}_{n - 2}|$ of spanning two-tree in-forests of the support digraph,
     $$|V(x)| \le \frac{|\mathcal{F}_{n - 2}| \, \|k\|^{n - 2}}{W} \, \|f\|.$$
  3. **Graph-independent Cayley forest bound** (`abs_poisson_le_cayley_mul_pow_div`,
     `abs_quasipotential_le_cayley_mul_pow_div`): since $|\mathcal{F}_{n - 2}(G)| \le
     |\mathcal{F}_{n - 2}(K_n)| = (n - 1) n^{n - 2}$ (`twoTreeForestCount_le_cayley`, proved with
     equality on `unitCompleteRates` in `twoTreeForestCount_unitCompleteRates`),
     $$|V(x)| \le \frac{(n - 1) n^{n - 2} \, \|k\|^{n - 2}}{W} \, \|f\|.$$
  4. **Small-state-space regime** (`abs_poisson_le_literal_of_card_le_two`,
     `abs_quasipotential_le_literal_of_card_le_two`): when $|K| \le 2$, $|\mathcal{F}_{n - 2}| \le n$,
     so the literal inequality $|V(x)| \le \frac{n \, \|k\|^{n - 2}}{W} \, \|f\|$ holds as written.

---

### 2. Section III.A Exact-Potential Sign Remark (`version1.tex` line 404)

- **Source location**: Section III.A (*Quasipotential*), `version1.tex` line 404.
- **Compiled statement**: Referring to the centered solution $V$ of the Poisson equation
  $LV(x) + f(x) = 0$ (Eq. (3.2), line 393) with $\langle V \rangle^s = 0$, line 404
  remarks: *"In the case where $f = LE$ for some potential function $E$, we have
  $V = E - \langle E \rangle^s$."*
- **Note**: Under the sign convention $LV + f = 0$ of Eq. (3.2),
  setting $f = LE$ gives $L(V + E) = 0$ (consistent with `version1.tex` line 789, where
  $f = LE + h$ is rewritten as $L(V + E) + h = 0$), so the unique centered solution is
  $V = -(E - \langle E \rangle^s) = \langle E \rangle^s - E$, whereas $V = E - \langle E \rangle^s$
  corresponds to $f = -LE = \mathcal{L} E$.
- **Compiling counterexample and proved repairs**: Formalized in
  `Papers/arxiv_2310_19219/QuasipotentialAndFirstPassage.lean`:
  - `counterexample_potential_sign_fin2`: on $K = \mathrm{Fin}\, 2$ with unit off-diagonal jump
    rates (`unitCompleteRates (Fin 2)`) and $E = (1, -1)$ ($\langle E \rangle^s = 0$),
    $f = LE = (-2, 2)$ is centered and the unique centered solution $V = \mathrm{quasipotential}\, k\, f$
    satisfies $V(0) = -1 \ne +1 = E(0) - \langle E \rangle^s$.
  - `quasipotential_applyGenerator` and `quasipotential_neg_applyGenerator`: prove both exact
    identities $V = -(E - \langle E \rangle^s)$ when $f = LE$ and $V = E - \langle E \rangle^s$
    when $f = -LE$.

## Source & Attribution

- **Title**: *On the Poisson equation for nonreversible Markov jump processes*
- **Author(s)**: Faezeh Khodabandehlou, Christian Maes, Karel Netočný
- **Copyright**: Copyright © 2023 Faezeh Khodabandehlou, Christian Maes, Karel Netočný (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.19219 (`arXiv:2310.19219v1`); DOI: https://doi.org/10.1063/5.0184909; J. Math. Phys. 65, 043301 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every theorem, proposition, corollary, and proof argument in the compiled source of
`arXiv:2310.19219v1` (Sections II–V and Appendices A–B, including the cited Matrix-Forest and
Laplacian group-inverse representations) is formalized and proved in Lean 4 **under standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms, external
megatheorems, or unproved conjecture hypotheses.

Two statement discrepancies in `arXiv:2310.19219v1` — the omitted spanning two-tree forest
multiplicity factor in Theorem V.3 (Eq. (5.8)) and a sign convention slip in the exact-potential
remark of Section III.A — are documented in `## Formalization Notes` alongside compiling
counterexamples on finite irreducible Markov jump processes and proved sharp amended bounds.

## Module Overview

All paper-specific declarations reside inside `namespace Papers.arxiv_2310_19219` and are
exported via [`Papers/arxiv_2310_19219/`](Papers/arxiv_2310_19219/):

- [`SetupAndGenerator.lean`](Papers/arxiv_2310_19219/SetupAndGenerator.lean) — **Section II (`Setup`)**: induced loopless
  support digraph, irreducible jump rate systems (`IsIrreducibleJumpRates`), backward generator
  `backwardGenerator` and operator `applyGenerator`, matrix exponential semigroup
  `generatorSemigroup`, harmonic maximum principle, unique positive stationary distribution
  `stationaryDist`, stationary expectation `stationaryMean`, centered observables `IsCentered`,
  exponentially fast convergence to stationarity, and non-reversible 3-state witnesses.
- [`JumpProcessAndStopping.lean`](Papers/arxiv_2310_19219/JumpProcessAndStopping.lean) — **Sections II & III.B (`Stopped
  accumulation`)**: continuous-time Markov jump process `jumpProcess` constructed via Poisson
  uniformization on the probability space `(JumpSampleSpace K, jumpProcessLaw k x)`, semigroup
  expectation identity, random escape time `escapeTime` / `escapeTimeReal`, stopped jump process
  `stoppedJumpProcess` with modified rates `stoppedRates` and generator `stoppedGenerator`,
  survival probability identity, exponential tightness when $K \setminus H \ne \emptyset$,
  pathwise and expected stopped accumulation `stoppedAccumulation`, and unique solvability of the
  stopped and general boundary-value Poisson equations.
- [`KirchhoffAndTreeChain.lean`](Papers/arxiv_2310_19219/KirchhoffAndTreeChain.lean) — **Section IV.A (`Kirchhoff formula`)
  & Appendix A (`On proving the Kirchhoff formula`)**: canonical weighted jump multigraph
  `rateDigraph`, rooted spanning trees `RootedSpanningTree`, vertex and total tree weights
  `vertexTreeWeight` and `totalTreeWeight`, Anantharam–Tsoucas edge-swap bijection (`graftEquiv`),
  detailed balance of the symmetrized Markov chain on rooted spanning trees, and Proposition IV.1
  expressing `stationaryDist` as `vertexTreeWeight k x / totalTreeWeight k`.
- [`GraphicalPoisson.lean`](Papers/arxiv_2310_19219/GraphicalPoisson.lean) — **Section IV.B (`Graphical representation of
  the solution of the Poisson equation`)**: spanning two-tree in-forests `IsTwoTreeForest`,
  rooted, separated, and three-point split forest weight sums (`twoTreeRootedWeight`,
  `twoTreeSeparatedWeight`, `twoTreeSplitWeight`, `totalTwoTreeWeight`), constructive non-root
  involution and root tree-gluing bijections corresponding to Figures 1–4, direct combinatorial
  proofs of Theorems IV.2 and IV.3, and Corollary IV.4 (Kemeny identity).
- [`AppendixMatrixForest.lean`](Papers/arxiv_2310_19219/AppendixMatrixForest.lean) — **Appendix B (`Matrix Forest
  Theorem`)**: weighted digraph adjacency, out-degree diagonal, and Laplacian `digraphLaplacian`
  ($L = -\mathcal{L}$), Drazin/group invertibility of index $1$, Theorems B.1 and B.2 for the
  resolvent $(I + \alpha \mathcal{L})^{-1}$ and group inverse $\mathcal{L}^\#$ / $L^\#$, resolvent
  and group-inverse derivations of Theorem IV.2, and Theorem B.3
  $\tau = (L^\# - \mathbb{1} L^\#_{\mathrm{dg}}) D$.
- [`GraphicalBounds.lean`](Papers/arxiv_2310_19219/GraphicalBounds.lean) — **Section V.B (`Bounds via graphical
  representation`)**: observable and jump-rate maximum norms `supNorm` and `maxRateNorm`,
  `Fin 4` complete-digraph counterexample to the literal inequality in Theorem V.3, sharp
  two-tree-weight, forest-count, and Cayley $(n - 1) n^{n - 2}$ upper bounds, small-state-space
  $|K| \le 2$ case, and uniform low-temperature quasipotential bounds for parameterized rate
  families.
- [`QuasipotentialAndFirstPassage.lean`](Papers/arxiv_2310_19219/QuasipotentialAndFirstPassage.lean) — **Sections III.A &
  III.C (`Quasipotential` and `First-passage times`) & Headline Unification**: global Poisson
  equation `IsPoissonSolution`, semigroup improper integral `quasipotential` and relaxation excess
  formula, exact-potential identities and `Fin 2` sign witness, mean escape time `meanEscapeTime`
  and boundary jump sum rule, mean first-passage time `meanFirstPassageTime`, Green's function
  identity, Proposition III.1, and unification of `quasipotential` and `meanFirstPassageTime` with
  the graphical and group-inverse representations of Section IV.B, Section V.B, and Appendix B.
- [`FirstPassageBounds.lean`](Papers/arxiv_2310_19219/FirstPassageBounds.lean) — **Section V.A (`Bounds via mean
  first-passage times`)**: centered observable norm `centeredSupNorm`, expected centered
  first-passage accumulation `centeredFirstPassageAccum`, Theorem V.1
  ($V(x) - V(y) = \tilde{v}(x, y)$ and $|V(x) - V(y)| \le \|f\| \min\{\tau(x, y), \tau(y, x)\}$),
  sign-change states and path oscillation bounds, and Theorem V.2 (localized residual bound via
  $f = LE + h_E$ supported on $\mathcal{D}$).

### Reusable Shared Prerequisites Added to `PaperLib`

- `PaperLib.Combinatorics.MatrixTree.DirectedForest` — spanning converging forests
  (`DirectedMultigraph.IsInForest`), forest dimension `inForestDim`, forest weight enumerators,
  Chebotarev–Shamis Directed Matrix-Forest Theorem for $(I + \alpha \mathcal{L})^{-1}$, and
  Cayley's complete loopless digraph forest enumeration.
- `PaperLib.Combinatorics.MatrixTree.LaplacianGroupInverse` — group invertibility
  (`drazinIndex ≤ 1`), resolvent asymptotics as $\alpha \to +\infty$, and Chebotarev–Agaev's
  graphical formula for `drazinInverse` of a nonnegative-weighted directed Laplacian.
