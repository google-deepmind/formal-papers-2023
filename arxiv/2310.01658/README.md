# arXiv:2310.01658 — *Some equations involving the gamma function*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Sebastian Eterović and Adele Padgett, *Some equations involving the gamma function* (`arXiv:2310.01658`, *Transactions of the American Mathematical Society*, 2025), proved under standard Lean axioms (`propext`, `Classical.choice`, and `Quot.sound`, with zero custom or external axioms). Open transcendence conjectures discussed in Sections 2.2 and 2.3 (`Complex.LangRohrlichConjecture`, `Complex.SchanuelConjecture`, `GammaSchanuelConjecture`, `WeakAxSchanuelGammaConjecture`, and `GammaECConjecture`) are formalized as `Prop` predicates, while all unconditional theorems, propositions, lemmas, corollaries, examples, and statement-discrepancy counterexamples of the paper are proved under standard Lean axioms inside `namespace Papers.arxiv_2310_01658` (exported via [`Papers/arxiv_2310_01658/`](Papers/arxiv_2310_01658/)) on top of `Mathlib`, `TauCeti`, and reusable `PaperLib` modules.

## Formalization Notes

The notes below record statement discrepancies noted while formalizing Sebastian Eterović and Adele Padgett, *Some equations involving the gamma function* (`arXiv:2310.01658`, `transAMS.tex`), together with the corresponding Lean counterexamples and amended theorems under standard Lean axioms in `namespace Papers.arxiv_2310_01658`.

---

### 1. Quantitative level-curve slope, phase-rate, and $z^\ast$ distance bounds (`Lemma 2.6`, `Lemma 2.7`, `Corollary 2.9`, `Remark 3.6`, `Corollary 3.9`)

1. **Source location**: `arXiv:2310.01658` (`transAMS.tex`), Lemma 2.6 (line 278), Lemma 2.7 (line 328), Corollary 2.9 (line 356), Remark 3.6 (line 788), and Corollary 3.9 (lines 816–818).
2. **Explanation**:
   - In the proof of Lemma 2.6 (lines 299–301), the denominator $\frac{1}{2} + y_r \frac{\pi^2}{6}$ from bounding $\mathrm{Im}\,\psi(x + i y_r)$ is replaced by $\frac{1}{2}$, dropping the $y_r$-dependent term. Because $\mathrm{Im}\,\psi(x + i y_r) \to \frac{\pi}{2}$ along $C_r$ as $x \to +\infty$, the actual slope satisfies $y_r'(x) = \frac{\mathrm{Re}\,\psi(x + i y_r)}{\mathrm{Im}\,\psi(x + i y_r)} \sim \frac{2}{\pi} \log x$, which is strictly smaller than the printed lower bound $2 \log \lfloor x \rfloor - 2$ for sufficiently large $x$.
   - Consequently, in Lemma 2.7 the phase rate $\frac{d}{dx} \arg \Gamma(x + i y_r(x)) = \frac{(\mathrm{Re}\,\psi)^2 + (\mathrm{Im}\,\psi)^2}{\mathrm{Im}\,\psi} \sim \frac{2}{\pi} (\log x)^2$ is strictly smaller than $2 (\log \lfloor x \rfloor - 1)^2$ for large $x$, and in Corollary 2.9 the shift distance $|z - z^\ast|$ has asymptotic order $\Theta(1 / \log |z|)$ rather than $O((\log \lfloor \mathrm{Re}\,z \rfloor)^{-2})$, exceeding $\frac{\pi}{(\log \lfloor \mathrm{Re}\,z \rfloor - 1)^2}$ for large $\mathrm{Re}\,z$.
3. **Lean counterexamples** ([`StarBounds.lean`](Papers/arxiv_2310_01658/StarBounds.lean)):
   - `Papers.arxiv_2310_01658.exists_deriv_gammaModCurve_lt_paper_bound`: exhibits $r > 0$ and $x > \mathrm{gammaModMinRe}\,r \ge \alpha$ with `deriv (gammaModCurve r) x < 2 * Real.log ⌊x⌋₊ - 2`.
   - `Papers.arxiv_2310_01658.exists_deriv_gammaPhase_lt_paper_bound`: exhibits $r > 0$ and $x > \mathrm{gammaModMinRe}\,r \ge \alpha$ with `deriv (gammaPhase r) x < 2 * (Real.log ⌊x⌋₊ - 1) ^ 2`.
   - `Papers.arxiv_2310_01658.exists_paper_bound_lt_norm_gammaStar_sub`: exhibits $z \in Q_{\alpha, 0}$ with `Real.pi / (Real.log ⌊z.re⌋₊ - 1) ^ 2 < ‖gammaStar z - z‖`.
4. **Amended statements**:
   - [`LevelCurves.lean`](Papers/arxiv_2310_01658/LevelCurves.lean): `Papers.arxiv_2310_01658.real_digamma_div_lt_deriv_gammaModCurve` ($\psi(x) / (\frac{\pi}{2} + \frac{1}{2x}) < y_r'(x)$, still tending to $+\infty$ via `tendsto_deriv_gammaModCurve_atTop`) and `Papers.arxiv_2310_01658.real_digamma_sq_div_lt_deriv_gammaPhase`.
   - [`StarBounds.lean`](Papers/arxiv_2310_01658/StarBounds.lean): `Papers.arxiv_2310_01658.norm_gammaStar_sub_le` ($\|z^\ast - z\| \le 2\pi / \psi(\mathrm{Re}\,z)$) and `Papers.arxiv_2310_01658.two_pi_div_le_norm_gammaStar_sub` (matching $\Theta(1 / \log \|z\|)$ lower bound).
   - [`PlaneCurveBoxes.lean`](Papers/arxiv_2310_01658/PlaneCurveBoxes.lean) & [`ZeroDistribution.lean`](Papers/arxiv_2310_01658/ZeroDistribution.lean): `Papers.arxiv_2310_01658.diam_closure_gammaBox_le` (repaired Remark 3.6) and `Papers.arxiv_2310_01658.ncard_zeros_Gamma_irreducible_ge` (proving Corollary 3.9 via disjoint shrinking conformal boxes along concentric circles $\|z\| = r$).

---

### 2. Rationality and non-constancy guards in `Conjecture 2.15` and `Conjecture 2.22`

1. **Source location**: `arXiv:2310.01658` (`transAMS.tex`), Conjecture 2.15 (lines 455–461) and Conjecture 2.22 (lines 570–576).
2. **Explanation**:
   - In Conjecture 2.15, the pairwise condition $z_i \notin \mathbb{Q} z_j + \mathbb{Q}$ ($i \ne j$) holds vacuously at $n = 1$. Setting $n = 1$ and $z_1 = 1$ gives $\mathrm{tr.deg.}_{\mathbb{Q}}\mathbb{Q}(1, \Gamma(1)) = 0 < 1$ (excluding $z_i \in \mathbb{Q}$ is mentioned in the surrounding discussion at line 434).
   - Similarly, in Conjecture 2.22, a constant holomorphic function $f_1(z) \equiv 1$ at $n = 1$ satisfies $f_i \notin \mathbb{Q} f_j + \mathbb{C}$ ($i \ne j$) vacuously while $\mathrm{tr.deg.}_{\mathbb{C}}\mathbb{C}(f_1, \Gamma(f_1)) = 0 < 2$.
3. **Lean counterexamples** ([`TranscendenceConjectures.lean`](Papers/arxiv_2310_01658/TranscendenceConjectures.lean)):
   - `Papers.arxiv_2310_01658.not_gammaSchanuelConjectureUnguarded` ($n = 1$, $z = [1]$).
   - `Papers.arxiv_2310_01658.not_weakAxSchanuelGammaConjectureUnguarded` ($n = 1$, $U = \mathbb{C}$, $f_1 \equiv 1$).
4. **Amended definitions** ([`TranscendenceConjectures.lean`](Papers/arxiv_2310_01658/TranscendenceConjectures.lean)):
   - `Papers.arxiv_2310_01658.GammaSchanuelConjecture` includes `∀ i, z i ∉ Set.range ((↑) : ℚ → ℂ)`.
   - `Papers.arxiv_2310_01658.WeakAxSchanuelGammaConjecture` requires $n > 0$ and each $f_i$ to be nonconstant and pole-free on $U$.

---

### 3. Omission of $p \notin \mathbb{C} Y$ in `Proposition 3.11`

1. **Source location**: `arXiv:2310.01658` (`transAMS.tex`), Proposition 3.11 (lines 890–893).
2. **Explanation**: Proposition 3.11 assumes $p(X, Y) \in \mathbb{C}[X, Y]$ is irreducible and depends on $Y$, omitting the hypothesis $p \notin \mathbb{C} Y$ that was included in Theorem 3.4. For $p(X, Y) = Y$, $p$ is irreducible with $\deg_Y p = 1 \ne 0$, whereas $\{z \in \mathbb{C} \mid \exp z = 0\} = \emptyset$.
3. **Lean counterexample** ([`ExpAnalogue.lean`](Papers/arxiv_2310_01658/ExpAnalogue.lean)):
   - `Papers.arxiv_2310_01658.exp_prop_counterexample_Y`.
4. **Amended theorem** ([`ExpAnalogue.lean`](Papers/arxiv_2310_01658/ExpAnalogue.lean)):
   - `Papers.arxiv_2310_01658.infinite_zeros_exp_of_irreducible`: adds `¬ ∃ c : ℂ, p = MvPolynomial.C c * MvPolynomial.X 1` and proves $\{z \in \mathbb{C} \mid p(z, \exp z) = 0\}$ is infinite.

---

### 4. Irreducibility convention in `Theorem 1.1` and decoupled inner modulus levels in Section 4.2

1. **Source location**: `arXiv:2310.01658` (`transAMS.tex`), Theorem 1.1 (lines 106–109) and its proof (lines 1054–1068).
2. **Explanation**:
   - Throughout Section 4, "algebraic variety" $V \subseteq \mathbb{C}^{2n}$ is used in the irreducible sense (prime vanishing ideal). For reducible algebraic sets, $V = \{X_1 = 1\} \cup \{Y_1 = 0\} \subseteq \mathbb{C}^2$ has no constant coordinate and $\dim \pi_1(V) = 1$, yet $V \cap \mathrm{graph}(\Gamma) = \{(1, 1)\}$ is not Zariski dense in $V$.
   - In lines 1054–1068, choosing a single branch index $j$ minimizing $|A_j(\mathbf{z})|$ uniformly for $|z_n| > M_1$ and setting $|\Gamma(\xi_i)| = |A_j(\boldsymbol{\xi})| / 4$ couples $\xi_i$ to $\boldsymbol{\xi}$ and can encounter modulus ties between equal-exponent branches.
3. **Lean counterexample** ([`MainTheorem.lean`](Papers/arxiv_2310_01658/MainTheorem.lean)):
   - `Papers.arxiv_2310_01658.not_zariskiDense_reducible_counterexample`.
4. **Amended theorems** ([`SectorBoxes.lean`](Papers/arxiv_2310_01658/SectorBoxes.lean), [`MainTheorem.lean`](Papers/arxiv_2310_01658/MainTheorem.lean)):
   - `Papers.arxiv_2310_01658.zariskiDense_inter_gammaGraph_of_prime` and `Papers.arxiv_2310_01658.zariskiDense_inter_gammaGraph` state irreducibility explicitly and calibrate $\xi_i$ independently at $r_{\mathrm{in}, i} = \frac{a_i}{4} r^{d_i - 1}$ with uniform shift $m = 2$.

---

### 5. Exact left-endpoint threshold $x_{\min}(r) \ge \alpha$ for constant-modulus curves (`Proposition 2.5`)

1. **Source location**: `arXiv:2310.01658` (`transAMS.tex`), Proposition 2.5 (lines 254–273).
2. **Explanation**: Proposition 2.5 states that $y_r(x)$ is defined for all $x > \alpha$. When $r > \Gamma(\alpha)$ and $\alpha < x \le \Gamma^{-1}(r)$, vertical monotonicity gives $|\Gamma(x + i y)| < \Gamma(x) \le r$ for every $y > 0$, so $C_r \cap Q_{\alpha, 0}$ meets the real axis at $x_{\min}(r) = \Gamma^{-1}(r) > \alpha$ (as noted inside the proof at line 264) and has no point in $Q_{\alpha, 0}$ above $(\alpha, x_{\min}(r)]$.
3. **Lean counterexample** ([`LevelCurves.lean`](Papers/arxiv_2310_01658/LevelCurves.lean)):
   - `Papers.arxiv_2310_01658.not_exists_norm_Gamma_eq_of_le_gammaModMinRe`.
4. **Amended statement** ([`LevelCurves.lean`](Papers/arxiv_2310_01658/LevelCurves.lean)):
   - `Papers.arxiv_2310_01658.gammaModMinRe`, `Papers.arxiv_2310_01658.gammaModCurve`, and `Papers.arxiv_2310_01658.norm_Gamma_eq_iff_gammaModCurve` establish the exact domain $(\mathrm{gammaModMinRe}\,r, \infty)$.

---

### 6. Constant-coordinate and hyperplane nontriviality guards in `Conjecture 2.26`

1. **Source location**: `arXiv:2310.01658` (`transAMS.tex`), Conjecture 2.26 (lines 600–604).
2. **Explanation**: Unlike line 583, the displayed statement of Conjecture 2.26 omits the hypothesis that $V$ has no constant coordinates (and leaves implicit the nontriviality guard $(i, a_1, a_2) \ne (j, -1, 0)$ on $X_i + a_1 X_j + a_2 = 0$). For $n = 1$ and $V = \{Y_1 = 0\} \subseteq \mathbb{C}^2$, $V$ is irreducible, broad ($\dim V = 1$), and avoids every nontrivial $\mathbb{Q}$-linear $X$-hyperplane, yet $V \cap \mathrm{graph}(\Gamma) = \emptyset$.
3. **Lean counterexample** ([`TranscendenceConjectures.lean`](Papers/arxiv_2310_01658/TranscendenceConjectures.lean)):
   - `Papers.arxiv_2310_01658.not_gammaECConjectureUnguarded`.
4. **Amended definition** ([`TranscendenceConjectures.lean`](Papers/arxiv_2310_01658/TranscendenceConjectures.lean)):
   - `Papers.arxiv_2310_01658.GammaECConjecture` includes both no constant coordinates and $(i \ne j \lor a_1 \ne -1 \lor a_2 \ne 0)$.

---

### 7. Implication from $\Gamma$-freeness to no constant coordinates (`transAMS.tex`:581)

1. **Source location**: `arXiv:2310.01658` (`transAMS.tex`), Section 2.3 (line 581).
2. **Explanation**: Line 581 remarks that because every point is $\Gamma$-weakly special, $\Gamma$-freeness of $V \subseteq \mathbb{C}^{2n}$ implies $V$ has no constant coordinates. For $n = 1$, every proper subvariety $W \subsetneq \mathbb{C}$ is finite, so $\Gamma_W \subseteq \mathbb{C}^2$ is finite; thus the vertical line $V = \{X_1 = 1\} \subseteq \mathbb{C}^2$ is irreducible, broad, and $\Gamma$-free despite having constant coordinate $X_1 = 1$.
3. **Lean counterexamples** ([`SpecialProjections.lean`](Papers/arxiv_2310_01658/SpecialProjections.lean)):
   - `Papers.arxiv_2310_01658.isGammaFree_verticalLine` and `Papers.arxiv_2310_01658.exists_isGammaFree_constCoord`.
4. **Amended statement** ([`SpecialVarieties.lean`](Papers/arxiv_2310_01658/SpecialVarieties.lean)):
   - `Papers.arxiv_2310_01658.not_const_firstCoord_graph_of_isGammaFree` proves $V \nsubseteq \Gamma_{\{X_i = c\}}$ for every $\Gamma$-free variety $V$.

---

### 8. Continuity / single-branch requirement in `Corollary 2.12`

1. **Source location**: `arXiv:2310.01658` (`transAMS.tex`), Corollary 2.12 (lines 403–406).
2. **Explanation**: Corollary 2.12 quantifies over an arbitrary function $y_\theta : (\alpha, \infty) \to \mathbb{R}$ satisfying $\arg\Gamma(x + i y_\theta(x)) = \theta$ without assuming $y_\theta > 0$ is continuous (staying on one branch of Proposition 2.11). Because $\{z \in Q_{\alpha, 0} \mid \arg\Gamma(z) = \theta\}$ is the countably infinite disjoint union of the $C^1$ curves `gammaArgCurve (θ + 2 * π * k)` and $|\Gamma(x + i y)| \to 0$ as $y \to +\infty$, a branch-jumping function $y : (\alpha, \infty) \to (0, \infty)$ can satisfy $\arg\Gamma(x + i y(x)) = \theta$ and $|\Gamma(x + i y(x))| < 1$ for all $x > \alpha$.
3. **Lean counterexample** ([`ArgCurves.lean`](Papers/arxiv_2310_01658/ArgCurves.lean)):
   - `Papers.arxiv_2310_01658.exists_pos_arg_Gamma_eq_and_norm_Gamma_lt_one`.
4. **Amended statements** ([`ArgCurves.lean`](Papers/arxiv_2310_01658/ArgCurves.lean)):
   - `Papers.arxiv_2310_01658.setOf_arg_Gamma_eq_eq_iUnion`, `Papers.arxiv_2310_01658.eq_gammaArgCurve_of_continuousOn_arg_Gamma_eq`, and `Papers.arxiv_2310_01658.tendsto_norm_Gamma_div_exp_of_continuousOn_arg_Gamma_eq`.

---

### 9. Nonvanishing requirement in `Lemma 4.3`

1. **Source location**: `arXiv:2310.01658` (`transAMS.tex`), Lemma 4.3 (lines 1036–1044).
2. **Explanation**: Lemma 4.3 assumes only that $A : D_{\theta,\eta}(\mathbf{c}, \epsilon) \to \mathbb{C}$ is an algebraic function continuous on $D^\ast_{\theta,\eta}(\mathbf{c}, \epsilon)$, without excluding zeros of $A$ (or of its Laurent unit factor) on $D^\ast_{\theta,\eta}(\mathbf{c}, \epsilon)$. The non-constant rational function $A(z_0, z_1) = z_0 / z_1 - 1$ extends continuously to the closed projective polydisk at $\mathbf{c} = (1, 1)$, $\epsilon = 1 / 4$ via $(u, t) \mapsto u_0 - 1$, yet vanishes along the diagonal $z_0 = z_1$ inside $D_{0, \pi/2}((1, 1), 1/4)$; hence for every $N \in \mathbb{R}$, taking $\mathbf{z} = (R + iR, R + iR)$ with $R > \max(10, N + 1)$ and $\mathbf{w} = (1, 0)$ violates $|A(\mathbf{z} + \mathbf{w}) - A(\mathbf{z})| < |A(\mathbf{z})| / 4$.
3. **Lean counterexample** ([`Polydisks.lean`](Papers/arxiv_2310_01658/Polydisks.lean)):
   - `Papers.arxiv_2310_01658.exists_counterexample_ineqalgfunc_vanishing`.
4. **Amended statements** ([`Polydisks.lean`](Papers/arxiv_2310_01658/Polydisks.lean)):
   - `Papers.arxiv_2310_01658.norm_projContinuous_add_sub_lt_quarter`, `Papers.arxiv_2310_01658.norm_sectorContinuous_add_sub_lt_quarter` (direct $p = 0, k = 1$ continuous-nonvanishing specialization on arbitrary `projPolydisk`/`sectorPolydisk`), and `Papers.arxiv_2310_01658.norm_laurentBranch_add_sub_lt_quarter` (general Laurent–Puiseux branches with nonvanishing continuous unit factor $v$ on the compact closed polydisk).

## Source & Attribution

- **Title**: *Some equations involving the gamma function*
- **Author(s)**: Sebastian Eterović, Adele Padgett
- **Copyright**: Copyright © 2023 Sebastian Eterović, Adele Padgett (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.01658 (`arXiv:2310.01658v2`); DOI: https://doi.org/10.1090/tran/9361; *Transactions of the American Mathematical Society* (`transAMS.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Reusable `PaperLib` Modules Used

| Module | Mathematical Scope |
|:--- |:--- |
| [`PaperLib.Analysis.SpecialFunctions.GammaQuadrant.DigammaQuadrant`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/GammaQuadrant/DigammaQuadrant.lean), [`StirlingMonotonicity`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/GammaQuadrant/StirlingMonotonicity.lean) | Unique positive critical point `Real.gammaMinPos` ($\alpha \in (1, 2)$) of $\psi$ and $\Gamma$, shifted quadrant `Complex.gammaQuadrant`, Gauss-series digamma bounds, vertical decay and horizontal growth of $\|\Gamma(z)\|$, right-half-plane Stirling asymptotics |
| [`PaperLib.Analysis.Complex.FiniteOrderZeros`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Complex/FiniteOrderZeros.lean) | Finite-zero Hadamard factorization (`P(z) \exp(Q(z))`) for entire and finitely-meromorphic functions of finite order, order-one growth of $1 / \Gamma$ |
| [`PaperLib.Analysis.SpecialFunctions.HolderGamma.DiffAlg`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/HolderGamma/DiffAlg.lean), [`Transfer`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/HolderGamma/Transfer.lean), [`Holder`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/HolderGamma/Holder.lean) | Differential algebraicity and transcendence over $\mathbb{C}(z)$, algebraic transfer, Hölder's theorem for $\psi$, $\Gamma$, and $1 / \Gamma$ |
| [`PaperLib.Analysis.Complex.PoincareBohl`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Complex/PoincareBohl.lean), [`MultivariableRouche`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Complex/MultivariableRouche.lean) | Compact-preimage local degree homotopy invariance, Poincaré–Bohl zero existence, and product-domain multivariable Rouché's theorem on $\mathbb{C}^n$ |
| [`PaperLib.NumberTheory.Transcendental.LangRohrlich`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumberTheory/Transcendental/LangRohrlich.lean) | Canonical `Complex.LangRohrlichConjecture` predicate, totient parity/dimension bounds, unconditional $q = 2$ sharpness, and conditional transcendence consequences at $q = 5$ |

---

## Section-to-Module Mapping (`namespace Papers.arxiv_2310_01658`)

| Paper Location (`transAMS.tex`) | Mathematical Content | Module & Key Declarations |
|:--- |:--- |:--- |
| Introduction (line 129) | Infinitely many solutions to $\Gamma(z) = \exp(1/z)$ | [`AnalyticEC.lean`](Papers/arxiv_2310_01658/AnalyticEC.lean): `infinite_solutions_Gamma_eq_exp_inv_gammaQuadrant`, `infinite_solutions_Gamma_eq_exp_inv` |
| Theorem 1.1 (lines 106–109, 1053–1114) | Dominant irreducible $V \subseteq \mathbb{C}^{2n}$ with no constant coordinates has Zariski-dense intersection with $\mathrm{graph}(\Gamma)$ | [`SectorBoxes.lean`](Papers/arxiv_2310_01658/SectorBoxes.lean), [`MainTheorem.lean`](Papers/arxiv_2310_01658/MainTheorem.lean): `nonempty_inter_gammaGraph_of_prime`, `infinite_inter_gammaGraph_of_prime`, `zariskiDense_inter_gammaGraph_of_prime`, `zariskiDense_inter_gammaGraph`, `not_zariskiDense_reducible_counterexample` |
| Sec. 2.1 Lemma 2.1 | Vertical decay of $\|\Gamma(x + iy)\|$ on $Q_{\alpha, 0}$ | [`DigammaQuadrant.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/GammaQuadrant/DigammaQuadrant.lean), [`StirlingMonotonicity.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/GammaQuadrant/StirlingMonotonicity.lean): `Complex.strictAntiOn_norm_Gamma_im`, `Complex.tendsto_norm_Gamma_im_atTop` |
| Sec. 2.1 Lemma 2.2 | Horizontal growth of $\|\Gamma(x + iy)\|$ on $Q_{\alpha, 0}$ | [`StirlingMonotonicity.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecialFunctions/GammaQuadrant/StirlingMonotonicity.lean): `Complex.strictMonoOn_norm_Gamma_re` |
| Sec. 2.1 Corollary 2.3 | Vertical algebraic-ratio limit $\Gamma(x + iy) / A(x + iy) \to 0$ | [`RealAxisZeros.lean`](Papers/arxiv_2310_01658/RealAxisZeros.lean): `tendsto_Gamma_div_alg_im_atTop` |
| Sec. 2.1 Corollary 2.4 | Horizontal algebraic-ratio divergence $\|\Gamma(x + iy) / A(x + iy)\| \to \infty$ | [`RealAxisZeros.lean`](Papers/arxiv_2310_01658/RealAxisZeros.lean): `tendsto_norm_Gamma_div_alg_re_atTop` |
| Sec. 2.1 Proposition 2.5 | Constant-modulus curves $y_r(x)$ and $\log\Gamma$ biholomorphism | [`LevelCurves.lean`](Papers/arxiv_2310_01658/LevelCurves.lean): `gammaModMinRe`, `gammaModCurve`, `norm_Gamma_eq_iff_gammaModCurve`, `logGammaHomeomorph`, `not_exists_norm_Gamma_eq_of_le_gammaModMinRe` |
| Sec. 2.1 Lemma 2.6 | Slope of $y_r(x)$, divergence $y_r'(x) \to +\infty$, & counterexample | [`LevelCurves.lean`](Papers/arxiv_2310_01658/LevelCurves.lean), [`StarBounds.lean`](Papers/arxiv_2310_01658/StarBounds.lean): `real_digamma_div_lt_deriv_gammaModCurve`, `tendsto_deriv_gammaModCurve_atTop`, `exists_deriv_gammaModCurve_lt_paper_bound` |
| Sec. 2.1 Lemma 2.7 | Phase rate $\frac{d}{dx}\arg\Gamma(x + i y_r(x))$, divergence, & counterexample | [`LevelCurves.lean`](Papers/arxiv_2310_01658/LevelCurves.lean), [`StarBounds.lean`](Papers/arxiv_2310_01658/StarBounds.lean): `gammaPhase`, `real_digamma_sq_div_lt_deriv_gammaPhase`, `tendsto_deriv_gammaPhase_atTop`, `exists_deriv_gammaPhase_lt_paper_bound` |
| Sec. 2.1 Notation 2.8 | Next same-value shift $z^\ast \in Q_{\alpha,0}$ | [`StarBounds.lean`](Papers/arxiv_2310_01658/StarBounds.lean): `gammaStar`, `Gamma_gammaStar`, `norm_gammaStar_le_of_Gamma_eq` |
| Sec. 2.1 Corollary 2.9 | Sharp $\Theta(1 / \log \|z\|)$ bounds on $\|z^\ast - z\|$ & counterexample | [`StarBounds.lean`](Papers/arxiv_2310_01658/StarBounds.lean): `norm_gammaStar_sub_le`, `two_pi_div_le_norm_gammaStar_sub`, `exists_paper_bound_lt_norm_gammaStar_sub` |
| Sec. 2.1 Remark 2.10 | $\|z^\ast - z\| < 2\pi$ for $\mathrm{Re}\,z, \mathrm{Im}\,z \ge 3$ | [`StarBounds.lean`](Papers/arxiv_2310_01658/StarBounds.lean): `norm_gammaStar_sub_lt_two_pi` |
| Sec. 2.1 Proposition 2.11 | Fixed-argument curves $y_\theta(x)$ and principal `Complex.arg` branch-union decomposition | [`ArgCurves.lean`](Papers/arxiv_2310_01658/ArgCurves.lean): `gammaArgCurve`, `strictAntiOn_gammaArgCurve`, `contDiffOn_gammaArgCurve`, `setOf_arg_Gamma_eq_eq_iUnion` |
| Sec. 2.1 Corollary 2.12 | Super-exponential modulus growth on continuous fixed-argument branches & branch-jumping counterexample | [`ArgCurves.lean`](Papers/arxiv_2310_01658/ArgCurves.lean): `tendsto_norm_Gamma_div_exp_of_continuousOn_arg_Gamma_eq`, `tendsto_norm_Gamma_gammaArgCurve_div_exp_atTop`, `exists_pos_arg_Gamma_eq_and_norm_Gamma_lt_one` |
| Sec. 2.2 Conjecture 2.13 | Lang–Rohrlich conjecture | [`LangRohrlich.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumberTheory/Transcendental/LangRohrlich.lean): `Complex.LangRohrlichConjecture` |
| Sec. 2.2 Conjecture 2.14 | Schanuel's conjecture ($\mathbb{Q}$-linear-dimension equivalence) | [`TranscendenceConjectures.lean`](Papers/arxiv_2310_01658/TranscendenceConjectures.lean): `Complex.SchanuelConjecture`, `schanuelConjecture_iff_lDim` |
| Sec. 2.2 Conjecture 2.15 | Gamma–Schanuel conjecture & unguarded refutation | [`TranscendenceConjectures.lean`](Papers/arxiv_2310_01658/TranscendenceConjectures.lean): `GammaSchanuelConjecture`, `not_gammaSchanuelConjectureUnguarded` |
| Sec. 2.3 Definition 2.16 | $\Gamma$-weakly special and $\Gamma$-special varieties | [`TranscendenceConjectures.lean`](Papers/arxiv_2310_01658/TranscendenceConjectures.lean): `IsGammaWeaklySpecial`, `gammaClosure`, `IsGammaSpecial` |
| Sec. 2.3 Examples 2.17–2.21 | Diagonal, point, shift-equation $\Gamma$-special varieties & empty-intersection examples | [`SpecialVarieties.lean`](Papers/arxiv_2310_01658/SpecialVarieties.lean): `isGammaSpecial_diagonal`, `isGammaWeaklySpecial_singleton`, `isGammaSpecial_shiftOne` |
| Sec. 2.3 Conjecture 2.22 | Functional weak Ax–Schanuel conjecture for $\Gamma$ & unguarded refutation | [`TranscendenceConjectures.lean`](Papers/arxiv_2310_01658/TranscendenceConjectures.lean): `WeakAxSchanuelGammaConjecture`, `not_weakAxSchanuelGammaConjectureUnguarded` |
| Sec. 2.3 Definition 2.23 | $\Gamma$-free varieties & vertical-line counterexample to `transAMS.tex`:581 | [`TranscendenceConjectures.lean`](Papers/arxiv_2310_01658/TranscendenceConjectures.lean), [`SpecialProjections.lean`](Papers/arxiv_2310_01658/SpecialProjections.lean), [`SpecialVarieties.lean`](Papers/arxiv_2310_01658/SpecialVarieties.lean): `IsGammaFree`, `isGammaFree_verticalLine`, `not_const_firstCoord_graph_of_isGammaFree` |
| Sec. 2.3 Remark 2.24 | Coordinate projections of $\Gamma$-weakly special varieties | [`SpecialProjections.lean`](Papers/arxiv_2310_01658/SpecialProjections.lean): `projCoords`, `projPairCoords` |
| Sec. 2.3 Definition 2.25 | Broad varieties & dominant-projection broadness | [`TranscendenceConjectures.lean`](Papers/arxiv_2310_01658/TranscendenceConjectures.lean), [`SpecialProjections.lean`](Papers/arxiv_2310_01658/SpecialProjections.lean): `IsBroad`, `isBroad_of_dominant_firstProj` |
| Sec. 2.3 Conjecture 2.26 | Existential closedness conjecture for $\Gamma$ & unguarded refutation | [`TranscendenceConjectures.lean`](Papers/arxiv_2310_01658/TranscendenceConjectures.lean): `GammaECConjecture`, `not_gammaECConjectureUnguarded` |
| Sec. 3.1 Theorem 3.3 | Differential transcendence + finite-order Hadamard zero infinitude | [`DiffTransCurves.lean`](Papers/arxiv_2310_01658/DiffTransCurves.lean): `infinite_zeros_of_isDiffTransOn_isFiniteOrder` |
| Sec. 3.2 Theorem 3.4 (first proof) | Algebraic plane curves meeting $\mathrm{graph}(\Gamma)$ via Hölder's theorem and $1/\Gamma$ | [`DiffTransCurves.lean`](Papers/arxiv_2310_01658/DiffTransCurves.lean): `infinite_zeros_Gamma_of_not_dvd_Y`, `infinite_zeros_Gamma_of_irreducible`, `empty_zeros_Gamma_X_one` |
| Sec. 3.2 Theorem 3.4 (second proof) | Curvilinear conformal boxes $\Omega(\beta, R)$ & geometric Rouché proof | [`ConformalBoxes.lean`](Papers/arxiv_2310_01658/ConformalBoxes.lean), [`BoxBounds.lean`](Papers/arxiv_2310_01658/BoxBounds.lean), [`PlaneCurveBoxes.lean`](Papers/arxiv_2310_01658/PlaneCurveBoxes.lean): `gammaBox`, `min_le_norm_Gamma_sub_on_gammaBoxBoundary`, `infinite_poleFree_zeros_Gamma_secondProof` |
| Sec. 3.2 Remark 3.6 | Repaired conformal-box diameter bound | [`PlaneCurveBoxes.lean`](Papers/arxiv_2310_01658/PlaneCurveBoxes.lean): `diam_closure_gammaBox_le` |
| Sec. 3.2 Corollary 3.7 | Zariski density of fixed points of $\Gamma$ | [`PlaneCurveBoxes.lean`](Papers/arxiv_2310_01658/PlaneCurveBoxes.lean): `infinite_fixedPoints_Gamma`, `zariskiDense_fixedPoints_Gamma` |
| Sec. 3.2 Corollary 3.9 | Linear $(2 - \varepsilon)R$ zero-counting lower bound | [`ZeroDistribution.lean`](Papers/arxiv_2310_01658/ZeroDistribution.lean): `distribution_lower_bound_Gamma_irreducible`, `ncard_zeros_Gamma_irreducible_ge` |
| Sec. 3.2 Lemma 3.10 | Finiteness of positive real intersections with $\mathrm{graph}(\Gamma)$ | [`RealAxisZeros.lean`](Papers/arxiv_2310_01658/RealAxisZeros.lean): `finite_pos_real_zeros_Gamma`, `finite_pos_real_inter_Gamma_of_proper_variety` |
| Sec. 3.3 Proposition 3.11 | One-variable Puiseux branches at $\infty$ and exponential Rouché analogue | [`OneVarPuiseux.lean`](Papers/arxiv_2310_01658/OneVarPuiseux.lean), [`ExpAnalogue.lean`](Papers/arxiv_2310_01658/ExpAnalogue.lean): `exists_algBranch_at_infinity`, `exp_prop_counterexample_Y`, `infinite_zeros_exp_of_irreducible` |
| Sec. 4.1 Remark 4.1 | Rabinowitsch reduction, primitive parametrization, & projective/sector polydisks | [`DominantRabinowitsch.lean`](Papers/arxiv_2310_01658/DominantRabinowitsch.lean), [`HomogeneousNonvanishing.lean`](Papers/arxiv_2310_01658/HomogeneousNonvanishing.lean), [`PrimitiveParametrization.lean`](Papers/arxiv_2310_01658/PrimitiveParametrization.lean), [`Polydisks.lean`](Papers/arxiv_2310_01658/Polydisks.lean): `zariskiDense_inter_gammaGraph_of_forall_nonempty`, `exists_specialized_primitive_parametrization`, `projPolydisk`, `sectorPolydisk`, `projPolydisk_subset_of_norm_sub_lt` |
| Sec. 4.1 Lemma 4.3 | Nonvanishing oscillation bounds & vanishing algebraic counterexample; multivariable Puiseux branches | [`Polydisks.lean`](Papers/arxiv_2310_01658/Polydisks.lean), [`AlgebraicBranches.lean`](Papers/arxiv_2310_01658/AlgebraicBranches.lean): `norm_sectorContinuous_add_sub_lt_quarter`, `norm_laurentBranch_add_sub_lt_quarter`, `exists_counterexample_ineqalgfunc_vanishing`, `exists_analyticBranches_at_infinity` |
| Sec. 4.2 Proposition 4.2 | Systems of analytic equations $\Gamma(z_k) = f_k(\mathbf{z})$ with nonzero limits at $\infty$ | [`AnalyticEC.lean`](Papers/arxiv_2310_01658/AnalyticEC.lean): `infinite_solutions_analytic_system` |
| Sec. 4.2 Corollary 4.5 | Infinitely many periodic points of every minimal period $n \ge 1$ | [`MainTheorem.lean`](Papers/arxiv_2310_01658/MainTheorem.lean): `infinite_minimal_periodicPoints_Gamma` |

---

## Formalization Notes & Verification

- Statement discrepancies noted during formalization of `arXiv:2310.01658`, together with compiling Lean counterexamples and sharp amended statements, are documented in `## Formalization Notes`.
- Informal discussion remarks (Remarks 3.8, 4.4, and 4.6) are not separately formalized.
- Every module in `Papers.arxiv_2310_01658` and its `PaperLib` dependencies builds without `sorry` and depends solely on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
