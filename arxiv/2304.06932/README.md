# Formalization of `arXiv:2304.06932v2`: The Grothendieck Ring of Certain Non-Noetherian Group-Graded Algebras via $K$-Series

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical statement or proof-step discrepancies found in the compiled LaTeX source of Nathaniel Gallup, *The Grothendieck Ring of Certain Non-Noetherian Group-Graded Algebras via $K$-Series* (`arXiv:2304.06932v2`, `The_Grothendieck_Ring_of_Certain_Non-Noetherian_Group-Graded_Algebras_via_K-Series.tex`), together with compiling genuine-carrier counterexamples and adjusted formulations in Lean 4.

### 1. Row vs. Column Multigrading on the Cox Polynomial Ring

- **Source location**: `arXiv:2304.06932v2`, Section 3.2 (*Multigradings on the Main Example*), Example (lines 503–505).
- **Note**: Section 2.5 (Example, lines 407–411) assigns the column multigrading $\deg(x_{i, j}) = e_j \in \mathbb{Z}^{(\mathbb{N})}$ on $k[x_{i, j} \mid i, j \in \mathbb{N}]_n$, whereas Section 3.2 (line 504) writes $\deg(x_{i, j}) = e_i$ (the row multigrading) and states that the algebra with this grading is PDCF with image monoid $\mathbb{Z}_{\geq 0}^{(\mathbb{N})}$. Whenever $\{j \in \mathbb{N} \mid 1 \le n_j\}$ is infinite (for example, $n_j = j + 1$), the degree-$e_1$ homogeneous piece contains all infinitely many linearly independent variables $\{x_{1, j} \mid 1 \le n_j\}$, so it is infinite-dimensional over $k$ and fails both finite-dimensional grading and the PDCF condition.
- **Compiling counterexample**: [`not_isFiniteDimGraded_coxRowGrading_succ`](Papers/arxiv_2304_06932/PDCFAlgebras.lean#L850-L852) and [`not_isPDCFAlgebra_coxRowGrading_succ`](Papers/arxiv_2304_06932/PDCFAlgebras.lean#L854-L856) in `Papers/arxiv-2304.06932/PDCFAlgebras.lean` (more generally [`not_isPDCFAlgebra_coxRowGrading`](Papers/arxiv_2304_06932/PDCFAlgebras.lean#L838-L840)).
- **Formalization**: Equipping `CoxPolyRing k n` with the column multigrading `coxColGrading k n` ($\deg(x_{i, j}) = e_j$, matching Section 2.5) yields a valid PDCF $\mathbb{Z}^{(\mathbb{N})}$-graded $k$-algebra for every sequence $n : \mathbb{N} \to \mathbb{N}$, formalized in [`instIsPDCFAlgebraCoxColGrading`](Papers/arxiv_2304_06932/PDCFAlgebras.lean#L739-L776).

### 2. Missing $\Gamma$-Finiteness Hypothesis in Lemma 13

- **Source location**: `arXiv:2304.06932v2`, Section 8.2, Lemma 13 (`lem: tensor product of complexes is gamma finite`, lines 1135–1137).
- **Note**: The stated hypotheses require only that $\dots \to M_1 \to M_0 \to 0$ and $\dots \to N_1 \to N_0 \to 0$ be $\Gamma$-graded sequences of BDF $\Gamma$-graded $R$-modules, omitting the condition that both sequences be $\Gamma$-finite (even though the proof at lines 1140–1142 invokes $\Gamma$-finiteness of $M_\bullet$ and $N_\bullet$). Without $\Gamma$-finiteness on $M_\bullet$ and $N_\bullet$, both (DGF1) and (DGF2) can fail for $M_\bullet \otimes_R N_\bullet$.
- **Compiling counterexamples**:
  - [`not_isDoubleGammaFinitePieces_constRegularComplex_coxColGrading`](Papers/arxiv_2304_06932/GammaFiniteSeq.lean#L852-L857) (failing (DGF2) for $M_i = N_j = R$ over `CoxPolyRing k (fun j ↦ j + 1)`), and
  - [`not_finitelyBoundedBelow_shiftedRegularComplex_coxColGrading`](Papers/arxiv_2304_06932/GammaFiniteSeq.lean#L862-L884) / [`not_isDoubleGammaFinitePieces_shiftedRegularComplex_coxColGrading`](Papers/arxiv_2304_06932/GammaFiniteSeq.lean#L888-L894) (failing (DGF1) for $M_i = R(i e_0)$ tensored with $N_0 = R, N_{j+1} = 0$).
- **Formalization**: [`isDoubleGammaFinitePieces_tensor`](Papers/arxiv_2304_06932/GammaFiniteSeq.lean#L596-L630) in `Papers/arxiv-2304.06932/GammaFiniteSeq.lean` proves double $\Gamma$-finiteness under `IsGammaFiniteSeq M` and `IsGammaFiniteSeq N`, yielding Corollary 4 (`isGammaFiniteComplex_tensorRightChainComplex`) cleanly.

### 3. Pointwise vs. Downward-Cone Vanishing in the Proof of Theorem 4

- **Source location**: `arXiv:2304.06932v2`, Section 8.2, proof of Theorem 4 (`thm: BDF modules have gamma finite free resolutions`, lines 1211–1213).
- **Note**: Line 1211 applies $\Gamma$-finiteness of $K_\bullet \otimes_R M$ only at a single degree $g$ rather than uniformly across $\{h \in \Gamma \mid h \le_Q g\}$, and line 1213 quotes Lemma 17 (`lem: free zero if and only if tensor with k is zero`, lines 1198–1200) in the pointwise form $(F_i \otimes_R k)_g = 0 \iff (F_i)_g = 0$, while also omitting verification of (GF1) ($\bigcup_i \mathrm{Supp}_\Gamma(F_i)$ finitely bounded below and downward finite). Pointwise vanishing of $(F \otimes_R k)_g$ does not imply $F_g = 0$: for the free module $F = R$ over $R = k[x_{i, j}]_n$ and $g = e_0 >_Q 0$, $(R \otimes_R k)_{e_0} = k_{e_0} = 0$ whereas $R_{e_0} \neq 0$.
- **Compiling counterexample**: [`regularObj_tensorResidueObj_piece_eq_bot_and_piece_ne_bot_coxColGrading`](Papers/arxiv_2304_06932/SyzygyDim.lean#L338-L364) in `Papers/arxiv-2304.06932/SyzygyDim.lean`.
- **Formalization**: Theorem 4 itself holds (for every PDCF graded domain whose graded maximal ideal is generated by a homogeneous regular family, matching the standing domain assumption of Section 4). [`BDFFreeResolution.isGammaFiniteComplex_of_isMinimal`](Papers/arxiv_2304_06932/SyzygyDim.lean#L269-L315) in `Papers/arxiv-2304.06932/SyzygyDim.lean` verifies (GF2) via uniform vanishing of $K_\bullet \otimes_R M$ on $(-\infty, g]$ (`eventually_coneIicSet_piece_eq_bot`) and the full downward-cone equivalence of Lemma 17 (`piece_eq_bot_iff_tensorPieces_residue_eq_bot_of_isFreeBDF`), and establishes (GF1) using $\bigcup_i \mathrm{Supp}_\Gamma(F_i) \subseteq (\bigcup_i \mathrm{Supp}_\Gamma(K_i \otimes_R M)) + Q$.

### 4. Literal Projective vs. Torsion $\Gamma$-Dimension When All $\mathrm{Tor}_n^R(k, M)_{\le g}$ Vanish

- **Source location**: `arXiv:2304.06932v2`, Section 9 (*Projective $\Gamma$-Dimension of a BDF Module*), definitions and Proposition (lines 1224–1234).
- **Note**: Line 1224 literally defines $\mathrm{pd}_R^\Gamma(M)(g)$ as the minimum $n$ admitting a projective resolution $P_\bullet$ with $(P_n)_g \neq 0$ and $(P_i)_g = 0$ for all $i > n$, and $\mathrm{td}_R^\Gamma(M)(g)$ as the minimum $n$ with $\mathrm{Tor}_n^R(k, M)_{\le g} \neq 0$ and $\mathrm{Tor}_i^R(k, M)_{\le g} = 0$ for all $i > n$. Whenever $\mathrm{Tor}_n^R(k, M)_{\le g} = 0$ for all $n \ge 0$ (e.g., $M = 0$ at $g = 0$, or the nonzero free module $M = R$ at $g = -e_0 \notin Q$), splicing the contractible pair $R(-g) \xrightarrow{\mathrm{id}} R(-g)$ into degrees $1 \to 0$ gives $\mathrm{pd}_R^\Gamma(M)(g) \le 1$, whereas the defining set for $\mathrm{td}_R^\Gamma(M)(g)$ is empty so $\mathrm{td}_R^\Gamma(M)(g) = \infty$.
- **Compiling counterexamples**: [`litProjGammaDim_ne_litTorGammaDim_zeroObj`](Papers/arxiv_2304_06932/SyzygyDim.lean#L666-L735), [`litProjGammaDim_ne_litTorGammaDim_zeroObj_coxColGrading`](Papers/arxiv_2304_06932/SyzygyDim.lean#L1177-L1181), [`litProjGammaDim_ne_litTorGammaDim_regularObj_of_not_mem`](Papers/arxiv_2304_06932/SyzygyDim.lean#L742-L849), and [`litProjGammaDim_ne_litTorGammaDim_regularObj`](Papers/arxiv_2304_06932/SyzygyDim.lean#L1186-L1195) in `Papers/arxiv-2304.06932/SyzygyDim.lean`.
- **Adjusted formulations**:
  1. Dropping the lower nonvanishing witness condition gives the upper-vanishing infima [`projGammaDim`](Papers/arxiv_2304_06932/SyzygyDim.lean#L411-L414) and [`torGammaDim`](Papers/arxiv_2304_06932/SyzygyDim.lean#L426-L430), which satisfy [`projGammaDim_eq_torGammaDim`](Papers/arxiv_2304_06932/SyzygyDim.lean#L519-L525) unconditionally for every BDF module $M$ over a PDCF graded domain and every $g \in \Gamma$.
  2. For the literal definitions `litProjGammaDim` and `litTorGammaDim`, [`litProjGammaDim_eq_litTorGammaDim_iff`](Papers/arxiv_2304_06932/SyzygyDim.lean#L1009-L1171) proves the exact necessary-and-sufficient criterion: `litProjGammaDim 𝒜 M g = litTorGammaDim 𝒜 M g` if and only if $\exists n \in \mathbb{N},\ \exists h \le_Q g,\ \mathrm{Tor}_n^R(k, M)_h \neq 0$.

## Source & Attribution

- **Title**: *The Grothendieck Ring of Certain Non-Noetherian Group-Graded Algebras via $K$-Series*
- **Author(s)**: Nathaniel Gallup
- **Copyright**: Copyright © 2023 Nathaniel Gallup (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.06932 (`arXiv:2304.06932v2`); arXiv math.AC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification

This directory formalizes the mathematical definitions, constructions, lemmas, propositions, theorems, corollaries, and examples from compiled `arXiv:2304.06932v2` (`The_Grothendieck_Ring_of_Certain_Non-Noetherian_Group-Graded_Algebras_via_K-Series.tex`) in Lean 4 inside `namespace Papers.arxiv_2304_06932`, verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms and zero `sorry`.

Where the paper relies on its standing assumption from Section 4 that the PDCF $\Gamma$-graded $k$-algebra $R$ is an integral domain (`[IsDomain R]`)—specifically Proposition 6, Lemmas 16–17, Theorem 4 (BDF Hilbert Syzygy Theorem), Section 9 ($\mathrm{pd}_R^\Gamma = \mathrm{td}_R^\Gamma$), Theorem 6 ($K^{\mathrm{BDF}}_{\Gamma, 0}(R) \cong G^{\mathrm{BDF}}_{\Gamma, 0}(R)$), and Corollary 7 (BDF Serre's Formula)—our Lean theorems carry `[IsDomain R]` explicitly. Four source statement or proof-step discrepancies discovered during formalization are documented with compiling genuine-carrier counterexamples and adjusted formulations in `## Formalization Notes`. Minor typographical slips in the source (such as writing $[U, -\infty)$ for $(-\infty, U]$ at line 1647 and $G_{jm}$ for $G_{2j}$ at lines 1676/1686/1695) are silently corrected to their intended mathematical meanings.

## Module Map

Root barrel export: [`Papers/arxiv_2304_06932/`](Papers/arxiv_2304_06932/).

| Module | Paper Sections | Key Formalized Contents |
|:--- |:--- |:--- |
| [`ConeSeries.lean`](Papers/arxiv_2304_06932/ConeSeries.lean) | §§3.1, 4, 5.1 | Pointed submonoids, $\le_Q$, downward-finite & finitely-bounded-below sets, cone-series ring $\mathbb{Z}[[Q]]\{\Gamma\}$, $\mathbb{Z}[[Q]]$, BDF families |
| [`GradedModules.lean`](Papers/arxiv_2304_06932/GradedModules.lean) | §2 | Degree-zero subalgebra $R_0$, $\Gamma$-graded modules, shifts $M(g)$, homogeneous maps, graded submodules/quotients, `CoxPolyRing` & `coxMinor` |
| [`LinearTopology.lean`](Papers/arxiv_2304_06932/LinearTopology.lean) | §10.2 | Directed filtrations, linear topological modules, Hausdorff criterion ($\bigcap_d F_d = 0$), continuity & series preservation |
| [`ZAdicTopology.lean`](Papers/arxiv_2304_06932/ZAdicTopology.lean) | §10.3 | $Z_U$ submodules, $Z$-adic topology on $\mathbb{Z}[[Q]]\{\Gamma\}$, Hausdorffness, unconditional `HasSum` / `tsum` |
| [`PDCFAlgebras.lean`](Papers/arxiv_2304_06932/PDCFAlgebras.lean) | §§3, 6 | Finite-dimensional grading, `imageMonoid`, `IsPDCFAlgebra`, `coxColGrading` vs. `coxRowGrading` counterexample, $R_+$ & `ResidueField` |
| [`GradedTensorExterior.lean`](Papers/arxiv_2304_06932/GradedTensorExterior.lean) | §§5.2, 7.1 | $\Gamma$-graded tensor products `tensorPieces`, graded base-change, graded exterior powers `exteriorPowerPieces` |
| [`BDFModuleCat.lean`](Papers/arxiv_2304_06932/BDFModuleCat.lean) | §4 | `IsBDFGraded`, abelian & essentially small category `BDFModuleCat` / `CanonicalBDFModuleCat`, determinantal quotients `coxMinorQuotientBDF` |
| [`GammaFiniteSeq.lean`](Papers/arxiv_2304_06932/GammaFiniteSeq.lean) | §§7, 8.2, 11.2 | `IsGammaFiniteSeq`, `IsGammaFiniteComplex`, direct-sum BDF closure, tensor double complexes (`Lemma 13` & counterexamples) |
| [`HilbertTensor.lean`](Papers/arxiv_2304_06932/HilbertTensor.lean) | §§5.1–5.2, 10.1 | Hilbert & $K$-series, `hilbertSeriesRegularInv`, symmetric monoidal structure on `CanonicalBDFModuleCat`, additivity on short exact sequences |
| [`ProjectiveFree.lean`](Papers/arxiv_2304_06932/ProjectiveFree.lean) | §6 | `IsFreeBDF`, BDF Nakayama lemma, minimal $R$-spanning sets, projective $\implies$ free (`Theorem 3`), minimal BDF free resolutions |
| [`GradedTor.lean`](Papers/arxiv_2304_06932/GradedTor.lean) | §8.1 | Graded `bdfTor` / `bdfTorObj`, resolution independence, flatness of free BDF modules, homogeneous zigzag symmetry $\mathrm{Tor}_i(M, N) \cong \mathrm{Tor}_i(N, M)$ |
| [`KSeriesK0.lean`](Papers/arxiv_2304_06932/KSeriesK0.lean) | §§10.3, 11.1, 12 | $K$-series of free BDF modules, `PModBDFCat`, nontriviality (no Eilenberg swindle), ring isomorphism `k0BDFRingEquivBDFSeries` |
| [`KoszulComplex.lean`](Papers/arxiv_2304_06932/KoszulComplex.lean) | §7.2 | Exterior-power homogeneous basis, BDF Koszul complex `bdfKoszulComplex`, $\Gamma$-finiteness, exactness for regular families & `CoxPolyRing` |
| [`SyzygyDim.lean`](Papers/arxiv_2304_06932/SyzygyDim.lean) | §§8.2, 9 | Bundled Lemmas 14–17, BDF Hilbert Syzygy Theorem (`Theorem 4`), graded Betti numbers, `projGammaDim = torGammaDim`, Section 9 counterexamples & adjusted formulation |
| [`G0Topology.lean`](Papers/arxiv_2304_06932/G0Topology.lean) | §§11.2, 12.1 | `G0BDF`, `k0BDFToG0BDF_injective`, free closure of $\Gamma$-finite direct sums, Lemma 26, `zG0AdicTopology`, Lemmas 28–29 |
| [`GrothendieckRing.lean`](Papers/arxiv_2304_06932/GrothendieckRing.lean) | §§11.2, 12.1 | Theorem 6 (`k0BDFAddEquivG0BDF`, `g0BDFAddEquivBDFSeries`), exact $Z^G \leftrightarrow Z$ homeomorphism, `g0BDFCommRing`, BDF Serre's formula (`Corollary 7`), Cox $2 \times 2$ minor verification |

## Key Formalized Results & Joint-Hypothesis Verification

- **Projective = Free & Minimal Resolutions** (`ProjectiveFree.lean`): `exists_freeBDFCarrier_equiv_of_projective`, `BDFModuleCat.projective_iff_moduleProjective`, `exists_isMinimal_bdfFreeResolution_canonical`.
- **Graded Tor Symmetry** (`GradedTor.lean`): `bdfTorSymmIso` (`bdfTorObj 𝒜 i M N ≅ bdfTorObj 𝒜 i N M` in `CanonicalBDFModuleCat 𝒜`) via a homogeneous double-complex zigzag.
- **BDF Koszul Complex** (`KoszulComplex.lean`): `isGammaFiniteComplex_bdfKoszulComplex`, `koszulFreeResolutionOfRegular`, `HasHomogeneousRegularMaximalIdeal`, `hasHomogeneousRegularMaximalIdeal_coxColGrading`.
- **BDF Hilbert Syzygy Theorem & Graded Dimension** (`SyzygyDim.lean`): `BDFFreeResolution.isGammaFiniteComplex_of_isMinimal`, `exists_gammaFinite_bdfFreeResolution`, `projGammaDim_eq_torGammaDim`, and `litProjGammaDim_eq_litTorGammaDim_iff`.
- **Isomorphism of Grothendieck Rings & BDF Serre's Formula** (`KSeriesK0.lean`, `G0Topology.lean`, `GrothendieckRing.lean`): `k0BDFRingEquivBDFSeries`, `k0BDFRingEquivG0BDF`, `g0BDFRingEquivBDFSeries`, `g0BDFHomeomorphBDFSeries`, `t2Space_zG0AdicTopology`, `G0BDF.hasSum_bdfTor_of_mul`, `G0BDF.commRing_mul_of_eq_tsum_bdfTor`, and `G0BDF.serreFormula_unique`.
- **Joint-Hypothesis Cox Determinantal Verification** (`GrothendieckRing.lean`): [`coxTwoByTwoQuotient_joint_verification`](Papers/arxiv_2304_06932/GrothendieckRing.lean) simultaneously verifies all paper hypotheses (`IsPDCFAlgebra`, `IsDomain`, `HasHomogeneousRegularMaximalIdeal`) and main conclusions (existence of a $\Gamma$-finite free resolution, $\mathrm{pd}_R^\Gamma = \mathrm{td}_R^\Gamma < \infty$, membership in $K^{\mathrm{BDF}}_{\Gamma, 0}(R)$, and BDF Serre's formula for `[Q] * [Q]`) on the concrete non-free, non-trivial $2 \times 2$ minor quotient `coxTwoByTwoQuotient k` of `CoxPolyRing k (fun j ↦ j + 1)`.
