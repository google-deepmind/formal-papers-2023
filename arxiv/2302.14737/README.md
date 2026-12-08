# On the Erdős–Ginzburg–Ziv Problem in Large Dimension

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Lisa Sauermann and Dmitrii Zakharov, *"On the Erdős–Ginzburg–Ziv Problem in large dimension"*, `arXiv:2302.14737v1` (submitted February 28, 2023).

## Formalization Notes

- **Theorem 4.2 (`thm_borenstein_croot`)**: The statement of Theorem 4.2 in `main.tex` contains a minor typographical slip writing $|A'| \ge |A'|^{1-\varepsilon}$ instead of $|A'| \ge |A|^{1-\varepsilon}$ (the paper's own application in Section 4.2, Case 1 invokes the theorem with $|A'| \ge |A|^{1-\varepsilon}$). The Lean formalization `thm_borenstein_croot` uses the intended bound `(#A : ℝ) ^ (1 - ε) ≤ (#A' : ℝ)`, which also implies the printed inequality since $A' \subseteq A$ and $0 < 1 - \varepsilon$.
- **Theorem 1.1 (`thm_egz_integer_m`, `thm_lattice_egz_integer_m`)**: The modular sequence bound `thm_egz_integer_m` is proved for all $m \ge 2$ and all $n \in \mathbb{N}$ (including $n = 0$), while the integer-lattice centroid transfer `thm_lattice_egz_integer_m` carries the explicit hypothesis `1 ≤ n`, matching the paper's "positive integers $m$ and $n$" convention in Section 1 (and required for the equivalence `latticeEgzConstant_eq_egzConstant`).

## Source & Attribution

- **Title**: *On the Erdős–Ginzburg–Ziv Problem in large dimension*
- **Author(s)**: Lisa Sauermann, Dmitrii Zakharov
- **Copyright**: Copyright © 2023 Lisa Sauermann, Dmitrii Zakharov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.14737 (`arXiv:2302.14737v1`, submitted 2023-02-28); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory formalizes every theorem, proposition, lemma, claim, definition, and open question in `arXiv:2302.14737v1` inside `namespace Papers.arxiv_2302_14737` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- Equivalence between the geometric integer-lattice centroid constant (`latticeEgzConstant` on `Fin n → ℤ`) and the modular sequence constant $\mathfrak{s}(\mathbb{Z}_m^n)$ (`egzConstant` on `Fin n → ZMod m`), Harborth's pigeonhole bound $\mathfrak{s}(\mathbb{Z}_m^n) \le m \cdot m^n$, exact values $\mathfrak{s}(\mathbb{Z}_m^1) = 2m - 1$ and $\mathfrak{s}(\mathbb{Z}_{2^k}^n) = (2^k - 1) 2^n + 1$, and the Fox–Sauermann multiplicative prime-factor inequality $\mathfrak{s}(\mathbb{Z}_m^n) < m \sum_{p \mid m} \mathfrak{s}(\mathbb{Z}_p^n) / (p - 1)$ (`EgzConstant.lean`).
- Tao's diagonal order-$k$ tensor slice-rank bound and the Lovász–Sauermann $k$-coloured sum-free theorem in `Fin n → ZMod p` (`PaperLib.Combinatorics.PolynomialMethod.MulticolorSumFree`), Claim 3.3, Proposition 3.2 on bounded-multiplicity zero-sum $p$-tuples, and Lemma 3.4 on equitable rainbow partitions (`Preparations.lean`).
- The deterministic Caro–Wei independent-set bound, the inductive small-sumset theorem Theorem 2.1 (`thm_technical`, from base case $c = 3/2$ in `lem_technical_three_halves` via Borenstein–Croot higher-uniformity Balog–Szemerédi–Gowers in `PaperLib.Combinatorics.Additive.BorensteinCroot`, finite Bernoulli subset sampling and alteration `exists_good_subset_of_bad_card_bound`, and greedy rainbow replacement `containsZeroSumSubset_of_good_subset`), and the deductions of Theorem 1.2 (`thm_main`) and Theorem 1.1 (`thm_egz_integer_m`, `thm_lattice_egz_integer_m`), together with concrete intended-domain witnesses (`TechnicalTheorem.lean`, `MainResults.lean`).

## Module Structure & Source Correspondence

| Module | Paper Sections | Key Lean Declarations (`namespace Papers.arxiv_2302_14737`) |
|:--- |:--- |:--- |
| `EgzConstant.lean` | Section 1 & Section 2.1 | `egzConstant`, `latticeEgzConstant`, `latticeEgzConstant_eq_egzConstant`, `egzConstant_one_right`, `egzConstant_two_pow`, `egzConstant_le_of_zeroSum_subset_bound`, `egzConstant_lt_mul_sum_primeFactors`, `erdosGinzburgZivUniformBaseQuestion` |
| `Preparations.lean` | Section 1 (Notation) & Section 3 | `ContainsZeroSumSubset`, `HasSetCoverLe`, `setCoverNumber`, `thm_multicolor_sum_free` (Theorem 3.1), `exists_nonconstant_zeroSum_of_four_pow_le`, `claim_set_A_prime` (Claim 3.3), `prop_repetitions_solutions` (Proposition 3.2), `lem_rainbow_sets` (Lemma 3.4) |
| `TechnicalTheorem.lean` | Section 2.1 & Section 4 | `zeroSumTargetSubsets`, `IsBadSum`, `IsBadSubset`, `containsZeroSumSubset_of_good_subset`, `lem_technical_three_halves` (Lemma 4.1), `thm_borenstein_croot` (Theorem 4.2), `exists_good_subset_of_bad_card_bound`, `thm_technical` (Theorem 2.1) |
| `MainResults.lean` | Section 1 & Section 2.1 | `thm_main` (Theorem 1.2), `thm_main_finset`, `thm_egz_integer_m` (Theorem 1.1), `thm_lattice_egz_integer_m` (Theorem 1.1), intended-domain non-vacuity witnesses (`unitSquareZMod3`, `twoByFourZMod5`, `exists_intended_domain_witness_thm_technical`) |
| `Papers/arxiv_2302_14737/` | Umbrella | Re-exports all four paper modules |
