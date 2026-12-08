# Formalization of *A representation of sup-completion* (`arXiv:2306.06248`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

- **Source paper**: Achintya Raya Polavarapu and Vladimir G. Troitsky, *A representation of sup-completion*, `arXiv:2306.06248v1` (submitted 2023-06-09, `https://arxiv.org/abs/2306.06248`; published 2024 in *Proc. Amer. Math. Soc.*, DOI: `10.1090/proc/16796`).

None.

## Source & Attribution

- **Title**: *A representation of sup-completion*
- **Author(s)**: Achintya Raya Polavarapu, Vladimir G. Troitsky
- **Copyright**: Copyright © 2023–2024 Achintya Raya Polavarapu, Vladimir G. Troitsky (2023 arXiv preprint; 2024 *Proc. Amer. Math. Soc.* publication, retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.06248v1 (`arXiv:2306.06248v1`); DOI: https://doi.org/10.1090/proc/16796; Proceedings of the American Mathematical Society
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete, unconditional Lean 4 formalization of every definition,
construction, lemma, proposition, theorem, corollary, and proof in Polavarapu and Troitsky,
*A representation of sup-completion* (`arXiv:2306.06248`), carried out inside
`namespace Papers.arxiv_2306_06248` and proved strictly under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and zero `sorry`s.

## Module Map

| Module | Paper Section | Key Formalized Results |
|:--- |:--- |:--- |
| `Papers/arxiv-2306.06248/Defs.lean` | Section 1 (`lines 160–204`) | Cones (`smul_zero_of_cone_axioms`), invertible part `InvertiblePart`, Donner's sup-completion axioms (`IsSupCompletion`), Dedekind-complete Archimedean vector lattice structure on `InvertiblePart C`, `RieszEquiv`, `ConeOrderIso`, and `RealSupCompletion` $= (-\infty, +\infty]$. |
| `Papers/arxiv-2306.06248/CInfty.lean` | Sections 1–2 (`lines 126–145, 229–275`) | Stone–Nakano completeness on extremally disconnected compact Hausdorff spaces, continuous extension from open dense subsets (`Lemma 2`, `extendOfDense`), dense addition (`Corollary 3`, `denseAdd`), $C^\infty(K)$ (`CInfty`) as a Dedekind-complete Archimedean $f$-algebra, and order-dense Riesz representations (`IsOrderDenseRieszRep`). |
| `Papers/arxiv-2306.06248/Uniqueness.lean` | Sections 2–3 (`lines 391–512`) | Abstract Riesz decomposition (`Lemma 5`, `IsSupCompletion.riesz_decomposition`), distributivity (`Lemma 4`, `IsSupCompletion.supC_add_riesz`), and uniqueness of sup-completions (`Theorem 6`, `supCompletionOrderIso`, `existsUnique_supCompletionOrderIso`, `exists_bijective_supCompletion_iso`). |
| `Papers/arxiv-2306.06248/SupCompletion.lean` | Sections 1–2 (`lines 149–156, 207–412`) | Functional sup-completion cone `FuncSupCompletion ρ`, invertible-part Riesz equivalence `FuncSupCompletion.invertiblePartEquiv`, Donner axioms `FuncSupCompletion.instIsSupCompletion` (`Theorem 1`), and distributivity `FuncSupCompletion.supC_add_ofX` (`Lemma 4`). |
| `Papers/arxiv-2306.06248/BandAlgebra.lean` | Sections 1 & 4 (`lines 142–145, 556–564`) | Complete Boolean algebra of bands `Band X` and principal band identities (`Band.principal`). |
| `Papers/arxiv-2306.06248/MaedaOgasawara.lean` | Sections 1 & 4 (`lines 142–145, 202–204, 541–554`) | Weak order units (`IsWeakUnit`), Maeda–Ogasawara representation `maedaOgasawaraRep` and weak-unit normalization `maedaOgasawaraRepOfWeakUnit` ($e \mapsto \mathbf{1}$), unconditional existence of sup-completions (`exists_supCompletion`), and Azouzi's weak-unit supremum formula $u = \sup_n (ne \wedge u)$ (`Proposition 7`). |
| `Papers/arxiv-2306.06248/BandsAndParts.lean` | Section 4 (`lines 526–630`) | Positive cones $(X^s)_+$ and order-dense sublattices (`surjective_of_supCompletion_range_eq`), clopen–band duality `clopenBandOrderIso`, band projections `clopenBandProj` and `principalBandOnX`, finite and infinite parts `u = u.finitePart + u.infinitePart`, and functional Riesz decomposition on $X^s$. |
| `Papers/arxiv-2306.06248/Applications.lean` | Section 4 (`lines 590–665`) | Restriction of `u.finitePart` to $C^\infty(U)$ and $(B_U)^s$, abstract Riesz decomposition on $X^s$ (`Lemma 8`, `IsSupCompletion.exists_add_eq_of_le_add_cone`), Azouzi's universal-completion criterion (`Theorem 9`, `FuncSupCompletion.not_mem_cInfty_iff_lt_sInf_principalBandOnX`), and the infinite-part infimum formula (`FuncSupCompletion.principalBandOnX_infinitePart_eq_sInf`). |
| `Papers/arxiv-2306.06248/PositiveProduct.lean` | Section 4 (`lines 668–679`) | Semiprime $f$-algebra structure on $X^u \cong C^\infty(K)$ with multiplicative unit $e = \mathbf{1}$ (`CInfty.instIsSemiprimeFAlgebra`), open-dense multiplication on $(X^s)_+$ with $0 \cdot \infty = 0$ (`FuncSupCompletion.nonnegMul`, `FuncSupCompletion.NonnegCone`), agreement with Azouzi–Nasri's truncation and minorant suprema (`FuncSupCompletion.isLUB_nonnegMul_trunc`, `FuncSupCompletion.isLUB_nonnegMul_cInfty`), and concrete non-vacuity witnesses on $C(\mathrm{StoneSpectrum}(\mathcal{P}(\mathbb{N})), \mathbb{R})$. |
| `Papers/arxiv_2306_06248/` | Umbrella | Public umbrella module re-exporting all nine formalization modules. |
