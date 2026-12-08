# `arxiv-2308.05722`: Arithmetic Progressions and Holomorphic Phase Retrieval

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, `module` system) of Lukas Liehr,
*Arithmetic progressions and holomorphic phase retrieval*
(main.tex).

## Formalization Notes

Formalization of Lukas Liehr, *Arithmetic progressions and holomorphic phase retrieval*
(`main.tex`), identified three mathematical statements in the source
that do not hold as stated. Each formalization note follows the four-point protocol:
(1) exact source location, (2) mathematical counterexample explanation, (3) compiling Lean
counterexample satisfying all remaining source hypotheses, and (4) sharp amended Lean theorem(s)
without narrowing the valid domain.

---

### Note 1: Pólya--Szegő Blaschke Condition on the Right Half-Plane (`thm:ps`)

1. **Source location**: `main.tex`, Theorem 3.1 (`thm:ps`), lines
   414--419 (Section 3, `sec:proof_consequences`):
   > Suppose that $F : \mathbb{H} \to \mathbb{C}$, $F \neq 0$, is holomorphic, and has zeros
   > $z_1, z_2, \dots$ with $z_j = r_j e^{i\theta_j}$. If $F$ is bounded, then
   > $\sum_{j=1}^\infty \frac{\cos \theta_j}{r_j} < \infty$.

2. **Why the source statement is false**:
   The classical right-half-plane Blaschke condition for bounded holomorphic functions $F \in H^\infty(\mathbb{H}) \setminus \{0\}$
   requires the denominator $1 + r_j^2$ (coming from Cayley transport $w_j = (z_j - 1)/(z_j + 1)$ to
   the unit disc $\mathbb{D}$):
   $$1 - |w_j|^2 = \frac{4\,\mathrm{Re}\,z_j}{|z_j + 1|^2} \asymp \frac{\mathrm{Re}\,z_j}{1 + |z_j|^2}.$$
   Only for zeros bounded away from $0$ ($r_j \ge r_0 > 0$) does $\mathrm{Re}(z_j)/(1 + |z_j|^2)$
   dominate $\mathrm{Re}(z_j)/|z_j|^2 = \frac{\cos \theta_j}{r_j}$ (Pólya--Szegő, Part III,
   Problem 301). Near $0$, zeros satisfy $1 + |z_j|^2 \asymp 1$, so the true Blaschke condition is
   $\sum \mathrm{Re}(z_j) < \infty$, which does **not** force $\sum \mathrm{Re}(z_j)/|z_j|^2 = \sum (\cos \theta_j)/r_j < \infty$.
   Additionally, the source does not specify that $(z_j)$ lists distinct zeros (or zeros counted
   with multiplicity): an arbitrary list could repeat a single zero infinitely many times.

   For $z_n = (n+2)^{-2} \in (0, 1) \subset \mathbb{H}$, we have
   $\sum_{n=0}^\infty \frac{\mathrm{Re}\,z_n}{1 + |z_n|^2} \le \sum_{n=0}^\infty (n+2)^{-2} < \infty$,
   so the Cayley pullback $F(s) = B((s-1)/(s+1))$ of a convergent unit-disc Blaschke product
   $B$ with simple zeros at $w_n = (z_n - 1)/(z_n + 1)$ is bounded, holomorphic, and nonzero on
   $\mathbb{H}$ ($F(1) = B(0) \neq 0$), vanishes injectively at every $z_n$, and satisfies
   $\frac{\cos \theta_n}{r_n} = \frac{1}{z_n} = (n+2)^2$, whose series diverges to $+\infty$.

3. **Compiling Lean counterexample** (`Papers/arxiv_2308_05722/LaplaceBlaschke.lean:280-341`):
   - `Papers.arxiv_2308_05722.exists_counterexample_polya_szego_unbounded_near_zero`:
     constructs `F : ℂ → ℂ` and `z : ℕ → ℂ` ($z_n = (n+2)^{-2}$) proving
     `Complex.IsBoundedHolomorphicOn Complex.openRightHalfPlane F`, `∃ s ∈ openRightHalfPlane, F s ≠ 0`,
     `Function.Injective z`, `∀ n, z n ∈ openRightHalfPlane`, `∀ n, F (z n) = 0`,
     `¬ Summable (fun n ↦ Real.cos (Complex.arg (z n)) / ‖z n‖)`, and
     `Tendsto (fun N ↦ ∑ n ∈ Finset.range N, Real.cos (Complex.arg (z n)) / ‖z n‖) atTop atTop`.

4. **Sharp amended Lean theorems** (`Papers/arxiv-2308.05722/LaplaceBlaschke.lean:347-521`):
   - **Unconditional RHP Blaschke theorem** (`summable_re_div_one_add_norm_sq_of_isBoundedHolomorphicOn`,
     lines 347--399): for any bounded holomorphic $F$ on `Complex.openRightHalfPlane` not identically
     zero and any injective family `z : ι → ℂ` of zeros of $F$ in `openRightHalfPlane`,
     `Summable (fun j ↦ (z j).re / (1 + ‖z j‖ ^ 2))`.
   - **Sharp Pólya--Szegő theorem away from $0$** (`summable_cos_arg_div_norm_of_isBoundedHolomorphicOn`,
     lines 404--427, and polar form `summable_cos_div_of_polar_of_isBoundedHolomorphicOn`, lines 432--453):
     adding only injectivity and `∃ r₀ > 0, ∀ j, r₀ ≤ ‖z j‖` yields
     `Summable (fun j ↦ Real.cos (Complex.arg (z j)) / ‖z j‖)` and `Summable (fun j ↦ Real.cos (θ j) / r j)`.
   - **Active positive witness** (`summable_re_div_one_add_norm_sq_witness`, lines 459--521): exhibits
     a bounded nonzero holomorphic $F$ on $\mathbb{H}$ with injective zeros $z_n = (n+2)^2 \ge 4$
     satisfying both summability conclusions.

---

### Note 2: Pólya--Szegő Laplace Uniqueness Criterion (`cor:laplace_polya`)

1. **Source location**: `main.tex`, Corollary 3.2 (`cor:laplace_polya`),
   lines 423--429 (proof lines 431--437):
   > Suppose that $U = (u_j)_{j \in \mathbb{N}} \subseteq \mathbb{R}_+$ is a sequence such that
   > $\sum_{j=1,\, u_j \neq 0}^\infty \frac{1}{u_j} = \infty$.
   > Then $U$ is a uniqueness set for the Laplace transform.

2. **Why the statement requires adjustment (two independent subtleties)**:
   - **Point A (distinctness of nonzero terms)**: Viewing $U$ as a *sequence* $(u_j)_{j \in \mathbb{N}}$
     without requiring its nonzero values to be pairwise distinct lets the constant sequence $u_j = 1$
     satisfy $\sum 1/u_j = \infty$, whereas the underlying set $\{u_j \mid j \in \mathbb{N}\} = \{1\}$
     consists of a single point and fails to determine $f(t) = 2e^{-t} - 3e^{-2t} \in L^1(\mathbb{R}_+) \setminus \{0\}$
     (since $\mathcal{L}f(1) = 2/2 - 3/3 = 0$ while $\mathcal{L}f(0) = 1/2 \neq 0$).
   - **Point B (accumulation behavior near $0$, even for strictly decreasing injective sequences)**:
     Even if $(u_j)$ is strictly decreasing (hence injective) and satisfies $u_j > 0$ and
     $\sum_{j=0}^\infty 1/u_j = \infty$, it can accumulate at $0$ with $\sum_{j=0}^\infty u_j < \infty$,
     violating the true Blaschke condition $\sum u_j/(1 + u_j^2) = \infty$ from Note 1. Because
     $\mathcal{L}f$ need only be bounded holomorphic on $\mathbb{H}$ and continuous on $\overline{\mathbb{H}}$,
     a sequence $u_j \to 0^+$ with $\mathcal{L}f(u_j) = 0$ is consistent with $\mathcal{L}f \not\equiv 0$
     (merely forcing $\mathcal{L}f(0) = 0$). Explicitly, take
     $f_0(t) = \mathbf{1}_{[1,\infty)}(t) t^{-3/2} \cos(\log t)$, $c_0 = \int_0^\infty f_0(t)\,dt$,
     and $f(t) = f_0(t) - c_0 e^{-t} \in L^1(\mathbb{R}_+) \setminus \{0\}$. As $s \to 0^+$,
     $$\mathcal{L}f(s) = \sqrt{s}\bigl(A \cos(\log s) + B \sin(\log s)\bigr) + O(s)$$
     with $(A, B) = \int_0^\infty (e^{-u} - 1) u^{-3/2} e^{i\log u}\,du = \Gamma(-1/2 + i) \neq 0$,
     whose infinite sign changes produce a strictly decreasing sequence $u_j \to 0^+$ (satisfying
     $u_j \asymp e^{-2\pi j}$ so $\sum 1/u_j = \infty$ while $\sum u_j < \infty$) at which $\mathcal{L}f(u_j) = 0$.

3. **Compiling Lean counterexamples** (`Papers/arxiv_2308_05722/LaplaceBlaschke.lean:533-576, 1027-1127`):
   - `Papers.arxiv_2308_05722.exists_counterexample_laplace_polya_repeated` (lines 533--576): exhibits
     $u_j = 1$ and $f(t) = 2e^{-t} - 3e^{-2t}$, proving `∀ j, 0 ≤ u j`, `¬ Summable (if u j = 0 then 0 else 1 / u j)`,
     `IntegrableOn f (Ioi 0) volume`, `¬ (f =ᵐ[volume.restrict (Ioi 0)] 0)`, `∀ j, oneSidedLaplace f (u j) = 0`,
     and `¬ IsLaplaceUniquenessSet (Set.range u)`.
   - `Papers.arxiv_2308_05722.exists_counterexample_laplace_polya_injective_near_zero` (lines 1027--1127): exhibits
     a strictly decreasing positive sequence `u : ℕ → ℝ` (`StrictAnti u`, `∀ j, 0 < u j`, `¬ Summable (1 / u ·)`)
     and a nonzero causal $f \in L^1(\mathbb{R}_+)$ (`f t = f₀ t - c₀ * exp (-t)`) vanishing under
     `oneSidedLaplace f` at every `u j`, proving `¬ IsLaplaceUniquenessSet (Set.range u)`.

4. **Sharp amended Lean theorems** (`Papers/arxiv-2308.05722/LaplaceBlaschke.lean:1133-1216`):
   - **Blaschke-divergent criterion** (`isLaplaceUniquenessSet_of_not_summable_div_one_add_sq`, lines
     1133--1160): requires `∀ j, 0 ≤ u j`, `Set.InjOn u {j | u j ≠ 0}`, and
     `¬ Summable (fun j ↦ u j / (1 + u j ^ 2))`, concluding `IsLaplaceUniquenessSet (Set.range u)`
     (and set-level form `isLaplaceUniquenessSet_of_not_summable_on_set`, lines 1192--1197, with no
     index map needed).
   - **Bounded-away-from-zero criterion** (`isLaplaceUniquenessSet_of_not_summable_inv_of_le`, lines
     1167--1187): under `∀ j, 0 ≤ u j`, `Set.InjOn u {j | u j ≠ 0}`, `∃ r₀ > 0, ∀ j, u j = 0 ∨ r₀ ≤ u j`,
     and `¬ Summable (fun j ↦ if u j = 0 then 0 else 1 / u j)`, concludes
     `IsLaplaceUniquenessSet (Set.range u)`.
   - **Active positive witness** (`isLaplaceUniquenessSet_range_nat_add_one`, lines 1202--1216): proves
     $\{n + 1 \mid n \in \mathbb{N}\}$ is a Laplace uniqueness set.

---

### Note 3: Causal $L^2(\mathbb{R}_+)$ Gabor Phase Retrieval (`thm:main_laplace`)

1. **Source location**: `main.tex`, Theorem 1.3 (`thm:main_laplace`),
   lines 150--156 (proof line 488):
   > Let $\Lambda \subseteq \mathbb{R}$ be not contained in an arithmetic progression, and let
   > $U = \{u_j : j \in \mathbb{N}\} \subseteq \mathbb{R}_+$ be a sequence satisfying
   > $\sum_{j=1,\, u_j \neq 0}^\infty \frac{1}{u_j} = \infty$.
   > Then $-U \times \Lambda$ is a uniqueness set for the Gabor phase retrieval problem in $L^2(\mathbb{R}_+)$.

2. **Why the source statement is false**:
   The hypothesis is phrased identically to Corollary 3.2 (`cor:laplace_polya`) for a sequence
   $(u_j)_{j \in \mathbb{N}}$ without requiring nonzero terms to be pairwise distinct. Taking $u_j = 1$
   for all $j$ gives $U = \{1\}$, satisfying $u_j > 0$ and $\sum 1/u_j = \infty$, whereas
   $(-U) \times \Lambda = \{-1\} \times \Lambda \subseteq \{-1\} \times \mathbb{R}$ fails to be a
   Gabor uniqueness set in $L^2(\mathbb{R}_+)$ for **every** $\Lambda \subseteq \mathbb{R}$.
   Explicitly, $f(t) = \mathbf{1}_{[1,2]}(t) e^{\pi t^2 + 2\pi t}$ and
   $h(t) = \mathbf{1}_{[2,3]}(t) e^{\pi t^2 + 2\pi t}$ belong to $L^2(\mathbb{R}_+)$, are not phase
   equivalent ($f \not\sim h$ since they have disjoint nontrivial supports), yet at $x = -1$ the
   Gaussian factor $\varphi(t+1)$ cancels $e^{\pi t^2 + 2\pi t}$ up to a constant $e^{-\pi}$, leaving
   $|\mathcal{G}f(-1, \omega)| = e^{-\pi} |\int_1^2 e^{-2\pi i \omega t}\,dt| = |\mathcal{G}h(-1, \omega)|$
   for all $\omega \in \mathbb{R}$.

   *(Note on the injective case without lower bound)*: Unlike `cor:laplace_polya`, once $u$ is
   injective on $\{j \mid u_j \neq 0\}$ (or $U \subseteq [0, \infty)$ is treated as a set), the Gabor
   conclusion **does** hold unconditionally without assuming $u_j \ge r_0 > 0$: if $U \setminus \{0\}$
   is bounded away from $0$, Note 2's repaired `isLaplaceUniquenessSet_of_not_summable_inv_of_le`
   applies via `thm:general_laplace`; otherwise $-U$ has `0` as an accumulation point, and full
   analyticity of the Bargmann transform triggers Remark 2.3 (`rem:acc_point`) directly!

3. **Compiling Lean counterexample** (`Papers/arxiv_2308_05722/GaborLaplace.lean:523-608`):
   - `Papers.arxiv_2308_05722.exists_counterexample_gabor_laplace_repeated (Λ : Set ℝ)`: for every `Λ : Set ℝ`,
     exhibits $u_j = 1$ and $f, h \in L^2(\mathbb{R}_+)$ satisfying `∀ j, 0 < u j`,
     `¬ Summable (fun j ↦ 1 / u j)`, `¬ Gabor.LpPhaseEquiv (f : Lp ℂ 2 volume) h`,
     `∀ p ∈ (-Set.range u) ×ˢ Λ, ‖gaborTransform f p.1 p.2‖ = ‖gaborTransform h p.1 p.2‖`, and
     `¬ IsGaborPhaseRetrievalSet (L2Pos : Set _) ((-Set.range u) ×ˢ Λ)`.

4. **Sharp amended Lean theorems** (`Papers/arxiv-2308.05722/GaborLaplace.lean:615-701`):
   - `isGaborPhaseRetrievalSet_l2Pos_of_not_summable_div_one_add_sq` (lines 615--622): `Set.InjOn u {j | u j ≠ 0}` + $\sum u_j/(1 + u_j^2) = \infty$ + `¬ IsInArithProg Λ`.
   - `isGaborPhaseRetrievalSet_l2Pos_of_not_summable_inv_of_le` (lines 629--637): `Set.InjOn u {j | u j ≠ 0}` + `∃ r₀ > 0, ∀ j, u j = 0 ∨ r₀ ≤ u j` + $\sum_{u_j \neq 0} 1/u_j = \infty$ + `¬ IsInArithProg Λ`.
   - `isGaborPhaseRetrievalSet_l2Pos_of_not_summable_inv_on_set` (lines 644--674): **unrestricted set-level**
     repair requiring only `U ⊆ Ici 0`, `¬ Summable (fun u : ↑(U \ {0}) ↦ 1 / (u : ℝ))`, and
     `¬ IsInArithProg Λ` (proved via the dichotomy: bounded away from `0` vs `AccPt 0 (𝓟 (-U))`).
   - `isGaborPhaseRetrievalSet_l2Pos_of_injOn_not_summable_inv` (lines 681--701): **unrestricted injective-sequence**
     repair dropping the `r₀` lower bound when `Set.InjOn u {j | u j ≠ 0}` holds.

---

### Strict Mathematical Generalizations (Not Formalization notes)

The following formalizations strictly weaken redundant hypotheses or strengthen conclusions relative to
the source while keeping every original case intact:
- `Papers.arxiv_2308_05722.lemma_lattice` (`Basic.lean:1206-1210`): omits the redundant assumptions `D ≠ {0}`
  and `d' ∈ D` from Lemma 2.1 (`lma:lattice`, `main.tex:215-221`).
- `Papers.arxiv_2308_05722.isInArithProg_triple_iff_exists_rat` (`Basic.lean:531-567`) and
  `Papers.arxiv_2308_05722.doesOperatorPhaseRetrieval_wrightSelfAdjointOp_triple_iff` (`WrightPauli.lean:598-630`):
  weaken `α < β < γ` (`thm:wright`, `main.tex:190`) to `β ≠ γ`.
- `Papers.arxiv_2308_05722.periodicity_of_norm_exp_eq_one` and `zeroMult_sub_periodic_of_norm_eq`
  (`HolomorphicPhaseRetrieval.lean:437-566`): omit the redundant hypothesis `x ≠ y` from Lemma 2.2
  (`lma:periodicity`, `main.tex:266-272`).
- `Papers.arxiv_2308_05722.isPhaseRetrievalSet_rotatedLines_of_not_isInArithProg`
  (`HolomorphicPhaseRetrieval.lean:980-994`): establishes sufficiency of `¬ IsInArithProg Λ` for
  **any** set $\mathcal{F}$ of entire functions (incorporating Remark 2.4, `main.tex:393-395`), while
  `isPhaseRetrievalSet_rotatedLines_iff` replaces vector-space + $\mathcal{E}(\mathbb{C}^*)$ with
  closure under `+`, `•`, and `expSystem ({0}ᶜ) ⊆ ℱ` (recoverable from `Submodule` via
  `isPhaseRetrievalSet_submodule_rotatedLines_iff`).

## Source & Attribution

- **Title**: *Arithmetic progressions and holomorphic phase retrieval*
- **Author(s)**: Lukas Liehr
- **Source**: [https://arxiv.org/abs/2308.05722](https://arxiv.org/abs/2308.05722) (latest arXiv record: [`arXiv:2308.05722v2`](https://arxiv.org/abs/2308.05722v2), 2024-08-13); DOI: [10.1112/blms.13134](https://doi.org/10.1112/blms.13134); Journal reference: Bull. London Math. Soc. 56, 11 (2024) pp.3316-3330
- **Copyright**: Copyright © 2023–2024 Lukas Liehr (retained by the original author(s) / copyright holder(s) under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2308_05722/` and `Papers/arxiv-2308.05722/**/*.lean`) and accompanying `README.md` is a modified, adapted work generated autonomously by AI from the source preprint: informal definitions, lemmas, and theorems were translated into Lean 4 declarations with machine-checked proofs (and any formalization discrepancies recorded in `## Formalization Notes`). Nothing in this formalization implies endorsement by, or affiliation with, the original authors or copyright holders.

## Summary

- **Package modules**: [`Papers/arxiv_2308_05722/`](Papers/arxiv_2308_05722/) (`module Papers.arxiv_2308_05722`, namespace `Papers.arxiv_2308_05722`).
- **Library reuse**: built directly over `Mathlib`, `TauCeti`, and `PaperLib` modules (`PaperLib.Analysis.Gabor`, `PaperLib.Analysis.SeipSamplingInterpolation.BeurlingDensity.UniformlyDiscrete`, `PaperLib.Analysis.Complex.HardySpace.HalfPlane`, `PaperLib.Analysis.CoronaCauchyBeltrami`, `PaperLib.Analysis.LaplaceTransform.PaleyWiener`, `PaperLib.Analysis.LaplaceTransform.LerchLaplaceUniqueness`).
- **Formalization notes**: 3 mathematical inaccuracies found and proved false in the original paper (Pólya--Szegő Blaschke theorem `thm:ps`, Laplace uniqueness criterion `cor:laplace_polya`, and causal $L^2(\mathbb{R}_+)$ Gabor phase retrieval `thm:main_laplace`); formal counterexamples and sharp amended theorems are documented in `## Formalization Notes`.

## Module Architecture & Dependency DAG

```
Basic (phase equiv, IsPhaseRetrievalSet, expSystem, IsInArithProg, perturbedArithProg, fracMod, lma:lattice)
  │
  ▼
HolomorphicPhaseRetrieval (rotatedLines, zeroMult, lma:periodicity, thm:main, Remarks 2.3–2.4)
  │
  ▼
GaborBargmann (liehrGaussian, gaborTransform, bargmannTransform, lma:GBLrelation pt.1, rot2D, thm:gabor_impl)
  ├───────────────────────────────┐
  ▼                               ▼
WrightPauli                 GaborLaplace (L2Pos, L2Icc, lma:GBLrelation pt.2, thm:general_laplace,
(DoesOperatorPhaseRetrieval,  ▲           Erratum 3 / thm:main_laplace, cor:perturb, L2HardyPos)
 Pauli counterexample,        │
 wrightOp/SelfAdjoint,        │
 thm:wright)                  │
                              │
CausalLaplace ──▶ LaplaceBlaschke (Cayley RHP↔D, Erratum 1 / thm:ps, Erratum 2 / cor:laplace_polya)
```

| File | LOC | Mathematical Scope |
|:--- | ---: |:--- |
| [`Basic.lean`](Papers/arxiv_2308_05722/Basic.lean) | 1267 | `Gabor.PhaseEquiv` / `LpPhaseEquiv` unit-scalar bridges, `IsPhaseRetrievalSet`, `expSystem` linear independence, `IsInArithProg` invariance & triple ratio criterion, `perturbedArithProg`, `Metric.IsUniformlyDiscrete` helpers, `fracMod`, and `lemma_lattice` |
| [`CausalLaplace.lean`](Papers/arxiv_2308_05722/CausalLaplace.lean) | 694 | Closed subspace `L1Pos`, `oneSidedLaplace` holomorphy/boundedness/continuity on $\mathbb{H}$ / $\overline{\mathbb{H}}$, causal convolution identity, `IsLaplaceUniquenessSet`, Lerch's theorem ($a\mathbb{N} + b$), classical uniqueness on $(0, \infty)$ |
| [`LaplaceBlaschke.lean`](Papers/arxiv_2308_05722/LaplaceBlaschke.lean) | 1220 | Cayley transport `rhpToDisk` / `diskToRhp`, disc-RHP Blaschke equivalence, Note 1 counterexample + sharp `thm:ps` repairs, Note 2 repeated & $u_j \to 0^+$ counterexamples + sharp `cor:laplace_polya` repairs |
| [`HolomorphicPhaseRetrieval.lean`](Papers/arxiv_2308_05722/HolomorphicPhaseRetrieval.lean) | 1122 | `rotatedLineSet` / `rotatedLines`, `zeroMult`, zero-free exponential quotients, `lma:periodicity` (Lemma 2.2), full `thm:main` characterization, accumulation-point & subset remarks (Remarks 2.3–2.4) |
| [`GaborBargmann.lean`](Papers/arxiv_2308_05722/GaborBargmann.lean) | 719 | `liehrGaussian`, `gaborTransform`, symplectic Fourier identity, `bargmannTransform`, `bargmannSpace`, $\mathcal{E}(\mathbb{C}) \subseteq \mathcal{B}(L^2(\mathbb{R}))$, `lma:GBLrelation` part 1, `rot2D`, `thm:gabor_impl` |
| [`GaborLaplace.lean`](Papers/arxiv_2308_05722/GaborLaplace.lean) | 894 | `L2Pos`, `L2Icc` & strict inclusions, `lma:GBLrelation` part 2, `thm:general_laplace`, Note 3 counterexample + four sharp `thm:main_laplace` repairs, `cor:perturb` & uniform discreteness, `L2HardyPos` transfer |
| [`WrightPauli.lean`](Papers/arxiv_2308_05722/WrightPauli.lean) | 706 | `DoesOperatorPhaseRetrieval`, invariance under equivalences, Pauli $\{I, \mathfrak{F}\}$ counterexample, `wrightOp` & `wrightSelfAdjointOp` self-adjointness, `thm:wright`, self-adjoint Wright conjecture witness |
| [`Papers/arxiv_2308_05722/`](Papers/arxiv_2308_05722/) | — | Pure-import umbrella re-exporting all 7 modules |

## Source Correspondence Table

| Source Item (`main.tex`) | Lean Declaration(s) | Module | Notes |
|:--- |:--- |:--- |:--- |
| Phase equiv & uniqueness sets (Sec. 1.1, `:84-91`) | `phaseEquiv_iff_exists_unit`, `IsPhaseRetrievalSet`, `IsPhaseRetrievalSet.anti` | `Basic` | Exact unit-scalar equivalence and uniqueness-set predicate |
| Exponential system & linear independence (`:106, 318`) | `expSystem`, `linearIndependent_exp_mul`, `linearIndepOn_expSystem` | `Basic` | Dedekind linear independence over $\mathbb{C}$ |
| Arithmetic progression definition (`:106, 294`) | `IsInArithProg`, `isInArithProg_iff_exists_pos`, `three_le_encard_of_not_isInArithProg` | `Basic` | Includes degenerate case $a = 0$ |
| Perturbed progression (Eq. (1), `eq:perturbation`, `:112-116`) | `perturbedArithProg`, `not_isInArithProg_perturbedArithProg`, `isUniformlyDiscrete_perturbedArithProg` | `Basic` | Non-containment in any AP + uniform discreteness |
| **Theorem 1.1 (`thm:main`, `:108-110, 293-375`)** | `not_isPhaseRetrievalSet_rotatedLines_of_isInArithProg`, `isPhaseRetrievalSet_rotatedLines_of_not_isInArithProg`, `isPhaseRetrievalSet_rotatedLines_iff`, `isPhaseRetrievalSet_submodule_rotatedLines_iff`, `isPhaseRetrievalSet_entire_rotatedLines_iff` | `HolomorphicPhaseRetrieval` | Exact `iff`; sufficiency holds for arbitrary entire sets |
| **Theorem 1.2 (`thm:gabor_impl`, `:133-135`)** | `isGaborPhaseRetrievalSet_rot2D_iff`, `isGaborPhaseRetrievalSet_univ_prod_iff`, `isGaborPhaseRetrievalSet_univ_prod_univ_iff` | `GaborBargmann` | Parallel lines & rotated lines in $L^2(\mathbb{R})$ |
| Intermediate space inclusions (`:146-148`) | `L2Pos`, `L2Icc`, `l2Icc_ssubset_l2Pos`, `l2Pos_ssubset_univ` | `GaborLaplace` | $L^2[0, c] \subsetneq L^2(\mathbb{R}_+) \subsetneq L^2(\mathbb{R})$ for $c > 0$ |
| **Theorem 1.3 (`thm:main_laplace`, `:150-156`)** | `exists_counterexample_gabor_laplace_repeated`, `isGaborPhaseRetrievalSet_l2Pos_of_not_summable_div_one_add_sq`, `isGaborPhaseRetrievalSet_l2Pos_of_not_summable_inv_of_le`, `isGaborPhaseRetrievalSet_l2Pos_of_not_summable_inv_on_set`, `isGaborPhaseRetrievalSet_l2Pos_of_injOn_not_summable_inv` | `GaborLaplace` | **Note 3**: counterexample + Blaschke, bounded, set, and `InjOn` repairs |
| **Corollary 1.4 (`cor:perturb`, `:160-162`)** | `isGaborPhaseRetrievalSet_l2Pos_perturbed`, `isUniformlyDiscrete_int_prod_perturbed`, `isUniformlyDiscrete_euclideanFin2_int_prod_perturbed` | `GaborLaplace` | Arbitrarily coarse $\alpha\mathbb{Z} \times \beta\tilde{\mathbb{Z}}$ |
| Hardy space remark (`:166`) | `L2HardyPos`, `norm_gaborTransform_fourierTransform`, `isGaborPhaseRetrievalSet_l2HardyPos_sympSwap_iff`, `isGaborPhaseRetrievalSet_l2HardyPos_of_isLaplaceUniquenessSet`, `isGaborPhaseRetrievalSet_l2HardyPos_perturbed` | `GaborBargmann`, `GaborLaplace` | Symplectic Gabor-Fourier transfer to $\mathcal{H}^2(\mathbb{R})$ |
| Pauli counterexample (`:171-179`) | `DoesOperatorPhaseRetrieval`, `not_doesOperatorPhaseRetrieval_singleton_id`, `not_doesOperatorPhaseRetrieval_id_fourier` | `WrightPauli` | Explicit $\{I, \mathfrak{F}\}$ non-uniqueness |
| **Theorem 1.5 (`thm:wright`, `:185-198, 490-502`)** | `wrightOp`, `wrightSelfAdjointOp`, `isSelfAdjoint_wrightSelfAdjointOp`, `doesOperatorPhaseRetrieval_wrightOp_image_iff`, `doesOperatorPhaseRetrieval_wrightSelfAdjointOp_image_iff`, `doesOperatorPhaseRetrieval_wrightSelfAdjointOp_triple_iff`, `doesOperatorPhaseRetrieval_wrightSelfAdjointOp_triple_iff_irrational`, `thm_wright_selfAdjoint_triple`, `exists_three_isSelfAdjoint_doesOperatorPhaseRetrieval` | `WrightPauli` | Triple criterion generalized from $\alpha < \beta < \gamma$ to $\beta \neq \gamma$ |
| Modulo-$y$ fractional part (`:205-208`) | `fracMod`, `fracMod_nonneg`, `fracMod_lt_abs`, `exists_int_fracMod_eq` | `Basic` | Totalized safely at $y = 0$ (`fracMod x 0 = x`) |
| **Lemma 2.1 (`lma:lattice`, `:215-221`)** | `lemma_lattice_pos`, `lemma_lattice` | `Basic` | Generalized by dropping redundant `D ≠ {0}` and `d' ∈ D` |
| Zero multiplicity & **Lemma 2.2 (`lma:periodicity`, `:251-291`)** | `zeroMult`, `exists_entire_mul_exp_of_zeroMult_eq`, `periodicity_of_norm_exp_eq_one`, `zeroMult_sub_periodic_of_norm_eq` | `HolomorphicPhaseRetrieval` | Standard Lean axioms quotient via `TauCeti.exists_differentiableOn_eqOn_mul_exp_of_divisor_eq`; drops `x ≠ y` |
| Remarks 2.3 & 2.4 (`rem:acc_point`, `:377-395`) | `norm_eqOn_rotatedLines_of_accPt`, `isPhaseRetrievalSet_rotatedLineSet_of_accPt`, `isPhaseRetrievalSet_rotatedLineSet_of_infinite_isBounded`, `isPhaseRetrievalSet_rotatedLines_of_not_isInArithProg` | `HolomorphicPhaseRetrieval`, `GaborBargmann` | Accumulation points and arbitrary entire families |
| Laplace transform & Lerch (`:400-412`) | `L1Pos`, `oneSidedLaplace_posConvolution`, `IsLaplaceUniquenessSet`, `IsLaplaceUniquenessSet.smul_pos`, `isLaplaceUniquenessSet_nat_mul_add`, `isLaplaceUniquenessSet_Ioi_zero` | `CausalLaplace` | Full causal $L^1(\mathbb{R}_+)$ convolution and uniqueness API |
| **Theorem 3.1 (`thm:ps`, `:414-419`)** | `rhpToDisk`, `diskToRhp`, `isBlaschkeSeq_rhpToDisk_iff`, `exists_counterexample_polya_szego_unbounded_near_zero`, `summable_re_div_one_add_norm_sq_of_isBoundedHolomorphicOn`, `summable_cos_arg_div_norm_of_isBoundedHolomorphicOn`, `summable_cos_div_of_polar_of_isBoundedHolomorphicOn` | `LaplaceBlaschke` | **Note 1**: near-0 counterexample + sharp Blaschke & away-from-0 repairs |
| **Corollary 3.2 (`cor:laplace_polya`, `:423-429`)** | `exists_counterexample_laplace_polya_repeated`, `exists_counterexample_laplace_polya_injective_near_zero`, `isLaplaceUniquenessSet_of_not_summable_div_one_add_sq`, `isLaplaceUniquenessSet_of_not_summable_inv_of_le`, `isLaplaceUniquenessSet_of_not_summable_on_set` | `LaplaceBlaschke` | **Note 2**: repeated and $u_j \to 0^+$ counterexamples + adjusted formulations |
| **Lemma 3.3 (`lma:GBLrelation`, `:445-450`)** | `gaborTransform_eq_exp_mul_bargmannTransform`, `gaborTransform_eq_liehrGaussian_mul_oneSidedLaplace`, `gaborTransform_neg_freq_eq_bargmann_and_laplace` | `GaborBargmann`, `GaborLaplace` | Full Bargmann--Gabor--Laplace chain |
| Invariance property (`:459`) | `phaseEquiv_linearMap_iff`, `lpPhaseEquiv_linearMap_iff`, `isPhaseRetrievalSet_comp_injective`, `doesOperatorPhaseRetrieval_comp_equiv_iff` | `Basic`, `WrightPauli` | Invariance across $L^p$, function spaces, and operators |
| **Theorem 3.4 (`thm:general_laplace`, `:461-463`)** | `isGaborPhaseRetrievalSet_l2Pos_of_isLaplaceUniquenessSet` | `GaborLaplace` | Exact statement holds without modification |

## Verification Commands

Run sequentially from repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system PaperLib Papers
lake exe axioms --module 'Papers.arxiv_2308_05722'
```
