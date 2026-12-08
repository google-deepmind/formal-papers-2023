# Euler and the Duplication Formula for the Gamma-Function

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Alexander Aycock's note *Euler and the Duplication Formula for the Gamma-Function* (`arXiv:2307.12043v1`), deriving Legendre's duplication formula for Euler's $\Gamma$-function from Euler's generalized Gamma function $\Gamma_E(x)$ and auxiliary functions $\Delta(x)$ and $\Theta(x)$.

## Source & Attribution

- **Title**: *Euler and the Duplication Formula for the Gamma-Function*
- **Author(s)**: Alexander Aycock
- **Copyright**: Copyright © 2023 Alexander Aycock (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.12043 (`arXiv:2307.12043v1`); arXiv math.HO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, asymptotic expansions, constant relations, and the derivation of Legendre's duplication formula in Sections 1--3 of `arXiv:2307.12043v1` (together with the $n = 1, 2$ specializations of Gauss's multiplication formula noted in Section 4) are formalized and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Map

- [`Papers/arxiv_2307_12043/`](Papers/arxiv_2307_12043/): Root umbrella module re-exporting all formalization submodules.
- [`Papers/arxiv_2307_12043/Defs.lean`](Papers/arxiv_2307_12043/Defs.lean): Integral representation of $\Gamma$ (`eq: Gamma Function`), discrete product and real analytic continuations of Euler's generalized Gamma function $\Gamma_E(x)$ (`eq: Gamma General`, `eq: General Gamma via Gamma`) and auxiliary functions $\Delta(x), \Theta(x)$ (`eq: Euler's other Functions`), asymptotic constants $A, B, C, k$ (`eq: Constant A`, `eq: Value k`, `eq: Constant B`), the discrete product splitting $\Delta(n)\Theta(n) = \Gamma_E(2n)$, and the half-shift relation $\Delta(x + 1/2) = k \Theta(x)$.
- [`Papers/arxiv_2307_12043/Asymptotics.lean`](Papers/arxiv_2307_12043/Asymptotics.lean): Proofs of the Euler--Maclaurin asymptotic expansions of $\Gamma_E(x)$, $\Delta(x)$, and $\Theta(x)$ as $x \to \infty$ (`eq: Delta`), and Euler's algebraic constant relations $A = BC/\sqrt{e}$ (`eq: Relation among the Constants A`) and $B = C k \sqrt{e}$ (`eq: Relation among the Constants B`).
- [`Papers/arxiv_2307_12043/Duplication.lean`](Papers/arxiv_2307_12043/Duplication.lean): Elimination of $C$ yielding $A = \frac{B^2}{\Delta(1/2)} e^{-1}$ (`eq: Relation AB`), explicit substitution and cancellation (`eq: Value k`, `eq: Constant B`), derivation of Legendre's duplication formula $\Gamma(x) = \frac{2^{x-1}}{\sqrt{\pi}} \Gamma(x/2) \Gamma(x/2 + 1/2)$ for all $x > 0$ (`eq: Legendre Duplication Formula`), and the $n = 1, 2$ specializations of Gauss's multiplication formula from Section 4.
