# Existence and Uniqueness of Maximal Elements for Preference Relations: Variational Approach

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Orestes Bueno, John Cotrina, and Yboon García, *"Existence and uniqueness of maximal elements for preference relations: Variational approach"* (`arXiv:2301.12329v1`).

## Formalization Notes

The notes below record minor statement discrepancies identified while formalizing Orestes Bueno, John Cotrina, and Yboon García, *"Existence and uniqueness of maximal elements for preference relations: Variational approach"* (`arXiv:2301.12329v1`). Every item is accompanied by both the repaired formal statement and a formal counterexample on canonical carriers inside `namespace Papers.arxiv_2301_12329`.

## Source & Attribution

- **Title**: *Existence and uniqueness of maximal elements for preference relations: Variational approach*
- **Author(s)**: Orestes Bueno, John Cotrina, Yboon García
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2301.12329 (`arXiv:2301.12329v1`); arXiv math.OC (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, lemmas, propositions, theorems, corollaries, examples, and counterexamples in `arXiv:2301.12329v1` are formalized inside `namespace Papers.arxiv_2301_12329` and verified with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

Where a theorem in `arXiv:2301.12329v1` requires an omitted structural hypothesis (such as transitivity in Lemma 3.14 and Theorem 3.17, or non-maximality of iterates in Theorem 4.8), both the amended theorem and a formal counterexample to the literal statement are proved; see `## Formalization Notes` for full details.

## Module Overview

- **[`Papers/arxiv_2301_12329/`](Papers/arxiv_2301_12329/)**: Top-level module re-exporting all five formalization components.
- **[`Preliminaries.lean`](Papers/arxiv_2301_12329/Preliminaries.lean)** (Section 2):
  - Subset-restricted strict contour sets (`strictUpperContourSetOn`, `strictLowerContourSetOn`).
  - The $m$-finite intersection property (`HasMFIP`, `HasMFIPOn`) and finite intersection property (`HasFIP`, `HasFIPOn`), equivalence with finite intersections of upper contour sets (Remark 2.2), propagation from $2$-FIP and transitivity (Proposition 2.3, Corollary 2.4), and separation examples (Examples 2.5 and 2.6).
  - Strict-contour convexity (`IsStrictConvexPreferenceRel`, `IsStrictConvexPreferenceRelOn`), equivalence with weak-contour convexity for rational preference relations (Proposition 2.7), and non-rational separation examples (Examples 2.8 and 2.9).
  - Upper/lower semicontinuity and continuity of binary relations (`IsUpperSemicontinuousRel`, `IsLowerSemicontinuousRel`, `IsContinuousRel`), closed-graph correspondences (`IsClosedRelGraph`), upper hemicontinuity from bounded range and closed graph, and lower hemicontinuity of strict contour correspondences via open fibres.
- **[`NormalCones.lean`](Papers/arxiv_2301_12329/NormalCones.lean)** (Section 3 intro & Section 3.1):
  - Maxima $\mathscr{M}_\succeq(S)$ (`prefMaximaSet`) and maximal elements $\mathscr{ME}_\succeq(S)$ (`prefMaximalSet`), inclusion and equality under completeness, and contour-set characterizations.
  - Set-valued Stampacchia and Minty variational inequality solution sets (`svipSolSet`, `mvipSolSet`).
  - Unconstrained normal cone $\mathscr{N}_A(x)$ (`setNormalCone`) and preference normal cone $N(x) = \mathscr{N}_{U^s(x)}(x)$ (`prefNormalCone`), dual characterization under completeness (Lemma 3.1), explicit example (Example 3.2), planar subspace counterexample (Remark 3.3), non-triviality under strict-contour convexity (Lemma 3.4), and closed graph under upper semicontinuity (Proposition 3.5).
  - Strict preference normal cone $N^*(x)$ (`strictPrefNormalCone`), convexity from non-empty $N^*$ values under rationality (Proposition 3.6), decomposition $N(x) = N^*(x) \cup \{0\}$ under lower semicontinuity (Proposition 3.7), and planar counterexample without lower semicontinuity (Example 3.8).
- **[`ExistenceUniqueness.lean`](Papers/arxiv_2301_12329/ExistenceUniqueness.lean)** (Sections 3.2 & 3.3):
  - Unit-sphere preference normal hull $T(x) = \mathrm{conv}(N(x) \cap S[0, 1])$ (`unitNormalHull`), closed graph, upper hemicontinuity, and non-emptiness (Proposition 3.9).
  - Milasi–Scopelliti correspondence counterexample on $[0, 1] \times \{0\} \subseteq \mathbb{R}^2$ (Remark 3.10).
  - Inclusion $\mathrm{SVIP}(T, X) \subseteq \mathscr{ME}_\succeq(X)$ (Proposition 3.11), existence of $\mathrm{SVIP}$ solutions via Kakutani's fixed-point theorem, and existence of maximal elements on nonempty compact convex subsets for continuous $\text{convex}^s$ relations (Theorem 3.12, Remark 3.13).
  - Necessary and sufficient Minty variational inequality conditions for unique maximal elements (Lemma 3.14, Example 3.15, Proposition 3.16, Theorem 3.17, Remark 3.18).
- **[`PlastriaNormalCone.lean`](Papers/arxiv_2301_12329/PlastriaNormalCone.lean)** (Section 4.1):
  - Plastria-like normal cone $N_f(x)$ (`plastriaNormalCone`), non-conic examples (Example 4.1), closed graph under upper semicontinuity (Proposition 4.2), characterization of maximal elements via $0 \in N_f(x)$ (Proposition 4.3), normalized selection from $N^*(x_0)$ into $N_f(x_0)$ (Proposition 4.4), and utility-function / Plastria lower subdifferential specialization (Remark 4.5).
- **[`PlastriaAlgorithm.lean`](Papers/arxiv_2301_12329/PlastriaAlgorithm.lean)** (Section 4.2):
  - Quasi-Fejér monotone convergence in Hilbert spaces (Theorem 4.6), the generalized steepest-descent algorithm setup (`IsPlastriaDescentSetup`, `IsPlastriaDescentSeq`, Example 4.7), norm convergence to a global maximal element on $\mathbb{R}^n$ (Theorem 4.8), and quasiconcave Lipschitz utility specialization (Remark 4.9).

## 1. Hemicontinuity Direction of $L^s$ under Lower Semicontinuity (Section 2, line 295)

- **Source statement (`main.tex`, line 295)**:
  > "if the binary relation $\succeq$ on $\mathbb{R}^n$ is upper (resp. lower) semicontinuous then $U^s : \mathbb{R}^n \rightrightarrows \mathbb{R}^n$ (resp. $L^s$) has open fibres, hence it is lower (resp. upper) hemicontinuous."
- **Formalization note**: As stated in line 293, having open fibres implies *lower* hemicontinuity. When $\succeq$ is lower semicontinuous, $U^s(x)$ is open for every $x$, so the fibre $(L^s)^{-1}(y) = \{x \mid y \in L^s(x)\} = U^s(y)$ is open and $L^s$ is *lower* hemicontinuous (`IsLowerSemicontinuousRel.lowerHemicontinuous_strictLowerContourSet` in `Preliminaries.lean`), rather than upper hemicontinuous.
- **Counterexample**: The usual weak order $(\cdot \ge \cdot)$ on $\mathbb{R}$ and on $\mathbb{R}^1$ (`EuclideanSpace ℝ (Fin 1)`) is continuous (hence lower semicontinuous), yet $L^s(x) = (-\infty, x)$ fails upper hemicontinuity at $0$ since $L^s(0) = (-\infty, 0)$ is open while $0 \in L^s(\varepsilon / 2)$ for every $\varepsilon > 0$ (`not_upperHemicontinuous_strictLowerContourSet_ge`, `not_upperHemicontinuous_strictLowerContourSet_euclideanSpace_one` in `Preliminaries.lean`).

## 2. Transitivity Hypothesis in Lemma 3.14 and Theorem 3.17 (Section 3.3, lines 581–619)

- **Source statement (`main.tex`, Lemma 3.14  and Theorem 3.17 )**: Both results assume only that $\succeq$ is complete, arguing in the proof of Lemma 3.14 that completeness plus $\hat{x} \in \mathscr{ME}_\succeq(X)$ and $y \in X \setminus \mathscr{ME}_\succeq(X)$ yields $\hat{x} \in U^s(y)$ (i.e., $\hat{x} \succ y$).
- **Formalization note**: Completeness and $\hat{x} \in \mathscr{ME}_\succeq(X)$ ensure $\hat{x} \succeq y$, but do not exclude indifference ($\hat{x} \succeq y$ and $y \succeq \hat{x}$) when $z \succ y$ and $\hat{x} \succ z$. Adding transitivity—i.e., assuming $\succeq$ is rational (`Order.IsPreferenceRel R`)—ensures $\hat{x} \succ y$, restoring both Lemma 3.14 (`IsPreferenceRel.inner_le_zero_of_mem_prefMaximalSet`) and Theorem 3.17 (`IsPreferenceRel.prefMaximalSet_eq_singleton_iff_eq_mvipSolSet`) in `ExistenceUniqueness.lean`.
- **Counterexample**: On $\mathbb{R}$ (`completeNonTransCounterexampleRel` in `ExistenceUniqueness.lean`), define $\succeq$ to agree with $(\cdot \ge \cdot)$ on $\mathbb{R} \setminus \{0\}$, with $0 \succeq x$ for all $x \in \mathbb{R}$ and $1 \succeq 0$ (so $0$ and $1$ are indifferent while $2 \succ 1$ and $0 \succ 2$). This relation is complete on $\mathbb{R}$ and has unique maximal element $\mathscr{ME}_\succeq(\mathbb{R}) = \{0\}$, yet $U^s(1) = (1, +\infty)$, $N(1) = (-\infty, 0]$, and taking $y = 1$, $y^* = -1 \in N(1)$ gives $\langle y^*, 0 - 1 \rangle = 1 > 0$, so $\mathrm{MVIP}(N, \mathbb{R}) = \emptyset \ne \{0\}$ (`not_lemma314_and_not_theorem317_completeNonTransCounterexampleRel`, `not_lemma314_and_not_theorem317_euclideanSpace_one`).

## 3. Nonzero Guard in Example 3.15 and Example 4.1 (Section 3.3, line 597 & Section 4.1, line 647)

- **Source statement (`main.tex`, Example 3.15 , line 597, reused in Example 4.1, line 647)**:
  $$x \succeq y \iff (x, y) = (0, 0) \vee (x \ge y \wedge x \ne 0).$$
- **Formalization note**: In the second disjunct, $y = 0$ is not excluded when $x > 0$, so every $y > 0$ satisfies $y \succeq 0$ and $\neg(0 \succeq y)$, giving $U^s(0) = (0, +\infty)$ and $\mathscr{ME}_\succeq(\mathbb{R}) = \emptyset$ under the literal formula (`example315LiteralRel` in `ExistenceUniqueness.lean`; `example41RawRel`, `plastriaNormalCone_example41RawRel_func1`, `plastriaNormalCone_example41RawRel_func2` in `PlastriaNormalCone.lean`). Conjoining $y \ne 0$ to the second disjunct (`example315Rel`, `example41Rel`) isolates $0$ so that $U^s(0) = \emptyset$, $\mathscr{ME}_\succeq(\mathbb{R}) = \{0\}$, and every contour and Plastria-like normal cone formula in Examples 3.15 and 4.1 holds verbatim.

## 4. Transitivity of $\succeq$ vs. $\succ$ in the Algorithm Remark (Section 4.2, line 788)

- **Source statement (`main.tex`, line 788)**:
  > "Also, items (b) and (d) of assumption 2 imply the transitivity of $\succeq$."
- **Formalization note**: Items (2)(b) and (2)(d) characterize the strict preference part $\succ$ via $f$, implying transitivity of $\succ$ (`isTrans_strictPart_of_setup_cond_d` in `PlastriaAlgorithm.lean`), and implying transitivity of $\succeq$ when $\succeq$ is complete (`isTrans_of_setup_cond_d_of_complete`). Without completeness, a symmetric non-transitive relation paired with $f \equiv 0$ satisfies conditions (2)(a)–(e) without $\succeq$ being transitive (`exists_setup_conds_not_isTrans`).

## 5. Non-Termination Condition and Norm Bound in Theorem 4.8 (Section 4.2, lines 793–826)

- **Source statement (`main.tex`, lines 793–797 & 801)**: Line 793 writes:
  > "From now on, we assume that the sequence $\{x_k\}$ generated by the algorithm is infinite, that is $x_k^* \ne 0$, for all $k \in \mathbb{N}$."
  Line 801 writes $\|x_{k+1} - x_k\|^2 = \theta_k^2 \|x_k^*\|^2 = L^2 \theta_k^2$ where $\|x_k^*\| \le L$.
- **Formalization note**: By definition of the Plastria-like normal cone (line 638), $N_f(x) = \mathbb{R}^n$ whenever $x \in \mathscr{ME}_\succeq(\mathbb{R}^n)$, so nonzero directions $x_k^* \in N_f(x_k)$ with $\|x_k^*\| \le L$ exist even at maximal elements (unlike $N^*(x)$). For example, for the constant utility $u \equiv 0$ on $\mathbb{R}^1$ ($L = 1$), starting at $x_0 = 0 \in \mathscr{ME}_\succeq(\mathbb{R}^1)$ with $x_k^* = 1 \in N_f(x_k)$ and $\theta_k = 1 / (k + 1)$ gives $x_k^* \ne 0$ for all $k$ while $x_k \to -\infty$ (`exists_plastriaDescentSeq_ne_zero_not_tendsto` in `PlastriaAlgorithm.lean`). Replacing $x_k^* \ne 0$ with the non-maximality condition $x_k \notin \mathscr{ME}_\succeq(\mathbb{R}^n)$ for all $k$ yields norm convergence to a global maximal element (`plastriaDescent_tendsto`), and unconditionally either some iterate $x_k$ is maximal or the sequence converges to a maximal element (`plastriaDescent_dichotomy`). In line 801, $\theta_k^2 \|x_k^*\|^2 \le L^2 \theta_k^2$ suffices identically for summability of $\sum \|x_{k+1} - x_k\|^2$.
