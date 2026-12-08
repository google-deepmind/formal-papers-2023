# Formalization of `arXiv:2312.00126`: Positive Solutions to Semilinear Dirichlet Problems with General Boundary Data

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Reference: Lucian Beznea and Alexandra Teodor, *Positive solutions to semilinear Dirichlet problems with general boundary data*, `arXiv:2312.00126` (`v1`, 2023-11-30), `main.tex`.

### 1. Kato Singularity Kernel Exponent for $d \ge 3$ (`main.tex:375`)

- **Statement in source**: In the displayed definition of the Green function $g \colon \mathbb{R}^d \to \mathbb{R} \cup \{\infty\}$ on `main.tex:371-385`, the branch for $d \ge 3$ is printed as $g(u) = |u|^{d-2}$ rather than the Newtonian singularity $|u|^{2-d}$ (which is used consistently later in the definitions of Green-tight functions and Green kernel bounds at `main.tex:410, 417, 425`).
- **Counterexample (`Papers.arxiv_2312_00126.erratum_kato_exponent_d_ge_three_counterexample`)**: In dimension $d = 3$ on the open unit ball $D = B(0, 1) \subset \mathbb{R}^3$, the radial function $w(y) = \|y\|^{-5/2}$ belongs to $L^1(B(0, 1))$ and satisfies
  \[
    \lim_{\alpha \to 0^+} \sup_{x \in \mathbb{R}^3} \int_{B(x, \alpha)} \|x - y\|^{3 - 2}\,\bigl|(\mathbf{1}_{B(0, 1)} w)(y)\bigr|\,\mathrm{d}y = 0,
  \]
  yet $\int_{B(0, 1)} \|y\|^{-5/2} \|0 - y\|^{2 - 3}\,\mathrm{d}y = \int_{B(0, 1)} \|y\|^{-7/2}\,\mathrm{d}y = +\infty$, so $w$ is not Green-tight on $B(0, 1)$ and $\mathbf{1}_{B(0, 1)} w$ does not belong to the Kato class $J$.
- **Resolution in formalization**: We define the Kato kernel using the canonical singular profile `ProbabilityTheory.katoGreenProfile` ($\|u\|^{2 - d}$ for $d \ge 3$), under which Remark 2.6 (`remark_2_6_isGreenTight_iff_indicator_in_kato`) holds identically.

### 2. Nonpositivity / Gaugeability Hypothesis in Theorem 2.7 (`main.tex:500-508`)

- **Statement in source**: Theorem 2.7 asserts uniqueness of bounded continuous weak solutions to the linear Dirichlet problem associated with $\frac{1}{2}\Delta + q$ on a bounded regular domain $D \subset \mathbb{R}^d$ ($d \ge 3$) for any $q \in J$, without assuming $q \le 0$ on $D$ (or subcriticality / gaugeability $\sup_{x \in D} \mathbb{E}^x[e_q(\tau_D)] < \infty$, as in Theorem 3.21 of Chung & Zhao, *From Brownian Motion to Schrödinger's Equation*, 1995, which is cited in the proof at `main.tex:525, 562, 575` for the nonpositive Feynman–Kac resolvent identity `(45)`).
- **Counterexample (`Papers.arxiv_2312_00126.erratum_theorem_2_7_positive_potential_counterexample`)**: On the regular unit ball $D = B(0, 1) \subset \mathbb{R}^3$ with the positive bounded Kato potential $q(x) = \frac{\pi^2}{2}\mathbf{1}_{B(0, 1)}(x) \in J$ and boundary datum $\phi \equiv 0 \in b\mathcal{B}_+(\partial D)$, both the smooth radial Dirichlet eigenfunction
  \[
    u_1(x) = \begin{cases} \dfrac{\sin(\pi \|x\|)}{\|x\|}, & x \neq 0, \\[2mm] \pi, & x = 0, \end{cases}
  \]
  and $u_2 \equiv 0$ are bounded continuous weak solutions on $B(0, 1)$ to $\frac{1}{2}\Delta u + q u = 0$ converging classically (hence with control $k = 0$) to $0$ on $\partial B(0, 1)$, while $u_1(0) = \pi \neq 0 = u_2(0)$.
- **Resolution in formalization**: Theorem 2.7 (`theorem_2_7_schrodinger_uniqueness` and `theorem_2_7_schrodinger_uniqueness_ereal`) is formalized with the sharp nonpositivity hypothesis $q(x) \le 0$ for all $x \in D$, which is satisfied in all Section 3 applications where $q_u(x) = -F(x, u(x))/u(x) \le 0$.

### 3. Minor Notational Notes

- At `main.tex:293`, the ambient space for the starting point $x$ of $d$-dimensional Brownian motion is printed as $x \in \mathbb{R}$ rather than $x \in \mathbb{R}^d$.
- At `main.tex:645, 798`, the domain of the auxiliary Borel function $g \ge 0$ defining the harmonic control $k = H_D g$ is written $\mathcal{B}_+(D)$ rather than $\mathcal{B}_+(\partial D)$ (matching Theorem 2.5 at `main.tex:363`). In Lean, $g$ is a nonnegative Borel function on $\mathbb{R}^d$ integrated against harmonic measure $\omega_D^x$ on $\partial D$.

## Source & Attribution

- **Title**: *Positive solutions to semilinear Dirichlet problems with general boundary data*
- **Author(s)**: Lucian Beznea, Alexandra Teodor
- **Copyright**: Copyright © 2023 Lucian Beznea, Alexandra Teodor (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.00126 (`arXiv:2312.00126v1`, `v1`, submitted 2023-11-30); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification Status

This Lean 4 formalization covers all definitions, remarks, propositions, lemmas, theorems, corollaries, examples, and proofs in `arXiv:2312.00126` (`v1`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Controlled boundary convergence and linear stochastic Dirichlet problem** (`ControlledDirichlet.lean`, Sections 1–2.1 and Appendix): Cornea's controlled convergence $h \xrightarrow{k} f$, linearity under addition of control functions (Remark 2.1(iv)), automatic continuity of boundary traces for classical solutions and non-existence of classical solutions for discontinuous boundary data (Proposition 2.2), equivalence between classical Dirichlet solutions and bounded control functions (Remark 2.3(ii)), uniqueness of harmonic solutions under superharmonic controls (Corollary 2.4), and stochastic controlled resolutivity $H_D f \xrightarrow{H_D g} f$ with harmonic control $k = H_D g$ for nonnegative Borel boundary data via monotone class induction (Theorem 2.5 and Appendix).
- **Kato class, Green-tight potentials, and linear Schrödinger uniqueness** (`LinearSchrodinger.lean`, Subsection 2.2): the dimension-dependent Kato singularity kernel $g_d$, Kato class $J$, Green-tightness and norm $\|w\|_D$, boundary vanishing and distributional Poisson equation $\frac{1}{2}\Delta(G_D q) = -q$ for Green potentials of Green-tight weights, equivalence between Green-tightness on $D$ and $\mathbf{1}_D w \in J$ (Remark 2.6), killed Feynman–Kac semigroup $T_t$ and potential operator $V$, uniqueness of bounded continuous weak solutions to $\frac{1}{2}\Delta u + q u = 0$ for nonpositive Kato potentials $q \le 0$ on $D$ (Theorem 2.7), and formal counterexamples documenting two statement discrepancies in the preprint (see `## Formalization Notes`).
- **Semilinear elliptic Dirichlet problem** (`SemilinearDirichlet.lean`, Section 3): completeness of the admissible slice $\Lambda = \{u \in b\mathcal{B}(D) : m \le u \le \widetilde{m}\}$ under the uniform metric on $D$, contraction property of $(T u)(x) = \mathbb{E}^x[e_{q_u}(\tau_D)\phi(X(\tau_D))]$ under uniform Lipschitzness of $H_x(y) = F(x, y) / y$ and $\|\phi\|_\infty < d / (R^2 C)$, linearized weak Dirichlet regularity and Duhamel formula $(T u)(x) - (H_D \phi)(x) = G_D(q_u T u)(x)$ (Lemma 3.2), existence of positive continuous weak solutions with harmonic control $k = H_D g$ via Banach's fixed-point theorem (Theorem 3.1), uniform convergence of probabilistic Picard iterates $v_{n+1} = T v_n$ (Remark 3.3), differentiable and $C^1$ sufficient criteria (Examples (1) and (2)), uniqueness in $\Lambda$ (Theorem 3.4), and a concrete three-dimensional unit-ball benchmark with discontinuous boundary data.

## Module Structure

- `Papers/arxiv_2312_00126/`: Root export importing the paper formalization modules.
- `Papers/arxiv_2312_00126/ControlledDirichlet.lean`: Sections 1–2.1 and Appendix (`TendstoControlled`, Proposition 2.2, Remark 2.3(ii), Corollary 2.4, Theorem 2.5, and 3D hemisphere benchmark).
- `Papers/arxiv_2312_00126/LinearSchrodinger.lean`: Subsection 2.2 (`IsInKatoClass`, `IsGreenTightOn`, Remark 2.6, `feynmanKacSemigroupOp`, `feynmanKacPotentialOp`, Theorem 2.7, and formalization notes counterexamples).
- `Papers/arxiv_2312_00126/SemilinearFixedPoint.lean`: Section 3 functional-analytic setup (`AdmissibleSlice`, `slopeFun`, `semilinearPotential`, `stoppedFeynmanKacFunctional`, `semilinearFixedPointOp`, `semilinearSliceOp`, and `semilinearSliceOp_contractingWith`).
- `Papers/arxiv_2312_00126/SemilinearDirichlet.lean`: Section 3 main theorems (Lemma 3.2, Theorem 3.1, Remark 3.3, Examples (1) and (2), Theorem 3.4, and 3D unit-ball witness).
- `PaperLib/Probability/BrownianPotential/`: Reusable Brownian potential theory supporting the formalization (`ControlledConvergence`, `HarmonicMeasure`, `HarmonicResolutivity`, `GreenKernel`, `KatoGreen`, `GreenPotentialRegularity`, `FeynmanKacPotential`, `FeynmanKacResolvent`, and `FeynmanKacBoundary`).
