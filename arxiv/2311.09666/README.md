# Formalization of *Orientably-regular embeddings of complete multigraphs* (`arXiv:2311.09666v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of Štefan Gyürki, Soňa Pavlíková, and
Jozef Širáň, *Orientably-regular embeddings of complete multigraphs* (`arXiv:2311.09666v1`), proved
entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on canonical
`TauCeti.RibbonGraph`, `TauCeti.AffineGroup`, `PresentedGroup`, and `QuaternionGroup` carriers in
`namespace Papers.arxiv_2311_09666`.

## Source & Attribution

- **Title**: *Orientably-regular embeddings of complete multigraphs*
- **Author(s)**: Stefan Gyurki, Sona Pavlikova, Jozef Siran
- **Copyright**: Copyright © 2023 Stefan Gyurki, Sona Pavlikova, Jozef Siran (arXiv:2311.09666v1; journal version published 2025, retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.09666v1 (`arXiv:2311.09666v1`, 2023); published in *Journal of Combinatorial Theory, Series B* (2025), DOI: https://doi.org/10.1016/j.jctb.2024.11.004
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) section are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: Every theorem, proposition, presentation, table (Tables 1–3), singular case
  ($q \in \{2, 3, 4\}$), and concluding symmetry/Wilson-orbit/Cayley-map result in
  `main.tex` is formalized, together with concrete intended-domain
  witnesses for $K_5^{(3)}$, $K_8^{(2)}$, and $K_4^{(4)}$.
- **Formalization Notes**: Three minor, locally repairable discrepancies in the source preprint are
  documented in [Formalization Notes](#formalization-notes) with formal counterexamples and sharp repaired theorems
  (missing $q \ne 2$ condition in Propositions 1–2 and the Section 7 balanced-Cayley remark; odd-$q$
  parameter $c$ formula in Theorem 3). All downstream results hold without weakening.

## Module Structure

Umbrella export: [`Papers/arxiv_2311_09666/`](Papers/arxiv_2311_09666/).

| Module | Paper Section(s) | Main Contents |
| --- | --- | --- |
| `RegularCompleteMap.lean` | Sections 2–3 | `IsCompleteMultigraph`, `IsOrientablyRegularCompleteMultigraph`, `SchlafliType`, `IsSelfDual`, `rotPower`, `IsCayleyMap`, `IsBalancedCayleyMap`, quotients by $N = \langle y^{r-1} \rangle$, centrality for $r \ge 3$, converse lift criteria, and Wilson orbits on `TauCeti.RibbonGraph`. |
| `FrobeniusAffine.lean` | Section 4, Section 7 | Cyclic-complement Frobenius classification, `IsMonicPrimitivePoly` and count $\varphi(q-1)/k$, transpose companion matrix `companionTranspose`, `expectedFaceLen`, and `TauCeti.AffineGroup` generators and automorphisms. |
| `CentralExtAGL.lean` | Section 5 (Proposition 1), Section 6 | Proposition 1 (`prop_Schur_q_eq_four`, `prop_Schur_ne_two_four`), Erratum 1 counterexample (`erratum_prop_Schur_q_eq_two`), abelianization equivalence, CRT coprime lift, and the $2^{r+s}$ count of solutions to $f^2 \equiv 1 \pmod t$. |
| `SimplePresentation.lean` | Section 4 (Theorem 2, equation (16)), Section 5 (Proposition 2) | Theorem 2 (`theorem_pres`, `theorem_pres_prime_k_eq_one`), Proposition 2 (`prop_Schur_plus`) with `erratum_prop_Schur_plus_q_eq_two`, and the complete James–Jones (1985) classification for simple $K_r$. |
| `DipoleAndTriangle.lean` | Section 6 ($q = 2, 3$, Table 2) | Complete classification, enumeration ($2^{r+s}$), presentations (equation (22)), genera, and symmetries for $t$-dipoles $K_2^{(t)}$; uniqueness, presentation, Table 2 (`table2_dvd_three`, `table2_not_dvd_three`), and symmetries for $K_3^{(t)}$. |
| `OrderFour.lean` | Section 6 (equation (23), Proposition 3) | Presentation (23), $V_4$ and $Q_8$ models, and Proposition 3 (`prop_q_eq_four_forward`, `prop_q_eq_four_converse`, `prop_q_eq_four_commutator_of_admissible`). |
| `OrderFourMaps.lean` | Section 6 ($q = 4$, Table 3) | Map realization (`orderFourMap`), isomorphism classification, exact count ($1, 2, 4$), and all nine rows of Table 3 (`table3_row1`–`table3_row9`). |
| `OrderFourSymmetries.lean` | Section 7 ($q = 4$) | Reflexibility, self-duality (`isSelfDual_orderFourMap_iff`), Wilson orbit count ($1, 2, 3$), balanced Cayley maps in Case (A), and non-Cayley proof in Case (B). |
| `MultigraphModel.lean` | Section 5 (equations (17)–(20)) | Lifted multigraph relators, admissible parameter characterization, quotient isomorphism to $\mathrm{AGL}(1, q)$, and semidirect-product models for $q > 4$. |
| `MultigraphLifts.lean` | Section 5 (Theorem 3, Table 1) | Theorem 3 (`thm_Gpt_forward`, `thm_Gpt_converse`), Erratum 2 (`erratum_thm_Gpt_odd_c`), canonical maps `mapM0`, `mapM1`, `mapM2`, and all five rows of Table 1 (`table1_row1`–`table1_row5`). |
| `Classification.lean` | Section 1 (Theorem 1), Section 5 (Theorem 4) | Prime-power necessity, Theorem 4 (`thm_iso_nonisomorphic`, `thm_iso`), Theorem 1 (`thm_intro_exists`, `thm_intro_card`, `thm_intro`), and concrete witnesses `witness_K5_3` and `witness_K8_2`. |
| `Symmetries.lean` | Section 7 (Propositions 4–6, Cayley maps) | Proposition 4 (`prop_refl`), Proposition 5 (`prop_dual`), Proposition 6 (`prop_Wil`), balanced Cayley maps (`isBalancedCayleyMap_of_ne_two_four`), Erratum 3 (`erratum_balanced_cayley_q_eq_two`), and `witness_K4_4`. |

## Main Paper Results Index

| Paper Result | Lean Declaration (`Papers.arxiv_2311_09666.*`) | Module |
| --- | --- | --- |
| Theorem 1 | `thm_intro`, `thm_intro_exists`, `thm_intro_card` | `Classification.lean` |
| Theorem 2 | `theorem_pres`, `simplePresEquivAffine`, `theorem_pres_prime_k_eq_one` | `SimplePresentation.lean` |
| Proposition 1 | `prop_Schur_q_eq_four`, `prop_Schur_ne_two_four`, `erratum_prop_Schur_q_eq_two` | `CentralExtAGL.lean` |
| Proposition 2 | `prop_Schur_plus`, `erratum_prop_Schur_plus_q_eq_two` | `SimplePresentation.lean` |
| Theorem 3 | `thm_Gpt_forward`, `thm_Gpt_converse`, `erratum_thm_Gpt_odd_c` | `MultigraphLifts.lean` |
| Theorem 4 | `thm_iso`, `thm_iso_nonisomorphic`, `card_completeMultigraphMapClass_of_four_lt` | `Classification.lean` |
| Table 1 | `table1_row1`–`table1_row5` | `MultigraphLifts.lean` |
| Section 6 ($q = 2$) | `dipolePresEquiv`, `dipole_class_equiv`, `card_completeMultigraphMapClass_two` | `DipoleAndTriangle.lean` |
| Section 6 ($q = 3$, Table 2) | `trianglePresEquiv`, `table2_dvd_three`, `table2_not_dvd_three` | `DipoleAndTriangle.lean` |
| Proposition 3 | `prop_q_eq_four_forward`, `prop_q_eq_four_converse`, `card_completeMultigraphMapClass_four` | `OrderFour.lean`, `OrderFourMaps.lean` |
| Table 3 | `table3_row1`–`table3_row9` | `OrderFourMaps.lean` |
| Proposition 4 | `prop_refl`, `prop_refl_cases` | `Symmetries.lean` |
| Proposition 5 | `prop_dual`, `isSelfDual_of_four_lt_iff` | `Symmetries.lean` |
| Proposition 6 | `prop_Wil`, `wilsonOrbit_card_two` | `Symmetries.lean` |
| Section 7 (Cayley maps) | `isBalancedCayleyMap_of_ne_two_four`, `isBalancedCayleyMap_orderFourMap_caseA`, `not_isCayleyMap_orderFourMap_caseB`, `erratum_balanced_cayley_q_eq_two` | `Symmetries.lean`, `OrderFourSymmetries.lean` |
| Concrete witnesses | `witness_K5_3`, `witness_K8_2`, `witness_K4_4` | `Classification.lean`, `Symmetries.lean` |

## Formalization Notes

This section records genuine mathematical discrepancies identified in the compiled LaTeX source
`main.tex` (`arXiv:2311.09666v1`, 2023, Štefan Gyürki, Soňa Pavlíková, and
Jozef Širáň, *Orientably-regular embeddings of complete multigraphs*; published in *Journal of
Combinatorial Theory, Series B*, 2025, DOI: `10.1016/j.jctb.2024.11.004`). Each item below is a
minor, locally repairable discrepancy: we formalize a standard-Lean-axioms counterexample to the
literal compiled claim, state and prove the sharp repaired statement, and prove all downstream
results in full.

### 1. Missing $q \ne 2$ Hypothesis in Propositions 1 and 2

- **Location**: Proposition 1 (Section 5, `main.tex:264–266`)
  and Proposition 2 (Section 5, `main.tex:279–281`).
- **Literal claim**: For any prime power $q = p^k \ne 4$, a central extension $G$ of
  $\mathrm{AGL}(1, q)$ by $N = \langle y^{q-1} \rangle$ (with $\mathrm{ord}(y) = (q-1)s$) satisfies
  $G' \cong C_p^k$, $G' \cap \langle y \rangle = 1$, and (in Proposition 2)
  $G \cong C_p^k \rtimes_A C_{(q-1)t}$.
- **Discrepancy**: When $q = 2$, $\mathrm{AGL}(1, 2) \cong C_2$ is abelian (cyclic of order $2$), so
  every central extension $G$ of $\mathrm{AGL}(1, 2)$ by a cyclic subgroup $N$ is abelian and has
  trivial commutator subgroup $G' = 1 \not\cong C_2$. In particular:
  - Taking $p = 2$, $k = 1$, $s = 1$, $G = \mathrm{AGL}(1, \mathbb{F}_2)$, $y = 1$, and $N = 1$
    satisfies all hypotheses of Proposition 1 with $q = 2 \ne 4$, yet $G' = 1$ has order $1$
    (`Papers.arxiv_2311_09666.erratum_prop_Schur_q_eq_two` in
    `Papers/arxiv_2311_09666/CentralExtAGL.lean`).
  - Taking $p = 2$, $k = 1$, $t = 2$, $G = C_4 = \langle x, y \rangle$ with $x = 1$, $y = 2 \pmod 4$,
    $N = \langle y \rangle$, and $\mu(X) = X + 1$ satisfies all hypotheses of Proposition 2 with
    $q = 2 \ne 4$, yet $G' = 1 \not\cong C_2$ and $G \cong C_4 \not\cong C_2 \rtimes C_2 \cong
    C_2 \times C_2$ (`Papers.arxiv_2311_09666.erratum_prop_Schur_plus_q_eq_two` in
    `Papers/arxiv_2311_09666/SimplePresentation.lean`).
- **Repair**: Add the hypothesis $q \ne 2$ (i.e. $q \notin \{2, 4\}$). The repaired results are
  proved in `Papers.arxiv_2311_09666.prop_Schur_ne_two_four` and
  `Papers.arxiv_2311_09666.prop_Schur_plus`. All downstream applications in Sections 5–7 use
  $q > 4$ or $q = 3$, where $q \ne 2$ holds automatically.

### 2. Parameter $c$ Formula for Odd $q > 4$ in Theorem 3

- **Location**: Theorem 3 (Section 5, `main.tex:305–316`) and
  Step 3 of its proof (`main.tex:335`).
- **Literal claim**: For an odd prime power $q = p^k > 4$, Part (I) and the converse state that in
  the presentation (17)–(20) one has $c \equiv \alpha(\mu)/2 \pmod t$,
  where $\alpha(\mu)$ is the unique even integer in $\{1, \dots, p-1\} \cup \{p+1, \dots, 2p-1\}$
  congruent modulo $p$ to the sum of the coefficients of $\mu$.
- **Discrepancy**: With the canonical integer lifts $a_i \in \{0, \dots, p-1\}$ of the coefficients
  of $\mu(\lambda) = \lambda^k + \sum_{i=0}^{k-1} a_i \lambda^i$ appearing as exponents in
  $W(x, y; \mu)$, let $S(\mu) = 1 + \sum_{i=0}^{k-1} a_i$ (`coeffLiftSum k μ`). In the
  abelianization $G/G' \cong C_{(q-1)t}$, the element $\bar{x} y$ has order $2$ and equals
  $y^{(q-1)t/2}$, while $y_q = y^{(q-1)/2}$, so
  $(\bar{x} y y_q)^{S(\mu)} = y^{(q-1) S(\mu)(t+1)/2}$. Thus the relator
  $W(x, y; \mu) y^{(1-q)c}$ forces $2c \equiv S(\mu) \pmod t$, equivalently
  $c \equiv S(\mu)(t+1)/2 \pmod t$. Replacing $S(\mu)$ by $\alpha(\mu)$ shifts $S(\mu)$ by an odd
  multiple of $p$ whenever $S(\mu)$ is odd, which alters $c \bmod t$ whenever $t \nmid p$.
  - Concrete counterexample (`Papers.arxiv_2311_09666.erratum_thm_Gpt_odd_c` in
    `Papers/arxiv_2311_09666/MultigraphLifts.lean`): for $p = 5$, $k = 1$ ($q = 5 > 4$), $t = 3$,
    and the monic primitive polynomial $\mu(\lambda) = \lambda + 2 \in \mathbb{F}_5[\lambda]$, we
    have $S(\mu) = 3$ and $\alpha(\mu) = 8$, so the literal formula gives
    $c_{\mathrm{paper}} = \alpha(\mu)/2 = 4 \equiv 1 \pmod 3$. With $a = -1$, $b = 4$, $e = 0$, and
    $c = 4$, the presented group has order at most $20 < 60 = q(q-1)t$; with the sharp value
    $c = 0 \equiv 3 \cdot (3+1)/2 \pmod 3$, the presented group has order $60$.
- **Repair**: Replace $c \equiv \alpha(\mu)/2 \pmod t$ by the exact congruence
  $c \equiv S(\mu)(t+1)/2 \pmod t$ (equivalently $2c \equiv S(\mu) \pmod t$,
  `zmod_two_mul_eq_iff_eq_mul_half_succ`). Both the forward direction and the converse of Theorem 3
  are proved with this sharp condition in `Papers.arxiv_2311_09666.thm_Gpt_forward` and
  `Papers.arxiv_2311_09666.thm_Gpt_converse`, and all downstream results (Theorem 4, Theorem 1,
  Table 1, and Section 7) hold without change.

### 3. Balanced Cayley Map Remark for $q = 2$ in Section 7

- **Location**: Section 7, Cayley maps discussion (`main.tex:553`).
- **Literal claim**: *"Thus, for $q \ne 4$, orientably-regular embeddings of complete multigraphs on
  $q$ vertices are also (balanced) Cayley maps, albeit with multiple edges"* (citing Proposition 2
  for a regular action of the commutator subgroup $G'$ on vertices).
- **Discrepancy**: For $q = 2$, every orientably-regular $t$-dipole embedding is indeed a Cayley map
  (`isCayleyMap_dipoleMap`), since any subgroup of order $2$ generated by an edge-reversing
  involution acts regularly on the $2$ vertices. However, such a subgroup is normal in $G_{2,t}$
  (making the map a *balanced* Cayley map) if and only if $f \equiv 1 \pmod t$
  (`isBalancedCayleyMap_dipoleMap_iff`). For $t = 3$ and $f = 2 \in \mathbb{Z}/3\mathbb{Z}$,
  $G_{2,3} \cong D_3 \cong S_3$ has no normal subgroup of order $2$ and its commutator subgroup
  $G' \cong C_3$ does not act regularly on the $2$ vertices; hence the map is a Cayley map that is
  not balanced (`Papers.arxiv_2311_09666.erratum_balanced_cayley_q_eq_two` in
  `Papers/arxiv_2311_09666/Symmetries.lean`).
- **Repair**: Restrict the blanket balanced-Cayley assertion to $q \notin \{2, 4\}$
  (`Papers.arxiv_2311_09666.isBalancedCayleyMap_of_ne_two_four`), and note that for $q = 2$ an
  orientably-regular $t$-dipole map is always a Cayley map and is balanced if and only if
  $f \equiv 1 \pmod t$.
