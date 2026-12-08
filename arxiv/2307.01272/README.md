# An Elementary Proof of a Conjecture of Saikia on Congruences for $t$-Colored Overpartitions

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2307.01272v1` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with zero imported megatheorems, zero unproved conjecture
hypotheses, and zero omitted compiled results. All paper declarations live inside
`namespace Papers.arxiv_2307_01272`.

## Source & Attribution

- **Title**: *An Elementary Proof of a Conjecture of Saikia on Congruences for $t$--Colored Overpartitions*
- **Author**: James A. Sellers (Department of Mathematics and Statistics, University of Minnesota Duluth)
- **Copyright**: Copyright © 2023 James A. Sellers, retained under the Creative Commons Attribution 4.0 International license.
- **Source**: [https://arxiv.org/abs/2307.01272](https://arxiv.org/abs/2307.01272) (`arXiv:2307.01272v1`, submitted 3 July 2023; published in *Boletín de la Sociedad Matemática Mexicana* **30** (2024), Article 2)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original work is licensed without warranties of any kind, as set forth in Section 5 of the `CC BY 4.0` legal code ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2307_01272/` and `Papers/arxiv_2307_01272/` together with `README.md` constitute an AI-generated formalization adapted from `arXiv:2307.01272v1`, translating its mathematical definitions, statements, and generating-function proofs into machine-checked Lean 4 code. No endorsement by or affiliation with the original author or copyright holder is implied.

## Mathematical Scope

Let $\overline{p}_{-t}(n)$ denote the number of $t$-colored overpartitions of a nonnegative integer
$n$, with ordinary generating function
\[
  \sum_{n \ge 0} \overline{p}_{-t}(n) q^n = \frac{f_2^t}{f_1^{2t}} = \left(\frac{f_2}{f_1^2}\right)^t,
  \qquad f_r:= \prod_{m = 1}^{\infty} (1 - q^{mr}).
\]
Every compiled definition, lemma, theorem, conjecture specialization, and polynomial expansion in
`arXiv:2307.01272v1` is formalized and proved unconditionally under standard Lean axioms (all
`ColoredOverpartition.*` declarations below are exported inside `namespace Papers.arxiv_2307_01272`):

1. **Combinatorial carrier & generating functions**: `ColoredOverpartition t n` models $t$-colored
   overpartitions directly via multisets of positive-size colored parts `(size, color) ∈ ℕ × Fin t`
   and overlined subsets of occurring `(size, color)` pairs, with canonical color-tuple bijection
   `ColoredOverpartition.equivTupleOverpartitions`, counting function `ColoredOverpartition.count`,
   benchmarked small values ($\overline{p}(4) = 14$), and generating-series bridges establishing both
   $f_2^t / f_1^{2t} = (f_2 / f_1^2)^t$ and the infinite dyadic Ramanujan theta factorization
   \[
     \sum_{n \ge 0} \overline{p}_{-t}(n) q^n
     = \left(\prod_{i \ge 0} \varphi\bigl(q^{2^i}\bigr)^{2^i}\right)^t.
   \]
2. **Octadic dissection & congruences modulo $2, 4, 8, 32$**: Using the $2$-dissection
   $\varphi(q) = \varphi(q^4) + 2 q \psi(q^8)$ and residue-class weight calculus on
   $\mathbb{Z}[\![X]\!]$, we prove the $8$-dissection divisibility decomposition of
   $\bigl(\varphi(q)\varphi(q^2)^2\varphi(q^4)^4\bigr)^t$ and deduce
   \[
     \overline{p}_{-t}(8n + 1) \equiv 0 \pmod{2}, \quad
     \overline{p}_{-t}(8n + 2) \equiv 0 \pmod{4}, \quad
     \overline{p}_{-t}(8n + 3) \equiv 0 \pmod{8},
   \]
   \[
     \overline{p}_{-t}(8n + 4) \equiv 0 \pmod{2}, \quad
     \overline{p}_{-t}(8n + 5) \equiv 0 \pmod{8}, \quad
     \overline{p}_{-t}(8n + 6) \equiv 0 \pmod{8}, \quad
     \overline{p}_{-t}(8n + 7) \equiv 0 \pmod{32}
   \]
   for all $n \ge 0$ and all odd integers $t \ge 1$ (`ColoredOverpartition.count_eight_mul_add_modEq_of_odd`),
   as well as for all primes $t$ including $t = 2$ (`ColoredOverpartition.saikia_prime_modEq`) and
   all integers $t \ge 1$ (`ColoredOverpartition.count_eight_mul_add_modEq_of_pos`).
3. **Global characterizations modulo $2$ and modulo $4$**: For all $t \ge 0$ and $n \ge 1$,
   $\overline{p}_{-t}(n) \equiv 0 \pmod{2}$ (`ColoredOverpartition.count_modEq_zero_two`), and for
   all odd $t \ge 1$ and $n \ge 0$, $\overline{p}_{-t}(n)$ is congruent modulo $4$ to $1$ if
   $n = 0$, $2$ if $n$ is a positive square, and $0$ otherwise
   (`ColoredOverpartition.count_modEq_four_of_odd`).

## Section-to-Module Mapping

| Paper section (`arXiv:2307.01272v1`) | Lean modules & key declarations |
|:--- |:--- |
| §1 Introduction: overpartitions, $t$-colored overpartitions, eq. `(1)` (`originalgenfn`) | `Papers.arxiv_2307_01272.Defs` (`ColoredOverpartition`, `ColoredOverpartition.count`, `ColoredOverpartition.overpartitionCount_four`, `ColoredOverpartition.generatingSeries_mul_pentagonalSeries_pow`, `ColoredOverpartition.generatingSeries_eq_expand_two_pow_mul_ringInverse`, `ColoredOverpartition.generatingSeries_eq_div_pentagonalSeries_pow`) |
| §1 Saikia's prime-parameter congruences & main theorem (`mainthm`) | `Papers.arxiv_2307_01272.Congruences` (`ColoredOverpartition.saikia_prime_modEq`, `ColoredOverpartition.count_eight_mul_add_modEq_of_odd`, `ColoredOverpartition.dvd_count_eight_mul_add_of_odd`) |
| §1 Theta prerequisites (`2-dissection`, `phi_neg_q`, `infprod`) | `PaperLib.NumberTheory.QSeries.RamanujanTheta` (`PowerSeries.ramanujanPhi_eq_expand_four_add`) and `PaperLib.NumberTheory.QSeries.DyadicTheta` (`PowerSeries.rescale_neg_one_ramanujanPhi_eq_mul_ringInverse`, `PowerSeries.tprod_dyadicRamanujanPhiFactor_eq_ringInverse`, `PowerSeries.inv_rescale_neg_one_ramanujanPhi_eq_tprod`) |
| §2 Alternative dyadic product (`altgenfn`) & octadic prefix-tail splitting | `Papers.arxiv_2307_01272.Defs` (`ColoredOverpartition.generatingSeries_eq_tprod_dyadicRamanujanPhiFactor_pow`) and `Papers.arxiv_2307_01272.Congruences` (`ColoredOverpartition.generatingSeries_eq_thetaOctadicPrefix_pow_mul_tail`, `ColoredOverpartition.generatingSeries_eq_thetaOctadicPrefix_pow_mul_expand_eight`) |
| §2 Octadic prefix $8$-dissection (`mainthm2`, Tables 1–2) & proof of `mainthm` | `Papers.arxiv_2307_01272.OctadicDissection` (`ColoredOverpartition.thetaOctadicPrefix`, `ColoredOverpartition.thetaOctadicPrefix_eq_expanded`, `ColoredOverpartition.hasOctadicWeights_thetaOctadicPrefix`, `ColoredOverpartition.hasOctadicWeights_thetaOctadicPrefix_sq`, `ColoredOverpartition.exists_octadic_decomposition_thetaOctadicPrefix_pow`) and `Papers.arxiv_2307_01272.Congruences` (`ColoredOverpartition.hasOctadicWeights_generatingSeries_of_odd`) |
| §3 Closing Thoughts: global modulo-$2$ (`characterization_mod2`) & modulo-$4$ (`characterization_mod4`) characterizations | `Papers.arxiv_2307_01272.Congruences` (`ColoredOverpartition.count_modEq_zero_two`, `ColoredOverpartition.even_count_of_pos`, `ColoredOverpartition.count_modEq_four_of_odd`, `ColoredOverpartition.not_twice_octadicModulus_dvd_count_five`) |
