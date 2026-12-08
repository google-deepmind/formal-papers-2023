# $\cal N$=2 SUSY and the Hexipentisteriruncicantitruncated 7-Simplex

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2304.09830v2` (*$\cal N$=2 SUSY and the Hexipentisteriruncicantitruncated 7-Simplex*).

## Formalization Notes

The notes below record six mathematical discrepancies found while formalizing `arXiv:2304.09830v2` (*$\cal N$=2 SUSY and the Hexipentisteriruncicantitruncated 7-Simplex*) in Lean 4. Every discrepancy below is verified in compiled source text before `\end{document}` and is accompanied by a compiling Lean 4 counterexample theorem and a proved repair under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Union of the six 4D $\mathcal{N}=1$ quartets in $BC(4)$ (`main.tex:1277`, `\label{4DN4C1}`–`\label{4DN4C6}`)

- **Preprint statement**: Equations `\eqref{4DN4C1}`–`\eqref{4DN4C6}` (`main.tex:1262-1277`) present the six four-element signed permutation sets $\{CM\}, \{TM\}, \{VM\}, \{VM_1\}, \{VM_2\}, \{VM_3\}$ and state *"whose union is the complete Coxeter group"* ($BC(4)$, of cardinality $2^4 \cdot 4! = 384$).
- **Note**: Taking unsigned permutations partitions $S_4$ into six disjoint subsets of size $4$ ($6 \times 4 = 24$), whereas the raw union of the six signed quartets inside `SignedPerm 4` has cardinality $24 \ne 384$ and omits the identity element $1 = \langle 1234\rangle$ (among $360$ omitted elements).
- **Lean counterexample & repair** ([`n1Quartet_partition_and_shifted_bc4_repair`](Papers/arxiv_2304_09830/RecursiveConstruction.lean)):
  - Proves `Fintype.card (SignedPerm 4) = 384`, the union of `quartetSignedSet (n1QuartetFamily k)` over `k : Fin 6` has cardinality `24`, `(1 : SignedPerm 4)` does not belong to any of the six quartets, and the union does not equal `Finset.univ : Finset (SignedPerm 4)`.
  - Proves the sharp partition repair: closing the six quartets under left sign-flips `signShift p.2` (`p.2 : Fin 4 → Bool`) produces `96` pairwise disjoint 4-element `IsGardenAlgebra` quartets whose union is all of `SignedPerm 4` ($96 \times 4 = 384$).

---

### 2. Swapped $\sigma^-$ and $\sigma^+$ blocks in unsigned Kronecker recursion (`main.tex:1394-1402`; `main.tex:1419-1424`)

- **Preprint statement**: For $I = 5, \dots, 8$, equations `\eqref{recursive_construction}` and `\eqref{ReW}` write
  $$\left|\hat{\bm L}^{(multp1, multp2)}_I\right| = \frac{1}{\sqrt{2}} (\bm\sigma^-) \otimes |\bm L_I^{(multp1)}| + \frac{1}{\sqrt{2}} (\bm\sigma^+) \otimes |\bm L_I^{(multp2)}|,$$
  where $\frac{1}{\sqrt{2}}\sigma^+ = E_{01}$ (upper-right block) and $\frac{1}{\sqrt{2}}\sigma^- = E_{10}$ (lower-left block).
- **Note**: In the paper's preceding explicit relabeling construction (`main.tex:1350-1378`, e.g., $|\bm L_5^{(CT)}| = \langle 58671342\rangle$), rows $1\dots 4$ map to columns $5\dots 8$ via $multp1$ ($E_{01} = \frac{1}{\sqrt{2}}\sigma^+$) and rows $5\dots 8$ map to columns $1\dots 4$ via $multp2$ ($E_{10} = \frac{1}{\sqrt{2}}\sigma^-$). The printed equation swaps $\sigma^-$ and $\sigma^+$ (which matches `ctOctet 4` only if $\sigma^+$ and $\sigma^-$ are interchanged).
- **Lean counterexample & repair** ([`n2Octet_unsigned_recursion_and_swapped_erratum`](Papers/arxiv_2304_09830/RecursiveConstruction.lean), [`half_one_pm_pauli3_and_concatPerm_permMatrix`](Papers/arxiv_2304_09830/RecursiveConstruction.lean)):
  - Disproves `((ctOctet 4).perm).permMatrix ℤ = kronFlatten (unitMinus ℤ) ((cmQuartet 0).perm.permMatrix ℤ) + kronFlatten (unitPlus ℤ) ((tmQuartet 0).perm.permMatrix ℤ)`.
  - Proves `(concatPermOffDiag σ τ).permMatrix R = kronFlatten (unitPlus R) (σ.permMatrix R) + kronFlatten (unitMinus R) (τ.permMatrix R)` and verifies `recursivePermOctet` reproduces all six constructed octets `CC, CV, CT, TT, VV, TV` (with `vmQuartet` reindexed by `![1, 0, 3, 2]` in `CV` and `TV`, matching the row order in `eq2.13`).

---

### 3. Missing bitflip-dual sign in the $\mathbf{P}^-$ block of sign recursion (`main.tex:1591-1598`)

- **Preprint statement**: For $I = 5, \dots, 8$, `main.tex:1591-1598` writes
  $$\hat{\bm{\mathcal S}}_I = (\mathbf{P}^+) \otimes \bm{\mathcal M}_{(\mathcal{R})} \cdot \bm{\mathcal S}_I^{(multp1)} + (\mathbf{P}^-) \otimes \bm{\mathcal M}_{(\mathcal{R})} \cdot \bm{\mathcal S}_I^{(multp2)},$$
  repeating $\bm{\mathcal M}_{(\mathcal{R})}$ rather than its bitflip dual $\tilde{\bm{\mathcal M}}_{(\mathcal{R})} = -\bm{\mathcal M}_{(\mathcal{R})}$ introduced immediately above (`main.tex:1533-1556`).
- **Note**: Repeating $\bm{\mathcal M}_{(CT)} = \mathrm{diag}(-1,1,1,1)$ in the $\mathbf{P}^-$ block makes the lower four signs of $\hat{\bm{\mathcal S}}_5$ negative on bit $5$ instead of bits $6,7,8$ (failing to reproduce `ctOctet 4`, whose boolean factor is `11` rather than `19`), and the resulting octet `untildedCtOctet` fails the off-shell Garden algebra equations.
- **Lean counterexample & repair** ([`sign_recursion_erratum_and_repair`](Papers/arxiv_2304_09830/RecursiveConstruction.lean)):
  - Proves `kronFlatten (projPlus ℤ) (halfBitflipCT ℤ * signDiagMatrix ℤ (cmQuartet 0).sign) + kronFlatten (projMinus ℤ) (halfBitflipCT ℤ * signDiagMatrix ℤ (tmQuartet 0).sign) ≠ signDiagMatrix ℤ (ctOctet 4).sign`, and proves `¬ IsGardenAlgebra` for `untildedCtOctet` over every ring `R` of characteristic zero.
  - Proves the exact amended identities replacing `halfBitflip*` in the `projMinus` block with `- halfBitflip*` (`= \tilde{\mathcal M}_{(\mathcal R)}`) for both `ctOctet` and `cvOctet` across all $i \in \{0,1,2,3\}$.

---

### 4. Coefficient $4$ vs. $2$ in holoraumy commutator identities (`main.tex:1770-1778`)

- **Preprint statement**: Equations `\eqref{eq:2Spnsb}` and `\eqref{eq:2Spnsf}` state
  $$\left[\mathcal{B}_{IJ}, \mathcal{B}_{KL}\right] = 2\delta_{IL}\mathcal{B}_{JK} - 2\delta_{IK}\mathcal{B}_{JL} + 2\delta_{JK}\mathcal{B}_{IL} - 2\delta_{JL}\mathcal{B}_{IK}$$
  and the analogous relation for $\mathcal{F}_{IJ}$, with structure-constant factor $2$.
- **Note**: With the paper's normalization `{L_I, R_J} = 2\delta_{IJ}I_d` (`\eqref{eq:GAlg1}`) and `\mathcal{B}_{IJ} = L_I R_J - L_J R_I` (`\eqref{eq:Hmy}`), the commutator expands to $4$ times the $\mathfrak{so}(N)$ bracket combinations rather than $2$.
- **Lean counterexample & repair** ([`bosonicHoloraumy_comm`](Papers/arxiv_2304_09830/HoppingAndMagicNumber.lean), [`fermionicHoloraumy_comm`](Papers/arxiv_2304_09830/HoppingAndMagicNumber.lean), [`holoraumy_comm_ne_two_smul`](Papers/arxiv_2304_09830/HoppingAndMagicNumber.lean), [`holoraumy_comm_ne_two_smul_int_and_complex`](Papers/arxiv_2304_09830/HoppingAndMagicNumber.lean)):
  - Exhibits an explicit `cmQuartet` counterexample disproving factor `2` for both `bosonicHoloraumy` (`I=0, J=1, K=1, L'=2`) and `fermionicHoloraumy` over any `CharZero` ring (instantiated concretely over `ℤ` and `ℂ`).
  - Proves the universal holoraumy commutator identities with repaired coefficient `4` for every `IsGardenAlgebra` over an arbitrary ring `R`.

---

### 5. Hamming distance vs. weak Bruhat distance in the magic number formula (`main.tex:1911`)

- **Preprint statement**: In Section 3.4, `main.tex:1911` defines `Intra_\pi(\mathcal A)` and `Inter_\pi(\mathcal A, \mathcal B)` in `\eqref{eq321}`–`\eqref{eq322}` using $d(\cdot, \cdot)$, stating *"where $\mathrm d(\cdot,\cdot)$ is the hamming or Bruhat distance function"*, and writes the magic number $2^{2n-2}(2^n - 1)$ (`12` in $S_4$, `112` in $S_8$, `960` in $S_{16}$) in `\eqref{eq:magicnumber}` and `\eqref{eq3.24}`.
- **Note**: Only the weak Bruhat (inversion) distance yields `2 ^ (2 * n - 2) * (2 ^ n - 1)`. For the permutation Hamming distance $d_{\mathrm{Ham}}(\pi, \beta) = |\{i \mid \pi(i) \ne \beta(i)\}|$, every coset of $\mathcal{R}_{2^n}$ satisfies $\sum_{\beta \in \mathcal{R}_{2^n} g} d_{\mathrm{Ham}}(\pi, \beta) = 2^n(2^n - 1)$, which gives `12` coincidentally at $n = 2$ ($S_4$) but `56 ≠ 112` at $n = 3$ ($S_8$) and `240 ≠ 960` at $n = 4$ ($S_{16}$).
- **Lean counterexample & repair** ([`sum_rightCosetSet_hammingDist`](Papers/arxiv_2304_09830/HoppingAndMagicNumber.lean), [`hamming_ne_invDist_ranaSubgroup_three`](Papers/arxiv_2304_09830/HoppingAndMagicNumber.lean), [`sum_rightCosetSet_permInvDist`](Papers/arxiv_2304_09830/HoppingAndMagicNumber.lean), [`sum_leftCosetSet_permInvDist`](Papers/arxiv_2304_09830/HoppingAndMagicNumber.lean)):
  - Proves `∑ β ∈ rightCosetSet (ranaSubgroup n) g, hammingDist (⇑π) (⇑β) = 2 ^ n * (2 ^ n - 1)` for all $n$ and disproves equality with `permInvDist` at $n = 3$ (`56 ≠ 112`).
  - Proves unconditionally for all $n \in \mathbb{N}$ that the weak Bruhat distance sum over every right or left coset of `ranaSubgroup n` equals `2 ^ (2 * n - 2) * (2 ^ n - 1)` (`12, 112, 960` at $n = 2, 3, 4$).

---

### 6. Column headers in the "Types of 6-faces" table (`main.tex:2177-2186`)

- **Preprint statement**: The "Types of 6-faces" table (`main.tex:2177-2186`) lists rows for $\mathcal{N} = 7$ `(0, 0, 0, 1)` and $\mathcal{N} = 8$ `(70, 112, 56, 16)` under column headers `{72}`, `{96}`, `{144}`, `{240}`.
- **Note**: The column headers `{72}`, `{96}`, `{144}`, `{240}` were copied from the preceding "Types of 5-faces" table (`main.tex:2164-2174`). The 6-faces of the order-$7$ permutahedron consist solely of the whole polytope ($7! = 5040$ vertices), and 6-faces of the order-$8$ permutahedron correspond to 2-part positive compositions of $8$: $(7,1)/(1,7) \to 7!1! = 5040$ ($16$ faces), $(6,2)/(2,6) \to 6!2! = 1440$ ($56$ faces), $(5,3)/(3,5) \to 5!3! = 720$ ($112$ faces), and $(4,4) \to 4!4! = 576$ ($70$ faces).
- **Lean counterexample & repair** ([`sixFaces_table_erratum_counterexample`](Papers/arxiv_2304_09830/PolytopicFaces.lean), [`sixFaces_table_repaired`](Papers/arxiv_2304_09830/PolytopicFaces.lean)):
  - Proves `kFacePartitions 7 6 = {[Finset.univ]}` has `5040 ∉ {72, 96, 144, 240}` vertices, `countKFacesByVertexCard 7 6 240 = 0`, and no 6-face at $N \in \{7, 8\}$ has vertex cardinality in `{72, 96, 144, 240}`.
  - Proves that all 6-faces for $N \in \{7, 8\}$ have vertex cardinalities in `{576, 720, 1440, 5040}` with exact counts `(0, 0, 0, 1)` at $N = 7$ and `(70, 112, 56, 16)` at $N = 8$.

## Source & Attribution

- **Title**: *$\cal N$=2 SUSY and the Hexipentisteriruncicantitruncated 7-Simplex*
- **Author(s)**: Aleksander J. Cianciara, Zachary Coleman, S. James Gates, Youngik Tom Lee, Ziyang Zhang
- **Copyright**: Copyright © 2023 Aleksander J. Cianciara, Zachary Coleman, S. James Gates, Youngik Tom Lee, Ziyang Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.09830 (`arXiv:2304.09830v2`); arXiv hep-th (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All declarations in `Papers.arxiv_2304_09830` are proved completely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`, zero custom axioms, and zero external axiomatized theorems.

- **Exact scope**: Formalizes all mathematical definitions, theorems, constructions, computational classifications, and tables across Sections 1.1, 2, 2.1, 2.2, 2.3, 3, 3.1, 3.2, 3.3, 3.4, 4, 4.1, 4.2, 4.3, 5, and Appendix Table 5 of `arXiv:2304.09830v2`.
- **Magic Number theorem proved in full generality**: Section 3.4 (`eq:magicnumber`) conjectures that $\mathrm{Intra}_\pi(\mathcal{A}) = \mathrm{Inter}_\pi(\mathcal{A}, \mathcal{B}) = 2^{2n-2}(2^n - 1)$ holds for all $n \ge 1$ under weak Bruhat distance; [`sum_rightCosetSet_permInvDist`](Papers/arxiv_2304_09830/HoppingAndMagicNumber.lean) and [`sum_leftCosetSet_permInvDist`](Papers/arxiv_2304_09830/HoppingAndMagicNumber.lean) prove this formula unconditionally for all $n \in \mathbb{N}$.
- **Exclusions**: Physics motivation and background commentary outside mathematical statements (4D supergravity component-field variations, four-color/Brooks/Grötzsch background mentions, and future classification programs for $O(2n)$ or harmonic superspaces) are outside the mathematical scope, as are unprinted higher $k$-face entries ($k \ge 7$ or $N > 8$) left for future exploration in Section 5.
- **Compiled formalization notes and repairs**: Six mathematical discrepancies in `arXiv:2304.09830v2` (involving `BC(4)` union cardinality, swapped $\sigma^- / \sigma^+$ off-diagonal blocks, missing tilde duals $-\mathcal{M}_{(\mathcal{R})}$ in sign recursion, holoraumy commutator factor `4` vs `2`, Hamming vs weak Bruhat coset sums, and 6-face table column headers) are proved false as printed via explicit counterexamples and proved in amended form; see `## Formalization Notes`.

## Module Structure

All definitions and theorems live strictly inside `namespace Papers.arxiv_2304_09830` and are built on canonical `Mathlib`, `TauCeti`, and `PaperLib` types (`Equiv.Perm`, `alternatingGroup`, `IsKleinFour`, `Matrix.permMatrix`, `Matrix.kronecker`, `hammingDist`, `SignedPerm`, `TauCeti.permCoxeterSystem`, `TauCeti.pauli`, `SimpleGraph`, `convexHull`, `IsExposed`, and `Composition`).

- [Papers/arxiv_2304_09830/](Papers/arxiv_2304_09830/): Root module importing all eight sub-modules.
- [Defs.lean](Papers/arxiv_2304_09830/Defs.lean): Permutahedron and cuboctahedron graphs (`permutahedronGraph`, `cuboctahedronGraph`), $\mathcal{G}_{(3)}$ and restricted colorings, BK-weights, left/right hoppers and jumpers, binary XOR permutations `xorPerm`, Rana subgroups `ranaSubgroup`, left/right cosets, `IsAbnormalCoset`, Bruhat distance `permInvDist`, intra/inter correlators, and ordered-partition faces (`IsOrderedFinPartition`, `permutahedronFaceVertices`).
- [SupermultipletDefs.lean](Papers/arxiv_2304_09830/SupermultipletDefs.lean): Complex/real Pauli operators, `kronFlatten`, `chiralGamma`, `IsGardenAlgebra`, `IsRectGardenAlgebra`, `HasOnShellObstruction`, `signedPermMatrix`, six 4D $\mathcal{N}=1$ quartets (`cmQuartet`–`vm3Quartet`), seven 4D $\mathcal{N}=2$ octets (`ccOctet`–`tvOctet`), cyclic 4-bit flip matrices, `hymnMatrix`, and holoraumy matrices.
- [PermutahedronColoring.lean](Papers/arxiv_2304_09830/PermutahedronColoring.lean): Section 1.1 vertex/edge counts (`24`/`36` for $S_4$; `40320`/`141120` for $S_8$), weak Bruhat distance = graph distance, square-face coloring ($\mathcal{G}_{(3)} = 4$, not proper), quartet coloring ($\mathcal{G}_{(3)} = 12$, proved sharp upper bound among 6-colorings and 4-element subsets), `restrictedChromaticNumber (permutahedronGraph 4) = 2`, `restrictedChromaticNumber cuboctahedronGraph = 3`, and the $2 \times 3 = 6$ recoloring equality `recoloredPermutahedronColoring4_eq_quartetColoring4`.
- [RecursiveConstruction.lean](Papers/arxiv_2304_09830/RecursiveConstruction.lean): Section 2 Pauli and Clifford equivalences, rectangular `dL = dR` impossibility (`eq_of_isRectGardenAlgebra`), `N=1` quartet `IsGardenAlgebra` proofs and `BC(4)` partition repair, `N=2` off-shell vs on-shell classification (`hasOnShellObstruction_ccOctet`), unsigned Kronecker recursion, boolean-factor bijection, exhaustive 8-window cyclic 4-bit flip classification, amended sign recursion, HYMN chirality dissection ($\sigma_3 \otimes I_8$ vs $I_{16}$), and BK rank-sum preservation ($d! + 1$).
- [HoppingAndMagicNumber.lean](Papers/arxiv_2304_09830/HoppingAndMagicNumber.lean): Section 3 $|BC(d)| = 2^d d!$, `bkWeight_injective`, hopper/jumper algebraic identities, universal holoraumy commutator identities with coefficient `4` (plus `ℤ`/`ℂ` counterexamples to `2`), `ranaSubgroupMulEquiv`, 3-fold Kronecker decompositions in $S_8$, Garden-algebra realizations for all conjugates and left/right cosets of $\mathcal{R}_4$ and $\mathcal{R}_8$ (`rana2_cosets_gardenAlgebra`, `rana3_conjugates_and_cosets_gardenAlgebra`), `ranaSubgroup` non-normality for $n \ge 3$, `rana16_no_gardenAlgebra` conceptual no-go theorem, average Bruhat distance $D(D-1)/4$, unconditional Magic Number Theorem (`12, 112, 960`), and `hammingDist` coset sum $2^n(2^n - 1)$ (`56 ≠ 112` at $n = 3$).
- [AbnormalCosets.lean](Papers/arxiv_2304_09830/AbnormalCosets.lean): Section 4 Tables 1–4 verification, $S_n$ normal-subgroup classification ($n \ge 5$), hopper-set and normalizer characterizations of ab-normal cosets, explicit `GL_n(ZMod 2)` and `AGL_n(ZMod 2)` bijections, exact counts (`5040`, `168`, `1344`, index `30`, `30` conjugates), extremal representatives `1` and `table5MaxRep`, and diagonal block-decomposability (`6` diagonal vs `30` off-diagonal pairs).
- [Table5.lean](Papers/arxiv_2304_09830/Table5.lean): Explicit verification of all `168` rows of Appendix Table 5 (`main.tex:2415-2593`), strict `bkWeight` ordering, exhaustiveness over `(kevinsPizzaCosets 3).filter (IsAbnormalCoset (ranaSubgroup 3))`, the `14` highlighted rows (`1, 5, 25, 29, 49, 53, 73, 77, 97, 101, 121, 125, 145, 149`), and uniqueness of the `6` equal-half diagonal rows.
- [PolytopicFaces.lean](Papers/arxiv_2304_09830/PolytopicFaces.lean): Section 5 Euclidean permutahedron polytope, exposed-face characterization (`isExposed_convexHull_permutahedronFaceVertices`), factorial-product vertex cardinality, ordered-partition injectivity, `twoBlockFaceInduceIso`, `leftHexagon4InduceIso`/`rightHexagon4InduceIso`/`squareFace4_face_cycle_and_shared_edges` (`Fig. 10–11`), `omnitruncated5Cell_facets` (`10` truncated octahedra + `20` hexagonal prisms, `Fig. 12`), universal 2-face spectrum `{4, 6}`, composition multinomial theorem, and complete verification of all five face-count tables (`2`-faces through repaired `6`-faces).

## Verification

```bash
lake build
lake exe axioms --module 'Papers.arxiv_2304_09830'
```
