# Amazing Behavior of $\sqrt{2}$ Collatz-Like Sequences and Cubic-Quintic Duffing Dynamics

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Zeraoulia Rafik, *"Amazing behavior and transition to chaos of some
sequences using Collatz like problems and Quibic duffing"* (`arXiv:2302.01904v1`).

## Formalization Notes

All line and equation references below refer to the compiled LaTeX source
`templateArxiv.tex` of `arXiv:2302.01904v1` (strictly before
`\end{document}`).

---

### 1. Unshifted Geometric-Mean Drift Product in Definition 1.1 (`(1)`–`(2)`)

- **Source location**: Section 1, Definition 1.1, equations `(1)`–`(2)`, lines 117–135 (`arXiv:2302.01904v1`).
- **Note**: For every $\alpha > 0$, equation `(2)` defines
  $f_\alpha(n) = \lfloor n\alpha \rfloor$ for even $n$ and $f_\alpha(n) = \lfloor n/\alpha \rfloor$ for odd $n$, and line 135 asserts that $f_\alpha$ is borderline Collatz-like under the unshifted product `(1)` starting at $r = 1$:
  $\lim_{n \to \infty} \bigl(\prod_{r=1}^n f_\alpha(r) / r\bigr)^{1/n} = 1$.
  - Whenever $\alpha > 1$ (including $\alpha = \sqrt{2}$), the $r = 1$ (odd) factor is
    $f_\alpha(1) = \lfloor 1/\alpha \rfloor = 0$, so the product vanishes identically for all $n \ge 1$ and converges to $0 \neq 1$.
  - Whenever $0 < \alpha < 1/2$, the $r = 2$ (even) factor is
    $f_\alpha(2) = \lfloor 2\alpha \rfloor = 0$, so the product vanishes identically for all $n \ge 2$ and converges to $0 \neq 1$.
  (In addition, line 140 describes the $\sqrt{2}$ map $f$ with $f(n) = \lfloor n/\sqrt{2} \rfloor$ for even $n$ and $f(n) = \lfloor n\sqrt{2} \rfloor$ for odd $n$ as substituting $\alpha = \sqrt{2}$ in `(2)`, which in fact corresponds to $\alpha = 1/\sqrt{2} \in [1/2, 1]$.)
- **Lean counterexamples** (`Papers/arxiv_2302_01904/CollatzLike.lean`):
  - `not_isBorderlineCollatzLikeMap_borderlineFamilyMap_of_one_lt` and `not_isCollatzLikeMap_borderlineFamilyMap_of_one_lt` (with concrete $\alpha = \sqrt{2}$ witness `not_isBorderlineCollatzLikeMap_borderlineFamilyMap_sqrt_two`).
  - `not_isBorderlineCollatzLikeMap_borderlineFamilyMap_of_lt_one_half` and `not_isCollatzLikeMap_borderlineFamilyMap_of_lt_one_half`.
- **Amended statements** (`Papers/arxiv_2302_01904/CollatzLike.lean`):
  - `isBorderlineCollatzLikeMap_borderlineFamilyMap_iff` and `isCollatzLikeMap_borderlineFamilyMap_iff`: unshifted `(1)` holds if and only if $1/2 \le \alpha \le 1$.
  - `isBorderlineCollatzLikeMap_sqrtTwoCollatzMap`: the $\sqrt{2}$ map equals `borderlineFamilyMap (1 / √2)` and satisfies `(1)` unconditionally.
  - `exists_tendsto_shiftedCollatzDriftTerm_borderlineFamilyMap`: for every $\alpha > 0$, starting the geometric mean at a cutoff $r_0 \ge \max(1, \lceil \alpha \rceil + \lceil 1/\alpha \rceil)$ yields limit $1$.

---

### 2. Omission of $n = 5$ from the 5-Cycle Basin List (Section 2)

- **Source location**: Section 2, line 227 (`arXiv:2302.01904v1`).
- **Note**: Line 227 lists the integers $n < 10000$ reaching a cycle other than the 33-cycle as
  `7, 8, 9, 10, 12, 13, 14, 18, 19, 20, 26, 27, 28, 38, 40, 54` (reaching `(5, 7, 9, 12, 8)`), `1, 2, 3, 4, 6` (reaching `(1)`), and `f(0) = 0`. This omits $n = 5$ itself, which lies in `(5, 7, 9, 12, 8)`, has $5 < 10000$, and never enters the 33-cycle.
- **Lean counterexample** (`Papers/arxiv_2302_01904/CollatzLike.lean`):
  - `five_counterexample_paperBasin5List` proves $5 < 10000$, $5 \neq 0$, $5 \notin \text{basin1Set}$, $5 \notin \text{paperBasin5List}$, $5 \in \text{cycle5List}$, $5$ is periodic of period $5$, and $\forall r \in \mathbb{N}, f^{\circ r}(5) \notin \text{cycle33List}$.
- **Amended statement** (`Papers/arxiv_2302_01904/CollatzLike.lean`):
  - `setOf_reaches_cycle5_eq` proves on all of $\mathbb{N}$ that $\{n \in \mathbb{N} \mid \exists r, f^{\circ r}(n) \in (5, 7, 9, 12, 8)\} = \{5\} \cup \{7, 8, 9, 10, 12, 13, 14, 18, 19, 20, 26, 27, 28, 38, 40, 54\}$.

---

### 3. Unguarded $\Delta > 0$ Equilibrium Claim in Section 5 (`(r3)`–`(r3a)`)

- **Source location**: Section 5, equations `(r2)`–`(r3a)`, lines 448–461 (`arXiv:2302.01904v1`).
- **Note**: Under $\Delta := b^2 + 4ac > 0$ alone, the paper asserts that the equilibrium points are $(\pm \sqrt{(-b + \sqrt{b^2 + 4ac})/(2c)}, 0)$ and are centers. Even when all cubic-quintic Duffing coefficients $a, b, c$ are nonzero, omitting the double-well saddle sign hypotheses $0 < a$ and $0 < c$ admits three distinct obstructions:
  1. When $a < 0 < c$, e.g. $(a, b, c) = (-1, 3, 1)$, we have $\Delta = 5 > 0$ and $c = 1 > 0$, yet $(-b + \sqrt{\Delta})/(2c) = (-3 + \sqrt{5})/2 < 0$, so the radicand is negative and $(0, 0)$ is the unique real equilibrium.
  2. When $a < 0 < c$ yields real roots $(\pm x_e^+, 0)$, e.g. $(a, b, c) = (-1, -3, 1)$ ($\Delta = 5 > 0$), there is a second pair of nonzero real equilibria $(\pm\sqrt{(3 - \sqrt{5})/2}, 0)$ omitted from $\{0, x_e^+, x_e^-\}$.
  3. When $a > 0$ and $c < 0$, e.g. $(a, b, c) = (1, -3, -1)$, we have $a = 1 > 0$ and $\Delta = 5 > 0$, yet $(-b + \sqrt{\Delta})/(2c) = -(3 + \sqrt{5})/2 < 0$, so the radicand is negative and $(0, 0)$ is again the unique real equilibrium.
- **Lean counterexamples** (`Papers/arxiv_2302_01904/CubicQuinticDuffing.lean`):
  - `duffingEquil_counterexample_neg_radicand` (`(-1, 3, 1)`),
  - `duffingEquil_counterexample_extra_roots` (`(-1, -3, 1)`),
  - `duffingEquil_counterexample_neg_c` (`(1, -3, -1)`).
- **Amended statement** (`Papers/arxiv_2302_01904/CubicQuinticDuffing.lean`):
  - Under the double-well saddle hypotheses $0 < a$ and $0 < c$, `isCubicQuinticEquilibrium_iff_roots` proves the exact equilibrium set is $\{(0, 0), (x_e^+, 0), (x_e^-, 0)\}$ with $x_e^+ > 0$, `duffingStiffness_zero` confirms $(0, 0)$ is a hyperbolic saddle (stiffness $-a < 0$), and `duffingStiffness_duffingEquilPos_eq` / `duffingStiffness_duffingEquilNeg_eq` prove $V''(x_e^\pm) = 2(x_e^\pm)^2\sqrt{\Delta} > 0$, verifying that $(x_e^\pm, 0)$ are genuine linear centers.

## Source & Attribution

- **Title**: *Amazing behavior and transition to chaos of some sequences using Collatz like problems and Quibic duffing*
- **Author(s)**: Zeraoulia Rafik
- **Copyright**: Copyright © 2022 Zeraoulia Rafik (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.01904 (`arXiv:2302.01904v1`); arXiv math.GM (2022)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every formalizable definition, deterministic theorem, exact algebraic/computational claim,
Markov-model limit, and analytical ODE/Melnikov result from the compiled paper (`arXiv:2302.01904v1`)
is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with
zero `sorry`s and zero custom axioms:

- **Open conjectures & numerical experiments**: Classical Collatz (`Nat.CollatzConjecture`, reused
  from `PaperLib.NumberTheory.Collatz.Basic`) and the paper's open dynamical questions about
  `sqrtTwoCollatzMap` (`Orbit73AperiodicQuestion`, `OrbitDivergenceDensityOneQuestion`,
  `OrbitAperiodicCofiniteQuestion`) are formalized as explicit `Prop` predicates, with conditional
  implications proved between them. Large finite numerical tables beyond the checked cases
  ($m = 10, 100$ for `orbitEvenProb 73`; $18$-term prefix of $73$; $n < 100$ cycle classification;
  seeds `1000` vs `1001`; all six $r_\ell$ counts up to $10^6$; all $23$ Appendix `sq2(3)..sq2(25)`
  values in $\mathbb{Q}(\sqrt{2})$) are not extended to $10^6$-step simulations (`orbitEvenProb 73 (10^6)`
  or $r = 20000$ phase plots), and the Section 4 heuristic Markov limit $\lim_{r \to \infty} p_r =
  (8 + 3\sqrt{2})/23$ is proved unconditionally for the paper's Markov model (`tendsto_parityModelOddProb`).
- **Amended statement discrepancies**: Three small statement discrepancies (Definition 1.1
  endpoint drift product for $\alpha \notin [1/2, 1]$, omission of $n = 5$ in Section 2's cycle-basin
  list, and missing $0 < a$, $0 < c$ hypotheses in Section 5 equilibrium equations `(r3)`–`(r3a)`) are
  documented with Lean counterexamples and sharp amended theorems in `## Formalization Notes`.

## Section-to-Module Mapping

| Source section (`arXiv:2302.01904v1`) | Lean module | Main results formalized |
|:--- |:--- |:--- |
| Umbrella re-export | `Papers.arxiv_2302_01904` | Imports all six modules in `Papers/arxiv_2302_01904/` |
| Section 1 (`107–149`) & Section 2 (`151–239`) | `Papers/arxiv_2302_01904/CollatzLike.lean` | `collatzDriftTerm`, `IsCollatzLikeMap`, `IsBorderlineCollatzLikeMap`, `IsAcceptableCollatzMap`, `borderlineFamilyMap` sharp iff $\alpha \in [1/2, 1]$ and tail-shifted limit, `sqrtTwoCollatzMap`/`sqrtTwoCollatzStep`, `orbit73Prefix`, `orbitEvenProb` at $m = 10, 100$, open questions, cycles of minimal periods $1, 1, 5, 33$, global exact basins $\{0\}$, `basin1Set`, `basin5Set`, $n < 100$ classification |
| Section 3 items 1–2 (`242–246`), Section 4 (`253–380`), & `ARCFt.png` | `Papers/arxiv_2302_01904/Predecessors.lean` | `predecessorsOf` interval criteria, Rayleigh–Beatty partition for $(\sqrt{2}, 2 + \sqrt{2})$, predecessor count trichotomy ($\le 2$), exact counts $r_1, \dots, r_6$ and universal decimal truncation $r_{\ell-1} = \lfloor r_\ell / 10 \rfloor$ ($\forall \ell \ge 1$), `{3, 4}` aperiodic differences and $\sqrt{2}$ Pell convergents, complete $17$-node backward tree of $73$ (`setOf_reaches_73_eq_predTree73Set`, `not_isPeriodicPt_73`) |
| Section 4 (`381–407`), Section 5 (`CHAOS`, `524–561`, `ziJBj.png`, `pluxu.png`), & Appendix (`581–642`) | `Papers/arxiv_2302_01904/ParityModel.lean` | Lebesgue-measure derivation of 2-step transitions, `parityMarkovWordWeight` equivalence to `parityModelOddProb`, exact $\mathbb{Q}(\sqrt{2})$ table for $2 \le r \le 24$, unconditional convergence to $(8 + 3\sqrt{2})/23$ and $\delta > 1$, `IsCollatzPiecewiseDuffingIVP` existence and immediate/quadratic sensitivity |
| Section 5 (`c_1`, `r1`–`r3a`, `410–461`) | `Papers/arxiv_2302_01904/CubicQuinticDuffing.lean` | `IsDevaneyChaotic` (with conjugacy invariance and shift witness), `IsDrivenDampedPendulumSol`, `IsCubicQuinticDuffingSol`, `IsCubicQuinticPlanarSol`, counterexamples at $\Delta > 0$, repaired equilibrium classification and positive center stiffness $2(x_e^\pm)^2 \sqrt{\Delta} > 0$ for $0 < a, 0 < c$ |
| Section 3 item 3 (`248–252`), Section 5 (`r4`–`D6`, `462–523`), & `Alvaro5.PNG` | `Papers/arxiv_2302_01904/CubicQuinticHomoclinic.lean` | `duffingPotential`, `duffingEnergy` conservation, explicit `sech`-profile homoclinic orbits `duffingHomoclinicPos`/`duffingHomoclinicNeg`, full `{E = 0}` decomposition `setOf_duffingEnergy_eq_zero_eq`, exponential asymptotics to $(0, 0)$, invariant separation into inner single-center lobes and outer three-equilibrium curves |
| Section 5 (`M5`, `500–503`) & Appendix (`c5`–`c6`, `643–651`) | `Papers/arxiv_2302_01904/CubicQuinticMelnikov.lean` | `duffingMelnikov`, exponential-decay integrability, periodicity, odd-parity reduction, positive damping dissipation, and Melnikov zero-crossing / chaos-suppression criteria |

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
```
