# One Sided $a$-Idempotent, One Sided $a$-Equivalent and $SEP$ Elements in a Ring with Involution

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2309.13642`, verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero additional axioms or megatheorems.

## Formalization Notes

All mathematical results in `main.tex` (`arXiv:2309.13642`) hold over arbitrary associative unital rings with involution under standard Lean axioms. Below we record one minor typographical note encountered during formalization.

### 1. Typographical Duplication in Theorem 3.4(5) (`main.tex`, lines 467–469)

- **Source text (`arXiv:2309.13642`, lines 457–470)**: Theorem 3.4 is introduced immediately after Lemma 3.1 (`e` is a left `a`-idempotent iff `a - e` is a right `a`-idempotent), Theorem 3.2 (`a(a#)*a†` is a left `a†a^2`-idempotent), and Theorem 3.3 (items (2)–(4): `a(a#)*a†` is a right `a†a^2`-idempotent; `a†a^2` is a left `a(a#)*a†`-idempotent; `a†a^2` is a right `a(a#)*a†`-idempotent). In `main.tex`, items (4) and (5) of Theorem 3.4 are printed verbatim identically:
  - `(4)` `$a^{\dag}a^2-a(a^{\#})^*a^{\dag}$ is a right $-a(a^{\#})^*a^{\dag}-$idempotent;`
  - `(5)` `$a^{\dag}a^2-a(a^{\#})^*a^{\dag}$ is a right $-a(a^{\#})^*a^{\dag}-$idempotent.`
- **Formalization resolution**: Applying Lemma 3.1 to Theorem 3.3(3) yields item (4) (`right`), while applying the dual form of Lemma 3.1 to Theorem 3.3(4) yields `"left -a(a#)*a†-idempotent"` for item (5) (symmetric to items (2) and (3), which pair `"right -a†a^2-idempotent"` and `"left -a†a^2-idempotent"`). Because both conditions are mathematically valid characterizations of `IsSEPElem a`, `Papers.arxiv_2309_13642.theorem_3_4` states item (4) with `IsRightMulIdempotent` and item (5) with `IsLeftMulIdempotent` so that all five entries of the `List.TFAE` equivalence are distinct as intended.

## Source & Attribution

- **Title**: *One sided a_idempotent, one sided a_equivalent and SEP elements in a ring with involution*
- **Author(s)**: Hua Yao, Junchao Wei
- **Copyright**: Copyright © 2023 Hua Yao, Junchao Wei (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.13642 (`arXiv:2309.13642v1`); arXiv math.RA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Carriers

Every compiled definition, lemma, theorem, and corollary in `main.tex` (`arXiv:2309.13642`) is formalized inside `namespace Papers.arxiv_2309_13642` over universe-polymorphic associative unital rings with involution (`[Ring R] [StarRing R]`), stated directly on shared canonical carriers:

- **Star projections ($PE(R)$)**: `IsStarProjection` from Mathlib (`Mathlib.Algebra.Star.StarProjection`).
- **Partial isometries ($R^{PI}$)**: `TauCeti.IsPartialIsometry` (`TauCeti.Algebra.Star.PartialIsometry`).
- **Group invertibility ($R^\#$) and group inverse ($a^\#$)**: `IsGroupInvertible` and `drazinInverse` (`PaperLib.RingTheory.GeneralizedInverse.Drazin`).
- **Moore–Penrose invertibility ($R^\dag$) and Moore–Penrose inverse ($a^\dag$)**: `StarRing.IsMoorePenroseInvertible` and `StarRing.moorePenroseInverse` (`PaperLib.RingTheory.CoreInverse.StarPenrose`).
- **EP and strongly EP elements ($R^{EP}$, $R^{SEP}$)**: `StarRing.IsEPElem` and `StarRing.IsSEPElem` (`PaperLib.RingTheory.CoreInverse.StronglyEP`), together with the compound inverse formulas $(a^\#)^\dag = a^\dag a^3 a^\dag$ and $(a^\dag)^\# = (a a^\#)^* a (a a^\#)^*$ (`PaperLib.RingTheory.CoreInverse.DrazinMoorePenrose`).

All cited external prerequisites — Mosić (2018, Theorems 1.1.3, 1.2.1, 1.5.1, 1.5.3), Zhao–Wei (2022, Corollary 2.10 and Lemma 2.11), and Zhang–Wang–Chen–Wei (2022, Theorem 2.3) — are proved from first principles under standard Lean axioms in `PaperLib/RingTheory/CoreInverse/DrazinMoorePenrose.lean` and `PaperLib/RingTheory/CoreInverse/StronglyEP.lean`.

## Module Structure & Source Correspondence

| Module | Contents | Source items (`main.tex`) |
|:--- |:--- |:--- |
| `Papers/arxiv_2309_13642/Defs.lean` | `IsLeftMulIdempotent`, `IsRightMulIdempotent`, `IsLeftMulEquiv`, `IsRightMulEquiv`, `tauSet` ($\tau_a$), `gammaSet` ($\gamma_a$), `chiSet` ($\chi_a$), `rhoSet` ($\rho_a$), and projection lemmas for $x x^\dag, x^\dag x$ | Inline definitions (lines 310, 322, 326, 352, 415, 586, 605) |
| `Papers/arxiv_2309_13642/Projections.lean` | `theorem_2_1`, `theorem_2_2`, `theorem_2_3`, `corollary_2_4`, `theorem_2_5`, `corollary_2_6`, `corollary_2_7`, `lemma_2_8`, `corollary_2_9`, `corollary_2_10` | Section 2: Theorems 2.1–2.3, Corollary 2.4, Theorem 2.5, Corollaries 2.6–2.7, Lemma 2.8, Corollaries 2.9–2.10 (lines 236–404) |
| `Papers/arxiv_2309_13642/OneSidedIdempotents.lean` | `lemma_3_1`, `theorem_3_2`, `theorem_3_3`, `theorem_3_4`, `theorem_3_5`, `theorem_3_6` | Section 3: Lemma 3.1, Theorems 3.2–3.6 (lines 412–492) |
| `Papers/arxiv_2309_13642/PowersAndEquivalence.lean` | `theorem_4_1`, `theorem_4_2`, `theorem_4_3`, `theorem_5_1`, `theorem_5_2`, `theorem_5_3`, `theorem_5_4`, plus concrete $2 \times 2$ matrix witnesses over $\mathbb{Q}$ | Sections 4–5: Theorems 4.1–4.3, Theorems 5.1–5.4 (lines 493–669) |
| `Papers/arxiv_2309_13642/` | Top-level paper entry point re-exporting all submodules | Full paper |

See `## Formalization Notes` for a minor typographical note on item (5) of Theorem 3.4.
