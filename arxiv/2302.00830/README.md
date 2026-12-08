# A Note on Connectedness of Blaschke Products (`arXiv:2302.00830v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Yue Xin** and **Bingzhe Hou**, *"A note on connectedness of Blaschke
products"* (`arXiv:2302.00830v1`).

## Formalization Notes

The mathematical arguments and main results of Yue Xin and Bingzhe Hou, *"A note on connectedness of
Blaschke products"* (`arXiv:2302.00830v1`, `A_note_on_connectedness_of_Blaschke_products.tex`) hold
in full. Below we record two minor typographical slips in the Section 2 statement text where
vertex-$1$ or nonzero limit symbols appear in place of the boundary vertex $\xi \in
\partial\mathbb{D}$ or the limit $0$, together with their Lean 4 counterexamples and repaired
formulations.

### 1. Lemma 2.5 (`\label{genlu}`, lines 473–487 of `arXiv:2302.00830v1`)

- **Source text**: Lemma 2.5 introduces a sequence $\{z_n\}_{n=1}^\infty$ in a general strip cone
  $SC(\xi, \theta_0, T_1, T_2)$ ($\xi \in \partial\mathbb{D}$, $\theta_0 \in (0, \pi)$), writes in
  condition (1) (line 476) that "$|1 - z_n|$ non-increasingly tends to $1$, as $n \to \infty$", and
  concludes (lines 482–486) that there exist a positive integer $N$ and constants $0 < C_1 \le C_2 <
  1$ such that $C_1 \le \left|\frac{1 - z_{n+1}}{1 - z_n}\right| \le C_2$ for all $n \ge N$ and
  $\sum_{n=1}^\infty |1 - z_n| < \infty$.
- **Note**: The proof immediately reduces by rotation on line 489 to the case $\xi = 1$
  ($SC(1, \theta_0, T_1, T_2)$) and uses $\lim_{n \to \infty} (1 - z_n) = 0$ on line 513 (matching
  Definition 1.3(ii) on line 180, "$|\xi - z_n|$ non-increasingly tends to $0$"), whereas the
  displayed statement of Lemma 2.5 retains $1 - z_n$ in place of $\xi - z_n$ and writes the modulus
  limit as $1$ instead of $0$ (a recurring typographical slip in prose summaries on lines 575, 672,
  and 786).
- **Lean counterexample**: `Papers.arxiv_2302_00830.counterexample_lemma25_literal`
  (`Papers/arxiv_2302_00830/FineSubsequence.lean`) constructs $\xi = e^{i\pi/3} \in
  \partial\mathbb{D}$, $\theta_0 = \frac{\pi}{3} \in (0, \pi)$, $T_1 = -1$, $T_2 = 1$, and
  $z_n = \xi - 2^{-(n+2)}(1 + \xi) \in SC(\xi, \frac{\pi}{3}, -1, 1)$. This sequence satisfies
  **both** the literal condition $|1 - z_n| = \sqrt{1 + 3 \cdot 4^{-(n+2)}} \downarrow 1$ **and**
  the intended condition $|\xi - z_n| = \sqrt{3}\, 2^{-(n+2)} \downarrow 0$ together with
  $\frac{1}{3} \le \rho(z_n, z_{n+1}) \le \frac{1}{2} < 1$ for all $n$, yet
  $\left|\frac{1 - z_{n+1}}{1 - z_n}\right| \to 1$ and $\sum_{n=0}^\infty |1 - z_n| = \infty$. At
  $\xi = 1$, `Papers.arxiv_2302_00830.not_exists_literal_fine_at_one` likewise shows that
  $|1 - z_n| \to 1$ and $\sum_{n=0}^\infty |1 - z_n| < \infty$ cannot hold simultaneously.
- **Formalized statement**: `Papers.arxiv_2302_00830.exists_tail_norm_sub_div_bounds` proves Lemma
  2.5 for arbitrary $\xi \in \partial\mathbb{D}$ under $|\xi - z_n| \downarrow 0$, establishing
  $0 < C_1 \le \left|\frac{\xi - z_{n+1}}{\xi - z_n}\right| \le C_2 < 1$ for $n \ge N > 0$ and
  $\sum_{n=0}^\infty |\xi - z_n| < \infty$;
  `Papers.arxiv_2302_00830.exists_tail_norm_one_sub_div_bounds` provides the $\xi = 1$
  specialization.

### 2. Definition 2.6(2) (`\label{fine}`, line 549 of `arXiv:2302.00830v1`)

- **Source text**: In Definition 2.6 (`\label{fine}`, lines 545–565), condition (2) (line 549)
  states "$|\xi - z_n|$ non-increasingly tends to $\xi$, as $n \to \infty$", while condition (3)
  (line 558) requires $\sum_{n=1}^\infty |\xi - z_n| < \infty$.
- **Note**: Because $|\xi - z_n| \ge 0$ is real-valued and $\sum_{n=1}^\infty |\xi - z_n| <
  \infty$ forces $\lim_{n \to \infty} |\xi - z_n| = 0$ whereas $|\xi| = 1$, the symbol $\xi$ at the
  end of line 549 is a typographical slip for $0$ (compare Definition 1.3(ii) on line 180, which
  writes "$|\xi - z_n|$ non-increasingly tends to $0$").
- **Lean counterexample**: `Papers.arxiv_2302_00830.not_exists_literal_fine_limit`
  (`Papers/arxiv_2302_00830/FineSubsequence.lean`) proves that for every $\xi \in
  \partial\mathbb{D}$ ($|\xi| = 1$) and all strip-cone parameters $\theta, T_1, T_2$, no sequence in
  $SC(\xi, \theta, T_1, T_2)$ can satisfy both $(|\xi - z_n| : \mathbb{C}) \to \xi$ and
  $\sum_{n=0}^\infty |\xi - z_n| < \infty$ (with `not_exists_literal_fine_at_one` covering the
  real-limit specialization at $\xi = 1$).
- **Amended definition**: `Papers.arxiv_2302_00830.IsFineZeroSeq` (and
  `Papers.arxiv_2302_00830.MemFineStripConeClass` in `Papers/arxiv_2302_00830/Geometry.lean`)
  formalizes condition (2) with the intended limit $|\xi - z_n| \downarrow 0$, verified on the
  concrete infinite Blaschke product `exampleStripConeBlaschke` and produced for every $B \in
  \mathcal{H}_{SC}$ by Lemma 2.7 (`exists_fine_subseq`, `exists_fine_factor`).

## Source & Attribution

- **Title**: *A note on connectedness of Blaschke products*
- **Author(s)**: Yue Xin, Bingzhe Hou
- **Copyright**: Copyright © 2023 Yue Xin, Bingzhe Hou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.00830 (`arXiv:2302.00830v1`); arXiv `math.CV` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Summary and Scope

Let $H^\infty(\mathbb{D})$ denote the Banach algebra of bounded analytic functions on the open unit
disk $\mathbb{D} = B(0, 1) \subseteq \mathbb{C}$ under the supremum norm, and let
$\mathcal{F} \subseteq H^\infty(\mathbb{D})$ (`InnerFunctionSpace`) denote the space of inner
functions. Two inner functions $\varphi, \psi \in \mathcal{F}$ satisfy $\varphi \sim \psi$ if they
lie in the same path-component (`InSamePathComponent`) of $\mathcal{F}$ in the $H^\infty$ norm
topology.

Xin and Hou study the shift-connectedness relation $B \sim z B$ for infinite Blaschke products
whose zeros approach a boundary point $\xi \in \partial\mathbb{D}$ inside a *strip cone*
$SC(\xi, \theta, T_1, T_2)$ — the subset of $\mathbb{D}$ bounded by circular arcs $J_1, J_2$ at
angle $\theta \in (0, \pi)$ to the tangent at $\xi$, mapped analytically and bijectively by the
Cayley transform $\varphi_\xi(z) = \frac{\xi + z}{\xi - z}$ onto a parallel strip
$SL(\frac{\pi}{2} - \theta, c_1, c_2)$ in the open right half-plane. Denoting by $\mathcal{H}_{SC}$
(`MemStripConeBlaschkeClass`) the class of Blaschke products with a strip-cone zero sequence, the
paper establishes:

1. **Interpolating one-component factor theorem (`Theorem 2.9`)**: every $B \in \mathcal{H}_{SC}$
   admits an inner Blaschke factor that is simultaneously an interpolating Blaschke product and a
   one-component inner function
   (`exists_interpolating_oneComponent_factor_of_memStripConeBlaschkeClass`).
2. **Main Theorem**: for every $B \in \mathcal{H}_{SC}$, $B$ and $z B$ belong to the same
   path-component of $\mathcal{F}$ (`InSamePathComponent B (coordInner * B)`, formalized in
   `inSamePathComponent_coordInner_mul_of_memStripConeBlaschkeClass`).

All definitions, lemmas, propositions, and theorems of `arXiv:2302.00830v1`, together with the
supporting results of Carleson, Tse, Cima–Mortini, and Nestoridis cited in the text, are proved
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms
and zero open-conjecture hypotheses. Two minor typographical slips in the Section 2 statement text
(`Lemma 2.5` and `Definition 2.6(2)`) are documented with Lean counterexamples and repaired
formulations in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper Section / Result | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| §1 Carleson interpolation, closed Stolz domains, & one-component inner functions | `Papers/arxiv_2302_00830/Geometry.lean` | `InnerFunctionSpace`, `coordInner`, `blaschkeInner`, `InSamePathComponent`, `IsBlaschkeProductWithZeros`, `IsInterpolatingBlaschke`, `isInterpolatingBlaschke_blaschkeInner_iff`, `isUniformlySeparatedSeq_iff_isHInftyInterpolatingSeq`, `stolzDomain`, `innerSublevelSet`, `IsOneComponentInner` |
| §1 Strip cones (`Definition 1.1`), half-plane strips (`Definition 1.2`), Cayley bijection, & class $\mathcal{H}_{SC}$ (`Definition 1.3`) | `Papers/arxiv_2302_00830/Geometry.lean` | `cayleyAt`, `cayley`, `cayleyAtInv`, `stripConeArc`, `stripCone`, `stripLineIntercept`, `stripRegion`, `bijOn_cayleyAt_stripCone`, `differentiableOn_cayleyAt_stripCone`, `differentiableOn_cayleyAtInv_stripRegion`, `IsStripConeZeroSeq`, `MemStripConeBlaschkeClass`, `exampleFineZeroSeq`, `exampleStripConeBlaschke` |
| §1 Tse's Stolz-domain interpolation criterion | `Papers/arxiv_2302_00830/OneComponent.lean` | `isCarlesonSeq_of_stolzAngle_of_isWeaklySeparatedSeq`, `isCarlesonSeq_of_stolzDomain_of_isWeaklySeparatedSeq`, `isUniformlySeparatedSeq_iff_isWeaklySeparatedSeq_of_stolzAngle`, `isUniformlySeparatedSeq_iff_isWeaklySeparatedSeq_of_stolzDomain`, `isHInftyInterpolatingSeq_iff_isWeaklySeparatedSeq_of_stolzDomain` |
| §2 Path-component multiplication (`Lemma 2.1`) & fine class $\widetilde{\mathcal{H}}_{SC}$ (`Definition 2.6`) | `Papers/arxiv_2302_00830/Geometry.lean` | `inSamePathComponent_mul`, `inSamePathComponent_coordInner_mul_of_left`, `inSamePathComponent_coordInner_mul_of_hasInnerFactor`, `IsFineZeroSeq`, `MemFineStripConeClass` |
| §2 Subsequence band selection (`Lemmas 2.2–2.3`), ratio bounds (`Lemmas 2.4–2.5`), & fine factor extraction (`Lemma 2.7`) | `Papers/arxiv_2302_00830/FineSubsequence.lean` | `add_div_one_add_mul_mono`, `exists_subseq_pseudoHyperbolic_band`, `lemmaAbLowerBound`, `lemmaAbUpperBound`, `norm_one_sub_div_bounds`, `exists_tail_norm_sub_div_bounds`, `exists_fine_subseq`, `exists_fine_factor`, `counterexample_lemma25_literal`, `not_exists_literal_fine_limit`, `not_exists_literal_fine_at_one` |
| §2 Cima–Mortini one-component criterion (`Lemma 2.8`) & interpolating one-component factor (`Theorem 2.9`) | `Papers/arxiv_2302_00830/OneComponent.lean` | `isOneComponentInner_of_stolzAngle_of_separated`, `isOneComponentInner_of_stolzDomain_of_separated`, `exists_stolzAngle_tail_of_isFineZeroSeq`, `isWeaklySeparatedSeq_of_isFineZeroSeq`, `isUniformlySeparatedSeq_of_isFineZeroSeq`, `exists_interpolating_oneComponent_factor_of_memFineStripConeClass`, `exists_interpolating_oneComponent_factor_of_memStripConeBlaschkeClass` |
| §3 Nestoridis' Blaschke distance inequality (`Lemma 3.1`), Cayley zero-shift path, & vertex-$1$ `Proposition 3.2` | `Papers/arxiv_2302_00830/NestoridisPath.lean` | `norm_sub_normalizedBlaschkeFactor_le_nestoridis`, `norm_sub_blaschkeInner_le_nestoridis`, `cayleyInterpAt`, `cayleyInterp`, `cayleyInterpSeq`, `IsFineZeroSeqAtOne`, `prop1_arg_zero_ratio_tsum_le` |
| §3 Right-half-plane strip argument-series bounds (`Propositions 3.3 & 3.4` at vertex $1$) | `Papers/arxiv_2302_00830/PathConnectedness.lean` | `strip_convex_comb_arg_tsum_le`, `prop2_arg_cayley_sub_tsum_le`, `prop3_arg_one_sub_ratio_tsum_le` |
| §3 Extended-real `essSup` `Lemma 3.1`, general-vertex `Propositions 3.2–3.4`, & Proof of the Main Theorem | `Papers/arxiv_2302_00830/MainTheorem.lean` | `ennreal_norm_sub_blaschkeInner_le_nestoridis`, `fineVertex`, `cayleyZeroPath`, `prop1_of_memFineStripConeClass`, `prop2_of_memFineStripConeClass`, `prop3_of_memFineStripConeClass`, `exists_tail_blaschke_path_of_isFineZeroSeqAtOne`, `inSamePathComponent_coordInner_mul_of_memFineStripConeClass`, `inSamePathComponent_coordInner_mul_of_memStripConeBlaschkeClass`, `inSamePathComponent_coordInner_mul_exampleStripConeBlaschke` |
| Umbrella export | `Papers/arxiv_2302_00830/` | Re-exports all six modules above |
