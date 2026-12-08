# Linear Extensions of Baire-One and Borel Functions

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Waldemar Sieg, *"Linear extensions of Baire-one and Borel functions"* (`arXiv:2312.03765v1`, submitted 2023-12-05).

## Formalization Notes

- Standing nonemptiness conventions from Problem $(P)$ in Section 1 (*"Let $A$ be a nonempty subset of a topological space $X$"*) are made explicit where required: `[Nonempty X]` in `isPiecewiseContinuous_algebraicRetraction` (since `IsPiecewiseContinuous` requires an increasing cover by nonempty closed subsets) and `(hA : A.Nonempty)` in `exists_baireClassOne_linear_extension_real` (necessary for unity preservation $T(1) = 1$ into $\mathscr{B}_1(\mathbb{R}, \mathbb{R})$, as verified by `not_exists_unity_preserving_linear_map_empty_real`).
- Several algebraic and pullback results (Lemmas 1–2, Corollary 1, Lemma 3's first-level Borel clause, and Theorems 2 and 4) hold on arbitrary `[TopologicalSpace X]` without requiring Hausdorff or perfectly normal separation, and are stated at that natural generality.

## Source & Attribution

- **Title**: *Linear extensions of Baire-one and Borel functions*
- **Author(s)**: Waldemar Sieg
- **Copyright**: Copyright © 2023 Waldemar Sieg (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.03765 (`arXiv:2312.03765v1`); arXiv math.GN (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, lemma, corollary, remark, and theorem in `main.tex`—including the cited Jayne–Rogers piecewise-continuous extension theorem, the Sieg–Wójtowicz piecewise-continuous extension theorem, the Lebesgue–Hausdorff characterization on metric spaces, and the Kalenda–Spurný bounded Baire-one non-extensible witness—is formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms, no `sorry`s, and no external megatheorems.

## Module Structure

All paper-specific declarations reside in `namespace Papers.arxiv_2312_03765` under `Papers/arxiv_2312_03765/`:

1. **`Papers/arxiv_2312_03765/FunctionClasses.lean`** — *Section 1 (Introduction) & Section 2 (Lemmas 1–2 and Corollary 1)*:
   - Algebraic retractions (`IsAlgebraicRetraction`, `IsAmbientAlgebraicRetraction`), piecewise continuous functions $\mathscr{P}(X, Y)$ (`IsPiecewiseContinuous`), and first-level Borel functions $\mathfrak{flB}(X, Y)$ (`IsFirstLevelBorel`), built directly on `Descriptive.IsBaireOne` for the first Borel class $\mathfrak{fcBor}(X, Y)$ and `IsBaireClassOne` for Baire-one functions $\mathscr{B}_1(X, Y)$.
   - Equivalence of $\mathfrak{flB}(X, Y)$ with $F_\sigma$ preimages of closed sets (`isFirstLevelBorel_iff_forall_isClosed`), the inclusion $\mathfrak{flB}(X, Y) \subseteq \mathfrak{fcBor}(X, Y)$ when open subsets of $Y$ are $F_\sigma$ (`IsFirstLevelBorel.isBaireOne_of_forall_isOpen`, `IsFirstLevelBorel.isBaireOne`), and the classical Riemann (Thomae) function (`riemannFunction`) witnessing $\mathfrak{flB}(\mathbb{R}, \mathbb{R}) \neq \mathfrak{fcBor}(\mathbb{R}, \mathbb{R})$ (`isBaireOne_riemannFunction`, `not_isFirstLevelBorel_riemannFunction`, `firstLevelBorel_ne_firstBorel_real`).
   - **Theorem 1**: `jayne_rogers_piecewiseContinuous_extension`, extending any piecewise continuous map $f \colon A \to Y$ between metric spaces with $Y$ complete to a piecewise continuous map $\overline{f} \colon A_1 \to Y$ on an intersection $A_1 = G \cap F$ of a $G_\delta$ subset and an $F_\sigma$ subset of $X$.
   - **Lemma 1**, **Lemma 2**, and **Corollary 1**: closure under addition and absolute value (`isBaireOne_add`, `isBaireOne_abs`), the linear-lattice (Riesz-space) submodules `firstBorelSubmodule X` and `baireClassOneSubmodule X`, and the supremum-normed subspaces `boundedFirstBorelSubmodule X` ($\mathfrak{fcBor}^b(X, \mathbb{R})$) and `boundedBaireOneSubmodule X` ($\mathscr{B}_1^b(X, \mathbb{R})$) inside $\ell^\infty(X, \mathbb{R})$ (`lp (fun _ : X ↦ ℝ) ∞`).

2. **`Papers/arxiv_2312_03765/AlgebraicRetraction.lean`** — *Section 2 (Lemma 3) & Section 3 (Theorems 2, 3, and 4)*:
   - **Eq. (1)** and **Lemma 3**: `retractionToSubtype` and `algebraicRetraction` for an $F_\sigma \cap G_\delta$ subset $A \subseteq X$ and continuous $g \colon X \setminus A \to A$, establishing membership in $\mathscr{P}(X, X) \cap \mathfrak{flB}(X, X)$ (`isPiecewiseContinuous_and_isFirstLevelBorel_algebraicRetraction`), in $\mathfrak{fcBor}(X, X)$ on perfectly normal spaces (`isBaireOne_algebraicRetraction`), and in $\mathscr{B}_1(\mathbb{R}, \mathbb{R})$ on $\mathbb{R}$ (`isBaireClassOne_algebraicRetraction_real`).
   - **Theorem 2**: `phiStarFirstBorel`, `phiStarBoundedFirstBorel`, and `exists_firstBorel_linear_extension_of_retraction`, constructing the positive, monotone, unity-preserving linear extension operator $\varphi^\star \colon \mathfrak{fcBor}(A, \mathbb{R}) \to \mathfrak{fcBor}(X, \mathbb{R})$ whose restriction to $\mathfrak{fcBor}^b(A, \mathbb{R})$ is a linear isometry.
   - **Theorem 3**: `phiStarBaireClassOne`, `phiStarBoundedBaireClassOne`, and `exists_baireClassOne_linear_extension_real`, constructing the positive, monotone, unity-preserving linear extension operator $\varphi^\star \colon \mathscr{B}_1(A, \mathbb{R}) \to \mathscr{B}_1(\mathbb{R}, \mathbb{R})$ for nonempty $F_\sigma \cap G_\delta$ subsets $A \subseteq \mathbb{R}$ whose restriction to $\mathscr{B}_1^b(A, \mathbb{R})$ is a linear isometry, together with `not_exists_unity_preserving_linear_map_empty_real`.
   - **Theorem 4**: `pointFirstBorelExtension`, `pointBoundedFirstBorelExtension`, and `exists_firstBorel_linear_extension`, giving a linear extension operator $T \colon \mathfrak{fcBor}(A, \mathbb{R}) \to \mathfrak{fcBor}(X, \mathbb{R})$ restricting to a linear isometry on $\mathfrak{fcBor}^b(A, \mathbb{R})$ without requiring a continuous complement retraction on $X \setminus A$.
   - Joint intended-domain non-vacuity witness on $A = (0, 1] \subset \mathbb{R}$ (`intended_domain_nonvacuity_iocUnitInterval`).

3. **`Papers/arxiv_2312_03765/Counterexamples.lean`** — *Section 3 (Remark 1 & Cited Sharpness Results)*:
   - Sieg–Wójtowicz piecewise-continuous extension from nonempty $F_\sigma \cap G_\delta$ subsets (`sieg_wojtowicz_piecewiseContinuous_extension`, `sieg_wojtowicz_linear_piecewiseContinuous_extension`).
   - Rational unit-interval identities $\mathscr{P}(A, \mathbb{R}) = \mathscr{B}_1(A, \mathbb{R}) = \mathbb{R}^A$ on $A = [0, 1] \cap \mathbb{Q}$ (`ratUnitInterval`, `setOf_isPiecewiseContinuous_ratUnitInterval_eq_univ`, `setOf_isBaireClassOne_ratUnitInterval_eq_univ`).
   - Kalenda–Spurný bounded Baire-one function on $[0, 1] \cap \mathbb{Q}$ with no Baire-one extension to $[0, 1]$ or $\mathbb{R}$ (`evenDenomIndicator`, `kalenda_spurny_no_baireClassOne_extension_Icc`, `kalenda_spurny_no_baireClassOne_extension_real`, `exists_bounded_baireClassOne_ratUnitInterval_no_extension`).
   - **Remark 1**: `not_exists_piecewiseContinuous_delta02_extension_ratUnitInterval` and `not_forall_jayne_rogers_simultaneous_fSigma_gDelta`, showing that in Theorem 1 the intermediate domain $A_1$ cannot be required to be simultaneously $F_\sigma$ and $G_\delta$.
