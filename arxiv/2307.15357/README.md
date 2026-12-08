# Inverting the General Order Sweep Map (`arXiv:2307.15357v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Ying Wang, Guoce Xin, and Yingrui Zhang, *"Inverting the General Order Sweep Map"* (`arXiv:2307.15357v2`, `1_OrderSweepGeneral.tex`), proved inside `namespace Papers.arxiv_2307_15357` strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Formalization Notes

None.

All compiled definitions, lemmas, propositions, corollaries, and theorems in
`1_OrderSweepGeneral.tex` (`arXiv:2307.15357v2`) hold as stated
under the paper's standing conventions (in particular, nonnegative starting ranks with $r_1 = 0$ in
Algorithm $\mathrm{HPath}^{\phi_k^{-1}}$ Step 1, and positive path diagrams of general Dyck paths
in Section 3).

## Source & Attribution

- **Title**: *Inverting the General Order Sweep Map*
- **Author(s)**: Ying Wang, Guoce Xin, Yingrui Zhang
- **Copyright**: Copyright © 2023 Ying Wang, Guoce Xin, Yingrui Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.15357 (`arXiv:2307.15357v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All 17 mathematical results (2 definitions, 7 lemmas, 3 propositions, 1 corollary, and 4 theorems) across the 19 numbered `\newtheorem` environments (which share one counter and include prose Remarks 10 and 17) in `1_OrderSweepGeneral.tex` (`arXiv:2307.15357v2`) are formalized with full proofs under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Section 1**: Path diagrams $T(P, R)$, signed row counts $c(j) = c^r(j) - c^b(j)$, Lemma 1, connected paths, Proposition 2, general Free/Dyck paths $\mathcal{F}_M$ and $\mathcal{D}_M$, minimal positive diagrams $T(P, R^{(0)})$, the classical sweep map $\mathrm{sweep}$ (Definition 3), the general Order sweep map $\mathrm{Osweep}^\phi$ (Definition 4), Theorem 5, and the horizontal-shift diagram $\mathrm{HIB}^{\phi_k}$.
- **Section 2**: Proposition 6, Corollary 7, Algorithm $\mathrm{HPath}^{\phi_k^{-1}}$, Lemma 8, Lemma 9, Lemma 11 (stability independence of $\phi_k^{-1}$), and Proposition 12.
- **Section 3**: Algorithm $\mathrm{VIB}$, Lemma 13, Lemma 14, Lemma 15, and proof of termination and balancedness of $\mathrm{VIB}(T(D, R^{(0)}))$.
- **Section 4**: Theorem 16, Algorithm $\mathrm{InvOSweep}$, stability of $\mathrm{VIB}(T(D, R^{(0)}))$, and proof of Theorem 5 establishing bijectivity of $\mathrm{Osweep}^\phi$ and $\mathrm{sweep}$ on $\mathcal{D}_M$.
- **Section 5**: Incomplete general Dyck paths $\mathcal{D}^o_B$, red-arrow insertion $\mathcal{A}$ and removal $\mathcal{A}^{-1}$, Theorems 18 and 19 establishing bijectivity of $\mathrm{sweep}$ and $\mathrm{Osweep}^\phi$ on $\mathcal{D}^o_B$, explicit inversion $\mathrm{InvOSweep}$, and non-vacuity checks from Figures 4 and 8.

## Module Structure

- [`Papers/arxiv_2307_15357/`](Papers/arxiv_2307_15357/): Root umbrella importing all submodules.
- [`Defs.lean`](Papers/arxiv_2307_15357/Defs.lean): Path diagrams, row counts, Lemma 1, Proposition 2, `sweep` (Definition 3), `osweep` (Definition 4), `hib`, and `minDiagram`.
- [`HPathStep2.lean`](Papers/arxiv_2307_15357/HPathStep2.lean): Subdiagrams, Step 2 trace invariants, Step 3 unlabeled shifts, and flow conservation.
- [`HPath.lean`](Papers/arxiv_2307_15357/HPath.lean): Lemmas 8, 9, and 11 for Algorithm $\mathrm{HPath}^{\phi_k^{-1}}$.
- [`BalancedDiagram.lean`](Papers/arxiv_2307_15357/BalancedDiagram.lean): Proposition 6, Corollary 7, full Algorithm $\mathrm{HPath}^{\phi_k^{-1}}$, and Proposition 12.
- [`VerticalShift.lean`](Papers/arxiv_2307_15357/VerticalShift.lean): Algorithm $\mathrm{VIB}$, Lemmas 13–15, and termination proof.
- [`Tightness.lean`](Papers/arxiv_2307_15357/Tightness.lean): Theorem 16, Algorithm $\mathrm{InvOSweep}$, Theorem 5, and Figure 4 witness.
- [`IncompleteDyck.lean`](Papers/arxiv_2307_15357/IncompleteDyck.lean): Incomplete Dyck paths $\mathcal{D}^o_B$, conjugation $\mathrm{Osweep}^{\phi'} \circ \mathcal{A} = \mathcal{A} \circ \mathrm{Osweep}^\phi$, Theorems 18 and 19, and Figure 8 witness.
- `## Formalization Notes`: Formalization notes (`None.`).
