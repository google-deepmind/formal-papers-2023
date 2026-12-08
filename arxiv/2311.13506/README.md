# The Bifurcation Coalescence Problem for Feedforward Coalescence Networks

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Manuela Aguiar and Pedro Soares, *The Bifurcation Coalescence Problem for Feedforward Coalescence Networks* (`arXiv:2311.13506v1`).

## Formalization Notes

All references below refer to the compiled LaTeX source `main.tex` of Manuela Aguiar and Pedro Soares, *The Bifurcation Coalescence Problem for Feedforward Coalescence Networks*, `arXiv:2311.13506v1` (`math.DS`, 2023). Each entry records a statement, formula, or sign discrepancy encountered during formal verification, the repaired Lean formulation, and a compiling counterexample verified under standard Lean axioms.

---

### 1. Nonnegative-Weight Hypothesis in Remark 3.2 (i)

- **Location**: Remark 3.2 (i) (`main.tex:779`), together with `main.tex:323` permitting arbitrary real edge weights $w_{ij} \in \mathbb{R}$.
- **Note**: Item (i) states without restriction on edge weights that, by Chebotarev and Agaev (2002, Proposition 12), the zero eigenvalue of a Laplacian matrix is always semisimple, and hence $m_g(0) = m_g^1(0) + m_g^2(0) - 1$. In Chebotarev and Agaev (2002), however, Laplacian matrices are defined for networks with nonnegative edge weights ($w_{ij} \ge 0$). When negative weights are permitted as in `main.tex:323`, zero can fail to be semisimple even for connected $2$-cell networks.
- **Counterexample**: `exists_connected_signed_not_semisimple_zero` in `Papers/arxiv_2311_13506/Spectrum.lean` constructs the connected $2$-cell network
  $$W = \begin{bmatrix} 0 & 1 \\ -1 & 0 \end{bmatrix}, \qquad L_W = \begin{bmatrix} 1 & -1 \\ 1 & -1 \end{bmatrix},$$
  for which $L_W^2 = 0$ and $\dim \ker(L_W) = 1 < 2 = \dim \ker(L_W^2)$, so $0$ is not semisimple.
- **Formalization**: Semisimplicity of $0$ is proved for arbitrary nonnegative-weight matrices ($W_{ij} \ge 0$) in `isSemisimpleEigenvalue_zero_outLaplacian_of_nonneg` and `isSemisimpleEigenvalue_zero_coalesceMatrix_outLaplacian_of_nonneg`, while the geometric multiplicity identity $m_g(0) = m_g^1(0) + m_g^2(0) - 1$ is proved unconditionally (even for signed weights) in `finrank_ker_coalesceMatrix_outLaplacian` (`Papers/arxiv_2311_13506/Spectrum.lean`).

---

### 2. First-Coordinate Condition in Proposition 3.7 \[2\](ii)–(iii)

- **Location**: Proposition 3.7 \[2\](ii)–(iii) (`main.tex:1504–1506`).
- **Note**: For $\mu \ne 0$, parts `[2]`(ii) and `[2]`(iii) state that $(0, v_i, w_{i+1}, \ldots, w_r)$ (resp. $(0, v_r)$) is a generalized eigenvector of $L_N$ associated with $\mu$ for some $w_j$ if and only if $v_i$ (resp. $v_r$) is a generalized eigenvector of $L_{N_i}$ (resp. $L_{N_r}$) associated with $\mu$, omitting the vanishing condition $v_{i,1} = 0$ (resp. $v_{r,1} = 0$) at the merging cell. Note that the merging-cell vanishing condition is explicitly included in parts (v)–(vi) for $\mu = 0$ (`main.tex:1512–1514`) and in Proposition 3.3 (iv) (`main.tex:802`, written as $(0, w)$). Without $v_{i,1} = 0$, the equivalence fails in the forward direction: a generalized eigenvector of $L_N$ of the form $(0, v_r)$ can have $v_{r,1} \ne 0$, forcing $v_r$ not to be a generalized eigenvector of $L_{N_r}$ (since every generalized $\mu$-eigenvector of an FFCN component $N_r$ with $\mu \ne 0$ satisfies $v_{r,1} = 0$).
- **Counterexample**: `not_prop_eig_geral_without_first_coord_zero` in `Papers/arxiv_2311_13506/SpectrumChain.lean` exhibits connected nonnegative-weight $2$-cell networks $W_0 = W_1$ with $W_{10} = 1$, $W_{01} = W_{00} = W_{11} = 0$ (satisfying `IsFFCN W₁`) and $v_2 = (1, 0)^T$: the lifted vector $(0, 1, 0)^T$ lies in $\ker((L_{N_1 \circ N_2} - I)^2)$ at $\mu = 1$, whereas $v_2 \notin \bigcup_k \ker((L_{N_2} - I)^k)$ because $(L_{N_2} - I) v_2 = (-1, -1)^T$ and $(L_{N_2} - I)(-1, -1)^T = (-1, 0)^T$ never vanish at coordinate $0$.
- **Formalization**: `exists_chainVecFrom_mem_maxGenEigenspace_iff` and `chainVecLast_mem_maxGenEigenspace_iff` (`Papers/arxiv_2311_13506/SpectrumChain.lean`) prove the sharp equivalences with the explicit hypothesis $v_{i,0} = 0$ (`vᵢ 0 = 0`), together with `isFFCN_maxGenEigenspace_first_coord_zero` (`Papers/arxiv_2311_13506/Spectrum.lean`).

---

### 3. Sign Inversion on Fold Direction in Example 3.16

- **Location**: Example 3.16 (Figure 3 fold example; `main.tex:1739, 1756, 1760`).
- **Note**: `main.tex:1739` writes
  $$-2 z''_\lambda(0) \frac{g_{x\lambda}+h_{1\lambda}}{g_{xx}+h_{11}} \begin{bmatrix} h_1 \\ h_1 \end{bmatrix} + \underline{\overline{J}}_F^{N_2} \begin{bmatrix} 0 \\ z''_5(0) \end{bmatrix} + H = 0,$$
  inverting the sign on the first term $b'(0) L_{N_2}^c = \bigl(-2\frac{g_{x\lambda}+h_{1\lambda}}{g_{xx}+h_{11}}\bigr)\bigl[\begin{smallmatrix} -h_1 \\ -h_1 \end{smallmatrix}\bigr] = +2\frac{g_{x\lambda}+h_{1\lambda}}{g_{xx}+h_{11}}\bigl[\begin{smallmatrix} h_1 \\ h_1 \end{smallmatrix}\bigr]$ computed in `main.tex:1711–1713`. Consequently, `main.tex:1756` reports $z''_\lambda(0) = +\frac{(g_{xx}+h_{11})^2}{2 h_1 (g_{x\lambda}+h_{1\lambda})}$, and `main.tex:1760` concludes that the fold branches are defined on $\lambda \ge 0$ when $h_1 (g_{x\lambda}+h_{1\lambda}) > 0$ (and $\lambda \le 0$ when negative). With the correct sign,
  $$z''_\lambda(0) = -\frac{(g_{xx}+h_{11})^2}{2 h_1 (g_{x\lambda}+h_{1\lambda})},$$
  so the fold branches exist on $\lambda \le 0$ when $h_1 (g_{x\lambda}+h_{1\lambda}) > 0$ and on $\lambda \ge 0$ when $h_1 (g_{x\lambda}+h_{1\lambda}) < 0$.
- **Counterexample**: `fig3_fold_direction_counterexample` in `Papers/arxiv_2311_13506/ExamplesFold.lean` takes $g(x, \lambda) = (-1 + \lambda) x + x^2/2$ and $h(u, v, \lambda) = u - v$ (where $h_1 = 1$, $g_{x\lambda}+h_{1\lambda} = 1$, $g_{xx}+h_{11} = 1$, and $b(\lambda) = -2\lambda$). The tail equilibrium equations imply $6\lambda + \lambda(x_4 + 2 x_5) + x_4^2/2 + x_5^2 = 0$, which has no solutions with $0 < \lambda < 2$ and $|x_4|, |x_5| < 1$.
- **Formalization**: `fig3_fold_implicit_derivs` and `exists_fig3_fold_branches` (`Papers/arxiv_2311_13506/ExamplesFold.lean`) prove the exact formula $z''_\lambda(0) = -(g_{xx}+h_{11})^2 / (2 h_1 (g_{x\lambda}+h_{1\lambda}))$ and construct both $\sqrt{|\lambda|}$-rate fold branches on the corrected half-line.

---

### 4. Sign Inversions and Coordinate Typo in Example 3.17

- **Location**: Example 3.17 (Figure 4 quartic example; `main.tex:1804, 1807, 1812`).
- **Note**:
  1. `main.tex:1804` writes $z''_4(0) = -(g_{xx} + 2 h_{11}) / h_1$, whereas differentiating the fifth-cell equation $g(x_5, z_\lambda(x_5)) + h(x_5, b(z_\lambda(x_5)), z_\lambda(x_5)) + h(x_5, z_4(x_5), z_\lambda(x_5)) = 0$ twice at $x_5 = 0$ (where $z'_4(0) = z'_\lambda(0) = z''_\lambda(0) = 0$) gives $-h_1 z''_4(0) + (g_{xx} + 2 h_{11}) = 0$, so $z''_4(0) = +(g_{xx} + 2 h_{11}) / h_1$.
  2. Propagating the corrected sign of $z''_4(0)$ into the fourth-order expansion of the fourth-cell equation gives
     $$z^{(4)}_\lambda(0) = -\frac{3 (g_{xx} + 2 h_{11})^4}{4 h_1^3 (g_{x\lambda} + 2 h_{1\lambda})},$$
     opposite in sign to `main.tex:1807` ($+3(g_{xx}+2h_{11})^4/(4 h_1^3 (g_{x\lambda}+2h_{1\lambda}))$).
  3. `main.tex:1812` prints the linear 5-cell branch with 6 entries `(0, 0, 0, 0, 0, b(\lambda))` instead of 5 entries `(0, 0, 0, 0, b(\lambda))`.
- **Counterexample**: `fig4_quartic_direction_counterexample` in `Papers/arxiv_2311_13506/ExamplesQuartic.lean` takes $g(x, \lambda) = (-2 + \lambda) x + x^2/2$ and $h(u, v, \lambda) = u - v$ ($h_1 = 1$, $g_{x\lambda} + 2 h_{1\lambda} = 1$, $g_{xx} + 2 h_{11} = 1$, $b(\lambda) = -2\lambda$). The fourth-cell equation forces $x_4^2/2 + \lambda x_4 + 4\lambda = 0$, which admits no real solutions for any $0 < \lambda < 8$, confirming that the quartic branches exist for $\lambda \le 0$ rather than $\lambda \ge 0$.
- **Formalization**: `fig4_quartic_implicit_derivs` and `exists_fig4_quartic_branches` (`Papers/arxiv_2311_13506/ExamplesQuartic.lean`) prove the exact 1st–4th implicit derivatives, construct both $| \lambda |^{1/4}$- / $\sqrt{|\lambda|}$-rate branches on the corrected half-line, and construct the 5-cell linear branch `fun lam ↦ ![0, 0, 0, 0, b lam]`.

---

### 5. Higher-Order Reduction Claim and Nondegeneracy in Proposition 3.18

- **Location**: Proposition 3.18 and its proof (`main.tex:1841–1845, 1864–1885`).
- **Note**: In deriving the reduced equation $\psi(y, \lambda) = 0$ prior to Proposition 3.18, `main.tex:1841–1845` writes $\overline{F}^{N_2}_{\lambda^j x_c^i} = h_{x^i \lambda^j} L_{N_2}^c$ and concludes from $L_{N_2}^c \in \mathrm{Im}(\underline{\overline{J}}_F^{N_2})$ that $\psi_{\lambda^k}(0, 0) = 0$ for every $k \in \mathbb{N}$. While $\psi_\lambda(0, 0) = 0$ holds whenever $(b_c)'(0) L_{N_2}^c \in \mathrm{Im}(\underline{\overline{J}}_F^{N_2})$, for $k \ge 2$ the total derivative $\frac{d^k}{d\lambda^k} \phi(W(0, \lambda), \lambda)$ also involves derivatives of $W(0, \lambda)$ and nonlinear terms in $x_c$: at $k = 2$,
  $$\psi_{\lambda\lambda}(0, 0) = \langle v^*, D^2_{x_2} \phi(W_\lambda, W_\lambda) + 2 D_{x_2}\phi_\lambda W_\lambda + 2 (b_c)'(0) D_{x_2}\phi_{x_c} W_\lambda + (b_c)'(0)^2 h_{22} L_{N_2}^c + (b_c)''(0) h_2 L_{N_2}^c \rangle,$$
  where $W_\lambda = -(\underline{\overline{J}}_F^{N_2})^{-1}((b_c)'(0) h_1 L_{N_2}^c) \ne 0$ in general (`deriv_deriv_tailReducedPsi_lam_zero` in `Papers/arxiv_2311_13506/LyapunovSchmidtTail.lean`). Thus $\psi_{\lambda\lambda}(0, 0)$ need not vanish even when $L_{N_2}^c \in \mathrm{Im}(\underline{\overline{J}}_F^{N_2})$ and $g, h$ are generic polynomials. When the quadratic discriminant $\psi_{y\lambda}(0, 0)^2 - \psi_{yy}(0, 0) \psi_{\lambda\lambda}(0, 0)$ is negative, $(0, 0)$ is an isolated elliptic zero of $\psi(y, \lambda) = 0$, so $(b_1, b_c)$ admits no real equilibrium extension in $N_1 \circ N_2$.
- **Counterexample**: `prop_extbif2_counterexample_no_extension` in `Papers/arxiv_2311_13506/CounterexampleShared.lean` constructs explicit connected nonnegative-weight networks `counterexW1` ($3 \times 3$) and `counterexW2` ($4 \times 4$, satisfying `IsFFCN`), quadratic diffusive maps `counterexG`($x, \lambda$) $= (-4 + \lambda) x + x^2$ and `counterexH`($u, v, \lambda$) $= u - v$, and the simple shared-eigenvalue bifurcation branch $(\text{counterexB1}, \text{counterexBc})$ at $\mu = 4$ satisfying every hypothesis stated in Proposition 3.18—including $(b_c)'(0) = 1/3 \ne 0$, $(b_c)'(0) L_{N_2}^c \in \mathrm{Im}(\underline{\overline{J}}_F^{N_2})$, and $H(v) \notin \mathrm{Im}(\underline{\overline{J}}_F^{N_2})$ for every nonzero $4$-eigenvector $v$—yet proves that no equilibrium branch extension $b_2$ exists on any branch domain $D \subseteq (-1, 1)$.
- **Formalization**: Three sharp theorems are proved in `Papers/arxiv_2311_13506/BifurcationShared.lean`:
  1. `prop_extbif2_of_eventually_reduced_zero`: the two-$C^1$-branch extension holds under the invariant-axis hypothesis $\psi(\lambda, 0) = 0$ near $0$ and $\psi_{y\lambda}(0, 0) \ne 0$;
  2. `prop_extbif2_of_bc_eventually_zero`: when $b_c(\lambda) = 0$ near $0$, $\psi(\lambda, 0) = 0$ and $\psi_{y\lambda}(0, 0) \ne 0$ follow automatically (even if $L_{N_2}^c \notin \mathrm{Im}(\underline{\overline{J}}_F^{N_2})$);
  3. `prop_extbif2_of_morse_condition`: for general $C^3$ systems, the two-$C^1$-branch extension holds under the hyperbolic Morse condition $\psi_{y\lambda}(0, 0)^2 - \psi_{yy}(0, 0)\psi_{\lambda\lambda}(0, 0) > 0$.

---

### 6. Mixed Derivative, Cubic Jet Signs, and Linear Growth Rates in Network 6 (Example 3.21)

- **Location**: Example 3.21 (Network 6; `main.tex:1991–1993, 1999, 2022`).
- **Discrepancies**:
  1. **Vanishing of $\psi_{y\lambda}(0,0)$ along two of the three nontrivial $N_1$ branches (`main.tex:1991–1993`)**: `main.tex:1991–1993` states that for each of the four $N_1$ branches (the trivial branch and three nontrivial branches $c_1 = (b_u, b_u, b_w)$, $c_2 = (b_w, b_u, b_u)$, $c_3 = (b_u, b_w, b_u)$), the reduced map $\psi$ satisfies $\psi_{y\lambda}(0, 0) \ne 0$. Because
     $$\psi_{y\lambda}(0, 0) = (g_{x\lambda} + 3 h_{1\lambda}) - \tfrac{1}{2} b_c'(0)(g_{xx} + 3 h_{11})$$
     (`net6_psi_jets_and_triv` in `Papers/arxiv_2311_13506/ExamplesNet6Setup.lean`) and $b_u'(0) = 2(g_{x\lambda} + 3 h_{1\lambda})/(g_{xx} + 3 h_{11})$, along both branches $c_2$ and $c_3$ where $b_c = b_u$ one has $\psi_{y\lambda}(0, 0) = 0$ identically for **every** admissible system `(g, h)` satisfying the generic Network 6 hypotheses (`net6_psi_ylam_zero_for_bu` in `Papers/arxiv_2311_13506/ExamplesNet6.lean`). The three extensions of each of $c_2, c_3$ still exist by elementary $S_2$ symmetry in cells $4, 5$ (`s₂` synchronized branch plus swapped core tails `(b_w, b_u)` and `(b_u, b_w)`), and all three grow linearly as $O(|\lambda|)$.
  2. **Sign of all six quadratic terms in $\psi_{yyy}(0,0)$ (`main.tex:1999`)**: `main.tex:1999` writes
     $$\psi_{yyy}(0,0) = \frac{6 g_{xx}(h_{12} - 2 h_{11}) + 2 g_{xxx} h_1 - 3 g_{xx}^2 + 24 h_{12}^2 - 9 h_{11}^2 + 12 h_1 h_{122} + 30 h_{12} h_{11} + 6 h_1 h_{111}}{4 h_1}.$$
     Evaluating $\langle v^*, D^3\phi(v,v,v) + 3 D^2\phi(v, W_{yy}) \rangle$ with $W_{yy} = -(\underline{\overline{J}}_F^{N_2})^{-1} H$ (notice `main.tex:2002` states the minus sign in $W_{yy} = -(\underline{\overline{J}}_F^{N_2})^{-1} H$, while the expanded numerator omits it on the $3 D^2\phi(v, W_{yy})$ term) reverses the signs of all six quadratic terms:
     $$\psi_{yyy}(0,0) = \frac{2 g_{xxx} h_1 + 6 h_1 h_{111} + 12 h_1 h_{122} + 3 g_{xx}^2 + 12 g_{xx} h_{11} - 6 g_{xx} h_{12} + 9 h_{11}^2 - 30 h_{11} h_{12} - 24 h_{12}^2}{4 h_1}.$$
  3. **Growth rate of the `11` bifurcation branches (`main.tex:2022`)**: `main.tex:2022` states that the bifurcation branches have a square-root growth rate. In fact, only `4` of the `11` bifurcation branches (the two one-sided pitchfork arms extending the trivial $N_1$ branch $0$ and the two one-sided pitchfork arms extending $c_1 = (b_u, b_u, b_w)$) have $\sqrt{|\lambda|}$ growth rate in tail cells $4, 5$; the remaining `7` bifurcation branches (the trivial-in-$y$ extension of $c_1$ and all three extensions of each of $c_2, c_3$) exist on a full two-sided interval $(-\delta, \delta)$ and have linear $O(|\lambda|)$ growth rate in every cell.
- **Counterexample and formalization**:
  - `net6_psi_ylam_zero_for_bu` (`Papers/arxiv_2311_13506/ExamplesNet6.lean`) proves $\psi_{y\lambda}(0,0) = 0$ identically along $c_2$ and $c_3$ for all generic `(g, h)`.
  - `net6_psi_jets_and_triv` (`Papers/arxiv_2311_13506/ExamplesNet6Setup.lean`) proves the exact formulas for $\psi_{y\lambda}(0,0)$ and $\psi_{yyy}(0,0)$.
  - `net6_pitchfork_counterexample` (`Papers/arxiv_2311_13506/ExamplesNet6.lean`) takes $g(x, \lambda) = (-3 + \lambda) x + x^2/2$ and $h(u, v, \lambda) = u - v$, verifying $\psi_{yyy}(0,0) = +3/4 > 0$ (whereas `main.tex:1999` predicts $-3/4 < 0$), showing that the asymmetric tail equations have no solutions on $0 < \lambda < 4$ and two pitchfork arms on $-1 < \lambda \le 0$, and exhibiting `7` two-sided linear-rate branches.
  - `exists_net6_eleven_plus_one_branches` (`Papers/arxiv_2311_13506/ExamplesNet6.lean`) constructs the trivial branch `0` and all `11` pairwise distinct bifurcation branches for general $C^4$ systems under the nonvanishing true $\psi_{yyy}(0,0) \ne 0$, certifying exact one-sided $\sqrt{|\lambda|}$ rates on `4` branches and two-sided linear $O(|\lambda|)$ rates on `7` branches.

---

### 7. Half-Line Domain Compatibility in Proposition 3.15

- **Location**: Proposition 3.15 (`main.tex:1651–1658`), together with the branch-domain definition `main.tex:579` (`D \in \{(-ε, ε), [0, ε), (-ε, 0]\}`).
- **Note**: Proposition 3.15 states that for any bifurcation branch $(b_1, b_c)$ of $F^{N_1}$ on a branch domain $D_1$, under the generic fold conditions there exist two distinct fold bifurcation branches of $F^{N_1 \circ N_2}$ on $D_1 \cap D_2$ where $D_2 = [0, \delta)$ or $(-\delta, 0]$ is the fold half-line determined by the sign of $z''_\lambda(0)$. While this holds automatically whenever $D_1 = (-\varepsilon, \varepsilon)$ is two-sided, a branch domain $D_1$ in `main.tex:579` may be one-sided (`[0, ε)` or `(-ε, 0]`). When $D_1$ and $D_2$ lie on opposite sides of $0$, their intersection $D_1 \cap D_2 = \{0\}$ is not a branch domain and no nontrivial extension exists on any branch domain $D \subseteq D_1$.
- **Counterexample**: `prop_extbifbra_counterexample_one_sided` in `Papers/arxiv_2311_13506/CounterexampleShared.lean` constructs connected nonnegative-weight networks `foldCeW1` ($3 \times 3$) and `foldCeW2` ($2 \times 2$, satisfying `IsFFCN`), polynomial diffusive maps `foldCeG`($x, \lambda$) $= (-20 + 10\lambda) x + 10 x^3$ and `foldCeH`($x, y, \lambda$) $= (x - y) + (x^2 - y^2) - (x^3 - y^3)$, and the one-sided $N_1$ bifurcation branch `foldCeB1`($\lambda$) $= (\sqrt{\lambda}, -\sqrt{\lambda})$, `foldCeBc`($\lambda$) $= -\lambda$ on $D_1 = [0, 1)$. Every stated hypothesis of Proposition 3.15 holds at $\mu = 20$ (with $b_c \in C^\infty$, $\dim \ker = 1$, $b_c'(0) L_{N_2}^c \notin \mathrm{Im}$, and $H(v) \notin \mathrm{Im}$ for all $v \ne 0$), yet $z''_\lambda(0) = -2 < 0$ selects $D_2 = (-\delta, 0]$ and no equilibrium branch extension exists on any branch domain $D \subseteq [0, 1)$.
- **Formalization**: `exists_fold_branches_of_implicit_curve` and `exists_fold_extension_branches` (`Papers/arxiv_2311_13506/BifurcationFold.lean`) prove the sharp theorem for arbitrary branch domains $D_1$ under the explicit half-line compatibility condition that $D_1$ contain the fold half-line determined by the sign of $z''_\lambda(0)$ (i.e., the sign of the unique scalar $s$ with $s(b_c'(0) h_1 L_{N_2}^c) + H(v) \in \mathrm{Im}$), which is automatically satisfied whenever $D_1 = (-\varepsilon, \varepsilon)$. Similarly, `remark_L1971_pitchfork_extension` (`Papers/arxiv_2311_13506/BifurcationShared.lean`) proves the degenerate-Hessian pitchfork extension for arbitrary $D_1$, yielding the central branch on $D_1 \cap (-\delta, \delta)$ unconditionally and both $\sqrt{|\lambda|}$ arms on $D_1 \cap D_2$ whenever `IsBranchDomain (D₁ ∩ D₂)`.

## Source & Attribution

- **Title**: *The Bifurcation Coalescence Problem for Feedforward Coalescence Networks*
- **Author(s)**: Manuela Aguiar, Pedro Soares
- **Copyright**: Copyright © 2023 Manuela Aguiar, Pedro Soares (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.13506 (`arXiv:2311.13506v1`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, construction, lemma, proposition, corollary, and worked example in the compiled TeX of `arXiv:2311.13506v1` is formalized inside `namespace Papers.arxiv_2311_13506` and verified strictly **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and zero `sorry`s.

During formal verification, seven statement, formula, or sign discrepancies were identified in `arXiv:2311.13506v1` (`## Formalization Notes`). For each discrepancy, the formalization provides both a compiling counterexample on genuine networks/admissible systems and the repaired sharp theorem:

1. **Zero-eigenvalue semisimplicity (Remark 3.2 (i), `main.tex:779`)**: requires nonnegative coupling weights ($w_{ij} \ge 0$), failing for connected signed-weight networks (`exists_connected_signed_not_semisimple_zero`), while the geometric multiplicity identity $m_g(0) = m_g^1(0) + m_g^2(0) - 1$ holds unconditionally (`finrank_ker_coalesceMatrix_outLaplacian`).
2. **Multi-component tail generalized eigenvectors (Proposition 3.7 \[2\](ii)–(iii), `main.tex:1504–1506`)**: requires the merging/first-coordinate condition $v_{i,1} = 0$ on tail blocks for $\mu \ne 0$, matching parts (v)–(vi) at $\mu = 0$ (`not_prop_eig_geral_without_first_coord_zero`).
3. **Figure 3 fold direction (Example 3.16, `main.tex:1739,1756,1760`)**: sign inversion on $b'(0) L_{N_2}^c$ and $z''_\lambda(0)$; the true value is $-(g_{xx}+h_{11})^2 / (2 h_1 (g_{x\lambda}+h_{1\lambda}))$, reversing the fold branch side (`fig3_fold_implicit_derivs`, `fig3_fold_direction_counterexample`).
4. **Figure 4 quartic direction & tuple typo (Example 3.17, `main.tex:1804,1807,1812`)**: sign inversions on $z''_4(0) = +(g_{xx}+2h_{11})/h_1$ and $z^{(4)}_\lambda(0) = -3(g_{xx}+2h_{11})^4 / (4 h_1^3 (g_{x\lambda}+2h_{1\lambda}))$ (`fig4_quartic_implicit_derivs`, `fig4_quartic_direction_counterexample`), plus a 6-coordinate print `(0, 0, 0, 0, 0, b(\lambda))` for the 5-cell branch `(0, 0, 0, 0, b(\lambda))`.
5. **Higher-order shared-eigenvalue reduction (Proposition 3.18, `main.tex:1841–1885`)**: $\psi_{\lambda^k}(0,0) = 0$ (`k \ge 2`) need not follow solely from $(b_c)'(0) L_{N_2}^c \in \mathrm{Im}(\underline{\overline{J}}_F^{N_2})$, admitting elliptic isolated-zero counterexamples with no equilibrium extension (`prop_extbif2_counterexample_no_extension`). Amended theorems are proved under the invariant-axis hypothesis $\psi(\lambda, 0) = 0$ (`prop_extbif2_of_eventually_reduced_zero`), vanishing merging coordinate $b_c = 0$ near $0$ (`prop_extbif2_of_bc_eventually_zero`), and the hyperbolic Morse condition $\psi_{y\lambda}(0,0)^2 - \psi_{yy}(0,0)\psi_{\lambda\lambda}(0,0) > 0$ (`prop_extbif2_of_morse_condition`).
6. **Network 6 jets & growth rates (Example 3.21, `main.tex:1991–1993, 1999, 2022`)**: along the two nontrivial $N_1$ branches with $b_c = b_u$, $\psi_{y\lambda}(0,0) = 0$ identically (`net6_psi_ylam_zero_for_bu`); all six quadratic terms in $\psi_{yyy}(0,0)$ have opposite sign (`net6_psi_jets_and_triv`, `net6_pitchfork_counterexample`); and `7` of the `11` bifurcation branches have linear $O(|\lambda|)$ growth on a two-sided interval `(-δ, δ)` rather than $\sqrt{|\lambda|}$ (`exists_net6_eleven_plus_one_branches`).
7. **Half-line domain compatibility in fold extension (Proposition 3.15, `main.tex:1651–1658`)**: when the $N_1$ branch domain $D_1$ is one-sided opposite to the fold half-line $D_2$, $D_1 \cap D_2 = \{0\}$ is not a branch domain and no extension exists (`prop_extbifbra_counterexample_one_sided`). `exists_fold_branches_of_implicit_curve` and `exists_fold_extension_branches` prove the sharp theorem for arbitrary $D_1$ under half-line compatibility (automatically satisfied when $D_1 = (-\varepsilon, \varepsilon)$).

Note also Section 4 (`main.tex:2034–2036`), which sketches multi-step branch-domain composition qualitatively with reference to Soares (2018) `[S18, Proposition 5.3]` via the branch-domain convention `IsBranchDomain`.

## Module Map

The formalization reuses shared carriers from `Mathlib`, `TauCeti` (`Deriv.Second`, `ImplicitFunctionTheorem`, `ParametricFDeriv`, `SecondDerivative`), and `PaperLib` (`Combinatorics.Digraph.WeightedLaplacian`, `LinearAlgebra.Charpoly.Algebraic`, `LinearAlgebra.Eigenspace.Fitting`, `Analysis.Bifurcation.{Basic,LyapunovSchmidt,ScalarNormalForm}`).

| Module | Source correspondence | Key declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2311_13506/` | Umbrella export | Public re-export of all 15 sub-modules |
| `Defs.lean` | Section 2 (`L319–761`) | `couplingGraph`, `IsConnectedNetwork`, `valencyMatrix`, `IsRegular`, `coalesceMatrix`, `IsFFCN`, `admissibleSystem`, `IsDiffusive`, `jacobianAtOrigin_eq`, `IsEquilibriumBranch`, `IsBifurcationBranch`, `eigenvector_coalescence_of_zero_left`, `invariant_fullSynchronySubspace_iff` |
| `Spectrum.lean` | Section 3.1 (`L751–895`) | `charpoly_coalesceMatrix_outLaplacian`, `charpoly_isRoot_coalesceMatrix_outLaplacian_iff`, `isSemisimpleEigenvalue_zero_outLaplacian_of_nonneg`, `exists_connected_signed_not_semisimple_zero`, `finrank_ker_coalesceMatrix_outLaplacian`, `exists_joinVec_mem_maxGenEigenspace_coalesceMatrix_outLaplacian_iff`, `coalesceKernelBasis`, `isSemisimpleEigenvalue_coalesceMatrix_iff_of_mem_range` |
| `SpectrumChain.lean` | Section 3.1 (Proposition 3.7, `L1485–1515`) | `coalesceChain`, `X_pow_mul_charpoly_coalesceChain`, `exists_chainVecHead_mem_maxGenEigenspace_iff`, `exists_chainVecFrom_mem_maxGenEigenspace_iff`, `chainVecLast_mem_maxGenEigenspace_iff`, `not_prop_eig_geral_without_first_coord_zero` |
| `BifurcationSimple.lean` | Sections 2 & 3.2 (`L698–733, 1531–1566`) | `admissibleSystem_coalesce_merging_eq_neg_g`, `exists_diffusive_origin_shift`, `bifurcationBranch_germ_bijective_left_of_isUnit_right`, `bifurcationBranch_germ_bijective_right_of_isUnit_left`, `isBifurcationBranch_coalesce_of_agree` |
| `BifurcationFold.lean` | Section 3.2 (`L1613–1677`) | `isDiffusive_sndDeriv_sum_eq_zero`, `hessianQuadH_apply_eq`, `hessianQuadH_notMem_range_generic_iff`, `exists_fold_implicit_curve`, `exists_fold_extension_branches` |
| `ExamplesSpectrum.lean` | Sections 2 & 3.1 (`L374–611, 903–1345`) | `fig1W1`, `fig1AllOnes_eigenvalue_not_inherited`, `net6W1`, `net6W2`, `fig3W1`, `fig3W2`, `fig4W1`, `fig4W2`, `fig5W1`, `fig5W2`, and their spectral/eigenspace theorems |
| `LyapunovSchmidtTail.lean` | Section 3.2 (`L1819–1861`) | `dotProduct_ne_zero_iff_rootMultiplicity_eq_one`, `tailComplementW`, `tailReducedPsi`, `exists_rect_tailLyapunovSchmidt`, `deriv_deriv_tailReducedPsi_y_zero`, `deriv_lam_deriv_y_tailReducedPsi_zero`, `deriv_deriv_tailReducedPsi_lam_zero` |
| `BifurcationShared.lean` | Section 3.2 (`L1864–2023`) | `prop_extbif2_of_eventually_reduced_zero`, `prop_extbif2_of_bc_eventually_zero`, `prop_extbif2_of_morse_condition`, `remark_L1971_lambda_curve`, `remark_L1971_pitchfork_extension` |
| `CounterexampleShared.lean` | Section 3.2 (Propositions 3.15 and 3.18) | `counterexW1`, `counterexW2`, `prop_extbif2_counterexample_no_extension`, `foldCeW1`, `foldCeW2`, `prop_extbifbra_counterexample_one_sided` |
| `ExamplesFold.lean` | Section 3.2 (`L1575–1583, 1683–1761`) | `exists_fig5_transcritical_branches`, `exists_fig3_transcritical_branch`, `fig3_fold_implicit_derivs`, `exists_fig3_fold_branches`, `fig3_fold_direction_counterexample` |
| `ExamplesQuartic.lean` | Section 3.2 (Example 3.17, `L1768–1813`) | `exists_fig4_transcritical_branch`, `hessianQuadH_fig4W2`, `fig4_quartic_implicit_derivs`, `exists_fig4_quartic_branches`, `fig4_quartic_direction_counterexample` |
| `ExamplesShared.lean` | Section 3.2 (`L1956–1969`) | `exists_sync_scalar_tail`, `exists_twoCell_core_branches`, `exists_fig3_trivial_linear_branch`, `exists_fig3_all_three_bifurcation_branches` |
| `ExamplesFig6.lean` | Section 3.2 (Figure 6, `L1889–1951`) | `fig6W1`, `fig6W2`, `hessianQuadH_fig6W2`, `exists_fig6_coalescence_branches` |
| `ExamplesNet6Setup.lean` | Section 3.2 (Example 3.21, `L1979–1999`) | `net6V`, `rootMultiplicity_net6W2_three`, `hessianQuadH_net6W2`, `net6_psi_jets_and_triv` |
| `ExamplesNet6.lean` | Section 3.2 (Example 3.21, `L1985–2023`) | `exists_net6_eleven_plus_one_branches`, `net6_psi_ylam_zero_for_bu`, `net6_pitchfork_counterexample` |

## Verification

Verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) via:

- `lake build`
- `lake exe runLinter --no-build`
- `lake exe module-system Papers.arxiv_2311_13506`
- `lake exe axioms --module Papers.arxiv_2311_13506`
