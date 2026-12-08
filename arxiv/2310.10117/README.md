# Federated Learning with Convex Global and Local Constraints (`arXiv:2310.10117v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the convex constrained federated learning framework, primal-dual
characterizations, outer proximal augmented Lagrangian algorithm, inner inexact ADMM subproblem
solver, and worst-case iteration-complexity theory from:

> Chuan He, Le Peng, and Ju Sun, *Federated Learning with Convex Global and Local Constraints*,
> `arXiv:2310.10117v3` (2023).

## Formalization Notes

The notes below record mathematical statement discrepancies identified in Chuan He, Le Peng, and
Ju Sun, *Federated Learning with Convex Global and Local Constraints*, `arXiv:2310.10117v3`
(`main.tex`), together with compiling counterexamples satisfying
all standing hypotheses and the repaired formalizations in `Papers/arxiv_2310_10117/`.

### 1. Statement Discrepancies and Repairs

#### 1.1 Client Count $\sqrt{n}$ vs. Primal Dimension $\sqrt{d}$ in Outer Proximal AL Bounds

- **Source location**: Lemma 14 (`main.tex:664–674`), Lemma 15 and its iterate-distance bound
  (`main.tex:721–751`), Lemma 4 and Eq. (15) (`main.tex:301–307, 753–759`), the explicit
  outer-iteration bound in the proof of Theorem 5(a) (`main.tex:781–792`), Lemma 20 and its
  definitions of $L_{\nabla P, 1}$ and $\mathcal{Q}_2$ (`main.tex:1095–1118`), and the derived
  constants $L_{\nabla P, 2}$ and $\bar{b}$ in the proof of Theorem 5(b)
  (`main.tex:1129, 1149`).
- **Note**: In the proof of Lemma 14 (`main.tex:673`, adapting Lemma 5 of Lu and Zhou,
  *SIAM J. Optim.* 33(2), 2023), the preprint converts the $\ell_\infty$ stationarity measure over
  the primal vector $w \in \mathbb{R}^d$ via
  $\mathrm{dist}(0, \partial \ell_k(w^{k+1})) \le \sqrt{n}\,\mathrm{dist}_\infty(0, \partial \ell_k(w^{k+1}))$,
  using the number of clients $n$ rather than the primal ambient dimension $d$. This factor
  $\sqrt{n}$ propagates into the resolvent error bound $\beta\sqrt{n}\tau_k$ (Lemma 14),
  the iterate-distance bound of Lemma 15, the radius $r_0 + 2\sqrt{n}\bar{s}\beta$ of
  $\mathcal{Q}_1$ in Eq. (15) (Lemma 4), the outer complexity constant in the proof of
  Theorem 5(a), and the derived constants $L_{\nabla P, 1}$, $\mathcal{Q}_2$, $L_{\nabla P, 2}$,
  and $\bar{b}$ in Lemma 20 and the proof of Theorem 5(b). Whenever $d > n$, the literal
  $\sqrt{n}$ inequalities fail.
- **Counterexample**:
  `ConstrainedFLProblem.exists_proxALOrbit_not_norm_sub_resolventOp_le_sqrt_clients`
  (`Papers/arxiv_2310_10117/OuterProxAL.lean`) exhibits a problem with $d = 9$, $n = 1$,
  $f_1 \equiv 0$, $c \equiv 0$, $h \equiv 0$, $w^0 = 0$, $\mu^0 = 0$, $\bar{s} = 1$, $\beta = 1$,
  and $w^k = (1, \dots, 1) \in \mathbb{R}^9$ for $k \ge 1$, $\mu^k = 0$. All standing convexity
  and local Lipschitz assumptions hold, $(w^*, \mu^*) = (0, 0)$ is a strong dual pair, and
  $\mathrm{dist}_\infty(0, \partial \ell_0(w^1)) = \|w^1\|_\infty = 1 = \tau_0$, yet
  $\|(w^1, \mu^1) - \mathcal{J}(w^0, \mu^0)\| = \|w^1\| = 3 > 1 = \beta\sqrt{n}\tau_0$,
  simultaneously refuting the literal $\sqrt{n}$ bounds in Lemma 14, Lemma 15, and Eq. (15)
  (Lemma 4).
- **Formalization**: Replace $\sqrt{n}$ with $\sqrt{d}$ in `norm_sub_resolventOp_le`,
  `norm_primalDual_sub_opt_le_sum`, `outerBoundRadius`, `outerComplexBound`, `meritLipConst`,
  `totalInnerDeltaSq`, and `totalInnerStopConst`.

#### 1.2 Missing Ambient Dimension Factor $d$ in Inner ADMM $\ell_\infty \to \ell_2$ Error Conversion

- **Source location**: the one-step Lyapunov bound in the proof of Lemma 11
  (`main.tex:889–891`), Lemma 11 and Eq. (29) (`main.tex:433–438, 914–916`), Lemma 19 and its
  potential-decay inequality (`main.tex:968–972`), the stopping constant $b$ in the proof of
  Theorem 12 (`main.tex:1058–1060`), and Lemma 20 (definition of $\mathcal{Q}_2$) and the proof
  of Theorem 5(b) ($b_k$, $\bar{b}$) (`main.tex:1101, 1109, 1144, 1149`).
- **Note**: From the inner subproblem stopping tolerances
  $\mathrm{dist}_\infty(0, \partial \varphi_{0,t}(w^{t+1})) \le \varepsilon_{t+1}$ and
  $\|\nabla \varphi_{i,t}(u_i^{t+1})\|_\infty \le \varepsilon_{t+1}$ over $\mathbb{R}^d$, the
  proof at `main.tex:890` writes $\|e_i^{t+1}\| \le \varepsilon_{t+1}$ ($0 \le i \le n$), omitting
  the $\ell_\infty \to \ell_2$ dimension factor $\sqrt{d}$ (since
  $\|e_i^{t+1}\|^2 \le d\,\|e_i^{t+1}\|_\infty^2 \le d\,\varepsilon_{t+1}^2$). Consequently, the
  error terms $\frac{n+1}{2\sigma(1-q^2)}$ and $\frac{n+1}{\sigma^2(1-q^2)}$ in Eq. (29)
  (Lemma 11), $\frac{n+1}{2\sigma}$ in Lemma 19 and $b$, and
  $\frac{(n+1)^3\beta^2}{1-q^2}$ and $\frac{(n+1)^2\beta}{2}$ in the definition of $\mathcal{Q}_2$
  (Lemma 20), $b_k$, and $\bar{b}$ lack a factor of $d$ (and the final $\sqrt{(n+1)/(2\sigma)}$
  term in $b$, $b_k$, and $\bar{b}$ lacks $\sqrt{d}$). When $d > 1$, the literal dimension-free
  radius bounds in Eq. (29) (Lemma 11) and Lemma 20 ($\mathcal{Q}_2$) fail.
- **Counterexamples**:
  - `FiniteSumComposite.exists_admmOrbit_not_bounded_without_dim`
    (`Papers/arxiv_2310_10117/InexactADMMBounds.lean`) constructs a regular subproblem instance with
    $d = 5$, $n = 1$, $P_0(w) = P_1(w) = \frac{1}{2}\|w\|^2$, $h = 0$, $\sigma = 1$, $\rho_1 = 1$,
    $q = \frac{1}{2}$, $\tilde{w}^0 = \tilde{w}^* = 0$, $v_1 = (1,1,1,1,1) \in \mathbb{R}^5$, and
    $u_1^1 = \frac{3}{4}v_1$, satisfying every step tolerance of Algorithm 2 while yielding
    $\|u_1^1 - \tilde{w}^*\|^2 = \frac{45}{16} = 2.8125 > \frac{8}{3} \approx 2.667$.
  - `ConstrainedFLProblem.exists_coupledOrbit_not_bounded_without_dim`
    (`Papers/arxiv_2310_10117/TotalComplexity.lean`) embeds this trajectory at outer round $k = 0$
    into a valid coupled `IsCoupledProxALADMMOrbit` for $d = 5$, $n = 1$, $\beta = \frac{1}{2}$,
    $\bar{s} = \frac{1}{100}$, $q = \frac{1}{2}$, $\rho_1 = 1$, showing that for every $u$ in the
    literal $\sqrt{n}$-radius ball $\mathcal{Q}_1$, $\|u_1^{0,1} - u\|^2$ strictly exceeds the
    dimension-free $\mathcal{Q}_2$ squared radius of Lemma 20.
- **Formalization**: Include the ambient dimension factor $d$ (and $\sqrt{d}$) in `admmLyapunov_step_le`,
  `innerBoundRadiusSq`, `admmPotentialErrCoeff`, `admmStopConst`, `totalInnerDeltaSq`, and
  `totalInnerStopConst`.

#### 1.3 Omitted Initial Nonnegativity $a_0 \ge 0$ in Lemma 17

- **Source location**: Lemma 17 (`main.tex:923–931`).
- **Note**: Lemma 17 states that any sequence $\{a_t\}_{t \ge 0}$ satisfying
  $(1 + r) a_{t+1} \le a_t + c q^{2t}$ for $r, c > 0$ and $q \in (0, 1)$ satisfies
  $a_{t+1} \le \max\{q, 1/(1+r)\}^{t+1}(a_0 + c/(1-q))$, without assuming $a_0 \ge 0$. In the
  proof (`main.tex:941`), $(1+r)^{-(t+1)} a_0$ is replaced by $\max\{q, 1/(1+r)\}^{t+1} a_0$, which
  reverses direction when $a_0 < 0$ and $1/(1+r) < q$.
- **Counterexample**: `exists_seq_geometric_recurrence_counterexample`
  (`Papers/arxiv_2310_10117/InexactADMMComplexity.lean`) takes $r = 1$, $c = 1$, $q = \frac{3}{4}$,
  and $a_t = -100 \cdot 2^{-t}$, which satisfies $(1+r)a_{t+1} = a_t \le a_t + c q^{2t}$ for all
  $t \ge 0$, while $\max\{q, 1/(1+r)\}^1 (a_0 + c/(1-q)) = -72 < -50 = a_1$.
- **Formalization**: Require `0 ≤ a 0` in `seq_geometric_recurrence_le` (and separately prove the
  unconditional `seq_geometric_recurrence_le_raw` keeping $(1/(1+r))^t a_0$). In the paper's
  application (Lemma 19), nonnegativity holds because $S_0 \ge 0$.

### 2. Boundary and Indexing Notes

- **Outer stopping index $k_{\mathrm{stop}} \le 2\lceil K_{\epsilon_1,\epsilon_2}\rceil$**
  (`main.tex:779–792, 1151–1158`): Applying Lemma 16 over $K \le k \le 2K$ with
  $K = \lceil K_{\epsilon_1,\epsilon_2}\rceil$ yields termination at some index
  $k_{\mathrm{stop}} \in [K, 2K]$, giving at most $2\lceil K_{\epsilon_1,\epsilon_2}\rceil + 1$
  outer iterations (`outer_complexity_bound`) and summing inner rounds over
  $0 \le k \le k_{\mathrm{stop}} \le 2\lceil K_{\epsilon_1,\epsilon_2}\rceil$
  (`total_inner_complexity_bound`), preserving the $\mathcal{O}(\max\{\epsilon_1^{-2},\epsilon_2^{-2}\})$
  and $\widetilde{\mathcal{O}}(\max\{\epsilon_1^{-2},\epsilon_2^{-2}\})$ asymptotic orders.
- **Inner boundary $\tau = 1$** (`main.tex:359, 1068`): Algorithm 2 accepts $\tau \in (0, 1]$,
  whereas at $\tau = 1$ one has $\lvert\log \tau\rvert = 0$ while any run executes $T + 1 \ge 1$
  iterations. Accordingly, `FiniteSumComposite.inner_complexity_bigO` proves both
  $T + 1 \le C_1 + C_2 \lvert\log \tau\rvert$ on $(0, 1]$ and
  $T + 1 \le C \lvert\log \tau\rvert$ on $(0, 1/2]$ (and `total_inner_complexity_bigO` proves
  analogous bounds on $(0, 1)^2$ and $(0, 1/2]^2$).

## Source & Attribution

- **Title**: *Federated Learning with Convex Global and Local Constraints*
- **Author(s)**: Chuan He, Le Peng, Ju Sun
- **Copyright**: Copyright © 2023 Chuan He, Le Peng, Ju Sun (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.10117 (`arXiv:2310.10117v3`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized content**: All mathematical definitions, reformulations, lemmas, propositions,
  theorems, convex applications, and proofs from `main.tex`
  (Sections 1–5.1 and Appendices A–D, E.2), including the centralized proximal AL baseline
  (Appendix D), slack-variable decoupling (Eqs. (3)–(4)), convex federated Neyman–Pearson
  classification (Eq. (30)), and linear-equality-constrained quadratic programming (Appendix E.2).
- **Out-of-scope numerical material**: Empirical runtime/accuracy tables and plots on UCI/synthetic
  datasets (§5, Appendix E) and the fairness-aware classification experiment (Eq. (32),
  `main.tex:527–538`, explicitly noted by the authors to have nonconvex logistic-difference
  constraints outside the convex assumptions) are not formalized.
- **Statement discrepancies**: Three mathematical discrepancies in `arXiv:2310.10117v3` (notably
  client count $\sqrt{n}$ vs. primal ambient dimension $\sqrt{d}$ in outer proximal-AL norm bounds,
  a missing ambient-dimension factor $d$ in inner $\ell_\infty \to \ell_2$ error bounds, and a
  missing $a_0 \ge 0$ hypothesis in the geometric recurrence lemma) are amended in the main
  theorems and accompanied by compiling counterexamples in
  `## Formalization Notes`.
- **Joint non-vacuity**: `benchmarkFL_joint_nonvacuity` (`Applications.lean`) exhibits a concrete
  2-client ($d = 2$, $n = 2$) constrained problem with nonsmooth regularizer and quadratic
  constraint simultaneously satisfying `SatisfiesStandingConvex`, `HasLocallyLipschitzGrads`,
  `IsStrongDualPair`, and `IsKKTPair` with a nonzero optimal dual multiplier.

## Module Architecture

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2310_10117/`](Papers/arxiv_2310_10117/) | Root umbrella re-exporting all submodules |
| [`Defs.lean`](Papers/arxiv_2310_10117/Defs.lean) | Euclidean `L²` spaces, $\ell_\infty$ norms, orthant cones, `ConstrainedFLProblem`, `FiniteSumComposite`, KKT operator, resolvent, outer/centralized Prox-AL and inner ADMM orbits |
| [`ConvexDual.lean`](Papers/arxiv_2310_10117/ConvexDual.lean) | Extended Lagrangian calculus, KKT/strong-duality equivalence, merit gradients, strong convexity of `proxALSub`, maximal monotonicity of `kktOperator`, resolvent identities |
| [`LocalLipschitz.lean`](Papers/arxiv_2310_10117/LocalLipschitz.lean) | Local Lipschitz continuity of merit gradients (Lemma 7), quadratic-constraint global-Lipschitz counterexample (Remark 8), composite regularity (Eq. (17)) |
| [`Applications.lean`](Papers/arxiv_2310_10117/Applications.lean) | Slack-variable decoupling (Eqs. (3)–(4)), Neyman–Pearson FL (Eq. (30)), LCQP (Appendix E.2), and `benchmarkFL_joint_nonvacuity` |
| [`OuterProxAL.lean`](Papers/arxiv_2310_10117/OuterProxAL.lean) | Centralized and federated Prox-AL optimality (Appendix D, Theorem 3), resolvent bounds (Lemmas 14–15), $\mathcal{Q}_1$ enclosure (Lemma 4), PPA rate (Lemma 16), $\mathcal{O}(\max\{\epsilon_1^{-2}, \epsilon_2^{-2}\})$ outer complexity (Theorem 5(a)), and $\sqrt{n}$ counterexample |
| [`InexactADMM.lean`](Papers/arxiv_2310_10117/InexactADMM.lean) | Consensus problem (Eq. (24)), augmented Lagrangian equivalences (Eqs. (26)–(27)), unique subproblem minimizer, and inner stationarity (Theorem 10) |
| [`InexactADMMBounds.lean`](Papers/arxiv_2310_10117/InexactADMMBounds.lean) | Client optimality identities, one-step Lyapunov descent, compact enclosure $\mathcal{Q}$ (Lemma 11, Eq. (29)), and $d = 5$ dimension counterexample |
| [`InexactADMMComplexity.lean`](Papers/arxiv_2310_10117/InexactADMMComplexity.lean) | Geometric recurrence (Lemma 17 + counterexample), potential decay (Lemma 19), and $\mathcal{O}(\lvert\log \tau\rvert)$ inner complexity (Theorem 12) |
| [`TotalComplexity.lean`](Papers/arxiv_2310_10117/TotalComplexity.lean) | Coupled Algorithm 1 + Algorithm 2 soundness, uniform $\mathcal{Q}_2$ enclosure (Lemma 20), $\widetilde{\mathcal{O}}(\max\{\epsilon_1^{-2}, \epsilon_2^{-2}\})$ total inner complexity (Theorem 5(b)), and coupled $d = 5$ counterexample |

## Main Results Index

| Paper reference | Lean declaration | Module |
|:--- |:--- |:--- |
| Eq. (5), Assumption 0 | `ConstrainedFLProblem`, `SatisfiesStandingConvex` | `Defs.lean` |
| Eq. (7), Eq. (8), Definition 1 | `IsStrongDualPair`, `IsKKTPair`, `IsEpsOptimal`, `isKKTPair_iff_isStrongDualPair` | `Defs.lean`, `ConvexDual.lean` |
| Appendix A (KKT operator & resolvent) | `kktOperator`, `isMaximalMonotone_kktOperator`, `resolventOp`, `mem_kktOperator_iff_exactSub` | `Defs.lean`, `ConvexDual.lean` |
| Lemma 7, Remark 8 | `locallyLipschitz_gradient_merit`, `exists_globallyLipschitz_constraint_not_globallyLipschitz_meritServer` | `LocalLipschitz.lean` |
| Eq. (3), Eq. (30), Appendix E.2 (LCQP) | `isDecoupledOptimal_iff_isCoupledOptimal`, `neymanPearsonFL`, `lcqpFL` | `Applications.lean` |
| Theorem 3, Appendix D (cProx-AL) | `isEpsOptimal_of_outerStopCond`, `isEpsOptimal_of_centralizedStopCond` | `OuterProxAL.lean` |
| Lemma 14, Lemma 15, Lemma 4 | `norm_sub_resolventOp_le`, `norm_primalDual_sub_opt_le_sum`, `outerIterates_bound` | `OuterProxAL.lean` |
| Lemma 16, Theorem 5(a) | `inexactPPA_min_step_norm_le`, `outer_complexity_bound`, `outer_complexity_bigO` | `OuterProxAL.lean` |
| Eq. (24), Theorem 10 | `isMinOn_totalObj_iff_consensus`, `linfEDist_subdifferential_totalObj_le_of_innerStopCond` | `InexactADMM.lean` |
| Lemma 11, Eq. (29) | `admmLyapunov_step_le`, `admm_iterates_bound`, `innerBoundRadiusSq` | `InexactADMMBounds.lean` |
| Lemma 17, Lemma 19, Theorem 12 | `seq_geometric_recurrence_le`, `admmPotential_geometric_le`, `inner_complexity_bigO` | `InexactADMMComplexity.lean` |
| Lemma 20, Theorem 5(b) | `isProxALOrbit_of_coupledOrbit`, `totalInner_iterates_bound`, `total_inner_complexity_bound`, `total_inner_complexity_bigO`, `coupledOrbit_total_inner_complexity_bigO` | `TotalComplexity.lean` |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2310_10117
```
