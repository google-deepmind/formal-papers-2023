# Minimizing the Externalities Variance in a LCFS-PR $M/G/1$ Queue under Various Constraints (`arXiv:2308.08189v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2308.08189v1` by Royi Jacobovic and Nikki Levering.

## Formalization Notes

The notes below record four statement discrepancies encountered in the compiled LaTeX source
`main.tex` (`arXiv:2308.08189v1`, Royi Jacobovic and Nikki Levering,
*Minimizing the externalities variance in a LCFS-PR $M/G/1$ queue under various constraints*)
under the paper's standing and local assumptions, together with the compiling counterexamples and
sharp amended statements proved in `Papers/arxiv_2308_08189/`.

---

### 1. Parity of $b - a$ in Remark 1 (`main.tex`, lines 479–481)

- **Compiled statement**: Following Definition 1 (`main.tex`, lines 472–478), where $0 < a < b$ are
  integers, $I_{a,b} \equiv \{a, a+1, \dots, b\}$, and $j \in I_{a,b}$ is a middle point of $I_{a,b}$
  if and only if $\lfloor (a+b)/2 \rfloor \le j \le \lceil (a+b)/2 \rceil$, Remark 1 states:
  > *"Note that once $b - a$ is odd, there is a unique middle point of $I_{a,b}$. In addition, if
  > $b - a$ is even, there are two middle points of $I_{a,b}$."*
- **Discrepancy and counterexample**: Because the cardinality $|I_{a,b}| = b - a + 1$ has the
  opposite parity to $b - a$ (compare `main.tex`, lines 659–660), the two parity cases are swapped:
  - For $a = 1, b = 2$ ($0 < a < b$, $b - a = 1$ odd), $\lfloor 3/2 \rfloor = 1$ and
    $\lceil 3/2 \rceil = 2$, so $I_{1,2} = \{1, 2\}$ has **two** middle points $\{1, 2\}$.
  - For $a = 1, b = 3$ ($0 < a < b$, $b - a = 2$ even), $\lfloor 4/2 \rfloor = \lceil 4/2 \rceil = 2$,
    so $I_{1,3} = \{1, 2, 3\}$ has a **unique** middle point $\{2\}$.
- **Formalization and adjusted formulation**: Both counterexamples and the sharp parity characterization
  (`Even (b - a)` gives unique middle point $(a + b)/2$; `Odd (b - a)` gives two middle points
  $(a + b)/2$ and $(a + b)/2 + 1$) are proved in `Papers/arxiv_2308_08189/CombinatorialPrelim.lean`.

---

### 2. Convex Hull over Discrete Domain $\Upsilon$ and $r = 0$ Tie-Break in Theorem 1 (`main.tex`, lines 535, 563–577)

- **Compiled statement**: Under $w \in (0, nx)$, $n \ge 2$, $x > 0$, $m \equiv \lfloor w/x \rfloor$,
  and $r \equiv w - mx$:
  1. Part 1 (`main.tex`, line 535) states that if $m = 0$, the set of optimal solutions of
     $\min_{\boldsymbol{v} \in \Upsilon} f(\boldsymbol{v})$ is
     $\mathrm{Conv}(\Gamma_{n+1})$, and Part 2 (`main.tex`, line 574) states
     $\mathrm{Conv}(\Gamma_{\delta^*}) \subseteq \arg\min_{\boldsymbol{v} \in \Upsilon} f(\boldsymbol{v})$.
  2. Part 2 (`main.tex`, lines 563–570) defines
     $\delta^* \equiv \delta_1$ if $A(\delta_1) < A(\delta_2)$ and $\delta_2$ otherwise, and asserts
     (`main.tex`, line 577): *"In particular, if $r = 0$, then
     $\delta^* = 1 + \lfloor \frac{n}{m+1} \rfloor = \lceil \frac{n+1}{m+1} \rceil$."*
- **Discrepancy and counterexamples**:
  1. **Discrete feasible set $\Upsilon$**: By definition (`main.tex`, lines 382–385), $\Upsilon$ is a
     finite discrete set, not a convex set. At $n = 2, x = 1, w = 1/2$ ($m = 0, r = 1/2$),
     $\Gamma_3 = \{(1/2, 0), (0, 1/2)\} = \Upsilon$, whereas the midpoint
     $(1/4, 1/4) \in \mathrm{Conv}(\Gamma_3)$ has $|\{i : v_i = 1/2\}| = 0 < 1$ and therefore does
     not belong to $\Upsilon$ (and similarly at $m \ge 1$, e.g., $n = 4, x = 1, w = 3/2$). Moreover,
     at $m \ge 1$ and $r > 0$ (e.g., $n = 7, x = 1, w = 11/5$, where $\delta^* = 3$ and every
     $\boldsymbol{v} \in \Gamma_3$ has $f(\boldsymbol{v}) = 33/5$), $\mathrm{Conv}(\Upsilon)$
     contains $(0, 1/5, 4/5, 1/5, 4/5, 1/5, 0) = \frac{4}{5}(0, 0, 1, 0, 1, 1/5, 0) +
     \frac{1}{5}(0, 1, 0, 1, 0, 1/5, 0)$ with strictly smaller value $32/5 < 33/5$, so
     $\Gamma_{\delta^*}$ minimizes $f$ over $\Upsilon$ (with $f(\boldsymbol{v}) \le A(\delta^*; r)
     \le f(\boldsymbol{u})$ for all $\boldsymbol{v} \in \mathrm{Conv}(\Gamma_{\delta^*})$ and
     $\boldsymbol{u} \in \Upsilon$ by Jensen's inequality) rather than over $\mathrm{Conv}(\Upsilon)$.
  2. **Tie-break at $r = 0$ when $\lceil (n+1)/(m+1) \rceil$ is odd and $(m+1) \nmid (n+1)$**: At
     $n = 4, x = 1, w = 1$ ($m = 1 \ge 1, r = 0$), $\delta_1 = 3$ and $\delta_2 = 2$ satisfy an
     exact tie $A(3) = 4 = A(2)$. Under the printed definition of $\delta^*$, $A(\delta_1) < A(\delta_2)$ fails, so
     the printed rule selects $\delta^* = \delta_2 = 2 \ne 3 = \lceil \frac{4+1}{1+1} \rceil$, and
     $\Gamma_2(1, 1) = \emptyset$ because no pair of positive integers summing to $5$ has maximum $2$.
- **Formalization and adjusted formulation**: `Papers/arxiv_2308_08189/Defs.lean` defines both
  `printedDeltaStar` and `deltaStar` (breaking exact ties $A(\delta_1) = A(\delta_2)$ in favor of
  $\max(\delta_1, \delta_2)$, agreeing with `printedDeltaStar` whenever $A(\delta_1) \ne A(\delta_2)$,
  while for all $r > 0$ both selectors lie in $[\lceil (n+1)/(m+1)\rceil, n+1-m]$ and are optimal).
  `Papers/arxiv_2308_08189/CombinatorialMain.lean` proves all three counterexamples, proves at
  $m = 0$ that $\Gamma_{n+1}$ is the exact optimal solution set in $\Upsilon$ while
  $\mathrm{Conv}(\Gamma_{n+1})$ is the exact optimal solution set in both $\mathrm{Conv}(\Upsilon)$
  and $\Lambda$, and proves at $m \ge 1$ that $\Gamma_{\delta^*} \subseteq \arg\min_{\boldsymbol{v}
  \in \Upsilon} f$, that every $\boldsymbol{v} \in \mathrm{Conv}(\Gamma_{\delta^*})$ lies in
  $\mathrm{Conv}(\Upsilon)$ with $f(\boldsymbol{v}) \le A(\delta^*; r) \le f(\boldsymbol{u})$ for
  all $\boldsymbol{u} \in \Upsilon$, that both $\delta^*$ and `printedDeltaStar` are monotone
  nondecreasing in $r \in [0, x)$, and that
  $\delta^* = 1 + \lfloor \frac{n}{m+1} \rfloor = \lceil \frac{n+1}{m+1} \rceil$ for all $r = 0$.

---

### 3. Bisection Interval Endpoints $\delta_-, \delta_+$ in Section 2.1 (`main.tex`, lines 588–606)

- **Compiled statement**: For $m \ge 1$ and $r > 0$, Section 2.1 (`main.tex`, lines 588–594) defines
  $$\delta_\mp \equiv \frac{\frac{r}{2} + x\frac{2n - 1 - m}{2m} \mp 1}{x\left(1 + \frac{1}{m}\right) - \frac{r}{2}}$$
  and asserts $\delta_- \le \delta_1, \delta_2 \le \delta_+$ (also printing `{2, 6, 8, ...}` with `4`
  omitted on line 597).
- **Discrepancy and counterexamples**: Replacing the floor sum by its linear upper bound shifts
  $\phi(\delta)$ by up to $2x$ (scaling linearly with $x$ rather than $\pm 2$), and because
  $\delta_1, \delta_2$ step by $2$ within each parity class, minimality gives
  $\phi(\delta_i - 2) \le 0$ rather than $\phi_{\mathrm{lin}}(\delta_i) \le 2$:
  1. Even at $x = 1$, taking $n = 5, x = 1, w = 5/2$ ($m = 2, r = 1/2$) gives $\delta_- = 4/5$ and
     $\delta_+ = 12/5 = 2.4$, whereas $\phi(1) = -1 \le 0$ and $\phi(3) = 4 > 0$, so
     $\delta_1 = 3 > 2.4 = \delta_+$.
  2. At $n = 5, x = 100, w = 250$ ($m = 2, r = 50$), $\delta_- = 199/125 = 1.592$ and
     $\delta_+ = 201/125 = 1.608$, so both $\delta_1 = 3 > \delta_+$ and $\delta_2 = 2 > \delta_+$
     lie outside $[\delta_-, \delta_+]$.
- **Formalization and adjusted formulation**: `Papers/arxiv_2308_08189/CombinatorialPrelim.lean` proves both
  counterexamples and establishes the scale-homogeneous bounds
  $\delta_-^{\mathrm{rep}} < \delta_1, \delta_2 \le \delta_+^{\mathrm{rep}}$ (`repairedDeltaMinus`,
  `repairedDeltaPlus`), whose width $\delta_+^{\mathrm{rep}} - \delta_-^{\mathrm{rep}} < 4$ is
  uniformly bounded in all parameters (including $x$) and restricts each parity search to at most
  two integer candidates.

---

### 4. Subscript Order in Conjecture 1 and Row Index in Remark 5 (`main.tex`, lines 970–984)

- **Compiled statement**: Conjecture 1 (`main.tex`, lines 968–978) sets
  $\tau_1 \equiv \tau_u(n, m)$ and $\tau_2 \equiv \tau_u(n, m+1)$, and writes
  $\boldsymbol{v}_r \in \Gamma_{\tau_1}(r, (m+1)r)$ and $\boldsymbol{v}_y \in \Gamma_{\tau_2}(y, my)$
  (reversing the pairing $\boldsymbol{v}_y \in \Gamma_{\tau_{u,1}}(y, my)$,
  $\boldsymbol{v}_r \in \Gamma_{\tau_{u,2}}(r, (m+1)r)$ of Theorem 3, lines 878–879). Remark 5
  (`main.tex`, lines 980–984) then states that Conjecture 1 reduces to Theorem 2 when $r = 0$, and
  that when $m \ge \lfloor n/2 \rfloor$ one has $f_j(\boldsymbol{v}^*) = 0$ for any $j \ge 0$.
- **Discrepancy and counterexamples**:
  1. Under the printed subscript pairing, whenever $\tau_u(n, m) \ne \tau_u(n, m+1)$ (for instance,
     Example 3: $n = 8, x = 1, w = 3$, where $r = 0, m = 3, y = 1, \tau_1 = 3, \tau_2 = 2$), every
     positive $(m+1)$-tuple summing to $n+1$ has maximum at least $\tau_1 > \tau_2$, so
     $\Gamma_{\tau_2}(y, my) = \Gamma_2(1, 3) = \emptyset$ rather than the nonempty optimal set
     $\Gamma_3(1, 3)$ of Theorem 2.
  2. When $m \ge \lfloor n/2 \rfloor$ and $w \in (0, nx)$ (for instance, $n = 4, x = 1, w = 11/5$,
     where $m = 2 \ge \lfloor 4/2 \rfloor$), row $j = 1$ satisfies
     $f_1(\boldsymbol{v}^*) = nx - w = 9/5 > 0$; vanishing $f_j(\boldsymbol{v}^*) = 0$ holds for
     all $j \ge 2$ ($\tau_u(n, m) = 2$), not $j = 1$.
- **Formalization and adjusted formulation**: `Papers/arxiv_2308_08189/Defs.lean` defines both
  `printedConjectureAt` and `conjectureAt` (with the unswapped pairing matching Theorem 3), and
  `Papers/arxiv_2308_08189/ConjectureSection.lean` introduces the boundary-nonvacuous pure-gap
  extension `zeroRemGammaSet` / `extendedConjectureAt` (remaining nonempty at $r = 0$ and
  $m = n - 1$ while coinciding with `conjectureAt` on the interior regime) and proves both
  counterexamples alongside the amended statements of Remarks 5, 6, and 7.

## Source & Attribution

- **Title**: *Minimizing the externalities variance in a LCFS-PR $M/G/1$ queue under various constraints*
- **Author(s)**: Royi Jacobovic, Nikki Levering
- **Copyright**: Copyright © 2023 Royi Jacobovic, Nikki Levering (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.08189 (`arXiv:2308.08189v1`); arXiv math.PR, math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint `arXiv:2308.08189v1`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

All proved theorems, propositions, lemmas, examples, and remarks in this directory depend only on
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero additional
axioms or megatheorems:

- **Sections 1–3 (proved under standard Lean axioms)**: queueing mean and variance formulas,
  boundary supremum at $(w, 0, \dots, 0)$ and $(0, \dots, 0, w)$, reduction of the variance infimum
  problem to the piecewise-linear convex program $\min_{\boldsymbol{v} \in \Lambda} f(\boldsymbol{v})$
  and its $[0, x]^n$ and linear-programming epigraph formulations, equivalence with the card
  collection (deterministic and stochastic), triangular-lattice station covering, and public-goods
  excess-demand problems, the complete combinatorial minimization theorem (Theorem 1, implementation
  bisection bounds, and the $n = 9$ demonstration), and the continuous minimization theorems for
  $r = 0$ (Theorem 2) and for $0 < r < x$ under $\tau_{u,1} = \tau_{u,2}$ or
  $\tau_{l,1} = \tau_{l,2}$ (Theorem 3, together with Examples 1–3).
- **Section 4 (open conjecture formalized as `Prop`)**: Conjecture 1, which
  remains an open problem in the source paper, is formalized as `Prop` predicates (`ConjectureOne`,
  `conjectureAt`, `printedConjectureAt`, boundary-nonvacuous `extendedConjectureAt` /
  `ExtendedConjectureOne`, and `OpenRegimeConjecture`), while Remarks 5–7 (including unconditional
  proofs for $r = 0$, $m = 0$, and $m \ge \lfloor n/2 \rfloor$, exact equivalence with the open
  regime $0 < r < x, 1 \le m < \lfloor n/2 \rfloor, \tau_u(n, m) \ne \tau_u(n, m+1)$, convex-hull
  optimality assuming `conjectureAt` / `extendedConjectureAt`, and combinatorial optimality of the
  rescaled summands) are proved under standard Lean axioms.
- **Shared combinatorial optimization background**: discrete convex separable minimization and
  Turán equipartition formulas (`PaperLib.Optimization.Combinatorial.Equipartition`) and
  Sundaram/Topkis antitone-difference monotone minimizer selection
  (`PaperLib.Optimization.Combinatorial.MonotoneSelection`).
- **Statement discrepancies**: four compiled-source statement discrepancies (Remark 1 parity,
  Theorem 1 discrete-domain convex hull and $r = 0$ tie-break, Section 2.1 bisection interval
  endpoints, and Section 4 subscript order and $j = 1$ row value) are documented with compiling
  counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2308_08189/Defs.lean`: shared definitions and `@[simp]` API for the objective
  $f(\boldsymbol{v})$, continuous and combinatorial domains $\Lambda$ and $\Upsilon$, problem
  interpretations, discrete middle points, structured family $\Gamma_\delta(x, w)$, auxiliary
  functions $h, A, \phi, \delta_1, \delta_2, \delta^*$, row decomposition $L_j, f_j$, and
  Conjecture 1 predicates.
- `Papers/arxiv_2308_08189/Formulation.lean`: Section 1 convexity, compactness, boundary variance
  supremum, clamping and exact-sum reductions, variance infimum bridge, LP epigraph equivalence,
  finiteness and structure of $\Upsilon$, and card-collection, triangular-lattice covering, and
  public-goods equivalences.
- `Papers/arxiv_2308_08189/CombinatorialPrelim.lean`: Section 2 middle-point characterization and
  parity repair, Remark 2 and $\Gamma_\delta$ nonemptiness criteria, gap objective identity, forward
  differences of $h$ and $A$, strict monotonicity of $\phi$, Section 2.1 bisection bounds, and the
  Section 2.2 demonstration ($n = 9, x = 1.1, w = 2.4$).
- `Papers/arxiv_2308_08189/CombinatorialMain.lean`: Theorem 1 combinatorial minimization ($m = 0$
  and $m \ge 1$), $r$-monotonicity via strict antitone differences, $r = 0$ specialization, and
  tie-break/discrete-domain counterexamples.
- `Papers/arxiv_2308_08189/ContinuousMin.lean`: Section 3 rowwise lower bounds and gap evaluations,
  Theorem 2 ($r = 0$ continuous optimum), Example 1 ($n = 7, x = 1, w = 2.2$), Theorem 3
  ($0 < r < x$ continuous optimum under matching ceiling or floor gaps), $m = n - 1$ boundary
  extension, and Examples 2–3.
- `Papers/arxiv_2308_08189/ConjectureSection.lean`: Section 4 Conjecture 1 subscript analysis,
  totalization-free boundary extension, exact open-regime equivalence, and complete proofs of
  Remarks 5, 6, and 7.
- `Papers/arxiv_2308_08189/`: top-level umbrella module exporting all paper modules.
