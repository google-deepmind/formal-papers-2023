# Sums of Frames from the Weyl--Heisenberg Group and Applications to Frame Algorithm (`arXiv:2306.09493v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Divya Jindal, Jyoti, and Lalit Kumar
Vashisht, *Sums of Frames from the Weyl--Heisenberg Group and Applications to Frame Algorithm*,
`arXiv:2306.09493v2`, including a verified disproof of Theorem 3.1 (`LKVashisht.tex:139-170`) for
`k ≥ 3` (`Papers.arxiv_2306_09493.WeylHeisenberg.theorem_sfn_finThree_counterexample`; see
`## Formalization Notes`).

## Formalization Notes

The notes below record verified statement discrepancies and arithmetic notes encountered while
formalizing `LKVashisht.tex` (`arXiv:2306.09493v2`), along with
their compiling Lean 4 counterexamples and amended statements (all paper declarations live in
`Papers.arxiv_2306_09493.WeylHeisenberg`).

### 1. Section 3, Theorem 3.1 (`LKVashisht.tex:139–170`): Single-index condition for $k \ge 3$

- **Source statement (`arXiv:2306.09493v2`)**: Given $k$ Weyl--Heisenberg frames
  $\{\phi_{m,n,l}^{(i)^{P,Q}}\}$ with bounds $(A_i, B_i)$ and nonzero scalars $c_1, \dots, c_k$,
  assuming for a single index $j \in \{1, \dots, k\}$ that
  $|c_j| A_j + \sum_{i \neq j} |c_i^2 / c_j| A_i > 2 \sqrt{B_j} \sum_{i \neq j} |c_i| \sqrt{B_i}$,
  the linear combination $\{\sum_{i=1}^k c_i \phi_{m,n,l}^{(i)^{P,Q}}\}$ is a frame with lower
  bound $\sum_{i=1}^k |c_i|^2 A_i - 2 \sum_{i \neq j} |c_j c_i| \sqrt{B_j B_i}$.
- **Note**: In equation (3.2) (`LKVashisht.tex:155–157`), expanding
  $\bigl(|a_j| - \sum_{i \neq j} |a_i|\bigr)^2$ yields
  $\sum_{i=1}^k |a_i|^2 - 2 \sum_{i \neq j} |a_j| |a_i| + 2 \sum_{i \neq j} \sum_{s \neq i, j} |a_i| |a_s|$,
  whereas the actual norm square $\bigl|\sum_{i=1}^k a_i\bigr|^2$ has signed real inner products
  $\mathrm{Re}(a_i \overline{a_s})$ among indices $i, s \neq j$ rather than $+|a_i||a_s|$. Equivalently,
  $|z_1 + z_2| \ge ||z_1| - |z_2||$ gives $|z_1 + z_2|^2 \ge (|z_1| - |z_2|)^2$, which matches the
  expansion only when $k \le 2$ (where no pairs $i \neq s$ outside $\{j\}$ exist) or when one drops
  all $\sum_{i \neq j} |a_i|^2$ terms and uses $|a_j|^2 - 2 |a_j| \sum_{i \neq j} |a_i|$ directly.
  For $k \ge 3$, destructive interference between two indices $i, s \neq j$ can make the linear
  combination vanish identically even when the single-index inequality holds with large margin.
- **Lean counterexample**: `Papers.arxiv_2306_09493.WeylHeisenberg.theorem_sfn_finThree_counterexample`
  (`Papers/arxiv_2306_09493/SumOfFrames.lean`, plus its finite-dimensional core
  `Papers.arxiv_2306_09493.WeylHeisenberg.exists_counterexample_sum_smul_finThree`
  in `Papers/arxiv_2306_09493/HilbertFrameSums.lean`) disproves the literal general-$k$ claim for
  $k \ge 3$ under standard Lean axioms. It constructs three genuine
  $L^2(\mathbb{R})$ Weyl--Heisenberg frames at $P = 1 \neq 0$, $Q = 0$, $N = 1$, $q_0 = 1$,
  $p_0 = \pi$ ($|p_0 q_0| = \pi < 2\pi$) with nonzero windows $\phi^{(1)} = 2^{-1/2}\mathbf{1}_{(0,1]}$,
  $\phi^{(2)} = 10 \phi^{(1)}$, $\phi^{(3)} = -11 \phi^{(1)}$, tight bounds $(1, 1)$, $(100, 100)$,
  $(121, 121)$, weights $c_1 = c_2 = c_3 = 1$, and $j = 1$. Condition (3.1) holds
  ($222 > 42$), yet $\sum_{i=1}^3 c_i \phi_{m,n}^{(i)} = 0$ identically, which is not a frame for
  any positive lower bound.
- **Amended statements**:
  1. `WeylHeisenberg.theorem_sfn_le_two`: exact statement of Theorem 3.1 for $k \le 2$ (covering
     all applications in the paper, which use $k = 2$).
  2. `WeylHeisenberg.theorem_sfn_repaired`: general-$k$ theorem subtracting all off-diagonal pairs
     $\sum_{i=1}^k \sum_{m \neq i} |c_i c_m| \sqrt{B_i B_m}$.
  3. `WeylHeisenberg.theorem_sfn_dominant`: general-$k$ single-index dominant-term criterion
     $|c_j| A_j > 2 \sqrt{B_j} \sum_{i \neq j} |c_i| \sqrt{B_i}$ with lower bound
     $|c_j|^2 A_j - 2 \sum_{i \neq j} |c_j c_i| \sqrt{B_j B_i}$.
  These amended statements are proved and jointly inhabited on genuine
  $L^2(\mathbb{R}, \mathbb{C})$ frames (`WeylHeisenberg.witness_sfn_le_two`).
- **Downstream results not formalized**: None. (All subsequent two-frame examples and applications
  in Sections 3–4 use $k = 2$, which holds unconditionally via `WeylHeisenberg.theorem_sfn_le_two`.)

### 2. Section 3, Theorem 3.6 (`LKVashisht.tex:349–396`): Nonnegativity of adjoint lower bounds

- **Source statement (`arXiv:2306.09493v2`)**: Section 2 (line 93) defines an operator $V$ to be
  bounded below by a real constant $M_o \in \mathbb{R}$ if $\|V f\| \ge M_o \|f\|$ for all $f$,
  without restricting $M_o \ge 0$. Theorem 3.6 assumes $\Theta_1^*, \Theta_2^*$ are bounded below
  by $m_1, m_2$ and $A_1 m_1^2 + A_2 m_2^2 > 2\sqrt{B_1 B_2}\|\Theta_1\|\|\Theta_2\|$.
- **Note**: Line 392 squares $\| \Theta_i^* f \| \ge m_i \|f\|$ to conclude
  $\|\Theta_i^* f\|^2 \ge m_i^2 \|f\|^2$, which requires $m_i \ge 0$: any operator satisfies
  $\|\Theta_1^* f\| \ge m_1 \|f\|$ for arbitrarily large negative $m_1 < 0$ even when
  $\Theta_1 = 0$.
- **Lean counterexample**: `WeylHeisenberg.theorem_operator_neg_counterexample`
  (`Papers/arxiv_2306_09493/SumOfFrames.lean`, together with
  `WeylHeisenberg.exists_neg_lower_bound_witness_map_add_map` in
  `Papers/arxiv_2306_09493/HilbertFrameSums.lean`) constructs a genuine $L^2(\mathbb{R})$
  Weyl--Heisenberg Parseval frame at $P = 1 \neq 0$, $Q = 0$, $N = 1$, $q_0 = 1$, $p_0 = \pi$
  ($|p_0 q_0| = \pi < 2\pi$) with nonzero window $2^{-1/2}\mathbf{1}_{(0,1]}$, $\Theta_1 = 0$,
  $\Theta_2 = I$, $m_1 = -2 < 0$, and $m_2 = 1$: all hypotheses without $m_1 \ge 0$ hold
  ($5 > 0$), yet the claimed lower frame bound $5$ exceeds the upper frame bound $1$.
- **Formalized statement**: `WeylHeisenberg.theorem_operator` (`Papers/arxiv_2306_09493/SumOfFrames.lean`)
  includes $0 \le m_1$ and $0 \le m_2$ explicitly.

### 3. Section 3, Examples 3.3, 3.5, 3.8, and 3.10

In the four concrete $L^2(\mathbb{R})$ examples of Section 3 (`Papers/arxiv_2306_09493/WeylExamples.lean`),
routine algebraic typos in the piecewise window definitions shift the Walnut periodization sums:

1. **Example 3.3 (`LKVashisht.tex:184–235`)**:
   - For $\phi(x) = \sqrt{2x}$ on $(0, 1]$ and $\sqrt{4x + 2}$ on $(1, 2]$,
     $G_0(x) = |\phi(x)|^2 + |\phi(x + 1)|^2 = 2x + (4(x + 1) + 2) = 6x + 6$ on $(0, 1]$ rather
     than $6x + 2$, giving sharp frame bounds $(12, 24)$ (`isHilbertFrame_exFinitePhi1`) rather
     than $(4, 16)$ (disproved on $\mathbf{1}_{(3/2, 2]}$ in
     `not_isHilbertFrame_exFinitePhi1_four_sixteen`). Replacing $\sqrt{4x + 2}$ by $\sqrt{4x - 2}$
     on $(1, 2]$ restores $G_0(x) = 6x + 2$ and bounds $(4, 16)$
     (`isHilbertFrame_exFinitePhi1Repaired`).
   - For $\psi(x)$ on $(0, 1/2]$ and $(1/2, 1]$ (printed with an overlapping typo $x \in (0, 1]$ at
     `LKVashisht.tex:223`), $G_0(x) = 4x^2 + 16(1/2 - x)^2 = 20(x - 2/5)^2 + 4/5$ attains minimum $4/5 < 1$ at
     $x = 2/5$, giving sharp frame bounds $(4/5, 4)$ (`isHilbertFrame_exFinitePhi2`) rather than
     $(1, 4)$ (disproved on $\mathbf{1}_{(7/20, 9/20]}$ in
     `not_isHilbertFrame_exFinitePhi2_one_four`). With $(12, 24)$ and $(4/5, 4)$ and the paper's
     weights $c_1 = -1/2000, c_2 = 1/20$, Theorem 3.1 still applies cleanly
     (`isHilbertFrame_exFinite_sum`).
2. **Example 3.5 (`LKVashisht.tex:266–346`)**:
   - $\varphi_1(x) = x - 1$ on $(0, 1]$ and $1 - x$ on $(1, 2]$ satisfies
     $G_0(x) = (x - 1)^2 + x^2 = 2(x - 1/2)^2 + 1/2 \in [1/2, 1]$, giving sharp bounds $(1, 2)$
     (`isHilbertFrame_exDualVarphi1`) rather than $2$-tightness
     (`not_isTightFrame_exDualVarphi1_two`). Likewise $\varphi_2(x) = x/2$ on $(0, 1]$ and
     $\frac{1}{2}\sqrt{3 - x}$ on $(1, 2]$ gives $G_0(x) = (x^2 - x + 2)/4 \in [7/16, 1/2]$ and
     sharp bounds $(7/8, 1)$ (`isHilbertFrame_exDualVarphi2`) rather than a Parseval frame
     (`not_isParsevalFrame_exDualVarphi2`). Replacing the linear branches by $\sqrt{1 - x}$,
     $\sqrt{x - 1}$, and $\frac{1}{2}\sqrt{x}$ restores $2$-tightness and Parseval $1$-tightness
     (`isTightFrame_exDualVarphi1Repaired`, `isParsevalFrame_exDualVarphi2Repaired`,
     `isTightFrame_exDual_combined`).
   - In addition, `LKVashisht.tex:326` partitions $\mathbb{Z}^2$ into $\{m, n < 0\}$ and $\{m, n \ge 0\}$,
     omitting the mixed-sign quadrants $\{m < 0, n \ge 0\}$ and $\{m \ge 0, n < 0\}$
     (`not_isDualFrame_exDualPsiOmitted` disproves duality when the mixed-sign quadrants are
     omitted). Extending the complement of $\{m < 0 \wedge n < 0\}$ across all remaining pairs in
     $\mathbb{Z}^2$ yields a genuine dual pair (`isDualFrame_exDualPhi_exDualPsi`) with bounds
     $(1/3, 7/3)$, $(1, 5)$, and sum bounds $(10/3, 28/3)$ (`isHilbertFrame_exDual_add`).
3. **Examples 3.8 and 3.10 (`LKVashisht.tex:401–423`, `LKVashisht.tex:466–480`)**:
   - $\psi(x) = \sqrt{2}x$ on $(0, 1]$ and $\sqrt{2}x - 2\sqrt{2}$ on $(1, 2]$ satisfies
     $G_0(x) = 2x^2 + 2(x - 1)^2 = 4(x - 1/2)^2 + 1 \in [1, 2]$, giving sharp bounds $(2, 4)$
     (`isHilbertFrame_exOperPsi`) rather than $4$-tightness (`not_isTightFrame_exOperPsi_four`).
   - Using the true bounds $(12, 24)$ and $(2, 4)$, the printed parameters $\Theta_1 = \frac{1}{4}I$
     in Example 3.8 ($11/4 < 2\sqrt{6}$, `not_cond_operexa1_actual_bounds`) and $\beta_{m,n} = 3(-1)^n$
     in Example 3.10 ($21 < 12\sqrt{6}$, `not_cond_bddexa_actual_bounds`) do not satisfy the
     sufficient inequalities; rescaling to $\Theta_1 = \frac{1}{16}I$
     (`isHilbertFrame_exOper_repaired_sum`) and $\beta'_{m,n} = 6(-1)^n$
     (`isHilbertFrame_bddexa_repaired`) restores both examples on the exact window functions, while
     `isHilbertFrame_bddexa_abstract` verifies the printed $(13, 64)$ bound for any $(4, 16)$ and
     $(4, 4)$ frames.

### 4. Section 4, Example 4.2 (`LKVashisht.tex:505–530`)

- **Source statement (`arXiv:2306.09493v2`)**: Claims $\mathcal{F}_2 = \{(0, 3), (\sqrt{3}, 0), (\sqrt{3}, 0)\} \subset \mathbb{C}^2$
  is a $9$-tight frame.
- **Note**: For $x = (x_0, x_1) \in \mathbb{C}^2$,
  $\sum_{k=1}^3 |\langle x, g_k \rangle|^2 = 9|x_1|^2 + 3|x_0|^2 + 3|x_0|^2 = 6|x_0|^2 + 9|x_1|^2$,
  so $\mathcal{F}_2$ has sharp bounds $(6, 9)$ rather than $(9, 9)$.
- **Lean counterexample & repairs (`Papers/arxiv_2306_09493/FrameAlgorithm.lean`)**:
  - `WeylHeisenberg.not_isTight_exfalG_nine` disproves $9$-tightness on $(1, 0) \in \mathbb{C}^2$.
  - `WeylHeisenberg.hasBounds_exfalG`, `WeylHeisenberg.hasBounds_exfal_sum`, and
    `WeylHeisenberg.frameWidth_exfal_sum_lt` prove that with the unmodified vectors $\mathcal{F}_2$
    and $(A_2, B_2) = (6, 9)$, $\mathcal{F}_{\Sigma}$ still forms a frame with bounds
    $(57604, 180032)$ and width $122428 / 237636 < 3/5$.
  - `WeylHeisenberg.isTight_exfalGRepaired`, `WeylHeisenberg.hasBounds_exfal_sum_repaired`, and
    `WeylHeisenberg.frameWidth_exfal_sum_repaired_lt` show that replacing $(\sqrt{3}, 0)$ with
    $(\sqrt{6}, 0)$ in the second slot gives a $9$-tight frame and recovers the exact bounds
    $(87604, 180032)$ and width $92428 / 267636 < 3/5$.

## Source & Attribution

- **Title**: Sums of Frames from the Weyl--Heisenberg Group and Applications to Frame Algorithm
- **Authors**: Divya Jindal, Jyoti, and Lalit Kumar Vashisht (Department of Mathematics, University
  of Delhi, Delhi-110007, India)
- **Copyright**: Copyright © 2023 Divya Jindal, Jyoti, and Lalit Kumar Vashisht (retained under the
  Creative Commons Attribution 4.0 International license)
- **Source**: [https://arxiv.org/abs/2306.09493](https://arxiv.org/abs/2306.09493)
  (`arXiv:2306.09493v2`; also published in *Advances in Pure and Applied Mathematics* 2026,
  DOI: `10.21494/ISTE.OP.2026.1441`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  canonical URL [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/),
  legal code [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original paper is licensed under `CC BY 4.0` without warranties
  of any kind (see Section 5 of `CC BY 4.0` at
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2306_09493/` and
  `Papers/arxiv_2306_09493/*.lean`) together with `README.md` are an AI-generated
  formalization adapted from the source preprint `arXiv:2306.09493v2` (`LKVashisht.tex`),
  translating mathematical definitions, theorems, proofs, and examples into machine-checked Lean 4
  code and documenting statement discrepancies with verified counterexamples and repairs. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes the definitions, sound theorems (including cited textbook prerequisites
  Theorem 1.1, Theorem 3.2, and Theorem 4.1 from Christensen's *An Introduction to Frames and Riesz
  Bases* in `PaperLib`), repaired variants, counterexamples, and all worked examples across
  Sections 1–4 of `LKVashisht.tex` (`arXiv:2306.09493v2`).
  Theorem 3.1 is disproved for $k \ge 3$ and proved in $k \le 2$, dominant-index,
  and all-pairs amended forms. Section 5 (*Discussion and Conclusion*) is narrative prose
  summarizing Sections 3–4 and contains no new mathematical statements. Figures `Finite.png` and
  `Dual.png` referenced in Examples 4.2–4.3 are absent from the arXiv source tarball and serve as
  empirical convergence plots illustrating the geometric decay rates verified in
  `WeylHeisenberg.pow_frameWidth_exfal_sum_lt`,
  `WeylHeisenberg.pow_frameWidth_exfal_sum_repaired_lt`, and
  `WeylHeisenberg.pow_frameWidth_dualex_sum_lt`.

## Mathematical Overview & Section-to-Module Mapping

All paper-specific declarations live inside `namespace Papers.arxiv_2306_09493.WeylHeisenberg`
(abbreviated `WeylHeisenberg.*` below).

| Paper Section & Item (`LKVashisht.tex`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Sec. 1, Thm. 1.1 (Tight-frame reconstruction, Christensen Cor. 5.1.7) | `PaperLib/Analysis/InnerProductSpace/FrameAlgorithm.lean`, `Papers/arxiv_2306_09493/SumOfFrames.lean` | `InnerProductSpace.IsTightFrame.hasSum_inner_smul`, `WeylHeisenberg.IsTightFrame.wh_reconstruction` |
| Sec. 2, Weyl--Heisenberg group $\mathcal{W} = \mathbb{R}^2 \rtimes_\psi \mathbb{R}$ & unitary representation $\sigma^{P,Q}$ | `Papers/arxiv_2306_09493/WeylHeisenberg.lean` | `WeylHeisenberg.WeylHeisenbergGroup`, `WeylHeisenbergGroup.psi`, `WeylHeisenbergGroup.mulEquivTauCeti`, `WeylHeisenberg.weylRepFun`, `WeylHeisenberg.weylRepₗᵢ`, `WeylHeisenberg.weylRep` |
| Sec. 2.1, Discrete subset $\mathcal{W}_{q_0^{(l)}, p_0^{(l)}}$, frame family $\{\phi_{m,n,l}^{P,Q}\}$, & dual equation (2.1) | `Papers/arxiv_2306_09493/WeylHeisenberg.lean` | `WeylHeisenberg.weylDiscreteElt`, `WeylHeisenberg.weylDiscreteSet`, `WeylHeisenberg.whAtom`, `WeylHeisenberg.whFamily`, `WeylHeisenberg.isHilbertFrame_whAtom_iff_gabor_abs`, `WeylHeisenberg.isHilbertFrame_whFamily_iff`, `WeylHeisenberg.IsDualFrame`, `WeylHeisenberg.isDualFrame_comm` |
| Sec. 3, Thm. 3.1: Finite linear combination of Weyl--Heisenberg frames | `Papers/arxiv_2306_09493/HilbertFrameSums.lean`, `Papers/arxiv_2306_09493/SumOfFrames.lean` | `WeylHeisenberg.isHilbertFrame_sum_smul*`, `WeylHeisenberg.theorem_sfn_le_two`, `WeylHeisenberg.theorem_sfn_repaired`, `WeylHeisenberg.theorem_sfn_dominant`, `WeylHeisenberg.theorem_sfn_finThree_counterexample`, `WeylHeisenberg.exists_counterexample_sum_smul_finThree`, `WeylHeisenberg.witness_sfn_le_two` |
| Sec. 3, Thm. 3.2 (Christensen Thm. 11.4.2): Walnut diagonal-dominance Gabor frame criterion | `PaperLib/Analysis/Gabor/WalnutCriterion.lean`, `Papers/arxiv_2306_09493/SumOfFrames.lean` | `Gabor.walnutCoeff`, `Gabor.walnutLower`, `Gabor.walnutUpper`, `Gabor.isHilbertFrame_gaborSystemLp_of_walnut`, `WeylHeisenberg.isHilbertFrame_whAtom_of_walnut`, `WeylHeisenberg.isHilbertFrame_whAtom_of_walnut_Ioc` |
| Sec. 3, Ex. 3.3: Two-window $L^2(\mathbb{R})$ sum | `Papers/arxiv_2306_09493/WeylExamples.lean` | `WeylHeisenberg.isHilbertFrame_exFinitePhi1`, `WeylHeisenberg.not_isHilbertFrame_exFinitePhi1_four_sixteen`, `WeylHeisenberg.isHilbertFrame_exFinitePhi1Repaired`, `WeylHeisenberg.isHilbertFrame_exFinitePhi2`, `WeylHeisenberg.not_isHilbertFrame_exFinitePhi2_one_four`, `WeylHeisenberg.isHilbertFrame_exFinite_sum` |
| Sec. 3, Thm. 3.4: Sum of a Weyl--Heisenberg frame and its dual | `Papers/arxiv_2306_09493/HilbertFrameSums.lean`, `Papers/arxiv_2306_09493/SumOfFrames.lean` | `WeylHeisenberg.isHilbertFrame_add_of_hasSum_dual`, `WeylHeisenberg.isHilbertFrame_add_of_isDualFrame`, `WeylHeisenberg.theorem_dual`, `WeylHeisenberg.witness_dual` |
| Sec. 3, Ex. 3.5: Two-generator $L^2(\mathbb{R})$ dual pair and sum | `Papers/arxiv_2306_09493/WeylExamples.lean` | `WeylHeisenberg.isHilbertFrame_exDualVarphi1`, `WeylHeisenberg.not_isTightFrame_exDualVarphi1_two`, `WeylHeisenberg.isHilbertFrame_exDualVarphi2`, `WeylHeisenberg.not_isParsevalFrame_exDualVarphi2`, `WeylHeisenberg.isTightFrame_exDual_combined`, `WeylHeisenberg.not_isDualFrame_exDualPsiOmitted`, `WeylHeisenberg.isDualFrame_exDualPhi_exDualPsi`, `WeylHeisenberg.isHilbertFrame_exDual_add` |
| Sec. 3, Thm. 3.6: Sum of bounded-operator images of frames | `Papers/arxiv_2306_09493/HilbertFrameSums.lean`, `Papers/arxiv_2306_09493/SumOfFrames.lean` | `WeylHeisenberg.isHilbertFrame_map_add_map`, `WeylHeisenberg.exists_neg_lower_bound_witness_map_add_map`, `WeylHeisenberg.theorem_operator`, `WeylHeisenberg.theorem_operator_neg_counterexample`, `WeylHeisenberg.witness_operator` |
| Sec. 3, Ex. 3.8: Operator-weighted $L^2(\mathbb{R})$ sum | `Papers/arxiv_2306_09493/WeylExamples.lean` | `WeylHeisenberg.isHilbertFrame_exOperPsi`, `WeylHeisenberg.not_isTightFrame_exOperPsi_four`, `WeylHeisenberg.not_cond_operexa1_actual_bounds`, `WeylHeisenberg.isHilbertFrame_exOper_repaired_sum` |
| Sec. 3, Thm. 3.9: Scalar-sequence perturbed sum of frames | `Papers/arxiv_2306_09493/HilbertFrameSums.lean`, `Papers/arxiv_2306_09493/SumOfFrames.lean` | `WeylHeisenberg.isHilbertFrame_smul_add_smul`, `WeylHeisenberg.theorem_bddseq`, `WeylHeisenberg.witness_bddseq` |
| Sec. 3, Ex. 3.10: Perturbed $L^2(\mathbb{R})$ sum | `Papers/arxiv_2306_09493/WeylExamples.lean` | `WeylHeisenberg.not_cond_bddexa_actual_bounds`, `WeylHeisenberg.isHilbertFrame_bddexa_repaired`, `WeylHeisenberg.isHilbertFrame_bddexa_abstract` |
| Sec. 4, Frame width (4.1) & Thm. 4.1 (Christensen p. 14): Frame Algorithm | `PaperLib/Analysis/InnerProductSpace/FrameAlgorithm.lean`, `Papers/arxiv_2306_09493/FrameAlgorithm.lean` | `InnerProductSpace.frameWidth`, `InnerProductSpace.frameAlgIter`, `FiniteFrame.HasBounds.norm_sub_frameAlgIter_le`, `FiniteFrame.HasBounds.tendsto_frameAlgIter`, `InnerProductSpace.IsHilbertFrame.norm_sub_frameAlgIter_le` |
| Sec. 4, Ex. 4.2–4.5 | `Papers/arxiv_2306_09493/FrameAlgorithm.lean` | `WeylHeisenberg.hasBounds_exfal_sum`, `WeylHeisenberg.hasBounds_exfal_sum_repaired`, `WeylHeisenberg.hasBounds_dualex_sum`, `WeylHeisenberg.hasBounds_operex_sum`, `WeylHeisenberg.hasBounds_bddex_sum`, and `frameAlg_*` convergence theorems |
