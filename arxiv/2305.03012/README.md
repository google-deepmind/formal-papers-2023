# Quasirandom Additive Sets and Cayley Hypergraphs

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Davi Castro-Silva**, *Quasirandom additive sets and Cayley hypergraphs*, `arXiv:2305.03012v1` (2023).

## Formalization Notes

**Paper:** Davi Castro-Silva, *Quasirandom additive sets and Cayley hypergraphs*, `arXiv:2305.03012v1` (2023).

None.

## Source & Attribution

- **Title:** *Quasirandom additive sets and Cayley hypergraphs*
- **Author:** Davi Castro-Silva
- **Source:** [https://arxiv.org/abs/2305.03012](https://arxiv.org/abs/2305.03012) (`arXiv:2305.03012v1`, May 4, 2023)
- **Copyright:** Copyright © 2023 Davi Castro-Silva (retained under the source license).
- **License:** Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties:** Provided without warranties of any kind, as set forth in Section 5 of the `CC BY 4.0` license.
- **Adaptation Notice:** The Lean 4 modules (`Papers/arxiv_2305_03012/` and `Papers/arxiv_2305_03012/*.lean`) together with `README.md` constitute an AI-generated formalization adapted from the `arXiv:2305.03012v1` preprint.
- **Non-Endorsement:** No endorsement of this adaptation by the original author or licensor is implied.

## Scope & Foundations

Every theorem, lemma, definition, and numbered example in the compiled `arXiv:2305.03012v1` preprint (`main.tex`, inputting `intro.tex`, `prelim.tex`, `unif_qsr.tex`, and `equiv.tex`; note that `extensions.tex` and `Towsner.tex` are commented out in `main.tex` of `v1`) is formalized inside `namespace Papers.arxiv_2305_03012` using only standard Lean axioms (`propext`, `Classical.choice`, and `Quot.sound`), with zero `sorry`s, zero custom axioms, and zero external megatheorems.

In Section 2.3 (`prelim.tex`, "Examples to keep in mind"), the paper cites in prose the exponential-sum bound of Fouvry, Kowalski, and Michel (2014), $\|Q_p - 1/2\|_{U^{d+1}} = O_d(p^{-1/2^{d+1}})$ for quadratic residues $Q_p \subseteq \mathbb{F}_p$, to motivate the Paley $k$-graph $\mathcal{P}^{(k)}(p)$ and clique-Paley $k$-graph $\mathcal{P}^{(k)}_d(p)$. All combinatorial and norm properties derived in Section 2.3 — including the general lower bound $\|f\|_{U^k} \ge |G|^{-1/2^k}$ for unit-modulus functions (`realGowersNorm_ge_card_inv_rpow`), $|Q_p| = (p + 1)/2$ for odd primes $p$, $\delta(\mathcal{P}^{(k)}(p)) = \lfloor(p + 1)/2\rfloor / p$, $\|\mathcal{P}^{(k)} - 1/2\|_{\square^k_{k-1}} \le \|\mathcal{P}^{(k)} - 1/2\|_{\mathrm{oct}^k} = \|Q_p - 1/2\|_{U^k}$, the $(d - 1)$-cut norm and edge-density reductions $\|\mathcal{P}^{(k)}_d - 2^{-\binom{k}{d}}\|_{\square^k_{d-1}} \le \binom{k}{d}\|Q_p - 1/2\|_{U^d}$ and $|\delta(\mathcal{P}^{(k)}_d) - 2^{-\binom{k}{d}}| \le \binom{k}{d}\|Q_p - 1/2\|_{U^d}$, and the $d$-cut norm lower bound $\delta(\mathcal{P}^{(k)}_d)(1 - 2^{-\binom{k}{d}}) \le \|\mathcal{P}^{(k)}_d - 2^{-\binom{k}{d}}\|_{\square^k_d}$ — are proved unconditionally in `GowersUniformity.lean` and `Paley.lean`, whereas the cited Fouvry–Kowalski–Michel $\ell$-adic trace-sheaf bound is background motivation not invoked in any theorem or proof of the paper.

Routine mathematical conventions used implicitly in the preprint — commutativity of the finite additive group $G$ (`[AddCommGroup G] [Fintype G]`) and nonemptiness of witnessing variable subsets $\sigma_i \subseteq \mathrm{supp}(\phi_i)$ in Green–Tao $s$-normal form (automatic whenever $|\Phi| \ge 2$, excluding only the singleton zero-form system $\{\emptyset\}$) — are stated explicitly on the corresponding Lean declarations.

## Mathematical Overview

For a finite additive abelian group $G$, a subset $A \subseteq G$ of density $\delta = |A|/|G|$ is $\varepsilon$-uniform of degree $d$ if its balanced indicator $f_A = \mathbf{1}_A - \delta$ satisfies $\|f_A\|_{U^{d+1}} \le \varepsilon$. Associated to $A$ and any uniformity $k \ge 2$ is the Cayley $k$-uniform tuple hypergraph (with loops) $\Gamma^{(k)}_A$ on vertex set $G$, where $(x_1, \dots, x_k) \in G^k$ forms an edge iff $x_1 + \dots + x_k \in A$; $\Gamma^{(k)}_A$ is $\varepsilon$-quasirandom of order $d$ ($1 \le d < k$) if its $d$-cut discrepancy satisfies $\mathrm{disc}_d(\Gamma^{(k)}_A) = \|\Gamma^{(k)}_A - \delta\|_{\square^k_d} \le \varepsilon$.

1. **Quantitative Equivalence of Additive Uniformity and Cayley Quasirandomness (`Theorem 1` / `Theorem 4`)**:
   - *Forward direction*: if $A \subseteq G$ is $\varepsilon$-uniform of degree $d \ge 1$, then for every $k \ge d + 1$ the Cayley $k$-graph $\Gamma^{(k)}_A$ is $\varepsilon$-quasirandom of order $d$.
   - *Converse direction*: if $\Gamma^{(k)}_A$ is $\varepsilon$-quasirandom of order $d$ for some $k \ge d + 1$, then $A$ is $2\varepsilon^{c_{k, d}}$-uniform of degree $d$ with $c_{k, d} = 2^{-(d+2)(2d+2)^k}$. The proof introduces cut-type seminorms $\|\cdot\|_{\square(\Phi)}$ on $\{0, 1\}$-linear systems, dual linear forms $\mathfrak{D}^\omega \phi$, and the iterative weight-reduction algorithm `SystemCut(k, d)`, using Cauchy–Schwarz and the Green–Tao $d$-normal form inequality to contract weights down to $\le d$ in fewer than $(2d + 2)^k$ steps.
2. **The 7-Way Equivalence Theorem for Quasirandom Cayley Hypergraphs (`Theorem 2` / `Theorem 5`)**:
   For fixed integers $d \ge 1$ and $k \ge d + 1$, seven properties of $(G, A)$ — degree-$d$ $U^{d+1}$-uniformity of $A$, upper-bounded density of solutions to the complete linear system $\Phi_{k, d}$ in $A$, order-$d$ discrepancy of $\Gamma^{(k)}_A$, counting all $d$-linear $k$-graphs in $\Gamma^{(k)}_A$, counting all $(d + 1)$-simple $k$-graphs in $\Gamma^{(k)}_A$, upper-bounded count of squashed octahedra $\mathrm{Oct}^{(k)}_{d+1}$ in $\Gamma^{(k)}_A$, and $(d + 1)$-deviation of $\Gamma^{(k)}_A$ — are pairwise polynomially equivalent (in the quantitative finite-object sense of Chung–Graham–Wilson), formalized universe-polymorphically in both ambient group and pattern hypergraph universes.

## Module Mapping

### Reusable Hypergraph Quasirandomness Infrastructure (`PaperLib/Combinatorics/Hypergraph/`)

| Module | Contents |
|:--- |:--- |
| `PaperLib.Combinatorics.Hypergraph.CutNorm` | Symmetric $k$-uniform tuple hypergraphs (`Hypergraph.SymUniform`), weighted and unweighted homomorphism densities, injective-count comparison, $d$-cut norms (`Hypergraph.cutNorm`), $d$-discrepancy, squashed octahedra (`TauCeti.UniformHypergraph.squashedOctahedron`), $d$-deviation (`Hypergraph.SymUniform.deviation`), octahedral inner product and norm (`Hypergraph.octNorm`), Gowers–Cauchy–Schwarz (`Hypergraph.abs_octInner_le_prod_octNorm`), and $(k - 1)$-cut-to-octahedral norm bound (`Hypergraph.cutNorm_pred_le_octNorm`). |
| `PaperLib.Combinatorics.Hypergraph.TowsnerGraph` | $d$-linear (`TauCeti.UniformHypergraph.IsLinearOfOrder`) and $s$-simple (`TauCeti.UniformHypergraph.IsSimpleOfOrder`) hypergraphs, two-edge separation hypergraph on $2k - d$ vertices (`TauCeti.UniformHypergraph.twoEdgeOverlapHypergraph`), $d$-linear counting lemma (`Hypergraph.SymUniform.abs_homDensity_sub_pow_le_card_edges_mul_discrepancy`), $k$-partite $I$-doubling, and Towsner's complete $d$-linear $k$-graph $\mathrm{M}^{(k)}_d$ (`TauCeti.UniformHypergraph.towsnerGraph`). |
| `PaperLib.Combinatorics.Hypergraph.Quasirandom` | Generalized Cauchy–Schwarz and norm domination for $\mathrm{M}^{(k)}_d$ (`Hypergraph.cutNorm_le_towsnerNorm`), quantitative $\mathrm{M}^{(k)}_d$-deviation bound (`Hypergraph.SymUniform.weightedHomDensity_towsnerGraph_sub_le`), polynomial equivalence calculus (`Hypergraph.ArePolynomiallyEquivalent`), and Towsner's quantitative equivalence theorem (`Hypergraph.SymUniform.towsner_equivalence`). |

### Paper Modules (`Papers/arxiv_2305_03012/`, all in `namespace Papers.arxiv_2305_03012`)

| Source Section (`arXiv:2305.03012v1`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 1 (`intro.tex`), Section 2.1–2.3 (`prelim.tex`) | `Papers.arxiv_2305_03012.GowersUniformity` | `realGowersNorm`, `IsUniformSet`, `realGowersNorm_two_pow_four_eq_sum_charFourierCoeff`, `realGowersNorm_ge_card_inv_rpow`, `translateOp`, `dualFun`, `gowers_cauchy_schwarz`, `cutNorm_pred_le_octNorm`, `towsner_equivalence` |
| Section 3.2.1 (`unif_qsr.tex`, Lemma 4) | `Papers.arxiv_2305_03012.NormalForm` | `systemSupport`, `IsInNormalForm`, `isInNormalForm_iff_of_one_lt_card`, `abs_expect_prod_evalLinearForm_le_realGowersNorm`, `abs_expect_prod_evalLinearForm_le_inf_realGowersNorm` |
| Section 3.2.1–3.2.2 (`unif_qsr.tex`) | `Papers.arxiv_2305_03012.LinearForms` | `baseVars`, `stepVars`, `formWeight`, `systemWeight`, `systemVars`, `systemCutNorm`, `dualForm`, `dualFun_eq_expect_prod_dualForm` |
| Section 3.2.3 (`unif_qsr.tex`, `SystemCut(k, d)` Items 1 & 5) | `Papers.arxiv_2305_03012.SystemCut` | `chooseHeavyForm`, `systemCutSeq`, `systemCutStop`, `systemCut_item1`, `systemCut_item5` |
| Section 3.2.3 (`unif_qsr.tex`, `SystemCut(k, d)` Items 3 & 4) | `Papers.arxiv_2305_03012.SystemCutContraction` | `systemCut_item3`, `systemCut_item4` |
| Section 3.1–3.2 (`unif_qsr.tex`, Lemma 3 & Theorem 4(i)) | `Papers.arxiv_2305_03012.CayleyBase` | `sumOp`, `cayleyWeight`, `cayleyHypergraph`, `cutNorm_cayleyWeight_translateOp`, `octNorm_cayleyWeight`, `cutNorm_cayleyWeight_le_realGowersNorm`, `isQuasirandomOfOrder_cayleyHypergraph_of_isUniformSet` |
| Section 1 (`intro.tex`) & Section 3.2 (`unif_qsr.tex`, Theorem 1 / Theorem 4) | `Papers.arxiv_2305_03012.Cayley` | `systemCut_item2`, `systemCut_properties`, `cayleyUniformExponent`, `realGowersNorm_balancedIndicator_le_two_mul_discrepancy_rpow`, `isUniformSet_of_isQuasirandomOfOrder_cayleyHypergraph`, `cayleyHypergraph_quasirandom_and_uniform`, `exists_cayleyHypergraph_nonvacuous_witness` |
| Section 2.3 (`prelim.tex`, Paley & Clique-Paley examples) | `Papers.arxiv_2305_03012.Paley` | `quadraticResidues`, `paleyHypergraph`, `cliquePaleyHypergraph`, `card_quadraticResidues`, `edgeDensity_paleyHypergraph`, `paleyHypergraph_cutNorm_le_realGowersNorm`, `cliquePaleyHypergraph_cutNorm_pred_le`, `cliquePaleyHypergraph_cutNorm_pred_le_realGowersNorm`, `abs_edgeDensity_cliquePaleyHypergraph_sub_le`, `cliquePaleyHypergraph_discrepancy_lower` |
| Section 4 (`equiv.tex`, Example 1, $\Phi_{k, d}$, squashed octahedra) | `Papers.arxiv_2305_03012.CompleteSystem` | `twoEdgeOverlapHypergraph_connected_and_spanning`, `twoEdgeOverlapHypergraph_example`, `abs_homDensity_cayleyHypergraph_sub_pow_le_of_isSimpleOfOrder`, `evalCompleteForm`, `completeLinearSystem`, `completeSystemProb`, `completeSystemProb_eq_homDensity_towsnerGraph`, `towsnerGraphSuccIsoSquashedOctahedron`, `deviation_cayleyHypergraph`, `deviation_cayleyHypergraph_le_of_homDensity_squashedOctahedron_le`, `isUniformSet_of_deviation_cayleyHypergraph_le` |
| Section 1 (`intro.tex`) & Section 4 (`equiv.tex`, Theorem 2 / Theorem 5) | `Papers.arxiv_2305_03012.Equivalence` | `ArePolynomiallyEquivalent`, `ArePairwisePolynomiallyEquivalent`, `PolyImplies`, `cayleyEquivProp`, `cayley_equivalence`, `exists_cayley_equivalence_nonvacuous_witness` |
| Umbrella export | `Papers.arxiv_2305_03012` | Re-exports all ten paper modules above |

## Verification

Build, lint, and verify the axiom footprint of the umbrella module from the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2305_03012
```
