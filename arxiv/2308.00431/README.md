# Datapath Verification via Word-Level E-Graph Rewriting (`arXiv:2308.00431`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical framework, bitwidth-dependent rewrite
conditions, e-graph reachability and ILP extraction properties, verification waterfall soundness,
and Verilog datapath case study from *Datapath Verification via Word-Level E-Graph Rewriting*
(`arXiv:2308.00431`).

All theorems live under `namespace Papers.arxiv_2308_00431` and are proved unconditionally under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`, zero
custom axioms, and zero megatheorems.

## Source & Attribution

- **Title**: *Datapath Verification via Word-Level E-Graph Rewriting*
- **Author(s)**: Samuel Coward, Emiliano Morini, Bryan Tan, Theo Drane, George Constantinides
- **Copyright**: Copyright © 2023 Samuel Coward, Emiliano Morini, Bryan Tan, Theo Drane, George Constantinides (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.00431 (`arXiv:2308.00431v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all mathematical definitions, rewrite rules, algorithms, algebraic
identities, and equivalence proofs in `main.tex` (Sections 1–4):

- **Word-level RTL intermediate language and combinational equivalence checking** (§2.1, §3.1,
  `main.tex:168, 319-335`).
- **Verification waterfall and two-sided e-graph Assume-Guarantee soundness** (§2.1, §3.3,
  Figs. 2 & 6, `main.tex:184, 208, 447-451`).
- **E-graph representation, semantic soundness, constructive rewriting, e-class merging,
  dual-root initialization, phase-ordering independence, and Figure 3's integer example**
  (§2.2, §3.1, Fig. 3, `main.tex:218-234, 337, 372, 375`).
- **Exact necessary-and-sufficient bitwidth and signage conditions `l(p) ≅ r(p) ↔ φ(p)` for all
  four Table 1 datapath rewrites** (*Unmerge Shift*, *Mult Left Shift* / *Left-Shift Mult*,
  *Shift to Mult*, *Mult to Add*), **interval value-range analysis and bitwidth reduction**,
  **Section 3.1's 8-bit adder example**, and **standardized-bitwidth lifting** (§3.1–3.2,
  Table 1, `main.tex:324-333, 353-371, 499`).
- **Guaranteed termination of reachable e-class construction, three-way shared/unshared e-class
  coloring partition, exact lexicographic optimality of the ILP objective (Equations (1)–(2)),
  valid acyclic term extraction, syntactic identity on merged roots, and zero unused signals
  (Equations (3)–(6))** (§3.3, `main.tex:374-451, 489-491`).
- **Section 1 & Section 4 Verilog motivational case study** (Figure 1 `spec` vs `impl` in
  16/4/31/32/5/63-bitwidths via the three-step rewrite waterfall), **arbitrary-bitwidth
  generalization**, **denormal floating-point mantissa product equivalence**, and an
  **unconditional non-degenerate joint-hypothesis witness** (§1, §4, Fig. 1,
  `main.tex:104-148, 482-501`).

The empirical runtime and node-count measurements obtained from running a commercial equivalence
checker and external Rust/C++ tools (`Slang`, `egg`, Coin-Or CBC) in Section 5 (Tables 2 and 3,
`main.tex:506-579`) are experimental engineering benchmarks rather than mathematical theorems and
are not formalized.

## Structure & Main Results

| Module | Paper Section (`main.tex`) | Key Formalized Declarations |
| :--- | :--- | :--- |
| [Defs.lean](Papers/arxiv_2308_00431/Defs.lean) | §2.1, §2.2, §3.1, §3.3 (`168, 218-221, 319-335, 434`) | `Signage`, `extBitVec`, `BinOp`, `RTLExpr`, `RTLExpr.eval`, `EquivOn`, `Term`, `EGraph`, `EGraph.classDigraph`, `EGraph.Represents`, `EGraph.SemanticallySound` |
| [Waterfall.lean](Papers/arxiv_2308_00431/Waterfall.lean) | §2.1, §2.2, §3.1, §3.3 (`168-234, 337, 372, 447-451`) | `equivalence_equivOn`, `equivOn_binOp`, `waterfall_sound`, `assumeGuarantee_waterfall_sound`, `assumeGuarantee_same_extracted`, `EGraph.represents_equiv_of_same_eclass`, `EGraph.addNode_semanticallySound`, `EGraph.mergePair_semanticallySound`, `eqvGen_sup_comm`, `fig3_integer_rewrite_equiv`, `fig3_egraph_stage2_sound` |
| [BitwidthRewrites.lean](Papers/arxiv_2308_00431/BitwidthRewrites.lean) | §3.2, Table 1 (`348-368, 494-496`) | `IsSoundAndCompleteRewrite`, `unmergeShift_iff`, `multLeftShift_unsigned_iff`, `leftShiftMult_unsigned_iff`, `shiftToMult_iff`, `multToAdd_iff`, `unmergeShift_isSoundAndComplete`, `multLeftShift_isSoundAndComplete` |
| [IntervalAnalysis.lean](Papers/arxiv_2308_00431/IntervalAnalysis.lean) | §3.1, §3.2, §4 (`324-333, 370, 499`) | `IntInterval`, `IntInterval.add_sound`, `IntInterval.mulNonneg_sound`, `bitwidthReduction_unsigned`, `bitwidthReduction_signed`, `verilog_add_example_exact`, `standardizeWidth_mul_unsigned`, `standardizeWidth_shl_unsigned` |
| [Extraction.lean](Papers/arxiv_2308_00431/Extraction.lean) | §3.3, Eqs. (1)–(6) (`374-451, 489-491`) | `EGraph.reachStep_terminates`, `EGraph.mem_lfp_reachStep_iff`, `EGraph.coloring_partition`, `EGraph.sharedClasses_eq_univ_of_same_root`, `EGraph.ilpObjective_le_iff_lex`, `EGraph.ilpObjective_maximizer_lex_optimal`, `EGraph.extractTerm_represents`, `EGraph.extractTerm_eval_eq`, `EGraph.extractTerm_spec_eq_impl_of_same_root`, `EGraph.selected_reaches_root_of_parents`, `EGraph.exists_ilp_maximizer` |
| [CaseStudy.lean](Papers/arxiv_2308_00431/CaseStudy.lean) | §1, §4, Fig. 1 (`104-148, 482-501`) | `specCircuit`, `implCircuit`, `caseStudy_waterfall_chain`, `caseStudy_expr_equiv`, `caseStudy_verilog_equiv`, `renorm_mul_equiv_general`, `lzc`, `denormal_mantissa_product_nat`, `denormal_mantissa_verilog_equiv`, `nonvacuity_caseStudy_egraph_ilp` |
| [Papers/arxiv_2308_00431/](Papers/arxiv_2308_00431/) | Umbrella | Public re-export of all six modules |

### Upstream Libraries Reused

- `Cslib.Foundations.Data.List.IsChainFromTo` (`List.IsChainFromTo`, `List.IsChainFromTo.reflTransGen`) for waterfall proof chains.
- `Cslib.Foundations.Relation.RelatesInSteps` (`Relation.RelatesInSteps`, `Relation.RelatesInSteps.reflTransGen`) for step-indexed waterfalls.
- `CslibFrontier.Foundations.Order.FiniteFixedPoint` (`OrderHom.iterate_bot_eq_lfp_of_card_le`) for guaranteed termination of reachable e-class fixed-point iteration.
- `CslibFrontier.Foundations.Relation.FiniteClosure` (`Relation.reflTransGenFinset`, `Relation.mem_reflTransGenFinset`) for computable finite reachability sets `C_r`.
- `Mathlib.Combinatorics.Digraph.Basic` (`Digraph`), `Mathlib.Data.BitVec` (`BitVec`, `CommRing (BitVec w)`), and `Mathlib.Logic.Relation` (`Relation.ReflTransGen`, `Relation.EqvGen`).

## Formalization Notes

1. **Reachable e-class initialization (`main.tex:377` vs. `main.tex:489`, `arXiv:2308.00431`)**:
   In Section 3.3 (`main.tex:377`), the recursive construction of $C_r \subseteq C$ is phrased as
   starting from $C_r = \emptyset$ and adding only children of nodes in $r$, whereas Section 4
   (`main.tex:489`) and Figures 4 & 7 include the root e-classes themselves so that merging the
   specification and implementation roots yields $C_{\mathrm{shared}} = C$. As verified by
   `Papers.arxiv_2308_00431.literal_empty_init_omits_root`, omitting $r$ from the initial set
   leaves an acyclic root outside the fixed point; seeding with $\{r\}$ yields reflexive-transitive
   reachability (`EGraph.reachStep`, `EGraph.reachableClasses`) and makes
   `EGraph.sharedClasses_eq_univ_of_same_root` ($C_{\mathrm{shared}} = C$) hold as intended.

2. **Root scope of the parent constraint in Equation (6) (`main.tex:440, 443`, `arXiv:2308.00431`)**:
   Equation (6) (`eqn: parents`, `main.tex:440`) is stated over all $c \in C$ with
   $P_c \neq \emptyset$. When a root e-class $c \in R$ has a self-loop or incoming cycle edge
   (so $P_c \neq \emptyset$), applying Equation (6) to $c \in R$ alongside Equation (4)
   ($\sum_{n \in N_c} x_n = 1$) and topological sorting acyclicity (`main.tex:443`) makes the ILP
   infeasible, as proved on a concrete 1-class, 2-node e-graph in
   `Papers.arxiv_2308_00431.literal_parent_constraint_infeasible_on_root_self_loop`. Restricting
   Equation (6) to non-root e-classes $c \in C \setminus R$ (`EGraph.SatisfiesParentsNonRoot`,
   which coincides with the literal equation whenever roots have $P_c = \emptyset$) restores
   feasibility while preserving the zero-unused-signals guarantee
   (`EGraph.selected_reaches_root_of_parents`).
