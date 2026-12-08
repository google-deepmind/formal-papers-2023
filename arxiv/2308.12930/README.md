# Explicit Generators for the Relation Module in the Example of Gruenberg--Linnell (`arXiv:2308.12930v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Wajid Mannan (W. H. Mannan), *Explicit generators for the relation module
in the example of Gruenberg--Linnell* (`arXiv:2308.12930v1`).

## Formalization Notes

None.

## Source & Attribution

* **Title:** Explicit generators for the relation module in the example of Gruenberg--Linnell
* **Author:** Wajid Mannan (W. H. Mannan)
* **Copyright:** Copyright © 2023 Wajid Mannan (retained by the author under the license below)
* **Source:** `arXiv:2308.12930v1` (<https://arxiv.org/abs/2308.12930>), published in
  *Mathematical Proceedings of the Cambridge Philosophical Society*, Vol. 161 (2016), Issue 02,
  pp. 199--202, DOI: `10.1017/S0305004116000189`
* **Source Paper License:** Creative Commons Attribution 4.0 International (CC BY 4.0) —
  <https://creativecommons.org/licenses/by/4.0/> (legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>)
* **Disclaimer of Warranties:** The source work is provided without warranties under Section 5
  of CC BY 4.0 (<https://creativecommons.org/licenses/by/4.0/legalcode>).
* **Modifications / Adaptation Notice:** These Lean 4 modules (`Papers/arxiv_2308_12930/` and
  `Papers/arxiv_2308_12930/*.lean`) together with `README.md` are an AI-generated
  formalization adapted from the source preprint, translating its definitions, lemmas, and theorems
  into machine-checked Lean 4 proofs. No endorsement by or affiliation with the original author or
  copyright holder is implied.

## Scope

All results in Sections 2 and 3 of `arXiv:2308.12930v1` are formalized in Lean with standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no `sorry`s and no additional
axioms:

* **Section 2 — Presentation, Group-Ring Identities, Lemma 2.1, and Theorem 2.2**:
  * The presentation $G = \langle a_i, b_i \mid [a_i, b_i], a_i^{r_i} \rangle$ and its canonical
    isomorphism with $\Asterisk_{i=1}^n (C_{r_i} \times \mathbb{Z})$.
  * Group-ring identities $(1 - a_i)\Sigma_i = 0$, $\Sigma_i^2 = \Sigma_i r_i$, and
    $(1 - a_i)\Gamma_i = \Sigma_i - r_i$ in $\mathbb{Z}[G]$.
  * The right $\mathbb{Z}[G]$-module structure on the relation module $M = N^{\mathrm{ab}}$ via
    conjugation $m \cdot g = [g^{-1} x g]$, the free-group and relation-module identities
    $D_i \Sigma_i = E_i(1 - b_i^{-1})$ and $E_i(1 - a_i) = 0$.
  * **Lemma 2.1:** $(E_i + D_i(1 - a_i))((1 - b_i^{-1})\Sigma_i + (\Sigma_i - r_i)\Gamma_i) =
    D_i r_i^2$.
  * **Theorem 2.2:** For pairwise coprime $r_1, \dots, r_n$, the $n + 1$ elements
    $X_i = E_i + D_i(1 - a_i)$ ($i = 1, \dots, n$) and $X_{n+1} = \sum_{i=1}^n D_i$ generate $M$
    as a right (and left) $\mathbb{Z}[G]$-module, together with explicit recovery coefficients.
* **Section 3 — Cohomologically 2-Dimensional 3-Complex $Y'$, Lemma 3.1, and Theorem 3.2**:
  * The presentation (Cayley) $2$-complex $Y$ of $G$, its fundamental group $\pi_1(Y, y_0) \simeq^*
    G$, its Euler characteristic $\chi(Y) = 1$, and the equivariant cellular chain complex
    $C_*(\widetilde Y; \mathbb{Z})$ of its universal cover.
  * Explicit cellular $2$-cycles $\alpha_1, \dots, \alpha_{n-1} \in \ker(\partial_2) \subseteq
    C_2(\widetilde Y; \mathbb{Z})$.
  * **Lemma 3.1:** For $n \ge 1$ and $r_i \ge 1$, the elements
    $\alpha_1, \dots, \alpha_{n-1}, \hat X_1, \dots, \hat X_{n+1}$ form a free
    $\mathbb{Z}[\pi_1(Y, y_0)]$-basis of $C_2(\widetilde Y; \mathbb{Z})$, giving an explicit
    direct-sum decomposition $C_2(\widetilde Y; \mathbb{Z}) \cong A \oplus X$.
  * **Theorem 3.2:** Attaching $n - 1$ $3$-cells to $Y$ along sphere maps representing
    $\alpha_1, \dots, \alpha_{n-1}$ yields a finite path-connected Hausdorff $3$-dimensional CW
    complex $Y'$ satisfying Wall's D2 condition (cohomologically $2$-dimensional:
    $H_3(\widetilde Y'; \mathbb{Z}) = 0$ and $H^3(Y'; M) = 0$ for every left
    $\mathbb{Z}[\pi_1(Y')]$-module $M$), with $\pi_1(Y', y'_0) \simeq^*
    \Asterisk_{i=1}^n (C_{r_i} \times \mathbb{Z})$ and CW Euler characteristic $\chi(Y') = 2 - n$.

## Section-to-Module Map

| Paper section (`relmodule.tex`) | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 2 (Eq. (1), Eq. (2)) | `Papers/arxiv_2308_12930/Group.lean` | `GLGroup`, `glGroupEquivFreeProd`, `sigma`, `gamma`, `one_sub_algA_mul_sigma`, `sigma_sq`, `one_sub_algA_mul_gamma` |
| Section 2 (Eq. (3), Lemma 2.1, Theorem 2.2) | `Papers/arxiv_2308_12930/RelationModule.lean` | `RelMod`, `genD`, `genE`, `genE_ne_zero`, `nontrivial_relMod`, `genD_rsmul_sigma`, `genE_rsmul_one_sub_algA`, `lemma_calc`, `genX`, `coeffD`, `genD_eq_sum_coeffD_rsmul_genX`, `span_genX_eq_top` |
| Section 3 (Lemma 3.1, Theorem 3.2) | `Papers/arxiv_2308_12930/D2Complex.lean` | `CayleyComplex`, `c2IsoFreeRelIdx`, `hatX`, `alphaCycle`, `alphaCycle_d_eq_zero`, `c2FactorIso`, `c2Basis_factor`, `D2ThreeComplex`, `isD2Complex_d2ThreeComplex`, `cwEulerChar_d2ThreeComplex`, `theorem_d2_three_complex`, `d2ThreeComplex_two_three_five_witness` |
| Umbrella export | `Papers/arxiv_2308_12930/` | Re-exports `Group`, `RelationModule`, `D2Complex` |
