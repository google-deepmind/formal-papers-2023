# Gaussian inequality (`arXiv:2304.03395`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Gaussian inequality*
- **Author(s)**: Tewodros Amdeberhan, David Callan
- **Copyright**: Copyright © 2023 Tewodros Amdeberhan, David Callan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.03395 (`arXiv:2304.03395v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of the mathematical
definitions, lemmas, theorems, examples, and open-conjecture formulations in Sections 1–4 of
Tewodros Amdeberhan and David Callan, *Gaussian inequality* (`arXiv:2304.03395`,
`main.tex`, lines 1–332). All results are proved in Lean with
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Open conjectures**: Bergeron's $q$-Foulkes positivity conjecture, Zanello's unimodal
  strengthening, the general $\beta$-conjecture, and the Amdeberhan–Callan product conjecture are
  formalized as `Prop` predicates (`QAnalogue.BergeronGaussianConjecture`,
  `QAnalogue.ZanelloGaussianUnimodalConjecture`, `QAnalogue.BetaGaussianConjecture`,
  `QAnalogue.AmdeberhanCallanProductConjecture`), rather than assumed as axioms. Unconditional
  palindromicity, the implication from Zanello's conjecture to Bergeron's conjecture, the boundary
  cases $\beta = 1$ and $k = 0$, the complete resolution of the $\beta = 2$ conjecture (both for
  $q = 1$ and general $q$), and the rational reciprocal-difference equivalence for the product
  conjecture are proved in Lean with standard Lean axioms.

## Module Structure

- [`Papers/arxiv_2304_03395/`](Papers/arxiv_2304_03395/): top-level umbrella module
  re-exporting all three paper modules.
- [`Papers/arxiv_2304_03395/IntroAndBetaTwoNat.lean`](Papers/arxiv_2304_03395/IntroAndBetaTwoNat.lean):
  - *Section 1 (`main.tex`, lines 62–131)*: rational-function product and quotient forms of
    $[n]!_q$ and $\binom{n}{k}_q$ in $\mathbb{Q}(X)$; coefficient nonnegativity, formal-degree
    palindromicity, and Sylvester unimodality; combinatorial generating functions via binary-word
    inversions (`QAnalogue.BitWord`) and area above North–East lattice paths in an $a \times d$
    box (`BoxLatticePath`); coefficientwise polynomial inequality (`CoeffLe`); $q$-Chu–Vandermonde
    convolution in both polynomial and unbounded Laurent forms; and the diagonal square
    reformulation of Bergeron's conjecture.
  - *Section 2 (`main.tex`, lines 132–199)*: integer-lower-index ordinary binomials `chooseInt`,
    the $i = 1$ difference identity, the difference coefficients `coeffC` ($c_k(i)$) and their
    $8 \times 8$ triangular table, Chu–Vandermonde and Wilf–Zeilberger certificate proofs for
    $\binom{3a + 2i}{a}$ and $\binom{3a + i}{a + i}$, both positivity decompositions of $c_k(i)$,
    and the ordinary binomial inequalities $\binom{3a + 2i}{a} \le \binom{3a + i}{a + i}$ and
    (for $a, i \ge 1$) $\binom{3a + 2i}{a} < \binom{3a + i}{a + i}$.
- [`Papers/arxiv_2304_03395/QBetaTwo.lean`](Papers/arxiv_2304_03395/QBetaTwo.lean):
  - *Section 3 (`main.tex`, lines 200–273)*: shifted $q$-Chu–Vandermonde expansion of
    $\binom{3a + 2i}{a}_q$; rational-function Wilf–Zeilberger pair `(wzQF, wzQG)` and expansion of
    $\binom{3a + i}{a + i}_q$ in both $\mathbb{Z}[X]$ and Laurent series; cascading $q$-Pascal
    identity for $\binom{i + k}{2k}_q$; binary-word proof of
    $\binom{i}{i - k}_q \le_{\mathrm{coeff}} \binom{i + k}{i - k}_q$; and the main $\beta = 2$
    Gaussian positivity theorem proving `QAnalogue.BetaGaussianConjectureAt 2` together with
    palindromicity and the strict witness at $(a, b) = (1, 2)$.
- [`Papers/arxiv_2304_03395/FinalRemarks.lean`](Papers/arxiv_2304_03395/FinalRemarks.lean):
  - *Section 4 (`main.tex`, lines 274–332)*: rational-function cancellation identity equating the
    two forms of `QAnalogue.AmdeberhanCallanProductConjecture` (`coeffLe_product_iff_ratFunc`,
    `amdeberhanCallanProductConjecture_iff_ratFunc`) with a strict positive witness at
    $(k, a, b) = (1, 1, 2)$; telescoping partial-fraction expansion of
    $\binom{a + k}{k}_q^{-1} - \binom{b + k}{k}_q^{-1}$ and explicit $k = 1, 2, 3$ examples; and
    the algebraic proof of $\binom{n}{k - 1}_X \le_{\mathrm{coeff}} \binom{n}{k}_X$ for
    $0 \le 2 k \le n$ via Euclidean division by $1 - X^k$, palindromicity of the quotient
    polynomial, and Sylvester unimodality.
- Supporting reusable infrastructure
  (`PaperLib.Combinatorics.Enumerative.GaussianBinomial.{Basic,Unimodality}`):
  integer-lower-index Gaussian $q$-binomials, $q$-Chu–Vandermonde convolution, the binary-word
  inversion model, Proctor's $\mathfrak{sl}_2(\mathbb{Q})$ proof of Sylvester's unimodality theorem,
  and canonical conjecture predicates.

## Formalization Notes

None. See [Formalization Notes](#formalization-notes).

All mathematical statements and proof steps in `main.tex`
(Tewodros Amdeberhan and David Callan, *Gaussian inequality*, `arXiv:2304.03395`, lines 1–332)
hold as stated. Routine formalization conventions (such as vanishing of binomial coefficients at
negative lower indices, e.g., $a - 1$ when $a = 0$ and $2k - 1$ when $k = 0$, and the omitted
subscript $q$ on $\binom{i + k - 1}{2k - 1}$ in Section 3) are purely notational and are handled
directly in the formalization.
