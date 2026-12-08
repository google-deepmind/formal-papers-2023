# Representation and Embedding of Pseudo MV-algebras with Square Roots II. Closures

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Representation and Embedding of Pseudo MV-algebras with Square Roots II. Closures* (`arXiv:2306.06114`) by Anatolij Dvurečenskij and Omid Zahiri.

## Source & Attribution

- **Title**: *Representation and Embedding of Pseudo MV-algebras with Square Roots II. Closures*
- **Author(s)**: Anatolij Dvurečenskij, Omid Zahiri
- **Copyright**: Copyright © 2023 Anatolij Dvurečenskij, Omid Zahiri (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.06114 (`arXiv:2306.06114v1`); arXiv math.RA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized scope**: Every compiled definition, lemma, proposition, theorem, corollary, example, and remark in `main.tex` (`arXiv:2306.06114`) is formalized inside `namespace Papers.arxiv_2306_06114` on canonical shared `Mathlib` and `PaperLib` carriers (pseudo MV-algebras, MV-algebras, unit-interval algebras $\Gamma(G, u)$, unital representable $\ell$-groups, lattice divisible hulls, Mal'cev completions, Stone duality, and square-root decompositions).
- **Compiled-source discrepancies & Open Problem**: Seven compiled-source statement discrepancies are formalized in their repaired forms alongside compiling genuine-carrier counterexamples in [Formalization Notes](#formalization-notes). In particular, the paper's Open Problem (Problem 6.15, `main.tex:1073-1075`) on universal existence of square root closures and the formula $M/I_1 \times \mathbf{C}(M/I_2)$ is settled in the negative via Chang's MV-algebra $\Gamma(\mathbb{Z} \times_{\mathrm{lex}} \mathbb{Z}, (1, 0))$.

## Module Map

### Paper Modules (`Papers/arxiv_2306_06114/`)

| Module | Coverage (`main.tex`) |
| :--- | :--- |
| `Papers.arxiv_2306_06114` (`Papers/arxiv_2306_06114/`) | Root export importing all eleven paper submodules |
| `RDGEmbedding.lean` | §5.1–§5.2 (`IsTwoDivisible`, `IsRDG`), Thm. 5.1, Lem. 5.2, Thm. 5.3, Thm. 5.6, Cor. 5.7 |
| `RDGExamples.lean` | Exm. 5.4 (`TauCeti.HeisenbergGroup`, `HeisenbergLex4`/`4Q`, Mal'cev $\mathcal{RDG}$), Rmk. 5.5, Exm. 5.12 |
| `StrictClosure.lean` | Def. 5.8, Lem. 5.9, Thm. 5.10, Cor. 5.11, finite products, Thm. 5.17 (repaired) |
| `StrictIdeals.lean` | Prop. 5.13, Lem. 5.14, Prop. 5.15, Thm. 5.16, Def. 6.1–Cor. 6.6, Thm. 6.7, Rmk. 6.8 |
| `ElementSquareRoot.lean` | Def. 7.1, Prop. 7.3, Lem. 7.4, Prop. 7.5 (repaired subdirect converse), Prop. 7.7 |
| `GreatestWeakSquareRoot.lean` | Weak square root property, Thm. 7.6 (subalgebra $X_1$ and greatest subalgebra $X$), Cor. 7.8 |
| `SquareRootClosure.lean` | Def. 6.9, Rmk. 6.10, Thm. 6.11, Eq. (6.3), Thm. 6.12 (repaired Case (ii)) |
| `ChangCounterexample.lean` | Chang's MV-algebra refutation of unrepaired Thm. 6.12(ii) and both parts of Problem 6.15 (Open Problem) |
| `ClosureExamples.lean` | Exm. 6.4 ($n \ge 2$), Rmk. 6.13 (repaired (i)–(ii)), Exm. 7.2 ($n \ge 2$), Thm. 7.6 illustration |
| `DivisibleClosureExamples.lean` | Exm. 6.14 parts (1)–(9) (`pPowerRat`, `intOverRat`, `dyadicOverRat`, irrational $M(\alpha)$, Stone duality, finite products) |
| `ErrataCounterexamples.lean` | Counterexamples for Exm. 5.4(i), Exm. 6.4(i), Thm. 5.17, Prop. 7.5(ii), Thm. 7.6(i), Thm. 6.12(ii), Rmk. 6.13(iv), Exm. 7.2(i) |

### Reusable Upstream Modules (`PaperLib/GroupTheory/Nilpotent/`)

| Module | Reusable Theory |
| :--- | :--- |
| `PaperLib.GroupTheory.Nilpotent.MalcevRat` | Rational Mal'cev coordinates via Hall polynomials and Zariski density |
| `PaperLib.GroupTheory.Nilpotent.MalcevCompletion` | Directed-colimit Mal'cev completion of torsion-free locally nilpotent groups |
| `PaperLib.GroupTheory.Nilpotent.MalcevOrder` | Mal'cev bi-order extension theorem for torsion-free locally nilpotent overgroups |

## Formalization Notes

This note records mathematical statement discrepancies identified in the compiled LaTeX source `main.tex` (`arXiv:2306.06114`), together with compiling counterexamples constructed on canonical carriers under all standing assumptions of the paper and the repaired statements formalized in `Papers/arxiv_2306_06114/`.

### 1. Theorem 5.17 (`main.tex:604-612`)

- **Compiled statement**: For an MV-algebra $M = \Gamma(G, u)$ which is a subalgebra of an MV-algebra $N = \Gamma(H, u)$ with a strict square root, condition (i) states $N \cong \mathbf{C}(M)$ as equivalence to (ii) $\forall h \in H,\, \exists n,\, 2^n h \in G$ and (iii) $\forall x \in N,\, \exists n,\, x_1,\dots,x_{2^n} \in M,\, x = \sum_{k=1}^{2^n} x_k / 2^n$.
- **Discrepancy**: An abstract MV-algebra isomorphism $N \cong \mathbf{C}(M)$ does not constrain how $M$ sits inside $N$ via the inclusion embedding $j_N : M \hookrightarrow N$, and therefore does not imply (ii) or (iii). In the paper's proof (`main.tex:617, 623`), the authors use the closure universal map $\alpha : \mathbf{C}(M) \to N$ extending $j_N$, which holds when $(N, s, j_N)$ is a strict square root closure of $M$, not merely when $N$ is abstractly isomorphic to $\mathbf{C}(M)$.
- **Counterexample (`critTripleHom`, `crit_counterexample` in `ErrataCounterexamples.lean`)**: Take $G = \mathbb{Z} \times_{\mathrm{lex}} \mathbb{Z}$ and $H = \mathbb{D} \times_{\mathrm{lex}} \mathbb{D}$ with strong order unit $u = (1, 0)$, and embed $M = \Gamma(G, u)$ into $N = \Gamma(H, u)$ via $(a, b) \mapsto (a, 3b)$. Then $N$ admits a strict square root and is isomorphic as an MV-algebra (and pseudo MV-algebra) to $\mathbf{C}(M)$, yet $2^n (0, 1) \notin j_N(G)$ for every $n \in \mathbb{N}$ (and $(0, 1) \in N$ admits no dyadic Riesz-decomposition representation over $j_N(M)$).
- **Repaired formalization (`strictSquareRootClosure_criterion_tfae` in `StrictClosure.lean`)**: Condition (i) is formalized as `IsStrictSquareRootClosure s (UnitIntervalPseudoMV.mapHom ι)` for the inclusion embedding `ι : UnitalLatticeAddMonoidHom G H u v`, making (i), (ii), and (iii) equivalent.

### 2. Theorem 6.12(ii) (`main.tex:869-877`), Remarks 6.13(i)–(ii), (iv)–(v) (`main.tex:1016-1024`), Example 6.14(5) (`main.tex:1056`), and Problem 6.15 (Open Problem, `main.tex:1073-1075`)

- **Compiled statements**:
  1. Theorem 6.12(ii) asserts that any MV-algebra $M$ with $I_2 = \bigcap X(M)_2 = \{0\}$ admits a square root closure with $\mathbf{D}(M) \cong \mathbf{C}(M)$. Remark 6.13(i)–(ii) applies this to $\ge 3$-element linearly ordered MV-algebras and their products; Remark 6.13(v) and Example 6.14(5) claim $\mathbf{D}(M) = \mathbf{C}(M)$ for Chang's MV-algebra $\Gamma(\mathbb{Z} \times_{\mathrm{lex}} \mathbb{Z}, (1, 0))$.
  2. Remark 6.13(iv) (`main.tex:1022`) states for the two-element Boolean algebra $M_1 = \{0, 1\}$ that $X(M)_1 = \{0\}$, $X(M)_2 = M$, and $\mathbf{D}(M) = \mathbf{C}(M)$.
  3. Problem 6.15 (Open Problem, `main.tex:1073-1075`) asks whether every MV-algebra has a square root closure and, if so, whether $(M/I_1) \times \mathbf{C}(M/I_2)$ is its square root closure.
- **Discrepancy**:
  1. In Theorem 6.12(ii)'s proof (`main.tex:924-932`), the construction defines $\pi_1 \circ \varphi(x) = \bigvee_{i=1}^{2^n} (g(x_i) \wedge v) = 2^n \beta_1(x)$ for an arbitrary $2^n$-dyadic representation $x = \sum_{i=1}^{2^n} x_i/2^n$. However, for a general MV-algebra with $I_2 = \{0\}$ and $X(M)_1 \neq \emptyset$ (i.e. admitting proper Boolean prime ideals), the MV-algebra need not even possess any square root closure, because embeddings into strict MV-algebras $N_2$ and product algebras $B_2 \times N_2$ impose incompatible conditions on $r(0)$ when $M$ has no splitting Boolean element (Equation (6.3)).
  2. For $M_1 = \{0, 1\}$, every proper prime ideal is Boolean (`X(M_1)_1 = \{⊥\}` and `X(M_1)_2 = ∅`, so $M_1 \notin X(M_1)_2$ and $I_2 = M_1 \neq \{0\}$), while $\mathbf{D}(M_1) \cong M_1$ and $\mathbf{C}(M_1) \cong \Gamma(\mathbb{D}, 1)$ are not isomorphic.
- **Counterexamples (`ChangCounterexample.lean`; `changMV_counterexample_summary`, `booleanTwoElement_rmk_example_iv_refutation` in `ErrataCounterexamples.lean`)**:
  - On Chang's MV-algebra $M = \Gamma(\mathbb{Z} \times_{\mathrm{lex}} \mathbb{Z}, (1, 0))$, `I₂ = ⊥` (`changMV_nonBooleanPrimeNormalInf_eq_bot`), yet $X(M)_1$ is nonempty (`changMV_booleanPrimeNormalIdeals_nonempty`), Equation (6.3) fails (`changMV_not_hasBoolNonBoolSplit`), $M$ admits no square root closure (`changMV_not_hasSquareRootClosure`), and neither $\mathbf{C}(M)$ nor $(M/I_1) \times \mathbf{C}(M/I_2)$ is a square root closure (`changMV_not_isSquareRootClosure_quotientProd`). This also settles both parts of Problem 6.15 (Open Problem) in the negative.
  - On $M_1 = \Gamma(\mathbb{Z}, 1)$, `booleanTwoElement_rmk_example_iv_refutation` verifies `nonBooleanPrimeNormalIdeals M₁ = ∅`, `nonBooleanPrimeNormalInf M₁ = ⊤`, `booleanPrimeNormalIdeals M₁ = {⊥}`, `IsSquareRootClosure id (MVHom.id M₁)`, and `¬ Nonempty (MVEquiv M₁ (mvStrictSquareRootClosure M₁))`.
- **Repaired formalization (`SquareRootClosure.lean`, `ClosureExamples.lean`, `DivisibleClosureExamples.lean`)**: Case (ii) of Theorem 6.12 (`isSquareRootClosure_of_booleanPrimeNormalIdeals_eq_empty`, `squareRootClosure_classification`) and Remarks 6.13(i)–(ii) are formalized under the repaired hypothesis $X(M)_1 = \emptyset$ (equivalently $I_1 = M$, under which $I_2 = \{0\}$ automatically holds for representable MV-algebras). For Chang's MV-algebra, the valid strict square root closure identification $\mathbf{C}(M) \cong \Gamma(\mathbb{D} \times_{\mathrm{lex}} \mathbb{D}, (1, 0))$ from Example 6.14(5) is formalized as `ex5_strictClosure_changMV`.

### 3. Proposition 7.5(ii) Subdirect-Product Converse (`main.tex:1170-1171`)

- **Compiled statement**: For a symmetric representable pseudo MV-algebra $M = \Gamma(G, u)$ with $u/2 \in G$, the "Moreover" clause of Proposition 7.5(ii) states that if $M$ is a subdirect product of $\{\Gamma(G_i, u_i) \mid i \in I\}$ and $x = (x_i)_i \in M$, then $\sqrt{x}$ exists in $M$ if and only if $\sqrt{x_i}$ exists in $\Gamma(G_i, u_i)$ for each $i \in I$, and in either case $\sqrt{x} = (\sqrt{x_i})_i$.
- **Discrepancy**: Existence of $\sqrt{x_i}$ in each factor $\Gamma(G_i, u_i)$ implies $(x_i + u_i)/2 \in \Gamma(G_i, u_i)$ coordinatewise, but the resulting tuple $(\sqrt{x_i})_i$ in the direct product $\prod_{i \in I} \Gamma(G_i, u_i)$ need not belong to the subalgebra $M$ when the subdirect embedding is proper.
- **Counterexample (`EventuallyHalfIntSeq`, `eventuallyHalfIntMid`, `prop9_2_1_subdirect_counterexample` in `ErrataCounterexamples.lean`)**: Let $G \le \mathbb{D}^{\mathbb{N}}$ be the $\ell$-subgroup of sequences eventually equal to $m/2$ for some $m \in \mathbb{Z}$, with strong unit $u = (1, 1, \dots)$, and let $M = \Gamma(G, u)$ embedded subdirectly into $\prod_{k \in \mathbb{N}} \Gamma(\mathbb{D}, 1)$. Then $M$ is a symmetric MV-algebra with $u/2 \in G$; at $x = u/2 \in M$, every coordinate $x_k = 1/2$ has $\sqrt{x_k} = 3/4$ in $\Gamma(\mathbb{D}, 1)$, yet the constant sequence $3/4$ is not eventually of the form $m/2$, so $\sqrt{x}$ does not exist in $M$.
- **Repaired formalization (`ElementSquareRoot.lean`)**: `isElementSquareRoot_coord_of_subdirect` proves coordinatewise necessity, `hasElementSquareRoot_iff_coord_mem_range_of_subdirect` proves equivalence under the missing hypothesis that a witness $a \in M$ maps to $(\sqrt{x_i})_i$, and `hasElementSquareRoot_pi_iff` records the unconditional coordinatewise equivalence for full direct products.

### 4. Theorem 7.6(i) (`main.tex:1249`)

- **Compiled statement**: Under $M = \Gamma(G, u)$ an MV-algebra with $u/2 \in G$, Theorem 7.6(i) claims that $X_1 = \{x \in M \mid \sqrt{x} \text{ exists}\}$ is a subalgebra of $M$ and $X_1$ has the weak square root property.
- **Discrepancy**: $X_1$ is closed under $0$, negation, and truncated addition, so it is a subalgebra of $M$. However, the proof (`main.tex:1256-1259`) only establishes closure under the MV-algebra operations; for $x \in X_1$, its square root $\sqrt{x} \in M$ need not lie in $X_1$ (nor need $X_1$ admit an intrinsic weak square root), which is precisely why part (ii) iterates $X_{n+1} = \{x \in X_n \mid \sqrt{x} \text{ exists}\}$ to form $X = \bigcap_{n \in \mathbb{N}} X_n$.
- **Counterexample (`thm9_4_counterexample` in `ErrataCounterexamples.lean`)**: In $M_4 = \Gamma(\mathbb{Z}, 4) \cong \Gamma(\frac{1}{4}\mathbb{Z}, 1)$, $u/2 = 2 \in \mathbb{Z}$, and $X_1 = \{0, 2, 4\}$. Here $x = 2 \in X_1$ has unique square root $a = 3$ in $M_4$, yet $a \notin X_1$ (since $2c = 3 + 4 = 7$ has no integer solution). Thus $X_1$ does not satisfy `HasWeakSquareRootProperty` and admits no intrinsic weak square root (`¬ HasWeakSquareRoot X₁`).
- **Repaired formalization (`GreatestWeakSquareRoot.lean`)**: `elementSquareRootSubalgebra` formalizes that $X_1$ is a subalgebra of $M$, while the weak square root property and existence of a weak (and strict) square root are established for the descending intersection `greatestWeakSquareRootSubalgebra` ($X = \bigcap_{n \in \mathbb{N}} X_n$) in `hasWeakSquareRootProperty_greatestWeakSquareRootSubalgebra`, `isGreatest_greatestWeakSquareRootSubalgebra_property`, and `isGreatest_greatestWeakSquareRootSubalgebra`.

### 5. Example 5.4(i) (`main.tex:214`)

- **Compiled statement**: In Example 5.4(i), the authors state that $G_1 = \mathbb{Z} \times_{\mathrm{lex}} \mathbb{Z} \times_{\mathrm{lex}} \mathbb{Z}$ embeds into "linearly ordered divisible $\ell$-groups $G_2 = \mathbb{D} \times_{\mathrm{lex}} \mathbb{D} \times_{\mathrm{lex}} \mathbb{D}$, $G_3 = \mathbb{Q} \times_{\mathrm{lex}} \mathbb{Q} \times_{\mathrm{lex}} \mathbb{Q}$, and $G_4 = \mathbb{R} \times_{\mathrm{lex}} \mathbb{R} \times_{\mathrm{lex}} \mathbb{R}$", where $\mathbb{D} = \{m/2^n \mid m \in \mathbb{Z},\, n \in \mathbb{N}\}$ is the group of dyadic rationals.
- **Discrepancy**: While $G_3$ and $G_4$ are divisible $\ell$-groups, $G_2 = \mathbb{D} \times_{\mathrm{lex}} \mathbb{D} \times_{\mathrm{lex}} \mathbb{D}$ is linearly ordered and $2$-divisible, not divisible: dividing the first coordinate by an odd integer $n \ge 3$ leaves $\mathbb{D}$. Two-divisibility suffices for the example's conclusions ($G_1, G_2 \in \mathcal{RDG}$ and $H \times_{\mathrm{lex}} G_2 \in \mathcal{RDG}$), since $\mathcal{RDG}$ only requires representable $2$-divisible embeddings.
- **Counterexample (`heisenbergDyadic_not_divisible_counterexample` in `ErrataCounterexamples.lean`)**: Verifies `IsTwoDivisible (Additive (TauCeti.HeisenbergGroup dyadicRat))` while proving that no element $x \in G_2$ satisfies $3 \cdot x = (1, 0, 0)$ (since $3 m = 2^k$ has no integer solutions), so `¬ Group.IsDivisible (TauCeti.HeisenbergGroup dyadicRat)`.
- **Repaired formalization (`RDGExamples.lean`)**: `isTwoDivisible_heisenbergDyadic`, `isRDG_heisenbergDyadic`, and `isRDG_addSubgroup_real_lex_heisenberg` formalize $2$-divisibility and $\mathcal{RDG}$ membership for $G_2$ and $H \times_{\mathrm{lex}} G_2$, while `isDivisible_heisenbergGroup_of_field` and `exists_nsmul_eq_heisenbergGroup_of_field` prove full $n$-divisibility of $G_3 = H_3(\mathbb{Q})$ and $G_4 = H_3(\mathbb{R})$.

### 6. Example 6.4(i) (`main.tex:691-693`) at $n = 1$

- **Compiled statement**: Under the paper's convention $\mathbb{N} = \{1, 2, \dots\}$ (`main.tex:119, 1099`), for any non-empty set $S$ and $n \in \mathbb{N}$, taking $A_i = M_n = \{0, 1/n, \dots, n/n\}$ for every $i \in S$, the MV-algebra $\prod_{i \in S} A_i$ is asserted to be Boolean subdirectly irreducible and to admit no square root.
- **Discrepancy**: At $n = 1$, $M_1 = \{0, 1\}$ is the two-element Boolean algebra (`booleanTwoElement_isBoolean`), so both $M_1$ and every direct power $\prod_{i \in S} M_1$ admit a square root (`id`), and whenever $S$ is non-empty, $\prod_{i \in S} M_1$ is a non-trivial Boolean algebra and hence not Boolean subdirectly irreducible.
- **Counterexample (`example691_n_eq_one_counterexample` in `ErrataCounterexamples.lean`)**: For $M_1 = \Gamma(\mathbb{Z}, 1)$ and any non-empty type $S$, proves `HasSquareRoot M₁`, `¬ IsBooleanSubdirectlyIrreducible M₁`, `HasSquareRoot (∀ _ : S, M₁)`, and `¬ IsBooleanSubdirectlyIrreducible (∀ _ : S, M₁)`.
- **Repaired formalization (`ClosureExamples.lean`)**: `isBooleanSubdirectlyIrreducible_unitInterval_int`, `not_hasSquareRoot_unitInterval_int`, `isBooleanSubdirectlyIrreducible_pi_unitInterval_int`, and `not_hasSquareRoot_pi_unitInterval_int` carry the sharp repaired hypothesis `hn : 2 ≤ n`.

### 7. Example 7.2(i) and Theorem 7.6 illustration (`main.tex:1098-1099, 1282`) at $n = 1$

- **Compiled statement**: For $M_{2n-1} = \Gamma(\frac{1}{2n-1}\mathbb{Z}, 1)$ with $n \in \mathbb{N}$ ($n \ge 1$), Example 7.2(i) asserts that $2(n-1)/(2n-1)$ has no square root in $M_{2n-1}$, and the illustration after Theorem 7.6 (`main.tex:1282`) states that $(1/(2n-1))' = 2(n-1)/(2n-1) \notin X_1$ so $X_1$ is not a subalgebra of $M_{2n-1}$.
- **Discrepancy**: At $n = 1$, $M_{2n-1} = M_1 = \{0, 1\}$ and $2(n-1)/(2n-1) = 0$ admits the element square root $\sqrt{0} = 0$ (since $0 \odot 0 = 0$ and $y \odot y \le 0 \implies y = 0$ in $\{0, 1\}$). Consequently $X_1 = \{x \in M_1 \mid \sqrt{x} \text{ exists}\} = M_1$ is the full subalgebra `⊤` of $M_1$.
- **Counterexample (`example9_2_odd_n_eq_one_counterexample` in `ErrataCounterexamples.lean`)**: Proves `IsElementSquareRoot (0 : M₁) 0`, `HasElementSquareRoot (0 : M₁)`, `IsElementSquareRoot (1 : M₁) 1`, and `∃ S : PseudoMVSubalgebra M₁, (S : Set M₁) = {x : M₁ | HasElementSquareRoot x}`.
- **Repaired formalization (`ClosureExamples.lean`)**: `unitIntervalInt_odd_elementSquareRoots` carries the sharp repaired hypothesis `hn : 2 ≤ n`.
