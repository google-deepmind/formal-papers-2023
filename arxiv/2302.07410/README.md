# Overlap Times in the $GI^B/GI/\infty$ Queue (`arXiv:2302.07410v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Overlap Times in the $GI^B/GI/\infty$ Queue* by Sergio D. Palomo and Jamol Pender (`arXiv:2302.07410v1`). Every definition, intermediate lemma, theorem, and corollary in the compiled paper is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), together with canonical product-space inhabitation theorems, non-degenerate queue witnesses, and formal counterexamples documenting three statement discrepancies in Section 4 (see `## Formalization Notes` below).

## Source & Attribution

- **Title**: *Overlap Times in the $GI^B/GI/\infty$ Queue*
- **Author(s)**: Sergio D Palomo, Jamol Pender
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2302.07410 (`arXiv:2302.07410v1`); arXiv math.PR (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Formalizes all 15 compiled items (1 lemma, 6 theorems, and 8 corollaries) across Sections 2–4 of `main.tex` (`arXiv:2302.07410v1`), together with general product-space inhabitation theorems (`exists_isGIBInfQueue`, `exists_isGIInfQueue`, `exists_isSharedBatchGIInfQueue`), concrete non-degenerate witnesses (`exists_isGIBInfQueue_mmInf`, `exists_isGIBInfQueue_randomBatch`, `exists_isSharedBatchGIInfQueue_randomBatch`, `exists_isGIInfQueue_mmInf`), and formal counterexamples (`counterexample_*`) for the printed Section 4 discrepancies.

## Formalization Notes

1. **Sign discrepancy in multi-batch $k$-tuple tail theorems (`main.tex:448, 456–457` and `main.tex:506, 514–515`, `arXiv:2302.07410v1`)**:
   In Theorem `\ref{batch_first_tuple}` (equation (21)) and Theorem `\ref{batch_last_tuple}` (equation (24)), the printed right-hand sides evaluate $\overline{G}$ and $G$ at $t - (A_{n_k} - A_{n_i})$ with a minus sign. Because $A_{n_k} - A_{n_i} \ge 0$ for $n_1 < \dots < n_k$, the event $\min(\vec{S}_{n_i}^{B_{n_i}}) + A_{n_i} - A_{n_k} > t$ is equivalent to $\min(\vec{S}_{n_i}^{B_{n_i}}) > t + (A_{n_k} - A_{n_i})$ with a plus sign (matching the intermediate proof steps at `main.tex:455, 513` and the exponential corollaries at `main.tex:466, 525`). For $k = 2$ batches ($n_1 = 0, n_2 = 1$) with deterministic batch size $B \equiv 1$, unit-rate exponential inter-arrival and service times ($\lambda = \mu = 1$), and $t = 0$, the true tail probability is $1/2$ whereas the literal minus-sign formulas evaluate to $1$. Formalized counterexamples: `Papers.arxiv_2302_07410.counterexample_batch_first_tuple_minus_sign` and `Papers.arxiv_2302_07410.counterexample_batch_last_tuple_minus_sign`. The repaired plus-sign theorems are proved in `BatchTuple.lean` and `SharedBatchTuple.lean`.

2. **Independent vs. shared random batch sizes in Section 4 (`main.tex:448, 466, 486, 506, 525`, `arXiv:2302.07410v1`)**:
   In the $GI^B/GI/\infty$ model (`IsGIBInfQueue`), distinct batches carry i.i.d. batch sizes $B_{n_1}, \dots, B_{n_k} \sim \mu_B$, so conditioning on arrivals places the expectation over each $B_{n_i}$ inside the $k$-fold product (as in `main.tex:456, 514`) and yields $(\sum_{i=1}^k B_{n_i})^{-1}$ in the $GI^B/M/\infty$ mean formula rather than $(k \mathcal{B})^{-1}$. Compressing these into a single symbol $\mathcal{B}$ outside the product corresponds instead to a shared batch size $B_{n_1} = \dots = B_{n_k} = \mathcal{B}$ (`IsSharedBatchGIInfQueue`), which disagrees with the i.i.d.-batch model for non-deterministic batch sizes such as the symmetric two-point distribution on $\{1, 2\}$. Formalized counterexamples for the i.i.d. model: `Papers.arxiv_2302_07410.counterexample_batch_first_tuple_single_batch`, `Papers.arxiv_2302_07410.counterexample_batch_first_tuple_exp_single_batch`, `Papers.arxiv_2302_07410.counterexample_batch_first_tuple_integral_exp_single_batch`, and `Papers.arxiv_2302_07410.counterexample_batch_last_tuple_single_batch`. Both the i.i.d.-batch and deterministic-batch (`Measure.dirac b₀`) theorems are proved in `BatchTuple.lean`, and the shared-random-batch theorems under `IsSharedBatchGIInfQueue` are proved in `SharedBatchTuple.lean`.

3. **Exponential tail formula for last-of-each-batch $k$-tuples in $GI^B/M/\infty$ (`main.tex:522–539`, equation (25), `arXiv:2302.07410v1`)**:
   Equation (25) (`main.tex:525`) prints $1 - \mathbb{E}[\prod_{i=1}^k (1 - e^{-\mu \mathcal{B}(t + A_{n_k} - A_{n_i})})]$, whereas for $\mathrm{Exp}(\mu)$ service times the true tail probability is $\mathbb{E}[\prod_{i=1}^k (1 - \mathbb{E}[(1 - e^{-\mu(t + A_{n_k} - A_{n_i})})^{B_{n_i}} \mid A])]$ (or with a single outer expectation over $\mathcal{B}$ under `IsSharedBatchGIInfQueue`). At $t = 0$ with $k = 2$ and $B \equiv 1$, the $i = k$ factor of the printed product vanishes identically so the printed expression equals $1$ instead of $1/2$. Formalized counterexample: `Papers.arxiv_2302_07410.counterexample_batch_last_tuple_exp_formula`. Repaired formulas are proved in `batchLastTupleOverlap_prob_gt_exp`, `batchLastTupleOverlap_prob_gt_exp_dirac`, and `sharedBatchLastTupleOverlap_prob_gt_exp`.

4. **Additional scope and regularity remarks**:
   - In Theorem `\ref{thm1}` (`main.tex:162`), the $k > 0$ branch holds for all customer indices $j, \ell$ (since distinct batches already have independent service times), and is proved without restricting to $j \neq \ell$.
   - In Corollary `\ref{ssdist_max_det}` (`main.tex:284`), the exact tail probability in terms of `Set.Iio (Δ - t)` is proved unconditionally in `probReal_batchLastOverlap_gt_dirac`, and the CDF form `cdf (μA.convolutionPower k) (max (Δ - t) 0)` is proved under `[NullSingletonClass μA]` in `probReal_batchLastOverlap_gt_dirac_of_nullSingleton`.

## Module Map

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2302_07410/` | Top-level module re-exporting all formalization components. |
| `Papers/arxiv_2302_07410/Defs.lean` | Core stochastic queueing primitives (`arrivalTime`, `departureTime`, `pairOverlap`, `batchMin`, `batchMax`, `batchLastOverlap`, `batchFirstOverlap`, `tupleOverlap`, `batchFirstTupleOverlap`, `batchLastTupleOverlap`), queue specifications (`IsGIBInfQueue`, `IsGIInfQueue`, `IsSharedBatchGIInfQueue`), and `ProbabilityTheory.survivalFun` from `PaperLib.Statistics.Survival.Defs`. |
| `Papers/arxiv_2302_07410/IndividualOverlap.lean` | Convolution-power law of inter-arrival sums, independence disintegration, and steady-state pairwise customer overlap tail distribution (Section 2, Theorem 1). |
| `Papers/arxiv_2302_07410/BatchOrderStats.lean` | Tail distributions of minimum and maximum order statistics across a random batch of size $B \ge 1$ (Section 3 Lemma) and exponential / Erlang Laplace transforms. |
| `Papers/arxiv_2302_07410/BatchPairOverlap.lean` | Last-of-each-batch and first-of-each-batch pairwise overlap tail distributions in $GI^B/GI/\infty$, $M^B/M/\infty$, and $GI^B/D/\infty$ (Section 3, Theorems 2–3 and Corollaries). |
| `Papers/arxiv_2302_07410/TupleHelpers.lean` | Shared measurability, product-integral disintegration, finite-tuple extrema, and exponential layer-cake helpers. |
| `Papers/arxiv_2302_07410/IndividualTuple.lean` | Multi-customer $k$-tuple overlap tail distributions in $GI/GI/\infty$, $GI/M/\infty$, and $M/M/\infty$ (Section 4.1, Theorem 4 and Corollaries). |
| `Papers/arxiv_2302_07410/BatchTuple.lean` | Multi-batch $k$-tuple first-of-batch and last-of-batch overlap tail and mean formulas for i.i.d. and deterministic (`Measure.dirac b₀`) batch sizes (Section 4.2–4.3, Theorems 5–6 and Corollaries). |
| `Papers/arxiv_2302_07410/SharedBatchTuple.lean` | Multi-batch $k$-tuple overlap tail and mean formulas under a shared random batch size $\mathcal{B}$ (`IsSharedBatchGIInfQueue`). |
| `Papers/arxiv_2302_07410/Witnesses.lean` | General product-space queue inhabitation theorems and concrete non-degenerate queue witnesses. |
| `Papers/arxiv_2302_07410/Counterexamples.lean` | Formal counterexamples to the literal printed Section 4 discrepancies (`main.tex:448, 466, 486, 506, 525`). |

## Source-to-Lean Correspondence

| Source Item (`main.tex`) | Lean Declaration(s) (`namespace Papers.arxiv_2302_07410`) |
| :--- | :--- |
| Eqs. (1)–(6) (`main.tex:143-151`) | `departureTime`, `pairOverlap`, `pairOverlap_eq_min_posPart`, `pairOverlap_gt_iff` |
| Section 2, Theorem (, `main.tex:154-169`, eq. 7) | `probReal_pairOverlap_self_gt`, `probReal_pairOverlap_sameBatch_gt`, `probReal_pairOverlap_diffBatch_gt`, `probReal_pairOverlap_diffBatch_gt_of_density`, `probReal_pairOverlap_gt_piecewise`, `tendsto_probReal_pairOverlap_gt` |
| Section 3, Lemma (`main.tex:179-206`, eqs. 7–8) | `probReal_batchMin_gt`, `probReal_batchMin_gt_eq_integral`, `probReal_batchMax_gt`, `probReal_batchMax_gt_eq_integral`, `probReal_batchMin_gt_dirac_one`, `probReal_batchMax_gt_dirac_one`, `probReal_batchMin_gt_of_bounded`, `probReal_batchMax_gt_of_bounded` |
| Section 3.1, Theorem (, `main.tex:219-238`, eq. 11) | `probReal_batchLastOverlap_gt`, `probReal_batchLastOverlap_gt_of_withDensity` |
| Section 3.1, Corollary (, `main.tex:260-277`, eq. 12) | `probReal_batchLastOverlap_gt_expMeasure` |
| Section 3.1, Corollary (, `main.tex:281-296`, eq. 13) | `probReal_batchLastOverlap_gt_dirac`, `probReal_batchLastOverlap_gt_dirac_of_nullSingleton` |
| Section 3.2, Theorem (, `main.tex:309-329`, eq. 16) | `probReal_batchFirstOverlap_gt`, `probReal_batchFirstOverlap_gt_of_withDensity` |
| Section 3.2, Corollary (, `main.tex:351-371`, eq. 17) | `probReal_batchFirstOverlap_gt_expMeasure` |
| Section 4.1, Theorem (, `main.tex:391-406`, eq. 18) | `tupleOverlap_prob_gt` |
| Section 4.1, Corollary ($GI/M/\infty$, `main.tex:408-423`, eq. 19) | `tupleOverlap_prob_gt_exp` |
| Section 4.1, Corollary ($M/M/\infty$, `main.tex:425-438`, eq. 20) | `tupleOverlap_prob_gt_mmInf` |
| Section 4.2, Theorem (, `main.tex:445-461`, eq. 21) | `batchFirstTupleOverlap_prob_gt`, `batchFirstTupleOverlap_prob_gt_dirac`, `sharedBatchFirstTupleOverlap_prob_gt`, `counterexample_batch_first_tuple_minus_sign`, `counterexample_batch_first_tuple_single_batch` |
| Section 4.2, Corollary ($GI^B/M/\infty$ tail, `main.tex:463-481`, eq. 22) | `batchFirstTupleOverlap_prob_gt_exp`, `batchFirstTupleOverlap_prob_gt_exp_dirac`, `sharedBatchFirstTupleOverlap_prob_gt_exp`, `counterexample_batch_first_tuple_exp_single_batch` |
| Section 4.2, Corollary ($GI^B/M/\infty$ mean, `main.tex:483-497`, eq. 23) | `batchFirstTupleOverlap_integral_exp`, `batchFirstTupleOverlap_integral_exp_dirac`, `sharedBatchFirstTupleOverlap_integral_exp`, `counterexample_batch_first_tuple_integral_exp_single_batch` |
| Section 4.3, Theorem (, `main.tex:501-519`, eq. 24) | `batchLastTupleOverlap_prob_gt`, `batchLastTupleOverlap_prob_gt_dirac`, `sharedBatchLastTupleOverlap_prob_gt`, `counterexample_batch_last_tuple_minus_sign`, `counterexample_batch_last_tuple_single_batch` |
| Section 4.3, Corollary ($GI^B/M/\infty$ tail, `main.tex:522-539`, eq. 25) | `batchLastTupleOverlap_prob_gt_exp`, `batchLastTupleOverlap_prob_gt_exp_dirac`, `sharedBatchLastTupleOverlap_prob_gt_exp`, `counterexample_batch_last_tuple_exp_formula` |
