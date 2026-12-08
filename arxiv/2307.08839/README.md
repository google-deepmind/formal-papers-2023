# Multishot Adversarial Network Decoding

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Giuseppe Cotardo, Gretchen L. Matthews, Alberto Ravagnani, and Julia Shapiro, *Multishot Adversarial Network Decoding* (`arXiv:2307.08839v1`, 2023), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record five mathematical statement discrepancies identified while formalizing Giuseppe Cotardo, Gretchen L. Matthews, Alberto Ravagnani, and Julia Shapiro, *Multishot Adversarial Network Decoding* (`arXiv:2307.08839v1`, `main.tex`).

### 1. Arbitrary Edge-Cuts vs. Forward Vertex Cuts in the Singleton Cut-Set Bound (`main.tex`, lines 183–190)

- **Source location**: Section 2 (*Network Decoding*), Theorem 2.6 (citing Kschischang–Ravagnani, IEEE Trans. Inf. Theory, 2018, Theorem 67), `main.tex`, lines 183–190 (`arXiv:2307.08839v1`).
- **Note**: Theorem 2.6 states that for any adversary able to corrupt up to $t$ edges from $\mathcal{U} \subseteq \mathcal{E}$,
  $$C_1(\mathcal{N}, \mathbf{A}) \le \min_{T \in \mathbf{T}} \min_{\mathcal{E}'} \left( |\mathcal{E}' \setminus \mathcal{U}| + \max\{0, |\mathcal{E}' \cap \mathcal{U}| - 2t\} \right),$$
  where $\mathcal{E}' \subseteq \mathcal{E}$ ranges over *all* edge-cuts between $S$ and $T$. When $\mathcal{E}'$ is an arbitrary path-blocking edge set rather than a forward vertex cut $\partial^+ W$ ($S \in W$, $T \notin W$, no edge entering $W$), the bound can fail because an adversary corrupting an early edge in $\mathcal{E}' \cap \mathcal{U}$ can be detected downstream before reaching a later uncorrupted edge in $\mathcal{E}' \setminus \mathcal{U}$.
- **Lean verification**:
  - `Papers.arxiv_2307_08839.cutset_arbitrary_edgeCut_counterexample` (`Papers/arxiv_2307_08839/Errata.lean`) constructs the 4-vertex, 8-edge acyclic network `cutsetCounterexampleNet` over $\mathcal{A} = \mathrm{Fin}\,5$ with $t = 1$ on $\mathcal{U} = \{e_0, e_1, e_2\}$, shows that $\mathcal{E}' = \{e_0, e_1, e_6\}$ intersects every directed walk from $S = 0$ to $T = 3$ with cut-set exponent $|\mathcal{E}' \setminus \mathcal{U}| + \max\{0, |\mathcal{E}' \cap \mathcal{U}| - 2\} = 1$ (bound $5^1 = 5$), and exhibits an unambiguous code of cardinality $6$.
  - `InformationTheory.AdversarialNetwork.singleton_cut_set_bound` (`PaperLib/InformationTheory/Coding/AdversarialNetwork.lean`) formalizes the bound for forward vertex cuts $\partial^+ W$.

### 2. Existential vs. Universal Quantifier in Proposition 3.1 (`main.tex`, lines 335–337)

- **Source location**: Section 3.1 (*The Diamond Network*), Proposition 3.1, `main.tex`, lines 335–337 (`arXiv:2307.08839v1`).
- **Note**: Proposition 3.1 reads: *"Let $\mathcal{F}$ be a network code for $(\mathcal{D}, \mathbf{A}_{\mathcal{D}})$. If $C \subseteq (\mathcal{A}^i)^3$ is an unambiguous code for $(\mathcal{D}, \mathbf{A}_{\mathcal{D}}, \mathcal{F})$ then $|C| \ge |\mathcal{A}|^i - 1$."* The proof constructs a specific pair $(\mathcal{F}, C)$ of cardinality $|\mathcal{A}|^i - 1$ showing that the maximum unambiguous code size satisfies $M_1(\mathcal{D}, \mathbf{A}_{\mathcal{D}}; \mathcal{A}^i) \ge |\mathcal{A}|^i - 1$; it does not hold universally for arbitrary $(\mathcal{F}, C)$ (for example, any singleton outer code has $|C| = 1$).
- **Lean verification**:
  - `Papers.arxiv_2307_08839.prop_lowA1_universal_counterexample` (`Papers/arxiv_2307_08839/Errata.lean`) provides a counterexample to the literal universal statement for $\mathcal{A} = \mathrm{Bool}$, $i = 2$ using a singleton code of cardinality $1 < 2^2 - 1 = 3$.
  - `Papers.arxiv_2307_08839.diamondNet_regimeI_lower_bound` (`Papers/arxiv_2307_08839/RegimeOneDiamond.lean`) formalizes the constructive existential lower bound $\exists \mathcal{F}, C,\ |C| = |\mathcal{A}|^i - 1$.

### 3. Cardinality Bound for the Mirrored Diamond Adversary Channel $\mathrm{H}_{\mathcal{S}}$ in Example 3.7 (`main.tex`, lines 454, 466–468)

- **Source location**: Section 3.2 (*The Mirrored Diamond Network*), paragraph preceding Notation 3.6 and Example 3.7, `main.tex`, lines 454 and 466–468 (`arXiv:2307.08839v1`).
- **Note**: Defining $\mathrm{H}_{\mathcal{S}} : \mathcal{A}^4 \dashrightarrow \mathcal{A}^4$ by $\mathrm{H}_{\mathcal{S}}(x) = \{y \in \mathcal{A}^4 : d_{\mathrm{H}}(x, y) \le 1\}$, the text states that *"the largest unambiguous code for $\mathrm{H}_{\mathcal{S}}$ has cardinality $|\mathcal{A}|$ and there is no unambiguous code with larger cardinality. Thus $C_1(\mathrm{H}_{\mathcal{S}}) = 1$"* (line 454), and Example 3.7 states that no unambiguous code $C \subseteq (\mathcal{A}^4)^i$ for $\mathrm{H}_{\mathcal{S}}^i$ has cardinality $|\mathcal{A}|^i + 1$. Because unambiguous codes for $\mathrm{H}_{\mathcal{S}}$ are codes in $\mathcal{A}^4$ of minimum Hamming distance at least $3$, the Singleton bound allows up to $|\mathcal{A}|^{4 - 3 + 1} = |\mathcal{A}|^2$ codewords whenever an MDS code of length $4$ and distance $3$ exists (in particular for all $|\mathcal{A}| \ge 3$).
- **Lean verification**:
  - `Papers.arxiv_2307_08839.example_cne_tetracode_counterexample` (`Papers/arxiv_2307_08839/Errata.lean`) exhibits the $[4, 2, 3]_3$ ternary tetracode $\{(a, b, a + b, a + 2b) : a, b \in \mathrm{Fin}\,3\}$ of cardinality $9 = 3^2 > 3$ at pairwise Hamming distance $\ge 3$.
  - Note that Proposition 3.8 (`multishotCapacityRegimeI_mirroredNet`) does not depend on Example 3.7 and is proved directly via the Singleton Cut-Set Bound on the forward cut $\{S, V_0\}$.

### 4. Cardinality Bound for the Diamond Adversary Channel $\mathrm{H}_{\mathcal{D}}$ in Examples 4.1 and 4.2 (`main.tex`, lines 512–519)

- **Source location**: Section 4.1 (*Multishot Regime II — The Diamond Network*), Examples 4.1 and 4.2, `main.tex`, lines 512–519 (`arXiv:2307.08839v1`).
- **Note**: Defining $\mathrm{H}_{\mathcal{D}} : \mathcal{A}^3 \dashrightarrow \mathcal{A}^3$ by $\mathrm{H}_{\mathcal{D}}(x) = \{y \in \mathcal{A}^3 : d_{\mathrm{H}}(x, y) \le 1\}$, Example 4.1 states that $C_1(\mathrm{H}_{\mathcal{D}}) = \log_{|\mathcal{A}|}(|\mathcal{A}| - 1)$ and Example 4.2 claims that no unambiguous code $C \subseteq (\mathcal{A}^3)^i$ for $\mathrm{H}_{\mathcal{D}}^i$ has cardinality $(|\mathcal{A}| - 1)^i + 1$. On the channel $\mathrm{H}_{\mathcal{D}}$ itself (without the intermediate node bottleneck of $\mathcal{D}$), the repetition code $\{(a, a, a) : a \in \mathcal{A}\}$ has minimum Hamming distance $3$ and cardinality $|\mathcal{A}|$, so its $i$-fold Cartesian power has cardinality $|\mathcal{A}|^i > (|\mathcal{A}| - 1)^i$.
- **Lean verification**:
  - `Papers.arxiv_2307_08839.example_contE_repetition_counterexample` (`Papers/arxiv_2307_08839/Errata.lean`) proves $|\mathcal{A}|^i \le M_1(\mathrm{H}_{\mathcal{D}}^i)$ for every finite alphabet $\mathcal{A}$ and $i \in \mathbb{N}$ via the $i$-fold repetition code.
  - Theorem 4.4 (`multishotCapacityRegimeII_diamondNet` in `Papers/arxiv_2307_08839/RegimeTwo.lean`) holds as stated and is proved directly via roundwise $(|\mathcal{A}| - 1)$-colorings of the Diamond transfer channel (`exists_diamondColoring`).

### 5. Round-by-Round Network Coding Scope in Scenario A.2 (`main.tex`, lines 321, 523–550)

- **Source location**: Section 2 (Model A.2, line 321) and Section 4.1 (Notation 4.3 and Theorem 4.4, lines 523–550) (`arXiv:2307.08839v1`).
- **Note**: Model A.2 specifies that the adversary can change the $t$ corrupted edges across the $i$ uses of the network, and Notation 4.3 formalizes $i$ uses of $\mathcal{D}$ as the $i$-fold product of single-round transfer channels $(\Omega_{\mathcal{F}_1} \triangleright \mathrm{H}_{\mathcal{D}}) \times \cdots \times (\Omega_{\mathcal{F}_i} \triangleright \mathrm{H}_{\mathcal{D}})$ using a sequence of single-round network codes $\mathcal{F}_1, \dots, \mathcal{F}_i$. If intermediate nodes are instead permitted to code jointly across all $i$ rounds (functions $\mathcal{F}_V : (\mathcal{A}^i)^{\mathrm{in}(V)} \to (\mathcal{A}^i)^{\mathrm{out}(V)}$), the Diamond Network achieves strictly higher rate than $\log_{|\mathcal{A}|}(|\mathcal{A}| - 1)$ in Scenario A.2.
- **Lean verification**:
  - `Papers.arxiv_2307_08839.scenarioA2_joint_block_coding_counterexample` (`Papers/arxiv_2307_08839/Errata.lean`) defines per-round admissible adversaries (`IsAdmissiblePerRound`) and joint multi-round block network codes (`IsUnambiguousBlockCode`), and constructs a 2-round joint network code `diamondJointCode` on $\mathcal{D}$ over $\mathcal{A} = \mathrm{Bool}$ admitting an unambiguous outer code of cardinality $2 > (|\mathrm{Bool}| - 1)^2 = 1$.
  - `Papers.arxiv_2307_08839.multishotCapacityRegimeII_diamondNet` (`Papers/arxiv_2307_08839/RegimeTwo.lean`) formalizes Theorem 4.4 for round-by-round network coding (`IsUnambiguousRoundCode`, `multishotCapacityRegimeII`).

## Source & Attribution

- **Title**: *Multishot Adversarial Network Decoding*
- **Author(s)**: Giuseppe Cotardo, Gretchen L. Matthews, Alberto Ravagnani, Julia Shapiro
- **Copyright**: Copyright © 2023 Giuseppe Cotardo, Gretchen L. Matthews, Alberto Ravagnani, Julia Shapiro (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.08839 (`arXiv:2307.08839v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, propositions, lemmas, theorems, and remarks of `arXiv:2307.08839v1` (`main.tex`) under standard Lean axioms:

- **Section 2 (Network Decoding & One-Shot Baselines)**: Combinatorial adversarial channels, channel products, powers, concatenation, and power-channel supermultiplicativity (`PaperLib.InformationTheory.ChannelCapacity.Adversarial`); finite acyclic adversarial networks, restricted adversaries, transfer channels, unambiguous outer codes, and the Singleton Cut-Set Bound (`PaperLib.InformationTheory.Coding.AdversarialNetwork`); simple two-level networks `([x_1, ..., x_j], [y_1, ..., y_j])` (`Papers/arxiv_2307_08839/Networks.lean`); and exact one-shot maximum code sizes and capacities for the Diamond Network $\mathcal{D} = ([1, 2], [1, 1])$, Mirrored Diamond Network $\mathcal{S} = ([2, 2], [1, 1])$, and generalized families $\mathfrak{C}_t = ([t, t+1], [t, t])$ ($t \ge 2$) and $\mathfrak{D}_t = ([2t, 2t], [1, 1])$ ($t \ge 1$) (`Papers/arxiv_2307_08839/OneShotBaselines.lean`).
- **Section 3.1 (Multishot Regime I — The Diamond Network)**: Constructive lower bound $M_1(\mathcal{D}, \mathbf{A}_{\mathcal{D}}; \mathcal{A}^i) \ge |\mathcal{A}|^i - 1$ (`diamondNet_regimeI_lower_bound`), coordinate projections and the Diamond adversary channel $\mathrm{H}_{\mathcal{D}}$, injectivity of first-edge projection and $\mathcal{F}_{V_1}$ (`diamondProj₁_injOn`, `diamondMap₁_injOn_proj₁`), uniqueness of singleton second-node output sets (`card_singleton_diamondNode₂OutputSet_le_one`), the quadratic upper bound $|C|^2 + |C| - 1 - |\mathcal{A}|^{2i} \le 0$ and $|C| \le |\mathcal{A}|^i - 1$ (`diamondNet_regimeI_quad_bound`, `diamondNet_regimeI_upper_bound`), and the exact Regime I capacity $C_i(\mathcal{D}, \mathbf{A}_{\mathcal{D}}) = \frac{\log_{|\mathcal{A}|}(|\mathcal{A}|^i - 1)}{i}$ (`multishotCapacityRegimeI_diamondNet`).
- **Section 3.2 (Multishot Regime I — Mirrored Diamond & Families $\mathfrak{C}_t, \mathfrak{D}_t$)**: Exact Regime I capacity $C_i(\mathcal{S}, \mathbf{A}_{\mathcal{S}}) = 1$ (`multishotCapacityRegimeI_mirroredNet`) and constant capacity $C_i(\mathfrak{C}_t, \mathbf{A}_{\mathfrak{C}_t}) = C_i(\mathfrak{D}_t, \mathbf{A}_{\mathfrak{D}_t}) = 1$ for $t \ge 2$ (`multishotCapacityRegimeI_familyC`, `multishotCapacityRegimeI_familyD`), proved via the Singleton Cut-Set Bound on the forward cuts $\{S, V_0\}$ and $\{S\}$ together with round-by-round product coding (`twoLevel_maxCodeCard_pow_le`).
- **Section 4 (Multishot Regime II — Round-by-Round Coding)**: Exact Regime II capacity $C_i^{\mathrm{round}}(\mathcal{D}, \mathbf{A}_{\mathcal{D}}) = \log_{|\mathcal{A}|}(|\mathcal{A}| - 1)$ (`multishotCapacityRegimeII_diamondNet`) via roundwise $(|\mathcal{A}| - 1)$-colorings of the Diamond disjointness graph (`exists_diamondColoring`), and constant Regime II capacities $C_i^{\mathrm{round}}(\mathcal{S}, \mathbf{A}_{\mathcal{S}}) = C_i^{\mathrm{round}}(\mathfrak{C}_t, \mathbf{A}_{\mathfrak{C}_t}) = C_i^{\mathrm{round}}(\mathfrak{D}_t, \mathbf{A}_{\mathfrak{D}_t}) = 1$ (`multishotCapacityRegimeII_mirroredNet`, `multishotCapacityRegimeII_familyC`, `multishotCapacityRegimeII_familyD`) via the multi-round Singleton Cut-Set Bound (`AdversarialNetwork.card_le_pow_forwardCut_pi`).
- **Source Discrepancies**: Five statement-level discrepancies identified during formalization (the forward-cut condition in Theorem 2.6, the existential quantifier in Proposition 3.1, the Hamming-ball code cardinalities in Examples 3.7, 4.1, and 4.2, and the round-by-round network-coding scope of Theorem 4.4 in Scenario A.2) are documented with compiling Lean counterexamples in `## Formalization Notes` and `Papers/arxiv_2307_08839/Errata.lean`.

## Module Map

| Source section | Lean module | Key declarations |
|:--- |:--- |:--- |
| Section 2 (Two-level networks & families) | `Papers/arxiv_2307_08839/Networks.lean` | `TwoLevelVertex`, `TwoLevelEdge`, `twoLevelGraph`, `twoLevelGraph_isAcyclic`, `twoLevelNetwork`, `firstLevelAdv`, `mkTwoLevelCode`, `extractTwoLevelMap`, `mem_twoLevelTransferChannel_iff`, `diamondNet`, `mirroredNet`, `familyC`, `familyD` |
| Sections 2–4 (Channel structure, cuts & capacities) | `Papers/arxiv_2307_08839/NetworkProperties.lean` | `diamondMap₁`, `diamondMap₂`, `diamondInEquiv`, `diamondOutEquiv`, `mem_diamondTransferChannel_iff`, `diamond_disjoint_rows_cols`, `exists_diamondColoring`, `isForwardCut_source`, `isForwardCut_source_midZero`, `familyC_cut_exponent`, `familyD_cut_exponent`, `multishotCapacityRegimeI`, `IsUnambiguousRoundCode`, `maxRoundCodeCard`, `multishotCapacityRegimeII`, `oneShotCapacity_le_multishotCapacityRegimeII` |
| Section 2 (One-shot baselines) | `Papers/arxiv_2307_08839/OneShotBaselines.lean` | `maxCodeCard_diamondNet`, `oneShotCapacity_diamondNet`, `maxCodeCard_familyD`, `oneShotCapacity_familyD`, `maxCodeCard_mirroredNet`, `oneShotCapacity_mirroredNet`, `maxCodeCard_familyC`, `oneShotCapacity_familyC` |
| Section 3.1 (Regime I Diamond Network) | `Papers/arxiv_2307_08839/RegimeOneDiamond.lean` | `diamondNet_regimeI_lower_bound`, `diamondProj₁`, `diamondAdversaryChannel`, `diamondProj₁_injOn`, `diamondMap₁_injOn_proj₁`, `card_singleton_diamondNode₂OutputSet_le_one`, `diamondNet_regimeI_quad_bound`, `diamondNet_regimeI_upper_bound`, `maxCodeCard_diamondNet_regimeI`, `multishotCapacityRegimeI_diamondNet` |
| Section 3.2 (Regime I Mirrored Diamond & Families) | `Papers/arxiv_2307_08839/RegimeOneMirrored.lean` | `mirroredAdversaryChannel`, `isUnambiguous_mirroredAdversaryChannel_pow_iff`, `twoLevel_maxCodeCard_pow_le`, `maxCodeCard_mirroredNet_regimeI`, `multishotCapacityRegimeI_mirroredNet`, `multishotCapacityRegimeI_familyD`, `multishotCapacityRegimeI_familyC` |
| Section 4 (Regime II Round-by-Round) | `Papers/arxiv_2307_08839/RegimeTwo.lean` | `diamondNet_regimeII_upper_bound`, `maxRoundCodeCard_diamondNet`, `multishotCapacityRegimeII_diamondNet`, `maxRoundCodeCard_familyD`, `multishotCapacityRegimeII_familyD`, `multishotCapacityRegimeII_mirroredNet`, `maxRoundCodeCard_familyC`, `multishotCapacityRegimeII_familyC` |
| Sections 2–4 (Discrepancies) | `Papers/arxiv_2307_08839/Errata.lean` | `cutset_arbitrary_edgeCut_counterexample`, `prop_lowA1_universal_counterexample`, `example_cne_tetracode_counterexample`, `example_contE_repetition_counterexample`, `scenarioA2_joint_block_coding_counterexample` |
| Root export | `Papers/arxiv_2307_08839/` | Re-exports all seven modules in `namespace Papers.arxiv_2307_08839` |

## Companion Foundation Modules

- `PaperLib/InformationTheory/ChannelCapacity/Adversarial.lean`: `InformationTheory.AdversarialChannel`, `.prod`, `.pi`, `.pow`, `.concat`, `.IsUnambiguous`, `.maxCodeCard`, `.oneShotCapacity`, `.oneShotCapacity_pow_ge`, and `.hammingBall`.
- `PaperLib/InformationTheory/Coding/AdversarialNetwork.lean`: `DirectedMultigraph.IsAcyclic`, `.IsForwardCut`, `.forwardCutEdges`, `InformationTheory.AdversarialNetwork`, `InformationTheory.RestrictedAdversary`, `.NetworkCode`, `.transferChannel`, `.IsUnambiguousCode`, `.maxCodeCard`, `.oneShotCapacity`, `.card_le_pow_forwardCut`, `.card_le_pow_forwardCut_pi`, and `.singleton_cut_set_bound`.
