# Homologically Trivial Part of the Turaev–Viro Invariant Order 7 (`arXiv:2310.05802v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Philipp G. Korablev's paper *Homologically trivial part of the
Turaev -- Viro invariant order 7* (`arXiv:2310.05802v1`).

## Formalization Notes

Formalization notes recording the four compiled-source discrepancies identified while formalizing
Philipp G. Korablev, *Homologically trivial part of the Turaev -- Viro invariant order 7*
(`arXiv:2310.05802v1`, `main.tex`). All counterexamples below are
proved under standard Lean axioms in [`Errata.lean`](Papers/arxiv_2310_05802/Errata.lean).

---

### 1. Repeated index in the Biedenharn–Elliott equation (`Section 1, line 56`)

- **Compiled source**: The right-hand side of the defining Biedenharn–Elliott equation for a
  Turaev–Viro type invariant writes
  $$\left|\begin{array}{lll} i & j & k \\ l & m & n \end{array}\right| \cdot \left|\begin{array}{lll} i & j & k \\ l' & m' & n' \end{array}\right| = \sum_{z \in C_r} w_z \cdot \left|\begin{array}{lll} i & m & n \\ z & n' & m' \end{array}\right| \cdot \left|\begin{array}{lll} j & l & n \\ z & n' & m' \end{array}\right| \cdot \left|\begin{array}{lll} k & l & m \\ z & m' & l' \end{array}\right|,$$
  repeating $m'$ as the sixth entry of the middle symbol $\left|\begin{array}{lll} j & l & n \\ z & n' & m' \end{array}\right|$ instead of $l'$ (cf. Matveev, *Algorithmic Topology and Classification of 3-Manifolds*, Section 8.1.1).
- **Lean counterexamples**: Defining the literally printed sum as
  `Papers.arxiv_2310_05802.biedenharnElliottRHSTypo` in [`Errata.lean`](Papers/arxiv_2310_05802/Errata.lean):
  - `Papers.arxiv_2310_05802.erratum1_epsilon_counterexample`: on the order-3 $\varepsilon$-invariant
    `(epsilonWeight ε, epsilonSixJ ε sε)` over any field `K` (which satisfies the true
    Biedenharn–Elliott equations), the printed RHS disagrees with the LHS at
    `(0, 0, 1, 1, 1, 1, 0, 1, 1)` (`LHS = 0`, printed `RHS = 1 / ε ^ 2 ≠ 0`).
  - `Papers.arxiv_2310_05802.erratum1_gamma_counterexample`: on the order-4 $\gamma$-invariant
    `(gammaWeight (gammaRoot1 : ℂ), gammaSixJC gammaRoot1)`, the printed RHS disagrees with the
    LHS at `(1, 1, 1, 0, 1, 1, 0, 1, 1)` (`LHS = 1 / gammaRoot1 ^ 2 ≠ 0`, printed `RHS = 0`).
- **Formalized statement**: Using `TuraevViro.biedenharnElliottRHS` (with `T j l n z n' l'`), both
  `epsilonSixJ` (`Papers.arxiv_2310_05802.isTuraevViroSystem_epsilonSixJ`) and `gammaSixJ`
  (`Papers.arxiv_2310_05802.isTuraevViroSystem_gammaSixJ`) satisfy
  `TuraevViro.IsTuraevViroSystem` over any field.

---

### 2. Repeated numerator factor in the recalled $\Delta(i, j, k)$ formula (`Section 2, line 112`)

- **Compiled source**: The recalled Racah–Wigner triangle coefficient reads
  $$\Delta(i, j, k) = \sqrt{\frac{[\widehat{i} + \widehat{j} - \widehat{k}]_r! \cdot [\widehat{j} + \widehat{k} - \widehat{i}]_r! \cdot [\widehat{k} + \widehat{j} - \widehat{i}]_r!}{[\widehat{i} + \widehat{j} + \widehat{k} + 1]_r!}},$$
  repeating $[\widehat{j} + \widehat{k} - \widehat{i}]_r!$ in the third numerator factor in place
  of $[\widehat{k} + \widehat{i} - \widehat{j}]_r!$. (In addition, line 111 has a typographical
  extra `]` bracket in the third factor of $C(z, \dots)$.)
- **Lean counterexamples**: Defining the literal formula as
  `Papers.arxiv_2310_05802.erroneousDelta` in [`Errata.lean`](Papers/arxiv_2310_05802/Errata.lean) at order $r = 7$ and
  $q = \exp(\pi i / 7)$ (`turaevViroRoot 7`):
  - `Papers.arxiv_2310_05802.erratum2_delta_not_symm`: `erroneousDelta (turaevViroRoot 7) 0 2 2 ≠ erroneousDelta (turaevViroRoot 7) 2 0 2`, violating invariance under exchanging $i$ and $j$.
  - `Papers.arxiv_2310_05802.erratum2_delta_ne_racahDelta`: `erroneousDelta (turaevViroRoot 7) 0 2 2 ≠ racahDelta (turaevViroRoot 7) 0 2 2`.
- **Formalized statement**: `TuraevViro.racahDelta` and `TuraevViro.racahDeltaAlg` use
  `(k + i - j) / 2` in the third factor, restoring full $\mathfrak{S}_3$-symmetry and matching the
  Section 2 table (`Papers.arxiv_2310_05802.racahSixJ_seven_turaevViroRoot_eq_tv70TableSixJ`).

---

### 3. Square-root branch sensitivity away from the positive chamber (`Section 2, lines 124–149`; `Section 4, lines 204, 307, 322, 328, 332, 344`)

- **Compiled source**: In Section 2, the $6j$-symbols are written with
  single complex square roots $\sqrt{[3]}$, $\sqrt{[5]}$, $\sqrt{[3] \cdot [5]}$,
  $\sqrt{([2] \cdot [6]) / ([3] \cdot [5])}$, and $\sqrt{[2] \cdot [3] \cdot [5] \cdot [6]}$
  without restricting $q$ to the positive chamber ($[k]_q > 0$ for $0 < k < 7$). In Section 4
  (`line 204` and the proof of , `lines 307, 322, 328, 332, 344`),
  $q$ is allowed to vary over all 12 primitive 14th-root-squared choices (including those where
  $[3]_q = \gamma_3 < 0$ or $[5]_q = \gamma_2 / (\gamma_2 - 1) < 0$), and the proof uses
  principal-branch square-root factorizations such as
  $1 / \sqrt{[5]} = \sqrt{\gamma - 1} / \sqrt{\gamma}$.
- **Note**: When $[3]_q < 0$ or $[5]_q < 0$, the product-of-radicals rule
  $\sqrt{ab} = \sqrt{a}\sqrt{b}$ fails under principal-branch complex square roots (indeed, no fixed
  sign choice across products reconciles single-radical expressions when factors are negative).
- **Lean counterexamples** (`Errata.lean`):
  - `Papers.arxiv_2310_05802.erratum3_tv70TableSixJ_not_biedenharnElliott_three` and
    `Papers.arxiv_2310_05802.erratum3_tv70TableSixJ_not_biedenharnElliott_five`: for the literal
    single-radical complex table `tv70TableSixJ q` (`realComplexSqrt`), `IsBiedenharnElliott`
    fails at `(0, 0, 1, 1, 1, 1, 2, 2, 2)` for `q = fourteenthRoot 3` ($\exp(3\pi i / 7)$,
    where $[3]_q = \gamma_3 < 0$) and for `q = fourteenthRoot 5` ($\exp(5\pi i / 7)$, where
    $[5]_q < 0$).
  - `Papers.arxiv_2310_05802.erratum3_tv70TableSixJ_ne_racahSixJ_three` and
    `Papers.arxiv_2310_05802.erratum3_tv70TableSixJ_ne_racahSixJ_five`: `tv70TableSixJ q`
    disagrees in sign with the single-radical Racah–Wigner symbol `racahSixJ 7 q` at
    `fourteenthRoot 3` and `fourteenthRoot 5`.
  - `Papers.arxiv_2310_05802.erratum3_sqrt_branch_gammaRoot2`: at the middle root
    $\gamma_2 \in (0, 1)$ (where $\gamma_2 / (\gamma_2 - 1) < 0$ and $\gamma_2 - 1 < 0$),
    principal-branch complex square roots give opposite imaginary parts for
    $1/\sqrt{\gamma_2/(\gamma_2-1)}$ and $\sqrt{\gamma_2 - 1}/\sqrt{\gamma_2}$.
- **Amended formulations**:
  - In the positive chamber ($\lVert q \rVert = 1$, `[k]_q > 0` for `0 < k < 7`, notably
    `q = turaevViroRoot 7 = exp(π i / 7)`),
    `Papers.arxiv_2310_05802.racahSixJ_seven_eq_tv70TableSixJ_of_pos` and
    `Papers.arxiv_2310_05802.racahSixJ_seven_turaevViroRoot_eq_tv70TableSixJ` hold
    unconditionally.
  - Over any field `K` and any `q` with `IsPrimitiveRoot (q ^ 2) 7`, working with factorwise
    square roots `s k ^ 2 = [k]_q` satisfying `[4]_q * (s 2 * s 6) = [3]_q * s 5`
    (`Papers.arxiv_2310_05802.evenRacahSixJAlg_seven_eq_tv70TableSixJAlg`,
    `Papers.arxiv_2310_05802.tv70TableSixJAlg_eq_gammaSixJ`,
    `Papers.arxiv_2310_05802.isTuraevViroSystem_tv70TableSixJAlg`) gives exact agreement across
    all 12 roots of unity. Moreover, the theorem statement of 
    (`gammaSixJC`) itself holds as an `IsTuraevViroSystem` for all three real roots
    $\gamma_1, \gamma_2, \gamma_3$ (`Papers.arxiv_2310_05802.isTuraevViroSystem_gammaSixJC_gammaRoot1`,
    `_gammaRoot2`, `_gammaRoot3`).

---

### 4. Arithmetic typos in the proof of  (`Section 4, lines 324, 326, 330, 350`)

- **Compiled source**: While the statement table of  (`lines 293–301`)
  gives the correct values $\frac{1}{\gamma}$ and $-\frac{\gamma - 1}{\gamma^2}$, the proof body
  prints:
  - `lines 324, 326, 330`: $\frac{1}{[3]} = \frac{1}{\sqrt{\gamma}}$ in place of $\frac{1}{\gamma}$;
  - `line 350`: $-\frac{1}{[3]\cdot[5]} = -\frac{\gamma - 1}{\gamma}$ in place of
    $-\frac{\gamma - 1}{\gamma^2}$ (since $[3]\cdot[5] = \gamma \cdot \frac{\gamma}{\gamma - 1} = \frac{\gamma^2}{\gamma - 1}$).
- **Lean counterexamples** (`Errata.lean`): Over any field `K` and any root $\gamma \in K$ of
  $\mathcal{T}(x) = x^3 - 2x^2 - x + 1$:
  - `Papers.arxiv_2310_05802.erratum4_inv_gamma_ne_inv_sqrt`: for any `sγ` with `sγ ^ 2 = γ`, `1 / γ ≠ 1 / sγ`.
  - `Papers.arxiv_2310_05802.erratum4_neg_inv_three_five_ne`: `-1 / (γ * (γ / (γ - 1))) ≠ -(γ - 1) / γ`.
- **Amended statements**: `Papers.arxiv_2310_05802.gammaSixJ_011_011`,
  `Papers.arxiv_2310_05802.gammaSixJ_011_111`, `Papers.arxiv_2310_05802.gammaSixJ_011_211`
  evaluate to `1 / γ`, and `Papers.arxiv_2310_05802.gammaSixJ_122_122` evaluates to
  `-(γ - 1) / γ ^ 2`, as verified in `Papers.arxiv_2310_05802.tv70TableSixJAlg_eq_gammaSixJ` and
  `Papers.arxiv_2310_05802.isTuraevViroSystem_gammaSixJ`.

## Source & Attribution

- **Title**: Homologically trivial part of the Turaev -- Viro invariant order 7
- **Author / Creator**: Philipp G. Korablev (listed in source TeX as Korablev Ph. G.)
- **Source Preprint**: [`arXiv:2310.05802v1`](https://arxiv.org/abs/2310.05802) (`https://arxiv.org/abs/2310.05802`)
- **Journal Publication**: *Siberian Electronic Mathematical Reports* **19**:2 (2022), 698–707,
  DOI [`10.33048/semi.2022.19.058`](https://doi.org/10.33048/semi.2022.19.058)
- **Copyright Notice**: Copyright © 2022–2023 Philipp G. Korablev, retained under CC BY 4.0.
- **Source License**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)),
  provided without warranties per Section 5 (Disclaimer of Warranties) of CC BY 4.0.
- **Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2310_05802/` and
  `Papers/arxiv_2310_05802/`, together with this `README.md`, are an
  AI-generated formalization adapted from the source preprint.
- **Non-Endorsement**: Nothing herein implies endorsement by the original author, publisher, or
  licensor.

## Scope

- **Version formalized**: `arXiv:2310.05802v1` (compiled LaTeX source
  `main.tex` up to `\end{document}`).
- **Mathematical scope**: All formal definitions, identities, polynomial computations, and
  theorems in Sections 1–5 of the paper are formalized faithfully:
  - Sokolov's odd-order homologically trivial even-colour restriction (`TV_{2n+1,0} = TH_{n+1}`),
    tetrahedral `Equiv.Perm (Fin 4)` symmetry, Biedenharn–Elliott pentagon equations
    (`TuraevViro.IsTuraevViroSystem`), admissible colourings, and algebraic/complex
    Racah–Wigner quantum $6j$-symbols (`PaperLib.LowDimTopology.TuraevViro.SixJSystem` and
    `PaperLib.LowDimTopology.TuraevViro.RacahWigner`).
  - Section 1's order-3 $\varepsilon$-invariant ($TH_3 = TV_{5,0}$) and its verification over any
    field, at the golden ratio, and in `racahSixJ 5 (turaevViroRoot 5)`.
  - Section 2's order-7 homologically trivial weights and 17 nonzero $6j$-symbol orbits
    (`Theorem:Symbols`), both in factorwise-root form over arbitrary fields and in the complex
    positive chamber (`q = exp(π i / 7)`).
  - Section 3's cubic polynomial $\mathcal{T}(x) = x^3 - 2x^2 - x + 1$, its three real roots
    $\gamma_1 > 2$, $\gamma_2 \in (0, 1)$, $\gamma_3 \in (-1, 0)$, and the cyclic order-3 Möbius
    transformation $\tau(x) = 1 - 1/x$.
  - Section 4's proofs that $\mathcal{T}([3]_q) = 0$ (`Theorem:Three`), the 14th-root
    classification (`Figure:Roots`), the six order-7 quantum-integer identities
    (`Theorem:Identities`), and the full $\gamma$-invariant $6j$-system theorem
    (`Theorem:GammaInvariant`), including its coincidence with $TV_{7,0}$ over arbitrary fields
    and at `q = exp(π i / 7)`.
  - Section 5's Chebyshev polynomials for $TH_m$ ($m \ge 1$), root classification, and explicit
    verification of Table 1 (`Table:Polynomials`) for $TH_3$ through $TH_{11}$.
  - Compiled-source statement and proof discrepancies documented with Lean counterexamples and
    amended formulations in `## Formalization Notes` and [`Errata.lean`](Papers/arxiv_2310_05802/Errata.lean).
- **Out-of-scope background**: As stated in Section 1 of the paper itself (*"For the purposes of
  this article, the topological meaning of the elements of this set is not important"*),
  3-manifold triangulations/spines and topological invariance of the state-sum partition function
  under Pachner–Matveev moves appear only as introductory context and are not formalized.

## Module & Section Map

| Source section / item | Lean module | Key declarations |
|:--- |:--- |:--- |
| Background: `TV_r`, `TH_{(r+1)/2}`, Biedenharn–Elliott | [`PaperLib/LowDimTopology/TuraevViro/SixJSystem.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/LowDimTopology/QuantumInvariant/TuraevViro/SixJSystem.lean) | `TuraevViro.IsTetrahedrallySymmetric`, `TuraevViro.IsBiedenharnElliott`, `TuraevViro.IsTuraevViroSystem`, `TuraevViro.IsTuraevViroSystem.evenRestriction`, `TuraevViro.isTuraevViroSystem_homologicallyTrivial_iff` |
| Background: Admissible tetrahedra, Racah–Wigner $6j$-symbols | [`PaperLib/LowDimTopology/TuraevViro/RacahWigner.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/LowDimTopology/QuantumInvariant/TuraevViro/RacahWigner.lean) | `TuraevViro.IsAdmissibleTetrahedron`, `TuraevViro.turaevViroRoot`, `TuraevViro.racahSixJAlg`, `TuraevViro.evenRacahSixJAlg`, `TuraevViro.racahSixJ` |
| Section 1 (`lines 58–68, 79`): Order-3 $\varepsilon$-invariant ($TH_3 = TV_{5,0}$) | [`EpsilonInvariant.lean`](Papers/arxiv_2310_05802/EpsilonInvariant.lean) | `Papers.arxiv_2310_05802.epsilonWeight`, `epsilonSixJ`, `epsilonSixJC`, `isTuraevViroSystem_epsilonSixJ`, `isTuraevViroSystem_epsilonSixJC_golden`, `evenRacahSixJAlg_five_eq_epsilonSixJ`, `racahSixJ_five_turaevViroRoot_eq_epsilonSixJ` |
| Section 2 (`lines 124–149`, ): Order-7 homologically trivial $6j$-table | [`OrderSevenSymbols.lean`](Papers/arxiv_2310_05802/OrderSevenSymbols.lean) | `Papers.arxiv_2310_05802.tv70Weight`, `tv70TableSixJAlg`, `tv70TableSixJ`, `IsSevenEvenOrbitRep`, `isAdmissibleTetrahedron_two_mul_fin3_iff`, `evenRacahSixJAlg_seven_eq_tv70TableSixJAlg`, `racahSixJ_seven_eq_tv70TableSixJ_of_pos`, `racahSixJ_seven_turaevViroRoot_eq_tv70TableSixJ` |
| Section 3 (`lines 152–187`, ): $\mathcal{T}(x)$, roots $\gamma_1,\gamma_2,\gamma_3$, Möbius map $\tau$ | [`CubicPolynomial.lean`](Papers/arxiv_2310_05802/CubicPolynomial.lean) | `Papers.arxiv_2310_05802.korablevPoly`, `aeval_one_sub_inv_korablevPoly`, `korablevTau`, `korablevTau_korablevTau_korablevTau`, `gammaRoot1`, `gammaRoot2`, `gammaRoot3`, `aeval_korablevPoly_eq_zero_iff_real`, `korablevTau_gammaRoot1`, `korablevTau_gammaRoot2`, `korablevTau_gammaRoot3` |
| Section 4 (`lines 190–282`, , , ): $\mathcal{T}([3]) = 0$, 14th roots, identities | [`CubicPolynomial.lean`](Papers/arxiv_2310_05802/CubicPolynomial.lean) | `Papers.arxiv_2310_05802.aeval_quantumInteger_three_korablevPoly`, `fourteenthRoot`, `quantumInteger_fourteenthRoot_three_eq_gammaRoot1`, `quantumInteger_fourteenthRoot_three_eq_gammaRoot2`, `quantumInteger_fourteenthRoot_three_eq_gammaRoot3`, `quantumInteger_seven_identities`, `quantumInteger_five_eq_div_seven` |
| Section 4 (`lines 285–351`, ): Order-4 $\gamma$-invariant ($TH_4 = TV_{7,0}$) | [`GammaInvariant.lean`](Papers/arxiv_2310_05802/GammaInvariant.lean) | `Papers.arxiv_2310_05802.gammaWeight`, `gammaSixJ`, `gammaSixJC`, `isBiedenharnElliott_gammaSixJ`, `isTuraevViroSystem_gammaSixJ`, `isTuraevViroSystem_homologicallyTrivial_gammaSixJ`, `isTuraevViroSystem_gammaSixJC_gammaRoot1`, `tv70TableSixJAlg_eq_gammaSixJ`, `racahSixJ_seven_turaevViroRoot_eq_gammaSixJC` |
| Section 5 (`lines 354–379`, ): $TH_3$–$TH_{11}$ polynomials | [`CubicPolynomial.lean`](Papers/arxiv_2310_05802/CubicPolynomial.lean) | `Papers.arxiv_2310_05802.homologicallyTrivialPoly`, `aeval_quantumInteger_three_homologicallyTrivialPoly`, `map_complex_homologicallyTrivialPoly_eq_prod`, `setOf_quantumInteger_three_eq_range_cos`, `homologicallyTrivialPoly_three` – `homologicallyTrivialPoly_eleven` |
| Compiled-source discrepancies & counterexamples | [`Errata.lean`](Papers/arxiv_2310_05802/Errata.lean) | `Papers.arxiv_2310_05802.erratum1_epsilon_counterexample`, `erratum1_gamma_counterexample`, `erratum2_delta_not_symm`, `erratum2_delta_ne_racahDelta`, `erratum3_tv70TableSixJ_not_biedenharnElliott_three`, `erratum3_tv70TableSixJ_not_biedenharnElliott_five`, `erratum3_tv70TableSixJ_ne_racahSixJ_three`, `erratum3_tv70TableSixJ_ne_racahSixJ_five`, `erratum3_sqrt_branch_gammaRoot2`, `erratum4_inv_gamma_ne_inv_sqrt`, `erratum4_neg_inv_three_five_ne` |
| Umbrella export | [`Papers/arxiv_2310_05802/`](Papers/arxiv_2310_05802/) | Re-exports all five paper modules |

## Verification Commands

```bash
lake build --no-ansi -q PaperLib.LowDimTopology.TuraevViro.SixJSystem \
  PaperLib.LowDimTopology.TuraevViro.RacahWigner 'Papers.arxiv_2310_05802'
lake exe runLinter --no-build PaperLib.LowDimTopology.TuraevViro.SixJSystem \
  PaperLib.LowDimTopology.TuraevViro.RacahWigner 'Papers.arxiv_2310_05802'
lake exe module-system PaperLib.LowDimTopology.TuraevViro.SixJSystem \
  PaperLib.LowDimTopology.TuraevViro.RacahWigner 'Papers.arxiv_2310_05802'
lake exe axioms --module 'Papers.arxiv_2310_05802'
```
