# On $\theta$-Hurewicz and $\alpha$-Hurewicz Topological Spaces (`arXiv:2307.00487v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *On $\theta$-Hurewicz and $\alpha$-Hurewicz Topological spaces* by Gaurav
Kumar, Sumit Mittal, and Brij K. Tyagi (`arXiv:2307.00487v1`), verified under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *On $\theta$-Hurewicz and $\alpha$-Hurewicz Topological spaces*
- **Author(s)**: Gaurav Kumar, Sumit Mittal, Brij K. Tyagi
- **Copyright**: Copyright © 2023 Gaurav Kumar, Sumit Mittal, Brij K. Tyagi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.00487 (`arXiv:2307.00487v1`); arXiv math.GN (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, examples, lemmas, propositions, theorems, and corollaries of `arXiv:2307.00487v1`
are formalized in `namespace Papers.arxiv_2307_00487` on canonical `Mathlib` and `PaperLib`
carriers (`TopologicalSpace`, `IsOpen`, `IsClosed`, `IsClopen`, `TopologicalSpace.IsThetaOpen`,
`TopologicalSpace.IsAlphaOpen`, `TopologicalSpace.IsSemiOpen`, `TopologicalSpace.semiClosure`,
`TopologicalSpace.thetaClosure`, `TopologicalSpace.thetaTopology`,
`TopologicalSpace.IsSemiregularSpace`, `TopologicalSpace.SorgenfreyLine`,
`TopologicalSpace.cocountableTopology`, `TopologicalSpace.particularPoint`,
`TopologicalSpace.FirstUncountableOrdinal`, `Topology.HasUnionFinSelection`,
`Topology.HasFinSelection`, `Topology.properCoversIn`, `Topology.omegaCoversIn`,
`Topology.gammaCoversIn`, `Topology.luzinSeq`, `Topology.IsEventuallyBoundedSeq`,
`Topology.IsDominatingSeq`, `Cardinal.boundingNumber`, `Cardinal.dominatingNumber`, and
`StoneCech`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Four
mathematical discrepancies identified in Section 2 of the compiled preprint (Example 2.8,
Corollary 2.9 and the $S$-paracompact/$\beta D$ remark, Theorem 2.10, and Theorem 2.13 /
Corollary 2.14) are formally analyzed with verified counterexamples and sharp repairs under
`## Formalization Notes` below.

## Module Map

- `Papers/arxiv_2307_00487/Defs.lean`: Section 1 and Section 2 foundational definitions, generalized
  openness hierarchy, Njåstad's $\alpha$-topology $\tau_\alpha$, $\alpha$-compactness and
  $\theta$-compactness, Dorsett semi-regularity and Lemma 1.1, Hurewicz covering
  variants and implications, $\sigma$-compactness and Lindelöf properties, Theorem 2.1 on countable spaces, Theorem 2.5 on almost Hurewicz spaces, canonical
  `Topology.HasUnionFinSelection` and sequential $U_{\mathrm{fin}}(\mathcal{A}, \mathcal{B})$
  characterizations, and Section 3 generalized continuity and openness predicates.
- `Papers/arxiv_2307_00487/Counterexamples.lean`: Section 2 separating examples (Examples 2.2, 2.3,
  and 2.4) across cocountable spaces, discrete $\mathbb{N}$, Euclidean $\mathbb{R}$, the Sorgenfrey
  line, three-set topologies $\tau = \{\emptyset, A, X\}$, and uncountable particular point spaces.
- `Papers/arxiv_2307_00487/ExtremallyDisconnected.lean`: Section 2 extremal disconnectedness and
  semi-regularity (Theorem 2.6 `\label{XVB}`, Examples 2.7 and 2.8, Corollary 2.9 `\label{AZ}`,
  $S$-paracompactness, and Stone--Čech compactifications of discrete spaces, including the
  `StoneCech ℕ` and `ℕ ⊕ ℝ` counterexamples to Corollary 2.9 and lines 197--201).
- `Papers/arxiv_2307_00487/OmegaSelection.lean`: Section 2 $\theta$-$\omega$-cover and
  $\alpha$-$\omega$-cover selection principles and finite powers (Theorem 2.10 `\label{AD}`,
  Theorem 2.11 `\label{BC}`, Lemma 2.12 `\label{ZA}`, Theorem 2.13 `\label{AG}`, and Corollary 2.14
  `\label{BHO}`).
- `Papers/arxiv_2307_00487/SubspacesAndMappings.lean`: Section 3 preservation under subspaces and
  mappings (Example 3.1 `\label{MC}` and Remark on Fort's space, Proposition 3.2 `\label{IL}` on
  clopen subspaces, Proposition 3.3 `\label{PPP}` and Example 3.4 over $\omega_1$, Theorems
  3.5--3.10 and Corollaries 3.7 and 3.10 on images under generalized continuous maps, and Theorem
  3.11 on strongly $\alpha$-open bijections).
- `Papers/arxiv_2307_00487/BaireCharacterizations.lean`: Section 4 characterizations in
  $\omega^\omega = \mathbb{N} \to \mathbb{N}$ and via the bounding number $\mathfrak{b}$ (Theorem
  4.1 `\label{CD1}`, Corollaries 4.2--4.5, Theorem 4.6, Corollaries 4.7--4.10, Theorem 4.11
  `\label{AB}`, Theorem 4.12, and Corollaries 4.13 and 4.14).
- `Papers/arxiv_2307_00487/MengerCounterexample.lean`: Formal counterexamples for Section 2:
  Chaber--Pol ZFC counterexample to the literal printed statement of Theorem 2.10 on
  a nonempty regular second-countable subspace $X \subseteq (\mathbb{N} \to \mathrm{Bool})$, and
  counterexample to the literal printed statement of Corollary 2.14 on a dense
  extremally disconnected subspace of `StoneCech ℕ` under $\mathfrak{b} < \mathfrak{d}$.
- `Papers/arxiv_2307_00487/Theorem213Counterexample.lean`: Formal Sierpiński-pair counterexample to
  the literal printed statement of Theorem 2.13 (and Corollary 2.14 `\label{BHO}`)
  on a dense extremally disconnected subspace of `StoneCech ℕ` under the Continuum Hypothesis
  (`Cardinal.ContinuumHypothesis`), proving that finite productivity of
  $U_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\Omega)$ on extremally disconnected
  spaces is unprovable in ZFC.
- `Papers/arxiv_2307_00487/`: Top-level umbrella re-exporting all eight modules.

## Formalization Notes

The following four mathematical discrepancies in the compiled preprint
`ON_theta-HUREWICZ_AND_alpha-HUREWICZ_TOPOLOGICAL_SPACES.tex`
(`arXiv:2307.00487v1`) are addressed with formal counterexamples and sharp repairs under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Section 2, Example 2.8 (`ON_theta-HUREWICZ_AND_alpha-HUREWICZ_TOPOLOGICAL_SPACES.tex:182-184`, `arXiv:2307.00487v1`)

- **Compiled statement**: Example 2.8 states that an uncountable set $X$ with the cofinite topology
  (`CofiniteTopology X`) is an extremally disconnected mildly Hurewicz space that fails the
  semi-Hurewicz property because $\{X \setminus \{x\} : x \in X\}$ has no countable subcover.
- **Observation**: In `CofiniteTopology X`, every nonempty open set has finite complement, so every
  superset of a nonempty open set is open. Since a semi-open set $A$ satisfies
  $A \subseteq \overline{\mathrm{int}(A)}$, either $A = \emptyset$ or $\mathrm{int}(A)$ is
  nonempty, hence $A$ is open. Thus every semi-open set in `CofiniteTopology X` is open, and since
  `CofiniteTopology X` is compact, it is $\alpha$-compact and semi-Hurewicz for every type $X$ (and
  any two distinct points $x_1 \neq x_2$ yield a two-element subcover
  $\{X \setminus \{x_1\}, X \setminus \{x_2\}\}$).
- **Formalized disproof and sharp repair**:
  - `Papers.arxiv_2307_00487.isSemiOpen_cofiniteTopology_iff_isOpen`,
    `Papers.arxiv_2307_00487.compactSpace_cofiniteTopology`,
    `Papers.arxiv_2307_00487.isAlphaCompactSpace_cofiniteTopology`, and
    `Papers.arxiv_2307_00487.isSemiHurewiczSpace_cofiniteTopology` (in
    `ExtremallyDisconnected.lean`) prove that `CofiniteTopology X` is compact, $\alpha$-compact,
    and semi-Hurewicz for every type $X$.
  - `Papers.arxiv_2307_00487.extremallyDisconnected_threeSetTopology`,
    `Papers.arxiv_2307_00487.isMildlyHurewiczSpace_threeSetTopology`,
    `Papers.arxiv_2307_00487.not_isDorsettSemiregularSpace_threeSetTopology`, and
    `Papers.arxiv_2307_00487.not_isSemiHurewiczSpace_threeSetTopology` (in
    `Counterexamples.lean` and `ExtremallyDisconnected.lean`) establish the intended separation on
    an uncountable type $X$ with $\tau = \{\emptyset, \{p\}, X\}$ (`threeSetTopology {p}`): this
    space is extremally disconnected and mildly Hurewicz, fails Dorsett semi-regularity, and is not
    semi-Hurewicz.

### 2. Section 2, Corollary 2.9 and $S$-Paracompact / $\beta D$ Remark (`ON_theta-HUREWICZ_AND_alpha-HUREWICZ_TOPOLOGICAL_SPACES.tex:184-201`, `arXiv:2307.00487v1`)

- **Compiled statement**: Citing Porter and Woods (*Extensions and Absolutes of Hausdorff Spaces*,
  Theorem 6.4), Corollary 2.9 concludes from Theorem 2.6 that for every extremally
  disconnected, zero-dimensional space $X$, all seven properties (1) semi-Hurewicz, (2)
  $\alpha$-Hurewicz, (3) Hurewicz, (4) nearly Hurewicz, (5) almost Hurewicz, (6) $\theta$-Hurewicz,
  and (7) mildly Hurewicz are equivalent. Lines 197--201 further claim that every $S$-paracompact
  Hausdorff space—and in particular $\beta D$ for discrete $D$—is semi-regular in the sense of
  Theorem 2.6 and satisfies the full seven-way equivalence.
- **Observation**: Section 1 (lines 94--99) defines semi-regularity in the sense of Dorsett (1982)
  (`IsDorsettSemiregularSpace`, separating points from semi-closed sets by disjoint semi-open
  sets), whereas Porter--Woods Theorem 6.4 and Al-zoubi's $S$-paracompactness theorem use Stone's
  semiregularity (`IsSemiregularSpace`, having a basis of regular-open sets). On extremally
  disconnected spaces, `ZeroDimensionalSpace X ↔ IsSemiregularSpace X` holds and conditions
  (3)--(7) are equivalent while `(1) ↔ (2)` holds, but an extremally disconnected zero-dimensional
  (even compact Hausdorff $S$-paracompact) space need not be Dorsett semi-regular, and (3)--(7) do
  not imply (1) or (2).
- **Formalized counterexamples and sharp repairs** (in `ExtremallyDisconnected.lean`):
  - `Papers.arxiv_2307_00487.not_isAlphaHurewiczSpace_stoneCech_nat`,
    `Papers.arxiv_2307_00487.not_isSemiHurewiczSpace_stoneCech_nat`,
    `Papers.arxiv_2307_00487.not_isDorsettSemiregularSpace_stoneCech_nat`, and
    `Papers.arxiv_2307_00487.stoneCech_nat_counterexample_corollary2_9_and_sParacompact` prove
    that `StoneCech ℕ` ($\beta\mathbb{N}$) is extremally disconnected, compact, Hausdorff,
    $S$-paracompact, Stone semiregular, zero-dimensional, and Hurewicz (hence satisfies (3)--(7)),
    yet is neither Dorsett semi-regular nor $\alpha$-Hurewicz nor semi-Hurewicz.
  - `Papers.arxiv_2307_00487.exists_extremallyDisconnected_zeroDimensional_not_isAlphaHurewicz`
    provides an additional counterexample on `(ℕ ⊕ ℝ, ultrafilterSumTopology p)`.
  - `Papers.arxiv_2307_00487.zeroDimensionalSpace_iff_isSemiregularSpace_of_extremallyDisconnected`,
    `Papers.arxiv_2307_00487.IsSParacompactSpace.isSemiregularSpace`,
    `Papers.arxiv_2307_00487.isHurewiczSpace_tfae_of_zeroDimensionalSpace`,
    `Papers.arxiv_2307_00487.isHurewiczSpace_tfae_of_extremallyDisconnected_isSParacompactSpace`,
    `Papers.arxiv_2307_00487.isSemiHurewiczSpace_iff_isAlphaHurewiczSpace_of_extremallyDisconnected`,
    `Papers.arxiv_2307_00487.stoneCech_extremallyDisconnected_isSParacompact_isHurewicz`, and
    `Papers.arxiv_2307_00487.isSemiHurewiczSpace_tfae_of_extremallyDisconnected_isDorsettSemiregularSpace`
    establish all sound equivalences and sharp repairs.

### 3. Section 2, Theorem 2.10 and $\alpha$-Analogue (`ON_theta-HUREWICZ_AND_alpha-HUREWICZ_TOPOLOGICAL_SPACES.tex:206-221`, `arXiv:2307.00487v1`)

- **Compiled statement**: Theorem 2.10 states that $X$ has the $\theta$-Hurewicz
  property if and only if $X$ satisfies
  $U_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\mathcal{O})$, and lines 220--221 state
  the corresponding equivalence for $\alpha$-Hurewicz spaces.
- **Observation**: The printed target $U_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\mathcal{O})$
  only requires the union of the selected finite subfamilies to cover $X$ ($\theta$-Menger),
  whereas line 218 of the paper's proof explicitly invokes the $\theta$-$\Gamma$ condition that
  every $x \in X$ lies in $\bigcup \mathcal{C}_k$ for all but finitely many $k$. On regular spaces
  (where $\theta$-open sets coincide with open sets), the literal `(2) → (1)` implication asserts
  that every Menger regular space is Hurewicz, which fails in ZFC by a construction of Chaber and
  Pol.
- **Formalized counterexample and sharp repairs**:
  - `Papers.arxiv_2307_00487.exists_thetaMenger_not_isThetaHurewiczSpace` (in
    `MengerCounterexample.lean`) constructs a nonempty regular second-countable subspace
    $X \subseteq (\mathbb{N} \to \mathrm{Bool})$ satisfying
    $U_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\mathcal{O})$ (in both canonical
    `Topology.HasUnionFinSelection` and sequential `HasUFinSelection` forms) that is not
    $\theta$-Hurewicz.
  - `Papers.arxiv_2307_00487.isThetaHurewiczSpace_iff_hasUnionFinSelection_thetaOmega_gamma`,
    `Papers.arxiv_2307_00487.isThetaHurewiczSpace_iff_hasUFinSelection_thetaOmega`,
    `Papers.arxiv_2307_00487.isAlphaHurewiczSpace_iff_hasUnionFinSelection_alphaOmega_gamma`,
    and `Papers.arxiv_2307_00487.isAlphaHurewiczSpace_iff_hasUFinSelection_alphaOmega` (in
    `OmegaSelection.lean`) prove the sharp repaired equivalences with $\theta$-$\Gamma$ and
    $\alpha$-$\Gamma$ targets matching line 218 of the proof, while
    `IsThetaHurewiczSpace.hasUnionFinSelection_thetaOmega_proper`,
    `IsThetaHurewiczSpace.hasUFinSelection_thetaOmega_openSeq`,
    `IsAlphaHurewiczSpace.hasUnionFinSelection_alphaOmega_proper`, and
    `IsAlphaHurewiczSpace.hasUFinSelection_alphaOmega_openSeq` record the valid forward
    implications `(1) → (2)`.

### 4. Section 2, Theorem 2.13 and Corollary 2.14 (`ON_theta-HUREWICZ_AND_alpha-HUREWICZ_TOPOLOGICAL_SPACES.tex:253-264`, `arXiv:2307.00487v1`)

- **Compiled statement**: Theorem 2.13 asserts that if an extremally disconnected
  space $X$ satisfies $U_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\Omega)$, then every
  finite power $X^n$ also satisfies $U_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\Omega)$;
  invoking Theorem 2.10, Theorem 2.11, and Theorem 2.13, Corollary 2.14 concludes
  that every finite power of an extremally disconnected space $X$ is $\theta$-Hurewicz if and only
  if $X$ satisfies $U_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\Omega)$.
- **Observation**: In the proof of Theorem 2.13 (lines 258--260), given finite subfamilies
  $\mathcal{C}_k \subseteq \mathcal{B}_k$ with $C^n \subseteq A_C \in \mathcal{A}_k$, knowing that
  a finite set $F \subseteq X$ is covered by $\bigcup \mathcal{C}_k$ does not imply
  $F^n \subseteq \bigcup_{C \in \mathcal{C}_k} C^n \subseteq \bigcup \mathcal{A}'_k$ (a finite
  subset $F$ must lie in a *single* member $C \in \mathcal{C}_k$). In fact, the literal printed
  statements of both Theorem 2.13 and Corollary 2.14 are unprovable
  in ZFC: under the Continuum Hypothesis (`Cardinal.ContinuumHypothesis`), there exists an
  extremally disconnected $\theta$-Hurewicz space $E$ (which therefore satisfies
  $U_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\Omega)$) whose square $E^2$ fails
  $U_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\Omega)$ (and is not $\theta$-Hurewicz),
  and under $\mathfrak{b} < \mathfrak{d}$ (noted as consistent with ZFC at line 364 of the
  preprint), there exists an extremally disconnected space satisfying
  $U_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\Omega)$ that is not even
  $\theta$-Hurewicz. For finite powers to be $\theta$-Hurewicz, the exact characterizing selection
  principle is `HasOmegaFinSelection IsThetaOpen` (for every sequence of $\theta$-$\omega$-covers
  $(\mathcal{A}_k)$, there exist finite $\mathcal{B}_k \subseteq \mathcal{A}_k$ such that every
  finite $F \subseteq X$ is contained in a single $B \in \mathcal{B}_k$ for all but finitely many
  $k$).
- **Formalized counterexamples and sharp repairs**:
  - `Papers.arxiv_2307_00487.exists_extremallyDisconnected_thetaOmegaUFin_not_sq_of_ch` (in
    `Theorem213Counterexample.lean`) constructs under `Cardinal.ContinuumHypothesis` (via a
    Sierpiński pair in $(\mathbb{N} \to \mathrm{Bool})$ lifted to a dense subspace
    $E \subseteq \mathrm{StoneCech}\ \mathbb{N}$) an extremally disconnected $\theta$-Hurewicz space
    $E$ satisfying $U_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\Omega)$ (in both
    canonical `Topology.HasUnionFinSelection` and sequential `HasUFinSelection` forms) whose square
    `Fin 2 → E` fails both forms, refuting literal Theorem 2.13 and Corollary 2.14 under CH.
  - `Papers.arxiv_2307_00487.exists_extremallyDisconnected_thetaOmegaUFin_not_isThetaHurewiczSpace_of_lt`
    (in `MengerCounterexample.lean`) proves under `Cardinal.boundingNumber < Cardinal.dominatingNumber`
    that a dense extremally disconnected subspace $E \subseteq \mathrm{StoneCech}\ \mathbb{N}$
    satisfies $U_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\Omega)$ (in both canonical
    and sequential forms) yet is not $\theta$-Hurewicz, refuting literal Corollary 2.14 under
    $\mathfrak{b} < \mathfrak{d}$.
  - `Papers.arxiv_2307_00487.exists_finset_union_pi_not_subset_iUnion_pi` (in
    `OmegaSelection.lean`) witnesses $(\bigcup \mathcal{C})^2 \not\subseteq \bigcup_{C \in \mathcal{C}} C^2$
    on a two-element family of subsets of `Bool`.
  - `Papers.arxiv_2307_00487.HasOmegaFinSelection.pi_of_extremallyDisconnected` and
    `Papers.arxiv_2307_00487.forall_pi_isThetaHurewiczSpace_iff_hasOmegaFinSelection` (in
    `OmegaSelection.lean`) prove the sharp repaired productivity theorem (Theorem 2.13) and
    finite-power $\theta$-Hurewicz characterization (Corollary 2.14) for
    `HasOmegaFinSelection IsThetaOpen`, while
    `Papers.arxiv_2307_00487.hasFinSelection_thetaOmega_pi_of_extremallyDisconnected` proves
    finite productivity of the single-set selection principle
    $S_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\Omega)$ (`Topology.HasFinSelection`),
    and Theorem 2.11 is proved for `HasOmegaFinSelection` as well as both canonical
    and sequential $U_{\mathrm{fin}}(\theta\text{-}\Omega, \theta\text{-}\Omega)$.
