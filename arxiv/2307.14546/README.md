# Corrections, Improvements, and Comments on Some Gradshteyn and Ryzhik Integrals (`arXiv:2307.14546v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Robert C. Elliott and Witold A. Krzymień, *Corrections, Improvements, and Comments on Some Gradshteyn and Ryzhik Integrals*, `arXiv:2307.14546v3` (*SCIENTIA Series A: Mathematical Sciences* 34 (2024) 5–22), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with counterexamples and sharp repairs for two branch-cut conjugation discrepancies documented in [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *Corrections, Improvements, and Comments on Some Gradshteyn and Ryzhik Integrals*
- **Author(s)**: Robert C. Elliott, Witold A. Krzymień
- **Copyright**: Copyright © 2023 Robert C. Elliott and Witold A. Krzymień; published version copyright © 2024 Universidad Técnica Federico Santa María (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2307.14546 (`arXiv:2307.14546v3`); *SCIENTIA Series A: Mathematical Sciences*, 34 (2024), 5–22 (https://scientia.mat.utfsm.cl/vol34.html)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, contour-integration derivations, principal-branch sign-error classifications, branch-cut-free ${}_0F_1$ and uncombined $I_m$ representations, complex-parameter generalizations, and special-case integral evaluations and corrections in Sections 1–6 of `arXiv:2307.14546v3` are formalized and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with sharp branch-cut exclusions and compiling counterexamples for the conjugation step in Sections 2 and 4.4 logged in [Formalization Notes](#formalization-notes).

## Module Map

- [`Papers/arxiv_2307_14546/`](Papers/arxiv_2307_14546/): Root module importing and exporting all formalization modules.
- [`Papers/arxiv_2307_14546/Defs.lean`](Papers/arxiv_2307_14546/Defs.lean): Parameters `A, B, C, D, X, Y`, improved constants `A', B', C', D'`, complex-parameter constants `A₁..D₂`, integral definitions, original Gradshteyn–Ryzhik formulas, half-plane `Real.arctan2` identities, and sign-error conditions.
- [`Papers/arxiv_2307_14546/Derivation.lean`](Papers/arxiv_2307_14546/Derivation.lean): Unit-circle contour substitution `z = e^{ix}`, term-by-term Laurent series integration, and closed-form ${}_0F_1$ and uncombined $I_m$ formulas (Sections 2 & 5).
- [`Papers/arxiv_2307_14546/ErrorAnalysis.lean`](Papers/arxiv_2307_14546/ErrorAnalysis.lean): Complex half-integer power branch-cut product laws, complete Cases 1–3 and overall sign-error classification for Gradshteyn–Ryzhik 3.937 1 & 2, and branch-cut conjugation repair and counterexamples (Sections 2–4).
- [`Papers/arxiv_2307_14546/ComplexParams.lean`](Papers/arxiv_2307_14546/ComplexParams.lean): Complex-parameter (`p, q, a, b : ℂ`) decomposition into `f₁` and `f₂`, ${}_0F_1$ formulas in terms of `A₁..D₂`, and specialization to real parameters (Section 5).
- [`Papers/arxiv_2307_14546/OtherIntegrals.lean`](Papers/arxiv_2307_14546/OtherIntegrals.lean): Half-period mirror symmetry, domain extensions, `m = 0` and `p < 0` corrections, and complex-parameter formulas for Gradshteyn–Ryzhik 3.931 2, 3.931 4, 3.932 1, 3.936 1–4, and 3.937 3–4 (Section 6).
- [Formalization Notes](#formalization-notes): Formalization notes and compiling counterexamples regarding principal-branch conjugation on the negative real axis.

## Formalization Notes

1. **Principal-branch conjugation of half-integer powers (Section 2, after Eq. (2.9), and Section 4.4, final paragraph)**:
   - *Compiled source statement*: After deriving $f = 2\pi [(b-p)^2 + (a+q)^2]^{-m/2} (A - iB)^{m/2} I_m(\sqrt{C+iD})$ (Eq. (2.9)), Section 2 uses $\overline{z^\alpha} = \overline{z}^{\,\alpha}$ for $\alpha \in \mathbb{R}$ to pass to Eqs. (1.1) and (1.2). In the final paragraph of Section 4.4, the paper similarly states that when the overall sign-error condition (Eq. (4.6)) holds and $\mathfrak{Re}(f) = 0$ (respectively $\mathfrak{Im}(f) = 0$), Eq. (1.2) (respectively Eq. (1.1)) still yields $0$.
   - *Discrepancy*: Under the principal branch of the complex power ($\arg z \in (-\pi, \pi]$), $\overline{z^{m/2}} = \overline{z}^{\,m/2}$ holds when $m$ is even or $z \notin (-\infty, 0)$, but when $m$ is odd and $z \in (-\infty, 0)$, $\arg \overline{z} = \pi = -\arg z + 2\pi$ introduces a sign flip $\overline{z^{m/2}} = -\overline{z}^{\,m/2}$. Consequently, when $A - iB \in (-\infty, 0)$ or $C + iD \in (-\infty, 0)$ and $m$ is odd, the principal-branch expressions `grOldSin` and `grOldCos` can fail to agree with $(-1)^m \sinIntegral$ or $(-1)^m \cosIntegral$ even when $(b - p)^2 + (a + q)^2 > 0$.
   - *Counterexamples and sharp repairs*:
     - [`Papers.arxiv_2307_14546.grOldCos_branchCut_counterexample`](Papers/arxiv_2307_14546/ErrorAnalysis.lean): At $(p, q, a, b, m) = (0, 2, 1, 0, 1)$, all standing hypotheses hold ($(b - p)^2 + (a + q)^2 = 9 > 0$ and `overallSignErrorCond 0 2 1 0` holds), and `realCosIntegral 0 2 1 0 1 = 0`, yet `grOldCos 0 2 1 0 1 ≠ 0` because $A - iB = -3 < 0$.
     - [`Papers.arxiv_2307_14546.grOldSin_branchCut_counterexample`](Papers/arxiv_2307_14546/ErrorAnalysis.lean): At $(p, q, a, b, m) = (0, 1, 2, 0, 1)$, $(b - p)^2 + (a + q)^2 = 9 > 0$ and `¬ overallSignErrorCond 0 1 2 0`, yet `grOldSin 0 1 2 0 1 = 0 ≠ sinIntegral 0 1 2 0 1` because $C + iD = -3 < 0$.
     - [`Papers.arxiv_2307_14546.grOldSin_eq_of_not_branchCut`](Papers/arxiv_2307_14546/ErrorAnalysis.lean) and [`Papers.arxiv_2307_14546.grOldCos_eq_of_not_branchCut`](Papers/arxiv_2307_14546/ErrorAnalysis.lean): Prove the exact $(-1)^m$ sign-flip identities whenever $(b - p)^2 + (a + q)^2 > 0$ and neither $A - iB$ nor $C + iD$ lies on $(-\infty, 0)$. (The paper's improved ${}_0F_1$ formulas `sinIntegral_ofReal_eq_hypergeometric0F1` and `cosIntegral_ofReal_eq_hypergeometric0F1` avoid half-integer powers altogether and hold unconditionally for all $p, q, a, b \in \mathbb{R}$ and $m \in \mathbb{N}$.)

2. **Minor reference and parameter-label notes**:
   - In Section 6.2, Integral 3 (Eq. (6.3)) is referred to in prose as Gradshteyn and Ryzhik Eq. 3.931 2 (numbered Eq. 3.932 2 in the 8th edition).
   - In Section 6.3, the prose phrase "whether $p$ is real or complex" refers to the parameter $p'$ in Eq. (6.6).
