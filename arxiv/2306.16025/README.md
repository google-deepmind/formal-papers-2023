# The Lower Bound of Weighted Representation Function (`arXiv:2306.16025v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Shi-Qiang Chen**, *"The lower bound of weighted representation function"*,
`arXiv:2306.16025v1` (28 June 2023), verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

All theorem and lemma statements in **Shi-Qiang Chen**, *"The lower bound of weighted
representation function"*, `arXiv:2306.16025v1` (Theorem 1.1, Theorem A, Problem 1, the cited
existence and nonexistence results of Yang and Chen, Lemma 2.1, and Lemma 2.2) hold verbatim as
stated in the source paper. Below we record one proof-step discrepancy encountered when formalizing
Section 3 (`Proof of Theorem 1.1`).

---

### 1. $j$-Dependence of $t$ and Case 2 Block Overlap in Section 3 (`main.tex`, lines 190, 197–218)

#### Source Location (`arXiv:2306.16025v1`)

- Section 3, equation `(3.4)` (`main.tex` line 190) and Case 2, equations `(3.6)`,
  `(3.7)`, and `(3.9)` (`main.tex` lines 197, 203, 216).

#### Description of the Proof-Step Discrepancy

For each odd integer $j \in [0, \lfloor \lfloor \log_k (n / T) \rfloor / 2 \rfloor]$, Section 3
chooses $i = i(j)$ with $k^i (k^j + 1) T \le n < k^{i + 1} (k^j + 1) T$ and writes the Euclidean
division
$$n = k^i (k^j + 1) t + r, \qquad T \le t \le k T - 1, \quad 0 \le r < k^i (k^j + 1).$$
Here both the quotient $t = t_j = \lfloor n / (k^i (k^j + 1)) \rfloor$ and the remainder $r = r_j$
depend on $j$ (so whether $n$ falls into Case 1 or Case 2 is also a property of the pair $(n, j)$
rather than of $n$ alone).

1. **Typographical $j = 1$ specialization in `(3.6)`, `(3.7)`, and `(3.9)`**: Equations `(3.6)`,
   `(3.7)`, and `(3.9)` write $(k + 1) t$ and
   $(k + 1) t + k$ in place of $(k^j + 1) t_j$ and $(k^j + 1) t_j + k^j$. In Case 1 (equation `(3.4)`),
   even when $t_j$ varies with $j$, the first-coordinate intervals
   $[k^{i_1} t_1, k^{i_1} t_1 + k^{i_1} - 1]$ and $[k^{i_2} t_2, k^{i_2} t_2 + k^{i_2} - 1]$
   remain strictly separated for all odd $1 \le j_1 < j_2$ because $T \ge 2$ implies
   $k^{i_2} (t_2 + 1) < k^{i_1} t_1$ (`Papers.arxiv_2306_16025.disjoint_Icc_pow_mul_div_of_odd_lt`).
2. **Non-disjointness of Case 2 blocks across distinct odd indices in `(3.9)`**:
   In Case 2 ($k^{i_j} (k^j + 1) - k \le r_j \le k^{i_j} (k^j + 1) - 1$), restoring $k^j$ and the
   $j$-dependent quotient $t_j$ gives the $k$-adic block
   $$I_j = \bigl[k^{i_j}\bigl((k^j + 1) t_j + k^j\bigr),\,
     k^{i_j}\bigl((k^j + 1) t_j + k^j\bigr) + k^{i_j} - 1\bigr].$$
   Unlike Case 1, two distinct odd indices $j_1 < j_2$ that both enter Case 2 for the same $n$ can
   have overlapping (in fact nested) blocks $I_{j_2} \subseteq I_{j_1}$, because both blocks have
   upper endpoint $k^{i_j} (k^j + 1) (t_j + 1) - 1 = n + (k^{i_j} (k^j + 1) - r_j) - 1$.

#### Concrete Counterexample Witness on Genuine Carriers

Take $k = 2$, $n_0 = 1$ (so $T = \lfloor (1 + 2) / 2 \rfloor + 1 = 2$), and $A = \mathrm{yangChenSet}(2)$,
which satisfies $R_{1, 2}(A, m) = R_{1, 2}(\mathbb{N} \setminus A, m)$ for every $m \ge 1$
(`Papers.arxiv_2306_16025.yangChenSet_weightedRepCount_eq_compl`). At $n = 36863$, we have
$\lfloor \log_2 (36863 / 2) \rfloor = 14$, so both odd indices $j_1 = 1$ and $j_2 = 3$ lie in
$[0, 7]$:

- For $j_1 = 1$: $i_1 = 12$, $k^{i_1} (k^{j_1} + 1) = 12288$, $t_1 = 2$, and $r_1 = 12287 =
  12288 - 1$ (Case 2), giving $I_1 = [32768, 36863]$.
- For $j_2 = 3$: $i_2 = 10$, $k^{i_2} (k^{j_2} + 1) = 9216$, $t_2 = 3$, and $r_2 = 9215 =
  9216 - 1$ (Case 2), giving $I_2 = [35840, 36863]$.

Thus $I_2 \subseteq I_1$ and $I_1 \cap I_2 = [35840, 36863] \ne \emptyset$. This witness is
formalized and verified in `Papers.arxiv_2306_16025.yangChenSet_two_case_two_overlap_witness`
(`Papers/arxiv_2306_16025/LowerBound.lean`).

#### Resolution Preserving Theorem 1.1 Verbatim

If two odd indices $j_1 < j_2 \le \lfloor \log_k (n / T) \rfloor / 2$ both fall into Case 2 for
the same $n$, then $c_m = k^{i_m} (k^{j_m} + 1) - r_m \in [1, k]$ satisfies
$n + c_1 \equiv n + c_2 \equiv 0 \pmod{k^{i_2}}$ with $k^{i_2} \ge k$, forcing $c_1 = c_2$ and
$$k^{i_1 - i_2} (k^{j_1} + 1) (t_1 + 1) = (k^{j_2} + 1) (t_2 + 1).$$
Since $\gcd(k^{i_1 - i_2}, k^{j_2} + 1) = 1$ and $t_2 + 1 \le k T$, it follows that
$k^{i_1 - i_2} \mid t_2 + 1$, hence $i_1 - i_2 \le \lfloor \log_k (k T) \rfloor$ and
$j_2 - j_1 \le \lfloor \log_k (k T) \rfloor + 1$ (`Papers.arxiv_2306_16025.sub_le_log_mul_add_one_of_le_mod_add`).
Consequently, at most $\lfloor \log_k (k T) \rfloor + 2$ odd indices can enter Case 2 for any given
$n$. All remaining odd indices in $[0, \lfloor \lfloor \log_k (n / T) \rfloor / 2 \rfloor]$ fall
into Case 1, where their first-coordinate intervals are pairwise disjoint, yielding
$$\left\lfloor \frac{\lfloor \log_k (n / T) \rfloor}{4} \right\rfloor -
  \bigl(\lfloor \log_k (k T) \rfloor + 2\bigr) \le 2 R_{1, k}(A, n)$$
(`Papers.arxiv_2306_16025.natLog_sub_le_two_mul_weightedRepCount`) and hence Theorem 1.1 (`Papers.arxiv_2306_16025.exists_pos_mul_log_le_weightedRepCount`,
`Papers.arxiv_2306_16025.isBigO_log_weightedRepCount`) without any change to its hypotheses or conclusion.

## Source & Attribution

- **Title**: *The lower bound of weighted representation function*
- **Author**: Shi-Qiang Chen (School of Mathematics and Statistics, Anhui Normal University)
- **Copyright**: Copyright © 2023 Shi-Qiang Chen, retained under the Creative Commons Attribution
  4.0 International License.
- **Source**: https://arxiv.org/abs/2306.16025 — formalized from `arXiv:2306.16025v1`
  (submitted 28 June 2023; MSC 2020: `11B13`).
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  canonical deed: https://creativecommons.org/licenses/by/4.0/ ; legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode .
- **Disclaimer of Warranties**: The original paper is licensed without warranties of any kind, as
  set forth in Section 5 (*Disclaimer of Warranties and Limitation of Liability*) of the CC BY 4.0
  legal code (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2306_16025/` and
  `Papers/arxiv_2306_16025/*.lean`) together with `README.md` constitute an
  AI-generated formalization adapted from `arXiv:2306.16025v1` by translating and formalizing its
  definitions, lemmas, cited background results, and main theorem in Lean 4. No endorsement by, or
  affiliation with, the original author or copyright holder is implied.

## Mathematical Scope

For any subset $A \subseteq \mathbb{N}$ and positive integers $k_1, k_2 \ge 1$, the weighted
representation function is defined by
$$R_{k_1, k_2}(A, n) = \lvert \{(a_1, a_2) \in A \times A : k_1 a_1 + k_2 a_2 = n\} \rvert.$$
The main theorem of `arXiv:2306.16025v1` (Theorem 1.1) proves that if $k \ge 2$ and
$A \subseteq \mathbb{N}$ satisfies
$$R_{1, k}(A, n) = R_{1, k}(\mathbb{N} \setminus A, n) \quad \text{for all } n \ge n_0,$$
then $R_{1, k}(A, n) \gg \log n$ as $n \to \infty$, strengthening Qu's divergence theorem
$R_{1, k}(A, n) \to \infty$ (Theorem A) and answering Problem 1 of Yang and Chen quantitatively.

Every definition, background theorem, intermediate lemma, and main theorem in `arXiv:2306.16025v1`
is formalized unconditionally under standard Lean axioms only (`propext`, `Classical.choice`,
`Quot.sound`), with zero custom axioms or open-conjecture hypotheses.

## Module Overview and Section Mapping

| Source Section (`arXiv:2306.16025v1`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Abstract & Section 1 (`lines 43–68, 82–90`): $R_1, R_2, R_3$, $R_{k_1, k_2}(A, n)$, $\chi_A$, $C(x)$, $k A$, $A + B$ | `Papers/arxiv_2306_16025/Defs.lean` | `Papers.arxiv_2306_16025.repCountOne`, `Papers.arxiv_2306_16025.repCountTwo`, `Papers.arxiv_2306_16025.repCountThree`, `Papers.arxiv_2306_16025.weightedRepCount`, `Papers.arxiv_2306_16025.weightedSolFinset`, `Papers.arxiv_2306_16025.charNat`, `Papers.arxiv_2306_16025.sum_Iic_charNat_eq_natCount` |
| Section 1 (`line 70`): Yang–Chen coprime nonexistence & $(1, k)$ existence | `Papers/arxiv_2306_16025/Lemmas.lean` | `Papers.arxiv_2306_16025.not_exists_weightedRepCount_eq_compl_of_coprime`, `Papers.arxiv_2306_16025.yangChenMem`, `Papers.arxiv_2306_16025.yangChenSet`, `Papers.arxiv_2306_16025.yangChenSet_weightedRepCount_eq_compl`, `Papers.arxiv_2306_16025.exists_weightedRepCount_one_eq_compl` |
| Section 2, Lemma 2.1 & Lemma 2.2 | `Papers/arxiv_2306_16025/Lemmas.lean` | `Papers.arxiv_2306_16025.forall_weightedRepCount_one_eq_compl_iff`, `Papers.arxiv_2306_16025.charNat_add_charNat_div_eq_one`, `Papers.arxiv_2306_16025.charNat_pow_mul_add_of_weightedRepCount_eq`, `Papers.arxiv_2306_16025.Icc_pow_mul_subset_or_subset_compl`, `Papers.arxiv_2306_16025.union_Icc_pow_mul_subset_or_subset_compl`, `Papers.arxiv_2306_16025.ncard_inter_pair_eq_one` |
| Section 1 (`Problem 1`, `Theorem A`, `Theorem 1.1`) & Section 3 (equations `(3.1)`–`(3.9)`) | `Papers/arxiv_2306_16025/LowerBound.lean` | `Papers.arxiv_2306_16025.pow_log_mul_le_and_lt`, `Papers.arxiv_2306_16025.log_div_pow_add_one_add_eq`, `Papers.arxiv_2306_16025.disjoint_Icc_pow_mul_div_of_odd_lt`, `Papers.arxiv_2306_16025.sub_le_log_mul_add_one_of_le_mod_add`, `Papers.arxiv_2306_16025.natLog_sub_le_two_mul_weightedRepCount`, `Papers.arxiv_2306_16025.exists_pos_mul_log_le_weightedRepCount`, `Papers.arxiv_2306_16025.isBigO_log_weightedRepCount`, `Papers.arxiv_2306_16025.tendsto_weightedRepCount_atTop`, `Papers.arxiv_2306_16025.eventually_one_le_weightedRepCount` |
| Umbrella re-export | `Papers/arxiv_2306_16025/` | Re-exports `Defs`, `Lemmas`, and `LowerBound` |

## Principal Formalized Statements

- **Theorem 1.1 (`Papers.arxiv_2306_16025.exists_pos_mul_log_le_weightedRepCount`, `Papers.arxiv_2306_16025.isBigO_log_weightedRepCount`)**:
  for every integer $k \ge 2$, threshold $n_0 \in \mathbb{N}$, and subset $A \subseteq \mathbb{N}$
  satisfying `∀ n ≥ n₀, weightedRepCount A 1 k n = weightedRepCount Aᶜ 1 k n`, there exist $c > 0$
  and $N \ge 2$ such that $c \log n \le R_{1, k}(A, n)$ for all $n \ge N$, equivalently
  $(n \mapsto \log n) = O(n \mapsto R_{1, k}(A, n))$ along `Filter.atTop`.
- **Discrete logarithmic bound (`Papers.arxiv_2306_16025.natLog_sub_le_two_mul_weightedRepCount`)**: for
  $T = \lfloor (n_0 + k) / k \rfloor + 1$, $n \ge n_0$, and $\lfloor \log_k (n / T) \rfloor \ge 4$,
  $$\left\lfloor \frac{\lfloor \log_k (n / T) \rfloor}{4} \right\rfloor -
    \bigl(\lfloor \log_k (k T) \rfloor + 2\bigr) \le 2 R_{1, k}(A, n).$$
- **Theorem A & Problem 1 (`Papers.arxiv_2306_16025.tendsto_weightedRepCount_atTop`,
  `Papers.arxiv_2306_16025.eventually_one_le_weightedRepCount`)**: $R_{1, k}(A, n) \to \infty$ as $n \to \infty$ for
  $k > 1$, and in particular $R_{1, k}(A, n) \ge 1$ for all sufficiently large $n$.
- **Intended-domain instantiation (`Papers.arxiv_2306_16025.yangChenSet_weightedRepCount_eq_compl`,
  `Papers.arxiv_2306_16025.yangChenSet_isBigO_log_weightedRepCount`,
  `Papers.arxiv_2306_16025.yangChenSet_tendsto_weightedRepCount_atTop`)**: for every $k \ge 2$, the explicit $k$-adic
  set `Papers.arxiv_2306_16025.yangChenSet k` satisfies $R_{1, k}(A, n) = R_{1, k}(\mathbb{N} \setminus A, n)$ for all
  $n \ge 1$, demonstrating that the hypotheses of Theorem 1.1, Theorem A, Lemma 2.1, and Lemma 2.2
  are jointly satisfiable for every $k \ge 2$.
