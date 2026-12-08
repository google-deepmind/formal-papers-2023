# On a Question of Matt Baker Regarding the Dollar Game (`arXiv:2308.12787`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Marine Cases-Thomas's paper proving the $M_{\min} \ge M_0 / (n - 1)$
lower bound comparing optimal lending-and-borrowing strategies against the borrowing binge
(greedy chip-firing) strategy, together with the tightness and optimality-separation examples.

## Source & Attribution

* **Title**: *On a question of Matt Baker regarding the dollar game*
* **Author**: Marine Cases-Thomas (listed as Marine Cases in `Main.tex`)
* **Copyright**: Copyright © 2023 Marine Cases-Thomas (retained under the license)
* **Source**: [https://arxiv.org/abs/2308.12787](https://arxiv.org/abs/2308.12787)
  (`arXiv:2308.12787v1`, arXiv `math.CO`, staged source 2023-08-24, manuscript dated April 2023;
  formalizes the compiled manuscript strictly prior to `\end{document}`)
* **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  canonical URL [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/),
  legal code [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)
* **Disclaimer of Warranties**: The source preprint and adapted material are provided "as-is"
  without warranties of any kind, as set forth in Section 5 of `CC BY 4.0`
  ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
* **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2308_12787/`,
  `Papers/arxiv_2308_12787/*.lean`, `README.md`, and the accompanying chip-firing
  library modules) are an AI-generated formalization adapted from the source preprint, translating
  its definitions, theorems, proofs, and examples into Lean 4. No endorsement by or affiliation with
  the original author or copyright holder is implied.

## Mathematical Scope & Verification

All definitions, lemmas, theorems, and examples in the compiled text of
`Main.tex` (lines 1–652, prior to `\end{document}`) are
formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero
`sorry`s and no additional axioms:

* The **Abelian Least Action Principle** (cited by the paper from Klivans, *The Mathematics of
  Chip-firing*, pp. 39–40) is proved directly in Lean by induction on legal lending sequences.
* Both the **chip-firing** formulation (`M_min ≥ M_0 / (n - 1)` for closest stable divisors) and
  the **dollar-game** formulation (for borrowing binge and closest effective divisors via the
  duality $C \mapsto K_G - C$) are formalized over $\mathbb{N}$, $\mathbb{Q}$, and $\mathbb{R}$,
  with $n \ge 2$ explicitly required wherever division by $n - 1$ appears.

## Section-to-Module Mapping

| Source section / result | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 1 diagram (`Main.tex` L39–163) | `Papers.arxiv_2308_12787.IntroExample` | `Papers.arxiv_2308_12787.introGraph`, `Papers.arxiv_2308_12787.introBingeSeq_isBorrowingBinge`, `Papers.arxiv_2308_12787.introDivisor_minEffectiveDist_eq_one` |
| Definitions & duality table (`Main.tex` L166–228) | `PaperLib.Combinatorics.ChipFiring.Basic`, `Papers.arxiv_2308_12787.MainTheorem` | `SimpleGraph.chipFire`, `SimpleGraph.IsStableDivisor`, `SimpleGraph.divisorDist`, `SimpleGraph.IsClosestStableDivisor`, `Papers.arxiv_2308_12787.riemann_roch_removable_addable_duality` |
| Lemma 1: Least action principle (`Main.tex` L245–248) | `PaperLib.Combinatorics.ChipFiring.LeastAction`, `Papers.arxiv_2308_12787.MainTheorem` | `SimpleGraph.IsLegalLendingSeq.firingVector_le_of_isStableDivisor`, `Papers.arxiv_2308_12787.least_action_principle` |
| Lemma 2: Kernel-shift bound (`Main.tex` L251–253) | `Papers.arxiv_2308_12787.MainTheorem` | `Papers.arxiv_2308_12787.firingNorm_le_card_sub_one_mul_of_connected`, `Papers.arxiv_2308_12787.lemma_two_rat`, `Papers.arxiv_2308_12787.lemma_two_real` |
| Theorem 1: Lower bound $M_{\min} \ge M_0/(n-1)$ (`Main.tex` L234–239) | `Papers.arxiv_2308_12787.MainTheorem` | `Papers.arxiv_2308_12787.main_theorem_chip_firing_real`, `Papers.arxiv_2308_12787.main_theorem_dollar_game_real`, `Papers.arxiv_2308_12787.main_theorem_chip_firing_minStableDist_real` |
| Example 1: Star graph tightness (`Main.tex` L343–411) | `Papers.arxiv_2308_12787.Example1` | `Papers.arxiv_2308_12787.example1GreedySeq_isGreedy`, `Papers.arxiv_2308_12787.example1_tight_real`, `Papers.arxiv_2308_12787.example1Dollar_tight_real` |
| Example 2: Clique-star linear improvement (`Main.tex` L413–641) | `Papers.arxiv_2308_12787.Example2` | `Papers.arxiv_2308_12787.cliqueStarGraph`, `Papers.arxiv_2308_12787.example2GreedySeq_isShortestPath`, `Papers.arxiv_2308_12787.example2Target₁_ne_target₀`, `Papers.arxiv_2308_12787.example2_factor_real` |
