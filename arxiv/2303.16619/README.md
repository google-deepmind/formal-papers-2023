# An Elementary Proof of the First LP Bound on the Rate of Binary Codes

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Nati Linial, Elyassaf Loyfer
- **Source**: `arXiv:2303.16619v1` ([https://arxiv.org/abs/2303.16619](https://arxiv.org/abs/2303.16619))
- **Axiom profile**: Standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)

## Overview & Scope

This directory contains a complete Lean 4 formalization of Nati Linial and Elyassaf Loyfer,
*"An Elementary Proof of the First LP Bound on the Rate of Binary Codes"* (`arXiv:2303.16619v1`),
proved under standard Lean axioms.

The paper gives an elementary walk-counting proof of the McEliece–Rodemich–Rumsey–Welch (MRRW)
first linear programming bound on the asymptotic rate $\mathcal{R}(\delta)$ of binary codes of
relative minimum distance $\delta \in [0, 1/2]$:

$$\mathcal{R}(\delta) \le H\left(\frac{1}{2} - \sqrt{\delta(1 - \delta)}\right),$$

where $H(p) = -p \log_2 p - (1 - p) \log_2 (1 - p)$ is the base-$2$ binary entropy function.
Following the Navon–Samorodnitsky product recipe $g = \phi \cdot \Gamma^2$ for Delsarte's dual
linear program on the Hamming cube $\mathbb{F}_2^n$, the authors choose the odd-power polynomial
multiplier $\phi_m(x) = (n - 2|x|)^m - (n - 2d)^m$ and the two-level spectral test function
$\widehat{\Gamma}_r = L_r + L_{r-1}$. Because the Fourier transform of the first level indicator
$L_1$ is $2^{-n}(n - 2|x|)$, Fourier convolution with $\widehat{\phi_m}$ reduces to the $m$-step
walk operator $A^m - (n - 2d)^m I$ of the Hamming cube adjacency matrix $A$, and the dual
feasibility condition $\widehat{\phi_m} * \widehat{\Gamma}_r \ge \widehat{\Gamma}_r$ is established
by an elementary two-sided combinatorial sandwich on the number $P_{r, m, j}$ of length-$m$ walks
between levels of the Hamming cube.

## Section-to-Module Mapping

All declarations reside in `namespace Papers.arxiv_2303_16619` and are re-exported by
`Papers/arxiv_2303_16619/`:

| Paper Section | Module | Formalized Content & Key Declarations |
|:--- |:--- |:--- |
| **Section 1** (*Introduction*, lines 68–118) | `Papers/arxiv_2303_16619/FourierDelsarte.lean`, `Papers/arxiv_2303_16619/FirstLPBound.lean` | Hamming cube `BinaryCube n := Fin n → ZMod 2`, $\mathbb{F}_2$-vector space identities (`binaryCube_add_self`, `hammingDist_eq_hammingNorm_add`), extremal code size $A(n, d)$ (`maxBinaryCodeSize := TauCeti.maxHammingCodeCard 2`, `card_le_maxBinaryCodeSize`, `card_le_maxBinaryCodeSize_of_hammingMinDist`, `exists_binaryCode_card_eq_maxBinaryCodeSize`, `maxBinaryCodeSize_anti`), finite code rate $R(C)$ (`codeRate`), extremal rate sequence (`extremalRateSeq`), asymptotic rate $\mathcal{R}(\delta)$ (`asymptoticRate`), $\mathcal{R}(0) = 1$ (`asymptoticRate_zero`), $\mathcal{R}(1/2) = 0$ and $\mathcal{R}(\delta) = 0$ for $\delta \ge 1/2$ (`asymptoticRate_one_half`, `asymptoticRate_eq_zero_of_ge_one_half`), base-$2$ binary entropy $H$ (`binaryEntropyBase2`), and the first LP bound function (`firstLPBound`) and theorem (`asymptoticRate_le_firstLPBound`, Equation (1)). |
| **Section 2** (*Preliminaries*, lines 119–153) | `Papers/arxiv_2303_16619/FourierDelsarte.lean` | Normalized inner product $\langle f, g \rangle = 2^{-n} \sum_x f(x)g(x)$ (`cubeInner`), Fourier characters $\chi_x(y) = (-1)^{\langle x, y \rangle}$ (`fourierChar`, `fourierChar_add_left`, `fourierChar_add_right`, `fourierChar_eq_prod`, `sum_fourierChar`, `cubeInner_fourierChar`), Fourier transform $\widehat{f}(x) = \langle f, \chi_x \rangle$ (`fourierTransform`, `two_pow_mul_fourierTransform_zero`), unnormalized spectral inner product (`fourierInner`), Fourier inversion (`fourier_inversion`), involution $2^n \widehat{\widehat{f}} = f$ (`fourierTransform_fourierTransform`), Parseval's identity $\langle f, g \rangle = \langle \widehat{f}, \widehat{g} \rangle$ (`parseval`), physical and spectral convolutions (`cubeConv`, `fourierConv`), and convolution-multiplication duality $\widehat{f * g} = \widehat{f} \cdot \widehat{g}$ and $\widehat{f \cdot g} = \widehat{f} * \widehat{g}$ (`fourierTransform_cubeConv`, `fourierTransform_mul`). |
| **Section 3** (*Upper Bound on $A(n,d)$ through Delsarte's LP*, lines 154–255) | `Papers/arxiv_2303_16619/FourierDelsarte.lean` | Code indicator $\mathbbm{1}_C$ (`codeIndicator`), distance distribution / autocorrelation $f_C = \frac{2^n}{|C|} (\mathbbm{1}_C * \mathbbm{1}_C)$ (`codeAutocorrelation`), nonnegativity of $f_C$ and $\widehat{f_C} \ge 0$ (`codeAutocorrelation_nonneg`, `fourierTransform_codeAutocorrelation_nonneg`), vanishing on $1 \le |x| \le d - 1$ (`codeAutocorrelation_eq_zero_of_lt_dist`), sum identity $\sum_x f_C(x) = |C|$ (`sum_codeAutocorrelation`), Delsarte primal feasibility and objective (`IsDelsartePrimalFeasible`, `isDelsartePrimalFeasible_codeAutocorrelation`, `two_pow_mul_cubeInner_one`, `exists_isDelsartePrimalFeasible_objective_eq_maxBinaryCodeSize`, Equation (2)), Delsarte dual feasibility (`IsDelsarteDualFeasible`, Equation (3)), weak duality chain (`delsarte_weak_duality_chain`, `delsarte_primal_le_dual`, `fourierTransform_zero_mul_card_le`), dual LP bound (`maxBinaryCodeSize_le_of_isDelsarteDualFeasible`, Equation (4)), normalization remark (`exists_isDelsarteDualFeasible_fourierTransform_zero_eq_one`), and the Navon–Samorodnitsky product pattern $g = \phi \cdot \Gamma^2$ (`isDelsarteDualFeasible_mul_sq`, `sum_sq_div_fourierInner_le_card_support`, `value_bound_chain`, `maxBinaryCodeSize_le_mul_card_support`, Equation (5)). |
| **Section 4 (Part I)** (*The Proof: Level Indicators, Adjacency Operator & Walk Sandwich*, lines 256–386) | `Papers/arxiv_2303_16619/CubeWalks.lean` | Level indicators $L_j$ (`levelIndicator`, Equation (8)), $2^n \widehat{L_1}(x) = n - 2|x|$ (`two_pow_mul_fourierTransform_levelIndicator_one`, `fourierTransform_linearWeight`), potential $\phi_m(x) = (n - 2|x|)^m - (n - 2d)^m$ (`ourPhi`, `ourPhi_nonpos_of_le`, `ourPhi_zero_pos`, `ourPhi_zero_le_pow`, Equation (6)), spectral test function $\widehat{\Gamma}_r = L_r + L_{r-1}$ and physical inverse $\Gamma_r$ (`ourGammaHat`, `ourGamma`, `card_supportFinset_ourGammaHat`, `card_supportFinset_ourGammaHat_le`, Equation (7)), Hamming cube adjacency matrix and operator $A$ (`cubeAdjMatrix`, `cubeAdjOp`, `fourierConv_levelIndicator_one`, `fourierConv_fourierTransform_ourPhi`), main-goal operator reduction (`main_goal_iff`, Equation (9)), radial step identity (`cubeAdjOp_radial`), explicit walk-counting bijection (`cubeWalksToLevel`, `iterate_cubeAdjOp_levelIndicator_eq_card_walks`, `levelWalkCount_eq_card_walks`), bipartiteness parity vanishing (`levelWalkRec_eq_zero_of_parity`, `bound_by_num_walks_eq_of_odd`), walk recurrence and walk counts $P_{r, m, j}$ (`levelWalkRec`, `levelWalkCount`, `iterate_cubeAdjOp_levelIndicator_eq_levelWalkCount`), Equation (10) (`bound_by_num_walks`), and exact two-sided combinatorial walk sandwich (`upDownWalkCount_sandwich`, `levelWalkCount_sandwich`, `levelWalkCount_le_of_mem_Icc`). |
| **Section 4 (Part II)** (*The Proof: Walk-Count Asymptotics*, lines 346–390) | `Papers/arxiv_2303_16619/WalkAsymptotics.lean` | Proposition 2 (`tendsto_levelWalkCount_rpow_div`, `prop_num_walks_uniform`, `tendsto_sup_levelWalkCount_error`, `prop_num_walks`). |
| **Section 4 (Part III)** (*The Proof: Dual Feasibility & First LP Bound*, lines 278–420) | `Papers/arxiv_2303_16619/FirstLPBound.lean` | Candidate dual solution $g = \phi_m \cdot \Gamma_r^2$ (`ourDualSolution`), Proposition 1 and Equation (11) (`isDelsarteDualFeasible_ourDualSolution_of_walkCount`, `prop_feasible_solution_and_bound`, `prop_feasible_solution`, `prop_feasible_solution_of_tendsto`), non-asymptotic bound $A(n, d) \le 2 n^m \binom{n}{r}$ (`maxBinaryCodeSize_le_two_mul_pow_mul_choose`), slow odd degree sequence $m_n = 2 \lfloor \log_2 n \rfloor + 1$ (`slowOddSeq`), and the proof of Equation (1) (`asymptoticRate_le_firstLPBound`). |
| **Section 5** (*Related Work*, lines 422–460) | `Papers/arxiv_2303_16619/CubeWalks.lean`, `Papers/arxiv_2303_16619/FirstLPBound.lean` | Krawtchouk Fourier transform identity $2^n \widehat{L_j}(x) = K_j(|x|)$ (`two_pow_mul_fourierTransform_levelIndicator`, Equation (12)), classical MRRW multiplier $\phi_{\mathrm{MRRW}}(x) = 2(d - |x|)$ (`mrrwPhi`, `mrrwPhi_nonpos_of_le`, `mrrwPhi_zero_pos`), and Krawtchouk kernel $\Gamma_{\mathrm{MRRW}}$ (`mrrwGamma`). |

## Source & Attribution

- **Title**: An Elementary Proof of the First LP Bound on the Rate of Binary Codes
- **Authors**: Nati Linial, Elyassaf Loyfer
- **Source**: [https://arxiv.org/abs/2303.16619](https://arxiv.org/abs/2303.16619) (`arXiv:2303.16619v1`)
- **Copyright**: Copyright © 2023 Nati Linial, Elyassaf Loyfer. Retained under CC BY 4.0.
- **License**: Creative Commons Attribution 4.0 International ([CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), [legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original work and this adaptation are provided "as-is" without warranty of any kind, express or implied, pursuant to Section 5 of CC BY 4.0.
- **Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2303_16619/`, `Papers/arxiv_2303_16619/`, and `Papers/arxiv_2303_16619/README.md` are an AI-generated mathematical formalization adapted from the source preprint `arXiv:2303.16619v1`.
- **Non-Endorsement Notice**: Neither the original authors nor any licensor endorse this adaptation or any use made of the work.
