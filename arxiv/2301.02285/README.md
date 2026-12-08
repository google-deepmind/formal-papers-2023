# Primary Decompositions of Regular Sequences (`arXiv:2301.02285v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

> **Important scope notice:** Theorem 2.2 (, `Main.tex:206-217`, `arXiv:2301.02285v1`) is **not holding as written for regular sequences of length $t \ge 2$**. This formalization proves all sound definitions, intermediate lemmas, the amended Lemma 2.1 (with `IsSMulRegular R x`), the regular-sequence colon and short-exact-sequence machinery, the $P$-primary kernel step, the valid $t = 1$ cases of Theorem 2.2 / Corollary 2.3 / Theorem 1.1, and a machine-checked disproof of Theorem 2.2 (`Papers.arxiv_2301_02285.not_embedding_regular_sequences_into_injective_modules`) together with a joint non-vacuity witness (`Papers.arxiv_2301_02285.embedding_regular_sequences_hypotheses_nonvacuous`). Downstream general-$t$ claims (Corollary 2.3 and Theorem 1.1) depend on Theorem 2.2 and are not formalized. See `## Formalization Notes`.

## Formalization Notes

The notes below record mathematical discrepancies identified during the Lean 4 formalization of Thomas Polstra, *"Primary Decompositions of Regular Sequences"*, `arXiv:2301.02285v1` (`Main.tex`). All counterexamples and repairs cited below are proved with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Lemma 2.1 (, `Main.tex:136-143`, `arXiv:2301.02285v1`) — Missing non-zerodivisor hypothesis (repaired)

#### Location and Statement in Source
In `Main.tex:136-143`, Lemma 2.1 states:
> Let $R$ be a Noetherian ring, $x \in R$ a non-unit, $P \in \operatorname{Spec}(R)$, and $C \in \mathbb{N}$ such that $(x) \cap P^{h+C} \subseteq x P^h$ for all $h \in \mathbb{N}$. If $\varphi : R \to E_R(R/P)$ is an $R$-linear map such that $P^h \varphi = 0$, then there exists an $R$-linear map $\psi : R \to E_R(R/P)$ such that $x \psi = \varphi$ and $P^{h+C} \psi = 0$.

#### Note
The proof at `Main.tex:181-190` uses injectivity of the multiplication map $\cdot x : R \to R$ in order to extend $\varphi : R \to E_R(R/P)$ along $\cdot x$ into the injective module $E_R(R/P)$ and obtain $\psi_0$ with $x \psi_0 = \varphi$. That step requires $x$ to be a non-zerodivisor (`IsSMulRegular R x`), not merely a non-unit.

When $x$ is a nonzero non-unit zerodivisor, the literal statement is false. Specifically, let $R = \mathbb{Z}/4\mathbb{Z}$, $x = 2$, $P = (2)$, and $C = 1$. Then $x \neq 0$, $x$ is a non-unit, $x \in P$, and $(x) \cap P^{h+1} = P^{h+1} = x P^h$ for all $h \in \mathbb{N}$. Let $\iota : R/P \hookrightarrow E$ be an injective envelope of $R/P$, and extend $\iota$ along the socle inclusion $R/P \hookrightarrow R$ (sending $\bar{1} \mapsto 2$) to an $R$-linear map $\varphi : R \to E$. Then $P^2 \varphi = 0$ (since $P^2 = (0)$), and $\varphi(2) = \iota(\bar{1}) \neq 0$. If $\psi : R \to E$ satisfied $2 \psi = \varphi$, then $\varphi(2) = (2 \psi)(2) = \psi(4) = 0$, a contradiction.

#### Formalization
- Counterexample to the literal non-unit statement: `Papers.arxiv_2301_02285.not_sharps_lemma_literal` (`SharpsLemma.lean`).
- Adjusted formulation (replacing "non-unit" with `IsSMulRegular R x`, which holds for every member of a regular sequence): `Papers.arxiv_2301_02285.sharps_lemma_of_isSMulRegular` and `Papers.arxiv_2301_02285.sharps_lemma_of_isInjectiveEnvelope` (`SharpsLemma.lean`).
- Joint non-vacuity of the amended hypotheses: `Papers.arxiv_2301_02285.sharps_lemma_hypotheses_nonvacuous` (`SharpsLemma.lean`).

---

### 2. Theorem 2.2 (, `Main.tex:206-217`, `arXiv:2301.02285v1`) — Not holding as written for $t \ge 2$

#### Location and Statement in Source
In `Main.tex:206-217`, Theorem 2.2 states:
> Let $R$ be a Noetherian ring, $x_1, \dots, x_t$ a permutable regular sequence in $R$, $\Lambda$ a finite list of prime ideals of $R$ (with possible repetition), and $\varphi_{\underline{1}} : R/(\underline{x}) \to \bigoplus_{P \in \Lambda} E_R(R/P)$ an injective $R$-linear map. Suppose $C \in \mathbb{N}$ is chosen so that $P^{C|\underline{1}|}$ annihilates the $E_R(R/P)$-component of $\varphi_{\underline{1}}$ for each $P \in \Lambda$, and $(x_i) \cap P^{h+C} \subseteq x_i P^h$ for all $1 \le i \le t$, $P \in \Lambda$, and $h \in \mathbb{N}$. Then for every $\underline{n} \in \mathbb{N}_{\ge 1}^{\oplus t}$ there exists an injective $R$-linear map $\varphi_{\underline{n}} : R/(\underline{x}^{\underline{n}}) \to \bigoplus E_R(R/P)$ into a finite direct sum of copies of $E_R(R/P)$ ($P \in \Lambda$) such that each $E_R(R/P)$-component is annihilated by $P^{C|\underline{n}|}$.

#### Proof Gap (`Main.tex:226-235`)
In the induction step from $\underline{n}'$ to $\underline{n} = \underline{n}' + e_i$, the proof treats each component of $\varphi_{\underline{n}'} : R/(\underline{x}^{\underline{n}'}) \to \bigoplus E_R(R/P)$ as an $R$-linear map $\varphi_{\underline{n}', j} : R \to E_R(R/P)$ and applies Lemma 2.1 with $x = x_i$ to produce $\psi_j : R \to E_R(R/P)$ satisfying $x_i \psi_j = \varphi_{\underline{n}', j}$ and $P^{C|\underline{n}'+e_i|} \psi_j = 0$. From $x_i \psi_j = \varphi_{\underline{n}', j}$ one obtains $\psi_j(x_i^{n_i' + 1}) = \varphi_{\underline{n}', j}(x_i^{n_i'}) = 0$, but for $j' \neq i$ one only has $x_i \psi_j(x_{j'}^{n_{j'}'}) = \varphi_{\underline{n}', j}(x_{j'}^{n_{j'}'}) = 0$, which does **not** imply $\psi_j(x_{j'}^{n_{j'}'}) = 0$ in $E_R(R/P)$. Consequently, $\psi_j$ need not factor through $R/(\underline{x}^{\underline{n}' + e_i})$.

#### Counterexample to the Statement
The statement of Theorem 2.2 itself is false for $t = 2$:
- Let $R = \mathbb{Q}[X_0, X_1]$, a commutative Noetherian domain.
- Let $\underline{x} = (x_1, x_2) = (X_0, X_0 + X_1^2)$, which is a permutable regular sequence in $R$.
- Let $\Lambda = [P]$ ($k = 1$) with $P = (X_0, X_1)$, a maximal (hence prime) ideal of $R$, and let $p : R/P \hookrightarrow E$ be an injective envelope of $R/P$.
- Since $(\underline{x}^{\underline{1}}) = (X_0, X_0 + X_1^2) = (X_0, X_1^2)$, the short exact sequence $0 \to R/(X_0, X_1) \xrightarrow{\cdot X_1} R/(X_0, X_1^2) \to R/(X_0, X_1) \to 0$ and injectivity of $E$ yield an injective $R$-linear map $\varphi_{\underline{1}} : R/(\underline{x}^{\underline{1}}) \hookrightarrow E$ (verified in `exists_counterexample_initial_embedding`).
- Take $C = 1$:
  1. $P^{C|\underline{1}|} = P^2 = (X_0^2, X_0 X_1, X_1^2) \subseteq (X_0, X_1^2) = (\underline{x}^{\underline{1}})$, so $P^{C|\underline{1}|}$ annihilates $\varphi_{\underline{1}}$.
  2. For both $i \in \{1, 2\}$ and every $h \in \mathbb{N}$, $(x_i) \cap P^{h+1} \subseteq x_i P^h$. For $x_1 = X_0$ this is immediate by comparing monomial degrees; for $x_2 = X_0 + X_1^2$, if $(X_0 + X_1^2) g \in P^{h+1}$ then strong induction on the total degree $d < h$ of a monomial $m$ shows that the coefficient of $X_0 \cdot m$ in $(X_0 + X_1^2) g$ equals $g.\mathrm{coeff}(m) + (X_1^2 g).\mathrm{coeff}(X_0 \cdot m) = g.\mathrm{coeff}(m)$, forcing $g \in P^h$.
- Take $\underline{n} = (1, 2) \in \mathbb{N}_{\ge 1}^{\oplus 2}$. Then $C|\underline{n}| = 3$ and $X_1^3 \in P^3$, while $(\underline{x}^{(1, 2)}) = (X_0, (X_0 + X_1^2)^2) = (X_0, X_1^4)$ does not contain $X_1^3$ (evaluating $X_0 \mapsto 0$ maps $(\underline{x}^{(1, 2)})$ into $(X_1^4) \subset \mathbb{Q}[X_1]$ and $X_1^3$ to $X_1^3 \notin (X_1^4)$).
- Any $R$-linear map $\varphi_{(1, 2)} : R/(\underline{x}^{(1, 2)}) \to \bigoplus_{l=1}^m E$ whose components are annihilated by $P^3$ must map $\overline{X_1^3} = X_1^3 \cdot \bar{1}$ to $0$, so $\varphi_{(1, 2)}$ cannot be injective.

#### Formalization and Downstream Scope
- Public disproof theorem: `Papers.arxiv_2301_02285.not_embedding_regular_sequences_into_injective_modules` (`Refutation.lean`).
- Public joint non-vacuity theorem: `Papers.arxiv_2301_02285.embedding_regular_sequences_hypotheses_nonvacuous` (`Refutation.lean`).
- Valid $t = 1$ special case: When $t = 1$ there are no coordinates $j' \neq i$, so the induction step succeeds; both the $P$-primary kernel lemma from `Main.tex:253-260` and the valid $t = 1$ special cases of Theorem 2.2, Corollary 2.3, and Theorem 1.1 are proved unconditionally in `PrincipalEmbedding.lean` (`embedding_regular_element_into_injective_modules` and `swanson_theorem_for_regular_element`).
- Downstream claims not formalized: In the original paper, the proofs of Corollary 2.3 (`Main.tex:238-245`) and Theorem 1.1 (`Main.tex:118-125`) for general $t \ge 2$ rely directly on Theorem 2.2 (`Main.tex:248`), so they are omitted rather than wrapped conditionally on a refuted hypothesis.

## Source & Attribution

- **Title**: *Primary Decompositions of Regular Sequences*
- **Author(s)**: Thomas Polstra
- **Copyright**: Copyright © 2023 Thomas Polstra (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.02285 (`arXiv:2301.02285v1`); arXiv math.AC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| Module | Contents | Paper Correspondence |
| --- | --- | --- |
| [`Papers/arxiv_2301_02285.lean`](Papers/arxiv_2301_02285/) | Umbrella re-export module | `arXiv:2301.02285v1` |
| [`SharpsLemma.lean`](Papers/arxiv_2301_02285/SharpsLemma.lean) | `IdealAnnihilatesMap`, `moduleAnnihilator`, `homQuotEquivModuleAnnihilator`, Artin–Rees lemma for principal ideals, amended Lemma 2.1 (`sharps_lemma_of_isSMulRegular`, `sharps_lemma_of_isInjectiveEnvelope`), counterexample to literal non-unit statement (`not_sharps_lemma_literal`), non-vacuity (`sharps_lemma_hypotheses_nonvacuous`) | `Main.tex:134`, Lemma 2.1 (`Main.tex:136-192`) |
| [`RegularSequenceColon.lean`](Papers/arxiv_2301_02285/RegularSequenceColon.lean) | Multi-index notation (`seqPow`, `seqPowIdeal`, `basisVec`, `onesVec`, `vecAbs`, `vecDot`, `replaceCoordOne`), `IsPermutableRegular` / `IsPermutableWeaklyRegular`, power regularity, colon identity `seqPowIdeal_add_basisVec_colon_singleton`, short exact sequence (`seqPowMulMap`, `seqPowQuotMap`, `exact_seqPowMulMap_seqPowQuotMap`), and combined embedding (`combinedEmbeddingMap`, `combinedEmbeddingMap_injective`) | `Main.tex:195-203`, `Main.tex:224-235` |
| [`PrincipalEmbedding.lean`](Papers/arxiv_2301_02285/PrincipalEmbedding.lean) | $P$-primary kernel lemmas (`isPPrimary_ker_of_to_injectiveEnvelope_of_isPPrimary`, `isPPrimary_ker_of_to_injectiveEnvelope`) and the valid $t = 1$ special cases (`embedding_regular_element_into_injective_modules`, `swanson_theorem_for_regular_element`) | `Main.tex:253-260`; $t = 1$ cases of Theorem 2.2, Corollary 2.3, and Theorem 1.1 |
| [`Refutation.lean`](Papers/arxiv_2301_02285/Refutation.lean) | Counterexample over $\mathbb{Q}[X_0, X_1]$ with $\underline{x} = (X_0, X_0 + X_1^2)$, $P = (X_0, X_1)$, $C = 1$, $\underline{n} = (1, 2)$; disproof `not_embedding_regular_sequences_into_injective_modules` and joint non-vacuity `embedding_regular_sequences_hypotheses_nonvacuous` | Refutation of Theorem 2.2 (`Main.tex:206-217`) |

## Notes on Compiled TeX Source

Lines 265–355 of `Main.tex` are commented out with `%` in the distributed LaTeX source and do not appear in the compiled article; they are excluded from this formalization.
