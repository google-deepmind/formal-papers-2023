# Simultaneous Perturbed Minimization of a Convergent Sequence of Functions

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hristina Topalova and Nadia Zlateva, *"Simultaneous perturbed minimization of a convergent sequence of functions"* (`arXiv:2310.19749v1`, published as `DOI: 10.1080/02331934.2024.2386112`). All definitions, theorems, lemmata, and Section 1–4 examples are formalized without `sorry` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside namespace `Papers.arxiv_2310_19749`.

## Source & Attribution

- **Title**: *Simultaneous perturbed minimization of a convergent sequence of functions*
- **Author(s)**: Hristina Topalova, Nadia Zlateva
- **Copyright**: Copyright © 2023 Hristina Topalova, Nadia Zlateva (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.19749 (`arXiv:2310.19749v1`); DOI: https://doi.org/10.1080/02331934.2024.2386112; Published (math.OC, DOI 10.1080/02331934.2024.2386112)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

- **Main Theorem (Theorem 1.1, Section 1 & Section 4)**: For any complete metric space `X`, any perturbation space `P` on `X`, and any sequence of finitely proper, lower semicontinuous, real-bounded-below functionals `f n : X → EReal` converging to `fInf` under `ConvergesCond1` and `ConvergesCond2`, there exists a dense $G_\delta$ subset `U` of `P` such that for every `g ∈ U`, every `f n + g` and `fInf + g` attains a strong minimum (unique global minimum toward which all minimizing sequences converge) with `x n → xInf` and `f n (x n) → fInf xInf`.
- **Generic Strong-Minimum Perturbation Theorem (Theorem 3.2, Section 3)**: For any perturbation space `P` on a complete metric space `X` and any finitely proper, lower semicontinuous, real-bounded-below functional `f : X → EReal`, the full set of perturbations `g : P` for which `f + g` attains a strong minimum on `X` is itself a dense $G_\delta$ subset of `P` (`dense_isGδ_isStrongMinAt`).
- **Smooth & Lipschitz Corollaries (Section 1 & Section 3)**: Instantiated unconditionally on:
  - the Fréchet-smooth bounded Lipschitz Banach space $\mathcal{P}_1$ (`BoundedLipschitzFDerivFunction`) whenever `E` admits a Lipschitz bump function Fréchet differentiable away from `0` (in particular whenever `‖·‖` is Fréchet differentiable away from `0`);
  - the Gâteaux-smooth bounded Lipschitz Banach space $\mathcal{P}_1^G$ (`BoundedLipschitzGDerivFunction`) whenever `E` admits a Lipschitz bump function Gâteaux differentiable away from `0` (in particular whenever `‖·‖` is Gâteaux differentiable away from `0`);
  - the bounded Lipschitz Banach space $\mathcal{P}_2$ (`BoundedLipschitzFunction`) on any pseudometric space (`IsPerturbationSpace`).
- **Examples & Counterexample (Section 1)**: Proofs that uniform convergence implies `ConvergesCond1` and `ConvergesCond2`, that the indicator functions of `[0, 1 / (n + 1)]` converge to `{0}` in `(1.1)`–`(1.2)` without uniform convergence, and that the Rockafellar–Wets sequence `max (-1) (x / (n + 1)) → 0` satisfies `ConvergesCond1` while failing `ConvergesCond2`, `⨅ f n → ⨅ fInf`, and the simultaneous perturbed minimization conclusion.
- **Intended-Domain Witness**: Concrete non-convex double-well sequence on `EuclideanSpace ℝ (Fin 2)` whose limiting minimum set is the unit circle (hence not a strong minimum prior to perturbation), verifying the hypotheses and smooth conclusion jointly.

## Section-to-Module Mapping

| Source section (`main.tex`) | Lean module | Key declarations |
|:--- |:--- |:--- |
| Section 1 (`(1.1)`, `(1.2)`, $f_\varepsilon$), Section 2 ($\Omega_f(\varepsilon)$), Section 3 (`(3.3)`) | `Papers/arxiv_2310_19749/Defs.lean` | `closedBallInf`, `epsMinimaSet`, `ConvergesCond1`, `ConvergesCond2`, `epsMinimaSet_add_subset` |
| Section 2 (Lemmas 2.1–2.5, `(2.11)`) & Section 3 (Theorem 3.2 proof) | `Papers/arxiv_2310_19749/Lemmata.lean` | `iInf_closedBallInf`, `infDist_epsMinimaSet_le_of_mem_closedBallInf`, `tendsto_iInf_of_convergesCond`, `eventually_infDist_epsMinimaSet_le`, `tendsto_ediam_epsMinimaSet_of_isStrongMinAt`, `exists_isStrongMinAt_of_tendsto_ediam_epsMinimaSet`, `tendsto_strongMin_of_convergesCond`, `ConvergesCond2.add_real_of_uniformContinuous` |
| Section 3 (Definition 3.1, Theorem 3.2, $\mathcal{P}_2$) | `Papers/arxiv_2310_19749/PerturbationSpace.lean` | `IsPerturbationSpace`, `dense_isGδ_isStrongMinAt`, `exists_norm_le_isStrongMinAt`, `BoundedLipschitzFunction`, `BoundedLipschitzFunction.isPerturbationSpace` |
| Section 1 (Fréchet-smooth corollary) & Section 3 ($\mathcal{P}_1$) | `Papers/arxiv_2310_19749/SmoothPerturbationSpace.lean` | `BoundedLipschitzFDerivFunction`, `iSup_norm_fderiv_eq_lipschitzSeminorm`, `isPerturbationSpace_of_bump`, `isPerturbationSpace` |
| Section 3 ($\mathcal{P}_1^G$) | `Papers/arxiv_2310_19749/GateauxPerturbationSpace.lean` | `BoundedLipschitzGDerivFunction`, `iSup_norm_gateauxDeriv_eq_lipschitzSeminorm`, `isPerturbationSpace_of_bump`, `isPerturbationSpace` |
| Section 1 (Theorem 1.1, smooth corollary, examples) & Section 4 | `Papers/arxiv_2310_19749/Main.lean` | `dense_isGδ_tendsto_strongMin`, `exists_fderiv_lt_tendsto_strongMin`, `indicatorEReal`, `convergesCond2_indicatorIcc`, `not_thm_minconv_rockafellarWets`, `exists_fderiv_lt_tendsto_strongMin_doubleWell` |
| Paper umbrella export | `Papers/arxiv_2310_19749/` | Re-exports all six paper modules |
