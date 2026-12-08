# Unique Representations of Integers by Linear Forms (`arXiv:2303.09878`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sándor Z. Kiss and Csaba Sándor, *"Unique representations of integers by
linear forms"* (`arXiv:2303.09878`, *Journal of Combinatorial Theory, Series A*, 2025).

## Scope

All compiled definitions, intermediate lemmas, inductive claims, and main characterization theorems
(Theorems 1.1, 1.2, and 1.3; Lemmas 2.1 and 2.2; Claims 1 and 2) from
`main.tex` are formalized inside `namespace Papers.arxiv_2303_09878`
and proved solely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no
additional axioms or `sorry`s. See `## Formalization Notes` for the single minor
typographical discrepancy in the printed hypothesis interval endpoint of Claim 2 (`main.tex`, lines
411 and 414), together with its formal counterexample and amended statement.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2303_09878/` | Public umbrella re-exporting all submodules. |
| `Papers/arxiv_2303_09878/Defs.lean` | Representation sets and counts (`repCount`, `orderedRepCount`, `linearRepCount`), prefix products (`partialProd`), mixed-radix exponent sets (`exponentSFin`, `exponentSInf`, `exponentTFin`, `exponentTInf`, `exponentTInfLast`), coefficient sets (`coeffSetFin`, `coeffSetInf`), and base-$b$ digit-sum sets (`digitSums`, `digitSetFin`, `digitSetInf`, `digitSetInfLast`) with base-$b$ digit characterizations. |
| `Papers/arxiv_2303_09878/FinsuppBridges.lean` | Unified finitely supported unique-representation predicate (`IsUniqueFinsuppRep`) and equivalences with `linearRepCount` (finite linear forms), `HasSum` (infinite series), zero-inserted digit sets, and strictly increasing finite index-tuple representations. |
| `Papers/arxiv_2303_09878/RepresentationLemmas.lean` | Mixed-radix direct-sum bijections for $S + T$, Lemma 2.1(i)–(ii) (`linearRepCount_digitSetFin_pred`, `linearRepCount_digitSetFin`), Lemma 2.2 (`exists_two_le_linearRepCount_of_subsum_eq`), and multiplicative-collision and threshold-dichotomy lemmas for `IsUniqueFinsuppRep`. |
| `Papers/arxiv_2303_09878/ClaimOne.lean` | Single-step and iterated coefficient-set extension (`IsUniqueFinsuppRep.claim_one_step`, `IsUniqueFinsuppRep.claim_one_iter`) and finite linear-form Claim 1 (`claim_one`). |
| `Papers/arxiv_2303_09878/ClaimTwo.lean` | Single-step, iterated, and unbounded digit-set extension (`IsUniqueFinsuppRep.claim_two_step`, `IsUniqueFinsuppRep.claim_two_iter`, `IsUniqueFinsuppRep.claim_two_inf`), finite linear-form Claim 2 (`claim_two`), and counterexample `errata_claim_two_counterexample` for the printed interval endpoint in Claim 2. |
| `Papers/arxiv_2303_09878/MainTheorems.lean` | Sufficiency and necessity characterizations (`isUniqueFinsuppRep_fin_iff`, `isUniqueFinsuppRep_inf_iff`), Theorems 1.1 (`theorem_one_one`, `theorem_one_one_all`), 1.2 (`theorem_one_two`), and 1.3 (`theorem_one_three`), and concrete benchmarks (`benchmark_moser_k1`, `benchmark_two_stage_k2`, `benchmark_infinite_all_twos`). |

## Theorem Correspondence

| Paper Result (`main.tex`) | Lean Declaration (`Papers.arxiv_2303_09878`) |
|:--- |:--- |
| Theorem 1.1 (`main.tex:144–154`) | `theorem_one_one` (and `theorem_one_one_all` including $A = \mathbb{N}$) |
| Theorem 1.2 (`main.tex:158–171`) | `theorem_one_two` |
| Theorem 1.3 (`main.tex:173–187`) | `theorem_one_three` |
| Lemma 2.1(i) (`main.tex:193–199`) | `linearRepCount_digitSetFin_pred` (and `linearRepCount_digitSetFin_pred_of_one_le`) |
| Lemma 2.1(ii) (`main.tex:193–195, 200–203`) | `linearRepCount_digitSetFin` (and `linearRepCount_digitSetFin_of_one_le`) |
| Lemma 2.2 (`main.tex:243–259`) | `exists_two_le_linearRepCount_of_subsum_eq` |
| Claim 1 (`main.tex:392–407, 444–529`) | `claim_one` (and `IsUniqueFinsuppRep.claim_one_step`, `claim_one_iter`) |
| Claim 2 (`main.tex:409–424, 530–611`) | `claim_two` (repaired endpoint; see `## Formalization Notes` and `errata_claim_two_counterexample`) |

## Formalization Notes

The notes below record statement-level discrepancies found while formalizing Sándor Z. Kiss and
Csaba Sándor, *"Unique representations of integers by linear forms"* (`arXiv:2303.09878`,
`main.tex`).

### 1. Missing factor $v$ in the hypothesis interval endpoint of Claim 2 (`main.tex`, lines 411 and 414)

- **Printed statement (`main.tex`, lines 409–416)**: Claim 2 assumes $u_1, v_1, \dots, u_h, v_h, u_{h+1} \ge 2$ and $v \ge 1$ satisfying
  $$\Lambda \cap [0, \lambda^{U_{h+1} V_h} - 1] = \Lambda_\lambda(u_1, v_1, \dots, u_h, v_h, u_{h+1}), \qquad A \cap [0, \lambda^{U_{h+1} V_h} - 1] = A_\lambda(u_1, v_1, \dots, u_h, v_h, u_{h+1}, v)$$
  together with $\lambda^{v U_{h+1} V_h} \in A$ and $\lambda^{v U_{h+1} V_h} \notin \Lambda$.
- **Note**: Whenever $v \ge 2$, the digit set $A_\lambda(u_1, v_1, \dots, u_h, v_h, u_{h+1}, v)$ contains $\lambda^{U_{h+1} V_h}$, which exceeds $\lambda^{U_{h+1} V_h} - 1$. Consequently, no set $A \subseteq \mathbb{N}$ can satisfy the printed second equality for any $v \ge 2$, making the literal hypothesis unsatisfiable whenever $v \ge 2$.
- **Formal witness**: `Papers.arxiv_2303_09878.errata_claim_two_counterexample` (`Papers/arxiv_2303_09878/ClaimTwo.lean`) proves under standard Lean axioms that for every $b \ge 2$, every $h \in \mathbb{N}$, every $w \ge 2$, any sequences $u, v : \mathbb{N} \to \mathbb{N}$ with $v_r \ge 1$ for $r < h$, and every $A \subseteq \mathbb{N}$,
  $$A \cap [0, b^{U_{h+1} V_h} - 1] \ne A_b(u_1, v_1, \dots, u_h, v_h, u_{h+1}, w).$$
- **Formalization**: Replace the upper endpoint $\lambda^{U_{h+1} V_h} - 1$ by $\lambda^{v U_{h+1} V_h} - 1$ in both hypothesis intersections, matching the paper's own base-stage statement (`main.tex`, line 336), its application in the proof of Theorem 1.1 (`main.tex`, line 429), and the proof of Claim 2 (`main.tex`, lines 531–536). The amended statement is proved in `Papers.arxiv_2303_09878.claim_two` and `Papers.arxiv_2303_09878.IsUniqueFinsuppRep.claim_two_step`, and all downstream results (Theorems 1.1, 1.2, and 1.3) hold in full.

## Source & Attribution

- **Title**: *Unique representations of integers by linear forms*
- **Author(s)**: Sándor Z. Kiss, Csaba Sándor
- **Copyright**: Copyright © 2025 Sándor Z. Kiss, Csaba Sándor (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.09878 (`arXiv:2303.09878v1`); DOI: https://doi.org/10.1016/j.jcta.2025.106007; Journal of Combinatorial Theory, Series A
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
