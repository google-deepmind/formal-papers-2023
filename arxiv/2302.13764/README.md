# Logical Characterization of Algebraic Circuit Classes over Integral Domains

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Timon Barlag, Florian Chudigiewitsch, and Sabrina Alexandra Gaube,
*"Logical Characterization of Algebraic Circuit Classes over Integral Domains"*
(`arXiv:2302.13764`).

All sound definitions, observations, lemmas, propositions, theorems, and corollaries of the
compiled preprint (Sections 2–5 and Appendices A–B) are formalized under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero megatheorem axioms,
reusing `Mathlib`, `Cslib`, `CslibFrontier`, and the shared library module
`PaperLib.Computability.Circuit.OrderedRingCircuit`. One sub-claim—Theorem 5.3(1)
(`arxiv_ringcircs.tex:1766`, claiming `AC^i_{𝔽_p} =_sim AC^i_{𝔽_q}` for all prime powers `p, q`
and `i ∈ ℕ`)—is formally refuted in Lean 4 at `(p, q, i) = (3, 2, 0)` via Smolensky's theorem
(see `## Formalization Notes` below); all remaining results of Section 5 are proved in full.

## Source & Attribution

- **Title**: *Logical Characterization of Algebraic Circuit Classes over Integral Domains*
- **Author(s)**: Timon Barlag, Florian Chudigiewitsch, Sabrina Alexandra Gaube
- **Copyright**: Copyright © 2023 Timon Barlag, Florian Chudigiewitsch, Sabrina Alexandra Gaube (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.13764 (`arXiv:2302.13764v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All paper declarations live in `namespace Papers.arxiv_2302_13764` and are re-exported by
`Papers/arxiv_2302_13764/`. General ordered-ring algebraic circuit foundations live in
`PaperLib/Computability/Circuit/OrderedRingCircuit.lean` (`namespace PaperLib.OrderedRingCircuit`).

| Module | Paper Section | Key Declarations |
| :--- | :--- | :--- |
| `PaperLib.Computability.Circuit.OrderedRingCircuit` | §2.2 foundations | `AlgOp`, `algSignature`, `algInterpretation`, `IsSimpleDAG`, `IsBalancedDAG`, `exists_simple_balanced_circuit`, `AC`, `NC` |
| `Defs.lean` | §2 (`Obs. 2.32`) | `AdjoinElemTwo`, `signFromOrder`, `ACRing`, `NCRing`, `RankedRStructure`, `FOFormula`, `NumTerm`, `FORingExt`, `foRing_eq_foRingMax` |
| `CircuitCombinators.lean` | §2–5 combinators | `constCirc`, `inputCirc`, `addCirc`, `mulCirc`, `ltCirc`, `signCirc`, `notCirc`, `bigSumCirc`, `bigProdCirc` |
| `ConstantDepth.lean` | §3 (`Thm. 3.3`) | `ac0_eq_foArb_sum_prod`, `ac0_eq_foArb_sum_prod_cmp` |
| `ConstantDepthCounterexample.lean` | §3 counterexample & `ℂ` | `ZeroTopInt`, `ac0_ne_foArb_sum_prod_zeroTop`, `LexComplex`, `ac0_eq_foArb_sum_prod_lexComplex` |
| `GuardedRecursionCore.lean` | §4.1 (`Obs. 4.1`, `Ex. 4.3`, `Lemmas 4.7, 4.14, 4.16, 4.17`) | `bitNat`, `example_tupleVal_base4`, `bitTuple`, `strictLexHalfRel`, `nonStrictLexHalfRel_self_zero`, `gfr_recursion_depth_bound`, `seqD`, `seqD_length`, `exists_balanced_family_AC`, `exists_balanced_family_NC`, `exists_seqD_normal_form_AC`, `exists_seqD_normal_form_NC` |
| `TreeCircuits.lean` | §4.2 fan-in-2 trees | Balanced fan-in-2 sum, product, and indicator tree combinators |
| `GuardedRecursionDefs.lean` | §4 (`Defs. 4.6, 4.8`) | `GFRFormula`, `GFRBodyTerm`, `GFRSentence`, `GFRClass` |
| `GuardedRecursionCompile.lean` | §4 (`Thm. 4.18` `⊇`) | Compilation of `FO_R[Arb_R] + SUM_R + PROD_R + GFR^i` into `AC^i_R` and `NC^i_R` |
| `GuardedRecursion.lean` | §4 (`Thm. 4.18`) | `ac_eq_gfr`, `ac_eq_gfr_cmp`, `nc_eq_gfr_bound`, `nc_eq_gfr_bound_cmp`, `nc0_ne_gfr_bound_zero`, `int_theorem418_witness` |
| `GuardedPredicativeDefs.lean` | App. B (`Not. B.1`, `Def. B.2`) | `GPRFormula`, `GPRBound`, `BooleanFO`, `BooleanGPR` |
| `GuardedPredicativeCompile.lean` | §4 / App. B (`Cor. 4.19` `⊇`) | Compilation of `FO[Arb] + GPR^i` and `FO[Arb] + GPR^i_bound` into Boolean `AC^i` and `NC^i` |
| `GuardedPredicativeRecursion.lean` | §4 / App. B (`Cor. 4.19`) | `boolean_ac_eq_gpr`, `boolean_nc_eq_gpr_bound`, `boolean_nc0_ne_gpr_bound_zero` |
| `RingSimulationsDefs.lean` | §5 (`Def. 5.1`) | `BlockLang`, `IsSimMap`, `SimSub`, `SimEq`, `SimStrictSub`, `simSub_AC_of_gate_compiler`, `simSub_NC_of_gate_compiler` |
| `RingSimulationsNC.lean` | §5 (`Thm. 5.2`) | `NegCyclicRing`, `nc_simEq_finiteField`, `nc_simEq_galoisField`, `nc_simEq_int_negCyclic`, `nc_simEq_real_negCyclic` |
| `RingSimulationsAC.lean` | §5 (`Thm. 5.3(2)–(3)`, `Cor. 5.4`, `Lemmas 5.5–5.6`) | `ac_simEq_field_negCyclic`, `ac_simEq_int_negCyclic`, `ac_simEq_real_negCyclic`, `nc_simEq_real_lexComplex`, `ac_simEq_real_lexComplex`, `nc_simEq_int_rat`, `ac_simEq_int_rat`, `nc_simStrictSub_rat_real`, `ac_simStrictSub_rat_real` |
| `RingSimulationsRefutation.lean` | §5 (`Thm. 5.3(1)` refutation) | `sumNeZeroZMod3_mem_ac0`, `not_ac0_simSub_zmod3_zmod2`, `not_ac0_simEq_zmod3_zmod2`, `theorem53_item1_refutation_witness` |
| `DepthDecay.lean` | App. A (`Def. A.1`, `Lemma A.2`, `Cor. A.3`) | `circuitLayer`, `layerSize`, `layerDecayFactor`, `depth_le_of_layer_decay`, `depth_family_le_of_layer_decay`, `depth_le_polylog_of_layer_decay`, `depthDecay_witness` |

## Formalization Notes

During formalization of `arXiv:2302.13764`, several subtle hypotheses and statement refinements
surfaced and were verified in Lean 4:

1. **Translation invariance of `<` in Theorem 3.3 (`arxiv_ringcircs.tex:953`, `arXiv:2302.13764`)**:
   The proof of `AC^0_R = FO_R[Arb_R] + SUM_R + PROD_R` simulates binary comparison gates `a < b`
   via the unary `sign` function `sign(b - a)`, which requires additive translation invariance of
   `<` (`IsOrderedAddMonoid R`). Without this condition, the equality fails over an infinite
   integral domain: `Papers.arxiv_2302_13764.ac0_ne_foArb_sum_prod_zeroTop` constructs an
   infinite integral domain `ZeroTopInt` (`ℤ` linearly ordered with `0` as maximum) on which
   `zeroTopMod3Lang ∈ AC^0` whereas `zeroTopMod3Lang ∉ FO[Arb] + SUM + PROD` (by reduction to
   Smolensky's theorem). Under `[IsOrderedAddMonoid R]`—which encompasses both standard ordered
   domains (`ℤ`, `ℚ`, `ℝ`) and non-multiplicatively ordered domains such as lexicographically
   ordered `ℂ` (`LexComplex`, witnessed by `ac0_eq_foArb_sum_prod_lexComplex`)—Theorem 3.3 holds
   in full (`Papers.arxiv_2302_13764.ac0_eq_foArb_sum_prod`), and for arbitrary `[LinearOrder R]`
   it holds with binary `<`-comparison number terms (`Papers.arxiv_2302_13764.ac0_eq_foArb_sum_prod_cmp`).

2. **Base-4 arithmetic in Example 4.3 (`arxiv_ringcircs.tex:1058–1060`, `arXiv:2302.13764`)**:
   For a 4-element ordered universe `{a, b, c, d}`, the base-4 positional value of the tuple
   `(b, d, c, a) = (1, 3, 2, 0)` is `1·4³ + 3·4² + 2·4¹ + 0·4⁰ = 120` rather than `60`
   (`Papers.arxiv_2302_13764.example_tupleVal_base4`).

3. **Strict halving guard in Definition 4.6 (`arxiv_ringcircs.tex:1136`, `arXiv:2302.13764`)**:
   The literal guarded aggregation condition `z_j ≤ y_j / 2` (`nonStrictLexHalfRel`) admits a
   self-loop at the all-zero tuple because `0 ≤ 0 / 2`
   (`Papers.arxiv_2302_13764.nonStrictLexHalfRel_self_zero`), which would allow non-terminating
   recursion. Sharpening the halving coordinate guard to `0 < y_j ∧ z_j ≤ y_j / 2`
   (`strictLexHalfRel`) eliminates the zero self-loop while preserving every step of `seqD`
   (`seqD_step_strictLexHalfRel`), yielding well-foundedness (`strictLexHalfRel_tuple_wf`) and
   the `O((log_2 n)^i)` recursion depth bound of Lemma 4.7
   (`Papers.arxiv_2302_13764.gfr_recursion_depth_bound`).

4. **Base level `i = 0` for `NC^0` in Theorem 4.18(2) and Corollary 4.19(2) (`arxiv_ringcircs.tex:1455–1460, 1657–1661`, `arXiv:2302.13764`)**:
   Theorem 4.18(2) and Corollary 4.19(2) are stated for `i ∈ ℕ`, but at `i = 0` bounded fan-in
   (`≤ 2`) and constant depth `O(1)` restrict every `NC^0` circuit to depend on at most `2^D`
   input coordinates, whereas `FO_R[Arb_R]` (and Boolean `FO[Arb]`) can already express global
   conjunction over all `n` input coordinates without recursion. Both `i = 0` separations are
   proved in Lean 4 (`Papers.arxiv_2302_13764.nc0_ne_gfr_bound_zero` and
   `Papers.arxiv_2302_13764.boolean_nc0_ne_gpr_bound_zero`). For all `i ≥ 1`, both bounded
   fan-in characterizations hold in full (`nc_eq_gfr_bound` and `boolean_nc_eq_gpr_bound`),
   while the unbounded fan-in characterizations (`ac_eq_gfr` and `boolean_ac_eq_gpr`) hold
   for all `i ∈ ℕ` including `i = 0`.

5. **Finite-field `AC^0` simulation in Theorem 5.3(1) and constant-depth unbounded multiplication in Theorem 5.3(2)–(3) (`arxiv_ringcircs.tex:1763–1780`, `arXiv:2302.13764`)**:
   Theorem 5.3(1) (`arxiv_ringcircs.tex:1766`, claiming `AC^i_{𝔽_p} =_sim AC^i_{𝔽_q}` for all
   prime powers `p, q` and all `i ∈ ℕ`) fails at `(p, q, i) = (3, 2, 0)` for every choice of
   order relations on `𝔽_3 = ZMod 3` and `𝔽_2 = ZMod 2`
   (`Papers.arxiv_2302_13764.not_ac0_simEq_zmod3_zmod2`,
   `Papers.arxiv_2302_13764.not_ac0_simSub_zmod3_zmod2`, with standing-hypothesis non-vacuity
   witness `Papers.arxiv_2302_13764.theorem53_item1_refutation_witness`), proved under standard
   Lean axioms: over `𝔽_3`, the nonzero-sum language `MOD_3` lies in `AC^0_{𝔽_3}`
   (`Papers.arxiv_2302_13764.sumNeZeroZMod3_mem_ac0`, computed in depth `2` by `(∑_j x_j)^2`),
   whereas every `AC^0_{𝔽_2}` circuit compiles wire-for-wire into `AC^0[2]`, contradicting
   Smolensky's lower bound (`Cslib.Circuits.Boolean.Smolensky.modGate_notMem_AC0Mod`). Theorem
   5.3(2)–(3), Corollary 5.4, and Lemmas 5.5–5.6 are independent of Theorem 5.3(1) and are all
   proved in full. For Theorem 5.3(2)–(3), expanding a product of `m` degree-`(k-1)` tuples
   term-by-term as sketched at `arxiv_ringcircs.tex:1779` would produce `k^m` (exponentially
   many) terms; our formalization replaces termwise expansion by constant-depth polynomial-size
   Lagrange interpolation (`Lagrange.ringInterpolate` from `CslibFrontier`) at `m(k - 1) + 1`
   integer nodes, establishing `AC^i_F =_sim AC^i_{F[j_k]}` for every linearly ordered
   characteristic-0 field `F` (`ac_simEq_field_negCyclic`, specializing to `ℝ` and `ℚ`) and
   deducing `AC^i_ℤ =_sim AC^i_{ℤ[j_k]}` via transitivity through `ℚ` and `ℚ[j_k]`
   (`ac_simEq_int_negCyclic`).

6. **Quotient structure of `R[j_k]` and Lemma 5.5 typography (`arxiv_ringcircs.tex:1726–1727, 1793`, `arXiv:2302.13764`)**:
   The ring `R[j_k] ≅ R[X]/(X^k + 1)` (`NegCyclicRing R k`) is always a commutative ring for
   `k ≥ 1`, though not an integral domain whenever `X^k + 1` factors over `R` (for instance `k ≥ 3`
   over `ℝ`); Theorems 5.2(2)–(3) and 5.3(2)–(3) hold for `NegCyclicRing R k` at every `k ≥ 1`
   without assuming irreducibility. In Lemma 5.5 (`arxiv_ringcircs.tex:1793`), the second equation
   prints `AC^i_ℝ =_sim AC^i_ℂ` (already stated in Corollary 5.4 at line 1785), whereas its proof
   at line 1797 proves `AC^i_ℤ =_sim AC^i_ℚ`; both `ac_simEq_int_rat` and
   `ac_simEq_real_lexComplex` are proved.
