# Formalization of `arXiv:2312.05969v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Nikola Spasić, *"A note on forcing triples with no forcing pairs"*
(`arXiv:2312.05969v1`).

## Formalization Notes

The notes below record statement discrepancies identified during the Lean 4 formalization of
Nikola Spasić, *"A note on forcing triples with no forcing pairs"* (`arXiv:2312.05969v1`,
compiled from `main.tex`).

### 1. Normalization factor in condition `(P2)` of Theorem 1.1 (`main.tex:106`)

- **Source location**: `main.tex:106` (Section 1,
  Theorem 1.1, item `(P2)` of `arXiv:2312.05969v1`).
- **Source statement**: For a sequence of finite graphs $\{G_n\}_{n \ge 0}$ with $|V(G_n)| = n$
  and a fixed constant $p \in (0, 1)$, condition `(P2)` states:
  $$|E(G_n)| = (p + o(1)) n^2, \quad \lambda_1 = (p + o(1)) n, \quad \text{and} \quad
  \lambda_i = o(n) \text{ for } i \neq 1.$$
- **Note**: In the same theorem, condition `(P1)` writes $|E(G_n[U])| = p \binom{|U|}{2} + o(n^2)$
  and condition `(P4)` writes $\mathrm{hom}(e, G_n) = (p + o(1)) n^2$. Since every undirected edge
  contributes $2$ ordered homomorphisms from $K_2$ into $G_n$, one has
  $\mathrm{hom}(e, G_n) = 2 |E(G_n)|$, so edge density $p$ corresponds to
  $|E(G_n)| = (\frac{p}{2} + o(1)) n^2$ rather than $(p + o(1)) n^2$. Moreover, by the Rayleigh
  quotient inequality $2 |E(G_n)| \le n \lambda_1(G_n)$, $|E(G_n)| = (p + o(1)) n^2$ forces
  $\lambda_1(G_n) \ge (2p + o(1)) n$, which contradicts $\lambda_1(G_n) = (p + o(1)) n$ for every
  $p > 0$.
- **Lean counterexample**: In `Papers/arxiv_2312_05969/Quasirandom.lean`, the literal statement is
  defined as `Papers.arxiv_2312_05969.QuasirandomP2Literal`. Under standard Lean axioms:
  - `Papers.arxiv_2312_05969.not_quasirandomP2Literal_of_pos` proves that for every graph
    sequence `G : GraphSeq` and every `p > 0`, `¬ QuasirandomP2Literal G p`.
  - `Papers.arxiv_2312_05969.exists_isQuasirandomWith_and_not_quasirandomP2Literal` constructs,
    for every `p ∈ (0, 1)`, a genuine quasirandom graph sequence `G : GraphSeq` with edge density
    `p` (`IsQuasirandomWith G p`) satisfying `¬ QuasirandomP2Literal G p`.
- **Formalization**: Replacing `p` by `p / 2` in the edge-count clause yields
  `Papers.arxiv_2312_05969.QuasirandomP2`, under which
  `Papers.arxiv_2312_05969.quasirandom_seq_tfae` proves the full equivalence of `(P0)`, `(P1)`,
  `(P2)`, `(P3)`, and `(P4)` for every `p ∈ (0, 1)`.

### 2. Verification of all remaining compiled results

No further statement discrepancies were found in `arXiv:2312.05969v1`. Conditions `(P1)`, `(P3)`,
`(P4)`, Definition 1.1, Theorem 1.2, Theorem 3.1, Proposition 4.1, Lemmas 4.1–4.4 (including
Appendix A), Theorem 5.1, Propositions 5.1–5.3, and all entries and inequalities of Table 1 in
Appendix B are formalized as stated under standard Lean axioms.

## Source & Attribution

- **Title**: *A note on forcing triples with no forcing pairs*
- **Author(s)**: Nikola Spasić
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2312.05969 (`arXiv:2312.05969v1`); arXiv math.CO (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: Formalizes every compiled definition, graph construction, lemma, proposition, and
  theorem in `main.tex` (`arXiv:2312.05969v1`) under standard Lean
  axioms with no external axiomatized pillars and no `sorry`:
  - **Section 1**: Theorem 1.1 (`quasirandom_seq_tfae`, `quasirandomP2_iff_adjEigenvalues`),
    Definition 1.1 (`IsForcingSet`, `IsForcingIsoSet`,
    `isForcingSet_iff_forall_tendsto_imp_isQuasirandomWith`,
    `isForcingSet_iff_exists_tendsto_iff_isQuasirandom`), Theorem 1.2 (`theorem_main`,
    `theorem_main_set`, `theorem_main_iso`, `theorem_main_family`), and the structural properties
    of $\mathcal{H}_2(T)$ and $\mathcal{H}_3(T)$ (connectedness, chromatic-number equality, and
    linear vertex/edge bounds).
  - **Sections 2–3**: Graph parameters `n(F)`, `m(F)`, `b(F)` (`vertexCount`, `edgeCount`,
    `SimpleGraph.maxCutSize`), partially labeled graphs and joint/conditional homomorphism
    counts, operations `db_I(F)` (`doubleOver`) and `F^{(k)}` (`attachLeaves`), the three
    constructed triples $\mathcal{H}_1(T), \mathcal{H}_2(T), \mathcal{H}_3(T)$, and Theorem 3.1
    (`theorem_explicit`, `theorem_explicit_iso`, `theorem_explicit_cycleFive`).
  - **Section 4 & Appendix A**: Proposition 4.1 (`prop_edge_ge_imp_cycleFour_ge`), Lemma 4.1
    (`isForcingSet_tripleFirst`), Lemma 4.2 (`lemma_jensen`), Lemma 4.3
    (`isForcingSet_tripleSecond`), and Lemma 4.4 (`isForcingSet_tripleThird`).
  - **Section 5 & Appendix B**: Finite weighted graph models (`SymmWeightMatrix`), almost-sure
    graph-sequence sampling (`exists_graphSeq_tendsto_homDensity_and_not_isQuasirandom`),
    Propositions 5.1–5.3 (`prop_forcing_of_graphSeq`, `prop_non_forcing_of_graphSeq`,
    `prop_non_forcing_of_weight`, `prop_path`, `prop_path_mem_Ioo`, `prop_condition`), Appendix B
    parameter table (Table 1) and ratio inequalities, and Theorem 5.1
    (`theorem_non_forcing`, `theorem_non_forcing_iso`).
- **Formalization note**: Condition `(P2)` of Theorem 1.1 (`main.tex:106`) states
  $|E(G_n)| = (p + o(1)) n^2$ instead of $(\frac{p}{2} + o(1)) n^2$; see
  `## Formalization Notes` for the disproof (`not_quasirandomP2Literal_of_pos`,
  `not_quasirandomP2Literal_adjEigenvalues_of_pos`,
  `exists_isQuasirandomWith_and_not_quasirandomP2Literal`) and sharp `p / 2` statement
  (`QuasirandomP2` in `quasirandom_seq_tfae`).
- **Scope boundaries**: Informal prose remarks in Section 1 on disconnected triples and open
  questions in Section 6 are narrative commentary outside the formal statements and are not
  formalized as theorems.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2312_05969/` | Root re-export module for all 12 paper leaves |
| `Papers/arxiv_2312_05969/Quasirandom.lean` | `GraphSeq`, `SkeletalGraph`, `IsQuasirandomWith`, `quasirandom_seq_tfae`, `(P2)` formalization note counterexample, `IsForcingSet`, `isForcingSet_edge_evenCycle` |
| `Papers/arxiv_2312_05969/Defs.lean` | `vertexCount`, `edgeCount`, `SimpleGraph.maxCutSize` adapters, connected non-bipartite bounds, `PartLabeledGraph`, `JointHom`, `condHomCount`, `rootedHomCount`, `singleVertex`, `disconnectedPair`, `ofRooted` |
| `Papers/arxiv_2312_05969/Operations.lean` | `doubleOver`, `attachLeaves`, `doubleOverZeroOneAttachOneIso`, `singleEdge`, `pathTwo`, `fourCycle`, conditional count identities |
| `Papers/arxiv_2312_05969/Constructions.lean` | Constructed graphs `graphTPrime`, `graphDb01TPrime`, `graphDb0`, `graphTripleTwoThird`, `graphTK`, `graphTripleThreeThird` and homomorphism expansions |
| `Papers/arxiv_2312_05969/Parameters.lean` | Exact `(n, m, b)` parameter table (Table 1 in Appendix B), connectedness preservation, and chromatic-number preservation |
| `Papers/arxiv_2312_05969/ForcingJensen.lean` | Proposition 4.1, Lemma 4.2 / Appendix A (`lemma_jensen`), and Lemma 4.1 (`isForcingSet_tripleFirst`) |
| `Papers/arxiv_2312_05969/ForcingTripleSecond.lean` | Lemma 4.3 (`isForcingSet_tripleSecond`) |
| `Papers/arxiv_2312_05969/ForcingTripleThirdBounds.lean` | Cauchy–Schwarz bounds and two-stage Jensen stability estimates for Lemma 4.4 |
| `Papers/arxiv_2312_05969/ForcingTripleThird.lean` | Lemma 4.4 (`isForcingSet_tripleThird`) |
| `Papers/arxiv_2312_05969/NonForcingPairs.lean` | `SymmWeightMatrix`, `weightedHomDensity`, `weightedRootDensity`, sampling bridge, Proposition 5.1, Proposition 5.2 |
| `Papers/arxiv_2312_05969/NonForcingVerification.lean` | Two-vertex weights, Proposition 5.3, Appendix B inequalities, `tripleSet`, `tripleIsoSet`, Theorem 5.1 (`theorem_non_forcing`) |
| `Papers/arxiv_2312_05969/ExplicitTriples.lean` | Pairwise non-isomorphism, connectedness, $\mathcal{H}_3(T)$ properties, Theorem 3.1 (`theorem_explicit`), and Theorem 1.2 (`theorem_main`) |

## Source-to-Lean Correspondence

| Compiled source item (`main.tex`) | Primary Lean declaration(s) |
|:--- |:--- |
| Theorem 1.1 (`(P0)`–`(P4)`) | `quasirandom_seq_tfae`, `QuasirandomP2` (repair), `not_quasirandomP2Literal_of_pos` (literal `(P2)` disproof) |
| Definition 1.1 (forcing set) | `IsForcingSet`, `IsForcingIsoSet`, `isForcingSet_iff_forall_tendsto_imp_isQuasirandomWith`, `isForcingSet_iff_exists_tendsto_iff_isQuasirandom` |
| Theorem 1.2 (existence of forcing triples with no forcing pairs) | `theorem_main`, `theorem_main_set`, `theorem_main_iso`, `theorem_main_family` |
| Section 1 $\mathcal{H}_3(T)$ properties | `connected_tripleSet`, `tripleThreeSet_chromaticNumber`, `tripleThreeSet_vertexCount_le`, `tripleThreeSet_edgeCount_le` |
| Theorem 3.1 (explicit forcing triples $\mathcal{H}_1(T), \mathcal{H}_2(T), \mathcal{H}_3(T)$) | `theorem_explicit`, `theorem_explicit_iso`, `theorem_explicit_cycleFive`, `tripleSet`, `tripleIsoSet` |
| Proposition 4.1 ($e \ge p \implies C_4 \ge p^4$) | `prop_edge_ge_imp_cycleFour_ge`, `prop_edge_homCount_ge_imp_cycleFour_homCount_ge` |
| Lemma 4.1 ($\mathcal{H}_1(T)$ is forcing) | `isForcingSet_tripleFirst`, `isForcingIsoSet_tripleFirst` |
| Lemma 4.2 / Appendix A (approximate equality in Jensen's inequality) | `lemma_jensen`, `lemma_jensen_explicit` |
| Lemma 4.3 ($\mathcal{H}_2(T)$ is forcing) | `isForcingSet_tripleSecond`, `isForcingIsoSet_tripleSecond` |
| Lemma 4.4 ($\mathcal{H}_3(T)$ is forcing) | `isForcingSet_tripleThird`, `isForcingIsoSet_tripleThird` |
| Theorem 5.1 (no pair in $\mathcal{H}_i(T)$ is forcing) | `theorem_non_forcing`, `theorem_non_forcing_iso`, `theorem_non_forcing_cycleFive` |
| Proposition 5.1 (non-forcing criterion via graph sequences) | `prop_forcing_of_graphSeq`, `prop_non_forcing_of_graphSeq`, `prop_non_forcing_of_weight`, `prop_non_forcing_iso_of_weight` |
| Proposition 5.2 (non-forcing criterion via continuous paths) | `prop_path`, `prop_path_iso`, `prop_path_mem_Ioo` |
| Proposition 5.3 (non-forcing criterion via $(n-1)/m$ and $b/m$) | `prop_condition`, `prop_condition_iso` |
| Appendix B Table 1 (graph parameters $(n, m, b)$ and ratio inequalities) | `params_top_fin_two`, `params_cycleGraph_even`, `params_graphTPrime`, `params_graphDb01TPrime`, `params_graphTripleTwoThird`, `params_graphTripleThreeThird`, `ratioG1_triple*_chain`, `ratioG2_triple*_chain` |
