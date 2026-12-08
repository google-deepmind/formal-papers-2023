# Extending Matchgate Simulation Methods to Universal Quantum Circuits (`arXiv:2302.02654`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Avinash Mocherla, Lingling Lao, and Dan E. Browne, *Extending Matchgate Simulation Methods to Universal Quantum Circuits* (`arXiv:2302.02654`). All definitions, theorems, corollaries, counterexamples, sharp repairs, and joint non-vacuity witnesses are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `namespace Papers.arxiv_2302_02654`.

## Source & Attribution

- **Title**: *Extending Matchgate Simulation Methods to Universal Quantum Circuits*
- **Author(s)**: Avinash Mocherla, Lingling Lao, Dan E. Browne
- **Copyright**: Copyright © 2023 Avinash Mocherla, Lingling Lao, Dan E. Browne (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.02654 (`arXiv:2302.02654`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

Package modules: `Papers/arxiv_2302_02654/` (`import Papers.arxiv_2302_02654`).

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv-2302.02654/PauliBasis.lean` | $n$-qubit Pauli strings (`Cslib.Quantum.pauliX`, `Cslib.Quantum.pauliZ`), Hilbert–Schmidt orthogonality, Pauli transfer matrix, Pauli rank (Definition 1), and expectation formula (Equation 6). |
| `Papers/arxiv-2302.02654/Defs.lean` | Jordan–Wigner Majorana operators and `CliffordAlgebra` equivalence (`TauCeti.TemperleyLieb.cliffordForm`), Majorana monomials and graded subspaces $\mathcal{L}_n^{(k)}$, quadratic Hamiltonians and Gaussian unitaries, compound matrices (`PaperLib.LinearAlgebra.Matrix.Adjugate`'s `Matrix.compound`, Definition 2), odd/even non-Gaussian gates, matchgate/CPhase gates, complexity functionals, and `stdNormalCDF` (`ProbabilityTheory.cdf (ProbabilityTheory.gaussianReal 0 1)`). |
| `Papers/arxiv-2302.02654/SpecialOrthogonalExp.lean` | Surjectivity of $\exp : \mathfrak{so}(m) \to SO(m)$ (`exists_skewSymm_exp_eq_of_mem_specialOrthogonalGroup`) and matrix-exponential differentiation lemmas. |
| `Papers/arxiv-2302.02654/Gaussian.lean` | Jozsa–Miyake Gaussian conjugation (Theorem 1), PI-SO expectation formula (Equation 7), compound-matrix membership in $SO(\binom{2n}{k})$, general matchgate conjugation on $\mathcal{L}_n^{(k)}$ (Theorem 2), and orthogonality of the Pauli transfer matrix. |
| `Papers/arxiv-2302.02654/NonGaussian.lean` | Majorana commutation sign (Lemma 3), non-Gaussian conjugation identities (Equations 8–9 and Table 2), odd non-Gaussian conjugation (Theorem 4), and even $U_{ZZ}$ conjugation (Theorem 5: counterexamples to literal domain invariance and sharp repairs matching the paper's proof). |
| `Papers/arxiv-2302.02654/Bounds.lean` | Even binomial partial-sum bounds (Lemma 6), general and layered polynomial-regime complexity bounds (Theorem 7), Euler upper bound, and polynomial scaling (Corollaries 1 and 2). |
| `Papers/arxiv-2302.02654/CircuitSim.lean` | Pauli transfer multiplicativity, `MatchgateZZCircuit`, Algorithm 1 sparse expectation evaluation and Pauli-rank bounds, Subroutine 2 stem invariance, and Section 5 matchgate/CPhase gate equivalences. |
| `Papers/arxiv-2302.02654/ExponentialRegime.lean` | Pascal identities, Appendix Theorem 8 finite-$n$ counterexamples and uniform Central Limit Theorem repair, and Corollary 3 exponential scaling. |
| `Papers/arxiv-2302.02654/LayeredAsymptotics.lean` | Appendix A.2 binomial/Stirling asymptotics, exact closed forms and asymptotic disproofs for the layered exponential regime, Pauli-transfer normalization witness, and joint non-vacuity witnesses. |

## Formalization Map

All declarations below reside in `namespace Papers.arxiv_2302_02654`.

| Paper item (`main.tex`) | Lean declaration(s) |
| :--- | :--- |
| Eq. (1)–(2), Majorana operators & Jordan–Wigner (`main.tex:100-109, 214`) | `majoranaOp`, `majoranaOp_anticomm`, `majoranaOp_isHermitian`, `jordanWignerEquiv`, `qubitZ_eq_majorana`, `qubitX_mul_qubitX_succ_eq_majorana`, `qubitZ_mul_qubitZ_eq_neg_majorana` |
| Eq. (4) & Theorem 1, Jozsa–Miyake Gaussian conjugation (`main.tex:150-172`) | `quadraticHamiltonian`, `gaussianUnitary`, `gaussianUnitary_conj_majorana`, `exists_gaussianUnitary_conj_majorana_eq` |
| Eq. (7), PI-SO expectation value (`main.tex:180-182`) | `piso_expectation_matchgate` |
| Eq. (6) & Definition 1, Pauli basis, transfer matrix & Pauli rank (`main.tex:225-247`) | `pauliString`, `pauliBasis`, `pauliStateVec`, `pauliObsVec`, `pauliTransferMatrix`, `pauliTransferMatrixReal_mem_orthogonalGroup`, `pauliBasis_expectation`, `pauliRank` |
| Graded Majorana spans $\mathcal{L}_n^{(k)}$ (`main.tex:249`) | `majoranaMonomial`, `majoranaBasis`, `majoranaSpan`, `iSupIndep_majoranaSpan`, `iSup_majoranaSpan_eq_top`, `finrank_majoranaSpan` |
| Definition 2, compound matrices (`main.tex:261-264`) | `compoundMatrix`, `compoundMatrix_mem_specialOrthogonalGroup` |
| Theorem 2, general matchgate conjugation (`main.tex:267-283`) | `gaussianUnitary_conj_monomial`, `gaussianUnitary_conj_mem_majoranaSpan`, `gaussianConjLinearMap` |
| Lemma 3, Majorana monomial commutation (`main.tex:316-324`) | `majoranaMonomial_mul_comm_sign`, `card_symmDiff_eq`, `majoranaMonomial_mul_self` |
| Eq. (8)–(9) & Table 2, non-Gaussian conjugation (`main.tex:305-355`) | `exp_I_smul_involution_eq_cos_add_sin`, `involution_conj_eq`, `involution_conj_of_commute`, `involution_conj_of_anticommute`, `hermitianMajoranaMonomial`, `nonGaussian_conj_mem_table2` |
| Theorem 4, odd non-Gaussian conjugation (`main.tex:372-412`) | `oddNonGaussianUnitary`, `oddNonGaussianUnitary_conj_mem_of_odd`, `oddNonGaussianUnitary_conj_mem_of_even`, `oddConjugationOddLinearMap`, `oddConjugationEvenLinearMap`, `gaussian_and_odd_preserve_span_one_two`, `qubitY_eq_majorana_prod` |
| Theorem 5, even $U_{ZZ}$ conjugation (`main.tex:433-475`) | `zzGate`, `zzGate_conj_monomial`, `zzGate_conj_mem_low`, `zzGate_conj_mem_mid`, `zzGate_conj_mem_high`, `zzGateConjLinearMap_low`, `zzGateConjLinearMap_mid`, `zzGateConjLinearMap_high` (and counterexamples below) |
| Section 3, Algorithm 1, Subroutine 2 & rank bounds (`main.tex:488-618`) | `pauliTransferMatrix_mul`, `MatchgateZZCircuit`, `matchgateZZ_conj_qubitZ_mem_evenSpan`, `pauliRank_matchgateZZ_conj_qubitZ_le`, `pauliRank_matchgateZZ_lt_geomBound`, `algorithm1_expectation_eq_sparse_sum`, `embedTwoQubitGate_pauliTransfer_eq_zero_of_ne_stem` |
| Lemma 6, even binomial partial-sum bounds (`main.tex:650-658`) | `geomRatio_mem_Ioo`, `evenBinomPartialSum_lt`, `weightedEvenBinomPartialSum_lt`, `fullEvenBinomSum_lt` |
| Theorem 7, polynomial-regime bounds (`main.tex:682-697`) | `chiGeneral_lt_bound`, `chiLayered_lt_bound`, `choose_two_mul_lt_euler` |
| Corollaries 1 & 2, polynomial scaling (`main.tex:702-708`) | `chiGeneral_isBigO_poly`, `chiLayered_isBigO_poly` |
| Corollary 3, general exponential-regime scaling (`main.tex:719-721`) | `two_pow_mul_stdNormalCDF_eq`, `chiGeneral_isEquivalent_exp`, `chiGeneral_isBigO_exp`, `chiGeneral_isBigO_exp_literal` |
| Section 5, matchgate & CPhase gate equivalences (`main.tex:369, 769`) | `matchgateMatrix_rz_rz`, `matchgateMatrix_rz_rz_neg`, `cphaseGate_eq_zz_mul_matchgate` |
| Appendix Theorem 8, normal CDF limit (`main.tex:805-823`) | `sum_even_choose_eq_sum_choose_pred`, `evenBinomPartialSum_add_eq_sum_choose_pred`, `tendsto_uniform_evenBinomPartialSum_div_two_pow_sub_stdNormalCDF`, `tendsto_evenBinomPartialSum_div_two_pow_sub_stdNormalCDF` |
| Appendix A.2, layered exponential regime (`main.tex:722, 825-827`) | `choose_two_mul_pred_eq`, `tendsto_centralBinom_asymptotic`, `one_sub_geomRatio_odd_critical`, `two_mul_weightedEvenBinomPartialSum_odd_critical`, `tendsto_chiLayered_odd_critical`, `weightedEvenBinomPartialSum_full`, `tendsto_chiLayered_full` |
| Joint non-vacuity witnesses | `nonvacuity_gaussian_theorem1_theorem2`, `nonvacuity_matchgateZZ_circuit` |

## Formalization Notes

During formalization of `arXiv:2302.02654`, seven literal statements or formulas in `main.tex` required minor clarifications or repairs to match the underlying mathematics and the paper's own proofs. Each discrepancy is accompanied by a compiling public witness theorem under standard Lean axioms and its corresponding repaired statement:

1. **Pauli transfer matrix normalization and Heisenberg convention (`main.tex:240, 243, 515`)**:
   Line 240 defines $R_{i,j} = \mathrm{Tr}(U^\dagger \sigma_i U \sigma_j)$ without the normalization factor $2^{-n}$ (and line 515 omits $2^{-2}$ for two-qubit gates), while stating $R \in SO(4^n)$. Without $2^{-n}$, even for $n = 1$ and $U = I$ the unnormalized matrix equals $2 I_4 \notin O(4)$, as verified by `Papers.arxiv_2302_02654.not_unnormalized_pauliTransfer_orthogonal`. Including the standard $2^{-n}$ factor in `pauliTransferMatrix` restores orthogonality (`pauliTransferMatrixReal_mem_orthogonalGroup`), multiplicativity (`pauliTransferMatrix_mul`), and the expectation identity $\mathrm{Tr}(U^\dagger M U \rho_0) = \langle\langle M \vert R(U) \vert \rho_0 \rangle\rangle$ (`pauliBasis_expectation`, matching Equation 5 at `main.tex:144` and Algorithm 1 at `main.tex:562`; line 243 prints $\mathrm{Tr}(M U^\dagger \rho_0 U)$ with $U$ and $U^\dagger$ transposed).

2. **Commutator sign in non-Gaussian conjugation (`main.tex:309, 329`)**:
   For $V = e^{i(\theta/2) G}$ with Hermitian involution $G^2 = I$, direct expansion yields
   $V^\dagger M V = \cos^2(\theta/2) M + \sin^2(\theta/2) G M G + i \sin(\theta/2)\cos(\theta/2)(M G - G M)$,
   so anticommuting $M, G$ satisfy $V^\dagger M V = \cos\theta\, M - i\sin\theta\, G M$ (`involution_conj_eq`, `involution_conj_of_anticommute`), with the opposite sign on the sine/commutator term relative to lines 309 and 329; this sign is witnessed on $n = 1$ with $G = Z$, $M = X$, $\theta = \pi/2$ by `Papers.arxiv_2302_02654.nonGaussian_conj_commutator_sign_witness`. In addition, when $|A| \equiv 2, 3 \pmod 4$, $(c_A)^2 = -I$, so the corresponding Hermitian involution generator is $i c_A$ (`hermitianMajoranaMonomial`).

3. **Theorem 5 domain invariance and $Z_a Z_b$ sign (`main.tex:433-475`)**:
   Line 434 writes $Z_a Z_b = +c_{2a-1}c_{2a}c_{2b-1}c_{2b}$ rather than $-c_{2a-1}c_{2a}c_{2b-1}c_{2b}$ (cf. Table 1 at `main.tex:199` and `qubitZ_mul_qubitZ_eq_neg_majoranaMonomial`). More importantly, lines 437–443 state that conjugation by $U_{ZZ}(\theta)$ maps the direct-sum domains $\mathcal{L}_n^{(k)} \oplus \mathcal{L}_n^{(k+2)}$ (for $k = 1, 2$), $\mathcal{L}_n^{(k-2)} \oplus \mathcal{L}_n^{(k)} \oplus \mathcal{L}_n^{(k+2)}$ (for $2 < k < 2n - 2$), and $\mathcal{L}_n^{(k-2)} \oplus \mathcal{L}_n^{(k)}$ (for $k = 2n - 2, 2n - 1$) *into themselves*. Because $U_{ZZ}(\theta)$ can shift degree by $\pm 2$ on every summand, conjugating an element of the top or bottom summand can escape into degree $k + 4$ or $k - 4$; each literal domain-invariance claim is disproved by `Papers.arxiv_2302_02654.not_zzGate_invariant_low_k1`, `not_zzGate_invariant_low_k2`, `not_zzGate_invariant_mid_k3`, and `not_zzGate_invariant_high`. What the paper's proof (`main.tex:448-475`) actually establishes—and what Section 3 uses—is that conjugation maps the *single* homogeneous space $\mathcal{L}_n^{(k)}$ into the stated target direct sum (with the $k = 2$ low case targeting $\mathcal{L}_n^{(2)} \oplus \mathcal{L}_n^{(4)}$ for $n \ge 3$ and preserving $\mathcal{L}_2^{(2)}$ for $n = 2$, and the $k = 2n - 2$ high case targeting $\mathcal{L}_n^{(2n-4)} \oplus \mathcal{L}_n^{(2n-2)}$ for $n \ge 3$). This sharp formulation is proved in `zzGate_conj_mem_low`, `zzGate_conj_mem_mid`, and `zzGate_conj_mem_high` (and packaged as `zzGateConjLinearMap_low`, `zzGateConjLinearMap_mid`, `zzGateConjLinearMap_high`).

4. **Controlled-phase matchgate equivalence (`main.tex:769`)**:
   Line 769 writes $\mathrm{CPhase}(\theta) = e^{i\theta Z \otimes Z} G(R_z(2\theta), I)$. At $\theta = \pi/2$, the right-hand side has diagonal $(1, -i, -i, -1)$, which is not proportional to $\mathrm{CPhase}(\pi/2) = \mathrm{diag}(1, 1, 1, i)$ (`Papers.arxiv_2302_02654.not_cphaseGate_eq_naive_zz_rz`). The exact identity up to global phase is $\mathrm{CPhase}(\varphi) = e^{i\varphi/4} e^{i(\varphi/4) Z \otimes Z} G(R_z(\varphi), I)$ (`cphaseGate_eq_zz_mul_matchgate`), where $G(R_z(\varphi), I)$ is a genuine matchgate ($\det R_z(\varphi) = 1 = \det I$).

5. **Exponent sign in Corollary 3 (`main.tex:719-721`)**:
   Since $0 < \Phi(\alpha) < 1$ implies $\log_2(\Phi(\alpha)) < 0$, the algebraic identity is $2^{2n-1} \Phi(\alpha) = 2^{2n - 1 + \log_2(\Phi(\alpha))}$ (`two_pow_mul_stdNormalCDF_eq`), whereas line 720 writes $2^{2n - 1 - \log_2(\Phi(\alpha))}$ (`Papers.arxiv_2302_02654.not_two_pow_mul_stdNormalCDF_eq_sub_logb`). The formalization establishes the sharp asymptotic equivalence with the $+ \log_2(\Phi(\alpha))$ exponent (`chiGeneral_isEquivalent_exp`) as well as the $\mathcal{O}$ bound for both signs (`chiGeneral_isBigO_exp` and `chiGeneral_isBigO_exp_literal`).

6. **Appendix Theorem 8: finite-$n$ equality/inequality vs. uniform CLT limit (`main.tex:805-823`)**:
   Equation (20) (`main.tex:807`) states an exact equality $\chi^{(general)}_{bound}(n, m) = 2^{2n-1} \Phi(\sqrt{8/n}(m - m_c + 0.5))$ for $m_c \le m \le n - 2$, and the proof (`main.tex:822`) concludes with a finite-$n$ upper bound $\le$. Both finite-$n$ relations fail for concrete values in the stated range: at $(n, m) = (5, 1)$, $\mathrm{evenBinomPartialSum}(5, 1) = 210 < 256 < 2^9 \Phi(\sqrt{8/5} \cdot 0.5)$ (`Papers.arxiv_2302_02654.not_evenBinomPartialSum_eq_normalCDF`), while at $(n, m) = (8, 3)$, $\mathrm{evenBinomPartialSum}(8, 3) = 22698 > 2^{15}\Phi(0.5) \approx 22657.84$ (`Papers.arxiv_2302_02654.not_evenBinomPartialSum_le_normalCDF`). The intended Central Limit Theorem statement holds uniformly in the large-$n$ limit: $2^{-(2n-1)}\mathrm{evenBinomPartialSum}(n, m) - \Phi(\sqrt{8/n}(m - m_c(n) + 0.5)) \to 0$ uniformly over all $m_c(n) \le m \le n - 2$ (`tendsto_uniform_evenBinomPartialSum_div_two_pow_sub_stdNormalCDF`).

7. **Appendix A.2 and Section 4.2 layered exponential-regime bounds (`main.tex:722, 825-827`)**:
   The auxiliary binomial identity $\binom{2n}{n-1} = \frac{n}{n+1}\binom{2n}{n}$ (`choose_two_mul_pred_eq`) and Stirling asymptotic $\binom{2n}{n} \sim 4^n / \sqrt{\pi n}$ (`tendsto_centralBinom_asymptotic`) hold as stated. However, the two asymptotic $\mathcal{O}$ estimates claimed for $\chi_t^{(layered)}$ in `main.tex:722, 826` underestimate the actual weighted sum:
   - At odd $n = 2k + 1$ and $m = m_c(n) = k - 1$, line 826 drops $(1 - r)^{-2}$ from the geometric upper bound, whereas $1 - r(2k+1, k-1) = (12k+9)/(2k+3)^2$ gives $(1 - r)^{-2} = \Theta(k^2)$ (`one_sub_geomRatio_odd_critical`). From the exact closed form `two_mul_weightedEvenBinomPartialSum_odd_critical`, we prove $\chi_t^{(layered)}(1, 2k+1, k-1) / (4^{2k+1}/\sqrt{\pi(2k+1)}) \to 1/4$ (`tendsto_chiLayered_odd_critical`), disproving the claimed $\mathcal{O}(\frac{1}{n+1}\frac{4^n}{\sqrt{\pi n}})$ scaling (`Papers.arxiv_2302_02654.not_chiLayered_odd_critical_isBigO_claimed`).
   - At $m = n - 2$, from the exact closed form `weightedEvenBinomPartialSum_full`, we prove $\chi_t^{(layered)}(1, n, n-2) / 4^n \to 1/4$ (`tendsto_chiLayered_full`), disproving the claimed $\mathcal{O}(4^n / \sqrt{\pi n})$ scaling (`Papers.arxiv_2302_02654.not_chiLayered_full_isBigO_claimed`). Note that $\chi_t^{(layered)}(N, n, n - 2) \sim \frac{1}{4} N 4^n$ still improves on a dense $N 4^n$ cost only by a constant factor $1/4$ in the worst case at $m = n - 2$.
