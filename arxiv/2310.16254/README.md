# Directional Differentiability of the Metric Projection Operator in Hilbert Spaces and Hilbertian Bochner Spaces

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jinlu Li, Li Cheng, Lishan Liu, and Linsen Xie, *Directional Differentiability of the Metric Projection Operator in Hilbert Spaces and Hilbertian Bochner Spaces* (`arXiv:2310.16254`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The following four statement discrepancies appear in `main.tex` (`arXiv:2310.16254`). Each item is illustrated by a compiling counterexample in `Papers/arxiv-2310.16254/Errata.lean` and stated in amended form in the main modules.

1. **Proposition 1.1(iii), Equation `(1.6)` (`main.tex`, line 111)**
   - **Source statement**: For $x \in H$ and $u \in C$, $u = P_C x \Leftrightarrow \langle x - u, u - z \rangle \ge \|x - u\|^2$ for all $z \in C$.
   - **Note**: The second argument of the inner product should be $x - z$ rather than $u - z$. Because $\langle x - u, x - z \rangle = \|x - u\|^2 + \langle x - u, u - z \rangle$, setting $z = u \in C$ when $x \notin C$ yields $\langle x - u, u - u \rangle = 0 < \|x - u\|^2$.
   - **Counterexample and formalization**: `counterexample_eq_1_6` in `Errata.lean` ($H = \mathbb{R}$, $C = \{0\}$, $x = 1$, $u = 0$, $z = 0$); repaired equivalence `eq_metricProj_iff_inner_ge_sq` in `Defs.lean`.

2. **Lemma 6.1(i)–(ii) (`main.tex`, lines 741–762)**
   - **Source statement**: With the trigonometric orthonormal basis `(6.1)`/`(6.3)` ($e_1(t) = 1/\sqrt{2\pi}$, $e_{2m}(t) = \cos(mt)/\sqrt{\pi}$, $e_{2m+1}(t) = \sin(mt)/\sqrt{\pi}$ for $m \ge 1$), Lemma 6.1(i) states that for $g \in K \cap O$, $M_g \supseteq \{1, 3, 5, \ldots\}$ and $n \notin M_g$ implies $n$ is even (with matching cosine coefficients), while Lemma 6.1(ii) states that for $g \in K \cap E$, $M_g \supseteq \{2, 4, 6, \ldots\}$ and $n \notin M_g$ implies $n$ is odd; both parts also omit the condition $0 < \sum_{n \in M_g} \langle f, e_n \rangle^2$ distinguishing $f \ne g$ from $f = g$.
   - **Note**: In the numbering `(6.1)`/`(6.3)`, cosine basis functions carry even indices $2m$ ($m \ge 1$) and sine basis functions carry odd indices $2m + 1$ ($m \ge 1$). Thus an odd function $g \in K \cap O$ vanishes on $e_1$ and $e_{2m}$ ($M_g \supseteq \{1, 2, 4, 6, \ldots\}$) and has potentially nonzero coefficients at odd indices $2m + 1 \ge 3$ (sine terms), whereas an even function $g \in K \cap E$ vanishes on $e_{2m+1}$ ($M_g \supseteq \{3, 5, 7, \ldots\}$).
   - **Counterexample and formalization**: `counterexample_lemma_6_1_i` in `Errata.lean` ($g = e_3$, i.e. $g(t) = \sin(t)/\sqrt{\pi} \in K \cap O \setminus \{0\}$, for which $\langle g, e_3 \rangle = 1 \ne 0$ and $\langle g, e_2 \rangle = 0$); repaired characterizations `lemma_6_1_i` and `lemma_6_1_ii` in `TrigL2.lean`.

3. **Corollary 6.2(c)–(d) (`main.tex`, lines 783–787)**
   - **Source statement**: For $f \in L^2([-\pi, \pi]) \setminus (K \cup K^{\bowtie})$, Corollary 6.2(c) writes $g(t) = P_K(f)(t) = \frac{1}{\pi}\sum_{n=1}^\infty (\int_{-\pi}^\pi \sin(ns) f(s)\,ds)\sin(nt)$ when $f$ is odd, and Corollary 6.2(d) writes the analogous untruncated constant-plus-cosine series when $f$ is even.
   - **Note**: As noted in the proof of Corollary 6.2 (`main.tex`, lines 791–795), negative Fourier coefficients must be truncated to zero via $\max(0, \cdot)$; without truncation, the displayed series equals $f$ rather than $P_K(f)$ whenever $f$ has a negative Fourier coefficient.
   - **Counterexample and formalization**: `counterexample_corollary_6_2_c` in `Errata.lean` ($f = e_3 - e_5$, representing $(\sin(t) - \sin(2t))/\sqrt{\pi} \in O \setminus (K \cup K^{\bowtie})$, where $P_K(f) = e_3 \ne f$); repaired series limits `corollary_6_2_iii` and `corollary_6_2_iv` in `TrigL2.lean`.

4. **Corollary 7.1(iii) (`main.tex`, lines 950–955)**
   - **Source statement**: For $g \in \partial K \setminus \{\theta\}$ and $f \in L_2(S; \mathbb{H})$, $f \in P_K^{-1}(g)$ with $f \ne g$ if and only if $\langle f(s), b_n \rangle < 0$ when $\langle g(s), b_m \rangle = 0$ and $\langle f(s), b_n \rangle = \langle g(s), b_n \rangle$ when $\langle g(s), b_m \rangle \ge 0$ for $\mu$-almost all $s \in S$ and all $n \in \mathbb{N}$.
   - **Note**: On $\{s \in S : \langle g(s), b_n \rangle = 0\}$, the projection characterization from Proposition 7.2 requires $\langle f(s), b_n \rangle \le 0$ rather than strict inequality $< 0$ (since $f$ can vanish on part or all of $\{s : \langle g(s), b_n \rangle = 0\}$ for a given $n$ while differing from $g$ on another coordinate or subset of positive measure); in addition, the right-hand side must retain $f \ne g$, use matching basis index $b_n$, and separate $\langle g(s), b_n \rangle = 0$ from $\langle g(s), b_n \rangle > 0$.
   - **Counterexample and formalization**: `counterexample_corollary_7_1_iii` in `Errata.lean` ($S = \mathrm{Bool}$ with uniform probability measure, $g = \mathbf{1}_{\{\mathrm{true}\}} \otimes e_1 \in \partial K \setminus \{0\}$, $f = \mathbf{1}_{\{\mathrm{true}\}} \otimes e_1 - \mathbf{1}_{\{\mathrm{false}\}} \otimes e_2 \in P_K^{-1}(g) \setminus \{g\}$, where $\langle g(\mathrm{false}), e_1 \rangle = 0$ and $\langle f(\mathrm{false}), e_1 \rangle = 0$); repaired equivalence `corollary_7_1_iii` in `BochnerSpaces.lean`.

### Clarified Implicit Hypotheses

- **Proposition 7.4(ii) (`main.tex`, lines 982–1005)**: The source proof chooses a measurable set $A \in \mathcal{A}$ with $\mu(A) = 1/2$ to show that $\{1_S \otimes b_n\}$ is not a Hilbert basis of $L_2(S; \mathbb{H})$. On a one-point (or $\mu$-trivial) probability space, every element of $L_2(S; \mathbb{H})$ is $\mu$-almost everywhere constant and $\{1_S \otimes b_n\}$ is in fact a Hilbert basis. In `BochnerSpaces.lean`, `topologicalClosure_span_constBasisLp_ne_top` and `not_exists_hilbertBasis_constBasisLp` explicitly assume the weaker, necessary and sufficient nontriviality hypothesis `∃ A : Set S, MeasurableSet A ∧ 0 < μ A ∧ μ A < 1` (generalizing the source proof's $\mu(A) = 1/2$ assumption).

## Source & Attribution

- **Title**: *Directional Differentiability of the Metric Projection Operator in Hilbert Spaces and Hilbertian Bochner Spaces*
- **Author(s)**: Jinlu Li, Li Cheng, Lishan Liu, Linsen Xie
- **Copyright**: Copyright © 2023 Jinlu Li, Li Cheng, Lishan Liu, Linsen Xie (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.16254v1 (`arXiv:2310.16254v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Results

Every definition, identity, lemma, proposition, theorem, corollary, and remark in `main.tex` (`Sections 1–7`) is formalized unconditionally under standard Lean axioms inside `namespace Papers.arxiv_2310_16254`:

- **Section 1** (`Defs.lean`, `InverseAndGeneral.lean`): Moduli of convexity and smoothness of real Hilbert spaces (`(1.1)`–`(1.2)`), Gâteaux directional differentiability of the Hilbert norm on the unit sphere (`(1.3)`), best approximation and basic variational principles (`Proposition 1.1(i)–(iii)`, `(1.4)`–`(1.6)`), strong monotonicity (`Proposition 1.1(iv)`, `(1.7)`), strict nonexpansiveness dichotomy (`Proposition 1.1(v)`, `(1.8)`), and continuity of the distance function (`Proposition 1.1(vi)`).
- **Section 2** (`Defs.lean`, `InverseAndGeneral.lean`): Decomposition of `H` into fibers `P_C⁻¹(y)` and closed convex cone structure (`Lemma 2.1`), internal and cuticle points (`Definition 2.1`), exterior projections and fibers of closed balls (`Lemma 2.2`, `Proposition 2.1`), internal/cuticle points and fibers of proper closed subspaces (`Proposition 2.2`, `Definition 2.2`, `Proposition 2.3`), and dual cones and ray translations (`Definition 2.3`, `Lemma 2.3`, `Corollary 2.1`).
- **Section 3** (`Defs.lean`, `InverseAndGeneral.lean`): Gâteaux directional derivatives (`Definition 3.1`, `(3.1)`–`(3.3)`), exterior radial directions (`Proposition 3.1`), line-segment directions (`Lemma 3.1`), characterization of constant projections (`Lemma 3.2`) and existence of a differentiable direction (`Corollary 3.1`), positive homogeneity (`Lemma 3.3`), and differentiability on interiors of fibers (`Proposition 3.2`) and of `C` (`Proposition 3.3`).
- **Section 4** (`Defs.lean`, `BallsAndBases.lean`): Partition of `H \ {0}` into outward and inward directions at sphere points (`Lemma 4.1`), full Gâteaux directional differentiability of `P_{B(c, r)}` (`Theorem 4.1`), and specialization to the closed unit ball `B` (`Corollary 4.1`).
- **Section 5** (`BallsAndBases.lean`): Series formulas for `P'_B` in an orthonormal basis (`Proposition 5.1`), topological interiors of the positive cone `K` and dual cone `K^{⋈}` in finite vs. infinite dimensions (`Lemma 5.1`), projection fibers `P_K⁻¹(y)` (`Lemma 5.2`, `Corollary 5.1`), and directional derivatives of `P_K` (`Theorem 5.1`).
- **Section 6** (`TrigBasis.lean`, `TrigL2.lean`): Orthonormality and completeness of the real trigonometric system in `L^2([-\pi, \pi])` (`(6.1)`–`(6.3)`), directional derivatives of `P_B` (`Proposition 6.1`), empty interiors of `K` and `K^{⋈}` (`Corollary 6.1`), odd and even `L^2` subspaces (`(I)`–`(II)`), fiber characterizations (`Lemma 6.1`), positive-cone projections (`Corollary 6.2`), and directional derivatives of `P_K` (`Corollary 6.3`).
- **Section 7** (`BochnerSpaces.lean`): Normalized simple-function isometric embeddings (`Subsection 7.1`, `(7.1)`), directional derivatives of `P_B` in `L_2(S; H)` (`Proposition 7.1`), Parseval-Bochner series identities (`(7.2)`–`(7.4)`), coordinatewise projection onto the pointwise positive cone `K` (`Proposition 7.2`, `(7.6)`), fiber characterizations and directional derivatives of `P_K` (`Corollary 7.1`, `Remark 7.1`, `Proposition 7.3`), and orthogonal projection and directional derivatives onto the constant-function subspace `D` (`Proposition 7.4`, `Theorem 7.1`, `Theorem 7.2`).

Four minor statement discrepancies in the source preprint are documented with compiling counterexamples and amended statements in `## Formalization Notes` and `Papers/arxiv-2310.16254/Errata.lean`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2310_16254/` | Root umbrella module re-exporting all submodules |
| `Papers/arxiv-2310.16254/Defs.lean` | Core definitions (`metricProj`, `HasGateauxDirDerivAt`, `internalPoints`, `cuticlePoints`, `IsConeAt`, `dualConeAt`, `outwardDirs`, `inwardDirs`) and `Proposition 1.1` |
| `Papers/arxiv-2310.16254/InverseAndGeneral.lean` | Section 1 (`(1.1)`–`(1.3)`), Section 2 (`Lemma 2.1`–`Corollary 2.1`), Section 3 (`Proposition 3.1`–`Proposition 3.3`) |
| `Papers/arxiv-2310.16254/BallsAndBases.lean` | Section 4 (`Lemma 4.1`, `Theorem 4.1`, `Corollary 4.1`) and Section 5 (`Proposition 5.1`, `Lemma 5.1`, `Lemma 5.2`, `Corollary 5.1`, `Theorem 5.1`) |
| `Papers/arxiv-2310.16254/TrigBasis.lean` | Subsection 6.1 (`trigHilbertBasis`, `tendsto_trig_partialSum`, `norm_sq_l2_trig_eq_tsum`, `Proposition 6.1`) |
| `Papers/arxiv-2310.16254/TrigL2.lean` | Subsection 6.2 (`Corollary 6.1`, `Lemma 6.1`, `Corollary 6.2`, `Corollary 6.3`) |
| `Papers/arxiv-2310.16254/BochnerSpaces.lean` | Section 7 (`indicatorUnitLpₗᵢ`, `Proposition 7.1`, `Proposition 7.2`, `Corollary 7.1`, `Remark 7.1`, `Proposition 7.3`, `Proposition 7.4`, `Theorem 7.1`, `Theorem 7.2`) |
| `Papers/arxiv-2310.16254/Errata.lean` | Compiling counterexamples for the four source statement discrepancies in `## Formalization Notes` |
