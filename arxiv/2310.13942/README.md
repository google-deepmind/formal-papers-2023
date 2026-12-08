# Approximate Implication for Probabilistic Graphical Models (`arXiv:2310.13942v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Batya Kenig, *Approximate Implication for Probabilistic Graphical Models*
(`arXiv:2310.13942v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, and
`Quot.sound`, with no external axioms or conditional conjecture hypotheses).

## Formalization Notes

**Source**: Batya Kenig, *Approximate Implication for Probabilistic Graphical Models*,
`arXiv:2310.13942v1` (https://arxiv.org/abs/2310.13942, DOI:
https://doi.org/10.1613/jair.1.16467).

All main theorems of `arXiv:2310.13942v1` (Theorems 4.1, 4.2, 4.3, 4.4, 7.1, and 9.4, as well as
the tightness construction in Section 8.1 and all Appendix A lemmas) hold as stated. Two auxiliary
lemmas in Section 6 (`PropertiesOfExactImplication.tex`) omit non-triviality and disjointness
side-conditions on conditional independence (CI) triples; neither affects any downstream proof in
the paper because all downstream invocations apply these lemmas to non-trivial pairwise-disjoint
triples. Both discrepancies are documented below together with non-degenerate counterexamples and
amended theorems in `Papers/arxiv_2310_13942/ExactImplication.lean`.

---

### 1. Non-triviality of $\tau$ in Lemma 6.9 (`PropertiesOfExactImplication.tex`)

- **Compiled statement (`arXiv:2310.13942v1`, `PropertiesOfExactImplication.tex`, lines 63–66; proof lines 67–69)**:
  For a set of CIs $\Sigma$ and a CI $\tau = (A; B \mid C)$, if
  $\Delta_n \models_{\mathrm{EI}} \Sigma \implies \tau$, then there exists
  $\sigma = (X; Y \mid Z) \in \Sigma$ such that $Z \subseteq C$, $X \not\subseteq C$, and
  $Y \not\subseteq C$.
- **Note**: The proof defines the atom $t \coloneqq \Omega \setminus C$ and asserts
  $t \in \mathrm{m}(\tau) = \mathrm{m}(A) \cap \mathrm{m}(B) \cap \mathrm{m}^c(C)$. However,
  $(\Omega \setminus C) \cap A \ne \emptyset$ and $(\Omega \setminus C) \cap B \ne \emptyset$
  hold if and only if $A \not\subseteq C$ and $B \not\subseteq C$. When $A \subseteq C$ (even if
  $\Sigma$ is non-empty and every component of $\sigma \in \Sigma$ and $\tau$ is non-empty with
  $A \cap B = \emptyset$), $I_h(A; B \mid C) = 0$ holds identically for all polymatroids $h$, so
  $\Delta_n \models_{\mathrm{EI}} \Sigma \implies \tau$ holds regardless of $\Sigma$.
- **Counterexample (`Papers.arxiv_2310_13942.counterexample_simpleExistenceLemma`)**: On `Fin 4`,
  take $\Sigma = \{(\{2\}; \{3\} \mid \{1\})\}$ and $\tau = (\{0\}; \{1\} \mid \{0\})$. Every set
  component in $\Sigma$ and $\tau$ is non-empty, $\{2\}, \{3\}, \{1\}$ are pairwise disjoint, and
  $\{0\} \cap \{1\} = \emptyset$, yet $\Delta_4 \models_{\mathrm{EI}} \Sigma \implies \tau$ holds
  while the sole triple $\sigma \in \Sigma$ has $Z = \{1\} \not\subseteq \{0\} = C$.
- **Amended statement (`Papers.arxiv_2310_13942.exists_mem_not_subset_cond_of_exactImplies`)**:
  Adding the non-triviality hypotheses `¬ τ.1 ⊆ τ.2.2` ($A \not\subseteq C$) and
  `¬ τ.2.1 ⊆ τ.2.2` ($B \not\subseteq C$) ensures $\Omega \setminus C \in \mathrm{m}(\tau)$ and
  yields the stated $\sigma \in \Sigma$.

---

### 2. Non-triviality of $\tau$ and antecedent disjointness in Lemma 6.11 (`PropertiesOfExactImplication.tex`)

- **Compiled statement (`arXiv:2310.13942v1`, `PropertiesOfExactImplication.tex`, lines 156–163)**:
  Let $\Sigma$ be a set of CIs and $\tau$ a CI such that
  $\Gamma_n \models_{\mathrm{EI}} \Sigma \implies \tau$. Then there exists $\sigma \in \Sigma$
  such that $\mathrm{vars}(\tau) \subseteq \mathrm{vars}(\sigma)$,
  $\mathrm{vars}(\tau) \cap \sigma_1 \ne \emptyset$, and
  $\mathrm{vars}(\tau) \cap \sigma_2 \ne \emptyset$.
- **Note**: Two implicit assumptions are used in the parity-distribution proof (lines
  164–222, specifically lines 189–207):
  1. **Non-triviality of $\tau = (A; B \mid C)$ ($A \not\subseteq C$ and $B \not\subseteq C$)**:
     the proof evaluates the parity distribution on $\mathrm{vars}(\tau)$ to obtain
     $I_P(A; B \mid C) = 1$, which requires both $A \setminus C$ and $B \setminus C$ to be
     non-empty. On `Fin 4`, $\Sigma = \{(\{2\}; \{3\} \mid \{1\})\}$ and
     $\tau = (\{0\}; \{1\} \mid \{0\})$ satisfy $\Gamma_4 \models_{\mathrm{EI}} \Sigma \implies
     \tau$, yet $\mathrm{vars}(\tau) = \{0, 1\} \not\subseteq \{1, 2, 3\} = \mathrm{vars}(\sigma)$
     (`Papers.arxiv_2310_13942.counterexample_implicationCovers_trivialTarget`).
  2. **Disjointness $X \cap Y = \emptyset$ for antecedents $\sigma = (X; Y \mid Z) \in \Sigma$**:
     for a conditional-entropy antecedent with $X = Y$, vanishing $I_h(X; X \mid Z) = h(X \mid Z) =
     0$ implies $I_h(X; W \mid Z) = 0$ for arbitrary $W$ outside $\mathrm{vars}(\sigma)$ by
     polymatroid monotonicity and submodularity. Concretely, on `Fin 3`, the non-empty antecedent
     $\Sigma = \{(\{0\}; \{0\} \mid \{2\})\}$ and the non-trivial pairwise-disjoint target
     $\tau = (\{0\}; \{1\} \mid \{2\})$ satisfy $\Gamma_3 \models_{\mathrm{EI}} \Sigma \implies
     \tau$, while $\mathrm{vars}(\tau) = \{0, 1, 2\} \not\subseteq \{0, 2\} =
     \mathrm{vars}(\sigma)$
     (`Papers.arxiv_2310_13942.counterexample_implicationCovers_nonDisjoint`).
- **Amended statement
  (`Papers.arxiv_2310_13942.exists_cover_of_exactImplies_polymatroidCone`)**: Assuming
  `¬ τ.1 ⊆ τ.2.2`, `¬ τ.2.1 ⊆ τ.2.2`, and `∀ σ ∈ S, Disjoint σ.1 σ.2.1`, the parity-distribution
  construction establishes the existence of $\sigma \in \Sigma$ satisfying all three covering
  conditions. In Section 9 (`MarginalCIs.lean`), where Lemma 6.11 is applied to marginal CIs, any
  overlapping antecedent $(X; Y \mid \emptyset)$ decomposes into disjoint marginal and
  self-information components via `nontrivialProjectCIs`, so Corollary 9.3 and Theorems 4.4 and 9.4
  hold unconditionally.

## Source & Attribution

- **Title**: *Approximate Implication for Probabilistic Graphical Models*
- **Author(s)**: Batya Kenig
- **Copyright**: Copyright © 2023 Batya Kenig (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.13942 (`arXiv:2310.13942v1`); DOI: https://doi.org/10.1613/jair.1.16467; arXiv cs.AI (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, examples, lemmas, propositions, theorems, corollaries,
and Appendix A proofs compiled from `main_arxiv.tex`
(`arXiv:2310.13942v1`) under standard Lean axioms:

1. **Polymatroids, Shannon Entropy, Conditional Independence, and $I$-Measures (Sections 2, 3, and 6.1)**:
   - Polymatroid cone $\Gamma_n$ (`polymatroidCone`), positive polymatroid cone $\Delta_n$
     (`positivePolymatroidCone`), Yeung's $I$-measure atom sets $\mathrm{m}(\sigma)$ and
     $\mathrm{m}(\Sigma)$, discrete PMF subset joint entropies in nats (`pmfSubsetEntropyReal`) and
     bits (`pmfSubsetEntropyBase`), conditional mutual independence (`IsCondMutuallyIndepPMF`) and
     conditional entropy additivity, elemental CI
     decompositions, polymatroid semi-graphoid information inequalities, and contraction
     $1$-relaxation (Example 3.3).
2. **Graphoid Inference, Markov Networks, and Non-Relaxation of the Intersection Axiom (Sections 3.1, 4, 5, and Appendix A)**:
   - Geiger–Pearl soundness and completeness of graphoid derivability from pairwise saturated CIs
     for undirected graph separation (`saturatedGraphoids_tfae`)
     and Dawid / Pearl–Paz graphoid closure for strictly positive discrete distributions
     (`isFinsetGraphoid_pmfSubsetEntropyReal_of_pos`).
   - Explicit twelve-binary-variable strictly positive joint distribution family `jointABC`
     (and `joint12` on `Fin 12 → Bool`) establishing that for every $\lambda > 0$, there exists a
     strictly positive distribution with $\lambda\bigl(I(A; B \mid C) + I(A; C \mid B)\bigr) <
     I(A; B) \le I(A; BC)$ (`intersection_axiom_does_not_relax*`),
     together with all Appendix A positivity, limit, and entropy identities (`\label{lem:positive}`, `technicalLemmaEntropy`, `mainTechnicalLemmaIntersection`) and the
     resulting non-relaxation of Markov-network vertex separators
     (`markov_separator_does_not_relax`, `pairwiseEpsCIs_separator_does_not_relax`).
3. **Structural Properties of Exact Implication (Section 6)**:
   - Exact implication characterization over $\Delta_n$,
     necessary atom inclusion over $\Gamma_n$, antecedent
     exclusion rules, chain-rule
     monotonicity, and repaired existence and covering
     lemmas (`\label{lem:simpleExistenceLemma}`; see `## Formalization Notes`).
4. **Approximate Implication for Saturated CIs and Conditionals (Sections 4 and 7)**:
   - Exact equivalence between exact implication and $\min\{|A|, |B|\}$-approximate implication
     (hence $\frac{n}{2}$-relaxation for disjoint consequents) when antecedents are saturated CIs
     or conditional entropies, plus Geiger–Pearl / Beeri–Fagin–Howard / Gyssens–Niepert–Van Gucht
     semi-graphoid completeness.
5. **Approximate Implication for Bayesian-Network Recursive Bases and Tightness (Sections 4 and 8)**:
   - Soundness and completeness of $d$-separation and semi-graphoid closure for the recursive basis
     $\Sigma_{\mathrm{RB}}$, exact $1$-relaxation
     $\Gamma_n \models_{\mathrm{EI}} \Sigma_{\mathrm{RB}} \implies \tau \iff
     \Gamma_n \models h(\Sigma_{\mathrm{RB}}) \ge h(\tau)$, and the
     $(m + 2)$-variable binary Markov chain witness proving tightness (no $\lambda < 1$ suffices).
6. **Approximate Implication for Marginal CIs (Sections 4 and 9)**:
   - Variable-subset projection characterization $\Gamma_n \models_{\mathrm{EI}} \Sigma \implies
     \tau \iff \Gamma_n \models_{\mathrm{EI}} \Sigma(\mathrm{vars}(\tau)) \implies \tau$, four-block partition
     expansion and $\min\{|A|, |B|\}$-relaxation, and Geiger–Paz–Pearl semi-graphoid completeness for marginal CIs.

In Table 1 (`tableOfResults.tex`), the $(2^n)!$ general semi-graphoid
bound cited from Kenig & Suciu (2022) is external background context rather than a theorem proved
in `arXiv:2310.13942v1`; all four theorem columns proved in `arXiv:2310.13942v1` (Theorems
`\ref{thm:saturated}`, `\ref{thm:recursiveCIs}`, `\ref{thm:marginal}`, and
`\ref{thm:intersection}`) are formalized under standard Lean axioms.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2310_13942/` | Top-level umbrella re-exporting all modules in `namespace Papers.arxiv_2310_13942` |
| `Papers/arxiv_2310_13942/Defs.lean` | Core CI triples, $\Gamma_n$ / $\Delta_n$ cones, $I$-measure sets, exact and $\lambda$-approximate implication, syntactic CI classes, projections, and discrete PMF subset entropies |
| `Papers/arxiv_2310_13942/ConditionalEntropy.lean` | Elemental CI decompositions, conditional entropy chain rules, discrete PMF conditional mutual independence, and semi-graphoid information inequalities |
| `Papers/arxiv_2310_13942/IntersectionCounterexample.lean` | Twelve-variable strictly positive counterexample to approximate relaxation of the intersection axiom and Appendix A proofs |
| `Papers/arxiv_2310_13942/MarkovNetworks.lean` | Finite graphoids, Geiger–Pearl pairwise saturated completeness, positive-PMF graphoids, and Markov-network separator non-relaxation |
| `Papers/arxiv_2310_13942/ExactImplication.lean` | Section 6 exact-implication characterizations, antecedent exclusion, covering lemmas, and formalization notes (`## Formalization Notes`) |
| `Papers/arxiv_2310_13942/SaturatedCIs.lean` | Section 7 $\min\{|A|, |B|\}$- and $\frac{n}{2}$-relaxation and semi-graphoid completeness for saturated CIs and conditionals |
| `Papers/arxiv_2310_13942/RecursiveCIs.lean` | Section 8 $1$-relaxation for Bayesian-network recursive bases and binary-chain tightness |
| `Papers/arxiv_2310_13942/MarginalCIs.lean` | Section 9 projection characterization, $\min\{|A|, |B|\}$- and $\frac{n}{2}$-relaxation, and semi-graphoid completeness for marginal CIs |
