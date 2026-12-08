# Part 1 of Martin’s Conjecture for Order-Preserving and Measure-Preserving Functions

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source: Patrick Lutz and Benjamin Siskind, *Part 1 of Martin’s Conjecture for order-preserving and measure-preserving functions*, `arXiv:2305.19646`, *Journal of the American Mathematical Society* (2024), DOI: `10.1090/jams/1046`.

None.

*(Minor typographical notations in `main.tex` that do not affect the mathematical content—specifically `$n > 1$` in the formal game rule at line 1225 where the informal description at lines 1204–1212 specifies every turn after turn $0$, i.e. $n \ge 1$; and the subscript `$f(x_1) \le_X f(x_2)$` at line 1306 in the definition of Borel reducibility between quasi-orders $\le_X$ on $X$ and $\le_Y$ on $Y$ where `$f(x_1) \le_Y f(x_2)$` is intended—are formalized with their intended mathematical meaning in `BabySolecki.lean` and `BorelQuasiOrders.lean`.)*

## Source & Attribution

- **Title**: *Part 1 of Martin’s Conjecture for order-preserving and measure-preserving functions*
- **Author(s)**: Patrick Lutz, Benjamin Siskind
- **Copyright**: Copyright © 2024 Patrick Lutz, Benjamin Siskind (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.19646 (`arXiv:2305.19646v3`); DOI: https://doi.org/10.1090/jams/1046; Journal of the American Mathematical Society
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope and Foundational Assumptions

All declarations in `Papers/arxiv_2305_19646/` live inside `namespace Papers.arxiv_2305_19646`, live under `Papers/arxiv_2305_19646/`, and are verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms and zero megatheorems.

Because Lean 4's classical foundation includes the Axiom of Choice (under which full Determinacy `AD` for arbitrary subsets of $2^\omega$ is inconsistent), the formalization treats determinacy and uniformization hypotheses explicitly and non-vacuously:

- **Unconditional results (under standard Lean axioms)**: every $\mathrm{ZFC}$ theorem (including Theorem 4.3 on 4-element perfect-set coding, Corollary 4.5, Spector's Exact Pair Theorem, Lemma 6.7, Theorem 6.8, Sacks's Embedding Theorem 6.9, and Theorem 6.10) and every **Borel** theorem proved in $\mathrm{ZF}$ (including Martin's Pointed Perfect Tree Theorem and Cone Theorem for Borel sets, Theorem 4.6 / Remark 4.7 for Borel order-preserving functions, the Baby Solecki Dichotomy Theorem 4.10, Kihara's proof of Part 1 of Martin's Conjecture for Borel order-preserving functions Theorem 4.11, and the non-universality of Turing reducibility among locally countable Borel quasi-orders Theorem 4.15 & Corollary 4.16) are proved unconditionally under standard Lean axioms using Martin's Borel Determinacy (`Descriptive.borel_determinacy`).
- **Results stated in $\mathrm{ZF} + \mathrm{AD}$, $\mathrm{ZF} + \mathrm{AD} + \mathrm{DC}_{\mathbb{R}}$, and $\mathrm{ZF} + \mathrm{AD} + \mathrm{Unif}_{\mathbb{R}}$**: every such result in Sections 2–6 is proved in exact local-determinacy form (hypothesizing `Descriptive.IsDetermined` of the specific game payoffs constructed in the proof) and specialized to all **projective** (and Borel) functions and sets under explicit `Descriptive.ProjectiveDeterminacy` and (where the paper uses $\mathrm{Unif}_{\mathbb{R}}$) `Descriptive.ProjectiveUniformization` binders. Ultrafilter results in Section 5 are stated for relative ultrafilters on definable Boolean algebras (`BorelDegSets` unconditionally; `ProjectiveDegSets` under `Descriptive.ProjectiveDeterminacy`), avoiding vacuity under Choice.
- **Background citations not proved in the paper**: background literature theorems merely quoted in prose without proof in `main.tex` (Slaman–Steel on regressive / Borel Part 2 / arithmetic order-preserving counterexample, Steel–Slaman–Steel on uniformly invariant functions, Groszek–Slaman Lemma 2.2, the full Solecki dichotomy, and Kunen's theorem on $\kappa < \Theta$) are not axiomatized; where a paper remark consumes one as a hypothesis (e.g., the Remark at Section 6.3 deriving an ideal-valued counterexample from an arithmetic order-preserving counterexample), that hypothesis is passed explicitly.

## Module Map

- `Papers/arxiv_2305_19646/` — Umbrella module re-exporting all 14 modules below.
- `Papers/arxiv_2305_19646/Defs.lean` — Cantor space `ℕ → Bool`, total Turing degrees `TotalTuringDegree`, Turing and arithmetic reducibility, joins, Turing jump, cones, cofinality, Martin order, and classes of Turing-invariant functions (§1.1–1.3, Proposition on measure-preserving functions and the Martin order).
- `Papers/arxiv_2305_19646/OracleHelpers.lean` — Oracle computability on subsets of $2^\omega$, partial continuity to relative computability, pointed perfect trees (`Descriptive.Tree.IsSacksTree`), and Borel/projective complexity of Turing reducibility and cones.
- `Papers/arxiv_2305_19646/PointedTrees.lean` — Cone subtrees, Proposition on pointed perfect trees representing cones (§1.4), Lemmas 2.1, 2.2, and 2.7 (Tree Thinning), Martin's Pointed Perfect Tree Theorem (Theorem 2.3), and Martin's Cone Theorem (Theorem 1.1).
- `Papers/arxiv_2305_19646/Framework.lean` — Corollary 2.4, Computable Uniformization (Lemma 2.5), Corollary 2.6, Martin's Theorem for regressive measure-preserving functions (Theorem 2.8), Church–Kleene $\omega_1^x$ (Example 2.9), Proposition 2.10, and Lemma 2.11 (§2.2–2.3).
- `Papers/arxiv_2305_19646/MeasurePreserving.lean` — Moduli, Lemma 3.3, Theorem 3.4, modulus sequences, Lemma 3.6, ordinal invariant `modulusOrd`, Theorem 3.7 (Part 1 for measure-preserving functions), Theorem 3.8 (application to Part 2), and Theorem 4.8 (Part 1 for projective order-preserving functions via measure-preserving functions) (§3, §4.2).
- `Papers/arxiv_2305_19646/PerfectSetCoding.lean` — Eventually constant elements, Theorem 4.3 (4-element coding on perfect sets), and Corollary 4.5 for countably directed sets (§4.1).
- `Papers/arxiv_2305_19646/BabySolecki.lean` — $\sigma$-continuity, continuous reducibility $\le_c$, unfolded perfect-set game, and the Baby Solecki Dichotomy (Theorem 4.10) (§4.3).
- `Papers/arxiv_2305_19646/BorelQuasiOrders.lean` — Theorem 4.6 and Remark 4.7 (order-preserving implies constant on a cone or measure-preserving), locally countable Borel quasi-orders, $\le_T^*$, Theorem 4.15 ($\le_T^* \not\le_B \le_T$), and Corollary 4.16 ($\le_T$ is not universal) (§4.2, §4.4).
- `Papers/arxiv_2305_19646/KiharaBorelOP.lean` — Kihara's proof of Part 1 of Martin's Conjecture for Borel order-preserving functions unconditionally (Theorem 4.11, Remark 4.12) and for projective order-preserving functions under `ProjectiveDeterminacy` (§4.3).
- `Papers/arxiv_2305_19646/LebesgueBaire.lean` — Fair-coin product measure on $2^\omega$, Kolmogorov's zero-one laws for Lebesgue measure and Baire category (Theorem 5.14), regularity of projective sets from `ProjectiveDeterminacy` via Banach–Mazur and Mycielski–Świerczkowski covering games (Theorem 5.15), the Lebesgue and Baire relative ultrafilters $U_L$ and $U_B$ (Proposition 5.16), Lemma 5.17, and Corollary 5.18 (§5.3).
- `Papers/arxiv_2305_19646/Ultrafilters.lean` — Martin measure $U_M$ (Theorem 5.2), pushforwards (Lemma 5.6, Proposition 5.7), Rudin–Keisler order and Theorem 5.12 (equivalence of Part 1 of Martin's Conjecture with Rudin–Keisler minimality of $U_M$), Theorems 5.19 and 5.20 ($U_M \nleq_{RK} U_L$ and $U_M \nleq_{RK} U_B$), Proposition 5.21 (characterization of $U_M$), and Corollary 5.23 (almost order-preserving functions) (§5).
- `Papers/arxiv_2305_19646/ExactPair.lean` — Turing ideals and $\mathrm{Spec}(\mathcal{D}_T)$, Spector's Exact Pair Theorem, Lemma 6.7, and Theorem 6.8 (ZFC counterexample for measure-preserving functions) (§6.3–6.4).
- `Papers/arxiv_2305_19646/SacksEmbedding.lean` — Sacks's Embedding Theorem (Theorem 6.9) and Theorem 6.10 (ZFC counterexample for order-preserving functions) (§6.4).
- `Papers/arxiv_2305_19646/Generalizations.lean` — Arithmetic degrees (Theorem 6.2), non-Turing-invariant measure-preserving functions (Theorem 6.4), ideal-valued functions (Theorem 6.6), arithmetic-to-ideal counterexample transfer (§6.1–6.3), and concrete intended-domain joint non-vacuity witnesses (`turingJump`, `nonInvJump`, `principalJumpIdeal`).
