# Rational approximations, multidimensional continued fractions and lattice reduction (`arXiv:2303.07777v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, expository theorems, and main original
Markov-partition theorem for the 2-dimensional nearest integer Jacobi–Perron (NIJP) algorithm from
Valérie Berthé, Karma Dajani, Charlene Kalle, Ela Krawczyk, Hamide Suluyer (H. Kuru), and
Andrea Thevis, *Rational approximations, multidimensional continued fractions and lattice reduction*
(`arXiv:2303.07777v1`).

## Scope

- Every compiled definition, theorem, proposition, table entry (Table 1, all 15 image types across
  all four quadrants), and digit-restriction corollary in `Wine.tex`
  is formalized under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).
- All declarations live inside `namespace Papers.arxiv_2303_07777` and are built on canonical
  carriers from `Mathlib`, `TauCeti`, and `PaperLib` (including
  `TauCeti.NumberTheory.DiophantineApproximation.Dirichlet`,
  `PaperLib.Probability.Ergodic.KingmanSubadditive`,
  `PaperLib.Dynamics.Birkhoff.BochnerErgodic`, and
  `PaperLib.Algebra.GeneralisedGaussKuzmin.*`).
- Section 7.2 (`subsec:expnijpa`, `Wine.tex:2499-2548`) consists of numerical Lyapunov-exponent
  tables provided by Wolfgang Steiner and contains no formal theorem statements.
- Three minor sign discrepancies in Section 7.1 prose remarks (`Wine.tex:2053, 2064` and
  `Wine.tex:2487`) are formally disproved and amended; see
  `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2303_07777/` — Umbrella re-export module.
- `Papers/arxiv_2303_07777/Defs.lean` — Shared definitions for Sections 2–7: Gauss matrix cocycle
  `gaussCocycle`, lattice generator matrix `approxLatticeMatrix`, matrix convergence predicates,
  exterior-power compound operators `exteriorPowerMatrix` / `exteriorPowerCLM`, best approximation
  definitions (`IsBestApproximation`, `IsBestApproximationSeq`), `UnimodularCFMap`, Lochs's
  function `lochsCount`, `sl3UndecompMatrix`, `diagonalFlow`, and the `d`-dimensional and 2D NIJP
  maps, linear form, transition matrix `nijpMatrix`, cylinders, and 20-atom Markov partition
  `markovAtomSet`.
- `Papers/arxiv_2303_07777/SimultaneousApprox.lean` — Gauss cocycle unimodularity and step
  identity (Section 2), Dirichlet's simultaneous approximation theorem and infinite-solutions
  corollary (Theorem 3.1), LLL short-vector approximation bound and determinant identities
  (Sections 3.2 & 5), Furstenberg's nested positive-cone theorem (Theorem 3.2), `SL(3, ℕ)`
  undecomposable matrix family, unimodular continued fraction iteration, and the 1D Gauss-map
  instantiation `gaussUnimodularCFMap` (Section 4.1).
- `Papers/arxiv_2303_07777/ErgodicLyapunov.lean` — Existence and a.e. constancy of exterior-power
  Lyapunov exponents via Kingman's subadditive ergodic theorem (Theorem 3.3 / Arnold 1998
  Theorem 3.4.11) plus a non-identity `GL(2, ℤ)` witness, Birkhoff's ergodic theorem
  (Theorem 4.3), continued fraction digit densities (Theorem 4.4), Lévy's theorem (eq. (4.3)),
  and Lochs's theorem (Theorem 4.5).
- `Papers/arxiv_2303_07777/NIJPBasic.lean` — Nearest-integer arithmetic API, `d`-dimensional and 2D
  NIJP map properties, linear-form transition identity and unimodularity of `nijpMatrix`, exact
  cylinder inequalities and repaired non-emptiness characterization (plus the `Wine.tex:2053`
  counterexample), 20-atom partition geometry, 2D Lebesgue measure-zero lemmas for the ten boundary
  lines, inverse-branch coordinates `nijpInv`, and four-quadrant symmetry reduction.
- `Papers/arxiv_2303_07777/NIJPMarkov.lean` — Explicit boundary-image computation for
  $C_{2, 0, H_1}$, complete verification of all 15 image types in Table 1 (`table1ImageSet`),
  Theorem 7.1 (`nijp_markov_partition`), full-cylinder characterization for Type 15, and the
  Section 7.1 digit-restriction corollaries and counterexamples for $(2, 0)$, $(3, 2)$, and
  $(3, 2) \to (-2, 0)$.

## Source-to-Lean Correspondence

| Paper Item (`Wine.tex`) | Lean Declaration (`Papers.arxiv_2303_07777`) | Module |
| --- | --- | --- |
| Eq. (2.1) Gauss cocycle (`L447-453`) | `gaussCocycle`, `det_gaussCocycle`, `gaussCocycle_step` | `Defs`, `SimultaneousApprox` |
| Theorem 3.1 (`thm:Dirichlet`, `L498-502`) | `dirichlet_simultaneous` | `SimultaneousApprox` |
| Dirichlet infinite-solutions corollary (`L503-506`) | `dirichlet_infinitely_many` | `SimultaneousApprox` |
| LLL lattice `M_t` & bound (`L624-671`) | `det_approxLatticeMatrix`, `lll_short_vector_approx` | `SimultaneousApprox` |
| Theorem 3.2 (`thm:furs`, `L724-729`) | `furstenberg_nested_cones`, `furstenberg_nested_cones_witness` | `SimultaneousApprox` |
| Theorem 3.3 (`theo:genly`, `L781-792`) | `lyapunov_exponents_exist_ae`, `lyapunov_exponents_exist_ae_witness` | `ErgodicLyapunov` |
| `SL(3, ℕ)` undecomposable family (`L871-881`) | `det_sl3UndecompMatrix`, `sl3UndecompMatrix_ne_permMatrix`, `sl3UndecompMatrix_undecomposable` | `SimultaneousApprox` |
| Definition 4.1 (`def:ba`, `L892-897`) | `IsBestApproximation` | `Defs` |
| Definition 4.2 (`def:BAd`, `L903-910`) | `IsBestApproximationSeq` | `Defs` |
| Unimodular CF map & Gauss instantiation (`L1004-1073`) | `UnimodularCFMap`, `UnimodularCFMap.iterate_eq_mul_liftOne`, `gaussUnimodularCFMap` | `Defs`, `SimultaneousApprox` |
| Theorem 4.3 (`ch0:the:Birkhoff`, `L1229-1239`) | `birkhoff_ergodic_theorem` | `ErgodicLyapunov` |
| Theorem 4.4 Digit density (`L1249-1251`) | `cf_digit_density_ae` | `ErgodicLyapunov` |
| Eq. (4.3) Lévy's theorem (`L1253`) | `levy_theorem_ae` | `ErgodicLyapunov` |
| Theorem 4.5 Lochs's theorem (`L1297-1299`) | `lochs_theorem_ae` | `ErgodicLyapunov` |
| Diagonal flow `g_t` (`L1538-1543`) | `diagonalFlow`, `det_diagonalFlow` | `Defs`, `SimultaneousApprox` |
| NIJP map `T_0`, linear form, matrix `A_0` (`L1665-1695`, `L2054-2063`) | `nijpMap`, `nijpMap2`, `nijpMatrix_mul_linearMap`, `det_nijpMatrix` | `Defs`, `NIJPBasic` |
| Cylinder inequalities & non-emptiness (`L1688-1695`, `L2053`) | `nijpDigitA_eq_iff`, `nijpDigitB_eq_iff_pos`, `nijpDigitB_eq_iff_neg`, `nijpCylinder_nonempty_iff`, `nijpCylinder2_nonempty_iff`, `nijpCylinder2_literal_ceil_false` | `NIJPBasic` |
| Proof of Thm 7.1 boundary of `C_{2,0,H_1}` (`L2117-2129`) | `nijpMap2_C20H1_bdry1`, `nijpMap2_C20H1_bdry2`, `nijpMap2_C20H1_bdry3` | `NIJPMarkov` |
| Table 1 (`t:images`, `L2133-2174`) | `table1ImageSet`, `volume_symmDiff_nijpMap2_Q1_eq_zero`, `nijpMap2_type1_C20H1`, `nijpMap2_type9_C32G1`, `nijpMap2_type15_full` | `NIJPMarkov` |
| Theorem 7.1 NIJP Markov partition (`L2109-2111`) | `nijp_markov_partition` | `NIJPMarkov` |
| Digit-transition restrictions (`L2487`) | `nijp_digit_20_followed_by_nonneg`, `nijp_digit_20_followed_by`, `nijp_digit_20_literal_nonneg_false`, `nijp_digit_32_followed_by`, `nijp_digit_32_neg20_followed_by`, `nijp_digit_32_neg20_literal_nonpos_false` | `NIJPMarkov` |

## Formalization Notes

1. **Missing absolute value in non-empty NIJP cylinder bound (`Wine.tex:2053, 2064`, `arXiv:2303.07777v1`)**:
   - **Compiled statement**: Section 7.1 states that a cylinder set satisfies
     $C_{a, b_2, \dots, b_d} \neq \emptyset$ if and only if $|a| \ge 2$ and
     $0 \le |b_i| \le \lceil a / 2 \rceil$ for each $2 \le i \le d$.
   - **Note**: For negative $a$ (allowed by $|a| \ge 2$), $\lceil a / 2 \rceil \le -1 < 0$,
     which contradicts $0 \le |b_i|$ even though cylinders with negative $a$ are non-empty.
     For instance, at $d = 2$, $a = -2$, $b = 0$, the point $(-1/2, 0) \in [-1/2, 1/2]^2$
     satisfies $\lfloor 1/(-1/2) + 1/2 \rfloor = -2$ and $\lfloor 0 + 1/2 \rfloor = 0$, so
     $(-1/2, 0) \in C_{-2, 0} \neq \emptyset$, while $\lceil -2/2 \rceil = -1 < 0 = |0|$.
   - **Formal disproof (standard Lean axioms)**:
     `Papers.arxiv_2303_07777.nijpCylinder2_literal_ceil_false` in
     `Papers/arxiv_2303_07777/NIJPBasic.lean`.
   - **Formalization**: Replacing $\lceil a / 2 \rceil$ by $\lceil |a| / 2 \rceil$ (equivalently
     `(|a| + 1) / 2` in integer division) gives the exact characterization for all $d \ge 2$
     and all $a \in \mathbb{Z}$, proved in
     `Papers.arxiv_2303_07777.nijpCylinder_nonempty_iff` and
     `Papers.arxiv_2303_07777.nijpCylinder2_nonempty_iff`.

2. **Fourth-quadrant branch of the `(2, 0)` digit transition (`Wine.tex:2487`, `arXiv:2303.07777v1`)**:
   - **Compiled statement**: Section 7.1 remarks from the first two rows of Table 1 that the
     digit $(2, 0)$ can only be followed by a digit $(a', b')$ with $a', b' \ge 0$.
   - **Note**: Table 1 covers the first-quadrant portion $(H_1 \cup J_1) \cap C_{2, 0}$,
     which indeed maps into $Q_1$ ($a' \ge 2, b' \ge 0$). However, the full cylinder $C_{2, 0}$
     also meets the fourth quadrant in $(H_4 \cup J_4) \cap C_{2, 0}$, which maps into $Q_2$,
     yielding negative digits. For example, $p = (9/20, -1/10) \in C_{2, 0}$ has
     $T_0(p) = (-2/9, 2/9)$, whose next digit pair is $(-4, -1)$.
   - **Formal disproof (standard Lean axioms)**:
     `Papers.arxiv_2303_07777.nijp_digit_20_literal_nonneg_false` in
     `Papers/arxiv_2303_07777/NIJPMarkov.lean`.
   - **Formalization**: On $(H_1 \cup J_1) \cap C_{2, 0}$, one has $a' \ge 2$ and $b' \ge 0$
     (`Papers.arxiv_2303_07777.nijp_digit_20_followed_by_nonneg`); on the full cylinder
     $C_{2, 0}$ (off the boundary $x_1 = 1/2$ and $x_2 = 0$), either $a' \ge 2, b' \ge 0$ or
     $a' \le -2, b' \le 0$ (`Papers.arxiv_2303_07777.nijp_digit_20_followed_by`).

3. **Sign of the second digit after `(3, 2) → (-2, 0)` (`Wine.tex:2487`, `arXiv:2303.07777v1`)**:
   - **Compiled statement**: Section 7.1 remarks that if $(3, 2)$ is followed by $(-2, 0)$, then
     this can only be followed by digits $(a'', b'')$ with $a'', b'' \le 0$ such that
     $C_{a'', b''}$ meets $H_3 \cup J_3$.
   - **Note**: On the third-quadrant region $H_3 \cup J_3$ ($-1/2 < x_1 < x_2 < 0$), both
     coordinates are negative, so the ratio $x_2 / x_1 \in (0, 1)$ is positive and
     $b'' = \lfloor x_2 / x_1 + 1/2 \rfloor \in \{0, 1\}$ rather than $b'' \le 0$. For example,
     $p = (46/147, 24/49) \in C_{3, 2}$ satisfies $T_0(p) = (-10/23, 9/46) \in C_{-2, 0}$ and
     $T_0^2(p) = (-9/20, -3/10) \in J_3$, whose next digit pair is $(-2, 1)$ with $b'' = 1 > 0$.
   - **Formal disproof (standard Lean axioms)**:
     `Papers.arxiv_2303_07777.nijp_digit_32_neg20_literal_nonpos_false` in
     `Papers/arxiv_2303_07777/NIJPMarkov.lean`.
   - **Formalization**: If $p \in C_{3, 2}$ and $T_0(p) \in C_{-2, 0}$ with $(T_0^2(p))_1 \neq 0$,
     then $r = T_0^2(p)$ satisfies $-1/2 \le r_1 \le r_2 \le 0$ (lying in $H_3 \cup J_3$ off the
     boundary lines) and its next digit pair satisfies $a'' \le -2$ and $b'' \in \{0, 1\}$, proved
     in `Papers.arxiv_2303_07777.nijp_digit_32_neg20_followed_by`.

All main theorems of the paper—including Theorem 7.1 (`nijp_markov_partition`) and all 15 image
types of Table 1 (`table1ImageSet`)—are unaffected and hold unconditionally.

## Source & Attribution

- **Title**: *Rational approximations, multidimensional continued fractions and lattice reduction*
- **Author(s)**: Valérie Berthé, Karma Dajani, Charlene Kalle, Ela Krawczyk, Hamide Suluyer (H. Kuru), Andrea Thevis
- **Copyright**: Copyright © 2023 Valérie Berthé, Karma Dajani, Charlene Kalle, Ela Krawczyk, Hamide Suluyer (H. Kuru), Andrea Thevis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.07777 (`arXiv:2303.07777v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
