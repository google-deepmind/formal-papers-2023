# Formalization of `arXiv:2305.00306v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *On a construction of a partially non-anticipative multiselector and its
applications to dynamic optimization problems* by Dmitrii A. Serkov (`arXiv:2305.00306v2`).

## Formalization Notes

The main theorems, lemmas, corollaries, and examples of Dmitrii A. Serkov, *On a construction of a
partially non-anticipative multiselector and its applications to dynamic optimization problems*
(`arXiv:2305.00306v2`), hold as stated. One minor hypothesis omission was noted in an auxiliary
display inside Section 5.3 (Example 3):

### 1. Nonempty-Domain Hypothesis in Section 5.3, Eq. (71)

- **Source location**: `SerkovDA-DGA-2023.tex` (`arXiv:2305.00306v2`), Section 5.3
  (Example 3), lines 1358–1361, Eq. (71).
- **Source statement**: On $\mathrm{T} = [0, 2]$ with controls $\mathbf{U} = \{u_i \mid i \in \mathbb{N}\}$
  ($u_i(t) = 0$ on $[0, 1]$ and $1 - 1/i$ on $(1, 2]$), disturbances
  $\mathbf{V} = \{v_i \mid i \in \mathbb{N}\}$ ($v_i(t) = 0$ on $[0, 1 + 1/i]$ and $1$ on
  $(1 + 1/i, 2]$), and optimal response multifunction
  $\alpha(v_j) = \{u_i \in \mathbf{U} \mid i \ge j\}$, Eq. (71) states that for any
  $\beta \in \mathcal{P}(\mathbf{U})^{\mathbf{V}}$ satisfying $\beta \sqsubseteq \alpha$,
  $$\langle \beta \rangle_{H_\tau} = \beta, \qquad \tau \in [0, 1],$$
  where $H_\tau = [0, \tau]$.
- **Explanation**: For every $\tau \in [0, 1]$ and $v \in \mathbf{V}$, all disturbances in
  $\mathbf{V}$ vanish on $H_\tau$, so $\mathbf{V}(v \mid H_\tau) = \mathbf{V}$. By the definition
  of $\langle \beta \rangle_{H_\tau}$ (Eq. (27)),
  $$\langle \beta \rangle_{H_\tau}(v) = \left\{ u \in \beta(v) \;\middle|\; (u \mid H_\tau) \in \bigcap_{v' \in \mathbf{V}} \llparenthesis \beta(v') \mid H_\tau \rrparenthesis \right\}.$$
  Because $\mathcal{P}(\mathbf{U})^{\mathbf{V}}$ includes multifunctions with proper effective
  domain $\varnothing \subsetneq \mathrm{(DOM)}[\beta] \subsetneq \mathbf{V}$, if $\beta(v) \neq
  \varnothing$ for some $v \in \mathbf{V}$ while $\beta(v') = \varnothing$ for another
  $v' \in \mathbf{V}$, then $\llparenthesis \beta(v') \mid H_\tau \rrparenthesis = \varnothing$, so
  the intersection over $v' \in \mathbf{V}$ is empty and $\langle \beta \rangle_{H_\tau}(v) =
  \varnothing \neq \beta(v)$.
- **Counterexample on Example 3's carriers**: In
  `Papers/arxiv_2305_00306/ApproachingGameExample.lean`,
  `Papers.arxiv_2305_00306.approachingPartialCounterexample` defines $\beta(v_1) = \{u_1\}$ and
  $\beta(v_j) = \varnothing$ for $j \ge 2$ on the exact carriers $\mathbf{U}$ and $\mathbf{V}$ of
  Example 3. Theorem `Papers.arxiv_2305_00306.approaching_singleProj_sub_alpha_counterexample`
  proves that $\beta \sqsubseteq \alpha$ while $\langle \beta \rangle_{H_\tau} \neq \beta$ for
  every $\tau \in [0, 1]$.
- **Amended statement and downstream impact**: Theorem
  `Papers.arxiv_2305_00306.approaching_singleProj_eq_self_iff_of_le_one` establishes the exact
  characterization: for $\beta \sqsubseteq \alpha$ and $\tau \le 1$,
  $\langle \beta \rangle_{H_\tau} = \beta$ holds if and only if $\mathrm{(DOM)}[\beta] = \mathbf{V}$
  or $\mathrm{(DOM)}[\beta] = \varnothing$. In particular,
  `Papers.arxiv_2305_00306.approaching_singleProj_eq_self_of_effectiveDom_eq_univ` proves
  $\langle \beta \rangle_{H_\tau} = \beta$ whenever $\mathrm{(DOM)}[\beta] = \mathbf{V}$. Because
  Step 2 of Example 3 applies Eq. (71) only to multifunctions of the form
  $\beta = \langle \alpha \rangle_{H_\xi}$ (which satisfy $\mathrm{(DOM)}[\beta] = \mathbf{V}$ by
  Eq. (70)), Eq. (73)
  (`Papers.arxiv_2305_00306.approaching_familyProj_filtration_eq`) and the universal step-by-step
  feasibility conclusion (`Papers.arxiv_2305_00306.approaching_isStepByStepFeasible`) hold without
  modification.

## Source & Attribution

- **Title**: *On a construction of a partially non-anticipative multiselector and its applications to dynamic optimization problems*
- **Author**: Dmitrii A. Serkov
- **Source**: https://arxiv.org/abs/2305.00306 (`arXiv:2305.00306v2`, 2023-04-29)
- **Copyright**: Copyright © 2023 Dmitrii A. Serkov (retained under the source license)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work is licensed "as-is" and provided without warranties of any kind, as set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications & Non-Endorsement**: These Lean 4 modules (`Papers/arxiv_2305_00306/` and `Papers/arxiv_2305_00306/*.lean`) and companion documentation (`README.md`) are an AI-generated formalization adapted from the source preprint `arXiv:2305.00306v2`; no endorsement by the original author or licensor is implied.

## Mathematical Scope

This formalization covers Sections 1–5 of `arXiv:2305.00306v2` unconditionally under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems,
open-conjecture assumptions, or omitted sections:

1. **Multifunctions, Germs, and Partial Non-Anticipativity (Sections 1 & 3)**:
   Set-valued mappings (multifunctions) between disturbance and trajectory spaces on arbitrary time
   domains and on compact real intervals $[t_0, \vartheta]$ equipped with the prefix filtration
   $\mathcal{T} = \{[t_0, \tau] \mid \tau \in [t_0, \vartheta]\}$, disturbance and trajectory
   germs, $A$- and $\mathcal{H}$-non-anticipative multifunctions and multiselectors, closure under
   pointwise suprema, and existence of the greatest $\mathcal{H}$-non-anticipative multiselector
   (Lemma 1).
2. **Step-by-Step Feasibility on Finite Partitions (Sections 2 & 3)**:
   Finite partitions $\Delta = \{t_0 = \tau_0 < \tau_1 < \dots < \tau_{n_\Delta} = \vartheta\}$ of
   $[t_0, \vartheta]$, compatible disturbance and trajectory-set tuple spaces $\Omega_\Delta$ and
   $\mathrm{Z}_\Delta$, inductive step-by-step trajectory construction against unknown
   disturbances, and the exact characterization of step-by-step feasibility of $(\alpha, \Delta)$
   by the existence of a nonempty-valued $\mathcal{H}_\Delta$-non-anticipative multiselector of
   $\alpha$ (Theorem 1).
3. **Single-Set and Iterated Non-Anticipative Projection Operators (Section 4)**:
   The single-set projection operator $\langle \alpha \rangle_A$, characterization of its range and
   fixed-point set as $\mathbf{N}_{(\{A\})}$, maximality in $\mathbf{N}_{(\{A\})}[\alpha]$, and
   idempotence (Lemma 2); infimum upper bounds and nonexistence criteria (Corollary 1); the family
   projection $\langle \alpha \rangle_{\mathcal{H}}$ and joint fixed points (Remark 1); invariance
   of $H_2$-non-anticipativity under piecewise trajectory filtering and under
   $\langle \cdot \rangle_{H_1}$ for $H_1 \subseteq H_2$ (Lemma 3 and Corollary 2); finite-step
   backward chain representation
   $\langle \dots \langle \alpha \rangle_{H_k} \dots \rangle_{H_1} = \langle \alpha \rangle_{\mathcal{H}}$
   over general chains and real prefix intervals (Theorem 2 and Remark 2); and finite-chain
   reduction via maximal common stems $\mathbf{\overline{s}}(\omega, \omega')$ when the disturbance
   set $\Omega$ is finite (Corollary 3).
4. **Concrete Counterexamples and Dynamic Optimization Applications (Section 5)**:
   - **Example 1**: Non-isotonicity (incomparability) of $H \mapsto \langle \beta \rangle_H$ along
     $[0, 1] \subseteq [0, 2]$ on $[0, 3]$.
   - **Example 2**: Non-commutativity of $\langle \cdot \rangle_{[0, 1]}$ and
     $\langle \cdot \rangle_{[0, 2]}$ on $\mathbb{R}^{[0, 3]}$ and
     $(\mathbb{R} \times \mathbb{R})^{[0, 3]}$, failure of $[0, 1]$-non-anticipativity in the
     reversed order, and step-by-step feasibility for $\Delta = \{0 < 1 < 2 < 3\}$.
   - **Example 3**: Countable approaching differential game $\dot x(t) = u(t) - v(t)$, $x(0) = 0$
     on $[0, 2]$ with Bochner-integral trajectories where $(\alpha, \Delta)$ is step-by-step
     feasible for every finite partition $\Delta$ via
     $\langle \alpha \rangle_{\mathcal{H}_\Delta} = \langle \alpha \rangle_{[0, \min(\Delta \cap (1, 2])]}$,
     yet no classical nonempty-valued non-anticipative multiselector exists
     ($\mathbf{N}^0_{(\mathcal{T})}[\alpha] = \varnothing$). (See `## Formalization Notes` for a minor domain
     note on auxiliary Eq. (71).)
   - **Example 4**: Guarantee optimization for $\dot x(t) = u(t) + v(t)$, $x(0) = 0$ on $[0, 3]$
     with cost $J(u, v) = -\lvert x(3; u, v)\rvert$ over the full space of Borel measurable
     controls $u : [0, 3] \to [-1, 1]$ against $\mathbf{V} = \{v_1, v_2\}$, reducing classical
     non-anticipativity via Corollary 3 to $[0, 1]$, proving the exact optimal guaranteed value
     $\bar\rho = -7/2$, and characterizing the optimal resolving strategy
     $\langle \alpha_{-7/2} \rangle_{[0, 1]}$.

## Section-to-Module Mapping

All declarations live inside `namespace Papers.arxiv_2305_00306`.

| Paper section (`arXiv:2305.00306v2`) | Lean module | Key declarations (`Papers.arxiv_2305_00306.*`) |
|:--- |:--- |:--- |
| Section 1 & Section 3 (Lemma 1) | `Papers/arxiv_2305_00306/Basic.lean` | `Papers.arxiv_2305_00306.disturbanceGerm`, `Papers.arxiv_2305_00306.trajectoryGerm`, `Papers.arxiv_2305_00306.IsNonAnticipativeOn`, `Papers.arxiv_2305_00306.multiselectors`, `Papers.arxiv_2305_00306.nonemptyMultiselectors`, `Papers.arxiv_2305_00306.sSup_mem_multiselectors`, `Papers.arxiv_2305_00306.sSup_mem_nonemptyMultiselectors`, `Papers.arxiv_2305_00306.isGreatest_multiselectors_sSup`, `Papers.arxiv_2305_00306.intervalFiltration` |
| Section 2 & Section 3 (Theorem 1) | `Papers/arxiv_2305_00306/StepByStep.lean` | `Papers.arxiv_2305_00306.TimePartition`, `Papers.arxiv_2305_00306.disturbanceTuples`, `Papers.arxiv_2305_00306.trajectorySetTuples`, `Papers.arxiv_2305_00306.IsStepByStepFeasible`, `Papers.arxiv_2305_00306.IsStepByStepFeasible.exists_compatible_trajectories`, `Papers.arxiv_2305_00306.isStepByStepFeasible_iff_nonemptyMultiselectors` |
| Section 4 (Lemmas 2–3, Corollaries 1–3, Theorem 2) | `Papers/arxiv_2305_00306/ProjectionOperator.lean` | `Papers.arxiv_2305_00306.singleProj`, `Papers.arxiv_2305_00306.range_singleProj_eq_nonAnticipativeSet`, `Papers.arxiv_2305_00306.isGreatest_multiselectors_singleProj`, `Papers.arxiv_2305_00306.nonemptyMultiselectors_filter_criteria`, `Papers.arxiv_2305_00306.familyProj`, `Papers.arxiv_2305_00306.restrictFunctions_piecewiseFilter_eq`, `Papers.arxiv_2305_00306.IsSingleNonAnticipative.singleProj_of_subset`, `Papers.arxiv_2305_00306.iteratedProj_ofFn_eq_familyProj`, `Papers.arxiv_2305_00306.exists_stemFiltration_chain_iteratedProj` |
| Sections 5.1 & 5.2 (Examples 1–2) | `Papers/arxiv_2305_00306/FiniteExamples.lean` | `Papers.arxiv_2305_00306.ex1_not_monotoneOn_singleProj`, `Papers.arxiv_2305_00306.ex2_singleProj_one_two_ne_two_one`, `Papers.arxiv_2305_00306.ex2_singleProj_one_two_eq_familyProj`, `Papers.arxiv_2305_00306.ex2_isStepByStepFeasible` |
| Section 5.3 (Example 3) | `Papers/arxiv_2305_00306/ApproachingGameExample.lean` | `Papers.arxiv_2305_00306.approachingTrajectory_two`, `Papers.arxiv_2305_00306.approaching_familyProj_filtration_eq`, `Papers.arxiv_2305_00306.approaching_isStepByStepFeasible`, `Papers.arxiv_2305_00306.approaching_nonemptyMultiselectors_intervalFiltration_eq_empty` |
| Section 5.4 (Example 4) | `Papers/arxiv_2305_00306/GuaranteeOptimizationExample.lean` | `Papers.arxiv_2305_00306.guaranteeControlSet`, `Papers.arxiv_2305_00306.guarantee_sSup_multiselectors_eq_singleProj`, `Papers.arxiv_2305_00306.guarantee_isLeast_optimal_rho`, `Papers.arxiv_2305_00306.guarantee_optimal_mem_nonemptyMultiselectors` |
| Umbrella export | `Papers/arxiv_2305_00306/` | Re-exports all six modules above |
