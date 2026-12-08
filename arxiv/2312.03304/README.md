# Formalization of `arXiv:2312.03304`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Recurrent Neural Network ODE Output for Classification Problems Follows the Replicator Dynamics* by Julian Barreiro-Gomez and Jorge I. Poveda.

## Formalization Notes

The notes below record statement discrepancies and domain clarifications encountered while formalizing `lcsys.tex` (`arXiv:2312.03304v2`).

### 1. Vector-Valued Softmax Output Layer vs. Coordinatewise Scalar Layers (Definition 1, Eq. (1), vs. Theorem 1, Eq. (17))

- **Source location**: `lcsys.tex:65-79` (Definition 1, Eq. (1)), `lcsys.tex:286` (Theorem 1), and `lcsys.tex:325, 333-335` (Eq. (17) in the proof of Theorem 1).
- **Note**: Definition 1 defines a layer set $\mathbb{L}^\sigma_{[d_{\mathrm{in}}, d_{\mathrm{out}}]}$ via a scalar map $\sigma : \mathbb{R} \to \mathbb{R}$ applied coordinatewise: $\phi_j(x) = \sigma(b_j + \sum_{\ell=1}^{d_{\mathrm{in}}} W_{j\ell} x_\ell)$. Theorem 1 (`lcsys.tex:286`) writes $\phi^{\mathrm{out}} \in \mathbb{L}^\sigma_{[d_L, N]}$, whereas the proof (`lcsys.tex:325, 333-335`, Eq. (17)) explicitly takes $\phi^{\mathrm{out}}(a) = \mathrm{softmax}(W_y a + b_y)$, which couples all $N$ coordinates through the partition function $\sum_{j=1}^N e^{z_j}$.
- **Formalization & Counterexample**: While binary softmax ($N = 2$) can be written as a coordinatewise logistic sigmoid applied to pairwise differences (`Finset.softmax_fin_two_eq_coordwise_sigmoid`), for $N = 3$ no scalar activation $\sigma : \mathbb{R} \to \mathbb{R}$ and affine map $(W, b)$ can represent $\mathrm{softmax}$ coordinatewise (`Papers.arxiv_2312_03304.errata_softmax_not_scalar_layer_fin3`, proved in [`Examples.lean`](Papers/arxiv_2312_03304/Examples.lean)). In [`RecurrentODE.lean`](Papers/arxiv_2312_03304/RecurrentODE.lean) and [`MainTheorem.lean`](Papers/arxiv_2312_03304/MainTheorem.lean), the output readout is formalized directly as `softmaxOutputLayer wY bY a := Finset.univ.softmax (wY *ᵥ a + bY)` for any finite nonempty label set `Fin N` (`[NeZero N]`).

### 2. Square Dimension (`d_L = N`) and Hidden-State Dependence of `C(t)` in Theorem 1, Item 3 (Eq. (20))

- **Source location**: `lcsys.tex:311-320` (Theorem 1, Item 3) and `lcsys.tex:380-405` (Eq. (20) in the proof of Theorem 1).
- **Note**:
  1. Theorem 1(3) assumes that the output matrix $W_y \in \mathbb{R}^{N \times d_L}$ is invertible without explicitly stating $d_L = N$ (compare Section 4.2, `lcsys.tex:469`, where $d_L = 784 \neq 10 = N$).
  2. Eq. (20) (`lcsys.tex:401`) writes the time-varying payoff vector $f(y(t), t) = W_y \tilde{\xi}^\theta\bigl(W_y^{-1}(\ln(y(t)) + \mathbf{1}_N C(t) - b_y)\bigr)$, where $C(t) := \ln\bigl(\sum_{k=1}^N e^{z_k(t)}\bigr)$ is the log-partition function of the pre-softmax logit trajectory $z(t) = W_y a(t) + b_y$ (Eq. (16)). Because $\mathrm{softmax}$ is invariant under constant shifts (`Finset.softmax_add_const`), $C(t)$ is a function of the hidden trajectory $a(t)$ rather than of $y(t)$ alone.
- **Formalization & Counterexample**: [`Examples.lean`](Papers/arxiv_2312_03304/Examples.lean) (`errata_logPartition_not_determined_by_output`) exhibits two distinct hidden states $a_1 = (0, 0)$ and $a_2 = (1, 1)$ under $W_y = I_2$, $b_y = 0$ that produce the identical softmax output $(1/2, 1/2)$ while having distinct log-partition values $\log 2 \neq 1 + \log 2$. In [`MainTheorem.lean`](Papers/arxiv_2312_03304/MainTheorem.lean), `theorem_one_part_three` explicitly includes `hDim : arch.widths 0 = N` and `hwY : IsUnit wY`, and defines `C := logPartitionTraj wY p.bY aN` along the hidden trajectory `a(t)`.

### 3. Minor Typographical Notes in `lcsys.tex`

- **Source location**: `lcsys.tex:305` (Eq. (14a)), `lcsys.tex:344` (unnumbered display in the proof of Theorem 1), and `lcsys.tex:468-469` (Section 4.2).
- **Notes**:
  1. Eq. (14a) (`lcsys.tex:305`) writes $a^{\langle t \rangle}$ on the right-hand side of the continuous-time ODE $\dot{a}(t) = \tilde{\xi}^\theta(a(t))$, whereas Eq. (8a) and the unnumbered `align*` display in the proof (`lcsys.tex:371`) write $a(t)$.
  2. Line 344 prints $\omega_z(t)$ in the denominator instead of $\omega_k(t)$.
  3. Section 4.2 (`lcsys.tex:469`) prints $\phi_{\mathrm{out}} : \mathbb{R}^{7840} \to [0, 1]^{10}$, whereas $a(t) \in \mathbb{R}^{784}$ and $d_L = 784$ (`lcsys.tex:468`).

## Source & Attribution

- **Title**: *Recurrent Neural Network ODE Output for Classification Problems Follows the Replicator Dynamics*
- **Author(s)**: Julian Barreiro-Gomez, Jorge I. Poveda
- **Copyright**: Copyright © 2023 Julian Barreiro-Gomez, Jorge I. Poveda (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.03304 (`arXiv:2312.03304v2`, submitted 2023-12-06); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Formalization License**: Apache License 2.0 (`Apache-2.0`, see [`formalization.yaml`](formalization.yaml)), covering this Lean 4 formalization authored by Google DeepMind.
- **Disclaimer of Warranties**: Both the source material and this adapted formalization are provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from `arXiv:2312.03304v2` (`lcsys.tex`), translating and formalizing the mathematical definitions, assumptions, theorems, and remarks in Lean 4 using only standard Lean axioms (with statement clarifications documented in `## Formalization Notes`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes all mathematical definitions, assumptions, remarks, and theorems in Sections 2 and 3 of `lcsys.tex` (`arXiv:2312.03304v2`), together with the architectural instantiations of Section 4 (`Experiment 1` and `MNIST`) and a concrete non-degenerate witness jointly inhabiting all hypotheses of Theorem 1. Empirical simulation plots in Section 4 (`Figs_2/...`, absent from the arXiv TeX archive) are numerical illustrations rather than mathematical theorems and are not formalized.

## Module Structure

- [`Papers/arxiv_2312_03304/`](Papers/arxiv_2312_03304/): Root export module importing all paper components.
- [`Papers/arxiv_2312_03304/Networks.lean`](Papers/arxiv_2312_03304/Networks.lean): Affine-activation layer sets (`layerSet`, Definition 1, Eq. (1)), feedforward architectures and trainable parameter families (`FeedforwardArch`, `FeedforwardParams`, `feedforwardFamily`, Definition 2, Eqs. (2)–(3)), recursive prefix evaluation (Remark 2, Eqs. (4a)–(4c)), bridge to `TauCeti.Neuromanifold.MLPSpec`, and global Lipschitz propagation.
- [`Papers/arxiv_2312_03304/RecurrentODE.lean`](Papers/arxiv_2312_03304/RecurrentODE.lean): Class I and Class II recurrent neural networks (`ClassIRNNParams`, `ClassIIRNNParams`, Definitions 3–4, Eqs. (5)–(6)), embedding of Class I into Class II, Lipschitz regularity (`ClassIIRNNParams.IsRegular`, Assumption 1), Euler vector field (`ClassIIRNNParams.eulerVectorField`, Eq. (7)), existence and uniqueness of global solutions to the RNN ODE (`ClassIIRNNParams.globalODESolution`, Eq. (8)), and the multi-step cross-entropy classification loss (`classificationCrossEntropyLoss`, Section 2.3).
- [`Papers/arxiv_2312_03304/MainTheorem.lean`](Papers/arxiv_2312_03304/MainTheorem.lean): Theorem 1 (Items 1, 2, and 3; `theorem_one_part_one`, `theorem_one_part_two`, `theorem_one_part_two_canonical`, `theorem_one_part_three`), autonomous reduction corollary (`theorem_one_part_three_autonomous`), integral-equation formulation (`remark_three_integral_solution`, Remark 3), and coupled log-partition feedback ODE (`remark_four_logPartition_ode`, Remark 4).
- [`Papers/arxiv_2312_03304/Examples.lean`](Papers/arxiv_2312_03304/Examples.lean): Concrete non-degenerate joint witness for Theorem 1 (`twoClassSampleRNN`, `exists_joint_theorem_one_witness`), Section 4 architectural instantiations (`experiment_one_three_label_architecture`, `mnist_ten_label_architecture`), and formal counterexamples supporting `## Formalization Notes`.
