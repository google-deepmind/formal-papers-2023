# Non Unital Generalized Tracially Approximated $C^*$-Algebras

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of George A. Elliott, Qingzhai Fan, and Xiaochun Fang,
*Non unital generalized tracially approximated $C^*$-algebras* (`arXiv:2310.12548v1`).

## Formalization Notes

Source paper: George A. Elliott, Qingzhai Fan, and Xiaochun Fang, *Non unital generalized
tracially approximated $C^*$-algebras*, `arXiv:2310.12548v1`
(`main.tex`).

### 1. Theorem 2.13 (`main.tex`, lines 659–673)

#### Printed statement vs. cited result

Theorem 2.13 (`main.tex:659-673`) cites Lemma 1.7 of D. Archey, J. Buck, and N. C. Phillips,
*Centrally large subalgebra and tracial $\mathcal{Z}$-absorbing*, Int. Math. Res. Not. IMRN **6**
(2018), 1857–1877 (`[AJN]`). In the printed text of `arXiv:2310.12548v1`:

1. Lines 667 and 669 write the commutator and approximate-membership hypotheses with the target
   tolerance $\varepsilon$ instead of $\delta$:
   `\|\varphi_0(e_{j,k})x - x\varphi_0(e_{j,k})\| < \varepsilon` (`main.tex:667`) and
   `\varphi_0(e_{j,k})x \in_\varepsilon B` (`main.tex:669`), leaving $\delta$ unused.
2. Line 660 quantifies `For any \varepsilon > 0 there exists \delta > 0` before introducing the
   matrix size $n \ge 1$ (`main.tex:662`), whereas in Lemma 1.7 of `[AJN]` the tolerance $\delta$
   depends on both $n$ and $\varepsilon$ because summing entrywise perturbations over the $n^2$
   matrix units of $\mathrm{M}_n(\mathbb{C})$ incurs a dimension-dependent factor.

#### Machine-checked counterexamples and non-vacuity

In `Papers/arxiv_2310_12548/OrderZeroPerturbCounterexample.lean` (proved under standard Lean axioms
`propext`, `Classical.choice`, `Quot.sound`):

- `Papers.arxiv_2310_12548.not_exists_uniform_delta_orderZero_perturb` proves that at
  $\varepsilon = 1/3$, no uniform $\delta > 0$ independent of $n \ge 1$ suffices: given any
  $\delta > 0$, choosing $n > 2 / \delta^2$, $A = \mathrm{M}_2(\mathrm{M}_n(\mathbb{C}))$,
  $B = \mathrm{M}_n(\mathbb{C}) \oplus \mathrm{M}_n(\mathbb{C}) \subseteq A$, $x = 1_A$ (so
  $[w, x] = 0$), and $\varphi_0(z) = U \operatorname{diag}(z, 0) U^*$ where $U$ rotates the rank-one
  all-ones projection $P = \frac{1}{n} \sum_{j,k} e_{j,k}$ by $\pi / 4$ across the two blocks gives
  $\varphi_0(e_{j,k}) \in_\delta B$ for all $j, k$ (since off-diagonal blocks of
  $\varphi_0(e_{j,k})$ have norm $\le 1 / \sqrt{2n} < \delta / 2$), while on the contraction $P$ the
  $(0, 1)$-block of $\varphi_0(P)$ has norm $1/2 \ge 1/3$ whereas every element of $B$ has zero
  $(0, 1)$-block.
- `Papers.arxiv_2310_12548.not_literal_thm2_15_eps` specializes $\varepsilon = 1/3$ to refute the
  literal printed statement with $< \varepsilon$ and $\in_\varepsilon B$ in conditions (2) and (3).
- `Papers.arxiv_2310_12548.orderZero_perturb_hypotheses_nonvacuous` verifies that all standing and
  local hypotheses of Theorem 2.13 are jointly inhabited for every $n \ge 1$ and $\delta > 0$ with a
  proper closed subalgebra $B \subsetneq A$, $\varphi_0(1) \ne 0$, and $x \ne 0$.

#### Amended statement and downstream impact

In `Papers/arxiv_2310_12548/OrderZeroPerturb.lean`,
`Papers.arxiv_2310_12548.exists_orderZero_cpc_perturb` proves the intended Archey–Buck–Phillips
perturbation theorem (`∀ (n : ℕ), 1 ≤ n → ∀ {ε : ℝ}, 0 < ε → ∃ δ > 0, ...` with hypotheses `< δ`
and `∈_δ B`). In the proof of Theorem 3.1 (`main.tex:685-686, 758-761`), the matrix dimension $n$
and tolerance $\varepsilon$ are fixed at the outset before invoking tracial $\mathcal{Z}$-absorption
of $B \in \Omega$, so choosing the subalgebra commutator tolerance smaller than $\delta(n, \tau)$
recovers Theorem 3.1 (`Papers.arxiv_2310_12548.isTraciallyZAbsorbing_of_inGTA`) and Corollary 3.2
(`Papers.arxiv_2310_12548.isUnitalTraciallyZAbsorbing_of_inWTA`) in full without altering their
statements.

## Source & Attribution

- **Title**: *Non unital generalized tracially approximated C*-algebras*
- **Author(s)**: George A. Elliott, Qingzhai Fan, Xiaochun Fang
- **Copyright**: Copyright © 2023 George A. Elliott, Qingzhai Fan, Xiaochun Fang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.12548 (`arXiv:2310.12548v1`); arXiv math.OA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Overview

This directory formalizes the definitions, preliminary operator-algebraic results, unital
equivalence theorems, and all four main permanence theorems of `arXiv:2310.12548v1`
(`main.tex`) inside `namespace Papers.arxiv_2310_12548`, proved
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) via the umbrella module
`Papers/arxiv_2310_12548/`.

Let $\Omega$ be a class of (not necessarily unital) $C^*$-algebras, and let $\mathrm{gTA}\Omega$
denote the class of simple $C^*$-algebras that can be tracially approximated in the generalized
sense by $C^*$-subalgebras belonging to $\Omega$ (Definition 1.2):

1. **Unital equivalence (Theorems 2.10, 2.11, 2.12)**: For a simple unital $C^*$-algebra $A$ and a
   class $\Omega$ of unital $C^*$-algebras, $A \in \mathrm{gTA}\Omega$ if and only if
   $A \in \mathrm{WTA}\Omega$ (`inGTA_iff_inWTA`).
2. **Tracial $\mathcal{Z}$-absorption (Theorem 3.1 & Corollary 3.2)**: If every $B \in \Omega$ is
   tracially $\mathcal{Z}$-absorbing (Definition 2.6), then every non-elementary simple
   $C^*$-algebra $A \in \mathrm{gTA}\Omega$ is tracially $\mathcal{Z}$-absorbing
   (`isTraciallyZAbsorbing_of_inGTA`), with the unital $\mathrm{WTA}\Omega$ consequence recorded in
   `isUnitalTraciallyZAbsorbing_of_inWTA`.
3. **Second-type tracial nuclear dimension (Theorem 3.3)**: If every $B \in \Omega$ is nuclear and
   satisfies $\mathrm{T}^2\mathrm{dim}_{\mathrm{nuc}}(B) \le n$ (Definition 2.9), then every simple
   $C^*$-algebra $A \in \mathrm{gTA}\Omega$ satisfies
   $\mathrm{T}^2\mathrm{dim}_{\mathrm{nuc}}(A) \le n$ (`hasSecondTracialNuclearDimensionLe_of_inGTA`).
4. **Weak $(2, m)$-almost divisibility (Theorem 3.4)**: If every $B \in \Omega$ is $m$-almost
   divisible (Definition 2.3) and $\mathrm{M}_n(A) \in \mathrm{gTA}\Omega$ for all $n \ge 1$, then
   $A$ is weakly $(2, m)$-almost divisible (`isWeaklyAlmostDivisible_of_inGTA`).
5. **Property $\mathrm{SP}$ (Theorem 3.5)**: If every $B \in \Omega$ has property $\mathrm{SP}$,
   then every simple $C^*$-algebra $A \in \mathrm{gTA}\Omega$ has property $\mathrm{SP}$
   (`hasPropertySP_of_inGTA` and `hasPropertySP_of_inGTA_unital`).

In Theorem 2.13 (`main.tex`, lines 659–673, citing Lemma 1.7 of
Archey–Buck–Phillips), the printed statement quantifies $\delta$ before the matrix size $n$ and
writes $< \varepsilon$ and $\in_\varepsilon B$ in hypotheses (2) and (3) instead of $< \delta$ and
$\in_\delta B$. Both the literal printed statement and any $n$-independent uniform $\delta > 0$ are
refuted by explicit finite-dimensional counterexamples in `OrderZeroPerturbCounterexample.lean`, and
the intended Archey–Buck–Phillips perturbation theorem (`exists_orderZero_cpc_perturb` in
`OrderZeroPerturb.lean`) is proved and used to establish Theorem 3.1 and Corollary 3.2 in full; see
`## Formalization Notes` for details.

## Source-to-Lean Correspondence

| Paper Item (`main.tex`) | Lean Declaration (`namespace Papers.arxiv_2310_12548`) | Module |
|:--- |:--- |:--- |
| Definition 1.1 | `InWTA` | `Defs.lean` |
| Definition 1.2 | `InGTA` | `Defs.lean` |
| Section 2 (Property $\mathrm{SP}$, $\mathrm{M}_\infty(A)_+$, purely positive, stably finite) | `HasPropertySP`, `StabilizedPos`, `StabCuntzSubequiv`, `StabCuntzEquiv`, `IsPurelyPositive`, `IsStablyFinite` | `Defs.lean` |
| Theorem 2.1 (1) | `exists_contraction_cutDown_eq_mul_star`, `cutDown_cuntzSubequiv_of_norm_lt` | `RordamContraction.lean`, `SimpleCuntzStructure.lean` |
| Theorem 2.1 (2) | `exists_orthogonal_complement_of_proj_cuntzSubequiv`, `exists_orthogonal_complement_of_proj_stabCuntzSubequiv` | `ProjComplement.lean` |
| Theorem 2.1 (3) | `purelyPositive_cfc_split` | `SimpleCuntzStructure.lean` |
| Theorem 2.1 (4) | `cutDown_cuntzSubequiv_of_le` | `CuntzCalculus.lean` |
| Theorem 2.1 (5) | `cutDown_mul_star_cuntzEquiv` | `CuntzCalculus.lean` |
| Theorem 2.2 | `cutDown_conj_cuntzSubequiv`, `cutDown_conj_cuntzSubequiv_of_norm_le_one` | `CuntzCalculus.lean` |
| Definition 2.3 | `IsAlmostDivisible` | `Defs.lean` |
| Definition 2.4 | `IsWeaklyAlmostDivisible` | `Defs.lean` |
| Definition 2.5 | `IsUnitalTraciallyZAbsorbing` | `Defs.lean` |
| Definition 2.6 | `IsTraciallyZAbsorbing` | `Defs.lean` |
| Remark after Definition 2.6 (line 259) | `isUnitalTraciallyZAbsorbing_iff_isTraciallyZAbsorbing` | `TraciallyZAbsorbing.lean` |
| Definition 2.7 | `CStarAlgebra.HasNuclearDimensionLe` (upstream carrier) | `Defs.lean` |
| Definition 2.8 | `HasUnitalTracialNuclearDimensionLe` | `Defs.lean` |
| Definition 2.9 | `HasSecondTracialNuclearDimensionLe` | `Defs.lean` |
| Remark after Definition 2.9 (lines 316–317) | `hasSecondTracialNuclearDimensionLe_of_hasUnitalTracialNuclearDimensionLe` | `TracialNuclearDimMain.lean` |
| Theorem 2.10 | `inGTA_unital_iff_cutDown` | `UnitalEquiv.lean` |
| Theorem 2.11 | `inGTA_unital_iff_one_sub` | `UnitalEquiv.lean` |
| Theorem 2.12 | `inGTA_iff_inWTA` | `UnitalEquiv.lean` |
| Theorem 2.13 | `exists_orderZero_cpc_perturb` (repaired), `not_literal_thm2_15_eps`, `not_exists_uniform_delta_orderZero_perturb` | `OrderZeroPerturb.lean`, `OrderZeroPerturbCounterexample.lean` |
| Theorem 3.1 | `isTraciallyZAbsorbing_of_inGTA` | `TraciallyZAbsorbing.lean` |
| Corollary 3.2 | `isUnitalTraciallyZAbsorbing_of_inWTA` | `TraciallyZAbsorbing.lean` |
| Theorem 3.3 | `hasSecondTracialNuclearDimensionLe_of_inGTA`, `hasSecondTracialNuclearDimensionLe_of_inGTA_unital` | `TracialNuclearDimMain.lean` |
| Theorem 3.4 | `isWeaklyAlmostDivisible_of_inGTA` | `WeakDivisibility.lean` |
| Theorem 3.5 | `hasPropertySP_of_inGTA`, `hasPropertySP_of_inGTA_unital` | `PropertySP.lean` |

## Module Layout

- `Defs.lean`: Core definitions of $\mathrm{WTA}\Omega$, $\mathrm{gTA}\Omega$, Property $\mathrm{SP}$, stabilized Cuntz comparison on $\mathrm{M}_\infty(A)_+$, pure positivity, stable finiteness, $m$-almost and weak $(n, m)$-almost divisibility, unital and general tracial $\mathcal{Z}$-absorption, and tracial nuclear dimensions.
- `CuntzCalculus.lean`: Cut-down monotonicity and adjoint equivalence (Theorem 2.1 (4)–(5)), conjugation cut-down bounds (Theorem 2.2), orthogonal Cuntz subadditivity, and uniform polynomial/functional-calculus commutator estimates (Lin Lemma 2.5.11 (1)).
- `RordamContraction.lean`: Rørdam's contraction lemma (Theorem 2.1 (1)) and polar-proximity functional-calculus estimates.
- `ProjComplement.lean`: Orthogonal complementation of subequivalent projections in $\mathrm{M}_\infty(A)_+$ (Theorem 2.1 (2)).
- `SimpleCuntzStructure.lean`: Functional-calculus splitting of purely positive elements (Theorem 2.1 (3)) and orthogonal Cuntz-equivalent pairs in non-elementary simple $C^*$-algebras (Phillips Lemma 2.3).
- `UnitalEquiv.lean`: Unital characterizations of $\mathrm{gTA}\Omega$ and equivalence with $\mathrm{WTA}\Omega$ (Theorems 2.10, 2.11, 2.12) plus non-vacuity witnesses.
- `OrderZeroMatrixUnits.lean`, `OrderZeroPerturbHelpers.lean`, `OrderZeroPerturb.lean`, `OrderZeroPerturbCounterexample.lean`: Matrix-unit calculus and cone synthesis for order-zero c.p.c. maps, proof of Theorem 2.13 (`exists_orderZero_cpc_perturb`), and explicit finite-dimensional counterexamples to the printed $< \varepsilon$ and $n$-independent $\delta$ formulations.
- `TraciallyZAbsorbing.lean`: Equivalence of Definitions 2.5 and 2.6 on simple unital $C^*$-algebras, Theorem 3.1, and Corollary 3.2.
- `TracialNuclearDim.lean`, `TracialNuclearDimMain.lean`: Approximate c.p.c. retractions onto nuclear $C^*$-subalgebras via non-unital Stinespring and Arveson extension (Lin Theorem 2.3.13), comparison between $\mathrm{Tdim}_{\mathrm{nuc}}$ and $\mathrm{T}^2\mathrm{dim}_{\mathrm{nuc}}$, elementary simple case, Theorem 3.3, and concrete non-vacuity witnesses (`ℂ`, $\mathrm{M}_k(\mathbb{C})$).
- `MatrixStabilization.lean`, `WeakDivisibilityHelpers.lean`, `WeakDivisibilitySplit.lean`, `WeakDivisibilityCombine.lean`, `WeakDivisibility.lean`: Block flattening $\mathrm{M}_k(\mathrm{M}_n(A)) \simeq_\star \mathrm{M}_{kn}(A)$, two-stage $\mathrm{gTA}\Omega$ decomposition, and proof of Theorem 3.4.
- `PropertySP.lean`: Projection lifting into hereditary $C^*$-subalgebras and proof of Theorem 3.5.
