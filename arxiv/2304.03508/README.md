# $\boldsymbol{T}$-algebra homomorphisms between rational function semifields of tropical curves (`arXiv:2304.03508`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of JuAe Song's paper *$\boldsymbol{T}$-algebra homomorphisms between rational function semifields of tropical curves* (`arXiv:2304.03508`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or open-conjecture hypotheses.

## Source & Attribution

- **Title**: *$\boldsymbol{T}$-algebra homomorphisms between rational function semifields of tropical curves*
- **Author(s)**: JuAe Song
- **Copyright**: Copyright © 2023 JuAe Song (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.03508 (`arXiv:2304.03508v1`); arXiv math.AG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every compiled definition, example, proposition, lemma, claim, theorem, and corollary in `main.tex` is formalized in `namespace Papers.arxiv_2304_03508` on shared canonical carriers (`PaperLib.Algebra.Tropical.Semiring`, `PaperLib.Analysis.MetricGraph.Gluing`, `PaperLib.Analysis.MetricGraph.PiecewiseAffine`, and `Mathlib.CategoryTheory.Category.Cat`).
- One minor source phrasing discrepancy in Claim 3.7 (`\label{cl3}`, metric $\varepsilon$-neighborhood vs. superlevel neighborhood $\{-\varepsilon < \psi(\mathrm{CF}(\{x\}, \varepsilon))\}$) is witnessed by a compiling counterexample (`Papers.arxiv_2304_03508.claim37_literal_metric_nbhd_counterexample`), repaired cleanly via `IsValidCfPointLevel`, and documented under `## Formalization Notes` below; all downstream theorems hold verbatim.

## Module Map

| Module | Contents |
| --- | --- |
| `Papers/arxiv_2304_03508/` | Umbrella re-export of all paper modules |
| `Papers/arxiv_2304_03508/TropicalCurve.lean` | Tropical semifield $\boldsymbol{T}$, Boolean semifield $\boldsymbol{B}$, Example 3.2 (`ex1`), tropical curves with points at infinity, compact Hausdorff topology, and loopless subdivisions |
| `Papers/arxiv_2304_03508/RationalFunctions.lean` | Rational function semifield $\mathrm{Rat}(\Gamma)$ as a $\boldsymbol{T}$-algebra, zeros/poles (`IsZeroAt`, `IsPoleAt`), and chip-firing moves $\mathrm{CF}(\{x\}, l)$ and $\mathrm{CF}(\Gamma \setminus (y, x], \infty)$ |
| `Papers/arxiv_2304_03508/Morphisms.lean` | Subdivision homeomorphisms, Chan's cellular model morphisms (`TropicalCurve.Morphism`), pullback $\varphi^*$, and Proposition 3.1 (`prop`) |
| `Papers/arxiv_2304_03508/Example2.lean` | Interval inclusion $[0, 1] \hookrightarrow [0, 2]$ and its non-injective surjective pullback (Example 3.3, `ex2`) |
| `Papers/arxiv_2304_03508/FiberConstruction.lean` | Extrema preservation (Lemma 3.4, `lem4`), fiber loci $\mathrm{Max}'_x$ (Claims 3.5–3.6, `cl1`–`cl2`), superlevel constant-slope levels (Claims 3.7–3.8, `cl3`–`cl8`), and pairwise disjointness (Claims 3.9–3.11, `cl4`, `cl9`, `cl11`) |
| `Papers/arxiv_2304_03508/Claim37Counterexample.lean` | Counterexample on $[0, \infty]$ with the degree-2 scaling morphism refuting the literal metric $\varepsilon$-neighborhood phrasing of Claim 3.7 (`cl3`) |
| `Papers/arxiv_2304_03508/LevelSets.lean` | Admissible chip-firing levels, metric spheres, Claims 3.12–3.13 (`cl6`, `cl5`), and Lemma 3.20 (`lem7`) |
| `Papers/arxiv_2304_03508/ContinuityAndSurjectivity.lean` | Ray fiber level sets (Claims 3.14–3.15, `cl12`, `cl13`), global fiber coverage (Claims 3.16–3.18, `cl7`, `cl10`, `cl14`), and continuity and surjectivity of $\varphi$ |
| `Papers/arxiv_2304_03508/MetricGraphDist.lean` | Distance decompositions along open bounded edges and rays |
| `Papers/arxiv_2304_03508/EdgeSpeed.lean` | Piecewise constant integer expansion factor of $\varphi$ along compact segments |
| `Papers/arxiv_2304_03508/SubdivisionCutoffs.lean` | Loopless subdivisions with prescribed ray cutoffs and finite vertex refinements |
| `Papers/arxiv_2304_03508/SubdivisionRefinement.lean` | Constant-speed subdivisions and ray-tail dichotomy for $\varphi$ |
| `Papers/arxiv_2304_03508/MorphismStructure.lean` | Claim 3.19 (`cl15`) and Theorem 1.1 (`thm1`) |
| `Papers/arxiv_2304_03508/PullbackGenerators.lean` | Agreement of $\psi$ and $\varphi^*$ on chip-firing generators and subdivision-edge affine/Lipschitz lemmas |
| `Papers/arxiv_2304_03508/MidpointRefinement.lean` | Distance bounds on bounded edges and midpoint edge-bisection refinement |
| `Papers/arxiv_2304_03508/EdgeInteriorLevels.lean` | Admissibility of $\psi(\mathrm{CF}(\{x\}, l_x))$ on bounded-edge and ray interiors (Lemma 3.21, `lemma9`) |
| `Papers/arxiv_2304_03508/RayComplementZerosPoles.lean` | Full zero/pole/boundary/constant-slope characterization of $\psi(\mathrm{CF}(\Gamma_1 \setminus (y, x], \infty))^{\odot(-1)}$ (Claim 3.8, `cl8`) |
| `Papers/arxiv_2304_03508/PullbackEquality.lean` | Tropical decomposition of rational functions and Corollary 3.22 (`cor5`) |
| `Papers/arxiv_2304_03508/CategoryIsomorphism.lean` | Categories $\mathscr{C}$ and $\mathscr{D}$, pullback/fiber functors, and Corollary 1.2 (`cor1`) |

## Source Correspondence

All declarations live in `namespace Papers.arxiv_2304_03508` and correspond to `main.tex` (`arXiv:2304.03508`):

| Paper Item | TeX Label & Location | Lean Declaration(s) |
| --- | --- | --- |
| Theorem 1.1 | `thm1` (`main.tex:51`) | `existsUnique_surjective_morphism_of_injective`, `constructedMorphism` |
| Corollary 1.2 | `cor1` (`main.tex:62`) | `TropicalRatCat`, `TropicalSurjCat`, `ratToSurjFunctor`, `surjToRatFunctor`, `tropicalCurvesCategoryIso`, `tropicalCurvesCategory_isIsomorphic` |
| Proposition 3.1 | `prop` (`main.tex:190`) | `TropicalCurve.Morphism.pullback`, `TropicalCurve.pullback_injective_of_surjective` |
| Example 3.2 | `ex1` (`main.tex:216`) | `tropicalToBoolean`, `not_injective_tropicalToBoolean` |
| Example 3.3 | `ex2` (`main.tex:223`) | `intervalInclusion`, `not_surjective_intervalInclusion`, `surjective_pullback_intervalInclusion`, `not_injective_pullback_intervalInclusion` |
| Lemma 3.4 | `lem4` (`main.tex:238`) | `sSup_eval_eq`, `sInf_eval_eq` |
| Claim 3.5 | `cl1` (`main.tex:297`) | `maxPrimeFinite`, `mem_maxPrimeFinite_iff_cfPoint` |
| Claim 3.6 | `cl2` (`main.tex:324`) | `maxPrimeInfty`, `mem_maxPrimeInfty_iff` |
| Claim 3.7 | `cl3` (`main.tex:351`) | `exists_cfPoint_affine_level`, `IsValidCfPointLevel` (repaired superlevel statement); `claim37_literal_metric_nbhd_counterexample` (disproof of literal metric $\varepsilon$-neighborhood; see Formalization Notes) |
| Claim 3.8 | `cl8` (`main.tex:362`) | `exists_cfRayComplement_affine_level`, `claim38_rayComplement_zeros_and_poles` |
| Claim 3.9 | `cl4` (`main.tex:371`) | `disjoint_maxPrimeFinite` |
| Claim 3.10 | `cl9` (`main.tex:398`) | `disjoint_maxPrimeInfty` |
| Claim 3.11 | `cl11` (`main.tex:417`) | `disjoint_maxPrimeInfty_maxPrimeFinite` |
| Claim 3.12 | `cl6` (`main.tex:449`) | `mem_maxPrimeFinite_sphere_subset` |
| Claim 3.13 | `cl5` (`main.tex:489`) | `sphere_subset_maxPrimeFinite` |
| Claim 3.14 | `cl12` (`main.tex:529`) | `mem_maxPrimeFinite_ray_subset` |
| Claim 3.15 | `cl13` (`main.tex:571`) | `ray_subset_maxPrimeFinite` |
| Claim 3.16 | `cl7` (`main.tex:621`) | `maxPrimeInfty_subset_inftyPoints` |
| Claim 3.17 | `cl10` (`main.tex:630`) | `finitePoints_subset_iUnion_maxPrimeFinite` |
| Claim 3.18 | `cl14` (`main.tex:642`) | `iUnion_maxPrime_eq_univ` |
| Claim 3.19 | `cl15` (`main.tex:674`) | `isMorphism_constructedFun`, `exists_cellularModelMap_constructedFun_refining_vertices` |
| Lemma 3.20 | `lem7` (`main.tex:709`) | `sphere_subset_maxPrimeFinite_general` |
| Lemma 3.21 | `lemma9` (`main.tex:728`) | `edge_interior_min_endpoint_dist_eq`, `ray_interior_endpoint_dist_eq`, `isValidCfPointLevel_of_cellularModelMap`, `isValidCfPointLevel_ray_of_cellularModelMap`, `exists_model_isValidCfPointLevel_edge_interior` |
| Corollary 3.22 | `cor5` (`main.tex:774`) | `pullback_constructedMorphism`, `pullback_constructedMorphism_apply` |

## Formalization Notes

- **Metric $\varepsilon$-neighborhood in Claim 3.7 (`\label{cl3}`, `main.tex:351-354`, `arXiv:2304.03508`)**:
  The compiled statement asserts that for any $x \in \Gamma_1 \setminus \Gamma_{1\infty}$, there exists $\varepsilon > 0$ such that $\psi(\mathrm{CF}(\{x\}, \varepsilon))$ has a constant slope on each connected component of $U' \setminus \mathrm{Max}'_x$ and is constant $-\varepsilon$ on $\Gamma_2 \setminus U'$, where "$U'$ is the $\varepsilon$-neighborhood of $\mathrm{Max}'_x$." Interpreting $U'$ literally as the metric $\varepsilon$-neighborhood $\{z' \in \Gamma_2 \mid \mathrm{dist}(z', \mathrm{Max}'_x) < \varepsilon\}$ makes the claim false whenever the induced morphism $\varphi : \Gamma_2 \to \Gamma_1$ has an edge or ray expansion factor $d \ge 2$: along a half-edge of expansion factor $d$, $\psi(\mathrm{CF}(\{x\}, \varepsilon))$ reaches $-\varepsilon$ at distance $\varepsilon / d < \varepsilon$ from $\mathrm{Max}'_x$ and is constant $-\varepsilon$ on $(\varepsilon / d, \varepsilon)$, so it does not have constant slope on that component of $U' \setminus \mathrm{Max}'_x$.
  On the tropical curve $\Gamma_1 = \Gamma_2 = [0, \infty]$ (`Papers.arxiv_2304_03508.rayCurve`) with the surjective degree-2 scaling morphism $\varphi(t) = 2t$ (`Papers.arxiv_2304_03508.rayScaleTwo`) and injective pullback $\psi = \varphi^*$ at $x = 0$, we have $\mathrm{Max}'_0 = \{0\}$ and for every $\varepsilon > 0$ the connected open segment $(0, \varepsilon) = U' \setminus \mathrm{Max}'_0$ has slope $-2$ on $(0, \varepsilon / 2)$ and slope $0$ on $(\varepsilon / 2, \varepsilon)$. This is formally proved under standard Lean axioms in `Papers.arxiv_2304_03508.rayScaleTwo_not_affine_on_metric_eps_nbhd` and `Papers.arxiv_2304_03508.claim37_literal_metric_nbhd_counterexample` (`Papers/arxiv_2304_03508/Claim37Counterexample.lean`).
  Replacing the metric $\varepsilon$-neighborhood $U'$ by the superlevel neighborhood $\{x' \in \Gamma_2 \mid -\varepsilon < \psi(\mathrm{CF}(\{x\}, \varepsilon))(x')\}$ (which has radius $\varepsilon / d$ along each half-edge of expansion factor $d$) yields the sharp true statement `Papers.arxiv_2304_03508.exists_cfPoint_affine_level` / `Papers.arxiv_2304_03508.IsValidCfPointLevel` (`Papers/arxiv_2304_03508/FiberConstruction.lean`, `Papers/arxiv_2304_03508/LevelSets.lean`). All downstream claims in the paper (Claims 3.12–3.19, Lemmas 3.20–3.21, Theorem 1.1, Corollary 3.22, and Corollary 1.2) hold and are formally proved using this superlevel neighborhood.
