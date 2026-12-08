# Algebraic Structures Behind the Yang-Baxterization Process (`arXiv:2305.03011v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Cansu Özdemir and Ilmar Gahramanov, *Algebraic Structures Behind the Yang-Baxterization Process* (`arXiv:2305.03011v1`), inside `namespace Papers.arxiv_2305_03011`, verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorem axioms or conditional conjectures.

## Source & Attribution

- **Title**: *Algebraic Structures Behind the Yang-Baxterization Process*
- **Author(s)**: Cansu Özdemir, Ilmar Gahramanov
- **Copyright**: Copyright © 2023 Cansu Özdemir, Ilmar Gahramanov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.03011 (`arXiv:2305.03011v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Coverage

This formalization covers **every mathematical definition, relation, derivation, diagram identity (Figures 1–16 and Appendix Pictures 1–5), theorem, and explicit matrix/functional example** in `main.tex` (Sections 1–4 and Appendices 6.1–6.2). Section 5 (`Conclusion`) contains summary prose only with no formal mathematical claims.

Minor typographical and algebraic slips in the source preprint are repaired in the positive theorems and documented collegially with standard-Lean-axioms counterexamples in [Formalization Notes](#formalization-notes) and [`Errata.lean`](Papers/arxiv_2305_03011/Errata.lean).

## Module Map

| Module | Source Coverage (`main.tex`) | Key Formalized Contents |
| --- | --- | --- |
| [`Papers/arxiv_2305_03011/`](Papers/arxiv_2305_03011/) | Root export | Re-exports all eight formalization leaves |
| [`Defs.lean`](Papers/arxiv_2305_03011/Defs.lean) | Sec. 1–2 (`L88–115`), Sec. 4.1 (`L1130–1166`) | Tensor leg embeddings (`embed12`, `embed13`, `embed23`, `embedAdjacent`), `checkROfR` / `rOfCheckR`, spectral/braid/abstract YBE predicates, `lagrangeProjector` (incl. `lagrangeProjector_eq_prod` over arbitrary `[Ring A]`), `liLambda`, `baxterizedOfProj` |
| [`VertexModel.lean`](Papers/arxiv_2305_03011/VertexModel.lean) | Sec. 2.1–2.2 (`L85–707`, Figs. 1–7) | Vertex weights `vertexCheckR`, equivalence of Eq. 7 and braid/spectral YBE, initial conditions, overall normalization invariance, unitarity (first inversion), field-generic crossing symmetry (`HasCrossingSymmetry` over `[Field K]` with real `Real.sqrt` bridge `hasCrossingSymmetry_real_iff`), automatic CT symmetry (`crossing_implies_ct`), repaired crossing–unitarity–second-inversion equivalence (`secondInversion_iff_unitarity_of_crossing` via `conjSigmaTranspose`), CPT invariance, charge conservation, field-generic six-vertex (`sixVertexS`) and complex asymmetric six-vertex (`complexAsymSixVertexS`) joint witnesses |
| [`SpectralAnsatz.lean`](Papers/arxiv_2305_03011/SpectralAnsatz.lean) | Sec. 3.1–3.2, Sec. 4.1 (`L710–1168`, Figs. 8–10) | `SatisfiesBraidRelations` and homomorphisms from `TauCeti.BraidGroup`, `MarkovMoveRel` bridged to `TauCeti.IsMarkovMove`, `MarkovEquiv`, `reidemeisterEquiv_closure`, and `jonesTrace_eq`, orthogonal idempotent Lagrange projectors and uniqueness, Li's ansatz `liLambda` root/initial/unitarity identities, `3×3` matrix witness |
| [`NCBAlgebras.lean`](Papers/arxiv_2305_03011/NCBAlgebras.lean) | Sec. 4.2, App. 6.1–6.2 (`L1170–1790, 1996–4588`, Figs. 11–16, Pics 1–5) | `SatisfiesTLRelations` bridged to `TauCeti.TemperleyLieb` and `IsTemperleyLiebPair`, unified signed `IsSignedBMWGenerators` ($\mathrm{BMW}'$ for $\varepsilon = 1$, $\mathrm{BMW}^+$ for $\varepsilon = -1$), cubic relation derivation, all 37 `4-CB` relations (`SatisfiesFourCBRels`), all 8 `5-CB` Picture 5 relations (`SatisfiesFiveCBAdditional`), explicit `3×3` and `5×5` rational matrix witnesses |
| [`YangBaxterizationTwo.lean`](Papers/arxiv_2305_03011/YangBaxterizationTwo.lean) | Sec. 4.3 (`L1798–1838`) | Equivalence of `baxterizedOfProj` and `baxterizedTwo`, full braid-YBE proof for quadratic braid representations, instantiations on `TauCeti.TypeAHeckeAlgebra` and `2×2` rational Hecke matrices, linear TL braid ansatz bridged to `TauCeti.TemperleyLieb.crossing_braid` and `kauffmanBraidRep`, rational TL ansatz `tlLinearAnsatz` and YBE |
| [`YangBaxterizationThree.lean`](Papers/arxiv_2305_03011/YangBaxterizationThree.lean) | Sec. 4.4 (`L1840–1871`) | `baxterizedThree` ($L(u)B + M(u)I + N(u)B^{-1}$), equivalence with `baxterizedOfProj`, cubic inverse expansion, repaired rescaling $m = (\lambda_1 + \lambda_2)/k$ (`cubic_rescaled_to_bmwPlus`), full braid-YBE proof on arbitrary `IsSignedBMWGenerators` for all four adjacent eigenvalue permutations (`isSignedBMWGenerators_baxterizedThree_adjacent_ybe`), rational and real `3×3`/`5×5` witnesses, non-adjacent permutation sharpness counterexample (`bmwPrime5x5_nonadjacent_perm_fails_ybe`) |
| [`RationalExample.lean`](Papers/arxiv_2305_03011/RationalExample.lean) | Sec. 4.5 (`L1873–1983`) | Additive TL ansatz `tlAddAnsatz`, first-inversion reduction and repaired Cayley parameterization (`cayleyOdd_of_unitarity`, `f_of_y_eq`), repaired YBE reduction in $y$ (`tlAddAnsatz_ybe_in_y`), rational $\delta = \pm 2$ solution, concrete `4×4` matrices `fourByFourB`, `fourByFourT` ($\delta = -2$), and `fourByFourCheckR` with braid, cubic, TL, unitarity, and YBE proofs |
| [`Errata.lean`](Papers/arxiv_2305_03011/Errata.lean) | `main.tex` errata E1–E5 | Machine-checked standard-Lean-axioms counterexamples falsifying literal typographical and algebraic slips across Sections 2.2, 4.2, 4.4, 4.5, and Appendix 6.1 |

## Canonical Upstream Carriers

Rather than reimplementing background theories locally, this formalization builds directly on canonical shared declarations:

- `PaperLib.Algebra.QuantumGroup.EllipticDynamicalRMatrix.DYBEScalar`: `flipMatrix`, `embed12`, `embed13`, `embed23`, `swapLeg`
- `TauCeti.GroupTheory.SpecificGroups.Braid.Basic`: `TauCeti.BraidGroup`, `BraidGroup.sigma`, `BraidGroup.lift`
- `TauCeti.KnotTheory.Markov.Basic` & `Closure`: `TauCeti.MarkovBraid`, `TauCeti.IsMarkovMove`, `TauCeti.MarkovEquiv`, `jonesTrace`, `reidemeisterEquiv_closure`
- `TauCeti.KnotTheory.TemperleyLieb` & `TauCeti.Algebra.TemperleyLieb.Basic`: `TauCeti.TemperleyLieb`, `TemperleyLieb.e`, `TemperleyLieb.lift`, `TemperleyLieb.crossing_braid`
- `PaperLib.Algebra.TemperleyLieb.KauffmanPair`: `IsTemperleyLiebPair`, `kauffmanBraidRep`
- `TauCeti.Algebra.TypeAHeckeAlgebra.TemperleyLieb`: `TypeAHeckeAlgebra`, `TypeAHeckeAlgebra.unitT`
- `Mathlib.LinearAlgebra.Lagrange`, `Mathlib.LinearAlgebra.Matrix.Kronecker`, `Mathlib.Analysis.Real.Sqrt`, `Mathlib.Analysis.Complex.Exponential`

## Verification

All modules compile without `sorry` and pass Lean's kernel axiom checks (`propext`, `Classical.choice`, `Quot.sound` only) and module linters via `lake build`, `lake exe axioms --module 'Papers.arxiv_2305_03011'`, and `lake exe runLinter --no-build`.

## Formalization Notes

This document records minor typographical and algebraic discrepancies found in Cansu Özdemir and Ilmar Gahramanov, *Algebraic Structures Behind the Yang-Baxterization Process* (`main.tex`, `arXiv:2305.03011v1`), all of which are minor repairable slips (`Case 1`): every positive mathematical result in the paper holds under its intended sharp formulation and is formalized in full in `Papers/arxiv_2305_03011/`, while each literal slip is documented below together with its standard-Lean-axioms counterexample in [`Errata.lean`](Papers/arxiv_2305_03011/Errata.lean).

---

### E1. Vertex-Model Crossing Symmetry vs. Second Inversion (`main.tex:510–521` & `612`)

1. **Omitted crossing-factor condition (`main.tex:510–521`)**:
   - **Printed**: In the derivation equating the second inversion relation (`main.tex:457`) to the first inversion / unitarity relation (`main.tex:317`) under crossing symmetry (`main.tex:391–395`), equations `main.tex:513–520` cancel the factor $F(\lambda + u) F(\lambda - u)$ between `main.tex:519` and `main.tex:520` without assuming $F(\lambda + u) F(\lambda - u) = 1$, and compare $\sum_{p,q} S^{ql}_{\bar k\bar p}(-u) S^{pi}_{\bar j\bar q}(u)$ (which corresponds to $\check{R}(u)\check{R}(-u)$) directly against $\check{R}(-u)\check{R}(u)$ using automatic CT symmetry (`crossing_implies_ct`).
   - **Sharp repair**: Formalized over an arbitrary field `K` (`ℂ`, `ℝ`, `ℚ`, etc.) in [`VertexModel.lean`](Papers/arxiv_2305_03011/VertexModel.lean) as `Papers.arxiv_2305_03011.HasCrossingSymmetry`, `SatisfiesVertexSecondInversion`, and `secondInversion_iff_unitarity_of_crossing`, explicitly guarding $r(x) \neq 0$, pairing nonzero crossing multipliers $r : \mathrm{Fin}\,N \to K$ with chosen square roots $\mathrm{sr} : \mathrm{Fin}\,N \to K$ satisfying $\mathrm{sr}(x)^2 = r(x)$ and $\mathrm{sr}(\bar x) = \mathrm{sr}(x)^{-1}$ (specialized to `Real.sqrt` on positive reals in `hasCrossingSymmetry_real_iff` and `secondInversion_iff_unitarity_of_crossing_real`), and assuming $F(u) F(\lambda - u) = 1$ (which yields automatic CT invariance `crossing_implies_ct` and reverses the product via `conjSigmaTranspose` without needing P or T invariance) together with $F(\lambda + u) F(\lambda - u) = 1$.
   - **Counterexample**: `Papers.arxiv_2305_03011.errataSixVertexS_joint_properties` in [`Errata.lean`](Papers/arxiv_2305_03011/Errata.lean) exhibits the gauge-rescaled six-vertex weight `errataSixVertexS` ($S^{ik}_{jl}(u) = e^u S_{\mathrm{6v},jl}^{ik}(u)$), which satisfies the vertex YBE, initial condition, first inversion with $\rho(u) = 1 - u$, crossing symmetry with $F(u) = e^{2u-1}$ ($F(u) F(1 - u) = 1$), C/P/T invariance, and charge conservation, yet violates second inversion with $\rho(u) = 1 - u$ because $F(1 + u) F(1 - u) = e^2 \neq 1$.

2. **Invalid $r$-multiplier algebraic collapse (`main.tex:516–519`)**:
   - **Printed**: `main.tex:519` rewrites $\left[\frac{r(k) r(l)}{r(p) r(q)}\right]^{1/2} \left[\frac{r(j) r(i)}{r(p) r(q)}\right]^{1/2}$ unconditionally as $\frac{r(k) r(j)}{r(p) r(q)}$ and cancels $\frac{r(q) r(p)}{r(j) r(k)}$ to $1$ inside the second-inversion sum for arbitrary $(i, k, j, l)$.
   - **Sharp repair**: The exact identity proved in `Papers.arxiv_2305_03011.crossing_secondInversion_identity` (`VertexModel.lean`) retains the overall factor $\frac{\mathrm{sr}(i)\mathrm{sr}(l)}{\mathrm{sr}(j)\mathrm{sr}(k)}$, which equals $1$ when $(i, j) = (k, l)$ and vanishes off-diagonally when multiplied by $(\check{R}(u)\check{R}(-u))_{\bar j i, \bar l k} = 0$.
   - **Counterexample**: `Papers.arxiv_2305_03011.crossing_r_collapse_counterexample` (`Errata.lean`) evaluates $r = [1, 2]$ at $(i, k, j, l, p, q) = (0, 0, 1, 0, 0, 0)$, giving $\sqrt{2} \neq 2$ and $\sqrt{2}/2 \neq 1$.

3. **Figure 7 C-invariance diagram label typo (`main.tex:612`)**:
   - **Printed**: The top-right TikZ text node in Figure 7 prints $S^{\bar i \bar k}_{\bar j \bar k}(u)$ instead of $S^{\bar i \bar k}_{\bar j \bar l}(u)$, whereas the aligned equation `main.tex:582` and the edge labels (`main.tex:624–631`) match $S^{\bar i \bar k}_{\bar j \bar l}(u)$, which is formalized in `Papers.arxiv_2305_03011.HasCInvariance` (`VertexModel.lean`).

---

### E2. Temperley–Lieb Adjacent Absorption Index Typo (`main.tex:1183`)

- **Printed**: Equation `main.tex:1183` writes $E_i E_{i \pm 1} E_i = E_{i \pm 1}$, whereas the accompanying TikZ diagram (Figure 12, `main.tex:1416`) illustrates the standard relation $E_i E_{i \pm 1} E_i = E_i$.
- **Sharp repair**: `Papers.arxiv_2305_03011.SatisfiesTLRelations` (`NCBAlgebras.lean`) uses $E_i E_{i \pm 1} E_i = E_i$, bridged directly to `TauCeti.TemperleyLieb.e` and `PaperLib.Algebra.TemperleyLieb.IsTemperleyLiebPair`.
- **Counterexamples**: `Papers.arxiv_2305_03011.temperleyLieb_adj_typo_counterexample` (on `TauCeti.TemperleyLieb ℚ (-2) 3`) and `Papers.arxiv_2305_03011.fourByFourT_adj_typo_counterexample` (on the paper's `4×4` matrix `fourByFourT`) in [`Errata.lean`](Papers/arxiv_2305_03011/Errata.lean).

---

### E3. $n = 3$ Yang-Baxterization Rescaling & Repeated-$B$ Ansatz (`main.tex:1858–1868`)

1. **Inverted $k$ factor in $m$ (`main.tex:1858–1860`)**:
   - **Printed**: `main.tex:1858` defines $k^2 = \lambda_1 \lambda_2$, $l = k / \lambda_3$, $B = k G$, and $m = (\lambda_1 + \lambda_2) k$, before stating $G^2 = (m + l^{-1}) G - (m l^{-1} + 1) I + l^{-1} G^{-1}$ (`main.tex:1860`). Because $B^2 = k^2 G^2$ has $G$-coefficient $k^{-1}(\lambda_1 + \lambda_2 + \lambda_3) = (\lambda_1 + \lambda_2)/k + l^{-1}$, the rescaled parameter is $m = (\lambda_1 + \lambda_2)/k$.
   - **Sharp repair**: `Papers.arxiv_2305_03011.cubic_rescaled_to_bmwPlus` (`YangBaxterizationThree.lean`) proves `main.tex:1860` and the $\mathrm{BMW}^+$ skein relation $G^{-1} + G = m(E + I)$ with $m = (\lambda_1 + \lambda_2)/k$.
   - **Counterexample**: `Papers.arxiv_2305_03011.bmwPlus_rescaling_m_counterexample` (`Errata.lean`) takes $k = 2$, $(\lambda_1, \lambda_2, \lambda_3) = (1, 4, 1)$, $B = 4 \in \mathbb{Q}^\times$ ($G = 2$), where $m_{\text{paper}} = 10$ falsifies `main.tex:1860` while $m = 5/2$ satisfies it.

2. **Repeated-$B$ term and missing independent $I / B^{-1}$ coefficient (`main.tex:1868`)**:
   - **Printed**: `main.tex:1868` writes $\check{R}(u) = I + G(u) B + H(u) E + F(u) B$ (printing $B$ twice with fixed unit coefficient on $I$ and no $B^{-1}$ term).
   - **Sharp repair**: The $n = 3$ Yang-Baxterized operator is formalized faithfully via Li's `baxterizedThree` ($L(u) B + M(u) I + N(u) B^{-1}$) and its $(G, I, E)$ expansion `baxterizedThree_eq_of_skein` in `YangBaxterizationThree.lean`, where `isSignedBMWGenerators_baxterizedThree_adjacent_ybe` proves the braid YBE for all four adjacent eigenvalue orderings.
   - **Counterexample**: `Papers.arxiv_2305_03011.bmwPrime_ansatz_counterexample` (`Errata.lean`) uses `bmwPrime3x3_linearIndependent` (`1, G₁, E₁` linearly independent) to prove that for any $B = k G_1$ and any scalars $(c, g, h, f)$, `c • (1 + g • B + h • E₁ + f • B)` cannot represent `baxterizedThree ![2, -1/2, 1/3] y G₁ G₁⁻¹` at $y = 0$ or at $y = 3/2$.

---

### E4. Section 4.5 Temperley–Lieb Rational Ansatz & $4 \times 4$ Example (`main.tex:1898–1959`)

1. **Cayley transform sign slip (`main.tex:1898`)**:
   - **Printed**: $\frac{f(u)}{1 + \frac{\delta}{2} f(u)} = \frac{f(-u)}{1 + \frac{\delta}{2} f(-u)}$ (asserting evenness instead of oddness).
   - **Sharp repair**: `Papers.arxiv_2305_03011.cayleyOdd_of_unitarity` (`RationalExample.lean`) proves $z(-u) = -z(u)$ for $z(u) = \frac{f(u)}{1 + (\delta/2)f(u)}$.
   - **Counterexample**: `Papers.arxiv_2305_03011.cayley_even_sign_counterexample` (`Errata.lean`) with $\delta = -2$, $f(x) = -x/(5 - x)$, $u = 2$ ($2/5 \neq -2/5$).

2. **Dropped $\delta/2$ factor in Cayley substitution (`main.tex:1900`)**:
   - **Printed**: $\frac{f(u)}{1 + f(u)} = \frac{2}{\delta} y(u)$, missing $\delta/2$ before $f(u)$ compared with `main.tex:1898` and inconsistent with `main.tex:1902` ($f(u) = \frac{2}{\delta} \frac{y(u)}{1 - y(u)}$).
   - **Sharp repair**: `Papers.arxiv_2305_03011.f_of_y_eq` and `cayley_of_f_eq_y` (`RationalExample.lean`) prove equivalence between $\frac{f(u)}{1 + (\delta/2) f(u)} = \frac{2}{\delta} y(u)$ and $f(u) = \frac{2}{\delta} \frac{y(u)}{1 - y(u)}$.
   - **Counterexample**: `Papers.arxiv_2305_03011.cayley_dropped_delta_counterexample` (`Errata.lean`) with $\delta = 4$, $y = 1/2$, $f = 1/2$ ($1/3 \neq 1/4$).

3. **Dropped `1 +` in the YBE equation for $y(u)$ (`main.tex:1921`)**:
   - **Printed**: $y(u) + y(v) - y(u+v) \left[\left(1 - \frac{4}{\delta^2}\right) y(u) y(v)\right] = 0$.
   - **Sharp repair**: `Papers.arxiv_2305_03011.tlAddAnsatz_ybe_in_y` (`RationalExample.lean`) proves equivalence of the scalar YBE (`main.tex:1917`) with $y(u) + y(v) - y(u+v)\left[1 + \left(1 - \frac{4}{\delta^2}\right) y(u) y(v)\right] = 0$.
   - **Counterexample**: `Papers.arxiv_2305_03011.tl_y_eq_missing_one_counterexample` (`Errata.lean`) with $\delta = 2$, $y(x) = x$, $u = 1/5$, $v = 2/5$ (literal LHS is $3/5 \neq 0$).

4. **Inverted expression $1 - \delta^2/4 = 0$ (`main.tex:1923`)**:
   - **Printed**: Substituting $\delta = \pm 2$ into `main.tex:1921` writes $1 - \frac{\delta^2}{4} = 0$ rather than $1 - \frac{4}{\delta^2} = 0$. While both expressions vanish at $\delta = \pm 2$, they differ algebraically whenever $\delta \neq 0$ and $\delta^2 \neq 4$ (`Papers.arxiv_2305_03011.delta_inv_sq_swap_counterexample` in [`Errata.lean`](Papers/arxiv_2305_03011/Errata.lean)).

5. **Real-square-root vs. negative-two TL loop parameter (`main.tex:1959`)**:
   - **Printed**: Above `main.tex:1960–1972`, prose writes "The $\sqrt{q}$ can be calculated in the relation $E_i^2 = \sqrt{q} E_i$" immediately before computing $T^2 = -2 T$ (`main.tex:1972`; note also that $T$ is independent of the parameter $q$ in $B$).
   - **Sharp repair**: `Papers.arxiv_2305_03011.fourByFourT_sq` and `fourByFourT_tl` (`RationalExample.lean`) prove $T^2 = -2 T$ and $\delta = -2$ for `fourByFourT` and `fourByFourTReal`.
   - **Counterexample**: `Papers.arxiv_2305_03011.fourByFourT_sqrt_q_counterexample` (`Errata.lean`) proves $\forall q \in \mathbb{R},\ T^2 \neq \sqrt{q}\,T$ for `fourByFourTReal`.

---

### E5. Appendix 6.1 `4-CB` & `5-CB` Diagram Text-Label Typos (`main.tex:3038–4551`)

All algebraic equations underlying the `4-CB` and `5-CB` diagram appendices (`Pictures 1–5`) hold and are proved for arbitrary `IsSignedBMWGenerators` in [`NCBAlgebras.lean`](Papers/arxiv_2305_03011/NCBAlgebras.lean) (`SatisfiesFourCBRels` and `SatisfiesFiveCBAdditional`); eight TikZ diagram text nodes contain typographical slips relative to their drawn tangles and the defining $\mathrm{BMW}'$ relations:

1. **Picture 2 braid-absorption index slip (`main.tex:3038` vs. `main.tex:3036`)**: prints $G_{i+1} G_i E_i = E_i G_{i+1} G_i$ instead of $G_{i+1} G_i E_{i+1} = E_i G_{i+1} G_i$. Refuted on `bmwPrime3x3` by `Papers.arxiv_2305_03011.fourCB_pic2_braid_absorb_label_counterexample` (`Errata.lean`).
2. **Six negative-curl labels with $l$ instead of $l^{-1}$ (`main.tex:3066/3068`, `3519/3521`, `3525/3527`, `3543/3545`, `3549/3551`, `3557/3559`)**:
   - `main.tex:3068 = 3066` (Pic. 2): prints $E_{i+1} G_i^{-1} E_{i+1} = l E_{i+1}$ (intended $l^{-1} E_{i+1}$).
   - `main.tex:3559 = 3557` (Pic. 3): prints $E_i G_{i+1}^{-1} E_i = l E_i$ (intended $l^{-1} E_i$).
   - `main.tex:3519 = 3521` (Pic. 3): prints $E_i 1_{i+1} G_i = l E_i$ (intended $l^{-1} E_i$).
   - `main.tex:3525 = 3527` (Pic. 3): prints $E_{i+1} 1_i G_{i+1} = l E_{i+1}$ (intended $l^{-1} E_{i+1}$).
   - `main.tex:3543 = 3545` (Pic. 3): prints $G_i 1_{i+1} E_i = l E_i$ (intended $l^{-1} E_i$).
   - `main.tex:3549 = 3551` (Pic. 3): prints $G_{i+1} 1_i E_{i+1} = l E_{i+1}$ (intended $l^{-1} E_{i+1}$).
   All six are simultaneously falsified on `bmwPrime3x3` ($l = 3 \neq 1/3$) by `Papers.arxiv_2305_03011.fourCB_pic2_pic3_curl_sign_counterexamples` (`Errata.lean`).
3. **Picture 5 exponent-subscript typo (`main.tex:4551`)**: prints `$G_{i} G_{i+1}^{2} G_{i^{-1}}$` in a TikZ node where the corresponding `5-CB` relation is $G_i G_{i+1}^2 G_i^{-1} = G_{i+1}^{-1} G_i^2 G_{i+1}$ (`SatisfiesFiveCBAdditional.rel3` in `NCBAlgebras.lean`).
