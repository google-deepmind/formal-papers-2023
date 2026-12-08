# Multimatroids and Rational Curves with Cyclic Action (`arXiv:2311.09314v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Multimatroids and Rational Curves with Cyclic Action* by Emily Clader,
Chiara Damiolini, Christopher Eur, Daoji Huang, and Shiyue Li (`arXiv:2311.09314v2`, compiled
source `CDEHLV2.tex`).

## Formalization Notes

**Paper**: Emily Clader, Chiara Damiolini, Christopher Eur, Daoji Huang, and Shiyue Li,
*Multimatroids and Rational Curves with Cyclic Action*, `arXiv:2311.09314v2` (`arXiv:2311.09314v2`,
compiled source `CDEHLV2.tex`), *International Mathematics Research Notices*, 2024,
DOI: https://doi.org/10.1093/imrn/rnae069.

---

### 1. Fiber-Size Hypothesis $2 \le |E_i|$ for the $\pi$-Colored Fan $\Sigma^\pi$

- **Source location**: `CDEHLV2.tex` lines 256–265, 279–282, 337–371,
  465–481, and 601–615 in `arXiv:2311.09314v2`.
- **Source statement**: Section 2 fixes a finite ground set $E$ and an arbitrary surjection
  $\pi \colon E \to [n]$ ($E = E_1 \sqcup \cdots \sqcup E_n$ with $|E_i| \ge 1$), defines the
  ambient vector space
  $$N^\pi_{\mathbb{R}} \coloneqq \frac{\mathbb{R}^{E_1}}{\mathbb{R}\mathbf{e}_{E_1}} \times \cdots \times \frac{\mathbb{R}^{E_n}}{\mathbb{R}\mathbf{e}_{E_n}},$$
  states that $\Sigma^\pi \subseteq N^\pi_{\mathbb{R}}$ is a unimodular, pure $n$-dimensional,
  balanced tropical fan with a unique degree map $\int_{\Sigma^\pi} \colon A^n(\Sigma^\pi) \to \mathbb{R}$
  normalized by $\int_{\Sigma^\pi} \sigma = 1$ on maximal cones, and chooses an inner product
  $\ast_i$ on each factor $\overline{\mathbb{R}}^{E_i}$ satisfying
  $\overline{\mathbf{e}}_j \ast_i \overline{\mathbf{e}}_j = 1$ for every $j \in E_i$ (noting
  $|E_i| = r \ge 2$ explicitly only when specializing to uniform partitions on lines 254, 373, and
  1596).
- **Discrepancy when $|E_i| = 1$**: If a color fiber $E_i = \{e\}$ is a singleton (which is
  permitted by surjectivity $\pi \colon E \to [n]$), then $\mathbb{R}^{E_i} = \mathbb{R}\mathbf{e}_{E_i}$
  and the quotient factor $\overline{\mathbb{R}}^{E_i} = \mathbb{R}^{E_i} / \mathbb{R}\mathbf{e}_{E_i}$
  is the zero vector space. Consequently:
  1. $\overline{\mathbf{e}}_e = 0$ in $N^\pi_{\mathbb{R}}$, $\dim_{\mathbb{R}} N^\pi_{\mathbb{R}} = \sum_{i=1}^n (|E_i| - 1) < n$,
     maximal chains of $\mathcal{R}_\pi^\times$ have linearly dependent ray images in
     $N^\pi_{\mathbb{R}}$, and no inner product $\ast_i$ on $\overline{\mathbb{R}}^{E_i}$ can
     satisfy $\overline{\mathbf{e}}_e \ast_i \overline{\mathbf{e}}_e = 1$.
  2. Even algebraically in the presentation $A^* = \mathbb{R}[x_S \mid S \in \mathcal{R}_\pi^\times] / (\mathcal{I} + \mathcal{J})$
     of Proposition 2.3 (`prop:Chowring`), the linear-relation ideal $\mathcal{J}$ vanishes when
     every fiber has size $1$. For $E = \{0, 1\}$ and $\pi = \mathrm{id} \colon \mathrm{Fin}\,2 \to \mathrm{Fin}\,2$,
     the degree-$2$ graded piece $A^2$ has dimension $5$ (spanned by $x_{\{0\}}^2$, $x_{\{1\}}^2$,
     $x_{\{0,1\}}^2$, $x_{\{0\}} x_{\{0,1\}}$, and $x_{\{1\}} x_{\{0,1\}}$), so the normalization
     $\varphi(\prod_{S \in \mathscr{C}} x_S) = 1$ on the two maximal chains
     $(\{0\} \subsetneq \{0,1\})$ and $(\{1\} \subsetneq \{0,1\})$ does not determine a unique
     degree functional on $A^2$.
- **Counterexamples in Lean**:
  - `Papers.arxiv_2311_09314.subsingleton_fiberQuot_id` (`Papers/arxiv_2311_09314/ColoredChow.lean`):
    proves `Subsingleton (FiberQuot (id : Fin 2 → Fin 2) i)` for the surjective map
    `id : Fin 2 → Fin 2`.
  - `Papers.arxiv_2311_09314.nonunique_degree_on_fiber_size_one`
    (`Papers/arxiv_2311_09314/ColoredChow.lean`): constructs two distinct $\mathbb{R}$-linear
    functionals $\varphi_1 \ne \varphi_2$ on the degree-$2$ piece of
    $\mathbb{R}[x_S \mid S \in \mathcal{R}_{\mathrm{id}}^\times] / (\mathcal{I} + \mathcal{J})$
    that both send every maximal chain monomial to $1$.
- **Resolution in Lean**: All fan, Chow-ring, normal-complex, and intersection-number declarations
  on $\Sigma^\pi$ take the sharp fiber-size hypothesis `hfib : ∀ i : ι, 2 ≤ (fiber π i).card`
  (which implies `Function.Surjective π` via `surjective_of_two_le_card_fiber`), under which all
  results of Sections 2–6 hold as stated. Purely combinatorial multimatroid and volume-polynomial
  statements that do not reference $\Sigma^\pi$ continue to hold for arbitrary finite colorings
  $\pi \colon E \to \iota$.

## Source & Attribution

- **Title**: *Multimatroids and Rational Curves with Cyclic Action*
- **Author(s)**: Emily Clader, Chiara Damiolini, Christopher Eur, Daoji Huang, Shiyue Li
- **Copyright**: Copyright © 2024 Emily Clader, Chiara Damiolini, Christopher Eur, Daoji Huang, Shiyue Li (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.09314 (`arXiv:2311.09314v2`, `arXiv:2311.09314v2`, compiled source `CDEHLV2.tex`); DOI: https://doi.org/10.1093/imrn/rnae069; International Mathematics Research Notices (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, intermediate lemmas, propositions, corollaries, examples, and main theorems of
Sections 1–6 are proved under **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`), with no custom axioms, external megatheorems, or conditional hypotheses:

- **External literature theorems proved in full under standard Lean axioms**:
  - Nathanson–Ross Theorem 6.3 (`thm:NR23main`): `RealizedFan.nathansonRoss_degree_eq_normalComplexVol`
    in `NormalComplex.lean`, proved by induction on fan dimension via star fans, balanced degree
    recursions, and pyramid Lebesgue integration.
  - Ardila–Benedetti–Doker Proposition 4.3 (`eq:ABD`):
    `Multimatroid.polymatroid_add_negSimplexSum_eq_posSimplexSum` and
    `Multimatroid.indepPolytope_add_negSimplexSum_eq_posSimplexSum` in
    `PaperLib/Combinatorics/Multimatroid/Polytope.lean`, proved via Edmonds' greedy theorem and
    Hahn–Banach separation.
  - Schrijver Theorem 44.1 (`lem:PCimpliesRM`):
    `Multimatroid.isRealMultimatroid_of_local_submodular` in
    `PaperLib/Combinatorics/Multimatroid/Basic.lean`.
  - Hall–Rado mixed volume formula for coordinate unit simplices (`lem:HallRado`):
    `mixedVolume_euclideanSimplex` in `HallRadoMixedVolume.lean`, proved from Minkowski volume
    polynomials and Hall's marriage theorem.
- **Moduli-space background in Section 6**: Section 6.1 reviews the curve moduli spaces
  $\overline{\mathcal{L}}^r_n$ and $\overline{\mathcal{M}}^1_S$ from Clader–Damiolini–Huang–Li–Ramadas
  (2022) to motivate the Chow isomorphism $A^*(\overline{\mathcal{L}}^r_n) \cong A^*(\Sigma^r_n)$
  (`eq:LrnSigmapi`) and the toric identification of $\overline{\mathcal{M}}^1_S$ with the
  stellahedral fan $\Sigma_{\mathrm{st}}(S)$ (`rem:M(T)geometric`). Following these Chow-ring
  identifications, Section 6 is formalized directly on `coloredFan π hfib` and `stellaFan ↥S` (for
  all colorings $\pi \colon E \to \iota$ with fiber sizes $\ge 2$, generalizing the uniform case
  $|E_i| = r \ge 2$), with $\psi_y$ defined by `eq:psiyBD` and uniquely characterized from
  $\psi_y(\varnothing) = 0$ and the forgetful comparison equation `eq:psiycomparison`
  (`psiY_eq_of_comparison`). Scheme/stack-level moduli spaces of curves are not constructed.
- **Section 2 fiber-size hypothesis**: As documented in `## Formalization Notes`, fan and
  Chow-ring results on $\Sigma^\pi$ include the explicit hypothesis
  `hfib : ∀ i : ι, 2 ≤ (fiber π i).card`, since singleton color fibers collapse the corresponding
  quotient factor $\mathbb{R}^{E_i} / \mathbb{R}\mathbf{e}_{E_i}$ to $0$.

## Shared Library Additions (`PaperLib/`)

- `PaperLib/Combinatorics/Multimatroid/Basic.lean`: `π`-colored and maximally `π`-colored finite
  subsets (`Multimatroid.IsColored`, `Multimatroid.IsMaxColored`, `Multimatroid.ColoredFinset`),
  Bouchet multimatroids (`Multimatroid.IsMultimatroid`), $\mathbb{R}$-multimatroids
  (`Multimatroid.IsRealMultimatroid`), restriction to polymatroids and Mathlib `Matroid`s,
  local-to-global submodularity (`Multimatroid.isRealMultimatroid_of_local_submodular`), and
  standard witnesses (`booleanRank`, `crossingRank`, `cubicalFiveFourSix`, `cubicalCardRank`).
- `PaperLib/Combinatorics/Multimatroid/Polytope.lean`: independence polytopes and complexes
  (`Multimatroid.indepPolytope`, `Multimatroid.indepComplex`), Minkowski additivity of polymatroids
  (`Multimatroid.polymatroid_add`), unit simplices (`Multimatroid.unitSimplex`), Boolean Möbius
  coefficients (`Multimatroid.simplexCoeff`), and the signed simplex Minkowski decomposition.

## Paper Module Map (`Papers/arxiv_2311_09314/`)

All declarations in `Papers/arxiv_2311_09314/` reside in `namespace Papers.arxiv_2311_09314` and
live under `Papers/arxiv_2311_09314/`:

| Module | Sections & Key Results |
|:--- |:--- |
| `ColoredFan.lean` | Sec. 2.1–2.2 & 3.2: `NpiSpace`, `eBar`, `coloredCone`, `coloredFan` (`def:Sigma`), `isBalanced_coloredFan` (`eq:balancing`), `coloredDeg` |
| `ColoredChow.lean` | Sec. 2.3: `coloredFan_chowIdeal_eq`, `IntegralChowRing` (`prop:Chowring`), `hClass`, `fClass`, `xClass_eq_sum_hClass`, `hCoordEquiv` (`lem:hStoxS`), Remark 2.5, fiber-size `1` counterexamples |
| `NormalComplex.lean` | Sec. 3.1: `RealizedFan`, `conePolytope` (`eq:Psigma`), `IsPseudoCubical`, `IsCubical` (`def:cubical`), `normalComplex` (`eq:defNCD`), `normalComplexVol` (`eq:volNCD`), `nathansonRoss_degree_eq_normalComplexVol` (`thm:NR23main`) |
| `ColoredNormalComplex.lean` | Sec. 3.2: `coloredRealizedFan`, `volT` (`eq:VolT`), `coneNormVol_eq_volT` (`lem:volT`), `volPi` (`eq:volpi`), `normalComplexVol_coloredRealizedFan_eq_volPi` |
| `ColoredCubical.lean` | Sec. 3.2: `IsChainConcaveMono`, `IsStrictChainConcaveMono`, `isPseudoCubical_coloredRealizedFan_iff`, `isCubical_coloredRealizedFan_iff` (`lem:DMpseudocubical`), `coloredDeg_divisorClass_pow_eq_volPi_of_isChainConcaveMono` (`cor:NR23-application-Sr`) |
| `ColoredNormalComplexExamples.lean` | Sec. 3.2: Examples 3.6, 3.7, and 3.9 (`exCubical_isCubical`, `exCubical_volPi`, `exNonuniform_isPseudoCubical_not_isCubical`) |
| `HallRadoMixedVolume.lean` | Sec. 4.2 & 5.2–5.3: `mixedVolume_euclideanSimplex` (`lem:HallRado`), `transversals`, `volIPCComb`, `volPoly`, `volPolyRk`, `volIPCComb_eq_eval_volPoly` (`cor:IPC(M)=Delta`), `volIPCComb_eq_eval_volPolyRk` (`lem:volispoly`), `cubicalFiveFourSix_exIPCsum_witness` (`ex:IPCsum`) |
| `MultimatroidSpace.lean` | Sec. 4 & 5.1: `realMultimatroidSpace` (`sec:scM`), `ipNpi`, `ipcNpi` (`def:IPC`), `isRealMultimatroid_of_isChainConcaveMono` (`lem:PCimpliesRM`), `cubicalCardRank_mem_cubicalMultimatroidSpace`, `isOpen_cubicalMultimatroidSpace` (`lem:non-empty`, `cor:cubical-open`), `not_isCubical_of_isMultimatroid` (Remark 4.16), `conePolytope_eq_coneOf_inter_ipNpi` (`lem:(2.9)`), `normalComplex_eq_ipcNpi`, `volPi_eq_volIPCNpi` (`lem:C(DM)=IPC(M)`), `remark54_nonPseudoCubical_separation` |
| `MainTheorems.lean` | Sec. 5: **Theorem B** (`coloredDeg_realMultimatroid_eq_volIPCNpi`, `coloredDeg_multimatroid_eq_volIPCNpi`), **Theorem 5.7** (`thm_multimatroid_integral_iff_degPolyH_eq_volPoly`, `degPolyH_eq_volPoly`), **Theorem A** (`coloredDeg_prod_hClass_eq_card_transversals`), and concrete witnesses |
| `PsiClasses.lean` | Sec. 6.1: stellahedral fan `stellaFan`, boundary and coordinate divisors `stellaDivisor`, `stellaCoordDivisor`, `psiY` (`eq:psiyBD`), forgetful pullback `stellaForgetPull` (`eq:psiycomparison`, `eq:DTcomparison`), `psiY_eq_of_comparison` |
| `PsiClassPullbacks.lean` | Sec. 6.1–6.2: Remark 6.1 (`subsetColoredChain_mem_cones`, `maxChainsWithTop_equiv_subsetMaxChains`), Lemma 6.4 (`hClass_singleton_mul_rayClass_eq_zero`), Lemma 6.2 (`psiPullback_psiY`), Remark 6.3 |
| `PsiClassForgetful.lean` | Sec. 6.2: `forgetColorPull`, projection formula `coloredDeg_hClass_singleton_mul_forgetColorPull`, `coloredDeg_prod_hClass_eq_induction` (`eq:induction`), Proposition 6.5 & Remark 6.6 (`coloredDeg_prod_hClass_of_strictMono`, `coloredDeg_maxChain_hClass`) |
| `PsiClassIntersections.lean` | Sec. 6.2: Remark 6.7 (`coloredDeg_prod_hClass_of_pairwise_disjoint`), Lemma 6.8 (`hClass_sq`), Proposition 6.9 (`coloredDeg_prod_hClass_of_monotone`) |
