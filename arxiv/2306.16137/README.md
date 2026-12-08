# Localization and the Landscape Function for Regular Sturm–Liouville Operators

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mirza Karamehmedović and Faouzi Triki, *"Localization and the landscape function for regular Sturm-Liouville operators"* (`arXiv:2306.16137`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record three discrepancies observed in `main.tex` (`arXiv:2306.16137`, *"Localization and the landscape function for regular Sturm-Liouville operators"* by Mirza Karamehmedović and Faouzi Triki) during formalization. Formalization notes 1–2 are local typographical misprints that do not affect any main theorem, whereas Note 3 omits the diffusion lower-bound factor $p_{\min}^{-1/2}$ in the Sobolev energy embedding and Propositions 1–2 and is repaired both for general positive $p$ and under the hypothesis $1 \le p_{\min}$.

### 1. Argument of $w$ in the Liouville Scaling Factor $f(y)$ (`main.tex`, line 77)

- **Source statement**: In Section 1 (`main.tex`, line 77), the scaling function $f \colon [0, B] \to \mathbb{R}$ is printed as
  \[
    f(y) = \bigl(w(y) p(x(y))\bigr)^{1/4}, \quad y \in [0, B],
  \]
  whereas Section 2 (`main.tex`, line 230) writes the standard Liouville scaling factor
  \[
    f(y) = \bigl(w(x(y)) p(x(y))\bigr)^{1/4}, \quad y \in [0, B].
  \]
- **Note**: Evaluating $w(y)$ instead of $w(x(y))$ at $y \in [0, B]$ fails even in the interior $(0, \min(L, B))$ whenever $w$ is non-constant, can step outside the domain $[0, L]$ of $w$ when $B = \int_0^L \sqrt{w(s)/p(s)}\,\mathrm{d}s > L$, and does not produce the Liouville normal form $-v_\lambda'' + Q(y) v_\lambda = \lambda v_\lambda$ in `eqn:SV`.
- **Counterexample**: Let $L = 1$, $p(x) = 1$, $w(x) = (1 + x)^2$, and $q(x) = 0$ on $[0, 1]$ (`quadWeightOp` in `Papers/arxiv_2306_16137/WitnessesAndErrata.lean`), which satisfies all standing $C^2$ regularity hypotheses. Then $y(x) = \int_0^x (1 + s)\,\mathrm{d}s = x + x^2/2$, $B = 3/2$, and at the interior point $y = 5/8 = y(1/2) \in (0, 1) = (0, \min(L, B))$ with $x(5/8) = 1/2$, we have $(w(5/8) p(x(5/8)))^{1/4} = \sqrt{13/8} \neq \sqrt{3/2} = (w(x(5/8)) p(x(5/8)))^{1/4}$ (`erratum_liouvilleScale_ne`).
- **Resolution in formalization**: `liouvilleScale` in `Defs.lean` uses the intended formula $f(y) = (w(x(y)) p(x(y)))^{1/4}$ from `main.tex` line 230.

### 2. Sign of the Nested Potential Integral $I_2(y)$ in the $O(\lambda^{-3/2})$ Expansion (`main.tex`, lines 341, 345, 349, 388, 392, 400)

- **Source statement**: In Section 3 (`main.tex`, line 341, `eqn:vvv`), the $\lambda^{-3/2}$ term in the asymptotic expansion of $v_\lambda(y) / v'_\lambda(0)$ is printed as
  \[
    +\lambda^{-3/2}\frac{1}{4}\sin(\lambda^{1/2} y)\left(\int_0^y Q(s)\int_0^s Q(\tau)\,\mathrm{d}\tau\,\mathrm{d}s + Q(0) + Q(y)\right),
  \]
  and the same nested integral $I_2(y) = \int_0^y Q(s)\bigl(\int_0^s Q(\tau)\,\mathrm{d}\tau\bigr)\,\mathrm{d}s$ appears with a $+$ sign in the $\lambda^{-3}$ norm expansions (lines 345 and 349) and in the $\lambda^{-1}$ shift constant $s$ (lines 388, 392, and 400).
- **Note**: Substituting $v_\lambda(y) / v'_\lambda(0) = \lambda^{-1/2}\sin(\sqrt{\lambda} y) - \frac{1}{2\lambda}\cos(\sqrt{\lambda} y) I_1(y) + \frac{1}{4\lambda^{3/2}}\sin(\sqrt{\lambda} y)\bigl(-I_2(y) + Q(0) + Q(y)\bigr) + O(\lambda^{-2})$ into $-v_\lambda'' + Q(y) v_\lambda = \lambda v_\lambda$ (equivalently, iterating the Volterra equation three times and integrating by parts) shows that $I_2(y)$ enters with a minus sign: $-I_2(y) + Q(0) + Q(y)$. Because the shift constant $s$ cancels identically in the ratio $\lambda^2 \|v_\lambda\|_2^4 / (\lambda^2 \|v_\lambda\|_4^4) = 2B/3 + O(\lambda^{-3/2})$, the main result in Theorem 2 (`thm:asymptotic`, line 131) holds verbatim.
- **Counterexample**: Let $L = 1$, $p \equiv 1$, $w \equiv 1$, and $q \equiv 1$ on $[0, 1]$ (`unitShiftOp` in `Papers/arxiv_2306_16137/WitnessesAndErrata.lean`), so $B = 1$ and $Q(y) = 1$ on $[0, 1]$. For $\lambda > 1$, the exact normalized solution of $-v_\lambda'' + v_\lambda = \lambda v_\lambda$ with $v_\lambda(0) = 0$ and $v'_\lambda(0) = 1$ is
  \[
    v_\lambda(y) = \frac{\sin\bigl(\sqrt{\lambda - 1}\,y\bigr)}{\sqrt{\lambda - 1}}
    = \lambda^{-1/2}\sin(\sqrt{\lambda} y) - \frac{y}{2\lambda}\cos(\sqrt{\lambda} y)
      + \frac{1}{4\lambda^{3/2}}\sin(\sqrt{\lambda} y)\left(-\frac{y^2}{2} + 2\right) + O(\lambda^{-2}).
  \]
  Since $I_2(y) = \int_0^y 1 \cdot s\,\mathrm{d}s = y^2/2$ and $Q(0) + Q(1) = 2$, at $y = 1$ the true coefficient is $-I_2(1) + Q(0) + Q(1) = 3/2 \neq 5/2 = I_2(1) + Q(0) + Q(1)$, and the true shift constant is $s = 1/2 \neq 7/12$ (`erratum_nestedIntegral_coeff_ne`).
- **Resolution in formalization**: `exists_liouvilleMode_smooth_asymptotic` (`AsymptoticSmoothExpansion.lean`) and `smoothAsymptoticShift` (`AsymptoticSmoothOscillatory.lean`) use the corrected coefficient $-I_2(y) + Q(0) + Q(y)$.

### 3. Omission of $p_{\min}^{-1/2}$ in the Sobolev Embedding and Propositions 1–2 (`main.tex`, lines 183, 203, 211, 441)

- **Source statement**: For $w \equiv 1$ and $T u = -(p u')' + q u$ with $p > 0$ and $q \ge 0$ on $[0, L]$, Section 4 (`main.tex`, line 441, `Sobolev embedding`) states
  \[
    \|\varphi\|_\infty \le L^{1/2} \|T^{1/2}\varphi\|_2, \quad \forall \varphi \in D(T^{1/2}),
  \]
  from which Proposition 1 (`main.tex`, line 183, `iterated-landscape`) and Proposition 2 (`main.tex`, line 203, `iterated landscape large index`) deduce
  \[
    \|\ell_k - \phi_1\|_\infty \le 2\lambda_1^{1/2} L \|P_1 1\|_2^{-1}\left(\frac{\lambda_1}{\lambda_2}\right)^{k - 1/2}, \qquad
    \left\|\ell_{k, t} - \sum_{j = 1}^{n_0} \frac{1}{(t\lambda_j)^k} P_j 1\right\|_\infty \le \frac{L}{t^{1/2}} \frac{1}{(t\lambda_{n_0+1})^{k - 1/2}}.
  \]
  Remark 5 (`main.tex`, line 211) further asserts that these bounds remain valid for general smooth positive weights $w$ upon replacing $\|\cdot\|_2$ by $\|\cdot\|_{L^2((0, L); w\,\mathrm{d}x)}$.
- **Note**: In the derivation on `main.tex` line 435, $|\varphi(x)| \le \int_0^x |\varphi'(s)|\,\mathrm{d}s \le L^{1/2} \|\varphi'\|_2$ estimates the unweighted $L^2$ norm of $\varphi'$, whereas $\|T^{1/2}\varphi\|_2^2 = \int_0^L \bigl(p(s)|\varphi'(s)|^2 + q(s)|\varphi(s)|^2\bigr)\,\mathrm{d}s \ge p_{\min}\|\varphi'\|_2^2$ with $p_{\min} = \min_{x \in [0, L]} p(x) > 0$. Consequently $\|\varphi'\|_2 \le p_{\min}^{-1/2}\|T^{1/2}\varphi\|_2$, and the factor $p_{\min}^{-1/2}$ is omitted whenever $p_{\min} < 1$ (only reducing to $1$ when $1 \le p_{\min}$, for instance when $p \equiv 1$). Moreover, for non-constant weights $w$ (Remark 5), $\|1\|_{L^2_w} = \bigl(\int_0^L w(x)\,\mathrm{d}x\bigr)^{1/2}$ replaces $L^{1/2}$ in the spectral projection norm estimates, turning $L$ into $\sqrt{L}\,\|1\|_{L^2_w}$ alongside $p_{\min}^{-1/2}$.
- **Counterexamples**: On the scaled constant-coefficient Dirichlet operator $T u = -\varepsilon u''$ on $[0, 1]$ (`dirichletScaledOp` in `Papers/arxiv_2306_16137/WitnessesAndErrata.lean`), where $p \equiv \varepsilon > 0$, $w \equiv 1$, and $q \equiv 0$ satisfy all standing $C^2$ regularity hypotheses:
  - For $\varepsilon = 1/100$ and the normalized first eigenfunction $u(x) = \sqrt{2}\sin(\pi x)$, $\|u\|_\infty = \sqrt{2} > 1 > \sqrt{\pi^2/100} = L^{1/2} \|T^{1/2} u\|_2$ (`erratum_sobolevEmbedding_literal_false`).
  - For $\varepsilon = 10^{-6}$, $k = 1$, and $\phi_1(x) = \sqrt{2}\sin(\pi x)$, the literal Proposition 1 discrepancy satisfies $\|\ell_1 - \phi_1\|_\infty \ge \sqrt{2} - \sqrt{30}/4 > 1/25$, whereas the unscaled right-hand side is $\pi^2 / (2000\sqrt{2}) < 1/25$ (`erratum_prop1_literal_false`).
  - For $\varepsilon = 10^{-6}$, $k = 1$, $n_0 = 1$ (zero-indexed $m = 0$), and $t = 5 / (8\varepsilon \pi^2) \in (\lambda_2^{-1}, \lambda_1^{-1})$, the literal Proposition 2 discrepancy satisfies $\|\ell_{1,t} - (t\lambda_1)^{-1} P_1 1\|_\infty \ge (32 - \pi^3)/(5\pi) > 1/25$, whereas the unscaled right-hand side is $4\pi/5000 < 1/25$ (`erratum_prop2_literal_false`).
- **Resolution in formalization**: `Landscape.lean` proves both the sharp amended inequalities for general $p, w$—namely
  \[
    \|\varphi\|_\infty \le \left(\frac{L}{p_{\min}}\right)^{1/2}\|T^{1/2}\varphi\|_2, \qquad
    \|\ell_k - \phi_1\|_\infty \le \frac{2\lambda_1^{1/2}\sqrt{L}\,\|1\|_{L^2_w}}{p_{\min}^{1/2}\|P_1 1\|_{L^2_w}}\left(\frac{\lambda_1}{\lambda_2}\right)^{k - 1/2}, \qquad
    \left\|\ell_{k, t} - \sum_{j = 1}^{n_0} \frac{1}{(t\lambda_j)^k} P_j 1\right\|_\infty \le \frac{\sqrt{L}\,\|1\|_{L^2_w}}{(p_{\min} t)^{1/2}}\frac{1}{(t\lambda_{n_0+1})^{k - 1/2}}
  \]
  (`supNormOn_repFn_le_sqrt_energy`, `iteratedLandscape_sub_first_eigenfunction_le_weighted`, `iteratedLandscape_sub_first_eigenfunction_le`, `scaledIteratedLandscape_sub_partialSum_le_weighted`, `scaledIteratedLandscape_sub_partialSum_le`)—and the exact literal `main.tex` bounds under the explicit hypothesis $1 \le p_{\min}$ (`supNormOn_repFn_le_sqrt_L_mul_energy`, `iteratedLandscape_sub_first_eigenfunction_le_of_one_le_pMin`, `scaledIteratedLandscape_sub_partialSum_le_of_one_le_pMin`).

## Source & Attribution

- **Title**: *Localization and the landscape function for regular Sturm-Liouville operators*
- **Author(s)**: Mirza Karamehmedović, Faouzi Triki
- **Copyright**: Copyright © 2023 Mirza Karamehmedović, Faouzi Triki (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.16137 (`arXiv:2306.16137v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Content

All definitions, lemmas, propositions, theorems, and Remarks 1–3 and 5 in `main.tex` (`arXiv:2306.16137`, Sections 1–5) are formalized under standard Lean axioms with zero custom axioms, with the three source discrepancies documented and repaired in `## Formalization Notes` and `WitnessesAndErrata.lean`. Remark 4 (`main.tex`, lines 187–197) is expository motivation citing Lavine (1994) and Yau's gap conjecture and is unused in any theorem or proof of the paper.

- **Regular Sturm–Liouville Operators & Liouville Transformation**: Weak and classical eigenpairs for $T u = -\frac{1}{w}(p u')' + \frac{q}{w} u$ with Dirichlet boundary conditions $u(0) = u(L) = 0$ on $L^2((0, L), w(x)\,\mathrm{d}x)$, regularity of the Liouville coordinate $y(x) = \int_0^x \sqrt{w(s)/p(s)}\,\mathrm{d}s$, change-of-variables norm distortion factors $\beta(p, w)$ and $\gamma(p, w)$, and reduction to the Volterra integral equation $(\mathrm{Id} - \lambda^{-1/2} K_Q) v_\lambda = \lambda^{-1/2} v'_\lambda(0) \Phi_\lambda$.
- **Non-Asymptotic Localization Bounds (Lemma 1 & Theorem 1)**: $L^2((0, B))$ and $L^4((0, B))$ operator norm estimates for $K_Q$, non-asymptotic lower and upper bounds on $\alpha(\phi_\lambda) / \alpha(\Phi_\lambda)$ when $a(B, \lambda) < 1$ and $b(B, \lambda) < 1$, closed-form evaluation and Dirichlet-eigenfunction invariance $\alpha(\Phi_{\lambda_n}) = 2B/3$, high-frequency convergence $\alpha(\Phi_\lambda) = 2B/3 + O(\lambda^{-1/2})$, and monotonicity of the non-asymptotic lower bound (Remarks 1–3).
- **High-Frequency Asymptotics (Theorem 2)**:
  1. $O(\lambda^{-1/2})$ bounds on $\alpha(\phi_\lambda)$ when $Q \in C([0, B])$ (including the Schrödinger specialization $p \equiv 1, w \equiv 1$ in Remark 2);
  2. Uniform $O(\lambda^{-3/2})$ Liouville mode expansion and sharpened $O(\lambda^{-1})$ bounds when $Q \in \mathrm{BV}([0, B])$;
  3. Uniform $O(\lambda^{-2})$ third-order expansion, Dirichlet boundary asymptotics at $y = B$, cancellation of proportional $O(\lambda^{-1})$ norm shifts in the ratio $2B/3$, and sharp $O(\lambda^{-3/2})$ bounds when $Q \in C^4([0, B])$.
- **Spectral Theory & Iterated Landscape Convergence (Propositions 1 & 2, Remark 5)**: Simplicity of weak eigenspaces, strictly increasing orthonormal eigenbasis, strict interior positivity of the first eigenfunction $\phi_1 > 0$, the pointwise landscape inequality $|\phi(x)| \le \lambda \|\phi\|_\infty \ell(x)$, spectral threshold equivalence for $t \in (\lambda_{n_0+1}^{-1}, \lambda_{n_0}^{-1})$, and exponential $L^\infty([0, L])$ convergence of normalized iterated landscape functions $\ell_k$ to $\phi_1$ and of scaled iterated landscape functions $\ell_{k, t}$ to low-frequency spectral partial sums $\sum_{j \le m} (t \lambda_j)^{-k} P_j 1$ (for both $w \equiv 1$—in sharp general-$p$ form and literal form under $1 \le p_{\min}$—and general weights $w$).

Equation `(eqn:p)` and Section 6 (`main.tex`, lines 50–52 and 462–514) specify concrete benchmark operators and present numerical plots illustrating localization and Propositions 1 and 2; the concrete differential operators used in those tests are instantiated in `WitnessesAndErrata.lean`.

## Module Map

- `Papers/arxiv_2306_16137/`: root module re-exporting all formalization components.
- `Papers/arxiv_2306_16137/Defs.lean`: localization coefficient `locCoeff`, weak/classical eigenpairs (`IsWeakEigenpair`, `IsClassicalEigenpair`), Liouville coordinate/potential/mode definitions, `boundA`, `boundB`, `betaCoeff`, `gammaCoeff`, `volterraApply`, `eigenspaceProj`, and iterated operator domains.
- `Papers/arxiv_2306_16137/Liouville.lean`: regularity of `liouvilleCoord` and `liouvilleInv`, continuity of `liouvillePotential`, norm distortion inequalities, Liouville normal form reduction, and the Volterra integral equation.
- `Papers/arxiv_2306_16137/NonAsymptotic.lean`: $L^2$ and $L^4$ Volterra bounds (`lemma:norms`), non-asymptotic localization bounds (`thm:non-asymptotic`), and closed-form/asymptotic properties of `modelMode` (Remarks 1 and 3).
- `Papers/arxiv_2306_16137/AsymptoticContinuous.lean`: high-frequency $O(\lambda^{-1/2})$ bounds for continuous potentials $Q \in C([0, B])$ (`thm:asymptotic`, Part 1).
- `Papers/arxiv_2306_16137/AsymptoticBV.lean`: uniform $O(\lambda^{-3/2})$ expansion and sharpened $O(\lambda^{-1})$ bounds for bounded-variation potentials $Q \in \mathrm{BV}([0, B])$ (`thm:asymptotic`, Part 2).
- `Papers/arxiv_2306_16137/AsymptoticSmoothExpansion.lean`: uniform $O(\lambda^{-2})$ third-order expansion of $v_\lambda(y) / v'_\lambda(0)$ when $Q \in C^4([0, B])$.
- `Papers/arxiv_2306_16137/AsymptoticSmoothOscillatory.lean`: boundary asymptotics at $y = B$, oscillatory primitive integrals, and $L^2$ norm shift for $Q \in C^4([0, B])$.
- `Papers/arxiv_2306_16137/AsymptoticSmooth.lean`: proportional $O(\lambda^{-1})$ norm shifts and sharp $O(\lambda^{-3/2})$ localization bounds when $Q \in C^4([0, B])$ (`thm:asymptotic`, Part 3).
- `Papers/arxiv_2306_16137/SpectralTheory.lean`: eigenspace simplicity, strictly increasing orthonormal eigenbasis, spectral projections, first eigenfunction positivity $\phi_1 > 0$, and the landscape inequality.
- `Papers/arxiv_2306_16137/Landscape.lean`: Sobolev $L^\infty$ energy embedding and exponential convergence of normalized and scaled iterated landscape functions (`prop:landscape-function`, `prop: iterated landscape function`, Remark 5), including both sharp general-$p, w$ bounds and literal forms under $1 \le p_{\min}$.
- `Papers/arxiv_2306_16137/WitnessesAndErrata.lean`: Schrödinger specialization (Remark 2), joint non-vacuity witnesses for Theorem 1 and Propositions 1–2, exact low-lying eigenvalues of the scaled Dirichlet Laplacian, Section 6 benchmark operators, and compiling counterexamples for the three discrepancies documented in `## Formalization Notes`.
- `## Formalization Notes`: formalization notes and counterexamples for the three source discrepancies.
