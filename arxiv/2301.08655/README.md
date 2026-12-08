# Implementations of Derivations on the Quantum Annulus (`arXiv:2301.08655`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of *Implementations of Derivations on the Quantum Annulus* by Slawomir Klimek, Matt McBride, and Kaoru Sakai (`Implem_Der_Annulus.tex` and `figure1.eps.png`).

## Source & Attribution

- **Title**: *Implementations of Derivations on the Quantum Annulus*
- **Author(s)**: Slawomir Klimek, Matt McBride, Kaoru Sakai
- **Copyright**: Copyright © 2023 Slawomir Klimek, Matt McBride, Kaoru Sakai (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.08655v1 (`arXiv:2301.08655v1`); arXiv math.OA (2023), submitted 2023-01-20
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled mathematical definitions, constructions, lemmas, propositions, theorems, and remarks in `Implem_Der_Annulus.tex` (with the 8-region decomposition illustrated in `figure1.eps.png`) are formalized in `Papers/arxiv-2301.08655/` inside `namespace Papers.arxiv_2301_08655`, verified with zero `sorry`s strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) — no external axioms or megatheorems are used.

Six statement discrepancies identified in the source text are formalized in sharply repaired form (with `Papers.arxiv_2301_08655.hasCompactParametrices_exp` and `Papers.arxiv_2301_08655.hasCompactParametrices_perturb` capturing the main compactness and perturbation results under repaired hypotheses), paired with constructive counterexamples to the literal source statements under standard Lean axioms and a joint non-vacuity witness (`Papers.arxiv_2301_08655.repaired_compact_inverse_nonvacuous`); see [Formalization Notes](#formalization-notes) for the complete analysis.

## Module Map

- [`Papers/arxiv_2301_08655/`](Papers/arxiv_2301_08655/): Umbrella module importing and re-exporting all 11 modules below.
- [`CombinatorialBounds.lean`](Papers/arxiv_2301_08655/CombinatorialBounds.lean) (`Implem_Der_Annulus.tex` Sections 4.1–4.2): Combinatorial half-integer product `qProd` (Lemma 1: `qProd_eq_odd_prod`, `one_le_qProd`, `qProd_le_two_mul_choose`, `qProd_le_max_one_two_mul_choose`, `qProd_div_qProd_le_qProd`, `qProd_div_qProd_le`), binomial exponential sum `iSum` (Lemma 3: `iSum_le`), and uniform shifted-product bound `jSum` (Lemma 2: `jSum_le`).
- [`DerivationImplementation.lean`](Papers/arxiv_2301_08655/DerivationImplementation.lean) (`Implem_Der_Annulus.tex` Section 2): Generalized implementations `DerivationImplementation` (`(dom(D), D, i)`) of `⋆`-subalgebra derivations `IsStarSubalgebraDerivation`, commutator case `DerivationImplementation.ofSelf`, Fredholm/compact-parametrix predicates `HasBoundedRightInverse`, `HasCompactRightInverse`, `HasCompactParametrices` (with bounded-perturbation permanence `.vadd_bounded` and compact resolvent `.hasCompactResolvent`), off-diagonal Dirac operator `.offDiagDirac`, even spectral triple `.evenSpectralTriple` / `.evenSpectralTriple_of_hasCompactParametrices` on `GradedHilbertSpace H₁ H₂`, and GNS implementation `.ofGNS`.
- [`AnnulusOperators.lean`](Papers/arxiv_2301_08655/AnnulusOperators.lean) (`Implem_Der_Annulus.tex` Section 3.1): Bilateral shift unitary `shiftV` and powers `shiftPow` on `L2Z = ℓ²(ℤ, ℂ)`, label operator `labelOp` with `labelOp_shiftV`, bounded diagonal operators `diagOp`, dense finitely supported subspace `c00Submodule`, and sequence algebras `IsConvergentSeq` (`c(ℤ)`), `IsEventuallyConst` (`c₀₀⁺⁺(ℤ)`), `IsEventuallyZero` (`c₀₀(ℤ)`).
- [`QuantumAnnulus.lean`](Papers/arxiv_2301_08655/QuantumAnnulus.lean) (`Implem_Der_Annulus.tex` Section 3.1): Quantum annulus `C⋆`-algebra `quantumAnnulusAlg`, dense Laurent `⋆`-subalgebra `laurentAnnulusSubalg`, Fourier coefficients `opFourierCoeff`, finite Fourier expansion `laurentAnnulus_fourier_decomp`, and `dense_laurentAnnulusSubalg`.
- [`KernelEstimates.lean`](Papers/arxiv_2301_08655/KernelEstimates.lean) (`Implem_Der_Annulus.tex` Section 4.1 & `figure1.eps.png`): Kernel definitions `qKernelPosEntry`, `qKernelEntry` (with negative-mode reflection symmetry `qKernelEntry_neg_sq`), eight-region Hilbert–Schmidt summability `summable_qKernelPosEntry_sq`, Hilbert–Schmidt operators `qKernelOp` via `HilbertBasis.columnOperator`, compactness `isCompactOperator_qKernelOp`, and convergence `‖Q_n‖_{HS} → 0` as `n → ±∞` (`tendsto_hilbertSchmidtNorm_qKernelOp_atTop`, `tendsto_hilbertSchmidtNorm_qKernelOp_atBot`).
- [`WeightedGNS.lean`](Papers/arxiv_2301_08655/WeightedGNS.lean) (`Implem_Der_Annulus.tex` Sections 3.3–3.4): Summable weights `IsSummablePosWeight` / `IsNormalizedWeight`, weighted Hilbert sequence and Fourier spaces `WeightedSeqSpace` (`ℓ²_w(ℤ)`) and `WeightedFourierSpace` (`H_w`), faithful invariant states `tauWeight` (`τ_w`), isometric GNS identification `gnsEquivWeightedFourier`, left-multiplication representation `leftMulRep` (`π_w`), and rotation unitaries `rotUnitary` (`V_θ^w`).
- [`Parametrices.lean`](Papers/arxiv_2301_08655/Parametrices.lean) (`Implem_Der_Annulus.tex` Sections 3.5 & 4): Formal mode parametrices `modeQKernel` / `modeQSeq`, algebraic two-sided inversion `modeDDiff_modeQSeq` and `modeQSeq_modeDDiff` on `c₀₀(ℤ)`, exponential weights `expWeight`, `expMu`, `betaStdC`, `alphaExp`, mode operators `modeQOp`, and repaired closure containment/inversion `modeQOp_mem_closure`, `modeQOp_closure_right_inv`, `modeQOp_closure_left_inv`.
- [`CovariantDerivations.lean`](Papers/arxiv_2301_08655/CovariantDerivations.lean) (`Implem_Der_Annulus.tex` Section 3.2): Rotation automorphisms `rotAut` (`ρ_θ`), covariant derivations `covDeriv` (`δ_β`), uniqueness/classification `eq_covDeriv_of_isCovariantDerivation`, and linear growth estimates `exists_norm_derivSeq_le` / `exists_pos_const_le_norm_derivSeq`.
- [`WeightedImplementations.lean`](Papers/arxiv_2301_08655/WeightedImplementations.lean) (`Implem_Der_Annulus.tex` Sections 3.3–3.5): Covariant weighted implementations `IsCovariantWeightedImpl`, `AlphaCondition`, explicit formula `weightedDerivOp` and characterization `eq_weightedDerivOp_of_isCovariantWeightedImpl` (Proposition 1), Fourier decomposition `weightedDerivOp_eq_sum` (Proposition 2) via `modeD` / `muOfRatio`, closability (`isClosable_modeD`, `isClosable_weightedDerivOp`), core equality `modeD00_closure_eq_modeD_closure` and `weightedDerivOp00_closure_eq_weightedDerivOp_closure` (`\bar D = \bar D_{00}`), and `mem_weightedDerivOp_closure_domain_iff`.
- [`CompactInverse.lean`](Papers/arxiv_2301_08655/CompactInverse.lean) (`Implem_Der_Annulus.tex` Sections 3.5 & 4.1): Mode closure bridge (`modeQOp_mem_modeD_closure`, `modeQOp_modeD_closure_right_inv`, `modeQOp_modeD_closure_left_inv`), compact direct-sum inverse `fullQOp` (`isCompactOperator_fullQOp`, `closure_weightedDerivOp_fullQOp`, `fullQOp_closure_weightedDerivOp`), main repaired theorem `hasCompactParametrices_exp` (Theorem 1), and repaired perturbation theorem `hasCompactParametrices_perturb`.
- [`ErrataCounterexamples.lean`](Papers/arxiv_2301_08655/ErrataCounterexamples.lean): Constructive counterexamples for all six source discrepancies (`erratum_lem1_item2_counterexample`, `erratum_lem1_item3_counterexample`, `erratum_parametrices_L413_counterexample`, `erratum_parametrices_L413_modeQOp_not_mem`, `erratum_compact_inverse_pos_counterexample`, `erratum_compact_inverse_pos_hsNorm_counterexample`, `erratum_compact_inverse_neg_counterexample`, `erratum_compact_inverse_neg_hsNorm_counterexample`, `erratum_remark_L678_counterexample`) and standing-hypothesis non-vacuity witness `repaired_compact_inverse_nonvacuous`.

## Verification

Run the following scoped checks from the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2301_08655'
lake exe axioms --module 'Papers.arxiv_2301_08655'
```

## Formalization Notes

### Formalization Errata and Statement Notes (`arXiv:2301.08655`)

This document records six statement discrepancies encountered when formalizing *Implementations of Derivations on the Quantum Annulus* by Slawomir Klimek, Matt McBride, and Kaoru Sakai (`arXiv:2301.08655`, submitted 2023-01-20; source file `Implem_Der_Annulus.tex`), together with the corresponding sharp repairs proved in Lean 4, constructive counterexamples verified under standard Lean axioms in `Papers/arxiv-2301.08655/ErrataCounterexamples.lean`, and two proof-adaptation notes.

---

### 1. Mapping Condition on Formal Mode Parametrices (`Implem_Der_Annulus.tex:413`)

- **Source statement**: In Section 3.5 (line 413), the paper writes
  $$Q_n : c_{00}(\mathbb{Z}) \to \mathrm{dom}(D),$$
  stating that for $g \in c_{00}(\mathbb{Z})$ the sums defining $Q_n g$ are finite and the resulting sequence $(Q_n g)(l)$ is eventually constant.
- **Discrepancy**: For $\beta(k) = k + \tfrac{1}{2}$ and the exponential choice $\mu(l) = e^{-\gamma l / 2}$ with $\gamma > 0$ used in Section 4 (`Implem_Der_Annulus.tex:461-464`), the kernel for $n \ge 0$ contains the factor $\mu(j)/\mu(l) = e^{-(\gamma/2)(j - l)}$. Applying $Q_0$ to the basis vector $g = \delta_0 \in c_{00}(\mathbb{Z})$ with $\gamma = 5$ gives $(Q_0 \delta_0)(l) = 2 e^{5l/2}$ for all $l \le 0$, which decays exponentially as $l \to -\infty$ and is therefore neither eventually constant nor in $\mathrm{dom}(D_0) = c_{00}^{++}(\mathbb{Z})$.
- **Counterexamples**:
  - `Papers.arxiv_2301_08655.erratum_parametrices_L413_counterexample` (sequence level: `IsEventuallyZero g ∧ ¬ IsEventuallyConst (modeQSeq betaStdC (expMu 5) 0 g)`).
  - `Papers.arxiv_2301_08655.erratum_parametrices_L413_modeQOp_not_mem` (operator-domain level at `(b, a, γ) = (1, 3, 5)`).
- **Sharp repair**: While $Q_n$ does not map $c_{00}(\mathbb{Z})$ into the unclosed core domain $\mathrm{dom}(D_n) = c_{00}^{++}(\mathbb{Z})$, left-truncation shows that $Q_n(c_{00}(\mathbb{Z})) \subseteq \mathrm{dom}(\bar D_n)$, and by closedness and density $Q_n(\ell^2_{w_b}(\mathbb{Z})) \subseteq \mathrm{dom}(\bar D_n)$ with $\bar D_n(Q_n g) = g$ and $Q_n(\bar D_n f) = f$ (`modeQOp_mem_modeD_closure`, `modeQOp_modeD_closure_right_inv`, `modeQOp_modeD_closure_left_inv` in `Parametrices.lean` and `CompactInverse.lean`).

---

### 2. Endpoint Case $l = 0$ in Binomial Bound (Lemma 1, item (2), `Implem_Der_Annulus.tex:483-486`)

- **Source statement**: Lemma 1 item (2) states for $0 \le l \le n$ that
  $$q_n(l) \le 2l \binom{2n}{2l}.$$
- **Discrepancy**: When $l = 0$ (for example $n = 1, l = 0$), the left-hand side is $q_n(0) = 1$, whereas the right-hand side is $2 \cdot 0 \cdot \binom{2n}{0} = 0$.
- **Counterexample**:
  - `Papers.arxiv_2301_08655.erratum_lem1_item2_counterexample` (`n = 1, l = 0`).
- **Sharp repair**: The bound $q_n(l) \le 2l \binom{2n}{2l}$ holds for all $1 \le l \le n$ (`Papers.arxiv_2301_08655.qProd_le_two_mul_choose`), and the uniform estimate $q_n(l) \le \max(1, 2l)\binom{2n}{2l}$ holds for all $0 \le l \le n$ (`Papers.arxiv_2301_08655.qProd_le_max_one_two_mul_choose` in `CombinatorialBounds.lean`).

---

### 3. Ratio Bound (Lemma 1, item (3), `Implem_Der_Annulus.tex:487-490`, proof lines `728-731`)

- **Source statement**: Lemma 1 item (3) states for $0 \le j \le l \le n$ that
  $$\frac{q_n(j)}{q_n(l)} \le \binom{2n}{2l},$$
  and the proof at lines 728–731 instead writes $\frac{q_n(j)}{q_n(l)} \le \binom{2l}{2j}$.
- **Discrepancy**: At $(n, l, j) = (2, 2, 1)$, $q_2(1) = 9$ and $q_2(2) = 1$, so $q_2(1)/q_2(2) = 9$, which exceeds both $\binom{4}{4} = 1$ and $\binom{4}{2} = 6$. In line 721 of the proof, the denominator products omit a factor that matches the $(2j)$-factor in item (2).
- **Counterexample**:
  - `Papers.arxiv_2301_08655.erratum_lem1_item3_counterexample` (`(n, l, j) = (2, 2, 1)`).
- **Sharp repair**: For all $0 \le j \le l \le n$, we prove the exact ratio comparison $q_n(j)/q_n(l) \le q_l(j)$ (`Papers.arxiv_2301_08655.qProd_div_qProd_le_qProd`), which combines with the repaired item (2) to yield
  $$\frac{q_n(j)}{q_n(l)} \le \max(1, 2j)\binom{2l}{2j}$$
  (`Papers.arxiv_2301_08655.qProd_div_qProd_le` in `CombinatorialBounds.lean`), sufficient to close all downstream $D_3$ estimates.

---

### 4. Factor-2 Convergence Condition for $n \ge 0$ (Theorem 1, `Implem_Der_Annulus.tex:507-513`)

- **Source statement**: Theorem 1 assumes $\gamma > a > b$ (with $a, b, \gamma > 0$ from line 463) and
  $$\exp\!\left(-\frac{a - b}{2}\right) + \exp\!\left(-\frac{\gamma + a}{2}\right) < 1,$$
  concluding that $\|Q_n\|_{\mathrm{HS}} \to 0$ as $n \to \pm\infty$.
- **Discrepancy**: In the proof's $S_{D1}$ and $S_{D3}$ estimates (lines 630–634 and 663–671), pairing $\binom{2n}{2j}$ with $(2n+1)$ or changing variables $2j \mapsto j$, $2l \mapsto l$ replaces $e^{-(\gamma+a)/2}$ by $2 e^{-(\gamma+a)/2}$ (cf. the two equal exponential contributions in $\bigl(e^{-(\gamma+a)/2} + e^{-(a-b)/2}\bigr)^{2n}$ vs. the missing factor of $2$ in the statement). Without the factor $2$ on the second exponential, the hypothesis at line 510 does not force $\|Q_n\|_{\mathrm{HS}} \to 0$: for $(a, b, \gamma) = (101/100, 1/100, 102/100)$, we have $0 < b < a < \gamma$ and $e^{-1/2} + e^{-203/200} < 1$, yet the single kernel entry `qKernelPosEntry a b γ (2m) (-4m) (-m)^2` diverges to $+\infty$ as $m \to \infty$, forcing $\|Q_{2m}\|_{\mathrm{HS}} \to \infty$.
- **Counterexamples**:
  - `Papers.arxiv_2301_08655.erratum_compact_inverse_pos_counterexample` (diverging kernel square sum).
  - `Papers.arxiv_2301_08655.erratum_compact_inverse_pos_hsNorm_counterexample` (diverging Hilbert–Schmidt norm `hilbertSchmidtNorm`).
- **Sharp repair**: Strengthen the positive-mode convergence condition to
  $$\exp\!\left(-\frac{a - b}{2}\right) + 2\exp\!\left(-\frac{\gamma + a}{2}\right) < 1,$$
  under which $\|Q_n\|_{\mathrm{HS}} \to 0$ as $n \to +\infty$ (`tendsto_hilbertSchmidtNorm_qKernelOp_atTop` in `KernelEstimates.lean`).

---

### 5. Dual Convergence Condition for $n < 0$ (Theorem 1, `Implem_Der_Annulus.tex:507-513`, proof line `534`)

- **Source statement**: Theorem 1 states a single inequality involving $\gamma + a$, and line 534 reduces $n < 0$ to $n \ge 0$ by substituting $j \mapsto -l$, $l \mapsto -j$, and $n \mapsto -n - 1$.
- **Discrepancy**: In the Hilbert–Schmidt kernel `qKernelEntry` for $n = -m - 1 < 0$, the substitution $j \mapsto -l$, $l \mapsto -j$ interchanges the weight parameters $w(l) = e^{-a|l|}$ and $w'(j) = e^{-b|j|}$, turning $(a, b)$ into $(-b, -a)$ while preserving $\gamma$ (`qKernelEntry_neg_sq` in `KernelEstimates.lean`). Consequently $\gamma + a$ is replaced by $\gamma - b$ in the $n < 0$ exponential condition. At $(a, b, \gamma) = (11, 10, 111/10)$, both $0 < b < a < \gamma$ and the $n \ge 0$ condition $e^{-(a - b)/2} + 2 e^{-(\gamma + a)/2} < 1$ hold, yet the single entry `qKernelEntry a b γ (-2m - 1) m (4m)^2` diverges to $+\infty$ as $m \to \infty$, forcing $\|Q_{-2m-1}\|_{\mathrm{HS}} \to \infty$.
- **Counterexamples**:
  - `Papers.arxiv_2301_08655.erratum_compact_inverse_neg_counterexample`.
  - `Papers.arxiv_2301_08655.erratum_compact_inverse_neg_hsNorm_counterexample`.
- **Sharp repair and joint non-vacuity**: Add the dual factor-2 hypothesis
  $$\exp\!\left(-\frac{a - b}{2}\right) + 2\exp\!\left(-\frac{\gamma - b}{2}\right) < 1$$
  for $n \to -\infty$ (`tendsto_hilbertSchmidtNorm_qKernelOp_atBot` in `KernelEstimates.lean`), yielding `hasCompactParametrices_exp` (`CompactInverse.lean`). Joint satisfiability of all standing and repaired hypotheses is witnessed constructively at $(b, a, \gamma) = (1, 3, 5)$ in `Papers.arxiv_2301_08655.repaired_compact_inverse_nonvacuous`.

---

### 6. Weight-Decay Hypothesis for Bounded Perturbations (`Implem_Der_Annulus.tex:678-680`)

- **Source statement**: The Remark at lines 678–680 asserts that by bounded perturbation invariance, if $\beta(l) = \beta_\infty l + \tilde\beta(l)$ and $\alpha(l) = e^{-\gamma/2} \beta_\infty l + \tilde\alpha(l)$ with $\beta_\infty \ne 0$ and $\tilde\alpha(l), \tilde\beta(l)$ bounded, then the corresponding operator $D$ from $H_{w_a}$ to $H_{w_b}$ has compact parametrices.
- **Discrepancy**: In the setting of Theorem 1 we necessarily have $a > b$, so the domain Hilbert space $H_{w_a}$ carries a strictly faster-decaying weight than the codomain Hilbert space $H_{w_b}$, with norm ratio $\sqrt{w_b(l)/w_a(l)} = e^{((a - b)/2)|l|} \to \infty$ as $|l| \to \infty$. A merely bounded perturbation $\tilde\beta(l)$ or $\tilde\alpha(l)$ therefore alters $D$ by an operator scaling modes by $e^{((a - b)/2)|l|}$, which is unbounded from $H_{w_a}$ to $H_{w_b}$. Specifically, for $(b, a, \gamma) = (1, 3, 5)$ and $\beta(k) = \beta_{\mathrm{std}}(k) + \mathbf{1}_{\{0\}}(k)$, $\alpha(k) = e^{-5/2} \beta_{\mathrm{std}}(k)$, all nonvanishing, `IsConvergentSeq`, and `AlphaCondition` requirements hold and $\|\beta - \beta_{\mathrm{std}}\|_\infty \le 1$, yet the difference $D_{\beta,\alpha} - D_{\beta_{\mathrm{std}}, \alpha_{\mathrm{exp}}}$ sends unit basis vectors $e^{i n \theta} E_{-n} \in \mathcal{A} \subset H_{w_3}$ to vectors of $H_{w_1}$-norm $e^n \to \infty$.
- **Counterexample**:
  - `Papers.arxiv_2301_08655.erratum_remark_L678_counterexample` (`(b, a, γ) = (1, 3, 5)`).
- **Sharp repair**: In `CompactInverse.lean`, `hasCompactParametrices_perturb` establishes compact parametrices for $\beta(l) = \beta_0 \beta_{\mathrm{std}}(l)$ ($\beta_0 \ne 0$) and $\alpha(l) = \beta_0 e^{-\gamma/2} \beta_{\mathrm{std}}(l) + \hat\alpha(l)$ whenever $\hat\alpha$ satisfies the weighted decay bound $\|\hat\alpha(l)\| \le C e^{-((a - b)/2)|l|}$, ensuring `perturbCLM : H_{w_a} →L[ℂ] H_{w_b}` is bounded with operator norm $\le C e^{a/2}$.

---

### Formalization Notes on Adapted Proof Arguments

These two notes document local adjustments in proof arguments where the paper's stated theorems remain true as written (once repaired above):

1. **Core argument $\bar D = \bar D_{00}$ (`Implem_Der_Annulus.tex:371`)**: The proof approximates the constant sequence $1$ in $\ell^2_w$ by sharp indicators $\chi_N = \mathbf{1}_{[-N, N]}$, whose discrete difference jumps by $\pm 1$ at $\pm N$ and leaves boundary terms $w'(\pm N) |\beta(\pm N)|^2$ that need not tend to $0$ for general summable positive weights $w'$ (when $|\beta(l)|$ grows linearly). The formalization in `WeightedImplementations.lean` replaces $\chi_N$ with the linear tent-ramp cutoff $\varphi_N(l) = \max(0, \min(1, 2 - |l|/N))$, which uniformly bounds $|\beta(l)| |\varphi_N(l) - \varphi_N(l+1)| \le 3 c_2$ and closes the dominated-convergence argument for arbitrary summable positive weights $w'$.
2. **Sub-region $D_3$ bound (`Implem_Der_Annulus.tex:663-674`)**: In lines 663–671, the factor $(\frac{j}{2} - n - \frac{1}{3})^{-2}$ depends on $j$ and cannot be factored unchanged outside the inner $j$-sum as $(\frac{l}{2} - n - \frac{1}{3})^{-2}$ (and line 674 prints $S_{D2}$ for $S_{D3}$). The formalization in `KernelEstimates.lean` uses the pointwise bound $(j' - n - 1/2)^{-2} \le (n + 1/2 - l')^{-2}$ on $0 \le l' \le j' \le n$ together with `qProd_div_qProd_le` to estimate $S_{D3}$ directly.
