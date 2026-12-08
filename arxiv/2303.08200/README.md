# Small Time Delay Approximation in Replicator Dynamics (`arXiv:2303.08200v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) of the analytical results in Jacek Miękisz, Javad
Mohamadichamgavi, and Raffi Vardanyan, *"Small time delay approximation in replicator dynamics"*
(`arXiv:2303.08200v1`).

## Formalization Notes

1. **Stag-hunt monotonicity and stability wording (`smalldelaysBioPhysMath.tex:311`)**:
   In Subsection 4.2 (Stag-hunt game, $s = 5, h = 3$), line 311 reads:
   *"We see that for $\tau_C = 0$, the stable interior stationary state increases as $\tau_D$
   increases and it disappears as $\tau_C > \tau_C^* = 0.2$."*
   Two points in this sentence appear to be carried over from the Snowdrift subsection (line 273)
   and differ from the rest of Subsection 4.2 and Figure 2 (`sh.PDF`):
   - **Stability**: As stated in line 280 (*"an unstable interior point"*) and the caption of
     Figure 2 (*"unstable interior stationary state"*), the interior equilibrium $\bar{x} = 3/5$ is
     **unstable** (not stable), since payoffs satisfy $c = 3 < 5 = s$ and $b = 0 < 3 = h$.
     Formalized disproof: `Papers.arxiv_2303_08200.erratum_stagHunt_interior_unstable` in
     `Papers/arxiv_2303_08200/StagHuntGame.lean`.
   - **Monotonicity in $\tau_D$ at $\tau_C = 0$**: Evaluating Equation (16) at $\tau_C = 0$, $s = 5$,
     $h = 3$ gives $\bar{x}(0, \tau_D) = \frac{3(\tau_D + 1)}{5 + 15\tau_D}$, which is strictly
     **decreasing** in $\tau_D \ge 0$ (as shown in Figure 2(b), where it decreases from $0.6$ at
     $\tau_D = 0$ toward $0.2$), while increasing $\tau_C$ at $\tau_D = 0$ gives
     $\bar{x}(\tau_C, 0) = \frac{3}{5 - 10\tau_C}$, which increases and reaches $1$ at
     $\tau_C^* = 0.2$ (Figure 2(a)).
     Formalized disproof: `Papers.arxiv_2303_08200.erratum_stagHunt_tauC_zero_anti` in
     `Papers/arxiv_2303_08200/StagHuntGame.lean`.

## Source & Attribution

- **Title**: *Small time delay approximation in replicator dynamics*
- **Author(s)**: Jacek Miękisz, Javad Mohamadichamgavi, Raffi Vardanyan
- **Copyright**: Copyright © 2023 Jacek Miękisz, Javad Mohamadichamgavi, Raffi Vardanyan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.08200 (`arXiv:2303.08200v1`); arXiv q-bio.PE (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized mathematical scope**:
  - **Section 2 (`DelayReplicator.lean`)**: Two-strategy symmetric payoff matrix on
    `Matrix (Fin 2) (Fin 2) ℝ` integrated with `GameTheory.replicatorVecField`,
    `GameTheory.IsReplicatorEquilibrium`, `GameTheory.IsNashEquilibriumOn`,
    `GameTheory.simplexSet`, and `GameTheory.IsEvolutionarilyStableOn` (both
    anti-coordination stability and coordination instability, with phase-line sign trichotomy);
    discrete-time delayed updates (Equations 1–2); and the rigorous $\varepsilon \to 0$ limit
    yielding the coupled DDEs (Equations 3–5).
  - **Section 3 (`SmallDelayApprox.lean`)**: Elimination of delayed terms into population
    derivatives (Equation 6), quantitative first-order Taylor expansion with $O(\tau^2)$ remainder
    bounds, linear population-derivative solutions (Equations 7–11), reduced ordinary
    differential equation (Equation 12), stationary-state quadratic equation and quadratic root
    formula (Equations 13–14), equal-delay collapse to $\bar{x} = (b - d)/(b - d + c - a)$, and
    continuous dependence on $(\tau_C, \tau_D)$ across the equal-delay diagonal including
    $(0, 0)$ via `rationalizedStationaryRoot`.
  - **Subsection 4.1 (`SnowdriftGame.lean`)**: General Snowdrift payoff matrix $U_1$ and
    coefficients, benchmark case $b = 6, c = 4$ (Equation 15) with a rationalized expression
    extending smoothly across $\tau_C = \tau_D$, critical threshold $\tau_D^* = (10\tau_C + 1)/9$
    ($1/9$ at $\tau_C = 0$), uniqueness in $[0, 1]$, strict anti-monotonicity in $\tau_C$ and
    strict monotonicity in $\tau_D$, diagonal parameterizations of Figure 1 (note: Figure 1(c)
    annotates $\tau^* = 1/8 = 0.125$ rounded to two decimals as $0.12$), unconditional
    positivity of `smallDelayK`, and unconditional phase-line vector-field signs on $(0, 1)$
    below threshold and for $\tau_D \ge \tau_D^*$.
  - **Subsection 4.2 (`StagHuntGame.lean`)**: General Stag-hunt payoff matrix $U_2$ and
    Equation (16), benchmark case $s = 5, h = 3$, critical threshold $\tau_C^* = (12\tau_D + 2)/10$
    ($0.2$ at $\tau_D = 0$), continuity, strict monotonicity in $\tau_C$ and strict
    anti-monotonicity in $\tau_D$, diagonal parameterizations of Figure 2, unconditional bound
    `1 ≤ smallDelayK`, unconditional phase-line instability signs on $(0, 1)$ below threshold
    and strict negativity for $\tau_C \ge \tau_C^*$, and formal disproofs of a wording slip in
    line 311 (see `## Formalization Notes`).
- **Scope boundary**: The external numerical DDE simulations cited from reference `[13]`
  (Miękisz–Bodnar 2021) and plotted as comparison curves in Figures 1 and 2 are empirical
  numerical curves rather than mathematical theorems proved in the preprint. The reduced ODE
  stability statements are formalized via exact phase-line vector-field sign theorems on
  $(0, 1)$ (`smallDelayRHS`), rather than global trajectory ODE integration over $t \to \infty$.

## Module Inventory

- `Papers/arxiv_2303_08200/`: top-level umbrella export.
- `Papers/arxiv_2303_08200/DelayReplicator.lean`: Section 2 discrete and continuous DDE setup.
- `Papers/arxiv_2303_08200/SmallDelayApprox.lean`: Section 3 Taylor approximation and stationary
  quadratic.
- `Papers/arxiv_2303_08200/SnowdriftGame.lean`: Subsection 4.1 Snowdrift game analysis.
- `Papers/arxiv_2303_08200/StagHuntGame.lean`: Subsection 4.2 Stag-hunt game analysis and formalization notes
  witnesses.
