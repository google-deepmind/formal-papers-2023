# On Set-Convergence Statistically Modulated (`arXiv:2307.02221`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the paper *On set-convergence statistically modulated* by María del Pilar
Romero de la Rosa (`arXiv:2307.02221`), inside `namespace Papers.arxiv_2307_02221`.

## Formalization Notes

Source: María del Pilar Romero de la Rosa, *On set-convergence statistically modulated*,
`arXiv:2307.02221` (`main.tex`).

The notes below record verified statement discrepancies encountered while formalizing the compiled
LaTeX source of `arXiv:2307.02221` in Lean 4, together with explicit counterexamples on genuine
metric spaces and repaired Lean theorems proving the sharp corrected statements.

### 1. Discrete metric spaces in the Section 2 and Section 3 Tauberian converses

* **Source locations**: Section 2 (`main.tex` lines 347–370) and Section 3 (`main.tex` lines
  527–553).
* **Note**:
  * In Section 2 (`main.tex` line 348), the converse states unconditionally: *"Assume that
    $WN^f = WS^f \cap WI$ then $f$ is compatible."* The proof (lines 351–369) takes sets
    $B_\ell = \{r_k\}$ at decreasing radii $r_k \downarrow 0$ around a base point $x_0 = 0$ in
    $\mathbb{R}$ (or $\mathbb{C}$), implicitly using that $x_0$ is not an isolated point of $X$.
  * In Section 3 (`main.tex` lines 527–530), the lacunary converse states unconditionally: *"Let
    $\theta = (k_t)_t$ be a lacunary sequence. Assume that for some modulus function $f$,
    $WS_\theta^f \cap WI_\theta \subset WN_\theta^f$ then $f$ is $\theta$-compatible."* Its proof
    (lines 531–553) again constructs sets $\{\varepsilon_k\}$ with $\varepsilon_k \downarrow 0$
    in $\mathbb{R}$.
  * Over an arbitrary nontrivial discrete metric space $X$ with finitely many points—or any
    metric space without accumulation points whose pairwise distances are separated from $0$—every
    difference $|d(x, A_k) - d(x, L)|$ is discrete, so $WS^f \cap WI \subseteq WN^f$ and
    $WS_\theta^f \cap WI_\theta \subseteq WN_\theta^f$ can hold even for non-compatible and
    non-$\theta$-compatible unbounded modulus functions such as $f(x) = \log(1 + x)$.
  * Note also that in Section 2 (`main.tex` line 348), bounded modulus functions such as
    $f(x) = x / (1 + x)$ can force $WS^f$ to coincide with classical convergence on indices $\ge 1$,
    so unboundedness of $f$ (`Filter.IsUnboundedModulus f`, assumed in Section 1 on `main.tex`
    line 141) is likewise required in the converse.
* **Lean counterexamples**:
  * On the nontrivial discrete Euclidean subspace `TwoPointReal` ($\{0, 1\} \subseteq \mathbb{R}$,
    with `instNontrivialTwoPointReal` and `not_accPt_twoPointReal` in `WijsmanDistance.lean`),
    all point-to-set distance differences belong to $\{0, 1\}$. Consequently:
    * `counterexample_twoPointReal_modulusCesaro_eq_inter` (`WijsmanUniformIntegrability.lean`)
      shows that `Filter.logOneAddModulus` ($x \mapsto \log(1 + x)$) is an unbounded modulus
      function satisfying `WN^f = WS^f ∩ WI` on `TwoPointReal` while failing compatibility.
    * `wijsmanModulusCesaroClass_boundedFracModulus_eq_inter` (`WijsmanUniformIntegrability.lean`)
      shows that for the bounded modulus `Filter.boundedFracModulus` ($x \mapsto x/(1 + x)$),
      `WN^f = WS^f ∩ WI` holds on every pseudometric space (including $\mathbb{R}$), confirming
      necessity of the unboundedness standing assumption.
    * `counterexample_twoPointReal_lacunary_inter_subset_cesaro` (`LacunaryComparison.lean`) shows
      that for `θ = powTwoLacunary` and `f = Filter.logOneAddModulus`, both
      `WS_θ^f ∩ WI_θ ⊆ WN_θ^f` and `WS_θ^f ∩ WI_θ^norm ⊆ WN_θ^f` hold on `TwoPointReal` while
      `f` fails $\theta$-compatibility.
* **Amended Lean theorems**:
  * Requiring the underlying metric space $X$ to admit at least one non-isolated accumulation point
    `∃ x₀ : X, AccPt x₀ (Filter.principal Set.univ)` yields the full converses:
    * `isCompatibleModulus_of_wijsmanModulusCesaroClass_eq_inter`
      (`WijsmanUniformIntegrability.lean`), with unconditional specializations to $\mathbb{R}$ and
      $\mathbb{C}$.
    * `isLacunaryCompatibleModulus_of_stat_inter_ui_subset_cesaro` and
      `isLacunaryCompatibleModulus_of_stat_inter_normUI_subset_cesaro` (`WijsmanLacunary.lean`),
      with unconditional specializations to $\mathbb{R}$ and $\mathbb{C}$ (and for any nontrivial
      real normed space by combining `accPt_zero_of_normedSpace` in `WijsmanDistance.lean` with
      `isLacunaryCompatibleModulus_of_stat_inter_ui_subset_cesaro`; no standalone `_normedSpace`
      wrapper theorem is declared).

### 2. Missing $1/h_t$ block-length normalization in the definition of $WI_\theta$

* **Source location**: Section 3 (`main.tex` line 497).
* **Note**:
  * On `main.tex` line 497, $\theta$-lacunary uniform integrability is written without dividing the
    block tail sum by the block length $h_t$:
    $$\lim_{M \to \infty} \sup_t \sum_{k \in I_t,\, \|x_k\| \ge M} \|x_k\| = 0.$$
  * Under this unnormalized definition (`IsLacunaryUniformlyIntegrable` / `IsWijsmanLacunaryUI`,
    class `WI_θ`), boundedness still implies $WI_\theta$ (`IsWijsmanBounded.isWijsmanLacunaryUI`)
    and $WS_\theta^f \cap WI_\theta \subseteq WN_\theta^f$ still holds for $\theta$-compatible $f$
    (`IsLacunaryCompatibleModulus.isWijsmanLacunaryModulusCesaroConv_of_statConv_of_ui`),
    because the unnormalized condition is strictly stronger than the $1/h_t$-normalized condition.
  * However, the reverse inclusion $WN_\theta \subseteq WI_\theta$ fails: an unbounded sequence
    with a single slowly growing spike per dyadic block can belong to $WN_\theta$ while its
    unnormalized block tail sum grows unboundedly.
* **Lean counterexample**:
  * `unboundedLacunarySpikeSeq` (`LacunaryComparison.lean`) places $\{t\}$ at
    $n = \theta_{t+1} = 2^{t+1}$ for $t \ge 1$ and $\{0\}$ elsewhere on $\mathbb{R}$.
  * `isWijsmanLacunaryCesaroConv_unboundedLacunarySpikeSeq` shows it lies in `WN_{powTwoLacunary}`
    (and hence in the block-normalized class `WI_{powTwoLacunary}^norm`), while
    `not_isWijsmanLacunaryUI_unboundedLacunarySpikeSeq` shows it fails unnormalized `WI_θ`,
    yielding `not_wijsmanLacunaryCesaroClass_subset_uiClass` ($WN_\theta \nsubseteq WI_\theta$) and
    `wijsmanLacunaryUIClass_ssubset_normUIClass` ($WI_\theta \subsetneq WI_\theta^{\mathrm{norm}}$).
* **Amended Lean formulation**:
  * Introducing the $1/h_t$-normalized predicate `IsNormLacunaryUniformlyIntegrable` /
    `IsWijsmanNormLacunaryUI` (`WI_θ^norm`, `LacunarySummability.lean` and `WijsmanLacunary.lean`)
    restores both inclusions for every lacunary sequence $\theta$:
    * `IsWijsmanLacunaryModulusCesaroConv.isWijsmanNormLacunaryUI`
      ($WN_\theta^f \subseteq WI_\theta^{\mathrm{norm}}$) and
      `wijsmanLacunaryModulusCesaroClass_subset_inter_normUI` (`WijsmanLacunary.lean`).
    * `IsLacunaryCompatibleModulus.wijsmanLacunaryModulusCesaroClass_eq_inter_normUI`
      ($WN_\theta^f = WS_\theta^f \cap WI_\theta^{\mathrm{norm}}$ for $\theta$-compatible $f$,
      `WijsmanLacunary.lean`).

### 3. $WI \subseteq WI_\theta$ and prefix-to-step condition for $WI \subseteq WI_\theta^{\mathrm{norm}}$

* **Source location**: Section 3 (`main.tex` line 506, and proof step on line 522).
* **Note**:
  * On `main.tex` line 506, it is claimed that every Wijsman uniformly integrable sequence is
    Wijsman $\theta$-lacunary uniformly integrable ($WI \subseteq WI_\theta$). On `main.tex` line
    522, the proof of $WS_\theta^f \cap WI_\theta \subseteq WN_\theta^f$ refers directly to uniform
    integrability of $(d(x, A_n))_n$.
  * For the literal unnormalized class `WI_θ`, $WI \subseteq WI_\theta$ fails even on the dyadic
    lacunary sequence `powTwoLacunary` ($\theta_0 = 0$, $\theta_t = 2^t$ for $t \ge 1$).
  * Even for the block-length-normalized class `WI_θ^norm`, the inclusion
    $WI \subseteq WI_\theta^{\mathrm{norm}}$ does **not** hold for every lacunary sequence:
    whenever $h_t / \theta_{t+1} \to 0$ (as for $\theta_r = r^2$, where $h_t = 2t + 1$ and
    $\theta_{t+1} = (t+1)^2$), a sparse unbounded sequence in $WI$ can concentrate its tail mass on
    one block $I_t$ with normalized average $\gg 1$.
* **Lean counterexamples**:
  * `lacunarySpikeSetSeq` (`WijsmanLacunary.lean`) places $\{2^m\}$ at $k = \theta_{2m+1} = 2^{2m+1}$
    and $\{0\}$ elsewhere on $\mathbb{R}$. `isWijsmanUniformlyIntegrable_lacunarySpikeSetSeq` proves
    it lies in $WI$, while `not_isWijsmanLacunaryUI_lacunarySpikeSetSeq` proves it fails literal
    `WI_{powTwoLacunary}` (`not_wijsmanUI_subset_wijsmanLacunaryUI_powTwoLacunary`).
  * `dyadicSpikeSetSeq` (`WijsmanUniformIntegrability.lean`, proved to lie in $WI$ via
    `isWijsmanUniformlyIntegrable_dyadicSpikeSetSeq`) places $\{2^m\}$ at $k = 4^m$ and $\{0\}$
    elsewhere. Because $4^m = (2^m)^2 = \mathrm{sqLacunary}(2^m)$ lies in block $t = 2^m - 1$ of
    `sqLacunary` where $h_t = 2 \cdot 2^m - 1 < 2 \cdot 2^m$,
    `not_isWijsmanNormLacunaryUI_sqLacunary_dyadicSpikeSetSeq` (`LacunaryComparison.lean`) proves
    it fails `WI_{sqLacunary}^norm` (`not_wijsmanUI_subset_wijsmanNormLacunaryUI_sqLacunary`).
* **Amended Lean theorems**:
  * `isWijsmanNormLacunaryUI_of_isWijsmanUniformlyIntegrable_of_le_mul_step`
    (`LacunaryComparison.lean`) proves $WI \subseteq WI_\theta^{\mathrm{norm}}$ under the sharp
    sufficient condition $\exists C > 0,\, \forall^\infty t,\, \theta_{t+1} \le C h_t$.
  * `wijsmanUIClass_subset_normLacunaryUIClass_powTwoLacunary` (`LacunaryComparison.lean`)
    instantiates this criterion for $\theta_r = 2^r$.

### 4. Typographical conclusion slip in the Section 3 Cesàro theorem

* **Source location**: Section 3 (`main.tex` line 421, proof on line 426).
* **Note**:
  * Part (a) of the theorem at `main.tex` lines 418–424 states: *"For any modulus function $f$, if
    $(A_n)_n$ is Wijsman $\theta$-lacunary $f$-strong Cesàro convergent to $A$ then $(A_n)_n$ also
    converges Wijsman $\theta$-lacunary statistical convergent to $A$."*
  * The proof on `main.tex` line 426 establishes the stronger classical Cesàro conclusion (*"is
    $\theta$-lacunary strong Cesàro convergent to $d(x, A)$"*), matching the companion equivalence in
    part (b) (`WN_θ^f ⊆ WN_θ` and, when compatible, `WN_θ = WN_θ^f`).
* **Formalization resolution**:
  * Both implications hold mathematically and are formalized cleanly in `WijsmanLacunary.lean`:
    `IsWijsmanLacunaryModulusCesaroConv.isWijsmanLacunaryCesaroConv` ($WN_\theta^f \subseteq WN_\theta$)
    and `IsWijsmanLacunaryModulusCesaroConv.isWijsmanLacunaryStatConv` ($WN_\theta^f \subseteq WS_\theta$).

## Source & Attribution

- **Title**: *On set-convergence statistically modulated*
- **Author(s)**: Maria del Pilar Romero de la Rosa
- **Copyright**: Copyright © 2023 Maria del Pilar Romero de la Rosa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.02221 (`arXiv:2307.02221v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every formalizable definition, example, theorem, and repaired converse in Sections 1–3 of
`main.tex` (`arXiv:2307.02221`, submitted 2023-07-05) is formalized
and proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero
`sorry`s and no custom axioms or external-theorem parameters.

* Hyperspace carrier: `TopologicalSpace.NonemptyCloseds X` ($\mathrm{CL}(X)$) with point-to-set
  distance `Metric.infDist x (A : Set X)`.
* Scalar summability & modulus infrastructure: `Filter.IsModulusFunction`, `Filter.IsUnboundedModulus`,
  `Filter.HasModulusDensity`, and `Real.lambertW` / `lambertWModulus` / `genLambertModulus`.
* Standard non-degeneracy hypothesis: Theorems 2.4, 2.7, and 3.4 (which generalize the paper's
  proofs on $\mathbb{C}$ or $\mathbb{R}$ to arbitrary metric spaces) carry the standard
  `[Nontrivial X]` hypothesis, since on a one-point space $\mathrm{CL}(X)$ is a singleton and the
  class equalities hold trivially for every modulus; unconditional specializations to $\mathbb{R}$
  and $\mathbb{C}$ are also provided.
* Four statement discrepancies in the compiled preprint—the need for a non-isolated point (and
  modulus unboundedness) in the Section 2 and Section 3 Tauberian converses, the missing $1/h_t$
  normalization in the literal formula for $WI_\theta$, the failure of $WI \subseteq WI_\theta$ and
  the $\theta_{t+1} \le C h_t$ criterion for $WI \subseteq WI_\theta^{\mathrm{norm}}$, and the Section 3
  Cesàro conclusion typo—are formalized with explicit counterexamples and proved repairs; see
  `## Formalization Notes`.

## Module Structure & Source Correspondence

| Module | Contents & Source Sections | Key Declarations |
|:--- |:--- |:--- |
| [`WijsmanDistance.lean`](Papers/arxiv_2307_02221/WijsmanDistance.lean) | Hyperspace $\mathrm{CL}(X)$, `Metric.infDist` API, classical Wijsman convergence, Wijsman boundedness, accumulation-point sequences, two-point discrete space `TwoPointReal` (Sections 1–3) | `IsWijsmanConv`, `IsWijsmanBounded`, `twoPointSetSeq`, `blockSingletonSeq`, `exists_seq_dist_pos_strictAnti_tendsto_zero`, `TwoPointReal`, `not_accPt_twoPointReal` |
| [`ModulusCompatibility.lean`](Papers/arxiv_2307_02221/ModulusCompatibility.lean) | Compatible modulus functions (`IsCompatibleModulus`), all Remark benchmarks, scalar modulated statistical/Cesàro summability, and uniform integrability (Sections 1–2) | `modulusPhi`, `IsCompatibleModulus`, `rpowAddModulus`, `rpowAddLogModulus`, `addBoundedFracModulus`, `genLambertModulus`, `lambertWModulus`, `IsModulusStatConv`, `IsStrongCesaroConv`, `IsModulusCesaroConv`, `IsUniformlyIntegrable` |
| [`LacunarySummability.lean`](Papers/arxiv_2307_02221/LacunarySummability.lean) | Lacunary sequences (`IsLacunarySeq`), blocks `lacunaryBlock`, $\theta$-compatibility (`IsLacunaryCompatibleModulus`), $(\theta,f)$-density, scalar lacunary Tauberian theorems & UI (Section 3) | `IsLacunarySeq`, `powTwoLacunary`, `powTwoSqLacunary`, `sqLacunary`, `lacunaryModulusPhi`, `IsLacunaryCompatibleModulus`, `HasLacunaryModulusDensity`, `IsLacunaryModulusStatConv`, `IsLacunaryModulusCesaroConv`, `IsLacunaryUniformlyIntegrable`, `IsNormLacunaryUniformlyIntegrable` |
| [`WijsmanConvergence.lean`](Papers/arxiv_2307_02221/WijsmanConvergence.lean) | Wijsman statistical (`WS`, `WS^f`) and strong Cesàro (`WN`, `WN^f`) convergence, uniqueness, $WS = WS^f \iff f$ compatible and $WN = WN^f \iff f$ compatible (Section 2) | `IsWijsmanStatConv`, `IsWijsmanModulusStatConv`, `IsWijsmanCesaroConv`, `IsWijsmanModulusCesaroConv`, `wijsmanStatClass_eq_iff_isCompatibleModulus`, `wijsmanCesaroClass_eq_iff_isCompatibleModulus` |
| [`WijsmanUniformIntegrability.lean`](Papers/arxiv_2307_02221/WijsmanUniformIntegrability.lean) | Wijsman uniform integrability (`WI`), $WN^f = WS^f \cap WI$, repaired converse under `AccPt`, `TwoPointReal` & bounded-modulus counterexamples, unbounded `WI` witness (Section 2) | `IsWijsmanUniformlyIntegrable`, `IsCompatibleModulus.wijsmanModulusCesaroClass_eq_inter`, `isCompatibleModulus_of_wijsmanModulusCesaroClass_eq_inter`, `counterexample_twoPointReal_modulusCesaro_eq_inter`, `dyadicSpikeSetSeq`, `witness_unbounded_wijsmanUI_dyadicSpikeSetSeq` |
| [`WijsmanLacunary.lean`](Papers/arxiv_2307_02221/WijsmanLacunary.lean) | Wijsman $\theta$-lacunary convergence (`WS_θ`, `WS_θ^f`, `WN_θ`, `WN_θ^f`, `WI_θ`, `WI_θ^norm`), equivalences, converses, Tauberian $WN_\theta^f = WS_\theta^f \cap WI_\theta^{\mathrm{norm}}$, and `WI ⊈ WI_θ` witness (Section 3) | `IsWijsmanLacunaryModulusStatConv`, `IsWijsmanLacunaryModulusCesaroConv`, `IsWijsmanLacunaryUI`, `IsWijsmanNormLacunaryUI`, `wijsmanLacunaryModulusStatClass_eq_iff_isLacunaryCompatibleModulus`, `wijsmanLacunaryModulusCesaroClass_eq_iff_isLacunaryCompatibleModulus`, `IsLacunaryCompatibleModulus.wijsmanLacunaryModulusCesaroClass_eq_inter_normUI`, `isLacunaryCompatibleModulus_of_stat_inter_ui_subset_cesaro`, `lacunarySpikeSetSeq` |
| [`LacunaryComparison.lean`](Papers/arxiv_2307_02221/LacunaryComparison.lean) | Criteria and counterexamples comparing `WI`, `WI_θ`, and `WI_θ^norm`, `TwoPointReal` lacunary converse counterexample, and concrete intended-domain witness (Section 3) | `isWijsmanNormLacunaryUI_of_isWijsmanUniformlyIntegrable_of_le_mul_step`, `wijsmanUIClass_subset_normLacunaryUIClass_powTwoLacunary`, `not_wijsmanUI_subset_wijsmanNormLacunaryUI_sqLacunary`, `unboundedLacunarySpikeSeq`, `wijsmanLacunaryUIClass_ssubset_normUIClass`, `counterexample_twoPointReal_lacunary_inter_subset_cesaro`, `powTwoLacunary_rpow_half_witness_real` |
| [`Papers/arxiv_2307_02221/`](Papers/arxiv_2307_02221/) | Public umbrella module re-exporting all seven submodules | Imports all seven submodules above |
