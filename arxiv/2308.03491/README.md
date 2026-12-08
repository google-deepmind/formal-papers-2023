# $p$-Summing Bloch Mappings on the Complex Unit Disc

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of M. G. Cabrera-Padilla, A. Jiménez-Vargas, and D. Ruiz-Casternado,
*p-Summing Bloch mappings on the complex unit disc* (`arXiv:2308.03491v2`,
`main.tex`), verified under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`) strictly inside `namespace Papers.arxiv_2308_03491`
(with refutations and repairs documented in [Formalization Notes](#formalization-notes)).

## Source & Attribution

- **Title**: *p-Summing Bloch mappings on the complex unit disc*
- **Author(s)**: M. G. Cabrera-Padilla, A. Jiménez-Vargas, D. Ruiz-Casternado
- **Copyright**: Copyright © 2023 M. G. Cabrera-Padilla, A. Jiménez-Vargas, D. Ruiz-Casternado (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.03491 (`arXiv:2308.03491v2`); arXiv math.FA (2023; v2 2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Formalization Scope

This repository formalizes all 17 compiled definitions, lemmas, propositions, theorems, and
corollaries across Sections 1–2 of `main.tex` (`arXiv:2308.03491v2`)
under **standard Lean axioms** with zero `sorry` placeholders and zero custom or external axioms:

- **Statements proved in full**:
  - **Proposition 1.1**: inclusions and norm monotonicity for $\Pi_p^{\mathcal{B}}(\mathbb{D}, X)$, and isometric identification $\Pi_\infty^{\mathcal{B}}(\mathbb{D}, X) = \mathcal{B}(\mathbb{D}, X)$ with $\pi_\infty^{\mathcal{B}} = p_{\mathcal{B}}$.
  - **Proposition 1.2**: $[\Pi_p^{\widehat{\mathcal{B}}}, \pi_p^{\mathcal{B}}]$ is an injective Banach normalized Bloch ideal for every $1 \le p \le \infty$.
  - **Proposition 1.3**: $(\Pi_p^{\mathcal{B}}(\mathbb{D}, X), \pi_p^{\mathcal{B}})$ is Möbius-invariant under $\mathrm{Aut}(\mathbb{D})$ (`TauCeti.unitDiscAut`).
  - **Theorem 1.4**: Pietsch domination theorem for $p$-summing Bloch mappings ($1 \le p < \infty$) against regular Borel probability measures on $(B_{\widehat{\mathcal{B}}(\mathbb{D})}, w^*)$.
  - **Theorem 1.8**: Maurey extrapolation theorem for $1 < p < q < \infty$ (proved using the corrected Littlewood exponent $\theta = (1/p - 1/q)/(1 - 1/q)$ and contractive finite-partition conditional-expectation operators on $L_q(\mu)$).
  - **Definition 2.1**, **Proposition 2.2**, **Corollary 2.3**, **Definition 2.5**, **Theorem 2.6** (whose `v2` proof also proceeds directly without invoking Proposition 2.4), and **Proposition 2.7**: $X$-valued Bloch molecules, dual pairing, linearization, $p$-Chevet–Saphar Bloch reasonable crossnorms $d_p^{\widehat{\mathcal{B}}}$, and the endpoint formulas for $d_1^{\widehat{\mathcal{B}}}$ and $d_\infty^{\widehat{\mathcal{B}}}$.
  - **Corollary 2.9** (modulo the missing derivative prime typo on $\Lambda^{-1}(\varphi)$ at `main.tex:1052`): the isometric isomorphism $\widehat{\mathcal{B}}(\mathbb{D}, X^*) \simeq (\mathcal{G}(\mathbb{D}) \widehat{\otimes}_\pi X)^* \simeq (\overline{\mathrm{lin}(\Gamma(\mathbb{D})) \otimes X})^*$ (`normBlochDualProjectiveEquiv` and `normBlochDualMoleculeClosureEquiv` in [`ProjectiveDuality.lean`](Papers/arxiv_2308_03491/ProjectiveDuality.lean)).
- **Statements with partial validity and formalized counterexamples (see [Formalization Notes](#formalization-notes))**:
  - **Lemma 1.5**: proves the canonical $L_\infty(\mu)$ primitive $h$ with $p_{\mathcal{B}}(h) \le 1$ (and $= 1$ when $\mu$ has full support) and $\pi_p^{\mathcal{B}}(I_{\infty,p} \circ h) \le 1$, while refuting the unconditional equalities $p_{\mathcal{B}}(h) = 1$ and $\pi_p^{\mathcal{B}}(h) = 1$ at $\mu = \delta_0$.
  - **Theorem 1.6**: proves `(ii) => (i)` with $\pi_p^{\mathcal{B}}(f) \le \|T\|\,p_{\mathcal{B}}(h)$, and refutes `(i) => (ii)` at $p = 2, X = \ell_1(\mathbb{N})$ as well as the infimum equality $\pi_2^{\mathcal{B}}(f) = \inf \{\|T\|\,p_{\mathcal{B}}(h)\}$ even among factorizable mappings into $\ell_1(\mathbb{N})$.
  - **Corollary 1.7**: refutes both weak compactness in general Banach spaces (on $\ell_1(\mathbb{N})$) and norm compactness in reflexive spaces (on $\ell_2(\mathbb{N})$) for every $1 \le p \le \infty$.
  - **Proposition 2.4**: proves $\|\gamma\| = \pi(\gamma)$ under the genuine projective norm $\pi$ on `lin(Γ(𝔻)) ⊗ X` (`projectiveTensorMoleculeEquiv`), proves $\|\gamma\| \le \pi_{\mathrm{atom}}(\gamma)$ for the atomic formula (`main.tex:716`), and refutes $\|\gamma\| = \pi_{\mathrm{atom}}(\gamma)$ at $\gamma = \gamma_0 \otimes 1 - \gamma_{1/8} \otimes 1$.
  - **Theorem 2.8** and **Corollary 2.9** ($d_1^{\widehat{\mathcal{B}}}$ deduction route): prove the complex linear isometric embeddings of $\Pi_p^{\widehat{\mathcal{B}}}(\mathbb{D}, X^*)$ and $\widehat{\mathcal{B}}(\mathbb{D}, X^*)$ into the duals of the completed $p$-Chevet–Saphar molecule spaces, prove the coincidence of the weak* topology with pointwise $\sigma(X^*, X)$-convergence on every closed ball (in particular the unit ball), and refute surjectivity into the $d_{p^*}^{\widehat{\mathcal{B}}}$ completion dual for $X = \mathbb{C}$ and every $1 \le p \le \infty$ (while Corollary 2.9 itself holds in full under the genuine projective norm $\pi$ via [`ProjectiveDuality.lean`](Papers/arxiv_2308_03491/ProjectiveDuality.lean)).
- **Boundary**: The two closing open questions in Section 2.4 (`main.tex` lines 1065–1072) are informal remarks rather than theorem claims.

## Canonical Carriers and Reused Infrastructure

The formalization builds directly on canonical `Mathlib`, `TauCeti`, and `PaperLib` types:

- `Metric.ball (0 : ℂ) 1` for the open unit disc $\mathbb{D}$;
- `Complex.DiskBlochSpace` (`PaperLib.Analysis.Complex.DiskSpace.Bloch`; `normBlochSpaceEquivDiskBlochKer` identifies `NormBlochSpace ℂ` isometrically with `LinearMap.ker (Complex.DiskBlochSpace.evalCLM (mem_ball_self one_pos)).toLinearMap`);
- `TauCeti.unitDiscAut` (`TauCeti.Analysis.Complex.Conformal.UnitDisc.Automorphism.Group`) and Schwarz–Pick estimates (`TauCeti.Analysis.Complex.Conformal.SchwarzPick.Derivative`);
- `TauCeti.ProjectiveTensor` and `TauCeti.CompletedProjectiveTensor` (`TauCeti.Analysis.Normed.Module.TensorProduct.{ProjectiveSeminorm,Completion}`);
- `lp (fun _ : ℕ ↦ ℂ) p`, `MeasureTheory.Lp`, `StrongDual ℂ X`, `WeakSpace ℂ X`, `WeakDual ℂ X`, `UniformSpace.Completion`, `ContinuousMap`, `RealRMK.rieszMeasure`, `TauCeti.isCompact_closure_toWeakSpace_of_isBounded`, `lp.surjective_inclusionInDoubleDual`, and `MeasureTheory.Lp.surjective_inclusionInDoubleDual`.

## Module Map

| Module | Contents |
| :--- | :--- |
| [`Papers/arxiv_2308_03491/`](Papers/arxiv_2308_03491/) | Public entry-point module re-exporting all 12 submodules |
| [`AnalyticTools.lean`](Papers/arxiv_2308_03491/AnalyticTools.lean) | Lacunary Rademacher polynomials & Khintchine $L_4$–$L_2$ bound, dual-ball $\ell_\infty$ embedding & extension, weak-compactness pullback, lacunary $\ell_p(\mathbb{N})$ maps, $L_q(\mu)$ finite-partition contractions, Littlewood interpolation, countable geometric measure mixtures |
| [`BlochSpace.lean`](Papers/arxiv_2308_03491/BlochSpace.lean) | `VectorBlochSpace` ($\mathcal{B}(\mathbb{D}, X)$), `NormBlochSpace` ($\widehat{\mathcal{B}}(\mathbb{D}, X)$), extremal test functions $f_z$, composition/tensor maps, (weakly) compact Bloch predicates, `BlochFreeSpace` ($\mathcal{G}(\mathbb{D})$), predual & linearization equivalences |
| [`PSumming.lean`](Papers/arxiv_2308_03491/PSumming.lean) | `conjExponent` ($p^*$), `IsPSummingBloch`, `pSummingBlochConst` ($\pi_p^{\mathcal{B}}$), Proposition 1.1 inclusions, `PSummingBlochSpace` ($\Pi_p^{\mathcal{B}}(\mathbb{D}, X)$), and Banach spaces `NormPSummingBlochSpace` ($\Pi_p^{\widehat{\mathcal{B}}}(\mathbb{D}, X)$) |
| [`BlochIdeals.lean`](Papers/arxiv_2308_03491/BlochIdeals.lean) | Injective Banach normalized Bloch ideal (Proposition 1.2), Möbius invariance (Proposition 1.3), and Corollary 1.7 counterexamples on $\ell_1(\mathbb{N})$ and reflexive $\ell_2(\mathbb{N})$ |
| [`PietschDomination.lean`](Papers/arxiv_2308_03491/PietschDomination.lean) | Compact Hausdorff weak* unit ball `WeakStarBlochUnitBall` ($B_{\widehat{\mathcal{B}}(\mathbb{D})}$) and Pietsch domination (Theorem 1.4) |
| [`PietschFactorization.lean`](Papers/arxiv_2308_03491/PietschFactorization.lean) | Canonical $L_\infty(\mu)$ primitive (Lemma 1.5 qualitative $p$-summing property + equality counterexample) and Pietsch factorization (Theorem 1.6 `(ii) => (i)` + `(i) => (ii)` counterexample) |
| [`PietschCounterexample.lean`](Papers/arxiv_2308_03491/PietschCounterexample.lean) | Refutation of Theorem 1.6's factorization infimum equality (`main.tex` line 461) among Pietsch-factorizable mappings into $\ell_1(\mathbb{N})$ (`not_pSummingBlochConst_eq_sInf_pietschFactorization`) |
| [`MaureyExtrapolation.lean`](Papers/arxiv_2308_03491/MaureyExtrapolation.lean) | Bounded inverse estimates and Maurey extrapolation (`maurey_extrapolation`, Theorem 1.8) |
| [`BlochMolecules.lean`](Papers/arxiv_2308_03491/BlochMolecules.lean) | `VectorBlochMoleculeSpace` (Definition 2.1), dual pairing (Proposition 2.2), linearization (Corollary 2.3), and atomic projective norm bound + counterexample (Proposition 2.4) |
| [`ChevetSapharNorms.lean`](Papers/arxiv_2308_03491/ChevetSapharNorms.lean) | `chevetSapharBlochNorm` ($d_p^{\widehat{\mathcal{B}}}$, Definition 2.5), `IsBlochReasonableCrossnorm` & `ChevetSapharMoleculeSpace` (Theorem 2.6), and $d_1, d_\infty$ endpoint formulas (Proposition 2.7) |
| [`BlochDuality.lean`](Papers/arxiv_2308_03491/BlochDuality.lean) | `pSummingDualMoleculeIsometry` & bounded-set weak*/pointwise-$\sigma(X^*, X)$ topological coincidence (Theorem 2.8), `normBlochDualMoleculeIsometry` (Corollary 2.9 $d_1^{\widehat{\mathcal{B}}}$ embedding), and non-surjectivity counterexamples on $X = \mathbb{C}$ |
| [`ProjectiveDuality.lean`](Papers/arxiv_2308_03491/ProjectiveDuality.lean) | `projectiveTensorMoleculeEquiv` (Proposition 2.4 under genuine $\pi$), `completedProjectiveBlochClosureEquiv` ($\mathcal{G}(\mathbb{D}) \widehat{\otimes}_\pi X \simeq \overline{\mathrm{lin}(\Gamma(\mathbb{D})) \otimes X}$), and `normBlochDualProjectiveEquiv` / `normBlochDualMoleculeClosureEquiv` (Corollary 2.9 proved in full) |

## Item-by-Item Correspondence

| Paper Item (`main.tex`) | Lean Declaration(s) | Status |
| :--- | :--- | :--- |
| §1.1 `Proposition 1.1` | `isPSummingBloch_of_le`, `pSummingBlochConst_le_of_le`, `isPSummingBloch_top_iff`, `pSummingBlochConst_top_eq_blochSeminorm`, `normPSummingBlochSpaceTopEquivNormBlochSpace` | Proved |
| §1.2 `Proposition 1.2` | `IsNormedNormalizedBlochIdeal`, `IsBanachNormalizedBlochIdeal`, `IsInjectiveNormalizedBlochIdeal`, `isInjectiveBanachNormalizedBlochIdeal_normPSummingBlochSpace` | Proved |
| §1.3 `Proposition 1.3` | `IsMobiusInvariantBlochSpace`, `isMobiusInvariantBlochSpace_pSummingBlochSpace` | Proved |
| §1.4 `Theorem 1.4` | `WeakStarBlochUnitBall`, `IsPietschBlochDominated`, `pietsch_domination_iff` | Proved |
| §1.5 `Lemma 1.5` | `exists_bloch_primitive_Lp_top`, `not_forall_pSummingBlochConst_bloch_primitive_Lp_top` | Partial + counterexample |
| §1.5 `Theorem 1.6` | `IsPietschBlochFactorizable`, `isPSummingBloch_of_pietschFactorization`, `isPSummingBloch_of_isPietschBlochFactorizable`, `not_pietschFactorization_of_pSumming`, `not_pSummingBlochConst_eq_sInf_pietschFactorization` | `(ii) => (i)` proved; `(i) => (ii)` & infimum equality refuted |
| §1.5 `Corollary 1.7` | `isPSummingBloch_one_lacunaryLpMap`, `not_forall_isWeaklyCompactBloch_of_pSumming`, `not_forall_isCompactBloch_of_reflexive_pSumming`, `not_forall_reflexive_isCompactBloch_of_pSumming` | Refuted |
| §1.6 `Theorem 1.8` | `maurey_extrapolation` | Proved |
| §2.1 `Definition 2.1` | `blochAtomTensor`, `norm_blochAtomTensor`, `VectorBlochMoleculeSpace` | Proved |
| §2.1 `Proposition 2.2` | `blochMoleculePairing`, `isDualPair_blochMoleculePairing` | Proved |
| §2.1 `Corollary 2.3` | `associatedMoleculeFunctional`, `injective_associatedMoleculeFunctional` | Proved |
| §2.2 `Proposition 2.4` | `projectiveTensorMoleculeEquiv`, `norm_molecule_eq_projectiveTensor_norm`, `atomicProjectiveNorm`, `norm_le_atomicProjectiveNorm`, `exists_norm_lt_atomicProjectiveNorm` | `‖γ‖ = π(γ)` proved under $\pi$; atomic formula refuted |
| §2.3 `Definition 2.5` | `lpFinNorm`, `chevetSapharBlochNorm`, `IsBlochReasonableCrossnorm` | Formalized |
| §2.3 `Theorem 2.6` | `isBlochReasonableCrossnorm_chevetSapharBlochNorm`, `ChevetSapharMoleculeSpace` | Proved |
| §2.3 `Proposition 2.7` | `chevetSapharBlochNorm_one_eq_atomicProjectiveNorm`, `chevetSapharBlochNorm_top_eq` | Proved |
| §2.4 `Theorem 2.8` | `pSummingDualMoleculeIsometry`, `continuous_eval_of_weakStar_chevetSaphar`, `weakStar_chevetSaphar_of_tendsto_eval`, `tendsto_weakStar_chevetSaphar_iff_forall_eval`, `weakStar_closedBall_topology_eq`, `not_surjective_pSummingDualMoleculeIsometry` | Embedding & weak* topology proved; surjectivity refuted |
| §2.4 `Corollary 2.9` | `normBlochDualProjectiveEquiv`, `completedProjectiveBlochClosureEquiv`, `normBlochDualMoleculeClosureEquiv`, `normBlochDualMoleculeIsometry`, `not_surjective_normBlochDualMoleculeIsometry` | Proved under $\pi$ (modulo `'` typo at `main.tex:1052`); $d_1^{\widehat{\mathcal{B}}}$ route refuted |

## Building and Checking

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2308_03491
```

## Formalization Notes

This document records the places in `main.tex` (`arXiv:2308.03491v2`,
M. G. Cabrera-Padilla, A. Jiménez-Vargas, and D. Ruiz-Casternado, *p-Summing Bloch mappings on the
complex unit disc*) where literal claims or intermediate proof arguments do not hold as stated,
together with compiling Lean 4 counterexamples formalized unconditionally on genuine canonical
carriers and verified repairs under **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`); all sound upstream and independent claims across Sections 1–2 are proved in full,
and no downstream results are omitted.

---

### 1. Lemma 1.5 (`main.tex:425-446`, `arXiv:2308.03491v2`)

- **Source statement and proof**: Asserts that for every regular Borel probability measure $\mu$ on
  $(B_{\widehat{\mathcal{B}}(\mathbb{D})}, w^*)$, there exists $h \in \widehat{\mathcal{B}}(\mathbb{D},
  L_\infty(\mu))$ with $h' = j_\infty \circ \iota_{\mathbb{D}}$, $p_{\mathcal{B}}(h) = 1$, and
  $\pi_p^{\mathcal{B}}(h) = 1$ for every $1 \le p < \infty$. In the proof (`main.tex` lines
  433–434), $\|j_\infty(\iota_{\mathbb{D}}(z))\|_{L_\infty(\mu)}$ is equated with
  $\|\iota_{\mathbb{D}}(z)\|_\infty = 1/(1 - |z|^2)$; in addition, lines 440–444 evaluate the
  supremum over $g \in B_{\widehat{\mathcal{B}}(\mathbb{D})}$ termwise inside a finite sum rather
  than jointly across $z_1, \dots, z_n$.
- **Mathematical issue and counterexample**: When $\mu = \delta_0$ is the Dirac probability measure
  supported at $0 \in B_{\widehat{\mathcal{B}}(\mathbb{D})}$ (a regular Borel probability measure),
  every $g$ in the support of $\mu$ has $g'(z) = 0$, so $j_\infty(\iota_{\mathbb{D}}(z)) = 0$ in
  $L_\infty(\mu)$, forcing $h = 0$ and hence $p_{\mathcal{B}}(h) = 0 \ne 1$ and
  $\pi_p^{\mathcal{B}}(h) = 0 \ne 1$. This is formalized in
  `Papers.arxiv_2308_03491.not_forall_pSummingBlochConst_bloch_primitive_Lp_top`
  ([`PietschFactorization.lean`](Papers/arxiv_2308_03491/PietschFactorization.lean)). Moreover, even for $\mu$ with full
  support, the bound on $\pi_p^{\mathcal{B}}(h)$ cannot replace the joint supremum
  $\sup_{g} (\sum_i |\lambda_i|^p |g'(z_i)|^p)^{1/p}$ with the $\ell_p$ norm of termwise suprema
  $(\sum_i |\lambda_i|^p (1 - |z_i|^2)^{-p})^{1/p}$ without an $L_\infty \to L_p$ step. No
  downstream results are omitted: Theorem 1.6 `(ii) => (i)` and Theorem 1.8 use only the valid
  bound $p_{\mathcal{B}}(h) \le 1$ and $\pi_p^{\mathcal{B}}(I_{\infty,p} \circ h) \le 1$ from
  `exists_bloch_primitive_Lp_top`.
- **Formalized repair**: `exists_bloch_primitive_Lp_top`
  ([`PietschFactorization.lean`](Papers/arxiv_2308_03491/PietschFactorization.lean)) constructs $h \in
  \widehat{\mathcal{B}}(\mathbb{D}, L_\infty(\mu))$ with $h' = j_\infty \circ \iota_{\mathbb{D}}$
  and $p_{\mathcal{B}}(h) \le 1$ (with $p_{\mathcal{B}}(h) = 1$ whenever $\mu$ assigns positive
  measure to every nonempty open set, `[μ.IsOpenPosMeasure]`), proves directly via
  `isPSummingBloch_of_normBlochSpace` that $h \in \Pi_p^{\widehat{\mathcal{B}}}(\mathbb{D},
  L_\infty(\mu))$ with $\pi_p^{\mathcal{B}}(h) \le 16\sqrt{3}$ for all $1 \le p \le \infty$
  (matching the qualitative $p$-summing claim of Lemma 1.5), and proves via
  `isPSummingBloch_postcomp_lpTopToLpCLM` that $I_{\infty,p} \circ h \in
  \Pi_p^{\widehat{\mathcal{B}}}(\mathbb{D}, L_p(\mu))$ with $\pi_p^{\mathcal{B}}(I_{\infty,p} \circ
  h) \le 1$ for every $1 \le p < \infty$.

---

### 2. Theorem 1.6 `(i) => (ii)` and Infimum Equality (`main.tex:448-499`, `arXiv:2308.03491v2`)

- **Source statement and proof**: Asserts that for every $1 \le p < \infty$ and every complex Banach
  space $X$, a normalized Bloch mapping $f \in \widehat{\mathcal{B}}(\mathbb{D}, X)$ is $p$-summing
  Bloch if and only if $\iota_X \circ f' = T \circ I_{\infty,p} \circ h'$ for some $\mu \in
  \mathcal{P}(B_{\widehat{\mathcal{B}}(\mathbb{D})})$, $T \in \mathcal{L}(L_p(\mu),
  \ell_\infty(B_{X^*}))$, and $h \in \widehat{\mathcal{B}}(\mathbb{D}, L_\infty(\mu))$, and
  additionally claims at `main.tex:461` that in this case $\pi_p^{\mathcal{B}}(f) =
  \inf\{\|T\|\,p_{\mathcal{B}}(h)\}$ and that this infimum is attained. In proving `(i) => (ii)`,
  lines 480–485 assert
  $\bigl\|\sum_{i=1}^n \alpha_i h'(z_i)\bigr\|_{L_\infty(\mu)} =
  \bigl\|\sum_{i=1}^n \alpha_i I_{\infty,p}(h'(z_i))\bigr\|_{L_p(\mu)}$ on $S_p \subseteq L_p(\mu)$
  and bound that $L_p(\mu)$ norm from below by $\sum_{i=1}^n |\alpha_i| / (1 - |z_i|^2)$.
- **Mathematical issues and counterexamples**:
  1. Both norm steps in lines 483–484 fail in general on $L_p(\mu)$, and the implication `(i) => (ii)`
     itself does not hold for general Banach spaces. Specifically,
     `Papers.arxiv_2308_03491.not_pietschFactorization_of_pSumming`
     ([`PietschFactorization.lean`](Papers/arxiv_2308_03491/PietschFactorization.lean)) shows that at $p = 2$ and
     $X = \ell_1(\mathbb{N})$, the lacunary holomorphic map `lacunaryLpMap 1` satisfies
     `IsPSummingBloch 2 f` (in fact `IsPSummingBloch 1 f` via Khintchine's $L_4$–$L_2$ inequality,
     `isPSummingBloch_one_lacunaryLpMap`), yet admits no Pietsch factorization through $L_2(\mu)$:
     since $L_2(\mu)$ is reflexive, any factorization $\iota_X \circ f' = T \circ I_{\infty,2} \circ h'$
     forces $\iota_X(\mathrm{rang}_{\mathcal{B}}(f))$ to be relatively weakly compact in
     $\ell_\infty(B_{X^*})$, pulling back along $\iota_X$ to relative weak compactness of
     $\mathrm{rang}_{\mathcal{B}}(f)$ in $\ell_1(\mathbb{N})$, contradicting
     `not_isCompact_closure_weak_lacunaryBlochRange_one`.
  2. Even restricted to mappings that *do* satisfy `(ii)` (`IsPietschBlochFactorizable 2 f`), the
     infimum equality $\pi_p^{\mathcal{B}}(f) = \inf\{\|T\|\,p_{\mathcal{B}}(h)\}$ (and attainment at
     $\pi_p^{\mathcal{B}}(f)$) at `main.tex` line 461 fails in general. Specifically,
     `Papers.arxiv_2308_03491.not_pSummingBlochConst_eq_sInf_pietschFactorization`
     ([`PietschCounterexample.lean`](Papers/arxiv_2308_03491/PietschCounterexample.lean)) shows that the finite-coordinate
     truncation $f_N : \mathbb{D} \to \ell_1(\mathbb{N})$ (`N = 10 \cdot 250000`) of
     `lacunaryLpMap 1` admits an explicit Pietsch factorization through a finite uniform probability
     measure on $B_{\widehat{\mathcal{B}}(\mathbb{D})}$ (by Lagrange interpolation at $z = 1/2$) and
     satisfies $\pi_2^{\mathcal{B}}(f_N) \le 64\sqrt{3}$, whereas averaging over Rademacher signs in
     the Hilbert space $L_2(\mu)$ forces $\|T\|\,p_{\mathcal{B}}(h) \ge \sqrt{250000}/4 = 125 >
     64\sqrt{3}$ for every Pietsch factorization $(\mu, T, h)$ of $f_N$, so $\pi_2^{\mathcal{B}}(f_N)
     < \inf\{\|T\|\,p_{\mathcal{B}}(h)\}$.
  No downstream results are omitted: Corollary 1.7 is directly addressed below and Theorem 1.8 does
  not use `(i) => (ii)`.
- **Formalized valid direction**: `isPSummingBloch_of_pietschFactorization` and
  `isPSummingBloch_of_isPietschBlochFactorizable`
  ([`PietschFactorization.lean`](Papers/arxiv_2308_03491/PietschFactorization.lean)) prove `(ii) => (i)` together with the
  bound $\pi_p^{\mathcal{B}}(f) \le \|T\|\,p_{\mathcal{B}}(h)$ for every $1 \le p \le \infty$.

---

### 3. Corollary 1.7 (`main.tex:509-521`, `arXiv:2308.03491v2`)

- **Source statement**: Derived from Theorem 1.6 `(i) => (ii)`, asserts for $1 \le p < \infty$ that
  (1) every $p$-summing Bloch mapping $\mathbb{D} \to X$ is weakly compact Bloch, and (2) if $X$ is
  reflexive, every $p$-summing Bloch mapping $\mathbb{D} \to X$ is compact Bloch.
- **Mathematical issue and counterexamples**: Both conclusions fail for every $1 \le p \le \infty$:
  1. `Papers.arxiv_2308_03491.not_forall_isWeaklyCompactBloch_of_pSumming` ([`BlochIdeals.lean`](Papers/arxiv_2308_03491/BlochIdeals.lean)) shows
     that `lacunaryLpMap 1` is $p$-summing Bloch into $\ell_1(\mathbb{N})$ (`lp (fun _ : ℕ ↦ ℂ) 1`)
     for every $1 \le p \le \infty$, yet `(1 - |z|^2) f'(z)` evaluated along the dyadic sequence
     $r_k = (1 - 2^{-k})^{1/2}$ is asymptotic to $(e_k)$ in $\ell_1(\mathbb{N})$ and is not
     relatively weakly compact (`not_isCompact_closure_weak_lacunaryBlochRange_one`).
  2. `Papers.arxiv_2308_03491.not_forall_isCompactBloch_of_reflexive_pSumming` and
     `Papers.arxiv_2308_03491.not_forall_reflexive_isCompactBloch_of_pSumming` ([`BlochIdeals.lean`](Papers/arxiv_2308_03491/BlochIdeals.lean)) show
     that `lacunaryLpMap 2` is $p$-summing Bloch into the reflexive Hilbert space
     $\ell_2(\mathbb{N})$ (`lp.surjective_inclusionInDoubleDual`), yet its Bloch range is not
     relatively norm-compact (`not_isCompact_closure_lacunaryBlochRange_two`).
  No downstream results are omitted.

---

### 4. Theorem 1.8 Proof (`main.tex:527-617`)

- **Statement status**: The theorem statement itself is true and formalized in full in
  `maurey_extrapolation` ([`MaureyExtrapolation.lean`](Papers/arxiv_2308_03491/MaureyExtrapolation.lean)).
- **Proof discrepancies**:
  1. At `main.tex` lines 571–579, the Littlewood $L_1$–$L_p$–$L_q$ interpolation weight is written as
     $p = \theta \cdot 1 + (1 - \theta) q$ (corresponding to $\|f\|_p^p \le \|f\|_1^\theta
     \|f\|_q^{(1-\theta)q}$), whereas Hölder's inequality gives the correct exponent relation
     $\frac{1}{p} = \theta + \frac{1 - \theta}{q}$, i.e.,
     $\theta = \frac{1/p - 1/q}{1 - 1/q} \in (0, 1)$, yielding
     $\|f\|_{L_p(\mu)} \le \|f\|_{L_1(\mu)}^\theta \|f\|_{L_q(\mu)}^{1 - \theta}$.
  2. At `main.tex` lines 534–540, a $\lambda$-isomorphism $T : F \to \ell_q$ defined only on a
     finite-dimensional subspace $F \subseteq L_q(\mu)$ is composed directly with
     $I_{\infty,q} \circ h_\mu : \mathbb{D} \to L_q(\mu)$ without extending $T$ to all of $L_q(\mu)$.
- **Formalized proof**: `maurey_extrapolation` ([`MaureyExtrapolation.lean`](Papers/arxiv_2308_03491/MaureyExtrapolation.lean))
  uses the corrected interpolation weight $\theta = (1/p - 1/q)/(1 - 1/q)$ (`rpow_integral_rpow_le`
  in [`AnalyticTools.lean`](Papers/arxiv_2308_03491/AnalyticTools.lean)) and global contractive finite-partition
  conditional-expectation operators $U : L_q(\mu) \to \ell_q(\mathbb{N})$ approximating any finite
  family of vectors in $L_q(\mu)$ (`exists_contractive_lp_approx_of_mem_Lp`).

---

### 5. Proposition 2.4 (`main.tex:700-767`, `arXiv:2308.03491v2`)

- **Source statement and proof**: Asserts that $\|\gamma\| = \pi(\gamma)$ for every
  $\gamma \in \mathrm{lin}(\Gamma(\mathbb{D})) \otimes X$, where $\|\gamma\|$ is the operator norm on
  $\widehat{\mathcal{B}}(\mathbb{D}, X^*)$ and `main.tex:716` writes $\pi(\gamma)$ as the atomic
  infimum over representations $\gamma = \sum_{i=1}^n \lambda_i \gamma_{z_i} \otimes x_i$
  (`atomicProjectiveNorm`). In the proof (`main.tex` lines 738–760), holomorphicity of $z \mapsto
  \eta(\gamma_z \otimes x)$ for $\eta \in (\mathrm{lin}(\Gamma(\mathbb{D})) \otimes_\pi X)^*$ is
  inferred by writing $\lim_{z \to a} \eta\bigl(\frac{\gamma_z - \gamma_a - D\Gamma(a)(z -
  a)}{|z - a|} \otimes x\bigr) = 0$.
- **Mathematical distinction and counterexample**:
  - Under the **genuine projective norm $\pi$** defined at `main.tex` lines 700–704 on
    $\mathrm{lin}(\Gamma(\mathbb{D})) \otimes X$ (allowing grouped combinations $u_i \in
    \mathrm{lin}(\Gamma(\mathbb{D}))$ with ambient $\mathcal{G}(\mathbb{D})$-norm), the equality
    $\|\gamma\| = \pi(\gamma)$ **does hold** in full (`projectiveTensorMoleculeEquiv` and
    `norm_molecule_eq_projectiveTensor_norm` in [`ProjectiveDuality.lean`](Papers/arxiv_2308_03491/ProjectiveDuality.lean)).
  - However, the **atomic projective norm** $\pi_{\mathrm{atom}}(\gamma) =
    d_1^{\widehat{\mathcal{B}}}(\gamma)$ (`main.tex:716`) restricts representations to single
    atoms, so $z \mapsto \gamma_z \otimes x$ is discontinuous ($\pi_{\mathrm{atom}}(\gamma_z
    \otimes x - \gamma_a \otimes x) \ge \|x\|/(1 - |z|^2) + \|x\|/(1 - |a|^2) \ge 2\|x\|$ for
    $z \ne a$). As a result, $\|\gamma\| = \pi_{\mathrm{atom}}(\gamma)$ fails even for $X =
    \mathbb{C}$: `Papers.arxiv_2308_03491.exists_norm_lt_atomicProjectiveNorm` ([`BlochMolecules.lean`](Papers/arxiv_2308_03491/BlochMolecules.lean))
    takes $\gamma = (\gamma_0 - \gamma_{1/8}) \otimes 1$ and proves $\|\gamma\| \le 16/27$ via
    Cauchy's integral formula on $C(0, 1/2)$, whereas linear independence of Bloch atoms forces
    $\pi_{\mathrm{atom}}(\gamma) \ge 2$. No downstream results are omitted: in `v2`, Theorem 2.6
    proceeds directly without Proposition 2.4, and Corollary 2.9 holds under $\pi$.
- **Formalized valid portion and Theorem 2.6 (`v2`)**: `norm_le_atomicProjectiveNorm`
  ([`BlochMolecules.lean`](Papers/arxiv_2308_03491/BlochMolecules.lean)) proves $\|\gamma\| \le \pi_{\mathrm{atom}}(\gamma)$,
  and `projectiveTensorMoleculeEquiv` ([`ProjectiveDuality.lean`](Papers/arxiv_2308_03491/ProjectiveDuality.lean)) proves
  $\|\gamma\| = \pi(\gamma)$ under the genuine projective norm $\pi$. In `v2` (`main.tex` lines
  888–896), the authors updated the proof of Theorem 2.6 to establish
  the second Bloch reasonable crossnorm bound directly via $d_p^{\widehat{\mathcal{B}}}(\gamma)$
  without invoking Proposition 2.4, matching `isBlochReasonableCrossnorm_chevetSapharBlochNorm`
  ([`ChevetSapharNorms.lean`](Papers/arxiv_2308_03491/ChevetSapharNorms.lean)).

---

### 6. Theorem 2.8 (`main.tex:959-1038`, `arXiv:2308.03491v2`) and Corollary 2.9 (`main.tex:1040-1055`, `arXiv:2308.03491v2`)

- **Source statement and proof**: Assert that for every $1 \le p \le \infty$ and every complex
  Banach space $X$, the canonical linear map $\Lambda : \Pi_p^{\widehat{\mathcal{B}}}(\mathbb{D},
  X^*) \to (\mathcal{G}(\mathbb{D}) \widehat{\otimes}_{d_{p^*}^{\widehat{\mathcal{B}}}} X)^*$
  defined by $\Lambda(f)(\gamma) = \gamma(f)$ is an isometric isomorphism (surjective, with inverse
  written at lines 967 and 1052 as $\langle \Lambda^{-1}(\varphi)(z), x \rangle = \varphi(\gamma_z
  \otimes x)$, omitting the derivative prime on $\Lambda^{-1}(\varphi)'(z)$), and deduce Corollary
  2.9 at line 1040 by combining Theorem 2.8 ($p = \infty$) with Propositions 1.1, 2.4, and 2.7
  to identify $\widehat{\mathcal{B}}(\mathbb{D}, X^*) \simeq (\mathcal{G}(\mathbb{D})
  \widehat{\otimes} X)^*$. At line 996, holomorphicity of $F_\varphi(z)(x) = \varphi(\gamma_z
  \otimes x)$ is inferred as in Proposition 2.4. Furthermore, at `main.tex` lines 1031–1037, the
  proof of weak*-vs-pointwise topological coincidence on the unit ball pulls back
  $|\langle f_i(z) - f(z), x \rangle| \le |z| \max_{w \in [0, z]} |\langle f'_i(w) - f'(w), x
  \rangle|$ without justifying uniform convergence of $f'_i$ along the segment $[0, z]$, and
  invokes weak*-compactness of the unit ball of $\Pi_p^{\widehat{\mathcal{B}}}(\mathbb{D}, X^*)$
  from the assumed surjectivity of $\Lambda$.
- **Mathematical issues and counterexamples**:
  1. For the $p$-Chevet–Saphar norms $d_{p^*}^{\widehat{\mathcal{B}}}$, elementary tensors
     $\gamma_z \otimes x$ separate distinct points $z \ne w \in \mathbb{D}$ discretely
     ($d_{p^*}^{\widehat{\mathcal{B}}}(\gamma_z \otimes x - \gamma_w \otimes x) \ge \|x\|$). Thus,
     for $X = \mathbb{C}$ and every $1 \le p \le \infty$, the functional
     $\varphi_0(\sum_i \lambda_i \gamma_{z_i} \otimes x_i) = \sum_{z_i = 0} \lambda_i x_i$ has
     $d_{p^*}^{\widehat{\mathcal{B}}}$-dual norm $\le 1$ (tested against $f_0(w) = w$) and extends
     to $\varphi \in (\mathcal{G}(\mathbb{D}) \widehat{\otimes}_{d_{p^*}^{\widehat{\mathcal{B}}}}
     \mathbb{C})^*$, yet $\varphi(\gamma_z \otimes 1) = \mathbf{1}_{\{0\}}(z)$ is discontinuous at
     $z = 0$ and cannot equal $f'(z)(1)$ for any holomorphic $f$. Theorems
     `Papers.arxiv_2308_03491.not_surjective_pSummingDualMoleculeIsometry` and
     `Papers.arxiv_2308_03491.not_surjective_normBlochDualMoleculeIsometry`
     ([`BlochDuality.lean`](Papers/arxiv_2308_03491/BlochDuality.lean)) prove non-surjectivity into the
     $d_{p^*}^{\widehat{\mathcal{B}}}$ completion dual on $X = \mathbb{C}$ for every $1 \le p \le
     \infty$ (refuting both Theorem 2.8's surjectivity and Corollary 2.9's $d_1^{\widehat{\mathcal{B}}}$
     deduction route at `main.tex:1040`). No downstream results are omitted.
  2. At `main.tex` lines 967 and 1052, the inverse formula writes $\langle \Lambda^{-1}(\varphi)(z),
     x \rangle = \langle \varphi, \gamma_z \otimes x \rangle$ without the derivative prime; since
     $\Lambda(f)(\gamma_z \otimes x) = \langle f'(z), x \rangle$ and $\Lambda^{-1}(\varphi)(0) = 0$,
     the exact inverse identity is $\langle (\Lambda^{-1}(\varphi))'(z), x \rangle = \langle
     \varphi, \gamma_z \otimes x \rangle$. Theorems
     `exists_normBlochDualProjectiveEquiv_symm_apply_ne` and
     `exists_normBlochDualMoleculeClosureEquiv_symm_apply_ne`
     ([`ProjectiveDuality.lean`](Papers/arxiv_2308_03491/ProjectiveDuality.lean)) formally refute the literal unprimed
     equation at $X = \mathbb{C}$, $z = 0$, $x = 1$ ($\Lambda^{-1}(\varphi)(0)(1) = 0 \ne 1 =
     \varphi(\gamma_0 \otimes 1)$), paired with the repaired derivative inverse identities
     `deriv_normBlochDualProjectiveEquiv_symm_of_mem` and
     `deriv_normBlochDualMoleculeClosureEquiv_symm_of_mem`.
- **Formalized valid portions and Corollary 2.9 in full**:
  - `completedProjectiveBlochClosureEquiv`, `normBlochDualProjectiveEquiv`, and
    `normBlochDualMoleculeClosureEquiv` ([`ProjectiveDuality.lean`](Papers/arxiv_2308_03491/ProjectiveDuality.lean))
    establish **Corollary 2.9 in full** under the genuine projective tensor norm $\pi$ (`main.tex`
    lines 700–704): $\mathcal{G}(\mathbb{D}) \widehat{\otimes}_\pi X$ (`TauCeti.CompletedProjectiveTensor
    ℂ BlochFreeSpace X`) identifies isometrically with `(VectorBlochMoleculeSpace X).topologicalClosure`,
    and $\widehat{\mathcal{B}}(\mathbb{D}, X^*) \simeq_{\mathrm{li}} (\mathcal{G}(\mathbb{D})
    \widehat{\otimes}_\pi X)^* \simeq_{\mathrm{li}} (\overline{\mathrm{lin}(\Gamma(\mathbb{D}))
    \otimes X})^*$ with corrected inverse identity `deriv_normBlochDualProjectiveEquiv_symm_of_mem`
    and `deriv_normBlochDualMoleculeClosureEquiv_symm_of_mem`.
  - `pSummingDualMoleculeIsometry` ([`BlochDuality.lean`](Papers/arxiv_2308_03491/BlochDuality.lean)) proves that $\Lambda$
    is a complex linear isometry $\Pi_p^{\widehat{\mathcal{B}}}(\mathbb{D}, X^*) \to_{\mathrm{li}}
    (\mathcal{G}(\mathbb{D}) \widehat{\otimes}_{d_{p^*}^{\widehat{\mathcal{B}}}} X)^*$ for every
    $1 \le p \le \infty$.
  - `continuous_eval_of_weakStar_chevetSaphar`, `weakStar_chevetSaphar_of_tendsto_eval`,
    `tendsto_weakStar_chevetSaphar_iff_forall_eval`, and `weakStar_closedBall_topology_eq`
    ([`BlochDuality.lean`](Papers/arxiv_2308_03491/BlochDuality.lean)) prove the topological coincidence statement of Theorem
    2.8 without assuming surjectivity or weak* compactness of the unit ball: using Cauchy
    estimates and a finite grid on bounded intervals, they show that on every closed ball (in
    particular for $R = 1$, the unit ball) of $\Pi_p^{\widehat{\mathcal{B}}}(\mathbb{D}, X^*)$,
    the weak* topology induced via $\Lambda$ coincides with the topology of pointwise
    $\sigma(X^*, X)$-convergence on $\mathbb{D}$.
  - `normBlochDualMoleculeIsometry` ([`BlochDuality.lean`](Papers/arxiv_2308_03491/BlochDuality.lean)) proves the linear
    isometric embedding $\widehat{\mathcal{B}}(\mathbb{D}, X^*) \to_{\mathrm{li}}
    (\mathcal{G}(\mathbb{D}) \widehat{\otimes}_{d_1^{\widehat{\mathcal{B}}}} X)^*$.
