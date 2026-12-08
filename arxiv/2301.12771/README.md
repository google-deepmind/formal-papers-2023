# Reducibility by Polynomial Functions (`arXiv:2301.12771v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Riccardo Camerlo** and **Carla Massaza**, *"Reducibility by polynomial functions"*, `arXiv:2301.12771v1`.

## Formalization Notes

The notes below record statement discrepancies and local proof notes encountered while formalizing Riccardo Camerlo and Carla Massaza, *"Reducibility by polynomial functions"*, `arXiv:2301.12771v1` (`main.tex`). Each item cites the compiled source location in `arXiv:2301.12771v1`, provides a compiling Lean 4 counterexample on canonical field carriers satisfying the standing hypotheses of the paper, and names the corresponding formalized statement.

---

### 1. Constant Term of the $j$-th Iterate of a Linear Polynomial (Equation (4))

- **Source location**: Section 1.1, Equation (4), `main.tex`, line 207 (`arXiv:2301.12771v1`).
- **Note**: For a linear polynomial $P(X) = c X + c' \in \mathcal{L}$, Equation (4) writes the $j$-th iterate as $P^j(X) = c^j X + (c^j + \dots + c + 1) c'$, summing powers up to $c^j$ instead of $c^{j-1}$ ($\sum_{i=0}^{j-1} c^i \cdot c'$). Notice that the closed-form Equation (5) four lines below ($c^j X + c' \frac{c^j - 1}{c - 1}$ for $c \neq 1$) already corresponds to the sum up to $c^{j-1}$. At $j = 1$ with $c = 2$ and $c' = 1$, $P^1(0) = 1$ whereas $(c^1 + 1)c' = 3$.
- **Lean counterexample**: `Papers.arxiv_2301_12771.erratum_2012202218_literal_ne` (`Papers/arxiv_2301_12771/Basic.lean`).
- **Formalized statement**: `Papers.arxiv_2301_12771.LinearPoly.eval_pow` and `Papers.arxiv_2301_12771.LinearPoly.toPoly_pow` (`Papers/arxiv_2301_12771/Basic.lean`).

---

### 2. Representative and Enumeration Dependence of Left Multiplication on Characteristic Planes (Definition 4 and Lemma 17)

- **Source location**: Section 2.2, Definition 4 and Lemma 17, `main.tex`, lines 570–596 (`arXiv:2301.12771v1`).
- **Note**: Given a fixed enumeration $B = \{b_1, \dots, b_n\} \in \mathcal{P}_n$, the characteristic plane $\pi_\sigma$ associated with $\sigma \in \mathrm{Sym}_n$ is the linear span of $(1, \dots, 1)$ and $(b_{\sigma(1)}, \dots, b_{\sigma(n)})$. Definition 4 defines $\beta(\tau, \pi_\sigma) = \pi_{\tau \sigma}$ via left composition $\tau \circ \sigma$, and Lemma 17 claims this is independent both of the permutation representative $\sigma$ when $\pi_\sigma = \pi_{\sigma'}$ and of the chosen enumeration of $B$ (writing $b_{\sigma\rho(j)}$ on line 583 where re-enumerating $b' = b \circ \rho$ produces $b_{\rho\sigma(j)}$). Because $\pi_\sigma$ is indexed by coordinate positions $j \in \{1, \dots, n\}$ via $\sigma(j)$, permuting coordinates acts on the right ($\sigma \mapsto \sigma \circ \tau^{-1}$), whereas left composition fails both claims for $n \ge 3$: (i) for a single enumeration $b = (0, 1, 2)$ of $B = \{0, 1, 2\}$, $\sigma = \mathrm{id}$ and $\sigma' = (0\;2)$ satisfy $\pi_\sigma = \pi_{\sigma'}$ (since $b_{\sigma'(j)} = 2 - b_{\sigma(j)}$), yet for $\tau = (0\;1)$ we have $\pi_{\tau\sigma} \neq \pi_{\tau\sigma'}$; and (ii) for the rigid set $B = \{0, 1, 3\}$ with $b = (0, 1, 3)$, $\rho = (0\;1)$, $b' = b \circ \rho$, and $\tau = (1\;2)$, we have $\pi_{\mathrm{id}}^{(b')} = \pi_\rho^{(b)}$ yet $\pi_{\tau\rho}^{(b)} \neq \pi_\tau^{(b')}$.
- **Lean counterexamples**: `Papers.arxiv_2301_12771.erratum_action_beta_ill_defined` and `Papers.arxiv_2301_12771.erratum_action_beta_enum_dependent` (`Papers/arxiv_2301_12771/CharacteristicPlane.lean`).
- **Formalized statement**: `Papers.arxiv_2301_12771.planeAction`, `Papers.arxiv_2301_12771.planeAction_charPlane`, and `Papers.arxiv_2301_12771.orbit_charPlane_eq_charPlanes` (`Papers/arxiv_2301_12771/CharacteristicPlane.lean`), acting directly on ambient subspaces via coordinate permutation ($\pi_\sigma \mapsto \pi_{\sigma \circ \tau^{-1}}$), which is intrinsically independent of the enumeration of $B$ and transitive on the $\chi(B)$ characteristic planes.

---

### 3. $r = 1$ Boundary Case in the Proof of Corollary 32

- **Source location**: Section 2.4, proof of Corollary 32, `main.tex`, lines 1035–1047 (`arXiv:2301.12771v1`).
- **Note**: Corollary 32 states that for every divisor $r$ of $n$ or $n - 1$ ($n \ge 3$), there exists $B \in \mathcal{P}_n$ with $|G_B| = r$ (and Corollary 34 on line 1057 applies this to $r = 1$ to include $n! / 1 = n!$ in the range of $\chi$). The proof constructs $B = \bigcup_{h=1}^s C_h$ with $C_h = \{h, \varepsilon h, \dots, \varepsilon^{r-1}h\}$ for a primitive $r$-th root of unity $\varepsilon$, treating each $C_h$ as a regular $r$-gon of barycenter $0$. Regular $r$-gons are defined only for $r \ge 2$ (line 956), and evaluating the formula $C_h = \{h, \varepsilon h, \dots, \varepsilon^{r-1}h\}$ at $r = 1$ ($\varepsilon = 1, s = n$) yields the arithmetic progression $B = \{1, 2, \dots, n\}$, which is stabilized by the affine involution $X \mapsto (n + 1) - X$ and hence satisfies $|G_B| = 2 \neq 1$ for $n = 3$.
- **Lean counterexample**: `Papers.arxiv_2301_12771.erratum_orderexcp_arithProg_card_ne_one` (`Papers/arxiv_2301_12771/LargeAntichains.lean`).
- **Formalized statement**: `Papers.arxiv_2301_12771.exists_finSubsetSet_card_charPermGroup_eq` (`Papers/arxiv_2301_12771/Exceptional.lean`), proving Corollary 32 for all $r \ge 1$ dividing $n$ or $n - 1$ (handling $r = 1$ via the asymmetric witness $\{0, 1, \dots, n - 2, 2n\}$ in `exists_rigid_finSubsetSet`, and $r \ge 2$ via concentric regular $r$-gons).

---

### 4. $m = 0$ ($\Sigma_0 = \{[\emptyset]\}$) in Proposition 41

- **Source location**: Section 2.5, Proposition 41, `main.tex`, lines 1272–1277 (`arXiv:2301.12771v1`).
- **Note**: Proposition 41 states that for every $\Theta \in \bigcup_{m \in \mathbb{N}} \Sigma_m$, the upper set $\{\Xi \mid \Theta \le_p \Xi\}$ (and its intersection with $\bigcup_{m \in \mathbb{N}} \Sigma_m$) is finite, citing the degree-bound equations of Section 2.5 which require $m \ge 1$. Since $\mathbb{N}$ in the paper includes $0$ (line 161 defines $\Sigma_m$ for every $m \in \mathbb{N}$, with $\Sigma_0 = \{[\emptyset]\}$), for $m = 0$ and $\Theta = [\emptyset]$ the upper set contains every class $\Xi \neq [k]$ (via constant polynomials) and already meets $\bigcup_{m \in \mathbb{N}} \Sigma_m$ in the infinite set $\bigcup_{n \ge 1} \Sigma_n$.
- **Lean counterexample**: `Papers.arxiv_2301_12771.erratum_upperSet_sigmaFin_zero_infinite` (`Papers/arxiv_2301_12771/FiniteReductions.lean`).
- **Formalized statement**: `Papers.arxiv_2301_12771.finite_upperSet_of_sigmaFin_pos` and `Papers.arxiv_2301_12771.finite_sigma_upperSet_of_sigmaFin_pos` (`Papers/arxiv_2301_12771/FiniteReductions.lean`), proving finiteness for every $m \ge 1$ and $\Theta \in \Sigma_m$.

---

### 5. Extra Fiber Roots in the Point-Evaluation System (Proof of Theorem 42)

- **Source location**: Section 2.5, proof of Theorem 42, `main.tex`, lines 1333–1340 (`arXiv:2301.12771v1`).
- **Note**: To prove that $\mathcal{A}_m^\gamma(\Theta)$ is closed in $\Sigma_m$, the proof characterizes $(a_1, \dots, a_m) \in D(f_m)$ satisfying $\{a_1, \dots, a_m\} = P^{-1}(B)$ via the point-evaluation system ($P(a_j) = b_{\ell(j)}$ for all $j$, with $\ell$ surjective and $P$ of degree $\gamma$). Point evaluation enforces $\{a_1, \dots, a_m\} \subseteq P^{-1}(B)$ and $B \subseteq P(\{a_1, \dots, a_m\})$, but when $m < \gamma n$ it does not force potential additional roots of $P(X) - b_i$ to coincide with $\{a_1, \dots, a_m\}$. For $n = 2$, $B = \{0, 1\}$, $m = 3$, $\gamma = 2$, $(a_1, a_2, a_3) = (0, 2, 3)$, and $P(X) = \frac{1}{3} X (X - 2)$, this point-evaluation system holds ($P(0) = P(2) = 0 \in B$ and $P(3) = 1 \in B$), yet $P(-1) = 1 \in B$ gives $P^{-1}(B) = \{-1, 0, 2, 3\}$ of size $4 \neq 3$, and in fact $\{0, 2, 3\} \not\le_p \{0, 1\}$ (no polynomial reduces $\{0, 2, 3\}$ to $\{0, 1\}$, since $\{0, 2, 3\}$ is not symmetric about any center).
- **Lean counterexample**: `Papers.arxiv_2301_12771.erratum_varietypol_not_sufficient` (`Papers/arxiv_2301_12771/FiniteReductions.lean`).
- **Formalized statement**: `Papers.arxiv_2301_12771.isClosed_predClassesDeg` and `Papers.arxiv_2301_12771.isClosed_predClasses` (`Papers/arxiv_2301_12771/FiniteReductions.lean`), proving Theorem 42 as stated by enforcing full multiplicity factorizations $P(X) - b_i = c_\gamma \prod_{\ell(j) = i} (X - a_j)^{s_j + 1}$ across all multiplicity partitions.

---

### 6. Exact Degree Condition $c_\gamma \neq 0$ in the Incidence Variety $\mathcal{U}$ (Lemma 43)

- **Source location**: Section 2.5, Lemma 43, `main.tex`, lines 1349–1356 (`arXiv:2301.12771v1`).
- **Note**: Lemma 43 defines $\mathcal{U} \subseteq D(f_m) \times k^{\gamma+1}$ as the set of tuples $(a_1, \dots, a_m, c_0, \dots, c_\gamma)$ such that $\{a_1, \dots, a_m\} = P^{-1}(B)$ for $P(X) = \sum_{j=0}^\gamma c_j X^j$, without writing $c_\gamma \neq 0$ ($\deg P = \gamma$). Line 1401 of the proof and the application in Theorem 44 (lines 1478–1479) both treat $\mathcal{U} = \mathcal{U}(\gamma)$ as parametrizing polynomials of exact degree $\gamma$. When a smaller degree $\gamma' < \gamma$ also satisfies the degree-bound conditions of Section 2.5 — for instance $(n, m, \gamma) = (2, 4, 3)$ with $B = \{0, 1\}$, where $\gamma' = 2$ is also valid — omitting $c_3 \neq 0$ embeds the $3$-dimensional degree-$2$ locus $\{c_3 = 0\}$ inside $\mathcal{U}$, raising its Krull dimension to $3$ instead of $\gamma + 1 - (n\gamma - m) = 2$.
- **Lean counterexample**: `Papers.arxiv_2301_12771.erratum_incidVariety_unrestricted_dim` (`Papers/arxiv_2301_12771/IncidenceVariety.lean`).
- **Formalized statement**: `Papers.arxiv_2301_12771.IncidVariety`, `Papers.arxiv_2301_12771.isClosed_incidVariety`, `Papers.arxiv_2301_12771.isConstructible_incidVariety`, and `Papers.arxiv_2301_12771.topologicalKrullDim_incidVariety` (`Papers/arxiv_2301_12771/IncidenceVariety.lean`), incorporating exact degree $\deg P = \gamma$ (which holds automatically on every stratum $\mathcal{U}_{\vec{\ell}\vec{s}}$).

---

### 7. Uniqueness of Predecessors in $\Sigma_{2n-1}$ in Theorem 45(2)

- **Source location**: Section 2.5, Theorem 45(2) and proof, `main.tex`, lines 1509–1510 and 1524–1536 (`arXiv:2301.12771v1`).
- **Note**: Theorem 45(2) states that for every $n \ge 2$ and every $\Xi \in \Sigma_n$ there is a *unique* $\Theta \in \Sigma_{2n-1}$ such that $\Theta \le_p \Xi$. Existence holds for all $n \ge 2$ (and every such predecessor lies in $\mathcal{E}_{2n-1}^*$), and uniqueness holds when $n = 2$ (where $\Sigma_2$ is a singleton and $|\mathcal{E}_3^*| = 1$). However, for $n \ge 3$ and $B \in \mathcal{P}_n$, each choice of critical value $b_0 \in B$ produces the predecessor class $\Theta_{b_0} = [(X^2)^{-1}(B - b_0)] \in \Sigma_{2n-1}$ (the proof on lines 1525–1527 treats shifting $B$ to contain $0$ as canonical without accounting for the $n$ distinct choices of $b_0 \in B$). Since any linear bijection between negation-symmetric subsets of odd size $\ge 3$ fixes their barycenter $0$, $\Theta_{b_0} = \Theta_{b_1}$ holds if and only if an element of the linear stabilizer $H_B$ maps $b_0$ to $b_1$. Thus $\Theta \in \Sigma_{2n-1}$ with $\Theta \le_p [B]$ is unique if and only if $H_B$ acts transitively on $B$, equivalently $|G_B| = n$. In particular, for $n = 3$ and $B = \{0, 1, 4\}$, $[(X^2)^{-1}(\{0, 1, 4\})]$ and $[(X^2 + 1)^{-1}(\{0, 1, 4\})]$ are two distinct predecessors of $[B]$ in $\Sigma_5$. (Note that the converse uniqueness statement in Theorem 45(2) — that every $\Theta \in \mathcal{E}_{2n-1}^*$ reduces to a *unique* $\Xi \in \Sigma_n$ — holds unconditionally for all $n \ge 2$.)
- **Lean counterexample**: `Papers.arxiv_2301_12771.erratum_twontwo_not_unique_pred` (`Papers/arxiv_2301_12771/QuadraticReductions.lean`).
- **Amended statements**: `Papers.arxiv_2301_12771.exists_sigmaFin_two_mul_sub_one_le`, `Papers.arxiv_2301_12771.existsUnique_sigmaFin_three_le_two`, `Papers.arxiv_2301_12771.existsUnique_sigmaFin_two_mul_sub_one_le_iff`, `Papers.arxiv_2301_12771.existsUnique_sigmaFin_two_mul_sub_one_le_iff_card_charPermGroup`, and `Papers.arxiv_2301_12771.existsUnique_sigmaFin_ge_of_mem_evenExceptionalClasses_odd` (`Papers/arxiv_2301_12771/QuadraticReductions.lean`).

---

### 8. Trivial Sets $\emptyset$ and $k$ in the Intermediate Characterization in the Proof of Theorem 49

- **Source location**: Section 3.0, proof of Theorem 49, `main.tex`, lines 1722–1726 (`arXiv:2301.12771v1`).
- **Note**: At the start of the proof of Theorem 49, the text states that $[A]$ is $\le_p$-maximal if and only if for every polynomial $P$ of degree $\ge 2$, either $A \neq P^{-1}(P(A))$ or there exists $Q \in k[X]$ with $P(A) = Q^{-1}(A)$. That equivalence holds for proper nonempty subsets $A \subseteq k$ (where reductions use non-constant polynomials), whereas for $A = \emptyset$ and $A = k$ the second disjunct holds trivially for every $P$ of degree $\ge 2$ by taking $Q(X) = X$ ($P(\emptyset) = \emptyset = \mathrm{id}^{-1}(\emptyset)$ and $P(k) = k = \mathrm{id}^{-1}(k)$), even though neither $[\emptyset]$ nor $[k]$ is $\le_p$-maximal ($[\emptyset] <_p [\{0\}]$ and $[k] <_p [\{0\}]$). Because the proof proceeds by intersecting the dense open sets $\{A \mid A \neq P^{-1}(P(A))\}$ over all $P$ of degree $\ge 2$, every set in that dense $G_\delta$ intersection automatically satisfies $A \notin \{\emptyset, k\}$, so Theorem 49 itself holds as stated.
- **Lean counterexample**: `Papers.arxiv_2301_12771.erratum_1722_empty_and_univ` (`Papers/arxiv_2301_12771/InfiniteSets.lean`).
- **Formalized statement**: `Papers.arxiv_2301_12771.comeagre_isMax_polyClass` (`Papers/arxiv_2301_12771/InfiniteSets.lean`).

---

### 9. Quantifier Domain in the Proof of Proposition 50

- **Source location**: Section 3.0, proof of Proposition 50, `main.tex`, line 1761 (`arXiv:2301.12771v1`).
- **Note**: The displayed equivalence on line 1761 rewrites the set equality $A = (P \circ Q)^{-1}(A)$ as $\forall a \in A, (a \in A \leftrightarrow PQ(a) \in A)$ instead of quantifying over all $a \in k$: $\forall a \in k, (a \in A \leftrightarrow PQ(a) \in A)$. Quantifying only over $a \in A$ expresses $A \subseteq (P \circ Q)^{-1}(A)$ rather than equality; for example, with $P(X) = X^2$, $Q(X) = X$, and $A = \{0, 1\}$, every $a \in A$ satisfies $a^2 \in A$, whereas $-1 \in (P \circ Q)^{-1}(A) \setminus A$. Replacing $\forall a \in A$ with $\forall a \in k$ makes the condition closed in the Cantor topology on $\mathcal{P}(k)$ as used in the remainder of the proof.
- **Lean counterexample**: `Papers.arxiv_2301_12771.erratum_080420221014_quantifier_domain` (`Papers/arxiv_2301_12771/InfiniteSets.lean`).
- **Formalized statement**: `Papers.arxiv_2301_12771.isMeagre_minAboveTrivial` (`Papers/arxiv_2301_12771/InfiniteSets.lean`).

## Source & Attribution

- **Title**: *Reducibility by polynomial functions*
- **Author(s)**: Riccardo Camerlo, Carla Massaza
- **Copyright**: Copyright © 2023–2025 Riccardo Camerlo, Carla Massaza (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.12771 (`arXiv:2301.12771v1`); DOI: https://doi.org/10.1016/j.jpaa.2025.107907; *Journal of Pure and Applied Algebra* (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint `arXiv:2301.12771v1`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, lemmas, propositions, claims, theorems, corollaries, remarks, and appendix results in `main.tex` (`arXiv:2301.12771v1`, Sections 1–3 and the Appendix) are formalized inside `namespace Papers.arxiv_2301_12771` and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external megatheorems, and zero conditional conjecture hypotheses.

Minor statement discrepancies and proof notes encountered in `arXiv:2301.12771v1`, together with compiling counterexamples over algebraically closed fields of characteristic zero and the corresponding amended statements, are documented in `## Formalization Notes`.

## Mathematical Overview

Given a commutative ring or field $k$, a subset $A \subseteq k$ is *polynomially reducible* to $B \subseteq k$ ($A \le_p B$, `PolyReducible A B`) if $A = P^{-1}(B)$ for some univariate polynomial $P \in k[X]$. Mutual polynomial reducibility defines an equivalence relation $\equiv_p$ (`PolyBireducible`), whose quotient poset of *polynomial classes* is `PolyClass k`.

Over an algebraically closed field $k$ of characteristic zero, the paper investigates both the algebraic-geometric structure of polynomial classes of finite sets and the order-theoretic and descriptive set-theoretic behavior of polynomial reducibility on infinite sets:

1. **Finite sets and the quotient varieties $\Sigma_n$ (Sections 2.0–2.3)**:
   - Polynomial reducibility among nonempty proper subsets preserves finiteness and cannot increase cardinality; on finite sets of equal size $n \ge 1$, polynomial reducibility coincides with bireducibility and with the orbit relation of the affine-linear group $\mathcal{L} = \{c X + c' \mid c \neq 0\}$ (`LinearPoly k`), so each $\Sigma_n$ is an antichain (`sigmaFin_isAntichain`).
   - Viewing $n$-element subsets via the principal open set $D(f_n) \subseteq k^n$ of pairwise distinct $n$-tuples and the quotient maps $D(f_n) \xrightarrow{\theta} \mathcal{P}_n \xrightarrow{\theta'} \Sigma_n$, the Zariski quotient $\Sigma_n$ is an irreducible Noetherian $T_1$ variety of topological Krull dimension $n - 2$ for $n \ge 2$ (`topologicalKrullDim_sigmaFin`), whose closed sets are cut out by homogeneous, symmetric, translation-invariant polynomials (`exists_zeroSet_eq_of_isClosed_sigmaFin`).
   - For any Polish algebraically closed field $k$ of characteristic zero with Borel field operations (including $k = \mathbb{C}$), polynomial bireducibility on $Fin = \bigcup_{n \in \mathbb{N}} \mathcal{P}_n$ (`FinCompactSubset k`) is Borel smooth (`polyBireducible_finCompactSubset_isSmooth`).
   - For $n = 3$, the coordinate ring $\Gamma(\Sigma_3)$ is generated over $k$ by $W_3^2 / f_3$ (`gammaSigmaFinThreeAlgEquiv`), inducing a Zariski homeomorphism $\Sigma_3 \simeq \mathbb{A}^1_k$ (`sigmaFinThreeHomeomorph`).

2. **Exceptional classes, enriched Vandermonde matrices, and predecessor varieties (Sections 2.4–2.5 & Appendix)**:
   - A set $B \in \mathcal{P}_n$ ($n \ge 3$) is *exceptional* (`IsExceptionalSet`) when its characteristic number $\chi(B) = n! / |G_B|$ is strictly less than $n!$. The characteristic permutation group $G_B$ (`charPermGroup B`) is cyclic of order dividing $n$ or $n - 1$, and exceptional sets are precisely finite unions of concentric regular $r$-gons, possibly together with their common barycenter (`isExceptionalSet_iff_union_regularGon`).
   - The loci $\mathcal{E}_n$ and $\mathcal{E}_n^*$ of exceptional and even-exceptional classes are closed in $\Sigma_n$ (`isClosed_exceptionalClasses`, `isClosed_evenExceptionalClasses`) of dimension $\lfloor (n - 2) / 2 \rfloor$ (`topologicalKrullDim_exceptionalClasses`, `topologicalKrullDim_evenExceptionalClasses`).
   - Using full-rank confluent/enriched Vandermonde matrices (`rank_enrichedVandermonde`) and Jacobian smoothness of multiplicity-stratified incidence varieties $\mathcal{U}(\gamma)$ (`isJacobianSmoothAt_incidStratum`, `topologicalKrullDim_incidVariety`), the predecessor locus $\mathcal{A}_m(\Theta) = \{\Xi \in \Sigma_m \mid \Xi \le_p \Theta\}$ is closed in $\Sigma_m$ (`isClosed_predClasses`) of exact Krull dimension $m / n - 1$ when $n \mid m$ and $\lfloor m / n \rfloor + (m \bmod n) - n$ when $m \bmod n \neq 0$ (`topologicalKrullDim_predClasses`).
   - Universal incidence varieties $\mathcal{W}_{\vec{\ell}\vec{s}\vec{i}}$ show that $\le_p$-maximal classes below $\Sigma_1$ form an antichain meeting each $\Sigma_m$ ($m \ge 2$) in a nonempty Zariski-open subset, of cardinality $|k|$ for every $m \ge 3$ (`exists_large_antichain_sigmaGeTwo`).

3. **Infinite and coinfinite sets (Section 3)**:
   - Every infinite/coinfinite set is $\le_p$-incomparable with all finite and cofinite sets, the equicardinal stratum $\Sigma_{|k|} \cap \check{\Sigma}_{|k|}$ contains $2^{|k|}$ $\le_p$-maximal classes (`cardinal_mk_maximalEquicardClasses`), and for countable $k$ the $\le_p$-maximal sets are comeagre in the Cantor product topology on $\mathcal{P}(k)$ while minimal nontrivial sets are meagre (`comeagre_isMax_polyClass`, `isMeagre_minAboveTrivial`).
   - Over any subfield $k \subseteq \mathbb{C}$, dyadic annuli yield an order-embedded $\mathbb{Z}$-chain of unbounded, co-unbounded sets (`exists_zChain_unbounded_counbounded`) as well as polynomially bireducible infinite/coinfinite sets not linked by any linear polynomial (`exists_polyBireducible_infinite_coinfinite_not_linear`).

## Shared Carrier and Library Dependencies

- **Mathlib & TauCeti**: `Polynomial`, `MvPolynomial`, `MvPolynomial.IsSymmetric`, `MvPolynomial.IsHomogeneous`, `AlgebraicGeometry.affineZariskiTopology`, `topologicalKrullDim`, `ringKrullDim`, `TauCeti.jacobiMatrixAt`, `TauCeti.SetTheory.Descriptive.BorelReducibility`, `MeasureTheory.PolishSpace`, `BaireSpace`, `IsMeagre`.
- **PaperLib**:
  - `PaperLib.AlgebraicGeometry.Variety.{AffineZariski, Constructible, PolynomialImageDim, AffineDimensionFiber, AffineDimension}` — classical affine Zariski closed/constructible sets, Jacobian smoothness dimension on basic open subsets, and finite-fiber dimension preservation.
  - `PaperLib.RingTheory.Jacobian.Smoothness` — Jacobian smoothness criteria (`MvPolynomial.IsJacobianSmoothAt`).
  - `PaperLib.RingTheory.MvPolynomial.TranslationInvariantSymmetric` — discriminant product $f_n$, centered power sums $W_j$, and the Liptrap algebra basis of symmetric translation-invariant polynomials.
  - `PaperLib.LinearAlgebra.Determinant.ConfluentVandermonde` — confluent (Hermite) Vandermonde matrices, Hermite interpolation, and full row rank over fields.
  - `PaperLib.Computability.EffectiveDescriptive.Pi03Completeness`, `PaperLib.Topology.Hyperspace.{FiniteSubset, Polish}`, and `PaperLib.SetTheory.Descriptive.LusinNovikov` — canonical Wadge reducibility (`TopologicalSpace.WadgeReducible`), Vietoris finite-subset hyperspaces, and Lusin–Novikov Borel section machinery.

## Section-to-Module Mapping

| Paper Section (`main.tex` lines) | Module | Main Contents |
|:--- |:--- |:--- |
| Sec. 1 & Sec. 2.0 (1–332) | `Papers/arxiv_2301_12771/Basic.lean` | `FunctionReducible`, `PolyReducible`, `PolyBireducible`, `PolyClass`, `TopologicalSpace.WadgeReducible`, ordered fields (Proposition 2), cardinality dichotomy (Proposition 4), `FinSubsetSet`, `SigmaFin`, `LinearPoly`, orbit characterization (Definition 2, Corollary 8), and finiteness bounds (Remark 9) |
| Sec. 2.1 (333–476) | `Papers/arxiv_2301_12771/SigmaVariety.lean` | $D(f_n)$, $\theta$, $\theta'$, coordinate rings $\Gamma(D(f_n))$, $\Gamma(\mathcal{P}_n)$, $\Gamma(\Sigma_n)$ (Lemma 11), closed sets on $\Sigma_n$, irreducibility, Noetherianity, and $T_1$ property |
| Sec. 2.2 part 1 (477–610, 671–692) | `Papers/arxiv_2301_12771/CharacteristicPlane.lean` | Characteristic planes $\pi_\sigma$ (Remark 15), characteristic number $\chi(B)$, `planeAction`, normalized coordinates $\Lambda_h$, and Borel smoothness on $Fin = \bigcup_{n \in \mathbb{N}} \mathcal{P}_n$ (`FinCompactSubset k`) |
| Sec. 2.2 part 2 (544–555, 611–663, 1093–1097) | `Papers/arxiv_2301_12771/SigmaDimension.lean` | Normalized open set $D(S_n)$, diagram maps $\eta, \xi, \eta'$, $\dim [B] = 2$, $\dim \Sigma_n = n - 2$ (Corollary 16), and preimage dimension shift (Equation (31)) |
| Sec. 2.3 (693–738) | `Papers/arxiv_2301_12771/SigmaThree.lean` | Generator $W_3^2 / f_3$, $\Gamma(\Sigma_3) \simeq_k k[T]$, and $\Sigma_3 \simeq \mathbb{A}^1_k$ (Theorem 20) |
| Sec. 2.4 part 1 (740–1073) | `Papers/arxiv_2301_12771/Exceptional.lean` | `IsExceptionalSet`, $G_B$ (`charPermGroup`), $H_B$ (`charPolyGroup`), cyclicity and divisibility (Proposition 28), regular $r$-gons (Theorem 30), and range of $\chi$ (Corollaries 32–35) |
| Sec. 2.4 part 2 (1081–1187) | `Papers/arxiv_2301_12771/ExceptionalVariety.lean` | Closedness of $\mathcal{E}_n, \mathcal{E}_n^*$ (Proposition 36), $r$-gon strata $E_r$ (Lemma 37), $\dim \mathcal{E}_n = \dim \mathcal{E}_n^* = \lfloor (n - 2) / 2 \rfloor$ (Corollary 38), and $\mathcal{E}_3, \mathcal{E}_3^*$ |
| Sec. 2.5 part 1 (1074–1079, 1188–1346) | `Papers/arxiv_2301_12771/FiniteReductions.lean` | `ValidDegreeTriple`, finiteness of reducing polynomials (Lemma 39), privileged reductions (Lemma 40), upper-set finiteness (Proposition 41), and closedness of $\mathcal{A}_m(\Theta)$ (Theorem 42) |
| Appendix & Sec. 2.5 (1413–1416, 1853–1904) | `Papers/arxiv_2301_12771/EnrichedVandermonde.lean` | Enriched Vandermonde matrices, full row rank (Theorem 53), kernel Krull dimension, and existence of degree-$\gamma$ reductions (Lemma 43(a)) |
| Sec. 2.5 part 2 (1349–1460) | `Papers/arxiv_2301_12771/IncidenceVariety.lean` | Incidence variety $\mathcal{U}(\gamma)$, multiplicity strata $\mathcal{U}_{\vec{\ell}\vec{s}}$, Jacobian smoothness Claim, constructibility, and $\dim \mathcal{U}(\gamma) = \gamma + 1 - (n\gamma - m)$ (Lemma 43) |
| Sec. 2.5 part 3 (1505–1630) | `Papers/arxiv_2301_12771/QuadraticReductions.lean` | Quadratic reductions (Theorem 45(1, 2, 3b)), uniqueness characterization in $\Sigma_{2n-1}$, incompatibility on $\Sigma_{2n}$ (Proposition 46), commuting lower bounds, and roots-of-unity sublattice $\mathcal{R}$ |
| Sec. 2.5 part 4 (1461–1518, 1595–1596, 1637) | `Papers/arxiv_2301_12771/PredecessorDimension.lean` | Exact Krull dimension of $\mathcal{A}_m^\gamma(\Theta)$ and $\mathcal{A}_m(\Theta)$ (Theorem 44), $\dim \mathcal{A}_{2n}^2(\Theta) = 1$ (Theorem 45(3a)), partition of $\mathcal{E}_{2n}^*$, and non-minimality above $[\emptyset]$ |
| Sec. 2.5.1 part 1 (1631–1670) | `Papers/arxiv_2301_12771/UniversalIncidence.lean` | $|\Sigma_m| = |k|$ for $m \ge 3$, universal incidence strata $\mathcal{W}_{\vec{\ell}\vec{s}\vec{i}}$, Jacobian smoothness, and proper closed containment for $(n - 1)\gamma > n + 1$ |
| Sec. 2.5.1 part 2 (1639–1672) | `Papers/arxiv_2301_12771/LargeAntichains.lean` | Maximal classes below $\Sigma_1$ and the large antichain theorem (Theorem 47: `exists_large_antichain_sigmaGeTwo`) |
| Sec. 3.0 (1674–1768) | `Papers/arxiv_2301_12771/InfiniteSets.lean` | Incomparability with finite/cofinite sets, $2^{|k|}$ maximal classes in $\Sigma_{|k|} \cap \check{\Sigma}_{|k|}$ (Theorem 48), and Baire category theorems on $\mathcal{P}(k)$ (Theorem 49, Proposition 50) |
| Sec. 3.1 (1769–1826) | `Papers/arxiv_2301_12771/ComplexSubfield.lean` | Density in $\mathbb{C}$, boundedness invariance, order-embedded $\mathbb{Z}$-chain (Proposition 51), and non-linear bireducibility of infinite/coinfinite sets (Section 3.1) |
| Umbrella | `Papers/arxiv_2301_12771/` | Re-exports all 16 leaf modules under `namespace Papers.arxiv_2301_12771` |
