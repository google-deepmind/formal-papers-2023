# The Prime-Counting Copeland–Erdős Constant (`arXiv:2309.13520v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *The prime-counting Copeland-Erd\H{o}s constant*
- **Author(s)**: John M. Campbell
- **Copyright**: Copyright © 2023 John M. Campbell (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.13520 (`arXiv:2309.13520v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview & Scope

This formalization covers all definitions, constructions, examples, and theorems of John M. Campbell,
*The prime-counting Copeland–Erdős constant* (`arXiv:2309.13520v1`), proved **under standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`):

- **Unconditional results**:
  - The prime-counting Copeland–Erdős (PCCE) sequence $a(n) = \pi(n)$, its base-$g$ concatenated
    constant $\mathrm{pcceConstantBase}(g) = 0.\pi(1)\pi(2)\ldots \in (0, 1)$ for $g \ge 2$, and the
    base-$10$ PCCE constant $\mathrm{pcceConstant} = 0.012233444455666677888899999910101111\ldots$
    with exact verification of its first $30$ decimal digits.
  - The fiber multiplicity identity $\#\{n \ge 1 : \pi(n) = m\} = p_{m+1} - p_m = g_m$ for all
    $m \ge 1$, together with the overlapping subword counting example
    $\mathrm{overlapCount}(\text{"131"}, \text{"713131051310131"}) = 4$.
  - The globally differentiable, strictly increasing piecewise-linear derivative interpolation
    $f : \mathbb{R} \to \mathbb{R}$ (`primeCountingInterp`) built from the kernels
    $h_\varepsilon^{(m)}$, $h_\delta^{(m)}$, and $h_{\mathrm{null}}^{(m)}$ on each prime interval
    $[p_m, p_{m+1}]$, satisfying $\lfloor f(x) \rfloor = \pi(\lfloor x \rfloor)$ for all $x \ge 0$
    and asymptotic logarithmic growth exponent $\eta(f) = 1$.
  - The Szüsz–Volkmann–Pollack–Vandehey normality criterion for Champernowne functions and its
    instantiations for $x \mapsto x$ and $x \mapsto \sqrt{x}$.
  - The Section 3 asymptotic analysis showing that the Riemann Hypothesis prime-gap bound
    $g_n = O(\sqrt{p_n}\log p_n)$ only constrains $\log f'(x) / \log x$ between limits $-1/2$
    and $0$, which is insufficient to establish the existence of $\eta(f')$.
- **Conditional main theorem**:
  - Under the explicit hypothesis of Cramér's prime-gap conjecture (`Nat.CramersConjecture`),
    $\eta(f') = 0$, $f$ is a Champernowne function, and $\mathrm{pcceConstantBase}(g)$ is normal
    in every integer base $g \ge 2$ (in particular, $\mathrm{pcceConstant}$ is normal in base
    $10$).

## Module Map

| Paper Section | Lean Module | Key Declarations (`Papers.arxiv_2309_13520`) |
|:--- |:--- |:--- |
| Sections 1–3 (definitions, first 30 digits, fibers, overlap example) | [Basic.lean](Papers/arxiv_2309_13520/Basic.lean) | `pcceSeq`, `pcceConstantBase`, `pcceConstant`, `digits_pcceConstantBase`, `pcceConstant_first_thirty_digits`, `pcceConstantBase_eq_concatSeq_floor_interp`, `ncard_fiber_pcceSeq_eq_gapSeq`, `overlapCount_szuszVolkmann_example` |
| Section 2 (piecewise-linear derivative kernels & smooth interpolation $f$) | [Interpolation.lean](Papers/arxiv_2309_13520/Interpolation.lean) | `primeSeq`, `gapSeq`, `q1Param`, `q2Param`, `hEps`, `r1Param`, `r2Param`, `hDelta`, `hNull`, `gapKernel`, `primeCountingInterp`, `differentiable_primeCountingInterp`, `strictMono_primeCountingInterp`, `floor_primeCountingInterp_eq_primeCounting` |
| Section 2 (Theorem 2, Examples 2–3) & Section 3 (RH limits) | [Normality.lean](Papers/arxiv_2309_13520/Normality.lean) | `cramerEps`, `cramerDelta`, `nestedLogBound`, `eventually_deriv_primeCountingInterp_nested_log_bounds`, `hasGrowthExponent_deriv_primeCountingInterp_zero`, `hasGrowthExponent_primeCountingInterp_one`, `primeCountingInterp_isChampernowneFunction`, `pcceConstantBase_isNormal_of_cramersConjecture`, `pcceConstant_isNormal_of_cramersConjecture`, `identity_isChampernowneFunction`, `sqrt_isChampernowneFunction`, `rhLowerLogRatio_tendsto_neg_half`, `rhUpperLogRatio_tendsto_zero` |
| Barrel export | [Papers/arxiv_2309_13520/](Papers/arxiv_2309_13520/) | Re-exports `Basic`, `Interpolation`, and `Normality` |
