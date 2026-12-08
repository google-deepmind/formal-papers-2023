# New Semidefinite Relaxations for a Class of Complex Quadratic Programming Problems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Yingzhe Xu, Cheng Lu, Zhibin Deng, and Ya-Feng Liu
- **Source**: `arXiv:2305.09934v1` (*Journal of Global Optimization*, DOI: `10.1007/s10898-023-01290-z`)
- **Umbrella module**: `Papers.arxiv_2305_09934` (`Papers/arxiv_2305_09934/`)

## Source & Attribution

- **Title**: *New semidefinite relaxations for a class of complex quadratic programming problems*
- **Author(s)**: Yingzhe Xu, Cheng Lu, Zhibin Deng, Ya-Feng Liu
- **Copyright**: Copyright © 2023 Yingzhe Xu, Cheng Lu, Zhibin Deng, Ya-Feng Liu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.09934 (`arXiv:2305.09934v1`); DOI: https://doi.org/10.1007/s10898-023-01290-z
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Verification

This directory formalizes the mathematical definitions, propositions, theorems, remarks,
constraint-dropping simplifications, the three-dimensional strict-separation example of Section 4,
and the Sections 5.1–5.2 signal-processing relaxation formulations and bound hierarchies of
`arXiv:2305.09934v1` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`),
with zero `sorry`s, zero external `megatheorem` axioms, and zero open-conjecture hypotheses.

In Section 5, the phase-quantized radar waveform design problem (Section 5.1) and the discrete
transmit beamforming problem (Section 5.2) together with their `(ECSDP)` and `(CSDP)` relaxation
hierarchies, McCormick-redundancy equivalences, and concrete benchmark feasibility witnesses are
formalized in `Papers/arxiv_2305_09934/RadarWaveform.lean` and
`Papers/arxiv_2305_09934/TransmitBeamforming.lean`. The randomized Monte Carlo solver benchmark
tables in Section 5 (Tables 1–4, reporting empirical MOSEK/CPLEX runtimes and sampled Gaussian
instance gap percentages, as well as the randomized experiments of Section 5.3) are empirical
computational benchmarks rather than formal theorem statements.

## Formalization Notes

Two minor statement gaps observed during formalization of `CSDR.tex`
(`arXiv:2305.09934v1`) are recorded below together with compiling counterexamples satisfying the
standing assumptions and sharp repaired theorems proved under standard Lean axioms:

1. **Omitted polar nonnegativity $0 \le R_{ij}$ in the display defining $\mathcal{H}_{ij}$
   (Section 2, Eq. `(3)` at `CSDR.tex:203-205` and Theorem 2.1 at
   `CSDR.tex:207-220`, citing Corollary 5 of Chen, Atamtürk, and Oren 2017)**:
   In Eqs. `(1)` and `(2)` (`CSDR.tex:184-190`) and `(CQP3)` (`CSDR.tex:192-200`),
   $R_{ij} = r_i r_j = |X_{ij}| \ge 0$ (matching Corollary 5 of Chen, Atamtürk, and Oren 2017,
   which defines $R_{ij} = \sqrt{R_{ii} R_{jj}}$). When isolating $\mathcal{H}_{ij}$ on line 204,
   the equality $|X_{ij}| = R_{ij}$ is omitted without retaining $0 \le R_{ij}$. Under positive
   bounds $l_i = l_j = 1$ and $u_i = u_j = 2$, the negative-branch point
   $(R_{ii}, R_{jj}, R_{ij}) = (1, 1, -1)$ satisfies $1^2 \le 1 \le 2^2$ and $(-1)^2 = 1 \cdot 1$,
   yet $(1 + 2)(1 + 2)(-1) = -9 < 9$, violating Eqs. `(4)` and `(5)` and the
   convex-hull equality in Theorem 2.1. Witnessed by
   `Papers.arxiv_2305_09934.hSetLiteral_counterexample` on
   `Papers.arxiv_2305_09934.hSetLiteral 1 2 1 2` in `Papers/arxiv_2305_09934/BilinearHull.lean`;
   restoring $0 \le R_{ij}$ in `Papers.arxiv_2305_09934.hSet`,
   `Papers.arxiv_2305_09934.mccormickLowerIneq_of_mem_hSet`,
   `Papers.arxiv_2305_09934.mccormickUpperIneq_of_mem_hSet`, and
   `Papers.arxiv_2305_09934.convexHull_hSet_eq` yields Theorem 2.1 for all $0 \le l_i \le u_i$ and
   $0 \le l_j \le u_j$.

2. **Threshold $M \ge 3$ in Proposition 2 for discrete phase sets (Section 1 `CSDR.tex:151-152`
   and Section 2 Proposition 2, Eqs. `(9)`–`(10)` at `CSDR.tex:240-254`)**:
   Section 1 introduces $\mathcal{A}^M = \{0, \frac{1}{M} 2\pi, \dots, \frac{M-1}{M} 2\pi\}$ for
   $M \ge 2$, and Proposition 2 states the $M$-half-plane representation of
   $\mathrm{Conv}(\mathcal{G}_{ij}(R_{ij}))$ for $\mathcal{A}_{ij} = \{\theta_{ij}^1, \dots,
   \theta_{ij}^M\}$ with $0 \le \theta_{ij}^1 < \cdots < \theta_{ij}^M < 2\pi$ and $R_{ij} > 0$.
   At $M = 2$ (for example $\mathcal{A}_{ij} = \mathcal{A}^2 = \{0, \pi\}$ and $R_{ij} = 1$), the
   two inequalities reduce to $\mathrm{Im}(X_{ij}) \le 0$ and $-\mathrm{Im}(X_{ij}) \le 0$,
   defining the entire real line $\mathbb{R} \subseteq \mathbb{C}$ (e.g. $X_{ij} = 2$) rather than
   $[-1, 1]$ (note that later uses in Section 3.2 `CSDR.tex:603` and Section 4 Case 1
   `CSDR.tex:691` explicitly restrict to $M \ge 3$). Witnessed by
   `Papers.arxiv_2305_09934.gHullDiscreteDesc_two_counterexample` in
   `Papers/arxiv_2305_09934/DiscretePhaseHull.lean`; proved for all $M \ge 3$ in
   `Papers.arxiv_2305_09934.convexHull_gSet_discrete`, and proved for all $M \ge 2$ upon
   adjoining $\|X_{ij}\| \le R_{ij}$ in
   `Papers.arxiv_2305_09934.convexHull_gSet_discrete_inter_ball`.

## Section-to-Module Mapping

| Paper Section | Lean Module | Contents |
| :--- | :--- | :--- |
| Sections 1–2, 4–5 (Hermitian & PSD helpers) | `Papers/arxiv_2305_09934/MatrixHelpers.lean` | Frobenius trace inner product, Hermitian quadratic forms, PSD trace nonnegativity, $2 \times 2$ principal minor bounds, and rank-one outer products |
| Section 2 (Theorem 2.1, Eqs. `(4)`–`(6)`, SOCP form) | `Papers/arxiv_2305_09934/BilinearHull.lean` | McCormick linear inequalities, convex hull of $\mathcal{H}_{ij}$, second-order cone reformulation, unit-modulus specialization $l_{n+1} = u_{n+1} = 1$, and polar-sign counterexample |
| Sections 1–2, 4 (Proposition 1, Theorem 4.1, Remark 1) | `Papers/arxiv_2305_09934/PhaseHull.lean` | Periodic/zero-guarded phase membership, uniform constellation $\mathcal{A}^M$ closure, continuous-interval convex hull of $\mathcal{G}_{ij}(R_{ij})$, radial monotonicity, and wide-interval zero-in-hull criteria |
| Sections 2, 4 (Proposition 2, Case 1) | `Papers/arxiv_2305_09934/DiscretePhaseHull.lean` | Discrete phase convex hull for $M \ge 3$ and uniform constellations $\mathcal{A}^M$, ball-intersected hull for $M \ge 2$, $M = 2$ counterexample, and zero-in-hull criterion for $\mathcal{A}^M$ ($M \ge 3$) |
| Sections 1–2 (`(CQP)`, `(CQP2)`, `(CSDP)`, `(CQP3)`, `(ECSDP1)`) | `Papers/arxiv_2305_09934/LiftedRelaxation.lean` | Rank-one factorization equivalence between `(CQP)` and `(CQP2)`, lifted relaxations `(CSDP)`, `(CQP3)`, and `(ECSDP1)`, and relaxation hierarchy |
| Sections 1–2 (Theorems 2.2–2.3) | `Papers/arxiv_2305_09934/PairwiseConvexHulls.lean` | Pairwise lifted sets $\mathcal{F}_{ij}$, $\mathcal{J}_{ij}$, $\mathcal{J}_{ij}^x$, convex-hull inclusion for `(ECSDP1)`, and exact projection characterization of $\mathrm{Conv}(\mathcal{J}_{ij})$ |
| Section 3.1 (Theorem 3.1, `(ECSDP2)`, Theorem 3.2) | `Papers/arxiv_2305_09934/ChenComparison.lean` | Chen–Atamtürk–Oren half-angle cuts, convex hull of $\mathcal{J}_C$, and equivalence between `(ECSDP1)` and `(ECSDP2)` on subintervals of $(-\pi/2, \pi/2)$ |
| Section 3.2 (`(ECSDP3)`, `(ECSDP4)`, Theorems 3.3–3.4) | `Papers/arxiv_2305_09934/LuComparison.lean` | Lu–Liu–Zhou Schur-complement homogenization equivalence between `(ECSDP3)` and `(ECSDP4)`, reduction to `(CSDP)` when $c = 0$ and $0 \in \mathrm{Conv}(\mathcal{G}_i(r_i))$, and uniform-phase pair closure |
| Section 4 (`(ECSDP)`, generic McCormick dropping) | `Papers/arxiv_2305_09934/EnhancedRelaxation.lean` | Enhanced relaxation `(ECSDP)` with $R \succeq 0$, dominance chain `(CSDP) ≤ (ECSDP1) ≤ (ECSDP) ≤ (CQP)`, and generic McCormick-dropping theorem |
| Section 4 (Case 1, Case 2 simplifications) | `Papers/arxiv_2305_09934/Section4Simplification.lean` | Polyhedral Case 1 simplification for $\mathcal{A}^M$ ($M \ge 3$) and linear Case 2 simplification dropping McCormick and modulus-disk constraints on wide intervals |
| Section 4 (3-dimensional strict-separation example) | `Papers/arxiv_2305_09934/Section4Example.lean` | Exact rational primal-dual proof of $\inf(\text{ECSDP2}) = \inf(\text{ECSDP1}) < \inf(\text{ECSDP})$ on the $3 \times 3$ benchmark instance |
| Section 5.1 (Phase-quantized radar waveform design) | `Papers/arxiv_2305_09934/RadarWaveform.lean` | Phase-quantized radar waveform design problem, `(ECSDP)` and `(CSDP)` upper-bound chain, McCormick redundancy, `(ECSDP)` bridge, and 3-element witness |
| Section 5.2 (Discrete transmit beamforming) | `Papers/arxiv_2305_09934/TransmitBeamforming.lean` | Discrete transmit beamforming problem and relaxations, `(ECSDP)` and `(CSDP)` upper-bound chains, McCormick redundancy on $[\Delta, \sqrt{P_{\mathrm{max}}}]$, and 4-antenna rank-one channel benchmark witness |
