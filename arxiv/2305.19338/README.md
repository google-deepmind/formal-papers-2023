# `arXiv:2305.19338v2` — The Union-Closed Sets Conjecture for Non-Uniform Distributions

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Masoud Zargar, *"The union-closed sets conjecture for non-uniform
distributions"* (`arXiv:2305.19338v2`, `main.tex`). All theorems,
propositions, lemmas, and corollaries of the paper (Sections 1–6) are formalized unconditionally
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside
`namespace Papers.arxiv_2305_19338`.

## Formalization Notes

The notes below record two analytic discrepancies identified in Masoud Zargar, *"The union-closed sets conjecture for non-uniform distributions"* (`arXiv:2305.19338v2`, `main.tex`), together with the explicit counterexamples and amended bounds formalized in [`Papers/arxiv_2305_19338/Errata.lean`](Papers/arxiv_2305_19338/Errata.lean). Neither discrepancy affects the truth of the paper's theorems (`functionalthm`, `mainprop`, `mainthm`, `maincor`, `mainthmA`), which are proved unconditionally under standard Lean axioms via the direct arguments in `TypeI.lean` and `TypeIII.lean`.

### 1. Section 4 (`arXiv:2305.19338v2`, lines 668–670): Integral evaluation and second-derivative upper bound

In the proof of concavity of $\phi \mapsto F_{k,m}(\delta_\phi)$ on $[0, 1/2]$, Section 4 (`main.tex`, lines 668–669) writes
$$2 \int_0^1 (2 - x)\log(2\phi - (2 - x)\phi^2)\,dx = -\frac{8(1 - \phi^2)\log(2(1 - \phi)) + 2(4 - \phi^2)\log(2 - \phi) + \phi(3\phi - 6\phi\log\phi + 4)}{4\phi^2},$$
and substitutes this expression into the claimed second-derivative upper bound (`main.tex`, lines 669–670).

- **Note**: The closed form (`sec4ClaimedIntegralRHS`) has denominator $4\phi^2$ rather than $2\phi^2$ and an inverted sign on the $2(4 - \phi^2)\log(2 - \phi)$ contribution, so it differs from the integral at $\phi = 1/4$ (`erratum_sec4_integral_false`). Consequently, the resulting claimed upper bound `sec4ClaimedSecondDerivUB` fails at $(k, m, \phi) = (5, 1, 1/4)$: `erratum_sec4_secondDeriv_ub_false` proves
  $$\text{sec4ClaimedSecondDerivUB}(5, 1/4) < \left.\frac{d^2}{d\phi^2} F_{5,1}(\delta_\phi)\right|_{\phi = 1/4}.$$
- **Exact identity and proof repair**: For all $0 < \phi < 1/2$, `repair_sec4_integral_eq` establishes
  $$2 \int_0^1 (2 - x)\log(2\phi - (2 - x)\phi^2)\,dx = \frac{2(4 - \phi^2)\log(\phi(2 - \phi)) - 8(1 - \phi^2)\log(2\phi(1 - \phi)) - \phi(3\phi + 4)}{2\phi^2}.$$
  In [`TypeI.lean`](Papers/arxiv_2305_19338/TypeI.lean), concavity of $\phi \mapsto F_{k,m}(\delta_\phi)$ on $[0, 1/2]$ for all $k \ge 5$, $1 \le m \le \sqrt{k}$ is proved directly by retaining the negative quadratic sum in $d^2/d\phi^2 F_{k,m}(\delta_\phi)$ and bounding the logarithmic sum termwise (`typeIValDeriv2_le`, `typeIDeriv2Upper_neg`).

### 2. Section 6 (`arXiv:2305.19338v2`, lines 854–865): `k`-derivative lower bound on Type III slices

In the proof of Type III positivity (`main.tex`, lines 854–865), Section 6 bounds $\frac{\partial}{\partial k}\left(k^3 \frac{\partial}{\partial k} B(k; x, \phi)\right)$ from below by
$$-\left(\frac{1-\phi}{1-x}\right)^2\left(\frac{x}{2}\left(x-(4-x)\log\left(\frac{x(4-x)}{2}\right)\right)+\frac{3x^2}{k}+\frac{x^2\log x}{2}-x(x-2)\log\left(\frac{x((2-x)k-x)}{k}\right)\right)$$
(`sec6ClaimedLowerBound`), and states on line 865: *"where the last inequality is true if $k \geq 6$. It is easy to see that this is non-negative for $k \geq 6$."*

- **Note**: For $(k, x, \phi) = (6, 4/9, 11/24)$—which satisfies all standing assumptions $k \ge 6$ and $0 < x \le \phi < 1/2$—the claimed lower bound is strictly negative (`erratum_sec6_lowerBound_false`: `sec6ClaimedLowerBound 6 (4/9) (11/24) < 0`).
- **Sharp threshold and proof repair**: `repair_sec6_lowerBound_nonneg` proves that `0 ≤ sec6ClaimedLowerBound k x φ` holds for all $k \ge 9$ and $0 < x \le \phi < 1/2$. In [`TypeIIIKernel.lean`](Papers/arxiv_2305_19338/TypeIIIKernel.lean) and [`TypeIII.lean`](Papers/arxiv_2305_19338/TypeIII.lean), `F_km_typeIII_pos` is proved unconditionally for all $k \ge 5$ and $1 \le m \le \sqrt{k}$ via quadratic concavity in $q$, Bernstein polynomial bounds on $(1 - x)^2 F_{k,m}$ at $\phi = 1/2$, explicit handling of $5 \le k \le 35$, and uniform monotonicity estimates for $k \ge 36$.

## Source & Attribution

- **Title**: *The union-closed sets conjecture for non-uniform distributions*
- **Author(s)**: Masoud Zargar
- **Copyright**: Copyright © 2023 Masoud Zargar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.19338 (`arXiv:2305.19338v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Formalizes every compiled theorem, proposition, lemma, and corollary in Sections 1–6 of
  `arXiv:2305.19338v2` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Equivalence between Frankl's union-closed sets conjecture (`Conjecture \ref{ucconj}`, expressed
  via `Finset.FranklUnionClosedConjecture` from `PaperLib.Combinatorics.SetFamily.UnionClosed`)
  and the $t = 1$ intersection-closed formulation (`ucconj_iff_infClosed`,
  `ucconj_iff_infClosed_forall_type`, `ucconj_iff_weightedFreq_one`).
- Non-uniform product bounds (`mainthm`, `mainthmA`), uniform-ratio corollaries (`maincor`,
  `maincor_fin`, `maincor_unionClosed`), Maxwell–Boltzmann inverse-temperature formulation
  (`maincor_maxwellBoltzmann`, $\beta = \log(k/m) \ge \log(5/2)$), and explicit special cases
  for $(k, m) = (4, 2)$ ($\ge 0.469$, `km42`) and $(k, m) = (5, 3)$ ($\ge 0.385$, `km53`).
- `Question` (Section 1, lines 234–235 of `main.tex`) poses an open research question regarding
  other Maxwell–Boltzmann inverse temperatures and is not a theorem to prove.

## Module Structure

| Module | Contents | Source Section(s) |
|:--- |:--- |:--- |
| [`Papers/arxiv_2305_19338/`](Papers/arxiv_2305_19338/) | Public re-export umbrella | — |
| [`Algebra.lean`](Papers/arxiv_2305_19338/Algebra.lean) | Quotient ring $R_{k,m}$, projection $\Theta$, distinctness | Sec. 1 (L236–240) |
| [`EnlargedFamily.lean`](Papers/arxiv_2305_19338/EnlargedFamily.lean) | Coordinate alphabet, $\boldsymbol{\mathcal{F}}_{\underline{k},\underline{m}}$, $f_i(\underline{k},\underline{m})$ | Sec. 1 (L198–245, 295) |
| [`Functionals.lean`](Papers/arxiv_2305_19338/Functionals.lean) | $h_{k,m}$, $g_{k,m}$, $F_{k,m}$, compact convex slice $\mathcal{M}_\phi$ | Sec. 1 & 3 |
| [`Entropies.lean`](Papers/arxiv_2305_19338/Entropies.lean) | Uniform distribution, `basicineq`, `chain1`, `chain2`, `HF` | Sec. 1 & 2 |
| [`EntropyDifference.lean`](Papers/arxiv_2305_19338/EntropyDifference.lean) | `HFmin` and `differenceprop` | Sec. 2 (L307–424) |
| [`ApproxMeasure.lean`](Papers/arxiv_2305_19338/ApproxMeasure.lean) | Weak-$*$ finite-support approximation in $\mathcal{M}_\phi$ | Sec. 3 |
| [`ConcavityKernel.lean`](Papers/arxiv_2305_19338/ConcavityKernel.lean) | Symmetric quadratic form for concavity of $F_{k,m}$ | Sec. 3 (L438–548) |
| [`Minimization.lean`](Papers/arxiv_2305_19338/Minimization.lean) | Concavity of $F_{k,m}$ on $\mathcal{M}_\phi$ for $k \ge 3$ | Sec. 3 (L438–548) |
| [`MeasureTypes.lean`](Papers/arxiv_2305_19338/MeasureTypes.lean) | Two-point reduction and three-type minimizer classification | Sec. 3 (L549–615) |
| [`TypeI.lean`](Papers/arxiv_2305_19338/TypeI.lean) | Type I positivity ($F_{k,m}(\delta_\phi) > 0$) | Sec. 4 (L617–687) |
| [`TypeII.lean`](Papers/arxiv_2305_19338/TypeII.lean) | Type II positivity ($F_{k,m}((1-\phi/x)\delta_0 + (\phi/x)\delta_x) > 0$) | Sec. 5 (L689–786) |
| [`TypeIIIKernel.lean`](Papers/arxiv_2305_19338/TypeIIIKernel.lean) | Bernstein-type estimates at $\phi = 1/2$ and leading term | Sec. 6 (L787–940) |
| [`TypeIII.lean`](Papers/arxiv_2305_19338/TypeIII.lean) | Type III positivity for $k \ge 5$, $1 \le m \le \sqrt{k}$ | Sec. 6 (L818–940) |
| [`SpecialCases.lean`](Papers/arxiv_2305_19338/SpecialCases.lean) | Entropy-reduction bridge; `(4, 2)` and `(5, 3)` bounds | Sec. 1 (L226–233) |
| [`Errata.lean`](Papers/arxiv_2305_19338/Errata.lean) | Counterexamples and repairs for Sections 4 and 6 | Sec. 4 & 6 |
| [`Main.lean`](Papers/arxiv_2305_19338/Main.lean) | Main theorems, corollaries, Maxwell–Boltzmann, `ucconj` equivalence | Sec. 1 (L179–296) |
