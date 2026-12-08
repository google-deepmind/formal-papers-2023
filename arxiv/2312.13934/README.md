# Formalization of `arXiv:2312.13934v2`: *Hypercyclic shifts on lattice graphs*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Hypercyclic shifts on lattice graphs*
- **Author(s)**: Anton Baranov, Andrei Lishanskii, Dimitris Papathanasiou
- **Copyright**: Copyright © 2023 Anton Baranov, Andrei Lishanskii, Dimitris Papathanasiou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.13934 (`arXiv:2312.13934v2`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This repository contains a complete, `sorry`-free Lean 4 formalization of every formalizable theorem, proposition, example, and remark in `main.tex` (`arXiv:2312.13934v2`, dated `2023-12-21`, 1,102 compiled lines up to `\end{document}`). All proofs run strictly under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or unproven hypotheses, and all declarations live inside `namespace Papers.arxiv_2312_13934`.

Upstream carriers and dynamical criteria reused directly include `SequenceSpace.WeightedLp`, `C0DirectSum`, `lp`, `ZeroAtInftyContinuousMap`, `Digraph`, `Dynamics.IsHypercyclic`, `Dynamics.IsTopologicallyWeaklyMixing`, `Dynamics.IsTopologicallyMixing`, and `SchauderBasis.CoordSeqSpace`.

Note on zero-based indexing: Lean `Fin m` and `ℕ` indices start at `0`, corresponding to `1`-based indices `i ∈ {1, …, m}` and `j ∈ {1, 2, …}` in the preprint; in Section 4 (`\label{nxn}`, as in the paper's proof) and Section 6 Example 2, shifting `ℕ` by `1` maps `(1, 1)` to `(0, 0)` and `v₁` to `0` preserves the graph structure up to vertex relabeling.

## Module Map

| Module | Source Coverage | Key Results & Witnesses |
|:--- |:--- |:--- |
| `Papers/arxiv_2312_13934/` | Paper root | Exports all 16 modules in `Papers.arxiv_2312_13934` |
| `Defs.lean` | §1 | `WeightedLp`, `WeightedC0`, `chi`, `par`, `chiPow`, `parPow`, `backwardShiftFun`, `mkBackwardShiftCLMLp`, `mkBackwardShiftCLMC0` |
| `SubdigraphInheritance.lean` | §5 | `subdigraph_backwardShift_inheritance_{lp,c0}`, semiconjugacy and product-map criteria |
| `LatticeGraphs.lean` | §2 (`\label{rty}`, `\eqref{bdd}`) | `rootedStripDigraph` ($G_m$), `unrootedStripDigraph` ($\tilde{G}_m$), `rootedQuarterDigraph` ($G_\infty$), `unrootedHalfDigraph` ($\tilde{G}_\infty$), boundedness equivalences |
| `LatticeIterates.lean` | §3–5 (`\eqref{sib}`) | Explicit finite-sum formulas for $B^n$ and $B^n e_v$ across $G_m, \tilde{G}_m, G_\infty, \tilde{G}_\infty$ |
| `StripEngines.lean` | §3–4 (`\eqref{sonn}`–`\eqref{tve}`) | Combinatorial right inverses, binomial elimination, diagonal subsequence extraction |
| `StripHypercyclicity.lean` | §2–4 | `rootedStrip_hypercyclic_tfae_{lp,c0}`, `unrootedStrip_hypercyclic_tfae_{lp,c0}`, `chiPow`/`parPow` formulas, $G_2$/$\tilde{G}_2$ witnesses |
| `QuarterMixing.lean` | §4 (`\label{nxn}` Proof 1) | Exponential bound extraction, two-parameter eigenvector families, Godefroy–Shapiro criterion |
| `QuarterLattice.lean` | §4 (`\label{nxn}`, `\eqref{who}`) | `rootedQuarter_isTopologicallyMixing_{lp,c0}`, `rootedQuarter_not_isHypercyclic_{lp,c0}`, `rootedQuarter_sum_choose_div_norm_rpow_tendsto_atTop`, $(3/2)^{i+j}$ & $2^{i+j}$ witnesses |
| `QuarterVandermonde.lean` | §4 (`\label{nxn}` Proof 2) | `vandermondeDiagBasis`, `quarterRightInvSeq`, Hypercyclicity Criterion mixing proofs |
| `GeneralizedShifts.lean` | §5 (`[mp]` Cor. 2.8, Cor. 3.2) | `isHypercyclic_generalizedShift{Lp,C0}_tfae`, `isTopologicallyWeaklyMixing_generalizedShift{Lp,C0}_iff`, `isTopologicallyMixing_generalizedShift{Lp,C0}_iff` |
| `SalasShift.lean` | §5 (`[sal]`) | `unilateralNatDigraph`, `unilateralShift{Lp,C0}`, `salas_one_add_shift_isTopologicallyMixing_{lp,c0}` |
| `OneCoordinateShift.lean` | §2, §5 | `unrootedHalf_isTopologicallyMixing_of_fstCoord_{lp,c0}`, `rootedQuarter_isTopologicallyMixing_of_oneCoord_{lp,c0}`, `3^i` witnesses |
| `OneCoordinateRemarks.lean` | §5 Remark | `unrootedHalfFiberEquiv{Lp,C0}_shift_eq` ($D_{k+1} \to D_k$), `bilateralLatticeDiagEquiv{Lp,C0}_conj` ($\mathbb{Z} \times \mathbb{Z}$) |
| `LatticeExamples.lean` | §1, §6 (`Chi(v)=\emptyset`, Ex. 1–2, Remark) | Empty-`chi` obstacle, `bottleneckDigraph`, `cycleNatRolewicz_isTopologicallyMixing`, `schauderCoordSeq_conj_weightedShift` (on `SchauderBasis.CoordSeqSpace`) |
| `StepTwoShift.lean` | §6 Ex. 3 ($B_0(I+B_0)$) | `stepTwoNatDigraph`, `stepTwoNat_isTopologicallyMixing_{lp,c0}` ($\limsup < (1+\sqrt{5})/2$), `stepTwoNat_not_isHypercyclic_{lp,c0}`, $(3/2)^n$ & $\varphi^n$ witnesses |
| `RootedTreeShift.lean` | §1 (`[grpap]` Thm. 4.3) | `IsRootedDirectedTree`, `countable_of_isRootedDirectedTree`, `rootedTree_isHypercyclic_iff_isTopologicallyWeaklyMixing_and_tendsto`, `binaryTreeDigraph` witness |

## Verification

All modules compile cleanly in Lean 4 with zero `sorry`s, exporting every declaration in `namespace Papers.arxiv_2312_13934` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
