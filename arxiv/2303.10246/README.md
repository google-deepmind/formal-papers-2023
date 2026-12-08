# Formalization of `arXiv:2303.10246v1` (*Generalization of Lohwater-Pommerenke's Theorem*)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All notes below refer strictly to the compiled text of `main.tex`
(`arXiv:2303.10246v1`, P. V. Dovbush, *Generalization of Lohwater-Pommerenke's Theorem*).

### 1. Statement Discrepancies in Theorem 0.3 (lines 154–158 and 219–223)

#### Source location & description
In `main.tex` lines 156–157, Theorem 0.3 states:

> Let $\Omega \subset \mathbb{C}^n$ be a bounded domain. If $f : \Omega \to \mathbb{C}$ is a normal
> holomorphic function, then for every choice of sequences $\{p_j\}$ in $\Omega$ and $\{r_j\}$,
> $r_j > 0$, with $\lim_{j \to \infty} r_j / \delta_j = 0$, where $\delta_j = \mathrm{dist}(p_j, \Omega)$,
> the sequence $\{f(p_j + r_j \zeta)\}$ converges locally uniformly to a constant function in
> $\mathbb{C}^n$.

There are three discrepancies relative to the mathematical argument in lines 159–223:
1. **Boundary distance notation**: line 157 writes $\delta_j = \mathrm{dist}(p_j, \Omega)$ (which
   equals $0$ for $p_j \in \Omega$), whereas line 103 writes $\delta_j = \mathrm{dist}(p_j, \partial\Omega)$
   and line 230 writes $\delta_j = \delta_\Omega(p_j)$.
2. **Subsequence extraction**: even for bounded normal functions on the unit disc, the full sequence
   $\{f(p_j + r_j \zeta)\}$ need not converge when $\{p_j\}$ has distinct accumulation points in
   $\Omega$. (Line 220 of the proof indeed extracts a diagonal subsequence $\{g_{j_k}\}$.)
3. **Divergence to $\infty$ branch in Marty's criterion**: Marty's criterion (line 219) yields
   subsequences that either converge locally uniformly to a holomorphic function *or* diverge locally
   uniformly to $\infty$. An unbounded normal holomorphic function can fall solely into the second
   branch, with no subsequence converging to a finite constant in $\mathbb{C}$.

#### Lean counterexamples (canonical unit disc)
Both counterexamples live in `Papers/arxiv_2303_10246/Errata.lean` on the bounded open connected
unit disc $\Omega = B(0, 1) \subset \mathbb{C}^1$ (`ball (0 : EuclideanSpace ℂ (Fin 1)) 1`):
- `Papers.arxiv_2303_10246.not_tendsto_of_isNormalOn_identity_finOne`: takes $f(z) = z_0$
  (bounded, hence normal on $\Omega$), $p_{2k} = 0$, $p_{2k+1} = 1/2$, and $r_j = (j + 2)^{-1}$
  (so $r_j / \mathrm{dist}(p_j, \partial\Omega) \to 0$). The full sequence $\{f(p_j + r_j \zeta)\}$
  oscillates between $0$ and $1/2$ at $\zeta = 0$ and fails to converge locally uniformly to any
  constant.
- `Papers.arxiv_2303_10246.not_exists_subseq_tendsto_const_of_isNormalOn_recip_finOne`: takes
  $f(z) = (1 - z_0)^{-1}$ (proved normal on $\Omega$ with constant $C = 1$),
  $p_j = 1 - (j + 2)^{-1}$, and $r_j = (j + 2)^{-2}$ (so
  $r_j / \mathrm{dist}(p_j, \partial\Omega) = (j + 2)^{-1} \to 0$). At $\zeta = 0$,
  $|f(p_j)| = j + 2 \to \infty$, so **no** subsequence converges locally uniformly to any finite
  constant $c \in \mathbb{C}$.

#### Repaired formalization
`Papers.arxiv_2303_10246.normal_rescaling_subseq_tendsto_const_or_atTop` in
`Papers/arxiv_2303_10246/MainTheorems.lean` uses `Metric.infDist (p j) (frontier Ω)` and
establishes the sharp subsequential dichotomy: some subsequence `φ` satisfies either locally
uniform convergence on $\mathbb{C}^n$ to a constant $c \in \mathbb{C}$ or locally uniform
divergence on $\mathbb{C}^n$ to $\infty$. Consequently, Corollary 0.4
(`Papers.arxiv_2303_10246.not_isNormalOn_of_rescaling_tendstoLocallyUniformlyOn`) remains
completely valid.

---

### 2. Converse Step in the Proof of Theorem 0.2 (lines 136–149)

#### Source location & description
Theorem 0.2 (lines 94–101) states the sufficiency direction: a non-constant holomorphic
function $f$ on $\Omega \subset \mathbb{C}^n$ is non-normal *if* there exist sequences $z_j \in \Omega$,
$\rho_j = 1 / f^\sharp(z_j) \to 0$, such that $g_j(\zeta) = f(z_j + \rho_j \zeta)$ converges
locally uniformly in $\mathbb{C}^n$ to a non-constant entire function $g$ with
$g^\sharp(\zeta) \le g^\sharp(0) = 1$. That stated direction holds (formalized and generalized in
`Papers.arxiv_2303_10246.not_isNormalOn_of_zalcman_rescaling`).

However, the proof in lines 102–151 instead argues for the *converse* direction (necessity of Zalcman
rescaling for non-normality, corresponding to the "sufficient condition for normality" mentioned in
the abstract, line 46):
- Lines 103–136 show that if $f$ is normal on $\Omega$, then for every sequence $\{p_j\} \subset \Omega$
  with $\delta_j = \mathrm{dist}(p_j, \partial\Omega)$, the family $\{g_j(\zeta) = f(p_j + \delta_j \zeta)\}$
  is normal on $B(0, 1)$.
- Line 138 then writes: *"So if $f$ is not normal function in $\Omega$, then there exists a sequence
  $\{p_j\}$ in $\Omega$ such that $\{g_j(\zeta) := f(p_j + \delta_j \zeta)\}$ is not a normal sequence
  in a point, say, $\zeta_0$, $\zeta_0 \in B(0, 1)$."*

In complex dimension $n \ge 2$, this converse step does not hold in general because the infinitesimal
Kobayashi metric $K_\Omega(z, v)$ can grow strictly slower than $\|v\| / \mathrm{dist}(z, \partial\Omega)$
in complex-tangential directions (for instance, at rate $\mathrm{dist}(z, \partial\Omega)^{-1/2}$ on
the Euclidean unit ball).

#### Lean counterexample (unit ball in $\mathbb{C}^2$)
`Papers.arxiv_2303_10246.exists_not_isNormalOn_finTwo_ball_with_rescaled_normal` in
`Papers/arxiv_2303_10246/Errata.lean` establishes on the smooth convex bounded unit ball
$\Omega = B(0, 1) \subset \mathbb{C}^2$ that the rational function
$$f(z_0, z_1) = \frac{z_1}{1 - z_0}$$
satisfies all standing hypotheses and:
1. $f$ is holomorphic and non-constant on $\Omega$, yet **not normal** on $\Omega$: along
   $z_k = (1 - (k + 2)^{-1}, 0)$ in direction $e_1 = (0, 1)$,
   $L_{z_k}(\log(1 + |f|^2), e_1) = (k + 2)^2$ while
   $K_\Omega(z_k, e_1)^2 = (1 - (1 - (k + 2)^{-1})^2)^{-1} \le k + 2$, so the ratio diverges to
   $\infty$.
2. Throughout $\Omega$, $\mathrm{dist}(z, \partial\Omega) f^\sharp(z) \le 1$.
3. Consequently, for **every** sequence $\{p_j\}$ in $\Omega$, the unit-ball rescaled family
   $\{f(p_j + \delta_j \zeta)\}$ **is** a normal family on $B(0, 1)$ (contradicting line 138), and
   no sequences $z_j \in \Omega$ with $\rho_j = 1 / f^\sharp(z_j)$ can have $z_j + \rho_j B(0, R) \subseteq \Omega$
   for large $j$ and $R = 2$ (since $\mathrm{dist}(z_j, \partial\Omega) \le \rho_j$).

In addition, `Papers.arxiv_2303_10246.exists_not_isNormalOn_finTwo_ball_satisfying_LP_conclusion`
shows that the same function $f(z_0, z_1) = z_1 / (1 - z_0)$ satisfies the subsequential dichotomy
of Theorem 0.3 for every sequence $\{p_j\} \subset \Omega$ and $\{r_j\}$ with
$r_j / \mathrm{dist}(p_j, \partial\Omega) \to 0$, confirming Remark 0.5 (line 235) that the
converse to Theorem 0.3 fails for $n \ge 2$.

#### Repaired partial converse and 1D equivalence
Both valid components of the proof of Theorem 0.2 are formalized in
`Papers/arxiv_2303_10246/MainTheorems.lean`:
- `Papers.arxiv_2303_10246.isNormalFamilyOn_rescaled_of_isNormalOn`: normality on $\Omega$ implies
  normality of all unit-ball rescalings $\{f(p_j + \delta_j \zeta)\}$ on $B(0, 1)$.
- `Papers.arxiv_2303_10246.exists_zalcman_rescaling_of_not_isNormalFamilyOn_rescaled`: whenever
  some sequence $\{p_j\} \subset \Omega$ produces a non-normal family $\{f(p_j + \delta_j \zeta)\}$
  on $B(0, 1)$, Zalcman's lemma yields a rescaling sequence $(z_k, \rho_k)$ converging to a
  non-constant entire function $g$ with $g^\sharp(\zeta) \le g^\sharp(0) = 1$.
- `Papers.arxiv_2303_10246.not_isNormalOn_ball_finOne_iff_exists_zalcman_rescaling`: on any
  one-dimensional Euclidean disc $B(a, R) \subset \mathbb{C}^1$ (where
  $K_{B(a, R)}(z, v) \ge \|v\| / (2\,\mathrm{dist}(z, \partial B(a, R)))$), both directions hold as
  an exact equivalence.

---

### 3. Minor Typographical Slips

- **Line 82**: In the display formula for $K_\Omega(z, v)$, `g : \Omega \to U` is a typographical
  slip for `g : U \to \Omega` (as confirmed by $g(0) = z \in \Omega$, $g'(0) = v / \alpha \in \mathbb{C}^n$,
  and lines 106, 111, 178, 183). Formalized using `Complex.kobayashiMetric` with holomorphic discs
  $B_{\mathbb{C}}(0, 1) \to \Omega$.
- **Lines 125, 141, 146, 196, 206**: The proof text occasionally writes $f_j$ for $f$.

## Source & Attribution

- **Title**: *Generalization of Lohwater-Pommerenke's Theorem*
- **Author**: P. V. Dovbush
- **Source**: https://arxiv.org/abs/2303.10246 (`arXiv:2303.10246v1`, math.CV, 2023-03-17)
- **Copyright**: Copyright © 2023 P. V. Dovbush (retained by the author under the license below).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  canonical URL: https://creativecommons.org/licenses/by/4.0/ ;
  legal code: https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: The source work and this adapted formalization are provided without
  warranties of any kind (see Section 5 of CC BY 4.0).
- **Modifications**: The Lean 4 modules in `Papers/arxiv_2303_10246/` (and `Papers/arxiv_2303_10246/`),
  together with `README.md`, are an AI-generated Lean 4 formalization adapted from
  the source preprint.
- **Non-Endorsement**: No endorsement by the original author is implied.

## Mathematical Scope

This project formalizes P. V. Dovbush's preprint *"Generalization of Lohwater-Pommerenke's Theorem"*
(`arXiv:2303.10246v1`, compiled TeX in `main.tex`) in Lean 4 using
standard foundational axioms (`propext`, `Classical.choice`, `Quot.sound`) — i.e., **standard Lean
axioms**, without custom axioms or external theorem assumptions.

All objects are modeled directly on canonical geometric and analytic carriers:
- complex domains $\Omega \subseteq \mathbb{C}^n$ on `EuclideanSpace ℂ (Fin n)` (and arbitrary
  complex normed / inner product spaces where natural);
- the Levi form $L_z(\log(1 + |f|^2), v)$ via `TauCeti.leviForm`;
- the spherical derivative $f^\sharp(z) = \|Df(z)\| / (1 + |f(z)|^2)$ via `Complex.sphericalDeriv`
  (proved equal to $\sup_{\|v\|=1} \sqrt{\mathrm{Re}\, L_z(\log(1+|f|^2), v)}$);
- the infinitesimal Kobayashi–Royden metric $K_\Omega(z, v)$ via `Complex.kobayashiMetric`
  (including its explicit evaluation on Euclidean balls);
- multivariate Marty's normal-families criterion and Zalcman's rescaling lemma (`MR4071476`), proved
  in full under standard Lean axioms.

### Truthful Status of Source Results

- **Definition 0.1 & Kobayashi–Spherical Rescaling Bounds (0.1)–(0.5)**: formalized faithfully on
  `Papers.arxiv_2303_10246.IsNormalOn` alongside `Papers.arxiv_2303_10246.isNormalOn_of_bounded`
  (bounded holomorphic functions on open sets are normal) and the $\mathbb{C}^2$ witness
  `Papers.arxiv_2303_10246.isNormalOn_finTwo_proj_zero`.
- **Theorem 0.3**: formalized in repaired subsequential dichotomy form
  (`Papers.arxiv_2303_10246.normal_rescaling_subseq_tendsto_const_or_atTop`), replacing
  $\mathrm{dist}(p_j, \Omega)$ with $\mathrm{dist}(p_j, \partial\Omega)$ and capturing both
  subsequential convergence to a constant and local uniform divergence to $\infty$ (with compiling
  counterexamples to the literal full-sequence constant claim in `## Formalization Notes` and `Errata.lean`, plus
  the $\mathbb{C}^2$ witness `Papers.arxiv_2303_10246.normal_rescaling_finTwo_witness`).
- **Corollary 0.4**: formalized and generalized (dropping unnecessary connectedness and
  differentiability side assumptions) in
  `Papers.arxiv_2303_10246.not_isNormalOn_of_rescaling_tendstoLocallyUniformlyOn`.
- **Theorem 0.2**: the stated sufficiency direction (*existence of Zalcman
  rescaling implies non-normality*) is formalized and generalized in
  `Papers.arxiv_2303_10246.not_isNormalOn_of_zalcman_rescaling`. The true components of its proof
  (`Papers.arxiv_2303_10246.isNormalFamilyOn_rescaled_of_isNormalOn`,
  `Papers.arxiv_2303_10246.exists_zalcman_rescaling_of_not_isNormalFamilyOn_rescaled`), the sharp
  one-dimensional equivalence
  (`Papers.arxiv_2303_10246.not_isNormalOn_ball_finOne_iff_exists_zalcman_rescaling`), and a
  non-degenerate $\mathbb{C}^2$ joint-hypothesis witness
  (`Papers.arxiv_2303_10246.zalcman_rescaling_finTwo_witness`) are also proved, while compiling
  $\mathbb{C}^2$ counterexamples refuting the converse step asserted in the preprint's proof and
  the converse to Theorem 0.3 are given in `Errata.lean`.

## Module Structure & Source Mapping

| Source Location (`main.tex`, `arXiv:2303.10246v1`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Eq. (0.1), Definition 0.1, Eqs. (0.2)–(0.5) | `Papers.arxiv_2303_10246.Basic` | `Papers.arxiv_2303_10246.IsNormalOn`, `Papers.arxiv_2303_10246.isNormalOn_iff_spherical_ineq`, `Papers.arxiv_2303_10246.ball_infDist_frontier_subset`, `Papers.arxiv_2303_10246.sphericalDeriv_le_of_isNormalOn_ball`, `Papers.arxiv_2303_10246.sphericalDeriv_rescaled_le_div_of_isNormalOn`, `Papers.arxiv_2303_10246.isNormalOn_of_bounded`, `Papers.arxiv_2303_10246.isNormalOn_finTwo_proj_zero` |
| Theorem 0.3 (repaired), Corollary 0.4, Theorem 0.2, proof components, 1D equivalence & $\mathbb{C}^2$ witnesses | `Papers.arxiv_2303_10246.MainTheorems` | `Papers.arxiv_2303_10246.normal_rescaling_subseq_tendsto_const_or_atTop`, `Papers.arxiv_2303_10246.not_isNormalOn_of_rescaling_tendstoLocallyUniformlyOn`, `Papers.arxiv_2303_10246.not_isNormalOn_of_zalcman_rescaling`, `Papers.arxiv_2303_10246.isNormalFamilyOn_rescaled_of_isNormalOn`, `Papers.arxiv_2303_10246.exists_zalcman_rescaling_of_not_isNormalFamilyOn_rescaled`, `Papers.arxiv_2303_10246.not_isNormalOn_ball_finOne_iff_exists_zalcman_rescaling`, `Papers.arxiv_2303_10246.normal_rescaling_finTwo_witness`, `Papers.arxiv_2303_10246.zalcman_rescaling_finTwo_witness` |
| Counterexamples to literal Theorem 0.3 & Theorem 0.2 proof step, plus Remark 0.5 (lines 233–241) | `Papers.arxiv_2303_10246.Errata` | `Papers.arxiv_2303_10246.infDist_frontier_ball_zero_one`, `Papers.arxiv_2303_10246.not_tendsto_of_isNormalOn_identity_finOne`, `Papers.arxiv_2303_10246.not_exists_subseq_tendsto_const_of_isNormalOn_recip_finOne`, `Papers.arxiv_2303_10246.exists_not_isNormalOn_finTwo_ball_with_rescaled_normal`, `Papers.arxiv_2303_10246.exists_not_isNormalOn_finTwo_ball_satisfying_LP_conclusion`, `Papers.arxiv_2303_10246.remark_lohwater_pommerenke_speed_counterexample` |
| Umbrella re-export | `Papers.arxiv_2303_10246` | Re-exports `Basic`, `MainTheorems`, and `Errata` |

## Verification

- All modules build cleanly (`lake build`) and pass `runLinter`
  (including axiom auditing) and `module-system` checks using only standard Lean axioms
  (`propext`, `Classical.choice`, `Quot.sound`).
- Detailed mathematical notes and counterexamples for discrepancies between the preprint text and
  amended statements appear in [Formalization Notes](#formalization-notes).
