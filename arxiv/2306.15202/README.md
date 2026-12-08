# On algorithmic expressivity of finite-variable fragments of intuitionistic modal logics

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mikhail Rybakov and Dmitry Shkatov,
*On algorithmic expressivity of finite-variable fragments of intuitionistic modal logics*
([arXiv:2306.15202v1](https://arxiv.org/abs/2306.15202), `arXiv:2306.15202v1`, staged in
`main.tex`).

## Source & Attribution

- **Title**: *On algorithmic expressivity of finite-variable fragments of intuitionistic modal logics*
- **Author(s)**: Mikhail Rybakov, Dmitry Shkatov
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain
  Dedication.
- **Source**: [https://arxiv.org/abs/2306.15202](https://arxiv.org/abs/2306.15202)
  (`arXiv:2306.15202v1`, dated 2023-06-27; arXiv `math.LO` (2023))
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication
  ([https://creativecommons.org/publicdomain/zero/1.0/](https://creativecommons.org/publicdomain/zero/1.0/),
  legal code:
  [https://creativecommons.org/publicdomain/zero/1.0/legalcode](https://creativecommons.org/publicdomain/zero/1.0/legalcode))
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of
  CC0 1.0; see
  [https://creativecommons.org/publicdomain/zero/1.0/legalcode](https://creativecommons.org/publicdomain/zero/1.0/legalcode)).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2306_15202/`,
  `Papers/arxiv_2306_15202/*.lean`) and companion `README.md` are an AI-generated
  mathematical formalization adapted from the source preprint `arXiv:2306.15202v1`. No endorsement
  by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, the main theorem (`thr:main`), and the polytime-equivalence corollary
(`cor:int-main`) of `arXiv:2306.15202v1` are formalized unconditionally in Lean 4 using genuine
birelational Fischer Servi and $\mathbf{MIPC}$ Kripke semantics
(`PaperLib.Logic.IntuitionisticModal.{Basic,Kripke}`) and multi-stack polynomial-time Turing
machines (`Computability.ComputableInPolyTime`, `Computability.PolyTimeManyOneReducible`) over a
prefix-free binary formula encoding:

- For $\mathbf{MIPC}$, the exact paper embedding $e_{\mathbf{MIPC}}(\varphi)^\ast$ is proved both
  faithful (`lem_positive_mipc`, `lem_main_lemma_mipc`, `thr_main_mipc`, `cor_int_main_mipc`) and
  polynomial-time computable (`computableInPolyTime_embedToPosOneVarMIPC`).
- For $\mathbf{FS}$, the unguarded positive embedding in `\label{lem:positive}` admits a dead-end
  counterexample (`lem_positive_fs_counterexample`, `not_lem_positive_fs`); conjoining
  $F_4 = \Box^{\le \mathrm{md}\,\varphi}(f \to \Diamond f)$ repairs `\label{lem:positive}`
  simultaneously for $\mathbf{FS}$ and $\mathbf{MIPC}$ (`lem_positive_fs_repaired`), yielding
  unconditional proofs of `thr_main_fs` and `cor_int_main_fs` (as well as full-formula fragment
  equivalences `cor_int_main_fs_set` and `cor_int_main_mipc_set`). See [Formalization Notes](#formalization-notes) for
  details and the small-formula proof-step note on `\label{lem:main-lemma-2}`.

## Section-to-Module Mapping

| Source section / item | Lean module | Key declarations |
| :--- | :--- | :--- |
| Section 2 (`sec:prelim`): syntax, $\mathbf{FS}$ and $\mathbf{MIPC}$ frames, forcing | `PaperLib.Logic.IntuitionisticModal.{Basic,Kripke}` | `IntuitionisticModal.IntModalFormula`, `IntuitionisticModal.FSFrame`, `IntuitionisticModal.FSFrame.IsMIPC`, `IntuitionisticModal.FSValuation`, `IntuitionisticModal.IntModalFormula.Forces`, `IntuitionisticModal.fsLogic`, `IntuitionisticModal.mipcLogic` |
| Section 3 (`lem:positive`): positive-fragment embedding & $\mathbf{FS}$ repair | [`PositiveEmbedding.lean`](Papers/arxiv_2306_15202/PositiveEmbedding.lean) | `posEmbedMIPC`, `posEmbedFS`, `mem_mipcLogic_iff_posEmbedMIPC`, `lem_positive_fs_counterexample`, `not_lem_positive_fs`, `mem_fsLogic_iff_posEmbedFS` |
| Section 3 (snaking order $\prec$, $g$, $n_k$, `lem:inequ-2`) | [`GridOrder.lean`](Papers/arxiv_2306_15202/GridOrder.lean) | `gridRel`, `gridEncode`, `gridDecode`, `gridEquiv`, `levelCount`, `thresholdLevel_spec`, `exists_levelCount_gt_mul_five_pow` |
| Section 3 ($G_1$–$G_3$, $A_i^k$, $B_i^k$, $\varphi^\ast$, `lem:inequ-1`, `lem:main-lemma-2` length bound) | [`Hierarchy.lean`](Papers/arxiv_2306_15202/Hierarchy.lean) | `formulaA`, `formulaB`, `l0`, `minLevel`, `varRank`, `starFormula`, `formulaA_symbolLength_lt`, `symbolLength_starFormula_lt` |
| Binary formula encoding & positive 1-variable fragment | [`Encoding.lean`](Papers/arxiv_2306_15202/Encoding.lean) | `encodeIntModalFormula`, `encodeIntModalFormula_injective`, `PosOneVarFormula`, `encodePosOneVarFormula` |
| Section 3 (`lem:main-lemma`): $\varphi \in L \iff \varphi^\ast \in L$ | [`GadgetModel.lean`](Papers/arxiv_2306_15202/GadgetModel.lean) | `GadgetWorld`, `gadgetFrame`, `isMIPC_gadgetFrame`, `exists_countermodel_starFormula`, `starFormula_mem_fsLogic_iff`, `starFormula_mem_mipcLogic_iff` |
| Section 3 (`lem:positive` polytime computability) | [`PolyTimePos.lean`](Papers/arxiv_2306_15202/PolyTimePos.lean) | `freshPow2Var`, `posEmbedMapMIPC`, `posEmbedMapFS`, `computableInPolyTime_posEmbedMapMIPC`, `computableInPolyTime_posEmbedMapFS` |
| Section 3 (`lem:main-lemma-2` polytime computability) | [`PolyTimeStar.lean`](Papers/arxiv_2306_15202/PolyTimeStar.lean) | `streamSymbolLen`, `streamVarRank`, `starStreamRewrite`, `computableInPolyTime_starFormula` |
| Section 3 (`thr:main`, `cor:int-main`, witnesses) | [`Main.lean`](Papers/arxiv_2306_15202/Main.lean) | `fsPosOneVarFragment`, `mipcPosOneVarFragment`, `thr_main_fs`, `thr_main_mipc`, `cor_int_main_fs`, `cor_int_main_mipc`, `cor_int_main_fs_set`, `cor_int_main_mipc_set` |

## Build and Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2306_15202'
```

## Formalization Notes

Notes on mathematical discrepancies identified during the formalization of Mikhail Rybakov and
Dmitry Shkatov, *On algorithmic expressivity of finite-variable fragments of intuitionistic modal
logics* (`main.tex`, `arXiv:2306.15202v1`).

### 1. Positive-fragment embedding for $\mathbf{FS}$

- **Source location**: `main.tex`, Section 3 (`\label{lem:positive}`,
  lines 246–271, `arXiv:2306.15202v1`).
- **Source statement**: For any formula $\varphi$, $f \in \mathcal{P} \setminus \mathrm{var}\,\varphi$,
  and $L \in \{\mathbf{FS}, \mathbf{MIPC}\}$,
  $$\varphi \in L \iff (F \to \varphi^f) \in L,$$
  where $\varphi^f = [f/\bot]\varphi$, $F_1 = \Diamond^{\le \mathrm{md}\,\varphi} f \to f$,
  $F_2 = f \to \Box^{\le \mathrm{md}\,\varphi} f$,
  $F_3 = \bigwedge_{p \in \mathrm{var}\,\varphi} \Box^{\le \mathrm{md}\,\varphi}(f \to p)$, and
  $F = F_1 \wedge F_2 \wedge F_3$.
- **Discrepancy**: For $L = \mathbf{MIPC}$, the equivalence holds as stated (proved in
  `Papers.arxiv_2306_15202.lem_positive_mipc`). For $L = \mathbf{FS}$, however, the forward
  implication fails as stated because $\mathbf{FS}$-frames permit dead-end point relations
  $S_w(x) = \emptyset$ (whereas $\mathbf{MIPC}$-frames satisfy $S_w = \Delta_w \times \Delta_w$ with
  $\Delta_w \ne \emptyset$). At a dead-end point where $f$ and every variable
  $p \in \mathrm{var}\,\varphi$ hold, all three conjuncts $F_1, F_2, F_3$ hold, yet $\Diamond p$
  fails while $\bot \to \Diamond p$ is valid in $\mathbf{FS}$.
- **Lean counterexample**: `Papers.arxiv_2306_15202.lem_positive_fs_counterexample` (and
  `Papers.arxiv_2306_15202.not_lem_positive_fs`) in
  `Papers/arxiv_2306_15202/PositiveEmbedding.lean`, taking $\varphi = \bot \to \Diamond p_0$ and
  $f = p_1 \notin \mathrm{var}\,\varphi$ on the single-world, single-point $\mathbf{FS}$-frame
  with empty point accessibility $S = \emptyset$ and constant true valuation
  $V(\cdot, q) = \Delta$, proves $\varphi \in \mathbf{FS}$ and $(F \to \varphi^f) \notin \mathbf{FS}$.
- **Repaired statement**: Conjoining
  $F_4 = \Box^{\le \mathrm{md}\,\varphi}(f \to \Diamond f)$
  (`Papers.arxiv_2306_15202.posEmbedF4`) to $F$ yields $F_{\mathbf{FS}} = F \wedge F_4$
  (`Papers.arxiv_2306_15202.posEmbedFFS`) and
  $e_{\mathbf{FS}}(\varphi) = F_{\mathbf{FS}} \to \varphi^f$
  (`Papers.arxiv_2306_15202.posEmbedFS`), which is positive
  (`Papers.arxiv_2306_15202.isPositive_posEmbedFS`), polynomial-time computable
  (`Papers.arxiv_2306_15202.computableInPolyTime_posEmbedMapFS`), and satisfies
  $$\varphi \in L \iff (F_{\mathbf{FS}} \to \varphi^f) \in L$$
  for both $L = \mathbf{FS}$ (`Papers.arxiv_2306_15202.lem_positive_fs_repaired`) and
  $L = \mathbf{MIPC}$ (`Papers.arxiv_2306_15202.lem_positive_mipc_repaired`). Consequently,
  Theorem `\label{thr:main}` and Corollary `\label{cor:int-main}` hold unconditionally for both
  $\mathbf{FS}$ and $\mathbf{MIPC}$.

### 2. Small-formula bound in proof of Lemma `\label{lem:main-lemma-2}`

- **Source location**: `main.tex`, Section 3 (`\label{lem:main-lemma-2}`,
  lines 706–711, `arXiv:2306.15202v1`).
- **Source proof step**: Defining $k_\varphi$ to be the least integer $k \in \mathbb{N}$ such that
  $|\varphi| < l_0 \cdot 5^k$, the proof claims $l_0 \cdot 5^{k_\varphi - 1} \le |\varphi|$ and
  $l_0 \cdot 5^{k_\varphi + k_0} \le 5^{k_0 + 1} |\varphi|$.
- **Discrepancy**: When $|\varphi| < l_0$, one has $k_\varphi = 0$, and whenever $5|\varphi| < l_0$
  (for instance $\varphi = p_0$, where $|\varphi| = 2$ and $l_0 = 122$), both intermediate
  inequalities fail ($l_0 \cdot 5^{-1} = 24.4 > 2$ and $l_0 \cdot 5^{k_0} > 5^{k_0 + 1} \cdot 2$).
- **Lean counterexample**: `Papers.arxiv_2306_15202.lem_main_lemma_2_small_formula_counterexample`
  in `Papers/arxiv_2306_15202/Main.lean` verifies on the positive atomic formula $\varphi = p_0$
  that $k_\varphi = 0$, $5^{k_0 + 1}|\varphi| < l_0 \cdot 5^{k_\varphi + k_0}$, and
  $|\varphi| < l_0 \cdot 5^{k_\varphi - 1}$ in $\mathbb{Q}$.
- **Repaired bound**: The lemma statement itself—polynomial-time computability of $\varphi \mapsto
  \varphi^\ast$—holds unconditionally (`Papers.arxiv_2306_15202.lem_main_lemma_2`). Under the
  cutoff $l_0 \le |\varphi|$, `Papers.arxiv_2306_15202.symbolLength_starFormula_lt_of_le` proves
  the exact bound $|\varphi^\ast| < 2 \cdot 5^{k_0 + 1}|\varphi|^2$; unconditionally for all
  formulas, `Papers.arxiv_2306_15202.symbolLength_starFormula_lt` proves
  $|\varphi^\ast| < 2 l_0 \cdot 5^{k_0 + 1}|\varphi|^2$.
