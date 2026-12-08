# Correction to: Criteria for Strong and Weak Random Attractors (`arXiv:2309.00571`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Correction to: Criteria for Strong and Weak Random Attractors*
- **Author(s)**: Hans Crauel, Sarah Geiss, Michael Scheutzow
- **Copyright**: Copyright © 2023 Hans Crauel, Sarah Geiss, Michael Scheutzow (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.00571 (`arXiv:2309.00571v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Formalization Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of `arXiv:2309.00571` (version dated September 1, 2023, staged at `main.tex`), proved under standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`).

All paper-specific definitions and theorems are organized inside `namespace Papers.arxiv_2309_00571` and build directly on the reusable random dynamical systems and measurable-projection leaf modules `PaperLib.Dynamics.RandomAttractor.Defs`, `PaperLib.Dynamics.RandomAttractor.RandomSet`, `PaperLib.Dynamics.RandomAttractor.OmegaLimit`, and `PaperLib.Dynamics.RandomAttractor.Criteria`.

### Summary of Formalized Results

1. **Original formulations and Example 1 refutations**:
   - Formalizes the original `liminf`-type tail-absorption predicates (`OriginalTailAbsorptionBounded`, `OriginalTailAbsorptionCompact`) and the stronger $\Omega$-limit condition `(ii)'` (`StrongerOmegaLimitAbsorptionBounded`).
   - Formalizes Example 1 ($\varphi(t, \omega, x) = x + t$ on $\mathbb{R}$ over the one-point metric dynamical system on `Unit`), including the inclusion chain into $\Omega_B(\omega) = \emptyset$ (`example1_tail_inclusion_chain`), nonexistence of strong $C$- and $B$-attractors (`example1_not_exists_strongCAttractor`, `example1_not_exists_strongBAttractor`), satisfaction of `(ii)` and `(ii)'`, and explicit refutations (`not_original_thm_3_1_ii_implies_i`, `not_original_thm_3_2_ii_implies_i`, `not_stronger_ii'_implies_strongBAttractor`).

2. **Corrected strong $B$-attractor criterion**:
   - Formalizes the corrected uniform compact bounded tail-absorption predicate `TailCompactAbsorptionBounded`, intermediate proof estimates `theorem_3_1c_eq1` and `theorem_3_1c_eq2`, the three-way equivalence `theorem_3_1c` (with literal $(\mathcal{B}(E) \otimes \overline{\mathcal{F}})$-measurable random set $K \subseteq E \times \Omega$), and the five-way Vietoris/Effros version `theorem_3_1c_effros`.

3. **Remark 1 measurability analysis and repair**:
   - Proves the valid portions of Remark 1: $(\mathcal{B}(E) \otimes \overline{\mathcal{F}})$-measurability of the $\Omega$-limit graph (`remark1_omegaLimit_swap_graph_measurable`), the complement-projection identity (`remark1_compl_pullbackTail_subset_eq_image`), and $\overline{\mathcal{F}}$-measurability of $\{\omega \mid \mathrm{Tail}_B(T, \omega) \subseteq C^\delta\}$ (`remark1_pullbackTail_subset_nullMeasurable`).
   - Constructs a Polish-space continuous RDS counterexample on $\ell^2(\mathbb{N}) \times \ell^2(\mathbb{N})$ showing that the unclosed pullback-tail graph $\{(x, \omega) \mid x \in \mathrm{Tail}_B(T, \omega)\}$ need not belong to $\mathcal{B}(E) \otimes \overline{\mathcal{F}}$ for bounded closed $B$ and any $T \ge 0$ (`remark1_unclosed_pullbackTail_counterexample`, `not_remark1_unclosed_pullbackTail_measurable`).
   - Establishes the repaired measurability statement replacing the unclosed tail by its spatial closure $\overline{\mathrm{Tail}_B(T, \omega)}$ (`remark1_closure_pullbackTail_swap_graph_measurable`, `remark1_repaired`). See [Formalization Notes](#formalization-notes) for details.

4. **Corrected strong $C$-attractor criterion and non-vacuity witness**:
   - Formalizes `TailCompactAbsorptionCompact`, the three-way strong $C$-attractor criterion `theorem_3_2c`, the five-way Vietoris/Effros criterion `theorem_3_2c_effros`, and a joint witness on the separable real Hilbert space $\ell^2(\mathbb{N})$ (`witness_expContraction_lp2`).

## Section-to-Module Mapping

| Source section / label (`main.tex`) | Lean file / declarations (`Papers.arxiv_2309_00571`) |
| :--- | :--- |
| Umbrella re-export | `Papers/arxiv_2309_00571/` |
| Original Theorem 3.1 & Theorem 3.2 | `Papers/arxiv_2309_00571/Criteria.lean`: `OriginalTailAbsorptionBounded`, `OriginalTailAbsorptionCompact`, `not_original_thm_3_1_ii_implies_i`, `not_original_thm_3_2_ii_implies_i` |
| Example 1 & condition `(ii)'` (`main.tex:144–163`) | `Papers/arxiv_2309_00571/Criteria.lean`: `StrongerOmegaLimitAbsorptionBounded`, `example1_*`, `not_stronger_ii'_implies_strongBAttractor` |
| Corrected Theorem 3.1, ,  | `Papers/arxiv_2309_00571/Criteria.lean`: `TailCompactAbsorptionBounded`, `theorem_3_1c_eq1`, `theorem_3_1c_eq2`, `theorem_3_1c`, `theorem_3_1c_effros` |
| Remark 1 (`main.tex:184–201`) | `Papers/arxiv_2309_00571/Criteria.lean`: `remark1_omegaLimit_swap_graph_measurable`, `remark1_compl_pullbackTail_subset_eq_image`, `remark1_pullbackTail_subset_nullMeasurable`, `remark1_unclosed_pullbackTail_counterexample`, `not_remark1_unclosed_pullbackTail_measurable`, `remark1_closure_pullbackTail_swap_graph_measurable`, `remark1_repaired` |
| Corrected Theorem 3.2 & witness | `Papers/arxiv_2309_00571/Criteria.lean`: `TailCompactAbsorptionCompact`, `theorem_3_2c`, `theorem_3_2c_effros`, `witness_expContraction_lp2` |
| Underlying Polish hyperspace, measurable projection, essential smallest closed random set, and $\Omega$-limit infrastructure | `PaperLib/Dynamics/RandomAttractor/{Defs,RandomSet,OmegaLimit,Criteria}.lean` |

## Verification

- Build: `lake build`
- Linter & module checks: `lake exe runLinter --no-build 'Papers.arxiv_2309_00571.Criteria'` and `lake exe module-system 'Papers.arxiv_2309_00571' 'Papers.arxiv_2309_00571.Criteria'`
- Axioms: `lake exe axioms --module 'Papers.arxiv_2309_00571'` (standard Lean axioms `propext`, `Classical.choice`, `Quot.sound` only)

## Formalization Notes

Formalization notes for Hans Crauel, Sarah Geiss, and Michael Scheutzow, *"Correction to: Criteria for Strong and Weak Random Attractors"* (`arXiv:2309.00571`, version dated September 1, 2023, `main.tex`).

### 1. Remark 1 (`main.tex:185–188`): Unclosed Pullback-Tail Graph Measurability

### Source Statement

Remark 1 (`main.tex:185–188`) asserts that for every bounded closed subset $B \subseteq E$,

$$\bigcup_{t \ge T} \varphi(t, \vartheta_{-t} \omega) B \in \mathcal{B} \otimes \overline{\mathcal{F}} \quad \text{and} \quad \Omega_B(\omega) \in \mathcal{B} \otimes \overline{\mathcal{F}}$$

(identifying the random subsets with their graphs in $E \times \Omega$), citing Lemma 3.5 of H. Crauel, *"Global random attractors are uniquely determined by attracting deterministic compact sets"*, *Ann. Mat. Pura Appl. (4)*, 176:57–72 (1999), and its proof, and deduces via the measurable projection theorem that

$$\Omega \setminus \left\{\omega \in \Omega \;\middle|\; \bigcup_{t \ge T} \varphi(t, \vartheta_{-t}\omega) B \subseteq C_\varepsilon^\delta\right\} \in \overline{\mathcal{F}}.$$

### Discrepancy Description

While $\{(x, \omega) \mid x \in \Omega_B(\omega)\} \in \mathcal{B}(E) \otimes \overline{\mathcal{F}}$ holds (`remark1_omegaLimit_swap_graph_measurable`), the unclosed pullback tail $\mathrm{Tail}_B(T, \omega) := \bigcup_{t \ge T} \varphi(t, \vartheta_{-t}\omega) B$ need not have $(\mathcal{B}(E) \otimes \overline{\mathcal{F}})$-measurable graph in $E \times \Omega$ under the paper's standing assumptions ($E$ Polish, $(\Omega, \mathcal{F}, \vartheta, P)$ a metric dynamical system, $\varphi$ a continuous RDS, $B \subseteq E$ bounded and closed, $T \ge 0$). Taking the uncountable union over $t \ge T$ and continuous image over $B$ can produce an analytic (Suslin) set that is not Borel, even when $\Omega$ is a singleton.

In the cited paper of Crauel (1999, Lemma 3.5), the corresponding graph-measurability statement applies to closed-valued random sets, so taking the spatial closure $\overline{\bigcup_{t \ge T} \varphi(t, \vartheta_{-t}\omega) B}$ yields the intended $(\mathcal{B}(E) \otimes \overline{\mathcal{F}})$-measurability. Moreover, because the closed $\delta$-neighborhood $C_\varepsilon^\delta$ is closed, $\bigcup_{t \ge T} \varphi(t, \vartheta_{-t}\omega) B \subseteq C_\varepsilon^\delta$ holds if and only if $\overline{\bigcup_{t \ge T} \varphi(t, \vartheta_{-t}\omega) B} \subseteq C_\varepsilon^\delta$, so the final measurable-projection conclusion $\{\omega \mid \bigcup_{t \ge T} \varphi(t, \vartheta_{-t}\omega) B \subseteq C_\varepsilon^\delta\} \in \overline{\mathcal{F}}$ of Remark 1 remains completely valid.

### Formal Counterexample (`Papers/arxiv_2309_00571/Criteria.lean`)

- `Papers.arxiv_2309_00571.remark1_unclosed_pullbackTail_counterexample` and `Papers.arxiv_2309_00571.not_remark1_unclosed_pullbackTail_measurable` construct an explicit counterexample satisfying every standing and local hypothesis:
  - State space: the separable real Hilbert space $E = \ell^2(\mathbb{N}) \times \ell^2(\mathbb{N})$ equipped with its Borel $\sigma$-algebra (a Polish metric space).
  - Base metric dynamical system: the one-point probability space $\Omega = \mathrm{Unit}$ with $P = \delta_{()}$ and trivial shift $\vartheta_t(\omega) = \omega$.
  - Continuous RDS: the deterministic radial contraction
    $$\varphi(t, \omega, (v, w)) = (\mathrm{radialDecay}(t, v), w), \qquad \mathrm{radialDecay}(t, v) := \begin{cases} \frac{\|v\| - t}{\|v\|} v, & t < \|v\|, \\ 0, & \|v\| \le t, \end{cases}$$
    which satisfies $\varphi(0, \omega, p) = p$, the cocycle law $\varphi(t + s) = \varphi(t) \circ \varphi(s)$ for $t, s \ge 0$, and joint continuity on $[0, \infty) \times E$.
  - Bounded closed set $B \subseteq E$: using a closed embedding $\mathrm{baireToL2} : \mathbb{N}^{\mathbb{N}} \hookrightarrow \ell^2(\mathbb{N})$ with image inside the ball of radius $1/2$, take $B := (\mathrm{baireToL2} \times \mathrm{baireToL2})(F')$ where $F' \subseteq \mathbb{N}^{\mathbb{N}} \times \mathbb{N}^{\mathbb{N}}$ is a closed set whose second-coordinate projection is an analytic non-Borel set $A \subseteq \mathbb{N}^{\mathbb{N}}$.
  - Result: for every $T \ge 0$, a point $(0, \mathrm{baireToL2}(\gamma))$ belongs to $\mathrm{Tail}_B(T, ())$ if and only if $\gamma \in A$. Pulling back along the continuous map $\gamma \mapsto ((0, \mathrm{baireToL2}(\gamma)), ())$ shows that $\{(x, \omega) \mid x \in \mathrm{Tail}_B(T, \omega)\} \notin \mathcal{B}(E) \otimes \overline{\mathcal{F}}$ for all $T \ge 0$ (and in particular for $T = 1 > 0$).

### Repaired Formulation (`Papers/arxiv_2309_00571/Criteria.lean`)

- `Papers.arxiv_2309_00571.remark1_closure_pullbackTail_swap_graph_measurable`: proves $\{(x, \omega) \mid x \in \overline{\mathrm{Tail}_B(T, \omega)}\} \in \mathcal{B}(E) \otimes \overline{\mathcal{F}}$ for every Suslin (in particular bounded closed) subset $B \subseteq E$ and $T \ge 0$.
- `Papers.arxiv_2309_00571.remark1_pullbackTail_subset_nullMeasurable` and `Papers.arxiv_2309_00571.remark1_repaired`: establish the full repaired Remark 1 package combining closure-tail graph measurability, $\Omega$-limit graph measurability, the closed-tail complement-projection identity, and $\{\omega \mid \mathrm{Tail}_B(T, \omega) \subseteq C^\delta\} \in \overline{\mathcal{F}}$.
