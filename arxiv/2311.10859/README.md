# A Quadratic Speedup in Finding Nash Equilibria of Quantum Zero-Sum Games

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Vasconcelos, Vlatakis-Gkaragkounis, Mertikopoulos, Piliouras, and Jordan,
*A Quadratic Speedup in Finding Nash Equilibria of Quantum Zero-Sum Games* (`arXiv:2311.10859v2`,
Quantum 9, 1737 (2025)).

## Source & Attribution

- **Title**: *A Quadratic Speedup in Finding Nash Equilibria of Quantum Zero-Sum Games*
- **Author(s)**: Francisca Vasconcelos, Emmanouil-Vasileios Vlatakis-Gkaragkounis, Panayotis Mertikopoulos, Georgios Piliouras, Michael I. Jordan
- **Copyright**: Copyright © 2023 Francisca Vasconcelos, Emmanouil-Vasileios Vlatakis-Gkaragkounis, Panayotis Mertikopoulos, Georgios Piliouras, Michael I. Jordan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.10859 (`arXiv:2311.10859v2`); DOI: https://doi.org/10.22331/q-2025-05-06-1737; Quantum 9, 1737 (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the [Formalization Notes](#formalization-notes) section are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** Conjecture 1 (`conj:mainconj`, `introduction.tex:148-151`) is formalized as the closed proposition `Papers.arxiv_2311_10859.OMMPLowerBoundConjecture` (nontrivial multi-qubit dimensions `n, m ≥ 1`, OMEG and OMMWU instantiations, and convergent step sizes `0 < η ≤ μ / (2 γ)`) in [`Algorithms.lean`](Papers/arxiv_2311_10859/Algorithms.lean); no proved theorem depends on it.

## Scope

- **Axiom profile**: Every theorem in this formalization (and in the reusable `PaperLib.InformationTheory.Quantum.Pinsker` prerequisite) is proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms and no megatheorems.
- **Coverage**: All compiled mathematical definitions, algorithms, lemmas, propositions, theorems, and corollaries of `arXiv:2311.10859v2` (Sections 1–4 and Appendices A–D) are formalized. Section 5 (`experiments.tex`, numerical simulations) and Section 6 (`conclusion.tex`, prose discussion) contain no mathematical theorems. Conjecture 1 (`conj:mainconj`, lower bound on OMMP iterations) is stated as the closed proposition `Papers.arxiv_2311_10859.OMMPLowerBoundConjecture`.
- **Formalization notes**: Four minor local sign and constant discrepancies in the compiled source are documented with counterexamples and repaired statements in [Formalization Notes](#formalization-notes); all downstream convergence and complexity theorems hold in full.

## Module Map

- [`Papers/arxiv_2311_10859/`](Papers/arxiv_2311_10859/): top-level umbrella re-exporting all submodules.
- [`Defs.lean`](Papers/arxiv_2311_10859/Defs.lean): `QubitIdx`, `spectraplex`, `jointSpectraplex`, `maximallyMixed`, `initJointState`, `QuantumZeroSumGame`, `payoffObservable`, `expectedPayoff`, superoperators `aliceSuperop`/`bobSuperop`, feedback gradients `aliceGrad`/`bobGrad`/`jointGrad`, Nash equilibria (`IsNashEquilibrium`, `IsAdditiveEpsNash`, `IsEpsNashEquilibrium`), VI solutions (`IsStrongVI`, `IsWeakVI`), `dualityGap`, `viError`, and product matrix norms (`jointInner`, `jointFrobNorm`, `jointSchattenOneNorm`, `jointOpNorm`).
- [`ConvexDuality.lean`](Papers/arxiv_2311_10859/ConvexDuality.lean): first-order optimality (`thm:firstopt`), Lipschitz-gradient smoothness (`def:smoothness-grad-definition`), Fenchel–Young inequality, Danskin's theorem (`lemma:danskin`), strong–smooth Fenchel duality (`lemma:convex_smooth`), additivity of strong convexity (`thm:sum_strong_convex`), joint norm algebra including Schatten 1–∞ Hölder inequality, and spectraplex convexity and compactness (`thm:convex`, `thm:compact`).
- [`BregmanMaps.lean`](Papers/arxiv_2311_10859/BregmanMaps.lean): `bregDiv`, three-point identity (`eq:3point`), `BregmanRegularizer`, mirror and proximal maps (`prop:mirproj`, `prop:proximalproj`, `prop:mirstep`, `prop:proximalprojapplied`), squared Frobenius norm regularizer `frobRegularizer` and orthogonal projection `orthProj` (`thm:breg_frob`), and negative von Neumann entropy regularizer `vnRegularizer` and logit map `logitMap` (`thm:breg_vn`, using `PaperLib.InformationTheory.Quantum.Pinsker`).
- [`GameProperties.lean`](Papers/arxiv_2311_10859/GameProperties.lean): symmetric/skew-symmetric trace orthogonality (`prop:trsym`), Wirtinger matrix derivative along Hermitian curves, `‖U‖ ≤ 1`, `viError = dualityGap`, `IsNashEquilibrium ↔ IsStrongVI`, linearity (`lemma:f_lin`), exact skew-symmetry and monotonicity (`lemma:monotone`), and strong vs. weak VI solutions (`thm:strong_weak` counterexample and repairs, `thm:weak_strong`).
- [`GradientBounds.lean`](Papers/arxiv_2311_10859/GradientBounds.lean): multi-qubit Pauli tensor basis decomposition of `aliceGrad`/`bobGrad`, Pauli proof of exact skew-symmetry, and sharp Frobenius `(F, F)` (`O(2^d)`) and Schatten `(∞, 1)` (`O(1)`) Lipschitz bounds (`lemma:lipschitz`).
- [`Algorithms.lean`](Papers/arxiv_2311_10859/Algorithms.lean): average iterates, Matrix Dual Averaging (`alg:mda`, `MDASequence`, PMDA, MMWU, and general `O_d(1/ε²)` regret/complexity bounds), Matrix Mirror Prox (`MMPSequence`, Matrix Extra-Gradient, MMWU with Advice), Optimistic Matrix Mirror Prox (`alg:SCMMP`, `OMMPSequence`, OMEG, OMMWU `alg:OMMWU`), and `OMMPLowerBoundConjecture` (`conj:mainconj`).
- [`Convergence.lean`](Papers/arxiv_2311_10859/Convergence.lean): proximal objective strong convexity (`prop:mom_conv`, `prop:joint_conv`), `(A_t)/(B_t)/(C_t)` error decomposition, main OMMP `O_d(1/ε)` rate and complexity (`thm:main-result`), MDA/MMWU `O_d(1/ε²)` complexity (`thm:mdarate`), Frobenius and von Neumann Bregman divergence bounds (with exact suprema and disproofs of local source discrepancies), OMMWU `O(d/ε)` complexity (`thm:main-result-entroy`), OMEG `O(2^d/ε)` complexity (`thm:main-result-l2`), and a concrete 1-qubit quantum matching pennies non-vacuity witness (`matchingPenniesGame`, `nonvacuity_witness`).

## Main Formalized Results

| Paper Reference | Description | Lean Declaration (`Papers.arxiv_2311_10859.*`) |
|---|---|---|
| Theorem (`thm:main-result`) | OMMP achieves `ε`-Nash in `O_d(1/ε)` iterations | `ommp_viError_le`, `ommp_iteration_complexity`, `ommp_iteration_complexity_ceil`, `ommp_isEpsNashEquilibrium` |
| Corollary (`thm:main-result-entroy`) | OMMWU computes `ε`-Nash in `O(d/ε)` iterations on `4^d` spectraplex | `ommw_viError_le`, `ommw_iteration_complexity`, `ommw_iteration_complexity_ceil`, `ommw_isEpsNashEquilibrium` |
| Corollary (`thm:main-result-l2`) | OMEG computes `ε`-Nash in `O(2^d/ε)` iterations on `4^d` spectraplex | `omeg_viError_le`, `omeg_iteration_complexity`, `omeg_iteration_complexity_ceil`, `omeg_isEpsNashEquilibrium` |
| Theorem (`thm:mdarate`) | MDA / MMWU computes `ε`-Nash in `O_d(1/ε²)` / `O(d/ε²)` iterations | `mda_viError_le`, `mda_iteration_complexity`, `mmwu_iteration_complexity`, `mmwu_isEpsNashEquilibrium` |
| Lemma (`lemma:monotone`) | Monotonicity (and exact skew-symmetry) of `F` | `QuantumZeroSumGame.jointInner_jointGrad_sub_eq_zero`, `QuantumZeroSumGame.jointGrad_monotone`, `QuantumZeroSumGame.trace_jointGrad_sub_mul_sub_eq_zero_pauli` |
| Lemma (`lemma:lipschitz`) | Frobenius `O(2^d)` and Schatten `(∞, 1)` `O(1)` Lipschitz bounds | `QuantumZeroSumGame.jointFrobNorm_jointGrad_sub_le_two_pow_qubit`, `QuantumZeroSumGame.jointOpNorm_jointGrad_sub_le_one` |
| Lemmas (`thm:breg_frob`, `thm:breg_vn`) | Frobenius and von Neumann Bregman divergences, mirror/proximal maps | `bregDiv_frobReg`, `frobReg_proxMap_iff_eq_orthProj`, `bregDiv_vnReg`, `vnReg_proxMap_iff_eq_logitMap` |
| Lemmas (`thm:strong_weak`, `thm:weak_strong`) | Strong ↔ weak VI equivalence (with counterexample/repair for `thm:strong_weak`) | `not_strong_implies_weak_of_monotone_maxVI`, `QuantumZeroSumGame.isWeakVI_of_isStrongVI`, `QuantumZeroSumGame.isStrongVI_of_isWeakVI` |
| Propositions (`prop:mom_conv`, `prop:joint_conv`) | `(μ/η)`-strong convexity of OMMP proximal objectives | `momObj_stronglyConvex`, `stateObj_stronglyConvex` |
| Section 4.6 | Frobenius and von Neumann Bregman bounds from `Φ₀` | `bregDiv_frobReg_initJointState_sSup_eq`, `bregDiv_vnReg_initJointState_sSup_eq` |
| Conjecture (`conj:mainconj`) | Tightness lower bound `Ω_d(1/ε)` for OMMP | `OMMPLowerBoundConjecture` |
| Non-vacuity witness | 1-qubit quantum matching pennies game with `‖U‖ = 1` | `matchingPenniesGame`, `matchingPenniesGame_opNorm`, `nonvacuity_witness` |

## Upstream Library Prerequisite

- `PaperLib.InformationTheory.Quantum.Pinsker`: quantum Pinsker's inequality `‖ρ - σ‖₁² / 2 ≤ Re S(ρ ‖ σ)` and 1-strong convexity of the negative von Neumann entropy with respect to the Schatten 1-norm, proved under standard Lean axioms.

## Formalization Notes

During formalization of Vasconcelos, Vlatakis-Gkaragkounis, Mertikopoulos, Piliouras, and Jordan,
*A Quadratic Speedup in Finding Nash Equilibria of Quantum Zero-Sum Games* (`arXiv:2311.10859v2`,
Quantum 9, 1737 (2025)), four minor local discrepancies were identified in the compiled LaTeX
source. Each discrepancy is locally repairable without affecting the main convergence and
iteration-complexity results; counterexamples and repaired theorems are formalized under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

1. **Strong-to-weak VI implication sign convention (`prelims.tex:153-155`,
   `proofs_prelims.tex:486-505`, `arXiv:2311.10859v2`)**:
   Lemma `thm:strong_weak` states that if $\mathcal{F}$ is monotone
   ($\langle \mathcal{F}(X) - \mathcal{F}(Y), X - Y \rangle \ge 0$), then every strong solution to
   the maximization variational inequality ($\langle \Psi - \Psi^*, \mathcal{F}(\Psi^*) \rangle \le 0$)
   is a weak solution ($\langle \Psi^* - \Psi, \mathcal{F}(\Psi) \rangle \ge 0$). For a general
   monotone operator this sign combination is false:
   `Papers.arxiv_2311_10859.not_strong_implies_weak_of_monotone_maxVI` exhibits an explicit
   monotone operator on the 1-qubit joint spectraplex with a strong maximization-VI solution that
   fails the weak maximization-VI inequality.
   - **Repairs**: the implication holds for anti-monotone operators in maximization-VI convention
     (`Papers.arxiv_2311_10859.isWeakVI_of_isStrongVI_of_antimonotone`), for monotone operators
     in minimization-VI convention
     (`Papers.arxiv_2311_10859.isWeakMinVI_of_isStrongMinVI_of_monotone`), and in particular for
     every finite-valued quantum zero-sum game feedback gradient
     (`Papers.arxiv_2311_10859.QuantumZeroSumGame.isWeakVI_of_isStrongVI`), since
     $\mathcal{F}$ is skew-symmetric ($\langle \mathcal{F}(X) - \mathcal{F}(Y), X - Y \rangle = 0$,
     `Papers.arxiv_2311_10859.QuantumZeroSumGame.jointInner_jointGrad_sub_eq_zero`), hence both
     monotone and anti-monotone.

2. **Frobenius maximum Bregman divergence from $\Phi_0$ (`convergence.tex:303-312`,
   `arXiv:2311.10859v2`)**:
   The proposition in Section 4.6 states
   $\max_{X \in \mathcal{C}} \mathcal{BD}_h(\Phi_0 \| X) = 2$ for the squared Frobenius norm
   regularizer $h(X) = \frac{1}{2}\|X\|_F^2$ and maximally mixed initialization
   $\Phi_0 = (\frac{1}{|\iota_A|} I_A, \frac{1}{|\iota_B|} I_B)$. In fact, for every
   $X = (\alpha, \beta) \in \mathcal{C}$,
   $\frac{1}{2}\|X - \Phi_0\|_F^2 = \frac{1}{2}(\|\alpha\|_F^2 - |\iota_A|^{-1} + \|\beta\|_F^2 - |\iota_B|^{-1}) \le 1 - \frac{1}{2|\iota_A|} - \frac{1}{2|\iota_B|} < 1 < 2$,
   with equality attained at pure states.
   - **Disproof & repairs**: `Papers.arxiv_2311_10859.bregDiv_frobReg_initJointState_sSup_eq`
     computes the exact supremum $1 - (2|\iota_A|)^{-1} - (2|\iota_B|)^{-1}$, and
     `Papers.arxiv_2311_10859.not_bregDiv_frobReg_initJointState_max_eq_two` proves it is strictly
     less than $1$ and not equal to $2$. The upper bound $\le 1 \le 2$
     (`Papers.arxiv_2311_10859.bregDiv_frobReg_initJointState_le`) holds, and the full pairwise
     Frobenius Bregman diameter $\sup_{X, Y \in \mathcal{C}} \mathcal{BD}_h(X \| Y)$ equals $2$
     when $|\iota_A|, |\iota_B| \ge 2$ (`Papers.arxiv_2311_10859.bregDiv_frobReg_sSup_eq_two`),
     preserving the $\mathcal{O}(2^d/\epsilon)$ OMEG complexity bound.

3. **Von Neumann Bregman divergence argument order and exact maximum (`convergence.tex:276, 280, 314`,
   `arXiv:2311.10859v2`)**:
   In `convergence.tex:276, 280`, the telescoping term from `convergence.tex:207, 216` is written
   with reversed arguments $\mathcal{BD}_h(\Phi_0 \| Z)$ instead of $\mathcal{BD}_h(Z \| \Phi_0)$,
   and `convergence.tex:314` gives the maximum for $d$-qubit players as $\log(4^d - 1)$. When the
   arguments are reversed, the quantum relative entropy $S(\Phi_0 \| Z)$ is $+\infty$ at every
   pure state whenever the Hilbert-space dimension is at least $2$
   (`Papers.arxiv_2311_10859.relativeEntropy_maximallyMixed_pure_eq_top`). With the correct
   telescoped order $\mathcal{BD}_h(Z \| \Phi_0)$, the exact supremum over $Z \in \mathcal{C}$ is
   $\log(|\iota_A| \cdot |\iota_B|)$ (`Papers.arxiv_2311_10859.bregDiv_vnReg_initJointState_sSup_eq`),
   which for $d$-qubit players equals $\log(4^d) = 2 d \log 2$
   (`Papers.arxiv_2311_10859.bregDiv_vnReg_initJointState_le_qubit`) and is strictly greater than
   $\log(4^d - 1)$ for $d \ge 1$
   (`Papers.arxiv_2311_10859.bregDiv_vnReg_initJointState_pure_gt_log_sub_one`). All downstream
   $\mathcal{O}(d/\epsilon)$ OMMWU iteration-complexity bounds remain valid.

4. **Sign conventions in intermediate proximal and error displays (`prelims.tex:412, 421-424,
   432-435, 627`, `introduction.tex:91`, `convergence.tex:31-40, 59, 95`, `arXiv:2311.10859v2`)**:
   The mirror/proximal step formulas in `prelims.tex:412, 421-424, 432-435` and `convergence.tex:59, 95`
   write $\arg\min \{\langle D, Z - P \rangle + \eta^{-1}\mathcal{BD}_h(Z \| P)\}$, while
   `alg:SCMMP` (`prelims.tex:627`) and `alg:OMMWU` (`introduction.tex:91`) write
   $\arg\min \{\langle Y, C - X \rangle - \eta^{-1}\mathcal{BD}_h(C \| X)\}$. Both differ in sign
   from the maximization proximal update $\arg\min \{-\langle D, Z - P \rangle + \eta^{-1}\mathcal{BD}_h(Z \| P)\}$
   that yields the paper's stated closed-form updates $\mathrm{Orth}\Pi(X + \eta Y)$
   (`thm:breg_frob`, `proofs_prelims.tex:196`) and $\Lambda(\log X + \eta Y)$ (`thm:breg_vn`,
   `alg:OMMWU`, `proofs_prelims.tex:286`). Likewise, `convergence.tex:31-40` writes
   $\langle \mathcal{F}(Z), \overline{\Psi}_T - Z \rangle$ instead of the nonnegative merit
   function $\sup_{Z \in \mathcal{C}} \langle Z - \overline{\Psi}_T, \mathcal{F}(Z) \rangle$
   defined in `prelims.tex:183`.
   - **Disproofs & repairs**: `Papers.arxiv_2311_10859.not_orthProj_minimizes_pos_prox_obj`
     proves on `jointSpectraplex (Fin 2) (Fin 2)` that `orthProj (X + Y)` minimizes neither the
     positive-sign proximal objective of `prelims.tex:421` nor the negated-divergence objective of
     `alg:SCMMP`/`alg:OMMWU`, and `Papers.arxiv_2311_10859.exists_nash_reversed_viError_pos`
     exhibits a 1-qubit game and exact Nash equilibrium $\Psi^*$ (`viError Ψ* = 0`) where the
     reversed-sign supremum $\sup_{Z \in \mathcal{C}} \langle \mathcal{F}(Z), \Psi^* - Z \rangle$
     is strictly positive. Formalizing the maximization proximal map (`IsProxMapPoint`) and
     nonnegative merit function (`viError`) aligns all definitions, closed-form updates, and
     convergence proofs.
