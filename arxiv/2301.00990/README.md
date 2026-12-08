# The Energy Method for High-Order Invariants in Shallow Water Wave Equations (`arXiv:2301.00990v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the periodic conservation-law derivations and nonlocal energy-method
identities in `arXiv:2301.00990v1`.

## Formalization Notes

The notes below record statement discrepancies encountered while formalizing `arXiv:2301.00990v1`
(*The energy method for high-order invariants in shallow water wave equations*, Qifeng Zhang,
Tong Yan, and Guang-hua Gao; latest and only arXiv version `v1`).

### 1. Section 3.1 (`main.tex`, lines 444–450, `arXiv:2301.00990v1`) — Factor of `1 / 3` in the Displayed BBM Invariant

- **Source location**: `main.tex`, Section 3.1
  ("Benjamin-Bona-Mahony equation"), lines 439–450 (`arXiv:2301.00990v1`).
- **Source calculation vs. displayed conclusion**:
  For periodic solutions of the Benjamin--Bona--Mahony equation
  `u_t - u_{xxt} + u_x + ε u u_x = 0` (Eq. (3.1), `main.tex:427`), the energy derivation on
  lines 440–444 divides by `ε` (implicitly requiring `ε ≠ 0`) and correctly establishes
  `0 = (d / dt) ∫ ((1 / 3) u^3 + (1 / ε) u^2) dx` (`main.tex:444`). However, the concluding display
  on line 448 writes
  `∫ (1 / 3) (u^3 + (1 / ε) u^2) dx`,
  factoring `1 / 3` outside the parentheses so that the quadratic term carries coefficient
  `1 / (3 ε)` instead of `1 / ε`.
- **Mathematical analysis**:
  Along smooth periodic solutions of Eq. (3.1), the `H^1` energy `∫ (u^2 + u_x^2) dx` and the
  cubic-quadratic functional `∫ ((1 / 3) u^3 + (1 / ε) u^2) dx` are conserved, whereas `∫ u^2 dx`
  itself is not conserved when harmonic modes interact nonlinearly (its time derivative equals
  `2 ∫ u_{xt} u_x dx = -ε ∫ u u_x u_{xx} dx` modulo lower terms). Because
  `∫ (1 / 3) (u^3 + (1 / ε) u^2) dx = ∫ ((1 / 3) u^3 + (1 / ε) u^2) dx - (2 / (3 ε)) ∫ u^2 dx`
  (`Papers.arxiv_2301_00990.bbmDisplayedFunctional_eq_bbmInvariant_sub`), the displayed expression
  on line 448 is not an invariant of Eq. (3.1).
- **Counterexample in Lean**:
  `Papers.arxiv_2301_00990.bbmDisplayedFunctional_not_conserved` in
  `Papers/arxiv_2301_00990/DispersiveApplications.lean` constructs a global `C^∞` `2π`-periodic
  classical solution `u : ℝ → ℝ → ℝ` of Eq. (3.1) on `Set.univ` with `ε = 1` and initial
  profile `u(0, x) = cos x + sin(2 x)` for which `bbmDisplayedFunctional 1 (2 * Real.pi) (u t)` has
  time derivative `(1 / 5) * Real.pi ≠ 0` at `t = 0` and therefore takes a value strictly different
  from `bbmDisplayedFunctional 1 (2 * Real.pi) (u 0)` at some `t > 0`.
- **Amended statement in Lean**:
  `Papers.arxiv_2301_00990.hasDerivAt_bbmInvariant_zero` and
  `Papers.arxiv_2301_00990.bbmInvariant_conserved` in
  `Papers/arxiv_2301_00990/DispersiveApplications.lean` prove conservation of the line 444
  functional `bbmInvariant ε T v = ∫ x in (0 : ℝ)..T, ((1 / 3) * v x ^ 3 + (1 / ε) * v x ^ 2)` for
  all `ε ≠ 0` and `T ≠ 0`.

## Source & Attribution

- **Title**: *The energy method for high-order invariants in shallow water wave equations*
- **Author(s)**: Qifeng Zhang, Tong Yan (`SOURCE_LICENSE.txt`: Tongyan), Guang-hua Gao
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2301.00990 (`arXiv:2301.00990v1`, submitted 2023-01-03); arXiv math.NA (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every section and subsection of `arXiv:2301.00990v1` (Sections 1, 2.1, Remark 1, 2.2, 2.3, 3.1,
3.2, and 3.3) is formalized under **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`), with no imported megatheorems and no conditional or open-conjecture hypotheses.

Following Section 2 (`main.tex:244`) and Section 3 (`main.tex:423`), spatial profiles `u(t, ·)` are
smooth `T`-periodic functions on `ℝ` (`T > 0`) on open preconnected time intervals `I ⊆ ℝ`, and
spatial integrals are interval integrals `∫ x in (0 : ℝ)..T, ...` over one period `[0, T]`. All six
PDE families (KdV, general KdV, Camassa--Holm, Degasperis--Procesi, Benjamin--Bona--Mahony,
regularized long wave, and Rosenau) are accompanied by constructive existence theorems producing
global smooth non-constant `T`-periodic classical solutions on `ℝ`.

## Module Structure & Section Mapping

### Paper Modules (`Papers/arxiv_2301_00990/`)

| Source section (`main.tex`) | Module | Main formalized content |
|:--- |:--- |:--- |
| Umbrella export | `Papers/arxiv_2301_00990/` | Public re-export of all paper modules |
| Section 1 (`lines 187–241`), nonlocal systems (`lines 318–325, 365–369, 425–487`) | `Papers/arxiv_2301_00990/Equations.lean` | Master family Eq. (1.1) (`IsThirdOrderDispersiveSol`); specializations to KdV Eq. (1.2), Camassa--Holm Eq. (1.3), Degasperis--Procesi Eq. (1.4), and Remark 1 general KdV; BBM Eq. (3.1), RLW Eq. (3.4), and Rosenau Eq. (3.7) predicates; equivalences with nonlocal resolvent systems Eqs. (2.9)–(2.10), (2.14)–(2.15), (3.2)–(3.3), (3.5)–(3.6), and (3.8)–(3.9) |
| Section 2.1 (`lines 245–276`) & Remark 1 (`lines 277–313`) | `Papers/arxiv_2301_00990/KdVInvariants.lean` | Periodic KdV invariants `kdvM1`–`kdvM4`; integration-by-parts identities Eqs. (2.2)–(2.8) and energy identity Eq. (2.1); conservation theorems `kdvM1_conserved`–`kdvM4_conserved`; Remark 1 invariant `generalKdVM`, compatibility conditions `5a = 3Ab`, `12Bb = Aa`, `A² = 20B`, specialization `(a, b) = (-6, -1)`, and non-constant periodic KdV witnesses |
| Section 2.2 (`lines 315–360`) | `Papers/arxiv_2301_00990/CamassaHolm.lean` | Periodic Camassa--Holm invariants `camassaHolmE1`–`camassaHolmE3`; energy split Eq. (2.11) and term identities Eqs. (2.12) and (2.13); conservation theorems `camassaHolmE1_conserved`–`camassaHolmE3_conserved` and non-constant periodic Camassa--Holm witness |
| Section 2.3 (`lines 362–422`) | `Papers/arxiv_2301_00990/DegasperisProcesi.lean` | Periodic potential `dpPotential` solving `4v - v_{xx} = u`; periodic Degasperis--Procesi invariants `degasperisProcesiH1`, `degasperisProcesiH2Aux`, `degasperisProcesiH2`, `degasperisProcesiH3`; energy split Eq. (2.16) and term identities Eqs. (2.17) and (2.18); conservation theorems and non-constant periodic Degasperis--Procesi witness |
| Sections 3.1–3.3 (`lines 423–502`) | `Papers/arxiv_2301_00990/DispersiveApplications.lean` | BBM invariant `bbmInvariant` (`main.tex:444`), conservation theorem `bbmInvariant_conserved`, and counterexample `bbmDisplayedFunctional_not_conserved` for `main.tex:448`; RLW invariant `rlwInvariant` and conservation theorem `rlwInvariant_conserved` for general `p ≥ 1`; Rosenau invariant `rosenauInvariant` and conservation theorem `rosenauInvariant_conserved`; non-constant global periodic solution witnesses |

### Reusable Library Prerequisites (`PaperLib/Analysis/PDE/PeriodicDispersive/`)

- `PaperLib/Analysis/PDE/PeriodicDispersive/PeriodicSobolev.lean` — Periodic energy and
  pointwise `L^∞` bounds for one-dimensional Helmholtz and fourth-order operators.
- `PaperLib/Analysis/PDE/PeriodicDispersive/PeriodicCalculus.lean` — Periodic interval
  integration-by-parts identities, skew-adjointness of `∂ₓ(1 - μ ∂ₓ²)` and `∂ₓ(1 + ∂ₓ⁴)`, and
  differentiation under periodic interval integrals.
- `PaperLib/Analysis/PDE/PeriodicDispersive/Resolvent.lean` — Periodic Green's operators
  `(1 - μ ∂ₓ²)⁻¹` (`periodicHelmholtzInv`) and `(1 + ∂ₓ⁴)⁻¹` (`periodicBiharmonicInv`), uniqueness,
  `C^k → C^{k+2}` / `C^{k+4}` regularity, and nonlocal evolution equivalences.
- `PaperLib/Analysis/PDE/PeriodicDispersive/PeriodicFlow.lean` &
  `PaperLib/Analysis/PDE/PeriodicDispersive/CauchyFlow.lean` — Banach-space `C_per^0` continuous
  linear resolvent operators and global smooth periodic Cauchy flows for regularized dispersive
  evolutions.
- `PaperLib/Analysis/PDE/PeriodicDispersive/WaveExistence.lean` — Non-constant smooth periodic
  orbits for reversible second-order ODEs and global periodic traveling-wave existence.
