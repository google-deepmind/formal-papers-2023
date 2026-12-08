# Two Galois Connections for Left Quasigroups (`arXiv:2311.14574`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Marco Bonatto, *"Two Galois connections for left quasigroups"* (`arXiv:2311.14574v1`, submitted `2023-11-24`, compiled source `Galois_3.tex`, lines `1–1337`).

## Formalization Notes

Mathematical notes on statement discrepancies discovered during formalization of Marco Bonatto, *"Two Galois connections for left quasigroups"* (`arXiv:2311.14574v1`, compiled source `Galois_3.tex`, lines `1–1337`). Every counterexample and disproof theorem below is verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on genuine left quasigroups satisfying all standing assumptions of the paper, and every item is accompanied by a verified adjusted formulation and non-vacuity witness (`Papers.arxiv_2311_14574.nonvacuity_counterexamples` and `Papers.arxiv_2311_14574.exists_nontrivial_nilpotent_sharp_cdsg_quandle`).

### 1. Literal Definition of $\mathrm{Dis}^\alpha$ (`Galois_3.tex:221`)

- **Source statement (`Galois_3.tex:221`, `arXiv:2311.14574v1`)**: Defines
  $$\mathrm{Dis}^\alpha = \{ h \in \mathrm{LMlt}(Q) \mid h(x)\,\alpha\,x \text{ for all } x \in Q \},$$
  whereas `Galois_3.tex:255` writes $\mathrm{Dis}^\alpha = \ker \pi_\alpha \le \mathrm{Dis}(Q)$.
- **Note**: For $\alpha = 1_Q$, any non-idempotent left quasigroup with a nontrivial constant left translation lies in $\mathrm{Dis}^{1_Q}$ literals inside $\mathrm{LMlt}(Q)$ without belonging to $\mathrm{Dis}(Q)$.
- **Counterexample & Disproof (`Examples.lean`)**: `AffZ2Shift` ($\mathrm{Aff}(\mathbb{Z}_2, 0, \mathrm{id}, 1)$ with $x \cdot y = y + 1$) has `dis AffZ2Shift = ⊥`, while `leftMulGen ⟨0⟩ ∈ disUpperLiteral (⊤ : Con AffZ2Shift).toSetoid`. Verified by `Papers.arxiv_2311_14574.refuted_disUpperLiteral_le_dis`.
- **Repair (`Defs.lean`)**: Intersecting with $\mathrm{Dis}(Q)$ (`Papers.arxiv_2311_14574.disUpper`, matching `Galois_3.tex:255`) recovers the Galois connection and all downstream properties.

### 2. Quotient Descent of Surjectivity of $\mathrm{Dis}^*$ (`Galois_3.tex:541`)

- **Source statement (`Galois_3.tex:541`, `arXiv:2311.14574v1`)**: Claims that if $\mathrm{Dis}^*$ is injective (resp. onto) on $Q$ then $\mathrm{Dis}^*$ is also injective (resp. onto) on $Q/\alpha$.
- **Sound part (`GaloisConnections.lean`)**: Injectivity of `disUpperCon` descends to `Quot α` (`Papers.arxiv_2311_14574.disUpperCon_quot_injective_of_injective`).
- **Note**: Diagram `(2)` (`Galois_3.tex:519`) covers only congruences $\beta \ge \alpha$, whereas surjectivity of $\mathrm{Dis}^* : \mathrm{Con}(Q) \to \mathcal{N}'(Q)$ can realize $N \ge \mathrm{Dis}^\alpha$ via a congruence $\beta \not\ge \alpha$.
- **Counterexample & Disproof (`QuotientDescent.lean`)**: `CE18` is an 18-element left quasigroup on $\mathrm{Fin}\,2 \times \mathbb{Z}_3 \times \mathbb{Z}_3$ with $(i,a,u)\cdot(j,b,v) = (j, 2b - a + \delta_{i=1,j=0}, 2v - a)$. Its admissible lattice `Admissible CE18` has size $3$ ($\perp$, `disUpperCon CE18.beta`, $\top$), all realized by `disUpperCon` (`CE18.disUpperCon_surjective`), whereas `Quot CE18.alpha ≃* CounterEx6` has $3$ admissible subgroups (`⊥`, `disRelCon alphaProj`, `⊤`) while `disUpperCon` hits only $\{⊥, ⊤\}$ (`CE18.not_disUpperCon_surjective_quot_alpha`). Verified by `Papers.arxiv_2311_14574.refuted_disUpperCon_onto_quot`.
- **Adjusted formulation (`QuotientDescent.lean`)**: Assuming $\mathcal{O}_{\mathrm{Dis}^\alpha} = \alpha$ (`Papers.arxiv_2311_14574.disUpperCon_quot_surjective_of_orbitCongruence_eq`), or in particular `IsSharp Q` (`Papers.arxiv_2311_14574.disUpperCon_quot_surjective_of_isSharp`), surjectivity of `disUpperCon` descends to `Quot α`.

### 3. Quotient Descent of Surjectivity of $\mathrm{con}_*$ (`Galois_3.tex:636`)

- **Source statement (`Galois_3.tex:636`, `arXiv:2311.14574v1`)**: Claims that if $\mathrm{con}_*$ is injective (resp. onto) on $Q$ then $\mathrm{con}_*$ is also injective (resp. onto) on $Q/\alpha$.
- **Sound part (`QuotientDescent.lean`)**: Injectivity of `cayleySetoid : Admissible Q → Setoid Q` descends to `Quot α` via diagram `(5)` (`Papers.arxiv_2311_14574.cayleySetoid_quot_injective_of_injective`).
- **Note**:
  - For surjectivity onto $\mathrm{Con}(Q)$ (the congruence context used immediately below in Corollary 2.5), realizing $\beta \ge \alpha$ as $\mathrm{con}_N$ via diagram `(5)` ensures only $\mathrm{Dis}_\alpha \le N$, not $\mathrm{Dis}^\alpha \le N$. Thus `CounterEx6` has `cayleySetoid` surjective onto `Con CounterEx6` (`CounterEx6.cayleySetoid_onto_con`), while `Quot CounterEx6.alphaProj ≃* ProjTwo` misses `⊥ : Con` (`CounterEx6.not_cayleySetoid_onto_con_quot_alphaProj`), verified by `Papers.arxiv_2311_14574.refuted_cayleySetoid_onto_con_quot`.
  - Literally onto $\mathrm{Equiv}(Q)$ (`Setoid Q`) as written in diagram `(5)` holds only for $\lvert Q \rvert \le 2$ and fails for every left quasigroup with $\lvert Q \rvert \ge 3$ (`Papers.arxiv_2311_14574.not_surjective_cayleySetoid_of_three_ne`).
- **Adjusted formulation (`QuotientDescent.lean`)**: Assuming `disRelCon α = disUpperCon α`, surjectivity of `cayleySetoid` onto congruences descends to `Quot α` (`Papers.arxiv_2311_14574.cayleySetoid_quot_onto_con_of_disRel_eq_disUpper`).

### 4. Homomorphic Closure of CDSg — Corollary 2.5 (`Galois_3.tex:638-640`)

- **Source statement (`Galois_3.tex:638-640`, `arXiv:2311.14574v1`)**: Claims that the class of left quasigroups having CDSg is closed under homomorphic images.
- **Note**: The argument at `Galois_3.tex:636-638` deduces quotient closure from diagram `(5)` via injectivity/surjectivity of $\mathrm{con}_*$, overlooking both that `"onto Con"` fails on quotients $Q/\alpha$ with $\mathrm{Dis}_\alpha < \mathrm{Dis}^\alpha$ and that diagram `(5)` does not guarantee $Q/\alpha$ is faithful ($\lambda_{Q/\alpha} = \mathrm{con}_{\mathrm{Dis}^\alpha}/\alpha = 0_{Q/\alpha}$).
- **Counterexample & Disproof (`GaloisConnections.lean`)**: `CounterEx6` is a 6-element idempotent left quasigroup on $\mathrm{Fin}\,2 \times \mathbb{Z}_3$ with multiplication $(i,a) \cdot (j,b) = (j, 2b - a + \delta_{i=1, j=0})$. It has `Con CounterEx6` and `Admissible CounterEx6` both of size $3$ with `(disRelCon, cayleySetoid)` an order isomorphism (`CounterEx6.hasCDSg`), yet its quotient by `CounterEx6.alphaProj` is isomorphic to `ProjTwo` ($\mathcal{P}_2$), which is not faithful and does not have CDSg (`CounterEx6.not_hasCDSg_quot_alphaProj`). Verified by `Papers.arxiv_2311_14574.refuted_factor_of_FG_2`.
- **Formalization**: Assuming `IsSharp Q ∧ HasCDSg Q` ensures every quotient `Quot α` is faithful (`HasCDSg.all_quot_isFaithful_of_isSharp`) and preserves both `IsSharp (Quot α)` and `HasCDSg (Quot α)` for arbitrary `α : Con Q` (`Papers.arxiv_2311_14574.HasCDSg.quot_of_isSharp` and `Papers.arxiv_2311_14574.IsSharp.and_hasCDSg_quot` in `NilpotentCDSg.lean`, alongside `IsSharp.quot`, `HasCDOs.quot`, `all_quot_isFaithful_of_surjective`, and `cdsg_vs_cdos_sharp_repair_tfae`).

### 5. Comparison of CDSg and CDOs — Theorem 2.7 (`Galois_3.tex:717-732`)

- **Source statement (`Galois_3.tex:717-732`, `arXiv:2311.14574v1`)**: Claims equivalence among: (i) $Q$ has CDSg; (ii) $Q$ is sharp and has CDOs; and (iii) $\mathrm{con}_* = \mathcal{O}_*$ and $\mathrm{Dis}_* = \mathrm{Dis}^*$ on $Q$.
- **Note**:
  - `(i) → (ii)` and `(i) → (iii)` fail because `HasCDSg Q` implies `Q` is faithful, not that every quotient `Q / α` is faithful (`CounterEx6.not_isSharp` and `CounterEx6.not_hasCDOs`: on `CounterEx6`, $\mathrm{Dis}_{\alpha_{\mathrm{proj}}} \neq \mathrm{Dis}^{\alpha_{\mathrm{proj}}}$ and $Q$ is not connected).
  - `(ii) → (i)` and `(ii) → (iii)` fail because `IsSharp Q ∧ HasCDOs Q` does not force `Q` itself to be faithful (`NonFaithfulSimple3`, a 3-element simple non-faithful Mal'cev left quasigroup with $L_0 = L_1 \neq L_2$, is sharp and has CDOs, yet is not faithful and lacks CDSg).
- **Sound parts & Disproofs (`GaloisConnections.lean`)**:
  - `(iii) → (i)` and `(iii) → (ii)` hold as stated (`Papers.arxiv_2311_14574.cdsg_of_orbit_eq_cayley_and_disRel_eq_disUpper`, `Papers.arxiv_2311_14574.isSharp_and_hasCDOs_of_orbit_eq_cayley_and_disRel_eq_disUpper`).
  - Literal reverse implications are shown not to hold as stated by `Papers.arxiv_2311_14574.refuted_cdsg_vs_cdos_i_imp_ii`, `Papers.arxiv_2311_14574.refuted_cdsg_vs_cdos_i_imp_iii`, `Papers.arxiv_2311_14574.refuted_cdsg_vs_cdos_ii_imp_i`, and `Papers.arxiv_2311_14574.refuted_cdsg_vs_cdos_ii_imp_iii`.
- **Adjusted formulation (`GaloisConnections.lean`)**: `Papers.arxiv_2311_14574.cdsg_vs_cdos_sharp_repair_tfae` proves equivalence of `(i) HasCDSg Q ∧ ∀ α, IsFaithful (Quot α)`, `(ii) IsSharp Q ∧ HasCDOs Q ∧ ∀ α, IsFaithful (Quot α)`, and `(iii)`.

### 6. Mal'cev Case of Corollary 2.8 (`Galois_3.tex:779-798`)

- **Source statement (`Galois_3.tex:779-798`, `arXiv:2311.14574v1`)**: Claims `HasCDOs Q ↔ HasCDSg Q` for both superconnected idempotent and Mal'cev left quasigroups.
- **Note**: The superconnected idempotent case holds (`Papers.arxiv_2311_14574.hasCDOs_iff_hasCDSg_of_isSuperconnected_of_isIdempotent`), and Mal'cev `(ii) → (i)` holds (`Papers.arxiv_2311_14574.HasCDSg.hasCDOs_of_isMaltsevLQ`), whereas Mal'cev left quasigroups need not be faithful (`NonFaithfulSimple3` is Mal'cev and has CDOs, yet is not faithful and lacks CDSg).
- **Disproof & Adjusted formulation (`GaloisConnections.lean`)**: Refuted by `Papers.arxiv_2311_14574.refuted_cdsg3_maltsev_cdos_imp_cdsg`; amended under the additional hypothesis that every quotient of `Q` is Cayley (`Papers.arxiv_2311_14574.hasCDOs_iff_hasCDSg_of_isMaltsevLQ_of_all_quot_isCayley`).

### 7. Affine Fiber Superconnectedness — Lemma 3.7 (`Galois_3.tex:1270-1272`) and Remark (`Galois_3.tex:1287`)

- **Source statements (`Galois_3.tex:1270-1272, 1287`, `arXiv:2311.14574v1`)**: Claim that if an idempotent central extension $E = \mathrm{Aff}(Q, A, 1 - f, f, \theta)$ has CDOs then $\mathrm{Aff}(A, 1 - f, f, 0)$ is superconnected (and, in particular, affine quandles with CDOs are superconnected).
- **Note**: In `Galois_3.tex:1279`, `HasCDOs E` gives $\alpha_N = \mathcal{O}_{\mathrm{Dis}^{\alpha_N}}$ rather than $\alpha_N = \mathcal{O}_{\mathrm{Dis}_{\alpha_N}}$; the latter requires `IsSharp E` (and when `f` has a nontrivial fixed point or non-injective `1 - f`, $\mathrm{Aff}(A, 1 - f, f, 0)$ has a 2-element projection subalgebra).
- **Counterexamples & Disproofs (`Examples.lean`)**:
  - `SmallQuandle8_1` (`SmallQuandle(8, 1)` over `Tet4` with fiber `ZMod 2` and `f = id`) is an idempotent nilpotent central extension with CDOs, while its fiber `AffineLQ (ZMod 2) (oneSubEnd id) id 0` is a 2-element projection quandle and not superconnected. Verified by `Papers.arxiv_2311_14574.refuted_cdsg_for_affine`.
  - `PruferAffine` over $\bigoplus_{\mathbb{N}} \mathbb{Z}_2$ with $f = 1 + S$ ($S$ backward shift) is an affine quandle having CDOs (its displacement group consists of all translations), yet `{0, e₀}` forms a 2-element projection subalgebra, giving a counterexample to `Galois_3.tex:1287`. Verified by `Papers.arxiv_2311_14574.refuted_affine_cdos_imp_superconnected`.
- **Adjusted formulation (`NilpotentCDSg.lean`)**: Replacing `HasCDOs E` by `IsSharp E` establishes superconnectedness of the fiber `AffineLQ A (oneSubEnd f) f 0` (`Papers.arxiv_2311_14574.isSuperconnected_affineLQ_of_isSharp` and `Papers.arxiv_2311_14574.isSuperconnected_affineLQ_of_isSharp'`).

### 8. Nilpotent Idempotent Left Quasigroups with CDSg — Theorem 3.8 (`Galois_3.tex:1290-1303`)

- **Source statement (`Galois_3.tex:1290-1303`, `arXiv:2311.14574v1`)**: Claims that for a nilpotent idempotent left quasigroup $Q$, having CDSg is equivalent to being a semiregular superconnected latin quandle.
- **Note**: The proof of `(i) → (ii)` at `Galois_3.tex:1310-1317` invokes Corollary 2.5, Theorem 2.7, and Lemma 3.7, all of which fail without sharpness / quotient faithfulness.
- **Sound part & Disproof (`NilpotentCDSg.lean`)**:
  - `(ii) → (i)` holds (`Papers.arxiv_2311_14574.hasCDSg_of_isSemiregular_of_isSuperconnected_of_isLatin_of_isQuandle`).
  - `CounterEx6` is idempotent, nilpotent of length `2`, and has `HasCDSg`, yet fails all four properties in `(ii)` (`not_isSemiregular`, `not_isSuperconnected`, `not_isLatin`, `not_isQuandle`). Verified by `Papers.arxiv_2311_14574.refuted_nilpotent_cdsg_i_imp_ii`.
- **Adjusted formulation (`NilpotentCDSg.lean`)**: Strengthening `(i)` to `IsSharp Q ∧ HasCDSg Q` restores full equivalence (`Papers.arxiv_2311_14574.nilpotent_idempotent_sharp_cdsg_iff`), jointly inhabited on nontrivial quandles (`Papers.arxiv_2311_14574.exists_nontrivial_nilpotent_sharp_cdsg_quandle`).

## Source & Attribution

- **Title**: *Two Galois connections for left quasigroups*
- **Author(s)**: Marco Bonatto
- **Copyright**: Copyright © 2023 Marco Bonatto (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.14574 (`arXiv:2311.14574v1`); arXiv math.GR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: Every sound compiled definition, construction, example, proposition, lemma, theorem, and corollary in `Galois_3.tex` is formalized and proved inside `namespace Papers.arxiv_2311_14574`. Compiled statements that do not hold in the generality stated in the source preprint are shown not to hold as stated by explicit finite or countable counterexamples under standard Lean axioms and accompanied by proved adjusted formulations (documented in `## Formalization Notes`).

## Module Map

- `Papers/arxiv_2311_14574/`: root umbrella importing all eight modules.
- `Papers/arxiv_2311_14574/Defs.lean`: language $\{\cdot, \backslash\}$, congruences, quotients, subalgebras, racks/quandles/latin/Mal'cev/simple left quasigroups, $\mathrm{LMlt}(Q)$, $\mathrm{Dis}_\alpha$, $\mathrm{Dis}^\alpha$, $\mathrm{Dis}(Q)$, $\mathcal{O}_N$, $\mathrm{con}_N$, connectedness, semiregularity, `[LTT, Lem 1.4]`, and quotient maps $\pi_\alpha$.
- `Papers/arxiv_2311_14574/Admissible.lean`: Proposition 1.1, complete lattice $\mathcal{N}'(Q)$ (`Admissible`), orbit congruences, inclusion chain, Corollary 1.2, and Lemma 1.3.
- `Papers/arxiv_2311_14574/Cayley.lean`: Cayley kernel, faithfulness, sharpness, Remark 1.4, Lemma 1.5, Corollary 1.6, Lemma 1.7, mapping consequences (`Galois_3.tex:427`), Lemma 1.8, direct proofs of Mal'cev/superconnected/semiregular structural lemmas, `ProjTwo`, and `AffineLQ`.
- `Papers/arxiv_2311_14574/GaloisConnections.lean`: Theorem 2.1, diagrams `(2)–(3)`, `HasCDOs`, Corollary 2.2, simple left quasigroups, Proposition 2.4, diagrams `(4)–(5)`, `HasCDSg`, Example 2.6, `CounterEx6`, `NonFaithfulSimple3`, and repaired equivalences/refutations for Corollary 2.5, Theorem 2.7, and Corollary 2.8.
- `Papers/arxiv_2311_14574/QuotientDescent.lean`: non-congruence `cayleySetoid` and `cayleyKernel` (`Galois_3.tex:276, 347`), simple classification complements (`ProjTwo`, $\mathrm{Aff}(\mathbb{Z}_p, 0, 1, 1)$), quotient-descent theorems, adjusted formulations, and disproofs (`CE18`, `CounterEx6`) for $\mathrm{Dis}^*$ (`Galois_3.tex:541`) and $\mathrm{con}_*$ (`Galois_3.tex:636`).
- `Papers/arxiv_2311_14574/Commutator.lean`: commutator theory ($C(\alpha,\beta;\delta)$, $[\alpha,\beta]$, $\zeta_Q$, $\zeta_n(Q)$, nilpotency), Lemma 3.1, Corollary 3.2, `CentralExt`, Lemma 3.3, Corollary 3.4, formula `(8)`, Lemma 3.5, and Lemma 3.6.
- `Papers/arxiv_2311_14574/NilpotentCDSg.lean`: sharp quotient preservation (`HasCDSg.quot_of_isSharp`), affine-fiber block isomorphisms (`Galois_3.tex:1266`), adjusted formulation of Lemma 3.7, elementary proofs of `[CP, Prop 7.9]`, `[Super, Cor 1.12]`, and `[Super, Thm 2.15]`, adjusted formulation and disproof for Theorem 3.8, and joint witness `exists_nontrivial_nilpotent_sharp_cdsg_quandle`.
- `Papers/arxiv_2311_14574/Examples.lean`: counterexample `AffZ2Shift` (`Galois_3.tex:221`), `Tet4` and `SmallQuandle8_1` (`SmallQuandle(8, 1)`), `PruferAffine`, refutations of Lemma 3.7 and `Galois_3.tex:1287`, and `nonvacuity_counterexamples`.
- `## Formalization Notes`: detailed formalization notes, counterexample theorems, and adjusted formulations.

## Verification

Verified on frozen `HEAD` via:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2311_14574
lake exe axioms --module Papers.arxiv_2311_14574
```
