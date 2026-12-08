# Second Hankel Determinant for Logarithmic Inverse Coefficients of Strongly Convex and Strongly Starlike Functions

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2309.11760v1` by Vasudevarao Allu and Amal Shaji.

## Formalization Notes

Statement and proof-step discrepancies identified while formalizing Vasudevarao Allu and Amal Shaji,
*Second Hankel Determinant for Logarithmic Inverse Coefficients of Strongly Convex and Strongly
Starlike Functions*, `arXiv:2309.11760v1` (https://arxiv.org/abs/2309.11760). All main theorem and
corollary bounds in Section 3 hold as stated and are formalized with sharp attainment in Lean with
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`); the items below record
typographical discrepancies in preliminary displays and one extremal-witness step in the proof of
Theorem 3.1, each accompanied by a Lean counterexample on canonical objects satisfying the paper's
standing assumptions together with the amended statement.

1. **Section 1, Equation (1.8) (middle expression)** (`arXiv:2309.11760v1`):
   - *Compiled text*: writes
     $$H_{2,1}(F_{f^{-1}} / 2) = \frac{1}{4}\left(A_2 A_4 - A_3^2 + \frac{1}{4} A_2^4\right)$$
     between the defining determinant $\Gamma_1 \Gamma_3 - \Gamma_2^2$ and the Taylor-coefficient
     expansion $\frac{1}{48}(13 a_2^4 - 12 a_2^2 a_3 - 12 a_3^2 + 12 a_2 a_4)$.
   - *Discrepancy*: because $\Gamma_n(f) = \gamma_n(f^{-1})$, expanding
     $\Gamma_1 \Gamma_3 - \Gamma_2^2$ in terms of the inverse Taylor coefficients $A_2, A_3, A_4$
     gives inner coefficient $\frac{1}{12}$ rather than $\frac{1}{4}$:
     $$H_{2,1}(F_{f^{-1}} / 2) = \frac{1}{4}\left(A_2 A_4 - A_3^2 + \frac{1}{12} A_2^4\right).$$
     Substituting $A_2 = -a_2$, $A_3 = -a_3 + 2 a_2^2$, and $A_4 = -a_4 + 5 a_2 a_3 - 5 a_2^3$ into
     the $\frac{1}{12}$ formula produces the exact third line
     $\frac{1}{48}(13 a_2^4 - 12 a_2^2 a_3 - 12 a_3^2 + 12 a_2 a_4)$ used throughout Section 3.
   - *Counterexample and repair*: for the Koebe function $k(z) = z / (1 - z)^2 \in \mathcal{S}$
     (`Papers.arxiv_2309_11760.isSchlicht_koebe`), the printed $\frac{1}{4}$ middle expression
     differs from $H_{2,1}(F_{k^{-1}} / 2)$ by $-2 / 3 \ne 0$
     (`Papers.arxiv_2309_11760.invLogHankelDet_koebe_ne_printed_localInv_formula`,
     `Papers.arxiv_2309_11760.exists_isSchlicht_invLogHankelDet_ne_printed_localInv_formula` in
     `Papers/arxiv_2309_11760/Preliminaries.lean`). The sharp identity with $\frac{1}{12}$ is proved
     in `Complex.IsNormalizedAnalytic.invLogHankelDet_two_one_eq_localInv`.

2. **Section 2, Lemma 2.2 (Libera–Złotkiewicz parameterization)** (`arXiv:2309.11760v1`):
   - *Compiled text*: for $p \in \mathcal{P}$ with $c_1 \ge 0$, asserts the existence of $z, w$ in
     the open unit disc $\mathbb{D}$ satisfying $2 c_2 = c_1^2 + (4 - c_1^2) z$ and
     $$4 c_3 = c_1^3 + 2(4 - c_1^2) c_1 z - c_1 (4 - c_1^2) z + 2(4 - c_1^2)(1 - |x|^2) w.$$
   - *Discrepancy*: in Libera and Złotkiewicz (*Proc. Amer. Math. Soc.* **85** (1982), 225–230;
     **87** (1983), 251–257), the parameters $z, w$ range over the closed unit disc
     $\overline{\mathbb{D}}$ (boundary extremals such as $p(z) = (1 + z^2) / (1 - z^2) \in
     \mathcal{P}$ have $c_1 = 0$, $c_2 = 2$, forcing $z = 1 \in \partial\mathbb{D} \setminus
     \mathbb{D}$), the third term on the right-hand side of $4 c_3$ is quadratic
     $-c_1 (4 - c_1^2) z^2$ rather than linear $-c_1 (4 - c_1^2) z$, and the factor $(1 - |x|^2)$
     refers to $(1 - |z|^2)$ (as applied in Equations (3.4) and (3.18) of Section 3).
   - *Counterexamples and repair*: `Papers.arxiv_2309_11760.not_forall_liberaZlotkiewicz_openBall`
     refutes open-disc membership $z \in \mathbb{D}$ using $p(z) = (1 + z^2) / (1 - z^2) \in
     \mathcal{P}$, and `Papers.arxiv_2309_11760.not_forall_liberaZlotkiewicz_linear_term` refutes
     the un-squared $-c_1(4 - c_1^2) z$ formula even for interior $z = -99 / 100 \in \mathbb{D}$ and
     arbitrary $x, w \in \overline{\mathbb{D}}$ using $p_2(9 / 10, -99 / 100; \cdot) \in
     \mathcal{P}$ ($c_1 = 9 / 5 \ge 0$) in `Papers/arxiv_2309_11760/Preliminaries.lean`. The
     repaired closed-disc parameterization is proved in
     `Complex.IsNormalizedCaratheodory.exists_liberaZlotkiewicz_of_real_nonneg`.

3. **Section 2, Lemma 2.3 (Choi–Kim–Sugawa maximum formula, part (ii))** (`arXiv:2309.11760v1`):
   - *Compiled text*: in case (ii) ($A C < 0$), defines the first branch $|C|(|B| + 4|A|) \le |AB|$
     of $R(A, B, C)$ as $|A| + |B| + |C|$.
   - *Discrepancy*: in Choi, Kim, and Sugawa (*J. Math. Soc. Japan* **59** (2007), Lemma 2.3,
     p. 711), when $A C < 0$ and $|C|(|B| + 4|A|) \le |AB|$, $A$ and $C$ have opposite signs with
     $|A| > |C|$, so $\max_{|z| = 1} |A + B z + C z^2| = |B| + |A + C| = |A| + |B| - |C|$ rather
     than $|A| + |B| + |C|$. (In Section 3 of the paper, Steps 3(c) show $|C|(|B| + 4|A|) \le |AB|$
     never holds for $c \in (0, 2)$, so Theorems 3.1 and 3.3 are unaffected.)
   - *Counterexample and repair*: at $(A, B, C) = (-2, 3, 1 / 4)$, $A C < 0$ and the hypotheses of
     the first branch of $R(A, B, C)$ hold while the maximum of $|A + B z + C z^2| + 1 - |z|^2$ on
     $\overline{\mathbb{D}}$ equals $19 / 4 = |A| + |B| - |C| \ne 21 / 4 = |A| + |B| + |C|$
     (`Papers.arxiv_2309_11760.choiKimSugawa_printed_first_branch_counterexample`,
     `Papers.arxiv_2309_11760.not_forall_choiKimSugawa_printed_first_branch` in
     `Papers/arxiv_2309_11760/Preliminaries.lean`). The sharp formula for all $(A, B, C) \in
     \mathbb{R}^3$ is proved in `Complex.isGreatest_norm_quad_closedBall` and
     `Complex.sSup_norm_quad_closedBall`.

4. **Section 3, Proof of Theorem 3.1 (Eq. (3.1), extremal witness on `(0, 1 / 3]`)**
   (`arXiv:2309.11760v1`):
   - *Compiled text*: states that for $\alpha \in (0, 1 / 3]$, equality
     $|H_{2,1}(F_{f^{-1}} / 2)| = \alpha^2 / 36$ holds for $f \in \mathcal{A}$ defined by
     $1 + z f''(z) / f'(z) = p(z)^\alpha$ with $p(z) = (1 + z) / (1 - z)$.
   - *Discrepancy*: the Cayley kernel $p(z) = (1 + z) / (1 - z)$ has $c_1 = c_2 = c_3 = 2$ (Case 2,
     $c = 2$), which yields $|H_{2,1}(F_{f^{-1}} / 2)| = \alpha^2 (2 + \alpha^2) / 144 < \alpha^2 /
     36$ for every $\alpha \in (0, 1 / 3]$. Equality $|H_{2,1}(F_{f^{-1}} / 2)| = \alpha^2 / 36$ on
     $(0, 1 / 3]$ is instead attained using $p(z) = (1 + z^2) / (1 - z^2)$ ($c_1 = c_3 = 0$, $c_2 =
     2$, Case 1), matching the corresponding low-order witness in the proof of Theorem 3.3.
   - *Counterexample and repair*:
     `Papers.arxiv_2309_11760.norm_invLogHankelDet_lt_of_stronglyConvex_cayleyKernel` and
     `Papers.arxiv_2309_11760.exists_stronglyConvex_cayleyKernel_lt` in
     `Papers/arxiv_2309_11760/StronglyConvexBound.lean` prove the strict inequality for
     $p(z) = (1 + z) / (1 - z)$ across all $\alpha \in (0, 1 / 3]$, and
     `Papers.arxiv_2309_11760.exists_isStronglyConvexOfOrder_norm_invLogHankelDet_two_one_eq`
     establishes full sharpness of Theorem 3.1 on $(0, 1]$ using $p(z) = (1 + z^2) / (1 - z^2)$ for
     $\alpha \in (0, 1 / 3]$ and $\tilde{p}(z) = (1 - \tau z + z^2) / (1 - z^2)$ for $\alpha \in
     (1 / 3, 1]$.

## Source & Attribution

- **Title**: Second Hankel Determinant for Logarithmic Inverse Coefficients of Strongly Convex and Strongly Starlike Functions
- **Authors**: Vasudevarao Allu, Amal Shaji
- **Copyright**: Copyright © 2023 Vasudevarao Allu, Amal Shaji (retained under the Creative Commons Attribution 4.0 International license)
- **Source**: https://arxiv.org/abs/2309.11760 (`arXiv:2309.11760v1`, submitted 20 September 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), https://creativecommons.org/licenses/by/4.0/ (legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original preprint is licensed without warranties of any kind, as set forth in Section 5 of the CC BY 4.0 legal code (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2309_11760/` and `Papers/arxiv_2309_11760/` together with `README.md` constitute an AI-generated formalization adapted from `arXiv:2309.11760v1`, translating the mathematical definitions, lemmas, theorems, corollaries, and proofs into machine-checked Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every definition, preliminary lemma, main theorem, sharpness construction, and corollary in the compiled preprint `arXiv:2309.11760v1` is formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axiomatized pillars or unproven conjectural hypotheses.

For a normalized univalent holomorphic function $f(z) = z + \sum_{n=2}^\infty a_n z^n$ on the open unit disc $\mathbb{D} = B(0, 1) \subset \mathbb{C}$, the logarithmic coefficients $\gamma_n(f)$ and inverse logarithmic coefficients $\Gamma_n(f)$ are defined by
$$\log \frac{f(z)}{z} = 2 \sum_{n=1}^\infty \gamma_n(f) z^n \quad (z \in \mathbb{D}), \qquad \log \frac{f^{-1}(w)}{w} = 2 \sum_{n=1}^\infty \Gamma_n(f) w^n \quad (|w| < 1/4),$$
and the second Hankel determinant of inverse logarithmic coefficients is
$$H_{2,1}(F_{f^{-1}} / 2) = \Gamma_1(f)\Gamma_3(f) - \Gamma_2(f)^2 = \frac{1}{48}\bigl(13 a_2^4 - 12 a_2^2 a_3 - 12 a_3^2 + 12 a_2 a_4\bigr).$$

Given $\alpha \in (0, 1]$, a function $f \in \mathcal{A}$ belongs to the strongly convex class $\mathcal{K}_\alpha$ (`Complex.IsStronglyConvexOfOrder α f`) when $f'(z) \ne 0$, $1 + z f''(z)/f'(z) \ne 0$, and $|\arg(1 + z f''(z)/f'(z))| < \pi \alpha / 2$ on $\mathbb{D}$, and belongs to the strongly starlike class $\mathcal{S}^*_\alpha$ (`Complex.IsStronglyStarlikeOfOrder α f`) when $f(z)/z \ne 0$, $z f'(z)/f(z) \ne 0$, and $|\arg(z f'(z)/f(z))| < \pi \alpha / 2$ on $\mathbb{D} \setminus \{0\}$. Both classes are proved to be subclasses of the univalent class $\mathcal{S}$ (`Complex.IsSchlicht`).

### Main Formalized Results

1. **Strongly convex sharp bound and attainment (Theorem 3.1, Eq. (3.1))**: For every $\alpha \in (0, 1]$ and $f \in \mathcal{K}_\alpha$,
   $$|H_{2,1}(F_{f^{-1}} / 2)| \le \begin{cases} \dfrac{\alpha^2}{36}, & 0 < \alpha \le \dfrac{1}{3}, \\[8pt] \dfrac{\alpha^2(17 + 18\alpha + 13\alpha^2)}{144(4 + 6\alpha + \alpha^2)}, & \dfrac{1}{3} < \alpha \le 1, \end{cases}$$
   with equality attained in $\mathcal{K}_\alpha$ for every $\alpha \in (0, 1]$ (`Papers.arxiv_2309_11760.norm_invLogHankelDet_two_one_le_of_isStronglyConvexOfOrder`, `Papers.arxiv_2309_11760.exists_isStronglyConvexOfOrder_norm_invLogHankelDet_two_one_eq`, `Papers.arxiv_2309_11760.isGreatest_norm_invLogHankelDet_two_one_stronglyConvex`).
2. **Convex specialization at $\alpha = 1$ (Corollary 3.2)**: For every $f \in \mathcal{K}$ (`Complex.IsConvexAnalytic f`), both $|H_{2,1}(F_{f^{-1}} / 2)| \le 1 / 33$ and $|H_{2,1}(F_f / 2)| \le 1 / 33$ hold sharply (`Papers.arxiv_2309_11760.norm_invLogHankelDet_two_one_le_of_isConvexAnalytic`, `Papers.arxiv_2309_11760.norm_logHankelDet_two_one_le_of_isConvexAnalytic`, and their attainment theorems).
3. **Strongly starlike sharp bound and attainment (Theorem 3.3, Eq. (3.15))**: Letting $\alpha' \in (0.390594, 0.390596)$ (`Papers.arxiv_2309_11760.stronglyStarlikeThreshold`) be the unique root in $(0, 1)$ of $44 + 60\alpha + 155\alpha^2 - 1050\alpha^3 - 1225\alpha^4 = 0$ (`Papers.arxiv_2309_11760.existsUnique_stronglyStarlikeThreshold`), for every $\alpha \in (0, 1]$ and $f \in \mathcal{S}^*_\alpha$,
   $$|H_{2,1}(F_{f^{-1}} / 2)| \le \begin{cases} \dfrac{\alpha^2}{4}, & 0 < \alpha < \dfrac{1}{5}, \\[8pt] \dfrac{\alpha^2(2 + 5\alpha + 15\alpha^2)}{7 + 30\alpha + 35\alpha^2}, & \dfrac{1}{5} \le \alpha \le \alpha', \\[8pt] \dfrac{\alpha^2}{36}(4 + 35\alpha^2), & \alpha' < \alpha \le 1, \end{cases}$$
   with equality attained in $\mathcal{S}^*_\alpha$ for every $\alpha \in (0, 1]$ (`Papers.arxiv_2309_11760.norm_invLogHankelDet_two_one_le_of_isStronglyStarlikeOfOrder`, `Papers.arxiv_2309_11760.exists_isStronglyStarlikeOfOrder_norm_invLogHankelDet_two_one_eq`, `Papers.arxiv_2309_11760.isGreatest_norm_invLogHankelDet_two_one_stronglyStarlike`).
4. **Starlike specialization at $\alpha = 1$ (Corollary 3.4)**: For every $f \in \mathcal{S}^*$ (`Complex.IsStarlikeOfOrder 0 f`), $|H_{2,1}(F_{f^{-1}} / 2)| \le 13 / 12$, attained by the Koebe function $k(z) = z / (1 - z)^2$ (`Papers.arxiv_2309_11760.norm_invLogHankelDet_two_one_le_of_isStarlike`, `Papers.arxiv_2309_11760.norm_invLogHankelDet_two_one_koebe`).

## Module Layout

| Paper section (`arXiv:2309.11760v1`) | Lean module(s) | Contents |
|:--- |:--- |:--- |
| Section 1 (Introduction) & Section 2 (Lemmas 2.1–2.3) | `PaperLib/Analysis/UnivalentFunctions/{LiberaZlotkiewicz,QuadraticDiscMax,LogarithmicHankel,StronglyStarlike}.lean`, `Papers/arxiv_2309_11760/Preliminaries.lean` | Higher-order logarithmic / inverse-logarithmic / Hankel identities, rotational covariance, $\mathcal{K}_\alpha$ and $\mathcal{S}^*_\alpha$ univalence & Carathéodory power representations, Carathéodory bound, third-order Libera–Złotkiewicz parameterization, Choi–Kim–Sugawa quadratic disc maximization, and statement-discrepancy counterexamples |
| Section 3, Theorem 3.1 & Corollary 3.2 | `Papers/arxiv_2309_11760/StronglyConvexBound.lean` | Sharp bound and extremal attainment for $|H_{2,1}(F_{f^{-1}} / 2)|$ on $\mathcal{K}_\alpha$ ($\alpha \in (0, 1]$), $(0, 1/3]$ Cayley-kernel witness comparison, and sharp $1 / 33$ bounds on $\mathcal{K}$ |
| Section 3, Theorem 3.3 & Corollary 3.4 | `Papers/arxiv_2309_11760/StronglyStarlikeBound.lean` | Unique quartic root $\alpha' \in (0, 1)$, sharp three-regime bound and extremal attainment for $|H_{2,1}(F_{f^{-1}} / 2)|$ on $\mathcal{S}^*_\alpha$ ($\alpha \in (0, 1]$), and sharp $13 / 12$ bound on $\mathcal{S}^*$ |
| Umbrella export | `Papers/arxiv_2309_11760/` | Top-level re-export of all paper modules |

See `## Formalization Notes` for formalization notes on four typographical / proof-step discrepancies in `arXiv:2309.11760v1`.
