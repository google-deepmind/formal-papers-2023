# On the Regularization of Sequences and Associated Weight Functions (`arXiv:2307.07902v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Gerhard Schindl, *"On the regularization of sequences and associated weight
functions"*, `arXiv:2307.07902v3` (2023-07-15), published in *Bull. Belg. Math. Soc. - Simon
Stevin* 31, no. 2 (2024), 174–210, DOI `10.36045/j.bbms.230808`.

## Formalization Notes

Compiled-source mathematical discrepancies identified in Gerhard Schindl, *"On the regularization
of sequences and associated weight functions"*, `arXiv:2307.07902v3`
(`assofunctions_corrected.tex`), under the paper's standing
assumptions, together with verified Lean 4 counterexamples and adjusted formulations inside
`namespace Papers.arxiv_2307_07902`.

### 1. Super-polylogarithmic growth claim for `ω_M` (Section 2.5, L231; Section 2.6, Lemma 2.4, L274)

- **Compiled claim**: Under Komatsu's condition $\mathbf{M}_{\iota} > 0$ (Section 2.5, L231) and
  again under the hypotheses of Lemma 2.4 ($\mathbf{M}$ log-convex with
  $\lim_{p \to +\infty} M_p^{1/p} = +\infty$, L274), the paper states that $\omega_{\mathbf{M}}(t)$
  grows faster than $t \mapsto (\log t)^p$ for every $p \in \mathbb{N}$ (and deduces
  $\log t = o(\omega_{\mathbf{M}}(t))$ as $t \to +\infty$ from that comparison).
- **Issue**: While $\log t = o(\omega_{\mathbf{M}}(t))$ holds, $\omega_{\mathbf{M}}(t)$ need not
  grow faster than $(\log t)^p$ for $p \ge 3$. For example, if $M_q = \exp(q^2)$, then
  $\mathbf{M} \in \mathcal{LC}$ and $\lim_{q \to +\infty} M_q^{1/q} = +\infty$, yet
  $\omega_{\mathbf{M}}(t) \le (\log t)^2 / 4$ for all $t \ge 1$, so
  $\omega_{\mathbf{M}}(t) / (\log t)^3 \to 0$ and $\omega_{\mathbf{M}}(t) - (\log t)^3 \to -\infty$.
- **Lean 4 counterexample** (`AssociatedRepresentations.lean`):
  - `expQuadWeight`, `expQuadWeight_inLCClass`
  - `associatedFun_expQuadWeight_toReal_le`
  - `tendsto_associatedFun_expQuadWeight_toReal_div_log_cube`
  - `not_forall_tendsto_associatedFun_toReal_div_log_pow_expQuadWeight`
  - `not_forall_tendsto_associatedFun_toReal_sub_log_pow_expQuadWeight`
- **Adjusted formulation** (`AssociatedRepresentations.lean`): Under $\mathbf{M} \in \mathbb{R}_{>0}^\mathbb{N}$
  with $\lim_{q \to +\infty} (M_q / M_0)^{1/q} = +\infty$, $\omega_{\mathbf{M}}(t) - p \log t \to +\infty$
  for every $p \in \mathbb{N}$ (i.e., $\exp(\omega_{\mathbf{M}}(t))$ dominates every power $t^p$),
  and $\log t = o(\omega_{\mathbf{M}}(t))$ as $t \to +\infty$:
  - `tendsto_associatedFun_sub_nat_mul_log`, `tendsto_associatedFun_toReal_sub_nat_mul_log`
  - `tendsto_log_div_associatedFun_toReal`, `isLittleO_log_associatedFun_toReal`

### 2. Finiteness of principal indices for $\phi = +\infty$ without normalizing $a_0 \le 0$ (Section 5.3, item `(iii)`, L820)

- **Compiled claim**: For $\phi = +\infty$ and finite $\mathbf{a}_{\iota}$, item `(iii)` of
  Section 5.3 (L820) states unconditionally that if $a_p / p \ge \mathbf{a}_{\iota}$ for all but
  finitely many $p \ge 1$, then there exist only finitely many principal indices.
- **Issue**: Without a normalization such as $a_0 \le 0$ (or a line-domination lower bound of the
  form $a_p \ge a_q + (p - q)\mathbf{a}_{\iota}$), positive terms $a_p > 0$ decaying to $0$ still
  have $a_p / p > 0 = \mathbf{a}_{\iota}$ while supporting segments attain infinitely many (in fact,
  all) indices $p \in \mathbb{N}$. Specifically, $a_0 = 2$ and $a_p = 1 / p$ ($p \ge 1$) has
  $\mathbf{a}_{\iota} = 0$ and $a_p / p = 1 / p^2 > 0$, yet every $p \in \mathbb{N}$ is principal
  for $\phi = +\infty$.
- **Lean 4 counterexample** (`RegularizingGeom.lean`):
  - `principalFiniteCounterexample`, `principalFiniteCounterexample_props`
- **Adjusted formulation** (`RegularizingGeom.lean`):
  - Exact characterization: `finite_principalIndex_top_iff_of_slopeLiminf_eq_coe`
    ($\{p \mid \mathrm{IsPrincipalIndex}\; a\; \top\; p\}$ is finite iff $\exists q, \forall p \ge q,
    a_q + (p - q)\mathbf{a}_{\iota} \le a_p$).
  - Sufficient condition under $a_0 \le 0$: `finite_principalIndex_top_of_eventually_le`.

### 3. Converse of property `(\gamma)` across discontinuity indices (Section 5.5, L944 and L972)

- **Compiled claim**: Property `(\gamma)` (L944, reiterated for all cases at L972) states that
  $a_p^{\phi} = a_p$ if and only if $p$ is a principal index.
- **Issue**: Only the backward implication ($p$ principal $\implies a_p^{\phi} = a_p$) holds in
  general. When the next principal index $r > q = p_i$ is an index of discontinuity, the right-hand
  endpoint of $I_i$ can still have slope $\tau_i = \sup I_i$ such that the line $L_i$ through
  $S_q$ with slope $\tau_i$ passes through $S_p$ for an intermediate non-principal index $q < p < r$
  (equivalently, $S_p$ lies on $D_{\tau_i}^-$ strictly above $D_{\tau_i}$). For $\phi(t) = e^t$ and
  $a_0 = 0, a_1 = \log 2, a_2 = 0, a_n = n^2 + 10$ ($n \ge 3$), index $1$ is not principal and $2$
  is an index of discontinuity, yet $a_1^{\phi} = \log 2 = a_1$.
- **Lean 4 counterexample** (`RegularizedSequence.lean`):
  - `discontinuityEqualCounterexample`, `discontinuityEqualCounterexample_props`
  - `not_regularizedSeq_eq_self_iff_isPrincipalIndex`
- **Adjusted formulation** (`RegularizedSequence.lean`):
  - Forward implication: `regularizedSeq_eq_self_of_isPrincipalIndex`.
  - Exact equivalences when no discontinuity obstruction interferes:
    `regularizedSeq_eq_self_iff_of_principalSlope_mem`,
    `regularizedSeq_eq_self_iff_of_not_isDiscontinuityIndex`,
    `regularizedSeq_eq_self_iff_top_of_infinite`,
    `regularizedSeq_eq_self_iff_of_blowupPoint_eq_top_of_no_discontinuity`, and
    `regularizedSeq_eq_self_iff_cases`.

### 4. Two-sided comparison $\mathbf{a}^c \le \mathbf{a}^{\phi} \le \mathbf{a}$ for finite blow-up points (Section 5.6, Eq. `(5.7)`, L981–984)

- **Compiled claim**: Eq. `(5.7)` (L981–984) asserts that
  $\mathbf{a}^c \le \mathbf{a}^{\phi} \le \mathbf{a}$ holds for every $\mathbf{a} \in \mathbb{R}^\mathbb{N}$
  and every regularizing function $\phi$.
- **Issue**: While $\phi_1 \le \phi_2 \implies \mathbf{a}^{\phi_2} \le \mathbf{a}^{\phi_1}$ and
  $\mathbf{a}^{\phi} \le \mathbf{a}$ hold whenever $J^{\phi} \ne \emptyset$, the lower bound
  $\mathbf{a}^c \le \mathbf{a}^{\phi}$ requires $\mathbf{a}_{\iota} \le T_0$, where $T_0$ is the
  blow-up point of $\phi$. When $T_0 < \mathbf{a}_{\iota}$, $\mathbf{a}^{\phi}$ has smaller domain
  $J^{\phi} = (-\infty, T_0) \subsetneq J^{\infty}$, so $a_p^{\phi}$ can fall strictly below
  $a_p^c$. For example, $a_p = p^2$ ($\mathbf{a}_{\iota} = +\infty$, $a_1^c = 1$) with the
  finite-blow-up regularizing function $\phi(t) = -1 / t$ ($t < 0$, $T_0 = 0$) gives
  $a_1^{\phi} = 0 < 1 = a_1^c$.
- **Lean 4 counterexample** (`RegularizedSequence.lean`):
  - `sqSeq`, `isConvexSeq_sqSeq`, `slopeLiminf_sqSeq`
  - `regularizedSeq_sqSeq_inv_sub_zero`, `not_convexMinorant_le_regularizedSeq`
- **Adjusted formulation** (`RegularizedSequence.lean`):
  - General kernel antitone bound & upper bound: `IsRegularizingFun.regularizedSeq_antitone`,
    `regularizedSeq_antitone_of_subset`, `regularizedSeq_le`.
  - Sharp lower bound under $-\infty < \mathbf{a}_{\iota} \le T_0$ (and unconditionally when
    $T_0 = +\infty$ and $\mathbf{a}_{\iota} > -\infty$):
    `IsRegularizingFun.convexMinorant_le_regularizedSeq`,
    `IsRegularizingFun.convexMinorant_le_regularizedSeq_of_blowupPoint_eq_top`, and
    `IsRegularizingFun.convexMinorant_le_regularizedSeq_and_le`.

### 5. Trace strict monotonicity and boundedness of $A^{\top}$ in Case `(d.2)` (Section 5.8, L1056 and L1068)

- **Compiled claims**:
  - **(a)** L1056 states that $A^{\phi}$ is strictly increasing on $J^{\phi}$.
  - **(b)** L1068 states that in Case `(d.2)` ($\phi = +\infty$, $\mathbf{a}_{\iota} \in \mathbb{R}$,
    and $\lim_{p \to +\infty} a_p / p < +\infty$),
    $\lim_{t \to \mathbf{a}_{\iota}^-} A^{\top}(t) < +\infty$.
- **Issues**:
  - **(a)** Since $\phi(t) \to 0$ as $t \to -\infty$, one has $\phi(t) < 1$ (and $m^{\phi}(t) = 0$)
    for all sufficiently small $t$, where $A^{\phi}(t) = -a_0$ is constant. Hence $A^{\phi}$ is
    non-decreasing on $J^{\phi}$, and strictly increasing only on $\{t \in J^{\phi} : m^{\phi}(t) \ge 1\}$.
  - **(b)** For $a_p = -\sqrt{p}$ ($p \ge 0$), we have $\mathbf{a}_{\iota} = 0 \in \mathbb{R}$ and
    $J^{\top} = (-\infty, 0)$, yet $A^{\top}(t) \ge N t + \sqrt{N} \to +\infty$ as $t \to 0^-$.
    The limit is finite if and only if $\{a_p - p \mathbf{a}_{\iota} \mid p \in \mathbb{N}\}$ is
    bounded below.
- **Lean 4 counterexamples** (`RegularizingTrace.lean`):
  - **(a)** `not_strictMonoOn_regularizingTrace`, `not_strictMonoOn_regularizingTrace_exp`
  - **(b)** `sqrtNegSeq`, `slopeLiminf_sqrtNegSeq`,
    `tendsto_regularizingTrace_sqrtNegSeq_top_nhdsLT`,
    `not_bddAbove_regularizingTrace_sqrtNegSeq_top`
- **Adjusted formulations** (`RegularizingTrace.lean`):
  - **(a)** `monotoneOn_regularizingTrace`, `strictMonoOn_regularizingTrace`,
    `strictMonoOn_regularizingTrace_of_not_mem_slopeInterval_zero`,
    `strictMonoOn_regularizingTrace_top_ge_sSup`.
  - **(b)** `bddAbove_image_regularizingTrace_top_iff`,
    `tendsto_regularizingTrace_top_nhdsLT_of_bddBelow`, `bddBelow_range_sub_mul_of_finite`,
    `tendsto_regularizingTrace_top_nhdsLT_of_finite`.

## Source & Attribution

- **Title**: *On the regularization of sequences and associated weight functions*
- **Author(s)**: Gerhard Schindl
- **Copyright**: Copyright © 2023 Gerhard Schindl (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.07902 (`arXiv:2307.07902v3`); DOI: https://doi.org/10.36045/j.bbms.230808; Bull. Belg. Math. Soc. - Simon Stevin 31, no. 2, 174-210, 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, constructions, examples, counterexamples, intermediate lemmas, propositions,
corollaries, and theorems from Sections 2–5 of `arXiv:2307.07902v3` are formalized inside
`namespace Papers.arxiv_2307_07902` on canonical `Mathlib`, `TauCeti`, and `PaperLib`
carriers under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no `sorry`
and no external axiomatized theorems. Five compiled-source mathematical discrepancies identified
during formalization are documented with explicit counterexamples and adjusted formulations in
`## Formalization Notes`.

## Module Map

| Module | Sections / Source Items | Main Contents |
| --- | --- | --- |
| [`Papers/arxiv_2307_07902/`](Papers/arxiv_2307_07902/) | Root export | Re-exports all 13 leaf modules of the formalization |
| [`Defs.lean`](Papers/arxiv_2307_07902/Defs.lean) | Sec. 2–5 definitions | Core weight predicates (`IsPosSeq`, `InLCClass`, `WeightSeqEquiv`), Komatsu `associatedFun`, `youngConjugate`, `convexMinorant`, `traceFun`, `IsRegularizingFun`, `principalSlope`, `regularizedSeq`, `regularizingCount`, `regularizingTrace`, and `EReal`-extended variants |
| [`WeightSequences.lean`](Papers/arxiv_2307_07902/WeightSequences.lean) | Sec. 2.2–2.3, Lemma 2.1 | Quotient telescoping, `𝓛𝒞` characterization, sequence equivalence/normalization, quotient & root limit equivalences, parity counterexample (`parityWeightSeq`), pointwise `logConvexMinorant` |
| [`AssociatedFunctions.lean`](Papers/arxiv_2307_07902/AssociatedFunctions.lean) | Sec. 2.4–2.5, Lemma 2.2, Remark 2.3 | `associatedFun` basics, convexity of `youngConjugate`, Komatsu slope `weightRootLiminf` (`M_ι`), finiteness equivalence, extreme examples (`d^p`, `log (1 + t)`) |
| [`AssociatedRepresentations.lean`](Papers/arxiv_2307_07902/AssociatedRepresentations.lean) | Sec. 2.5–2.6, Lemmas 2.4–2.6 | Piecewise formula `(2.4)`, convexity of `ω_M ∘ exp`, counting function `Σ_M` and integral representation `(2.5)`, finite-limit variant, Note 1 counterexample (`expQuadWeight`) and sharp growth repairs |
| [`AssociatedWeightSequences.lean`](Papers/arxiv_2307_07902/AssociatedWeightSequences.lean) | Sec. 2.7, Eq. `(2.6)` | Dual sequence `associatedWeightSeq` (`M̲`) properties `(i)`–`(iii)` and finite-limit restricted variant `restrictedAssociatedWeightSeq` |
| [`ConvexMinorant.lean`](Papers/arxiv_2307_07902/ConvexMinorant.lean) | Sec. 3.1, Sec. 4 (additive sequences) | Discrete/epigraph/piecewise-linear convexity, `convexMinorant`, `traceFun` duality across `slopeLiminf = ⊥` and `slopeLiminf ≠ ⊥`, contact indices, Examples 4.3–4.4 (`almostAffineSeq1`, `linearSeq`, `example44Seq`) |
| [`LogConvexMinorant.lean`](Papers/arxiv_2307_07902/LogConvexMinorant.lean) | Sec. 3.2–3.3, Remark 3.1, Lemma 3.2, Cor. 3.3–3.4, Prop. 3.5 | Exponential–log bridge, Komatsu `(3.12)`, `traceAssociatedFun` (`ω̃_M`), Mandelbrojt `mandelbrojtAssociatedFun` (`ω̃̃_M`) & `mandelbrojtWeightSeq` (`M̲̲`), first-quadrant normalization `(3.18)`–`(3.19)` |
| [`NonstandardWeightMinorant.lean`](Papers/arxiv_2307_07902/NonstandardWeightMinorant.lean) | Sec. 4.1–4.2 (weight sequences), Cor. 4.1, Prop. 4.2, Ex. 4.3 | Weight-sequence Case 1 (`M_ι = 0`), Case 2 (`0 < M_ι < ∞`), non-equivalence (`not_exists_logConvex_weightSeqEquiv`), bounded contrast, `expAlmostAffineSeq1` & `expLinearSeq` |
| [`RegularizingGeom.lean`](Papers/arxiv_2307_07902/RegularizingGeom.lean) | Sec. 5.1–5.3, Def. 5.1 | Regularizing functions `φ`, `blowupPoint` (`T₀`), `regularizingDomain` (`J^φ`), `stripeSet`, `supportingSegment`, `IsPrincipalIndex`, Note 2 (`principalFiniteCounterexample`) and sharp finiteness criteria |
| [`SlopeIntervals.lean`](Papers/arxiv_2307_07902/SlopeIntervals.lean) | Sec. 5.4 | Slope intervals `I_i`, adjacency, finite/infinite principal regimes, `IsDiscontinuityIndex` characterizations `(c.1)`–`(c.4)` and `(d)` |
| [`RegularizingTrace.lean`](Papers/arxiv_2307_07902/RegularizingTrace.lean) | Sec. 5.7–5.8 | Counting function `m^φ`, trace `A^φ`, jump/continuity/right-derivative theorems, Note 5 counterexamples (`not_strictMonoOn_regularizingTrace`, `sqrtNegSeq`) and adjusted formulations |
| [`RegularizedSequence.lean`](Papers/arxiv_2307_07902/RegularizedSequence.lean) | Sec. 5.5–5.6, Sec. 5.8 (Eq. `(5.11)`), Sec. 5.9, Thm. 5.2 | Geometric lines `𝓛`, `(α)`–`(γ)`, trace stability `(5.11)`, kernel comparison `(5.7)`, `a^⊤ = a^c`, Theorem 5.2 (trace reconstruction formula), Note 3 (`discontinuityEqualCounterexample`) & Note 4 (`sqSeq`) |
| [`ExtendedRegularization.lean`](Papers/arxiv_2307_07902/ExtendedRegularization.lean) | Ex. 4.4, Sec. 5.5, Sec. 5.7–5.9 (`EReal` & line API) | Convergence and full principality of `example44Seq`, line projection `regularizedLineFun` continuity/jumps/tails, `EReal`-extended counting/trace/regularized sequence `(b.2)`, Sec. 5.8 Eqs. `(5.10)`–`(5.11)` (trace representation and stability), and Sec. 5.9 Theorem 5.2 cases `(i)` & `(v)` |
