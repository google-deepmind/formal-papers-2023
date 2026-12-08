# A Global Accuracy Characterisation of Trust

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Giacomo Molinari, *"A global accuracy characterisation of trust"* (`arXiv:2304.11166v1`).

## Formalization Notes

The notes below record three mathematical discrepancies identified while formalizing `globalAccTrust.tex` (`arXiv:2304.11166v1`), together with compiling finite-world counterexamples in [`Errata.lean`](Papers/arxiv_2304_11166/Errata.lean) and amended statements in [`Defs.lean`](Papers/arxiv_2304_11166/Defs.lean) and [`LocalAccuracy.lean`](Papers/arxiv_2304_11166/LocalAccuracy.lean).

### 1. Typographical Right-Hand Side in Local Strict Propriety (`globalAccTrust.tex:199`)

- **Compiled source statement**: `globalAccTrust.tex:196-201` defines a local inaccuracy measure $I_X : \mathcal{P} \times \mathcal{W} \to \mathbb{R}$ to be strictly proper iff for every coherent prevision $p$ and every prevision $q$,
  $$p(I_X(p, \cdot)) \leq q(I_X(q, \cdot)),$$
  with equality iff $p(X) = q(X)$.
- **Note**: Comparing $p$'s expected inaccuracy under $p$ against $q$'s expected inaccuracy under $q$ (rather than $p$'s expected inaccuracy $p(I_X(q, \cdot))$ under $q$, as in Dorst et al., *Philosophical Perspectives* 35(1):99–150, 2021) is inconsistent whenever $|\mathcal{W}| \geq 2$ and $X$ is non-constant: taking two coherent previsions $p_1, p_2$ with $p_1(X) \neq p_2(X)$ forces both $p_1(I_X(p_1, \cdot)) < p_2(I_X(p_2, \cdot))$ and $p_2(I_X(p_2, \cdot)) < p_1(I_X(p_1, \cdot))$. Consequently, the universal quantification over strictly proper local scores in Theorem 1 (`globalAccTrust.tex:206-212`) holds vacuously even when $\pi$ does not totally trust $P$ with respect to $X$.
- **Counterexample and formalization**:
  - Counterexample (`Errata.lean`): `not_exists_isLiteralLocallyStrictlyProper_bool` and `exists_vacuous_literal_local_accuracy_bool` on `W = Bool` with $X(\text{true}) = 1, X(\text{false}) = 0$, $\pi = \delta_{\text{false}}$, and $P_{\text{false}} = P_{\text{true}} = \delta_{\text{true}}$.
  - Amended definition (`Defs.lean`): `IsLocallyStrictlyProper` uses $p(I_X(p, \cdot)) \leq p(I_X(q, \cdot))$.

### 2. Omission of Lower-Threshold Condition in Local Total Trust (`globalAccTrust.tex:162-164`, `206-212`)

- **Compiled source statement**: `globalAccTrust.tex:160-167` defines local Total Trust of $\pi$ in $P$ with respect to $X$ solely by the upper-threshold inequality
  $$\pi(X \mid [P(X) \geq t]) \geq t$$
  for all $t \in \mathbb{R}$ where $\pi([P(X) \geq t]) \neq 0$, and Theorem 1 (`globalAccTrust.tex:206-212`) asserts that this holds iff $\pi(I_X(P, \cdot)) \leq \pi(I_X(\pi, \cdot))$ for every strictly proper local inaccuracy score $I_X$.
- **Note**: For a fixed gamble $X$ (as opposed to global Total Trust quantified over all gambles $X$ and $-X$), the one-sided upper-threshold condition does not imply the symmetric lower-threshold condition $\pi(X \mid [P(X) \leq t]) \leq t$ from Dorst et al. (2021), and fails the backward implication of Theorem 1 for the quadratic (Brier) local score $I_X(q, w) = (q(X) - X(w))^2$.
- **Counterexample and formalization**:
  - Counterexample (`Errata.lean`): `exists_oneSidedTotallyTrustsWRT_not_accuracy_bool` on `W = Bool` with $X(\text{false}) = 1, X(\text{true}) = 0$, $\pi = \delta_{\text{false}}$, $P_{\text{false}} = \delta_{\text{true}}$, and $P_{\text{true}} = \delta_{\text{false}}$. Here `OneSidedTotallyTrustsWRT π P X` holds, yet $\pi(I_X(P, \cdot)) = 1 > 0 = \pi(I_X(\pi, \cdot))$ for `brierLocalScore X`.
  - Amended definition (`Defs.lean`): `TotallyTrustsWRT` includes both upper-threshold (`expertGeEvent`) and lower-threshold (`expertLeEvent`) inequalities, while `totallyTrusts_iff_zero` (`LocalAccuracy.lean`) and `totallyTrusts_iff_forall_oneSided` (`Errata.lean`) prove that globally over all $X$, `TotallyTrusts π P` remains equivalent both to the one-sided condition `∀ X, OneSidedTotallyTrustsWRT π P X` and to the single zero-threshold condition $\pi(X \mid [P(X) \geq 0]) \geq 0$.

### 3. Omission of $X$-Extensionality in Theorem 1 (`globalAccTrust.tex:190-191`, `206-212`)

- **Compiled source statement**: `globalAccTrust.tex:190-191` defines a local inaccuracy measure relative to $X$ as an arbitrary function $I_X : \mathcal{P} \times \mathcal{W} \to \mathbb{R}$ without requiring $I_X(q, w)$ to depend on $q$ solely through the forecast $q(X)$ of $X$.
- **Note**: On a 3-world space $\mathcal{W} = \{0, 1, 2\}$, two coherent previsions $p, q$ can agree on $X$ ($p(X) = q(X) = \frac{1}{2}$) while differing as previsions. Without $X$-extensionality ($p(X) = q(X) \implies I_X(p, w) = I_X(q, w)$), adding the zero-$P_2$-mean perturbation $(X(w) - \frac{1}{2}) \cdot \mathbf{1}_{q = P_2}$ to the threshold-Brier score `thresholdBrierScore X (1 / 2) 1` yields a locally strictly proper score $I_X$ under which $\pi$ totally trusts $P$ with respect to $X$ ($P_w(X) = \pi(X) = \frac{1}{2}$ for all $w$) while $\pi(I_X(P, \cdot)) = \frac{1}{2} > \frac{1}{4} = \pi(I_X(\pi, \cdot))$.
- **Counterexample and formalization**:
  - Counterexample (`Errata.lean`): `exists_totallyTrustsWRT_not_nonExtensional_accuracy_fin3` on `W = Fin 3` with $X = (0, 1/2, 1)$, $\pi = \frac{1}{2}\delta_0 + \frac{1}{2}\delta_2$, $P_0 = \frac{1}{4}\delta_0 + \frac{1}{2}\delta_1 + \frac{1}{4}\delta_2$, $P_1 = \pi$, and $P_2 = \frac{1}{6}\delta_0 + \frac{2}{3}\delta_1 + \frac{1}{6}\delta_2$.
  - Amended statement (`LocalAccuracy.lean`): `IsXExtensional` is included as a hypothesis on $I_X$ in `local_accuracy_characterisation` (Theorem 1).

## Source & Attribution

- **Title**: *A global accuracy characterisation of trust*
- **Author(s)**: Giacomo Molinari
- **Copyright**: Copyright © 2023 Giacomo Molinari (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11166 (`arXiv:2304.11166v1`); arXiv cs.GT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, propositions, and theorems in `globalAccTrust.tex` (`arXiv:2304.11166v1`) are formalized in `namespace Papers.arxiv_2304_11166`, including Konek's strict propriety property (`globalAccTrust.tex:256`) and non-degenerate finite-world joint-hypothesis witnesses.

Three statement discrepancies in Section 2 of `arXiv:2304.11166v1`—a typographical right-hand side in the definition of local strict propriety (`globalAccTrust.tex:199`), the omission of the symmetric lower-threshold inequality in local Total Trust (`globalAccTrust.tex:162-164`), and the omission of `X`-extensionality in Theorem 1 (`globalAccTrust.tex:190-191`, `206-212`)—are documented with compiling finite-world counterexamples in `## Formalization Notes` and `Papers/arxiv-2304.11166/Errata.lean`, and repaired in `Defs.lean` and `LocalAccuracy.lean` following Dorst et al. (2021).

## Module Map

- [`Papers/arxiv_2304_11166/`](Papers/arxiv_2304_11166/): Top-level module exporting all formalization files.
- [`Papers/arxiv-2304.11166/Defs.lean`](Papers/arxiv_2304_11166/Defs.lean): Finite-world gambles `W → ℝ`, coherent previsions `IsCoherentPrevision` via `PMF W`, conditional previsions `condPrevision`, local and global Total Trust (`TotallyTrustsWRT`, `TotallyTrusts`), local and global strict propriety (`IsLocallyStrictlyProper`, `IsGloballyStrictlyProper`), desirable gamble sets (`desirableSet`, `worldDesirableSet`), error sets (`typeOneErrorSet`, `typeTwoErrorSet`), Konek's global inaccuracy score (`globalInaccuracy`, `IsGlobalInaccuracyMeasure`), Almost Everywhere Trust (`AlmostEverywhereTrusts`), and the canonical Gaussian product witness `stdGaussianProductMeasure`.
- [`Papers/arxiv-2304.11166/LocalAccuracy.lean`](Papers/arxiv_2304_11166/LocalAccuracy.lean): Zero-threshold equivalence (`totallyTrusts_iff_zero`), `X`-extensionality (`IsXExtensional`), Brier and threshold-perturbed local scores (`brierLocalScore`, `thresholdBrierScore`), and Theorem 1 (`local_accuracy_characterisation`).
- [`Papers/arxiv-2304.11166/AlmostEverywhereTrust.lean`](Papers/arxiv_2304_11166/AlmostEverywhereTrust.lean): Open violation-set construction avoiding expert zero-hyperplanes (`open_violation_set_exists`, Lemma 1) and equivalence between Total Trust and Almost Everywhere Trust (`totallyTrusts_iff_almostEverywhereTrusts`, Proposition 1).
- [`Papers/arxiv-2304.11166/GlobalAccuracy.lean`](Papers/arxiv_2304_11166/GlobalAccuracy.lean): Joint non-vacuity of `stdGaussianProductMeasure` (`isGlobalInaccuracyMeasure_stdGaussianProduct`), set-partition integral decomposition of expected global inaccuracy differences (`expected_globalInaccuracy_diff_eq`), symmetric Gaussian-base measure concentration (`exists_globalInaccuracyMeasure_concentrated`), and Proposition 2 (`global_accuracy_characterisation`).
- [`Papers/arxiv-2304.11166/GlobalPropriety.lean`](Papers/arxiv_2304_11166/GlobalPropriety.lean): Strict propriety of Konek's global inaccuracy score (`isGloballyStrictlyProper_globalInaccuracy`), exact equivalence of coordinate integrability with finite global inaccuracy integrals (`integrable_coord_iff_globalInaccuracy_integrable`), and non-degenerate joint-hypothesis witnesses (`exists_nondegenerate_totallyTrusts_witness`, `exists_nondegenerate_not_totallyTrusts_witness`).
- [`Papers/arxiv-2304.11166/Errata.lean`](Papers/arxiv_2304_11166/Errata.lean): Compiling finite-world counterexamples for the three Section 2 statement discrepancies, together with `totallyTrusts_iff_forall_oneSided` showing global Total Trust is unaffected by Note 2.

## Main Results

| Source Item (`globalAccTrust.tex`) | Lean Declaration (`Papers.arxiv_2304_11166`) |
|:--- |:--- |
| Zero-threshold Total Trust (`globalAccTrust.tex:174-184`) | `totallyTrusts_iff_zero` |
| Theorem 1 (`globalAccTrust.tex:206-212`) | `local_accuracy_characterisation` |
| Konek's strict propriety (`globalAccTrust.tex:252-258`) | `isGloballyStrictlyProper_globalInaccuracy` |
| Lemma 1 (`globalAccTrust.tex:276-328`) | `open_violation_set_exists` |
| Proposition 1 (`globalAccTrust.tex:331-339`) | `totallyTrusts_iff_almostEverywhereTrusts` |
| Decomposition identity (`globalAccTrust.tex:411-414`) | `expected_globalInaccuracy_diff_eq` |
| Proposition 2 (`globalAccTrust.tex:342-349`) | `global_accuracy_characterisation` |
| Eq. (22) (`globalAccTrust.tex:345-347`) | `global_accuracy_characterisation` |
