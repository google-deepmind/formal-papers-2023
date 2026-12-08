# Formalization of `arXiv:2308.04474v1`: *HMC Real Numbers in Countable Mathematical Analysis*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

- In Section 3 (`main.tex`, line 269), Klazar defines $\mathbb{N} := \omega \setminus \{0\} = \{1, 2, \dots\}$ so that reciprocals $1/k$ in the Cauchy, closeness, and strict-order formulas are always well-defined and strictly positive. All sequence indices and rational moduli in `WeakOrderedField.lean` and `WeakLUBP.lean` are typed over `ℕ+` (`PNat`), matching $\omega \setminus \{0\}$ directly without division-by-zero side conditions.
- In Theorem 3.5 (`main.tex`, line 454), the proof writes $a_{m_i} - 1/i < d_n^i - 1/l_i$ (omitting the prime on $a'_{m_i}$) before restoring $a'_{m_i}$ on line 456; the formalization in `WeakLUBP.lean` tracks `lubSeqA` uniformly throughout.

## Source & Attribution

- **Title**: *HMC real numbers in Countable Mathematical Analysis*
- **Author(s)**: Martin Klazar
- **Copyright**: Copyright © 2023 Martin Klazar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.04474 (`arXiv:2308.04474v1`, submitted 2023-08-08; arXiv `math.LO`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2308_04474/` and `Papers/arxiv_2308_04474/*.lean`) and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

This directory formalizes the mathematical definitions, constructions, propositions, and theorems of Martin Klazar's *HMC real numbers in Countable Mathematical Analysis* (`arXiv:2308.04474v1`) in Lean 4 (`v4.36.0`, `module` system) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, no extra axioms, and no open-conjecture hypotheses. All paper-specific declarations reside inside `namespace Papers.arxiv_2308_04474`:

- **Hereditarily At Most Countable Sets & Number-System Constructions (Sections 1 & 2)**:
  - Set-theoretic definitions of at most countable, countably infinite, uncountable, and hereditarily at most countable (HMC) Zermelo–Fraenkel sets (`ZFSet`) via finite membership chains $x_n \in x_{n-1} \in \dots \in x_0 = x$, proved equivalent to membership in $H_{\aleph_1}$ (`ZFSet.hereditarilyLt (Cardinal.aleph 1)`), together with Dedekind cuts on $\mathbb{Q}$ and HMC closure of subsets of $\mathbb{Q}$.
  - Explicit set-theoretic and algebraic constructions of $\omega$, the integer carrier $\omega \cup ((\omega \setminus \{0\}) \times \{0\})$, fraction pairs $\mathbb{Z} \times (\mathbb{Z} \setminus \{0\})$ modulo $(k, l) \sim (m, n) \iff kn = lm$ (decidability, ordered-field isomorphism to $\mathbb{Q}$, ring isomorphism of $\mathbb{Z}$ onto integral fractions, and proof that every fraction equivalence block is a countably infinite HMC set), and failure of the least upper bound property in $\mathbb{Q}$ on $\{\alpha \in \mathbb{Q} \mid \alpha^2 < 2\}$.
- **Weak Ordered Fields & HMC Cantorean Real Numbers (Section 3)**:
  - Congruence of binary operations and relations to an equivalence relation, ordered fields congruent to $\sim$ (Definition 3.1), componentwise $\mathbb{N}_+$-indexed power rings $R^{\mathbb{N}_+}$ (Proposition 3.3), rational Cauchy sequences $C$ (`HMCReal`) indexed over $\mathbb{N}_+ = \omega \setminus \{0\}$ (`ℕ+`), single-index and double-index characterizations of closeness $\sim$ and strict inequality $<$, total preorder $\lesssim$, explicit weak multiplicative inverses, and proof that $(C, 0_C, 1_C, +, \cdot, <)$ is an ordered field congruent to $\sim$ (Theorem 3.4).
  - Rational HMC reals $\mathbb{Q}_C = E(\mathbb{Q})$ on which $\sim$ upgrades to $=$, ordered-field isomorphism $E \colon \mathbb{Q} \simeq_{+\ast o} \mathbb{Q}_C$, ordered-field isomorphism between the standard Cantorean quotient $C / {\sim}$ and $\mathbb{R}$, continuum cardinality of $C$, and proof in `ZFSet` that every individual HMC real is a countably infinite HMC set whereas every Cantorean equivalence block $[a]_\sim$ has continuum cardinality and is not HMC.
  - Explicit four-command inductive LUB procedure (`lubStep`, `lubSeqA`, `lubSeqB`, `constructedLUB`) proved directly on `HMCReal` (monotonicity of $(a'_n)$, upper-bound invariance, infinitely many step-refinement branches, convergence $b_n \to 0$, Cauchy modulus, weak LUB property, and $\sim$-uniqueness), establishing the weak least upper bound property of HMC reals (Theorem 3.5) and constructing the irrational HMC real $\sqrt{2}$ as the weak LUB of $\{b \in C \mid b^2 < E(2)\}$.
- **Uniformly Continuous Limit Extensions & HMC Min-Max Principle (Section 1 & Section 3 Bridge)**:
  - Existence of unbounded continuous functions $f \colon [a, b]_{\mathbb{Q}} \to \mathbb{R}$ for every $a < b$, uniformly continuous functions on $[0, 2]_{\mathbb{Q}}$ attaining no rational maximum, closeness of real numbers to $M \subseteq \mathbb{Q}$, unique sequential limit extensions of uniformly continuous functions $f \colon M \to \mathbb{R}$ (Theorem 1.1), the HMC min-max principle (Theorem 1.2) together with its extension to sets adding countably many close reals, and direct `HMCReal` formulations producing ideal extrema as rational Cauchy sequences with terms in $M$.

## Module Mapping

| Source Section (`main.tex`) | Mathematical Content | Lean Module |
|:--- |:--- |:--- |
| §1 (lines 49–55, 120–124, 136), §2 (lines 150–214), §3 (lines 269–275) | HMC `ZFSet` finite-chain characterization vs $H_{\aleph_1}$, Dedekind cuts, $\omega$, $\mathbb{Z}$, $\mathbb{Q} = Z / {\sim}$ (`KlazarRat ≃+*o ℚ`), HMC fraction blocks, sequence graphs, non-LUBP of $\{\alpha \in \mathbb{Q} \mid \alpha^2 < 2\}$ | [`SetTheoreticFoundations.lean`](Papers/arxiv_2308_04474/SetTheoreticFoundations.lean) |
| §3 (lines 220–419, Definition 3.1, Definition 3.2, Proposition 3.3, Theorem 3.4) | Congruence, `IsOrderedFieldCongruent`, `PowerRing`, `HMCReal`, closeness $\sim$, strict/weak orders, weak inverses, Theorem 3.4, $\mathbb{Q}_C$ (`ℚ ≃+*o RationalHMCReals`), `CantoreanReal ≃+*o ℝ` | [`WeakOrderedField.lean`](Papers/arxiv_2308_04474/WeakOrderedField.lean) |
| §1 (lines 112–118), §3 (lines 292–306, 420–486, Theorem 3.5) | Archimedeanness of `HMCReal`, four-command inductive LUB procedure, Theorem 3.5 (`hmcReal_weak_lubp`), irrational `hmcSqrtTwo`, HMC `ZFSet` membership of `HMCReal` vs uncountability of `HMCReal` and Cantorean blocks | [`WeakLUBP.lean`](Papers/arxiv_2308_04474/WeakLUBP.lean) |
| §1 (lines 73–111, Theorem 1.1, Theorem 1.2) | Rational interval `[a, b]_ℚ` counterexamples, `IsCloseToRatSet`, Theorem 1.1 (`uniformContinuous_rat_extend`, `closeExtend`), Theorem 1.2 (`hmc_min_max_principle`, `hmc_min_max_countable_extension`), direct `HMCReal` counterparts | [`UniformExtensionsMinMax.lean`](Papers/arxiv_2308_04474/UniformExtensionsMinMax.lean) |
| Umbrella re-export | Re-exports all four modules and documents complete source correspondence | [`Papers/arxiv_2308_04474/`](Papers/arxiv_2308_04474/) |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2308_04474
lake exe axioms --module Papers.arxiv_2308_04474
```
