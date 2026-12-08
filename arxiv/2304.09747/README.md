# Complementation of Subquandles (`arXiv:2304.09747v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 (`v4.36.0`, `module` system) formalization of:

> K. J. Amsberry, J. A. Bergquist, T. A. Horstkamp, M. H. Lee, and D. N. Yetter,
> *Complementation of Subquandles*, Involve **18** (2025), 417--435 (`arXiv:2304.09747v1`).

## Source & Attribution

- **Title**: *Complementation of Subquandles*
- **Author(s)**: K. J. Amsberry, J. A. Bergquist, T. A. Horstkamp, M. H. Lee, D. N. Yetter
- **Copyright**: Copyright © 2023 K. J. Amsberry, J. A. Bergquist, T. A. Horstkamp, M. H. Lee, D. N. Yetter (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.09747 (`arXiv:2304.09747v1`); DOI: https://doi.org/10.2140/involve.2025.18.417; Involve 18 (2025) 417-435
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Module Map

All paper declarations live inside `namespace Papers.arxiv_2304_09747`, exported via the umbrella module `Papers/arxiv_2304_09747/`, building on `Mathlib`, `TauCeti`, and `PaperLib` (including the reusable library module `PaperLib/Algebra/Quandle/SubrackComplementation.lean` for strong complementation, relative strong complementation, finite strong-complementation chains, inverse limits of quandles, profinite quandles, and the two open conjectures):

| Module | Source Coverage (`main.tex`) | Highlights (in `Papers.arxiv_2304_09747`) |
| :--- | :--- | :--- |
| `Papers/arxiv_2304_09747/SemiDisjoint.lean` | Section 2 (ll. 119--263) & Section 3 join example (l. 269) | Tait quandle `Quandle.Tait3` $\cong \mathrm{Dihedral}(3)$ & $S_3$ transposition realization, `Quandle.adconjAdjunction` ($\mathrm{Adconj} \dashv \mathrm{Conj}$), Joyce augmentations & universal initiality, EGTY semi-disjoint unions `Quandle.SemiDisjoint`, mesh criterion `Quandle.isMesh_iff_self_distrib` (+ $n = 2$ disproof), and unique orbit/partition decompositions |
| `Papers/arxiv_2304_09747/StronglyComplemented.lean` | Sections 3.1 (Strongly Complemented Subquandles) & 3.2 (Chains of Strongly Complemented Subquandles) (ll. 281--471) | `Subrack.IsStronglyComplemented`, orbit closure operator `Subrack.orbitClosureOperator`, `Inn(Q)`-action on `Subrack Q`, `OptionIntShift` disproof & sharp repair, 4-way classification `Subrack.isStronglyComplemented_tfae`, Boolean algebra of strong complements, inner subquotient theorem $\mathrm{Inn}(Q') \cong S_{Q'}/K_{Q'}$, two-link chain complementation `Subrack.isComplemented_of_isStronglyComplementedIn`, infinite `DihedralGroup 0` witness, and finite-chain open question `Quandle.StronglyComplementedChainConjecture` |
| `Papers/arxiv_2304_09747/IndFinite.lean` | Section 3 intro & Sections 3.3 (Infinite Quandles) & 3.4 (Ind-finite Quandles) (ll. 265--280, 473--586) | Proof (under standard Lean axioms) of Saki--Kiani's finite rack complementation theorem (`Subrack.complementedLattice_of_finite`) & maximal-subrack intersection theorem, non-complementation and absence of maximal subquandles on `Quandle.AddCore ℚ`, ind-finite characterization `Quandle.isIndFinite_iff_forall_fg_finite`, factorial-chain ind-finiteness and non-complementation of `Quandle.AddCore (ℚ ⧸ ℤ)` |
| `Papers/arxiv_2304_09747/Profinite.lean` | Abstract (l. 106) & Section 3.5 (Profinite Quandles) (ll. 587--708) | Inverse systems & limits of quandles, `Quandle.IsProfinite`, Takasaki adjunction `Quandle.adTakAdjunction` ($\mathrm{AdTak} \dashv \mathrm{Tak}$), profiniteness of $\mathrm{Conj}(G)$ and $\mathrm{AddCore}$ on profinite groups, $\mathbb{Z}_p$, and $\hat{\mathbb{Z}} \cong \prod_p \mathbb{Z}_p$ (built on `TauCeti.zHat`), Cantor trivial profinite quandle witness, non-profiniteness of `Quandle.AddCore ℚ`, and open conjecture `Quandle.ProfiniteComplementedConjecture` |

## Convention Bridge (Right vs. Left Quandle Notation)

The paper writes quandle actions right-distributively as $(x, y) \mapsto x \triangleright y$, whereas `Mathlib.Algebra.Quandle` and `PaperLib.Algebra.Quandle` use left-distributive actions `y ◃ x`:
- Takasaki keis $(A, \triangleright_d)$ with $x \triangleright_d y = 2y - x$ match `Quandle.AddCore A` (`y ◃ x = 2 • y - x`) identically.
- Conjugation quandles match `Quandle.Conj G` (`y ◃ x = y * x * y⁻¹`), inner symmetries $S_y$ match `Rack.innerAut y`, $\mathrm{Inn}(Q)$ matches `Rack.innerAutSubgroup Q`, and $\mathrm{Adconj}(Q)$ matches `Rack.EnvelGroup Q` with universal action `Rack.envelAutAction`.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):**
  - `Quandle.ProfiniteComplementedConjecture` (`PaperLib.Algebra.Quandle.SubrackComplementation`, recalled as `Papers.arxiv_2304_09747.Quandle.ProfiniteComplementedConjecture`, `main.tex` lines 106 & 707): conjectures that every profinite quandle has a complemented subquandle lattice; passed as an explicit `(h : Quandle.ProfiniteComplementedConjecture)` hypothesis to conditional corollaries.
  - `Quandle.StronglyComplementedChainConjecture` (`PaperLib.Algebra.Quandle.SubrackComplementation`, recalled as `Papers.arxiv_2304_09747.Quandle.StronglyComplementedChainConjecture`, `main.tex` lines 469--470): conjectures transitivity of complementedness across descending chains of strongly complemented subquandles of arbitrary finite length $n$; unconditional proofs under standard Lean axioms are given for $n \in \{0, 1, 2\}$.

## Formalization Notes

Four minor repairable discrepancies in the compiled source `main.tex` (`arXiv:2304.09747v1`) are resolved with compiling Lean counterexamples (under standard Lean axioms) and sharp repaired theorems, and all downstream results are proved unconditionally:

1. **Theorem 2.14 (`main.tex:241--251`, `arXiv:2304.09747v1`) — vacuous distinct-triple quantifier at $n = 2$:**
   - The theorem header quantifies both Condition (1) (which involves only $i \ne j$) and Condition (2) (which involves pairwise distinct $i, j, k$) over pairwise distinct triples $(i, j, k)$ with $1 \le i, j, k \le n$. When $n = 2$ (invoked in item (4) of Theorem 3.7, `main.tex:335`), no pairwise distinct triples exist, so both conditions hold vacuously even when the semi-disjoint union fails self-distributivity.
   - **Disproof:** `Papers.arxiv_2304_09747.Quandle.exists_fin2_vacuous_distinct_triples_not_self_distrib` (`SemiDisjoint.lean`), using $Q_0 = \mathrm{Dihedral}(3)$ and $Q_1 = \mathrm{Shelf.Trivial}(\mathrm{Bool})$ with $M_{0,1} = 1$ and $M_{1,0}$ sending both elements of $Q_1$ to $S_0 \in \mathrm{Aut}(Q_0)$.
   - **Sharp repairs:** `Papers.arxiv_2304_09747.Quandle.isMesh_iff_self_distrib` (quantifying Condition (1) over $i \ne j$ and Condition (2) over pairwise distinct $i, j, k$ for any index type $\iota$) and `Papers.arxiv_2304_09747.Quandle.isMesh_iff_distinct_triples` (showing equivalence with the source's distinct-triple wording whenever $|\iota| \ne 2$, in particular for all $n \ge 3$).

2. **Lemma 3.8 (inside the proof of Theorem 3.7, `main.tex:346--348`, `arXiv:2304.09747v1`) — forward-only non-invariance on infinite quandles:**
   - Sentence 1 ($\exists x \in Q \setminus Q',\, S_x(Q') \ne Q'$) holds unconditionally, but Sentence 2 (*"In other words, there exists some $x \in Q \setminus Q'$ and some $y \in Q'$ such that $y \triangleright x \notin Q'$"*) can fail when $Q'$ is infinite and $S_x$ maps $Q'$ injectively onto a proper subset $S_x(Q') \subsetneq Q'$.
   - **Disproof:** `Papers.arxiv_2304_09747.Quandle.OptionIntShift.not_fixedPoint_and_forall_act_mem` (`StronglyComplemented.lean`), on `Option ℤ` with $\mathrm{some}\,a \triangleleft b = b$, $\mathrm{none} \triangleleft \mathrm{none} = \mathrm{none}$, $\mathrm{none} \triangleleft \mathrm{some}\,n = \mathrm{some}\,(n + 1)$, and subquandle $Q' = \{\mathrm{some}\,n \mid n \ge 0\}$.
   - **Sharp repairs:** `Papers.arxiv_2304_09747.Subrack.exists_notMem_innerAut_smul_ne_of_not_mem_fixedPoints` (Sentence 1 unconditionally), `Papers.arxiv_2304_09747.Subrack.exists_notMem_act_or_invAct_notMem_of_not_mem_fixedPoints` (unconditional disjunction $x \triangleleft y \notin Q' \lor x \triangleleft^{-1} y \notin Q'$, which yields `Subrack.isStronglyComplemented_tfae` in full generality), and `Subrack.exists_notMem_act_notMem_of_not_mem_fixedPoints_of_finite` / `Subrack.exists_notMem_act_notMem_of_not_mem_fixedPoints_of_isInvolutory` (Sentence 2 verbatim for finite subquandles or involutory quandles).

3. **Example 2.4 (`main.tex:150--152`, `arXiv:2304.09747v1`) — inverted right-conjugation formula:**
   - Under right-action conventions, the formula $x \triangleright y = x^{-1} y x$ has constant right translation $(-) \triangleright 1 \equiv 1$ (failing bijectivity on every nontrivial group) and fails right self-distributivity on $S_3$.
   - **Disproofs:** `Papers.arxiv_2304_09747.Quandle.not_bijective_wrongConjAct` and `Papers.arxiv_2304_09747.Quandle.not_rightSelfDistrib_wrongConjAct_perm_fin3` (`SemiDisjoint.lean`).
   - **Sharp repair:** Canonical conjugation quandle `Quandle.Conj G` ($x \triangleright y = y^{-1} x y$, i.e., left-action `y ◃ x = y * x * y⁻¹`).

4. **Definition 2.12 (`main.tex:208--210`, `arXiv:2304.09747v1`) — one-sided closure criterion on infinite quandles:**
   - The remark that closure of $Q' \subseteq Q$ under $\triangleright|_{Q'}$ suffices for $Q'$ to be a subquandle defines a subshelf (`Subshelf Q`), which on an infinite quandle can fail closure under $\triangleright^{-1}$.
   - **Disproof:** `Papers.arxiv_2304_09747.Quandle.exists_subshelf_not_subquandle_alexander_rat` (`SemiDisjoint.lean`), showing that $\mathbb{Z} \subseteq \mathbb{Q}$ in `Quandle.Alexander ℚ ℚ (Units.mk0 2 two_ne_zero)` is closed under $\triangleleft$ but not under $\triangleleft^{-1}$ ($0 \triangleleft^{-1} 1 = 1/2 \notin \mathbb{Z}$).
   - **Sharp repairs:** `Papers.arxiv_2304_09747.Subrack.subrack_of_subshelf_finite` (for finite subshelves) and `Papers.arxiv_2304_09747.Subrack.subrack_of_subshelf_isInvolutory` (for involutory racks / keis).
