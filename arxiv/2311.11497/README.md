# Transitive and Non-Transitive Subgroups of Permutation Groups

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of `arXiv:2311.11497v1` in Lean 4 under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with no external `megatheorem` axioms or conditional conjecture
hypotheses.

## Formalization Notes

The notes below record minor statement discrepancies observed while formalizing
Arda Demirhan, Jacob Miller, Yixu Qiu, Thomas J. Tucker, and Zheng Zhu,
*"Transitive and non-transitive subgroups of permutation groups"*, `arXiv:2311.11497v1`
(`main.tex`). None of these items affects the validity of the
paper's main theorems (Theorem 1.1 and Theorem 1.2), and each amended statement together with an
explicit counterexample to the literal wording is formalized in `Papers/arxiv_2311_11497/`.

### 1. Proposition 3.1 (`\label{theta}`, `main.tex` lines 227–240): Normality of $N_2$

- **Compiled statement**: Assumes $p < q$ are primes, $G \le S_{pq}$ is transitive, $N_1$ is a
  transitive normal subgroup of $G$, and $N_2$ is a non-transitive subgroup of $G$ with
  $|N_1| = |N_2|$, without stating $N_2 \trianglelefteq G$.
- **Observation**: Line 243 of the proof invokes Lemma 3.1 on $N_2$, which requires
  $N_2 \trianglelefteq G$ (matching the standing setup in the abstract, introduction, and the
  application to Theorem 1.2 where $G / N_2$ is formed). Without $N_2 \trianglelefteq G$, $N_2$
  need not have equicardinal orbits: for $p = 2 < q = 3$, let $G \cong S_3 \times S_3 \le S_6$ act
  faithfully and transitively on the $6$-element underlying set of $S_3$ via
  $(a, b) \cdot x = a x b^{-1}$, let $N_1 = S_3 \times \{1\} \trianglelefteq G$ (regular, hence
  transitive of order $6$), and let $N_2 = \{(u, u) \mid u \in S_3\} \le G$ (conjugation action on
  $S_3$, non-normal and non-transitive of order $6$ with orbit sizes $1, 2, 3$). Then no injective
  homomorphism $\theta : G \to S_2 \wr S_3$ satisfies (i)–(iii).
- **Formalization**: Repaired with `[N₂.Normal]` in
  `Papers.arxiv_2311_11497.exists_wreath_embedding_of_normal_nonTransitive`
  (`WreathEmbedding.lean`); counterexample formalized in
  `Papers.arxiv_2311_11497.counterexample_prop_theta_not_normal` (`Counterexamples.lean`) and
  `Papers.arxiv_2311_11497.exists_wreath_embedding_counterexample_of_not_normal`
  (`WreathEmbedding.lean`).

### 2. Theorem 4.2 (`\label{Burn}`, `main.tex` lines 310–315): Affine Containment Up to Conjugacy

- **Compiled statement**: States that for prime $q$, every transitive subgroup $A \le S_q$ is
  either a subgroup of $\mathrm{A}_1(q)$ (the affine linear group on $\mathbb{F}_q$) or doubly
  transitive containing a nonabelian simple normal subgroup.
- **Observation**: Even after identifying $\{1, \dots, q\}$ with $\mathbb{F}_q$, the affine branch
  holds up to conjugacy in $\mathrm{Sym}(\mathbb{F}_q)$ (equivalently, up to renumbering by a
  bijection $\{1, \dots, q\} \simeq \mathbb{F}_q$), rather than literal subgroup inclusion in a
  fixed copy of $\mathrm{A}_1(q)$. For $q = 5$, the cyclic subgroup
  $A = \langle (0\;1\;3\;4\;2) \rangle \le \mathrm{Sym}(\mathbb{F}_5)$ of order $5$ is transitive,
  neither $2$-transitive nor containing a nonabelian simple subgroup, and not literally contained
  in $\mathrm{AGL}_1(\mathbb{F}_5)$ (though conjugate to $\langle x \mapsto x + 1 \rangle$).
- **Formalization**: Stated with conjugation / bijection transport in
  `Equiv.Perm.burnside_prime_degree`, `Equiv.Perm.burnside_prime_degree_of_card` (`Burnside.lean`),
  and `Papers.arxiv_2311_11497.burnside_prime_degree` (`PrimeDegreeSubgroups.lean`);
  counterexample to literal inclusion formalized in
  `Papers.arxiv_2311_11497.counterexample_burnside_not_literal_affine` (`Counterexamples.lean`).

### 3. Lemma 4.1 (`\label{contain}`, `main.tex` lines 329–335): Primality of the Degree $q$

- **Compiled statement**: States for $G \le S_q$ and a transitive simple normal subgroup
  $H \trianglelefteq G$ that every nontrivial normal subgroup $N \trianglelefteq G$ contains $H$
  (and hence $N = \{e\}$ whenever $p \nmid [G : H]$ and $p \mid [G : N]$), without stating that
  $q$ is prime (whereas Theorems 4.1–4.2, Proposition 4.1, and Lemma 4.2 in Section 4 each state
  primality of $q$ explicitly).
- **Observation**: Line 343 of the proof uses that any transitive subgroup of $S_q$ contains a
  $q$-cycle, which requires $q$ to be prime. In composite degree $q = 12$ with $p = 3$, let $A_5$
  act transitively on the $12$ left cosets of a $5$-cycle subgroup $K \le A_5$, and let $\tau_0$
  be the commuting involution induced by right multiplication by an element normalizing $K$. Then
  $G = H \times N \cong A_5 \times C_2 \le S_{12}$ has transitive simple normal $H \cong A_5$ with
  $3 \nmid [G : H] = 2$ and nontrivial normal $N \cong C_2$ with $3 \mid [G : N] = 60$ and
  $H \not\le N$.
- **Formalization**: Stated for prime $q$ in
  `Equiv.Perm.simple_normal_le_of_normal_ne_bot_of_prime_card`,
  `Equiv.Perm.eq_bot_of_normal_of_not_dvd_index_of_prime_card` (`Basic.lean`),
  `Papers.arxiv_2311_11497.simple_normal_le`, and
  `Papers.arxiv_2311_11497.eq_bot_of_normal_of_not_dvd_index` (`PrimeDegreeSubgroups.lean`);
  composite-degree counterexample formalized in
  `Papers.arxiv_2311_11497.counterexample_contain_composite_degree` (`Counterexamples.lean`).

### 4. Proposition 4.1 and Lemma 4.2 (`\label{trivial}`, `main.tex` lines 352–384): Typographical $S_p$ vs. $S_q$

- **Compiled statements**: Both Proposition 4.1 and Lemma 4.2 let $p < q$ be primes with
  $p \nmid (q - 1)$ and write *"If $A$ is a transitive subgroup of $S_p$, and $B$ is a normal
  subgroup of $A$ with $p \mid [A : B]$..."*, concluding $B = \{e\}$ in Proposition 4.1 and
  $q \mid [A : B]$ in Lemma 4.2.
- **Observation**: Both proofs work with $A \le S_q$ (applying Burnside's and Wielandt's theorems
  in degree $q$ at lines 358–370, and explicitly writing *"since for any transitive subgroup $A$ of
  $S_q$, we must have $q \mid |A|$"* at lines 377–378). For $A \le S_p$, Proposition 4.1 happens to
  remain true because $p^2 \nmid p!$, whereas Lemma 4.2 does not hold as stated because $|A| \mid p!$
  is never divisible by $q > p$ (for $p = 3 < q = 5$, $A = S_3$, and $B = \{e\}$, we have
  $3 \mid [A : B] = 6$ and $5 \nmid 6$).
- **Formalization**: Both the literal $S_p$ version
  (`Papers.arxiv_2311_11497.eq_bot_of_normal_of_dvd_index_perm_prime`) and the intended $S_q$
  versions (`Papers.arxiv_2311_11497.eq_bot_of_normal_of_dvd_index_of_lt_prime` and
  `Papers.arxiv_2311_11497.dvd_index_of_normal_of_dvd_index_of_lt_prime`) are proved in
  `PrimeDegreeSubgroups.lean`; the $S_p$ counterexample to Lemma 4.2 is formalized in
  `Papers.arxiv_2311_11497.counterexample_lemma_pq_perm_prime` (`Counterexamples.lean`).

### 5. Lemma 5.1 (`\label{product-index}`, `main.tex` lines 389–411): Sequential Kernel Subfactors vs. Full Projections

- **Compiled statement**: For a subgroup $A \le \prod_{i=1}^n G_i$ and a normal subgroup
  $B \trianglelefteq A$, claims there exist normal subgroups $M_i \trianglelefteq \pi_i(A)$ of the
  coordinate projections $\pi_i(A)$ such that $[A : B] = \prod_{i=1}^n [\pi_i(A) : M_i]$.
- **Observation**: In the inductive step (lines 404–408), the inductive hypothesis applies to
  $A' = \ker(\pi_n) \cap A \le \prod_{i=1}^{n-1} G_i$, whose coordinate projections $\pi_i(A')$ can
  be proper subgroups of $\pi_i(A)$. Over the full projections $\pi_i(A)$, the formula need not
  admit normal subgroups $M_i \trianglelefteq \pi_i(A)$: for $n = 2$, $G_1 = G_2 = S_3$,
  $A = \{(\sigma, \tau) \in S_3 \times S_3 \mid \mathrm{sgn}(\sigma) = \mathrm{sgn}(\tau)\}$, and
  $B = \{1\} \trianglelefteq A$, we have $[A : B] = 18$ and $\pi_1(A) = \pi_2(A) = S_3$, while the
  normal subgroups of $S_3$ have indices in $\{1, 2, 6\}$, no two of which multiply to $18$. Note
  that Lemma 5.2 nevertheless holds unconditionally as stated (proved in
  `Papers.arxiv_2311_11497.dvd_index_of_normal_of_dvd_index_pi` by analyzing whether
  $\pi_i(\ker(\pi_n) \cap A)$ is trivial or transitive of prime degree $q$).
- **Formalization**: Lemma 5.1 is proved for the sequential kernel subfactors
  $H_i = \pi_i(A \cap \bigcap_{j > i} \ker(\pi_j))$ (`truncFactor`) in
  `Papers.arxiv_2311_11497.exists_normal_truncFactor_index_eq` (`MainTheorem.lean`), and the
  $S_3 \times_{C_2} S_3$ counterexample to the full-projection formula is formalized in
  `Papers.arxiv_2311_11497.counterexample_product_index_projections` (`Counterexamples.lean`).

## Source & Attribution

- **Title**: *Transitive and non-transitive subgroups of permutation groups*
- **Author(s)**: Arda Demirhan, Jacob Miller, Yixu Qiu, Thomas J. Tucker, Zheng Zhu
- **Copyright**: Copyright © 2023 Arda Demirhan, Jacob Miller, Yixu Qiu, Thomas J. Tucker, Zheng Zhu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.11497 (`arXiv:2311.11497v1`); arXiv math.GR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This directory formalizes the theorems, propositions, lemmas, definitions, and proof arguments of
`arXiv:2311.11497v1` under standard Lean axioms:

1. **Existence for degrees with a repeated prime-totient factor (Theorem 1.1 / Section 2)**: For any positive integer $n$ admitting a prime divisor $p \mid n$
   with $p \mid \varphi(n)$, there exists a transitive subgroup
   $G \le \mathrm{Sym}(\mathrm{Fin}\,n)$ containing a transitive normal subgroup $N_1 \trianglelefteq G$
   and a non-transitive normal subgroup $N_2 \trianglelefteq G$, both of index $p$ (so
   $G / N_1 \simeq^* G / N_2$).
2. **Orbit equicardinality and imprimitive wreath product embedding (Section 3)**: Orbits of a normal subgroup of a transitive permutation group have equal
   cardinality; for primes $p < q$, any transitive subgroup $G \le \mathrm{Sym}(\mathrm{Fin}\,(p q))$
   containing a transitive normal subgroup $N_1$ and a non-transitive normal subgroup $N_2$ of equal
   order embeds injectively into the permutation wreath product
   $\mathrm{Sym}(\mathrm{Fin}\,q) \wr \mathrm{Sym}(\mathrm{Fin}\,p)$ so that $\theta(N_1)$ acts
   transitively on $\mathrm{Fin}\,p \times \mathrm{Fin}\,q$, $\theta(N_2) \le \ker(p_1)$, and each
   block coordinate image $\pi_i(\theta(N_2))$ acts transitively on $\mathrm{Fin}\,q$.
3. **Prime-degree permutation groups (Section 4)**: Wielandt's cyclic normalizer-quotient theorem
   $|N_{S_q}(A) / A| \mid q - 1$, Burnside's dichotomy between subgroups conjugate into
   $\mathrm{AGL}_1(\mathbb{F}_q)$ and $2$-transitive groups with a nonabelian simple normal
   subgroup, minimal containment of transitive simple normal subgroups in prime degree, and the
   index-divisibility implication $p \mid [A : B] \implies q \mid [A : B]$ for normal subgroups
   $B \trianglelefteq A \le \mathrm{Sym}(\mathrm{Fin}\,q)$ when $p < q$ are primes with
   $p \nmid q - 1$. Both Wielandt's theorem and Burnside's prime-degree theorem are proved from
   first principles under standard Lean axioms in
   `PaperLib.GroupTheory.Perm.PrimeDegree.{Basic,Wielandt,BurnsideCharacters,Burnside}`.
4. **Subdirect product index divisibility and main non-existence theorem (Section 5 and Theorem 1.2)**: Sequential kernel subfactor
   index factorization for normal subgroups of finite direct products, prime-divisor transfer for
   subgroups $A \le (\mathrm{Sym}(\mathrm{Fin}\,q))^n$ with transitive coordinate projections, and
   the main theorem that for primes $p < q$ with $p \nmid q - 1$, no subgroup
   $G \le \mathrm{Sym}(\mathrm{Fin}\,(p q))$ contains normal subgroups $N_1, N_2 \trianglelefteq G$
   with $N_1$ transitive, $N_2$ non-transitive, and $G / N_1 \simeq^* G / N_2$ (making explicit the
   normality of $N_1, N_2$ presupposed by the quotient-group notation $G / N_1 \cong G / N_2$).

Minor statement discrepancies in `arXiv:2311.11497v1` (along with concrete counterexamples on
permutation-group carriers) are documented in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2311_11497/`: top-level umbrella module re-exporting all paper modules.
- `Papers/arxiv_2311_11497/Existence.lean`: Theorem 1.1 and the concrete
  degree-$6$ witness (`exists_transitive_subgroup_normal_transitive_and_nonTransitive`,
  `exists_transitive_subgroup_witness_six`).
- `Papers/arxiv_2311_11497/WreathEmbedding.lean`: Lemma 3.1, wreath product and
  block-coordinate API (`PermWreath`, `permWreathToPerm`, `wreathTopProj`, `wreathCoordProj`,
  `wreathKerCoordHom`, `wreathBlockImage`), and Proposition 3.1 (`\label{theta}`,
  `exists_wreath_embedding_of_normal_nonTransitive`).
- `Papers/arxiv_2311_11497/PrimeDegreeSubgroups.lean`: Theorem 4.1, Theorem 4.2, Lemma 4.1, Proposition 4.1, and
  Lemma 4.2, specialized to `Equiv.Perm (Fin q)` from
  `PaperLib.GroupTheory.Perm.PrimeDegree.{Basic,Wielandt,BurnsideCharacters,Burnside}`.
- `Papers/arxiv_2311_11497/MainTheorem.lean`: Lemma 5.1 (`\label{product-index}`,
  `exists_normal_truncFactor_index_eq`), Lemma 5.2 (`\label{index2}`,
  `dvd_index_of_normal_of_dvd_index_pi`), Theorem 1.2 (`\label{main-thm}`,
  `not_exists_normal_transitive_nonTransitive_quotientEquiv`), and sharpness witnesses.
- `Papers/arxiv_2311_11497/Counterexamples.lean`: counterexamples corresponding to the five
  statement notes in `## Formalization Notes`.
