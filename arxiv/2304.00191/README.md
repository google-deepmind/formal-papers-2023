# Partial Groupoid Representations and a Relation with the Birget–Rhodes Expansion (`arXiv:2304.00191v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical inaccuracies found in `main.tex` (`arXiv:2304.00191v1`, dated 2023-03-31) together with compiling counterexamples in [`ErrataCounterexamples.lean`](Papers/arxiv_2304_00191/ErrataCounterexamples.lean) and the amended formulations proved in this formalization.

### 1. Omitted Partition-of-Unity Relation $\sum_{e \in \mathcal{G}_0} [e] = 1$ in Definition 2.4 (`main.tex:154-165`), Theorem 2.6 (`main.tex:175-177`), and Corollary 3.3 (`main.tex:390`)

- **Compiled location**: `main.tex`, Definition 2.4 (lines 154–165), Theorem 2.6 (lines 175–177), and Corollary 3.3 (line 390).
- **Issue**: Definition 2.4 defines the partial groupoid algebra $K_{\mathrm{par}}(\mathcal{G})$ as the quotient of the free unital associative algebra $K\langle \mathcal{G} \rangle$ by only the four relations (i)–(iv):
  1. $[g^{-1}][g][h] = [g^{-1}][gh]$ for $(g,h) \in \mathcal{G}_2$,
  2. $[g][h][h^{-1}] = [gh][h^{-1}]$ for $(g,h) \in \mathcal{G}_2$,
  3. $[r(g)][g] = [g] = [g][d(g)]$ for $g \in \mathcal{G}$,
  4. $[g][h] = 0$ for $(g,h) \notin \mathcal{G}_2$,
  while stating $\sum_{e \in \mathcal{G}_0} [e] = 1_{K_{\mathrm{par}}(\mathcal{G})}$ only separately afterward (line 167) rather than including it in the defining ideal. Without the relation $\sum_{e \in \mathcal{G}_0} [e] = 1$, the zero map $\pi_0(g) = 0$ satisfies all four relations (i)–(iv) on any partial groupoid $\mathcal{G}$, hence induces a unital $K$-algebra homomorphism $\varphi_0 : K\langle \mathcal{G}\rangle / I_{\text{(i)--(iv)}} \to K$ sending $[g] \mapsto 0$ and $1 \mapsto 1$. Consequently, $g \mapsto \varphi_0([g])$ fails condition (iv) of Definition 2.1 (`main.tex:118`, $\sum_{e \in \mathcal{G}_0} \pi_0(e) = 0 \neq 1$), giving a counterexample to the converse direction of Theorem 2.6 (`main.tex:175-177`) as stated. Moreover, on the one-object pair groupoid $\mathcal{G} = \mathrm{Pair}(I)$ ($|I| = 1$), the unnormalized quotient $K\langle \mathcal{G}\rangle / I_{\text{(i)--(iv)}}$ has $K$-rank at least $2$ (with distinct elements $0$, $[e]$, and $1$), whereas $K\mathcal{G}^{BR}$ has rank $1$, giving a counterexample to Corollary 3.3 (`main.tex:390`).
- **Formal counterexample**: [`Papers.arxiv_2304_00191.unnormalized_quotient_counterexample`](Papers/arxiv_2304_00191/ErrataCounterexamples.lean) constructs the unnormalized quotient `UnnormalizedPartialGroupoidAlgebra K (PartialGroupoid.pair I)` (`[Unique I]`) over any integral domain `K` and proves the existence of a unital $K$-algebra homomorphism `φ₀` whose generator restriction is not a partial groupoid representation (`¬ IsPartialRep 𝒢 ...`), as well as `IsEmpty (UnnormalizedPartialGroupoidAlgebra K 𝒢 ≃ₐ[K] GroupoidAlgebra K (birgetRhodes 𝒢))`.
- **Formal repair**: [`Papers.arxiv_2304_00191.PartialGroupoidRel`](Papers/arxiv_2304_00191/PartialGroupoidAlgebra.lean) includes the fifth relation `sum_identities : ∑ e : 𝒢.identities, FreeAlgebra.ι K e.1 ~ 1`, restoring Theorem 2.6 ([`PartialGroupoidAlgebra.partialRepEquivAlgHom`](Papers/arxiv_2304_00191/PartialGroupoidAlgebra.lean)) and Corollary 3.3 ([`birgetRhodesAlgEquivPartialGroupoidAlgebra`](Papers/arxiv_2304_00191/BirgetRhodesTheorem.lean)).

### 2. Range/Domain Index Typo in the Uniqueness Proof of Theorem 3.2 (`main.tex:372`)

- **Compiled location**: `main.tex`, proof of Theorem 3.2 (lines 367 and 372).
- **Issue**: Given $(B, h) \in \mathcal{G}^{BR}$ with $B = \{b_1^{-1}, \dots, b_{k-1}^{-1}, h^{-1}\} \subseteq Y_h = \{y \in \mathcal{G} : r(y) = d(h)\}$ (line 367), line 372 writes "$d(b_1^{-1}) = r(b_1) = d(h) = r(b_2)$" and forms $g_i = b_{i-1}^{-1} b_i$. In fact, $b_i^{-1} \in Y_h$ means $r(b_i^{-1}) = d(h)$, which is equivalent to $d(b_i) = d(h)$ (since $r(b_i^{-1}) = d(b_i)$), whereas $r(b_i) = d(h)$ fails whenever $r(b_i) \neq d(b_i)$.
- **Formal counterexample**: [`Papers.arxiv_2304_00191.theorem32_uniqueness_range_typo_counterexample`](Papers/arxiv_2304_00191/ErrataCounterexamples.lean) verifies on `𝒢 = PartialGroupoid.pair Bool` with `h = (false, true)` and `b = (false, true)` that `𝒢.inv b ∈ domFiber 𝒢 h` and `𝒢.dom b = 𝒢.dom h`, while `𝒢.ran b ≠ 𝒢.dom h`.
- **Formal repair**: [`Papers.arxiv_2304_00191.basis_eq_birgetRhodesRep_mul_fiberProjector`](Papers/arxiv_2304_00191/BirgetRhodesTheorem.lean) and [`Papers.arxiv_2304_00191.birgetRhodesLift_unique`](Papers/arxiv_2304_00191/BirgetRhodesTheorem.lean) establish uniqueness directly from the exact basis-element factorization $[B, h] = \lambda(h) P_B(\lambda)$ in $K\mathcal{G}^{BR}$.

## Source & Attribution

- **Title**: *Partial groupoid representations and a relation with the Birget-Rhodes expansion*
- **Author(s)**: Wesley G. Lautenschlaeger, Thaísa Tamusiunas
- **Copyright**: Copyright © 2023 Wesley G. Lautenschlaeger, Thaísa Tamusiunas (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.00191 (`arXiv:2304.00191v1`); arXiv math.RA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This formalization covers all definitions, examples, lemmas, theorems, and corollaries of `arXiv:2304.00191v1` (`main.tex`) over canonical `Mathlib` and `PaperLib` carriers (`CategoryTheory.PartialGroupoid`, `CategoryTheory.PartialGroupoid.GroupoidAlgebra`, and `CategoryTheory.PartialGroupoid.birgetRhodes`). All declarations are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Map

### Supporting `PaperLib` Leaves

- [`PaperLib/CategoryTheory/Groupoid/GroupoidAlgebra.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/CategoryTheory/Groupoid/GroupoidAlgebra.lean): groupoid algebra `CategoryTheory.PartialGroupoid.GroupoidAlgebra R 𝒢` over a commutative semiring `R` for a partial groupoid `𝒢` with finitely many identities, including its canonical basis, universal property (`GroupoidAlgebra.lift`), isomorphism with `MonoidAlgebra R G` for single-object groups (`ofGroupAlgEquivMonoidAlgebra`), and non-triviality witnesses.
- [`PaperLib/CategoryTheory/Groupoid/BirgetRhodes.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/CategoryTheory/Groupoid/BirgetRhodes.lean): Birget–Rhodes expansion `CategoryTheory.PartialGroupoid.birgetRhodes 𝒢` on `BirgetRhodesElem 𝒢`, range/domain fibers `ranFiber` and `domFiber`, left-translation sets `leftMulSet`, and groupoid structure proofs.

### Paper Modules (`namespace Papers.arxiv_2304_00191`)

- [`Papers/arxiv_2304_00191/`](Papers/arxiv_2304_00191/): root module re-exporting the formalization.
- [`Papers/arxiv_2304_00191/PartialRep.lean`](Papers/arxiv_2304_00191/PartialRep.lean):
  - Definition 2.1 (`IsPartialRep`, `PartialRep`),
  - Remark 2.2 (`IsPartialRep.mul_dom`, `IsPartialRep.ran_mul`, `IsPartialRep.mul_eq_zero_of_not_comp`),
  - Lemma 2.3 and Equation (1) (`partialIdem`, `IsPartialRep.partialIdem_isIdempotentElem`, `IsPartialRep.inv_mul_partialIdem_of_ran_eq`, `IsPartialRep.partialIdem_comm_of_ran_eq`).
- [`Papers/arxiv_2304_00191/PartialGroupoidAlgebra.lean`](Papers/arxiv_2304_00191/PartialGroupoidAlgebra.lean):
  - Definition 2.4 (`PartialGroupoidRel`, `PartialGroupoidAlgebra`, `PartialGroupoidAlgebra.gen`, `PartialGroupoidAlgebra.sum_gen_identities`),
  - Example 2.5 (`PartialGroupoidAlgebra.sigmaAlgEquivPi`, `PartialGroupoidAlgebra.sigmaAlgEquivProd`),
  - Theorem 2.6 (`PartialGroupoidAlgebra.lift`, `PartialGroupoidAlgebra.algHom_ext`, `PartialGroupoidAlgebra.isPartialRep_comp_gen`, `PartialGroupoidAlgebra.partialRepEquivAlgHom`).
- [`Papers/arxiv_2304_00191/BirgetRhodesIso.lean`](Papers/arxiv_2304_00191/BirgetRhodesIso.lean):
  - Fiber projectors `P_S` and identities (`fiberProjector`, `fiberProjector_def`, `fiberProjector_eq_zero_of_notMem`, `fiberProjector_mul_eq_zero`, `fiberProjector_mul_of_ne`, `fiberProjector_mul_self`, `sum_fiberProjector`, `mul_fiberProjector`).
- [`Papers/arxiv_2304_00191/BirgetRhodesRep.lean`](Papers/arxiv_2304_00191/BirgetRhodesRep.lean):
  - Idempotence of identity basis elements in `K𝒢^{BR}` (`birgetRhodes_isIdentity_basis_idempotent`),
  - Lemma 3.1 (`birgetRhodesRep`, `birgetRhodesRep_mul_of_comp`, `birgetRhodesRep_mul_of_not_comp`, `isPartialRep_birgetRhodesRep`).
- [`Papers/arxiv_2304_00191/BirgetRhodesTheorem.lean`](Papers/arxiv_2304_00191/BirgetRhodesTheorem.lean):
  - Theorem 3.2 (`birgetRhodesBaseMap`, `birgetRhodesLift`, `birgetRhodesLift_comp_birgetRhodesRep`, `basis_eq_birgetRhodesRep_mul_fiberProjector`, `birgetRhodesLift_unique`, `partialRepEquivBirgetRhodesAlgHom`),
  - Corollary 3.3 (`birgetRhodesAlgEquivPartialGroupoidAlgebra`, `catGroupoidBirgetRhodesAlgEquiv`),
  - Example 2.5 basis dimension verification (`card_birgetRhodes_pair_bool`, `card_birgetRhodes_zmod2`).
- [`Papers/arxiv_2304_00191/ErrataCounterexamples.lean`](Papers/arxiv_2304_00191/ErrataCounterexamples.lean):
  - Compiling counterexamples on genuine partial groupoid carriers (`unnormalized_quotient_counterexample` and `theorem32_uniqueness_range_typo_counterexample`); see `## Formalization Notes`.
