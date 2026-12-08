# A Topological Tennenbaum Theorem (`arXiv:2311.13699v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Elliot Glazer, *A Topological Tennenbaum Theorem* (`arXiv:2311.13699v1`, November 2023).

## Source & Attribution

- **Title**: *A Topological Tennenbaum Theorem*
- **Author(s)**: Elliot Glazer
- **Copyright**: Copyright © 2023 Elliot Glazer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.13699 (`arXiv:2311.13699v1`, formalized from `arXiv:2311.13699v1`); arXiv math.LO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All results in this formalization are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or unproved hypotheses.

- **Theorem 1** (`Papers.arxiv_2311_13699.theoremOne`, `theoremOne_of_structure`) and its **Claim** (`theoremOne_claim`): No perfect Polish space supports a model of first-order Peano arithmetic (`FirstOrder.Arithmetic.peanoTheory`) with continuous addition and multiplication. In particular, neither Baire space `ℕ → ℕ` (`not_topological_peano_baireSpace`) nor `ℕ → ℝ` (`not_topological_peano_realSeq`) supports a topological model of $\mathrm{PA}$.
- **Theorem 2** (`Papers.arxiv_2311_13699.theoremTwo`, `theoremTwo_of_structure`), **Claim 1** (`claimOne`, `claimOne_subclaimOne`, `claimOne_subclaimTwo`), and **Claim 2** (`claimTwo`, `claimTwo_subclaimOne`, `claimTwo_subclaimTwo`): In any model of $\mathsf{Q} + \mathrm{I}\Delta_0 + \mathsf{Exp}$ (`FirstOrder.Arithmetic.qIDelta0ExpTheory`) on an uncountable Polish space in which addition and multiplication are Borel measurable, neither addition nor multiplication is continuous. Consequently, no uncountable Polish space supports a topological model of $\mathrm{PA}$ (`not_topological_peano_of_uncountable_polish`), negatively resolving all three parts of Question 3.6 of Enayat, Hamkins, and Wcisło (2022).
- **Corollary 1** (`Papers.arxiv_2311_13699.corollaryOne`, `corollaryOne_of_structure`): No uncountable Polish space supports a model of $\mathsf{Q} + \mathrm{IOpen}$ (`FirstOrder.Arithmetic.qIOpenTheory`) with continuous addition and Borel multiplication.
- **Galvin Embedding Lemma** (`Papers.arxiv_2311_13699.increasing_embedding_of_uncountable_borel`): In any Polish model of $\mathsf{PA}^-$ with Borel addition, every uncountable Borel subset admits a topological embedding from Cantor space `ℕ → Bool` that is strictly order-preserving with respect to the lexicographic order `Lex (ℕ → Bool)`.

The concluding reverse-mathematics remarks concerning formalizability inside subsystems of second-order arithmetic such as $\mathsf{ATR}_0$ (`main.tex`, lines 355–371) and the two open questions at the end of the paper (`Question 1` and `Question 2`, lines 379–390) are metamathematical discussion and open problems rather than object-level theorems formalized here.

## Module Structure

- `Papers/arxiv_2311_13699/`: Umbrella module re-exporting all paper modules.
- `Papers/arxiv_2311_13699/CantorMeasure.lean`: Subtraction-free semiring operations (`arithAbsDiff`, `arithFloorDiv`), bitwise complement symmetry on `MeasureTheory.fairCoinMeasure`, cylinder-complement injectivity bounds, and the Kolmogorov zero-one tail contradiction (`not_tailInvariant_half`).
- `Papers/arxiv_2311_13699/AdditiveCantorSeries.lean`: Rapidly convergent additive Cantor series (`addPartialSum`, `addBoundHyp`, `addSeriesLimit`), finite-union additivity, exponential measure decay (`fairCoinMeasure_add_claim`), and contradiction (`false_of_addCantorSeries`).
- `Papers/arxiv_2311_13699/MultiplicativeCantorSeries.lean`: Rapidly convergent multiplicative Cantor products (`mulPartialSum`, `mulBoundHyp`, `mulSeriesLimit`), finite-union multiplicativity, exponential measure decay (`fairCoinMeasure_mul_claim`), and contradiction (`false_of_mulCantorSeries`).
- `Papers/arxiv_2311_13699/BorelOrder.lean`: Suslin Borelness of `≤`, `<`, and Euclidean remainder (`arithModOp`), Gödel $\beta$-coding of $2^x$, the Galvin increasing-embedding lemma, the countable-interval cut `countableCut`, root-floor scale sets `scaleLevelSet`, and right-condensation on Cantor space (`exists_not_right_isolated_eval`).
- `Papers/arxiv_2311_13699/TheoremOne.lean`: Formalization of Theorem 1, its intermediate Claim, Baire-space and `ℕ → ℝ` corollaries, and sharpness witnesses on discrete `ℕ` and `ℝ≥0`.
- `Papers/arxiv_2311_13699/TheoremTwo.lean`: Formalization of Theorem 2, Corollary 1, Claims 1 and 2 and their Subclaims, the uncountable Polish $\mathrm{PA}$ corollary, and discrete `ℕ` sharpness witnesses.

### Shared Library Additions (`PaperLib/`)

- `PaperLib.ModelTheory.Arithmetic.WeakTheories`: Open induction (`iOpenSchema`, `qIOpenTheory`), bounded arithmetic over Robinson's $\mathsf{Q}$ (`qIDelta0Theory`), binary exponentiation (`binaryExpWitnessFormula`, `binaryExpSentence`, `qIDelta0ExpTheory`, `binaryExpOp`), derivation of $\mathsf{PA}^-$, Euclidean division, and integer $k$-th root floors from $\mathsf{Q} + \mathrm{IOpen}$, and separation of $\mathsf{Q}$ from $\mathsf{Q} + \mathrm{IOpen}$ via `NonnegIntPoly`.
- `PaperLib.SetTheory.Descriptive.LexGalvinPartition`: Galvin's pair-partition theorem on Cantor space `ℕ → Bool` (`Descriptive.galvin_partition_of_baireMeasurableSet`, `galvin_partition_of_analyticSet`, `galvin_partition_of_measurableSet`), lexicographically monotone Cantor selection (`exists_strictMono_toLex_comp_of_continuous_injective`), and sharpness counterexamples without symmetry or Baire measurability.
