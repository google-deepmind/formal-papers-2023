# Absorbing Games with Irrational Values (`arXiv:2307.03570`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of Miquel Oliu-Barton's paper *Absorbing games with irrational values*, proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record minor statement and proof-exposition discrepancies identified while formalizing Miquel Oliu-Barton, *Absorbing games with irrational values* (`arXiv:2307.03570`, compiled `main.tex`, lines 1–343). All main theorems of the paper hold as stated.

### 1. Support Inclusion vs. Support Equality in Lemma 1 (`main.tex:182–190`)

- **Compiled source statement**: The second bullet of Lemma 1 states that the rows and columns of the square submatrix $\dot{W}_\lambda(z)$ of $W_\lambda(z)$ "correspond to the support of a pair of optimal stationary strategies."
- **Mathematical note**: For an extreme optimal strategy pair $(x^*, y^*) \in \Delta_I \times \Delta_J$ of a zero-value matrix game $M$, the row and column supports $\mathrm{supp}(x^*)$ and $\mathrm{supp}(y^*)$ need not have the same cardinality, and even when they do, the perturbed determinant $\det((M - z B)_{\mathrm{supp}(x^*), \mathrm{supp}(y^*)})$ may vanish identically in $z$ (requiring enlargement of the row and column index sets inside the active best-response sets $I_*$ and $J_*$ to obtain a square submatrix of rank $r - 1$).
- **Counterexamples**: Concrete zero-value matrix games exhibiting both phenomena are formalized under standard Lean axioms in `ProbabilityTheory.exists_unequal_support_zero_val_matrix` ($3 \times 2$ matrix with $|\mathrm{supp}(x)| = 1$ and $|\mathrm{supp}(y)| = 2$ for every optimal pair) and `ProbabilityTheory.exists_vanishing_support_submatrix_zero_val_matrix` ($4 \times 4$ matrix where every optimal pair has $\mathrm{supp}(x) = \mathrm{supp}(y) = \{0, 1\}$, yet $\det((M - z\mathbf{1})_{\{0, 1\}, \{0, 1\}}) = 0$ identically).
- **Resolution in formalization**: `ProbabilityTheory.AbsorbingGame.exists_shapleySnow_auxMatrix_submatrix` (and `Papers.arxiv_2307_03570.exists_auxMatrix_submatrix_det_poly`) states support inclusion ($\mathrm{supp}(x^*) \subseteq \mathrm{im}(e_I)$ and $\mathrm{supp}(y^*) \subseteq \mathrm{im}(e_J)$ for an $r \times r$ square submatrix with $1 \le r \le \min(|I|, |J|)$), which suffices unconditionally for Theorem 1, while `shapleySnow_auxMatrix_fullSupport` establishes full square equality when all optimal strategies have full support (used in Theorems 2 and 3).

### 2. Non-Absorbing $1 \times 1$ Minor Branch in the Proof of Theorem 1 (`main.tex:203–204`)

- **Compiled source exposition**: In the $1 \times 1$ minor case of the proof of Theorem 1, the displayed formula writes
  $$v_\lambda = \frac{\lambda g_{ij} + (1 - \lambda) q_{ij} w_{ij}}{\lambda + (1 - \lambda) q_{ij}}, \qquad v = \lim_{\lambda \to 0} v_\lambda = w_{ij} \in \mathbb{Q}.$$
- **Mathematical note**: When $q_{ij} = 0$ (a non-absorbing entry where $w_{ij}$ need not equal $g_{ij}$), the denominator reduces to $\lambda$ and $v_\lambda = g_{ij}$ for all $\lambda \in (0, 1]$, so $\lim_{\lambda \to 0^+} v_\lambda = g_{ij} \in \mathbb{Q}$ rather than $w_{ij}$.
- **Resolution in formalization**: Because $G$ is rational, both $g_{ij}$ and $w_{ij}$ belong to $\mathbb{Q}$. The proof of `Papers.arxiv_2307_03570.rational_deterministic_limitValue_rat` splits explicitly on $q_{ij} = 0$ (yielding $v = g_{ij} \in \mathbb{Q}$) and $q_{ij} = 1$ (yielding $v = w_{ij} \in \mathbb{Q}$).

### 3. Swapped Coordinates in the Equalizer Strategy of Theorem 3 (`main.tex:301`)

- **Compiled source exposition**: In the first proof of Theorem 3, the equalizer stationary strategy for $k \ge 2$ is written as
  $$x_0 = \Bigl(\frac{\sqrt{k} - 1}{k - 1},\; \frac{k - \sqrt{k}}{k - 1}\Bigr).$$
- **Mathematical note**: With those coordinates in that order, $x_0^1 + k x_0^2 = \frac{(\sqrt{k} - 1) + k(k - \sqrt{k})}{k - 1} = (k + 1) - \sqrt{k} \ne \sqrt{k}$ for $k \ge 2$. Reversing the two coordinates to
  $$x_0 = \Bigl(\frac{k - \sqrt{k}}{k - 1},\; \frac{\sqrt{k} - 1}{k - 1}\Bigr)$$
  gives $x_0^1 + k x_0^2 = \frac{(k - \sqrt{k}) + k(\sqrt{k} - 1)}{k - 1} = \sqrt{k}$ and $\frac{k}{x_0^1 + k x_0^2} = \sqrt{k}$, matching both the simplex condition $x_0^1 + x_0^2 = 1$ and the equalizer equations in `main.tex:294–298`.
- **Resolution in formalization**: `Papers.arxiv_2307_03570.equalizerStrategyTwo` uses the corrected coordinate order $\bigl(\frac{k - \sqrt{k}}{k - 1}, \frac{\sqrt{k} - 1}{k - 1}\bigr)$.

### 4. Real Domain Restriction in Conjecture 2 (`main.tex:141–142`)

- **Compiled source statement**: Conjecture 2 reads: "Any algebraic number can be represented as the limit value of a rational absorbing game."
- **Mathematical note**: Since the discounted values $v_\lambda(G)$ and limit value $v(G) = \lim_{\lambda \to 0^+} v_\lambda(G)$ of a real absorbing game are real numbers, non-real complex algebraic numbers cannot arise as $v(G)$.
- **Resolution in formalization**: `ProbabilityTheory.AbsorbingGame.AlgebraicLimitValueUniversalityConjecture` quantifies over real numbers $\alpha \in \mathbb{R}$ that are algebraic over $\mathbb{Q}$ (`IsAlgebraic ℚ α`).

## Source & Attribution

- **Title**: *Absorbing games with irrational values*
- **Author(s)**: Miquel Oliu-Barton
- **Copyright**: Copyright © 2023 Miquel Oliu-Barton (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03570 (`arXiv:2307.03570v1`, submitted 2023-07-07); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

- **Axioms**: Every theorem and lemma is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **General Theory**: The foundational model of two-player zero-sum absorbing games, the Attia–Oliu-Barton auxiliary matrix $W_\lambda(z)$, the perturbed Shapley–Snow square-kernel theorem, Kohlberg's limit-value existence theorem $v(G) = \lim_{\lambda \to 0^+} v_\lambda(G)$, stationary limit guarantee bounds, Everett's Big Match separation, algebraicity over $\mathbb{Q}$ for rational absorbing games, and canonical `Prop` definitions of Oliu-Barton's two open problems are formalized in `PaperLib.Probability.AbsorbingGame.{Defs,ShapleySnow,LimitValue}`.
- **Paper-Specific Results**: All declarations specific to `arXiv:2307.03570` are isolated in `namespace Papers.arxiv_2307_03570` across `Papers/arxiv_2307_03570/{PolynomialAlgebra,SmallDeterministic,StarredThreeByThree,QuadraticTwoByTwo}.lean` and exported by `Papers/arxiv_2307_03570/`.

## Formalization Correspondence

| Source Item (`main.tex`) | Lean Declaration(s) | Notes |
|:--- |:--- |:--- |
| Absorbing game $(g, q, w)$, deterministic transitions, starred matrix games, rational games (`main.tex:83–85`) | `ProbabilityTheory.AbsorbingGame`, `IsDeterministic`, `IsStarred`, `ofStarred`, `IsRational`, `ofRat` | Defined on general finite action types `I`, `J` |
| Discounted payoff $\gamma_\lambda(x, y)$, discounted value $v_\lambda$, limit value $v$, auxiliary matrix $W_\lambda(z)$ (`main.tex:163–178`) | `AbsorbingGame.discountedPayoff`, `discountedValue`, `limitValue`, `auxMatrix`, `tendsto_discountedValue_limitValue` | Includes Kohlberg's existence proof via polynomial elimination and cluster-set connectedness |
| Lemma 1 (, `main.tex:182–191`) | `Papers.arxiv_2307_03570.exists_auxMatrix_submatrix_det_poly`, `auxMatrix_fullSupport_det_poly` | Stated with support inclusion in general and full-support square equality (see `## Formalization Notes`) |
| Theorem 1 (`main.tex:106–107`, proof `196–213`) | `Papers.arxiv_2307_03570.rational_deterministic_limitValue_rat` | Proved via $1 \times 1$ and $2 \times 2$ minor elimination across all deterministic transition patterns |
| Theorem 2 (`main.tex:109–121`, proofs `214–281`) | `Papers.arxiv_2307_03570.starredGameThree`, `limitValue_starredGameThree_eq_equalizer`, `charPolyThree_eval_limitValue_starredGameThree_via_fullSupport`, `theorem2_starredThreeByThree` | Formalizes both the explicit algebraic equalizer proof and the full-support $\det W_0(z) = z^3 - 5z^2 + 10z - 7$ proof, plus irreducibility over $\mathbb{Q}$ |
| Theorem 3 (, `main.tex:122–133`, proofs `282–308`) | `Papers.arxiv_2307_03570.quadGame`, `limitValue_quadGame_eq_sqrt`, `det_limitAuxMatrix_quadGame_eq_zero`, `irrational_limitValue_quadGame` | Formalizes both the equalizer proof and the full-support $\det W_0(z) = \frac{1}{k}(k-z)^2 - (1-z)^2 = 0$ proof for all $k \ge 1$ |
| Remark 1 (`main.tex:134`) | `Papers.arxiv_2307_03570.remark1_quadratic_algebraic_limitValue` | Every real algebraic number of degree $2$ over $\mathbb{Q}$ is the limit value of a $2 \times 2$ rational absorbing game |
| Conjectures 1 & 2 (`main.tex:139–142`) | `ProbabilityTheory.AbsorbingGame.TightAlgebraicDegreeConjecture`, `AlgebraicLimitValueUniversalityConjecture`, `Papers.arxiv_2307_03570.degree_two_case_of_conjectures` | Formalized as `Prop` predicates; verified for $m = 2$ and degree-$2$ real algebraic numbers |
