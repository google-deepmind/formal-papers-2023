# Extragradient-Type Methods with $\mathcal{O}(1/k)$ Last-Iterate Convergence Rates for Co-Hypomonotone Inclusions

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 formalization (under standard Lean axioms: `propext`,
`Classical.choice`, `Quot.sound`) of Quoc Tran-Dinh, *"Extragradient-Type Methods with
$\mathcal{O}(1/k)$ Last-Iterate Convergence Rates for Co-Hypomonotone Inclusions"*
(`arXiv:2302.04099v2`).

## Formalization Notes

All numbered lemmas and theorems in `arXiv:2302.04099v2` (Lemma 3.1, Theorem 3.1, Remark 4.1,
Theorem 4.1, Theorem 5.1, and Theorem 5.2) hold under the paper's standing co-hypomonotone
assumptions ($\rho \ge 0$). Below we record one discrepancy in a post-theorem discussion remark
regarding the negative-$\rho$ (cocoercive) regime, together with brief formalization notes on minor
typographical slips in intermediate proof displays.

## Source & Attribution

- **Title**: Extragradient-Type Methods with $\mathcal{O}(1/k)$ Last-Iterate Convergence Rates for Co-Hypomonotone Inclusions
- **Author**: Quoc Tran-Dinh (Department of Statistics and Operations Research, The University of North Carolina at Chapel Hill)
- **Copyright**: Copyright © 2023 Quoc Tran-Dinh, retained under the Creative Commons Attribution 4.0 International license.
- **Source**: https://arxiv.org/abs/2302.04099 (`arXiv:2302.04099v2`, dated 2023-10-14; Version 1 posted 2023-02-08)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — canonical summary https://creativecommons.org/licenses/by/4.0/, full legal code https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: The original paper is provided on an "as-is" and "as-available" basis without warranties or representations of any kind, as set forth in Section 5 of `CC BY 4.0` (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2302_04099/`, `Papers/arxiv_2302_04099/`, and the accompanying `README.md` files constitute an AI-generated formalization adapted from `arXiv:2302.04099v2` by translating and generalizing its mathematical definitions, algorithmic schemes, and convergence proofs into Lean 4. No endorsement by, or affiliation with, the original author is implied.

## Mathematical Scope

This formalization covers all definitions, algorithmic schemes, equivalence derivations, potential
lower bounds, parameter-selection remarks, and last-iterate $\mathcal{O}(1/k)$ convergence theorems
in `arXiv:2302.04099v2` using only standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) and zero external megatheorem axioms or open-conjecture hypotheses:

1. **General Hilbert / inner-product-space generality**: While `arXiv:2302.04099v2` formulates the
   inclusion $0 \in F(x^\star) + T(x^\star)$ on $\mathbb{R}^p$, every operator definition,
   algorithmic recurrence, potential inequality, and convergence rate in this formalization is
   proved over arbitrary real inner product spaces `{H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]`
   without finite-dimensionality or completeness restrictions, specializing immediately to
   `EuclideanSpace ℝ (Fin p)`.
2. **Multivalued and single-valued resolvents**: Following Remark 3.1,
   the accelerated extragradient (`AEG`) and accelerated past extragradient (`APEG`) schemes are
   specified directly via the set-valued resolvent $J_{\eta T} = (\mathrm{Id} + \eta T)^{-1}$ so
   that the $\mathcal{O}(1/k)$ bounds on $\|F(x^k) + \xi^k\|$ hold without assuming single-valuedness
   or nonexpansiveness of $J_{\eta T}$. In parallel, explicit Markovian sequence generators are
   provided for any resolvent selection $J(u) \in J_{\eta T}(u)$, and the forward-backward residual
   bounds on $\|\mathcal{G}_\eta(x^k)\| = \eta^{-1}\|x^k - J_{\eta T}(x^k - \eta F(x^k))\|$ are
   established whenever $J_{\eta T}$ is single-valued and nonexpansive (`LipschitzWith 1 J`).
3. **Intended-domain non-vacuity**: Each of the four algorithms (`AEG`, `APEG`, `EAG`, `PEAG`) is
   instantiated on concrete two-dimensional planar spiral operators $S_{a, b}$ on
   `EuclideanSpace ℝ (Fin 2)` with $a < 0 < b$, where $F + T$ is genuinely **non-monotone** yet
   $\rho$-co-hypomonotone ($\rho > 0$) within the required $L\rho$ threshold and produces
   non-stationary iterates from nonzero initial residuals.

## Section-to-Module Mapping

All paper-specific declarations live in `namespace Papers.arxiv_2302_04099` (building on shared
monotone-operator theory in `namespace MonotoneOperator`).

| Paper Section (`arXiv:2302.04099v2`) | Module | Key Formalized Results |
|:--- |:--- |:--- |
| Section 2 | `PaperLib.Optimization.MonotoneOperator.Cohypomonotone` | `IsSetHypomonotone`, `IsSetCohypomonotone`, `IsWeakMintyAt`, inverse and cocoercivity equivalences, Lipschitz-to-hypomonotone and subregularity-to-co-hypomonotone bridges, hypomonotone resolvent single-valuedness and $(1 - \eta\mu)$-cocoercivity, forward-backward residual `fbResidual` (`\eqref{eq:coMI_residual}`), zero-set characterization, `norm_fbResidual_le_norm_of_mem`, and planar spiral benchmarks `planarSpiralOp`. |
| Section 3 | `Papers.arxiv_2302_04099.AEG` | Implicit-to-resolvent equivalence (`\eqref{eq:AcEG_v0}` ↔ `\eqref{eq:AcEG}`, `isAEGSeq_iff_exists_isAEGImplicitSeq`), eliminated-$z$ recurrence (`\eqref{eq:AcEG_v3}`, `IsAEGSeq.y_succ_eq_elim_z`), explicit generator `aegSeq`, Lemma 3.1 (`\label{le:P_lowerbound}`: `IsAEGSeq.w_mem`, `IsAEGSeq.norm_fbResidual_le`, `IsAEGSeq.potential_lower_bound`, `IsAEGSeq.potential_lower_bound_fbResidual`), Theorem 3.1 (`\label{th:AcEG_convergence}`: `aeg_convergence`, `aeg_convergence_of_nonneg_rho`, `aeg_convergence_fbResidual`, `exists_aeg_stepsize`), witness `exists_nontrivial_aeg_convergence_witness`, and cocoercive-remark counterexample `aeg_neg_eta_remark_counterexample`. |
| Section 4.1 & Remark 4.1 | `Papers.arxiv_2302_04099.APEGDefs` | Accelerated past-FBFS parameters and step-size bound (`\eqref{eq:AcPEG_para_choice}`, `\label{re:choice_of_param1}`: `apegT`, `apegEta`, `apegEtaHat`, `apegTheta`, `apegNu`, `apegGammaBar`, `apegGammaBar_pos`, `apeg_param_cond_of_le_apegGammaBar`, `exists_apeg_gamma`), recurrence (`\eqref{eq:AcPEG}`, `IsAPEGSeq`), eliminated-$z$ recurrence (`\eqref{eq:AcPEG_impl}`, `IsAPEGSeq.y_succ_eliminated`), explicit generator `apegIter`, and Lyapunov potential `apegPotential` (`\eqref{eq:AcPEG_potential_func}`). |
| Section 4.2 | `Papers.arxiv_2302_04099.APEG` | Potential lower bound (`\eqref{eq:Nes_coPEAG_potential_func}`, `IsAPEGSeq.potential_lower_bound`), Theorem 4.1 (`\label{th:AcPEG_convergence}`: `apeg_convergence`, `apeg_convergence_fbResidual`), and witness `exists_nontrivial_apeg_convergence_witness`. |
| Section 5.1 | `Papers.arxiv_2302_04099.EAG` | Extra-anchored gradient recurrence (`\eqref{eq:EAG}`, `IsEAGSeq`), resolvent equivalence (`\eqref{eq:EAG_impl}`, `isEAGSeq_iff_mem_setResolvent`), explicit generator `eagIter`, Lyapunov descent (`\eqref{eq:EAG_proof3_b}`, `eagPotential_sub_succ_ge`), Theorem 5.1 (`\label{th:cEAG_convergence}`: `eag_convergence`, `eag_convergence_fbResidual`), and witness `exists_nontrivial_eag_convergence_witness`. |
| Section 5.2 | `Papers.arxiv_2302_04099.PEAG` | Past extra-anchored gradient recurrence (`\eqref{eq:cPEAG}`, `IsPEAGSeq`), resolvent equivalence (`isPEAGSeq_iff_setResolvent`), explicit generator `peagIter`, Lyapunov descent (`\eqref{eq:cPEAG_proof3_b}`, `peagPotential_sub_succ_ge`), Theorem 5.2 (`\label{th:cPEAG_convergence}`: `peag_convergence`, `peag_convergence_fbResidual`), and witness `exists_nontrivial_peag_convergence_witness`. |
| Umbrella | `Papers.arxiv_2302_04099` | Public re-export of all paper modules (`AEG`, `APEGDefs`, `APEG`, `EAG`, `PEAG`). |

## 1. Positive Resolvent Stepsize in the Cocoercive Discussion Following Theorem 3.1

- **Source location**: `arXiv:2302.04099v2` (`main.tex`, Section 3.2,
  lines 538–539, discussion paragraph after Theorem 3.1 `\label{th:AcEG_convergence}`).
- **Source statement**: For $\rho < 0$ (where $F + T$ is $(-\rho)$-cocoercive), the discussion notes
  that the bounds of Theorem 3.1 remain valid as long as $-1 < L(\gamma + 2\rho) \le 1$ (equivalently
  $\max\{-1/L - 2\rho,\, 0\} < \gamma \le 1/L - 2\rho$).
- **Note**: In the parameter update `\eqref{eq:AcEG_para_choice}`, the resolvent parameter is
  set to $\eta := \gamma + 2\rho$. When $\rho < 0$ and $\gamma \in (\max\{-1/L - 2\rho,\, 0\},\, -2\rho)$,
  one has $-1 < L(\gamma + 2\rho) < 0$ and therefore $\eta < 0$. In the Lyapunov descent step
  `\eqref{eq:AcEG_proof10_v1}`, the squared Lipschitz error term carries the factor
  $\frac{b_k(1 - L^2\eta^2)t_k}{2 L^2 \eta (t_k - 1)}$ (and at $k = 0$, $\mathcal{P}_0 - \mathcal{P}_1 = b_0(2\gamma + \rho)\|w^0\|^2$),
  which changes sign when $\eta < 0$ and allows the potential $\mathcal{P}_k$ to grow and violate
  `\eqref{eq:AcEG_convergence}`.
- **Counterexample in Lean**: `Papers.arxiv_2302_04099.aeg_neg_eta_remark_counterexample` in
  `Papers/arxiv_2302_04099/AEG.lean` instantiates $H = \mathbb{R}$, $F = \mathrm{id}$ ($L = 1$),
  $T(x) = \{0\}$ (so $J_{\eta T} = \mathrm{id}$ is single-valued and $1$-Lipschitz), $\rho = -1$
  ($F + T$ is $1$-cocoercive), $x^\star = 0$, $x^0 = 1$, and $\gamma = 3/2 > 0$. Here
  $\eta = \gamma + 2\rho = -1/2$, so $-1 < L(\gamma + 2\rho) = -1/2 \le 1$ holds, yet at $k = 4$
  the iterate residual is $w^4 = 251/384$, giving
  $\|w^4\|^2 = 63001/147456 > 34/81 = \frac{4\|x^0 - x^\star\|^2 + 8\gamma(3\gamma + 2\rho)\|w^0\|^2}{\gamma^2 (4 + 2)^2}$.
- **Amended condition**: Requiring $\eta = \gamma + 2\rho > 0$ (i.e., $-2\rho < \gamma \le 1/L - 2\rho$)
  restores positivity of $\eta$ and makes both bounds of Theorem 3.1 hold unconditionally for
  $\rho < 0$ as well, as proved in `Papers.arxiv_2302_04099.aeg_convergence` and
  `Papers.arxiv_2302_04099.aeg_convergence_fbResidual` (`Papers/arxiv_2302_04099/AEG.lean`).

## 2. Minor Proof-Display Notes (Non-Statement)

The following minor typographical slips in intermediate displays do not affect the theorem
statements:
- In the proof of Lemma 3.1 (`main.tex`, lines 498 and 510), $G_\eta x^k$ is written for
  $\mathcal{G}_\eta x^k$, and combining `\eqref{eq:P_lowerbound}` with $\|\mathcal{G}_\eta x^{k-1}\| \le \|w^{k-1}\|$
  is cited as $\|\mathcal{G}_\eta x^k\| \le \|w^k\|$ (`\eqref{eq:P_lowerbound2}` itself has the
  intended index $x^{k-1}$ for $k \ge 1$).
- In the proof of Theorem 3.1 (`main.tex`, lines 706–707), $\mathcal{P}_0$ is copied from line 698
  with an extra factor of $1/2$ on $b_0(3\gamma + 2\rho)\|w^0\|^2$, while the final line 710 uses the
  accurate line-698 expression $b_0(3\gamma + 2\rho)\|w^0\|^2$ (and shifts $k \mapsto k + 1$) to
  obtain `\eqref{eq:AcEG_convergence}`.
- At $k = 0$ in Theorems 3.1 and 4.1, $w^{-1} = 2 w^0$ is an auxiliary initialization vector rather
  than a value of $(F + T)(x^{-1})$; in `AEG.lean` and `APEG.lean` we verify $\mathcal{P}_0 \ge \mathcal{P}_1$
  and $\hat{\mathcal{P}}_0 \ge \hat{\mathcal{P}}_1$ directly from the closed-form step-$0$ identities
  $\mathcal{P}_0 - \mathcal{P}_1 = b_0(2\gamma + \rho)\|w^0\|^2$ and
  $\hat{\mathcal{P}}_0 - \hat{\mathcal{P}}_1 = b_0(3\gamma + \rho)\|w^0\|^2$, and apply co-hypomonotonicity
  only for $k \ge 1$ where both $w^k \in (F + T)(x^k)$ and $w^{k-1} \in (F + T)(x^{k-1})$ hold.
