# Some attempts on $L^{2}$ boundedness for 1-D wave equations with time variable coefficients

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Title**: *Some attempts on $L^{2}$ boundedness for 1-D wave equations with time variable coefficients*
- **Author**: Ryo Ikehata (Hiroshima University)
- **Source Preprint**: `arXiv:2309.05986v1` (12 September 2023), <https://arxiv.org/abs/2309.05986>

## Scope & Summary

This formalization covers all compiled mathematical definitions, hypotheses, intermediate propositions, theorems, corollaries, examples, and remarks in `arXiv:2309.05986v1`, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Cauchy Problem & Antiderivative Method (`Problem.lean`)**: Formalizes the 1-D wave equation $u_{tt}(t, x) - a(t)^2 u_{xx}(t, x) = 0$ with compactly supported smooth initial data $u_0, u_1 \in C_0^\infty(\mathbb{R})$, wave-speed hypotheses **(A.1)**–**(A.4)**, the total energy $E_u(t) = \frac{1}{2}(\|u_t(t, \cdot)\|^2 + a(t)^2 \|u_x(t, \cdot)\|^2)$, classical $C^2$ and strong Sobolev $C([0, \infty); H^2(\mathbb{R})) \cap C^1([0, \infty); H^1(\mathbb{R})) \cap C^2([0, \infty); L^2(\mathbb{R}))$ solution predicates, the spatial antiderivative $v(t, x) := \int_{-\infty}^x u(t, y)\,dy$, and the initial constant $I_0 := (\|v_1\|^2 + a(0)^2 \|u_0\|^2)^{1/2}$.
2. **Well-Posedness, Finite Speed of Propagation & Zero-Moment Equivalence (`WellPosedness.lean`)**: Constructs the classical and strong Sobolev solution via Fourier-mode ODE synthesis (`PaperLib.Analysis.PDE.TimeVarWave.FourierODE`), establishes backward light-cone uniqueness and finite speed of propagation bounded by $a_m := \sup_{t \ge 0} a(t)$, proves $v_1 \in L^2(\mathbb{R}) \iff \int_{\mathbb{R}} u_1(x)\,dx = 0$ (and $v_1 \in C_0^\infty(\mathbb{R})$) for $u_1 \in C_0^\infty(\mathbb{R})$ (Section 1, lines 193–200), and proves $v_1 \in L^2(\mathbb{R})$ for odd test functions $u_1$ (Remark 1.1).
3. **Primitive Energy Identity & Global $L^2$ Boundedness (`MainResults.lean`)**: Proves the primitive wave equation $v_{tt} - a(t)^2 v_{xx} = 0$, the primitive energy identity $E_v(t) = E_v(0) + \int_0^t a(s)a'(s)\|v_x(s, \cdot)\|^2\,ds$ (2.3), the low-frequency limit $\lim_{x \to \infty} v(t, x) = \hat{u}(t, 0)$ (Remark 2.1), **Theorem 1.1**, the sharp scale-consistent **Corollary 1.1**, **Corollary 1.2**, and the constant-speed d'Alembert $t^{1/2}$ lower-bound growth witness (1.4) when $\int_{\mathbb{R}} u_1(x)\,dx \neq 0$.
4. **Examples & Remark 1.1 Instantiations (`Examples.lean`)**: Verifies hypotheses **(A.1)**–**(A.4)** and derives the resulting $L^2$ bounds for Example 1 ($a(t) = 1 + e^{-1/t}$ for $t > 0$, $a(0) = 1$), Example 2 ($a(t) = 1 + e^{-t}$ and $a(t) = (2+t)/(1+t)$), Example 3 ($a(t) = 2 + \sin t / (1+t)^2$), and odd initial velocities (Remark 1.1).

**Disclosure on Corollary 1.1**: In `arXiv:2309.05986v1`, Corollary 1.1 states $\|u(t, \cdot)\|^2 \le I_0^2$ under **(A.1)** and **(A.3)** ($a'(t) \le 0$ and $A_0 := \inf_{t \ge 0} a(t) > 0$). When $0 < A_0 < 1$, the omitted $A_0^{-2}$ factor is required (for $a(t) \equiv 1/2$, $u_1 \equiv 0$, and $u_0 \neq 0$, $\|u(0, \cdot)\|^2 = \|u_0\|^2 > \frac{1}{4}\|u_0\|^2 = I_0^2$; see `corollary_1_1_unrepaired_false` and `## Formalization Notes`). Theorem `corollary_1_1_repaired` proves the sharp inequality $\|u(t, \cdot)\|^2 \le I_0^2 A_0^{-2}$, and `corollary_1_1_unit_inf` recovers $\|u(t, \cdot)\|^2 \le I_0^2$ whenever $A_0 = 1$ (covering both functions in Example 2).

## Module Map

| Module | Source Correspondence (`arXiv:2309.05986v1`) | Key Declarations |
| --- | --- | --- |
| `PaperLib.Analysis.PDE.TimeVarWave.FourierODE` | Section 1 strong solution class & Fourier ODE synthesis | `TimeVarWave.extendPosWaveSpeed`, `TimeVarWave.angularFourier`, `TimeVarWave.freqWaveMode`, `TimeVarWave.fourierWaveSynth`, `TimeVarWave.fourierWaveSynth_wave_pde` |
| `Papers.arxiv_2309_05986.Problem` | Section 1 ((1.1), (1.2), (1.3), **(A.1)**–**(A.4)**, $v_1$, $I_0$) & Section 2 ((2.6)) | `WaveSpeedA1`–`WaveSpeedA4`, `IsTestFunction`, `l2NormSq`, `totalEnergy`, `IsClassicalWaveSolution`, `IsStrongWaveSolution`, `spatialAntideriv`, `antiderivWave`, `initialEnergyConst` |
| `Papers.arxiv_2309_05986.WellPosedness` | Section 1 well-posedness, finite propagation speed $a_m$, zero-moment equivalence, Remark 1.1 | `waveSol`, `isClassicalWaveSolution_waveSol`, `isStrongWaveSolution_waveSol`, `eq_waveSol_of_isClassicalWaveSolution`, `waveSol_eq_zero_of_abs_gt`, `memLp_spatialAntideriv_iff_integral_eq_zero`, `memLp_spatialAntideriv_of_odd` |
| `Papers.arxiv_2309_05986.MainResults` | Section 2 ((2.1)–(2.2), (2.3), Remark 2.1), Theorem 1.1, Corollaries 1.1–1.2, (1.4) | `totalEnergy_antiderivWave_eq`, `tendsto_antiderivWave_atTop_eq_angularFourier_zero`, `theorem_1_1`, `corollary_1_1_repaired`, `corollary_1_1_unit_inf`, `corollary_1_1_unrepaired_false`, `corollary_1_2`, `dalembert_unit_speed_growth_of_nonzero_moment` |
| `Papers.arxiv_2309_05986.Examples` | Section 1 Remark 1.1 and Examples 1, 2, and 3 | `remark_1_1_odd_velocity_theorem_1_1`, `example1WaveSpeed`, `example1_l2_bound`, `example2aWaveSpeed`, `example2a_l2_bound`, `example2bWaveSpeed`, `example2b_l2_bound`, `example3WaveSpeed`, `example3_l2_bound` |
| `Papers.arxiv_2309_05986` | Root umbrella export | Re-exports all paper modules above |

## Formalization Notes

### 1. Missing $A_0^{-2}$ Scaling Factor in Corollary 1.1 when $0 < A_0 < 1$

- **Source Location**: `main.tex` (`arXiv:2309.05986v1`), Section 1, Corollary 1.1 (lines 169–173) and Section 2, Proof of Corollary 1.1 (lines 289–294).
- **Note**: Corollary 1.1 assumes **(A.1)** and **(A.3)** ($a'(t) \le 0$ for all $t \ge 0$ and $A_0 := \inf\{a(t) : t \ge 0\} > 0$) together with $v_1 \in L^2(\mathbb{R})$ and $[u_0, u_1] \in C_0^\infty(\mathbb{R}) \times C_0^\infty(\mathbb{R})$, and states:
  $$\|u(t, \cdot)\|^2 \le I_0^2 \qquad (t \ge 0),$$
  where $I_0 := (\|v_1\|^2 + a(0)^2 \|u_0\|^2)^{1/2}$. In Section 2 (line 291), the energy identity (2.3) and $a'(s) \le 0$ yield $E_v(t) \le E_v(0) = \frac{1}{2} I_0^2$, from which the definition $E_v(t) = \frac{1}{2}(\|v_t(t, \cdot)\|^2 + a(t)^2 \|v_x(t, \cdot)\|^2)$ and $v_x = u$ give
  $$\|u(t, \cdot)\|^2 = \|v_x(t, \cdot)\|^2 \le 2 a(t)^{-2} E_v(t) \le I_0^2 a(t)^{-2} \le I_0^2 A_0^{-2}.$$
  When $A_0 \ge 1$ (in particular when $A_0 = 1$, as in both examples $a(t) = 1 + e^{-t}$ and $a(t) = (2+t)/(1+t)$ of Example 2), $A_0^{-2} \le 1$ and the stated bound $\|u(t, \cdot)\|^2 \le I_0^2$ holds. However, when $0 < A_0 < 1$, the factor $a(t)^{-2} \le A_0^{-2}$ cannot be omitted: for the constant wave speed $a(t) \equiv 1/2$ (which satisfies **(A.1)** and **(A.3)** with $A_0 = 1/2$), $u_1 \equiv 0$, and any nonzero $u_0 \in C_0^\infty(\mathbb{R})$, evaluating at $t = 0$ gives
  $$I_0^2 = a(0)^2 \|u_0\|^2 = \frac{1}{4}\|u_0\|^2 < \|u_0\|^2 = \|u(0, \cdot)\|^2.$$
- **Lean Counterexample**: `Papers.arxiv_2309_05986.corollary_1_1_unrepaired_false` in `Papers/arxiv_2309_05986/MainResults.lean` constructs this exact witness ($a(t) \equiv 1/2$, $u_1 \equiv 0$, smooth compactly supported bump $u_0$, $t = 0$) and proves $I_0^2 < \|u(0, \cdot)\|^2$.
- **Amended Formalization**: `Papers.arxiv_2309_05986.corollary_1_1_repaired` proves the sharp scale-consistent inequality
  $$\|u(t, \cdot)\|^2 \le I_0^2 A_0^{-2} \qquad (t \ge 0),$$
  and `Papers.arxiv_2309_05986.corollary_1_1_unit_inf` derives $\|u(t, \cdot)\|^2 \le I_0^2$ under the additional normalization $A_0 = 1$.

## Source & Attribution

- **Title**: *Some attempts on $L^{2}$ boundedness for 1-D wave equations with time variable coeffecients* (arXiv metadata title; compiled LaTeX title: *Some attempts on $L^2$ boundedness for $1$-D wave equations with time variable coefficients*)
- **Author**: Ryo Ikehata
- **Source Hyperlink**: <https://arxiv.org/abs/2309.05986> (`arXiv:2309.05986v1`, 12 September 2023)
- **Copyright Notice**: Copyright © 2023 Ryo Ikehata, retained under the license below.
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Disclaimer of Warranties**: Pursuant to Section 5 of the Creative Commons Attribution 4.0 International Public License, the source material and this adapted formalization are provided as-is without warranties of any kind.
- **Modification / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2309_05986/`, `Papers/arxiv_2309_05986/*.lean`, and `PaperLib/Analysis/PDE/TimeVarWave/FourierODE.lean`) and accompanying documentation (`README.md`) are an AI-generated Lean 4 formalization adapted from `arXiv:2309.05986v1`.
- **Non-Endorsement Notice**: No endorsement of this adaptation by the original author is implied.
