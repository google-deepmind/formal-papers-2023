# Formalization of `arXiv:2312.05845` in Lean 4

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of **Sándor Jenei**, *"Densification in classes of involutive commutative residuated lattices"* (`IULfp_SSC.tex`, compiled lines `1–2062`), covering the group representation of odd and even involutive $\mathrm{FL}_e$-chains, Baldi–Terui densification, one-element skeleton extensions, densifiability of $\mathfrak{I}^{\mathfrak{sl}}_0$ and $\mathfrak{I}^{\mathfrak{sl}}_{0,\mathfrak{symm}}$ (and bounded variants), and strong standard completeness of Involutive Uninorm Logic with Fixed Point ($\mathbf{IUL}^{fp}$) and $\mathfrak{I}^{\mathfrak{sl}}_0$ over the real unit interval `[0, 1]`.

## Formalization Notes

Notes on three compiled statements in Sándor Jenei, *"Densification in classes of involutive commutative residuated lattices"* (`IULfp_SSC.tex`, compiled lines `1–2062`, `arXiv:2312.05845`, `CC0 1.0`), together with formalized Lean 4 counterexamples and sharp amended theorems.

---

### 1. Corollary 3.2 (`IULfp_SSC.tex` lines 1310–1367)

- **Compiled source statement**: For $\mathbf{X}, \mathbf{Y} \in \mathfrak{I}^{\mathfrak{c}}_{\mathfrak{0}}$ (or both in $\mathfrak{I}^{\mathfrak{c}}_{\mathfrak{1}}$), a map $\iota : X \to Y$ is an $\mathrm{FL}_e$-embedding if and only if its restrictions $\iota_\kappa$ and $\iota_u$ ($u \in \kappa^{(\mathbf{X})}$) satisfy conditions `(E1)` and `(E2)`.
- **Note**: Because `X` also contains dotted elements $\accentset{\bullet}H_u = \{a u' \mid a \in H_u\}$ for $u \in \kappa_I^{(\mathbf{X})}$ outside the skeleton and layer groups, conditions `(E1)` and `(E2)` place no constraint on $\iota(\accentset{\bullet}H_u)$. In particular, a map satisfying `(E1)` and `(E2)` need not even be injective.
- **Lean 4 counterexample**: In [`BunchEmbeddings.lean`](Papers/arxiv_2312_05845/BunchEmbeddings.lean), `cor3_2_threeEltBunch` defines the 3-element odd Sugihara chain $\mathbf{S}_3$ ($\kappa = \{\mathrm{false} < \mathrm{true}\}$, $\kappa_o = \{\mathrm{false}\}$, $\kappa_I = \{\mathrm{true}\}$, trivial layer groups `Unit`, $H_{\mathrm{true}} = \mathrm{Set.univ}$), and `cor3_2_badMap` acts as the identity on the skeleton and layer groups while sending the dotted element $\accentset{\bullet}1 \in \accentset{\bullet}H_{\mathrm{true}}$ to $\mathrm{false}$. Theorem `cor3_2_counterexample` proves `SatisfiesCor32E1E2` holds for `cor3_2_badMap`, while `¬ Function.Injective cor3_2_badMap` and `¬ ∃ e : FLeEmbedding ..., (e : _ → _) = cor3_2_badMap`.
- **Sharp amended statement**: Adding `(E3)` (`SatisfiesCor32E3`: $\iota(a u') = \iota(a) \iota(u)'$ for all $u \in \kappa_I^{(\mathbf{X})}$ and $a \in H_u^{(\mathbf{X})}$) yields the sharp equivalence `cor3_2_repaired_iff` in [`BunchEmbeddings.lean`](Papers/arxiv_2312_05845/BunchEmbeddings.lean).

---

### 2. Literal $\mathcal{X}_{v_\star}$ Construction `(v1)–(v5)` and Lemma 4.3 (`IULfp_SSC.tex` lines 1431–1468)

- **Compiled source statement**: Definition 4.2 `(v1)–(v5)` (lines 1431–1449) inserts $v_\star$ immediately below any $v \in \kappa \setminus \{t\}$, sets $\mathbf{G}_{v_\star} \cong \mathbf{G}_v$ via $\varphi_{v \to v_\star} : G_v \to G_{v_\star}$, sets $\varsigma_{v_\star \to a} = \varsigma_{v \to a} \circ \varphi_{v \to v_\star}^{-1}$ for $a \ge_\kappa v$, and assigns $v_\star \in \kappa_I$ with $H_{v_\star} = G_{v_\star}$. Lemma 4.3 asserts for every $v \in \kappa \setminus \{t\}$ that $\mathcal{X}_{v_\star}$ is a bunch of layer groups of the same type as $\mathcal{X}$.
- **Note**: Condition `(G3)` (`IULfp_SSC.tex`, lines 534–538) requires $\varsigma_{u \to w}(G_u) \subseteq H_w$ whenever $u <_\kappa w$ and $w \in \kappa_I$. Taking $u = v_\star$ and $w = v$ when $v \in \kappa_I$ yields $\varsigma_{v_\star \to v}(G_{v_\star}) = G_v \subseteq H_v$, which fails whenever $H_v \subsetneq G_v$. Moreover, when $H_v \subsetneq G_v$, the literal multiplication formula `(szorzatJOL)` (lines 783–795) applied to `(v1)–(v5)` fails associativity.
- **Lean 4 counterexample**: In [`BunchExtensions.lean`](Papers/arxiv_2312_05845/BunchExtensions.lean), `literalInsertBelow_isBunch_iff` proves that literal `(v1)–(v5)` satisfies `(G3)` at $v_\star < v$ if and only if $v \in \kappa_I \to H_v = \top$. On the concrete nontrivial odd involutive $\mathrm{FL}_e$-chain `ChainCarrier lem4_2_counterBunch` ($\kappa = \mathrm{Bool}$, $\mathrm{false} \in \kappa_o$, $\mathrm{true} \in \kappa_I$, $G_{\mathrm{false}} = \mathrm{Unit}$, $G_{\mathrm{true}} = \mathrm{Multiplicative}\,\mathbb{Z}$, $H_{\mathrm{true}} = \bot$, $v = \mathrm{true} > \bot$), theorem `lem4_2_counterexample` exhibits:
  1. $g = \mathrm{Multiplicative.ofAdd}\,1 \in G_{\mathrm{true}}$ violating `(G3)` at `.star < .old true`, and
  2. an associativity failure under literal `(szorzatJOL)` (`literalSzorzatJOL`): $(y_\star \cdot y^{-1}) \cdot \accentset{\bullet}1 \neq y_\star \cdot (y^{-1} \cdot \accentset{\bullet}1)$ on `LiteralCounterElem`.
- **Sharp amended statements**: In [`BunchExtensions.lean`](Papers/arxiv_2312_05845/BunchExtensions.lean), two adjusted formulations are proved:
  1. Unconditional repair used throughout Section 4 (`Densification.lean`): define $G_{v_\star} := H_v$ when $v \in \kappa_I$ and $G_{v_\star} := G_v$ otherwise (`belowStarSubgroup`, `insertBelowBunch`), which forms a valid bunch of layer groups for every $v > \bot$ and gives lower-cover density for all $y \in G_{v_\star}$ (`lem4_2_insertBelow_covBy`). Every gap-filling step in Theorem 4.4 invoking $\mathcal{X}_{v_\star}$ applies to an element already belonging to $H_v$ when $v \in \kappa_I$ (`gap_fill_chainCarrier`).
  2. Literal `(v1)–(v5)` repair: `literalInsertBelowBunch` constructs literal $\mathcal{X}_{v_\star}$ under the exact sharp side condition `hvH : ∀ hvI : ℬ.part v = .I, ℬ.H v hvI = ⊤`.

---

### 3. Corollary 4.7 (`IULfp_SSC.tex` lines 1965–1973)

- **Compiled source statement**: Every countable bounded chain $\mathbf{X} \in \mathfrak{I}^{\mathfrak{c}}_{\mathfrak{0}}$ (resp. $\mathfrak{I}^{\mathfrak{c}}_{\mathfrak{0},\mathfrak{symm}}$) embeds into a countable bounded dense chain $\mathbf{Y}$ in $\mathfrak{I}^{\mathfrak{c}}_{\mathfrak{0}}$ (resp. $\mathfrak{I}^{\mathfrak{c}}_{\mathfrak{0},\mathfrak{symm}}$) preserving top and bottom elements.
- **Note**: Unlike Remark 4.6 (line 1949) and Proposition 4.1 (`|X| = δ > 1`, line 1378), Corollary 4.7 omits the hypothesis that $\mathbf{X}$ is nontrivial (contains at least two distinct elements, so $\bot < \top$). On a one-element bounded algebra, any $\bot$- and $\top$-preserving map forces $\bot_{\mathbf{Y}} = \top_{\mathbf{Y}}$, so the target algebra $\mathbf{Y}$ must also be trivial, whereas dense chains require at least two distinct elements.
- **Lean 4 counterexample**: In [`BoundedDensification.lean`](Papers/arxiv_2312_05845/BoundedDensification.lean), `punitBoundedFLeAlgebra` equips `PUnit` with its canonical bounded odd involutive idempotent-symmetric $\mathrm{FL}_e$-chain structure, and theorem `cor4_6_counterexample` proves that `PUnit` is countable and belongs to $\mathfrak{I}^{\mathfrak{c}}_{\mathfrak{0},\mathfrak{symm}} \subseteq \mathfrak{I}^{\mathfrak{c}}_{\mathfrak{0}}$, yet admits no `BoundedFLeEmbedding` into any densely ordered (`IsDenseOrder`, hence `Nontrivial`) bounded chain.
- **Sharp amended statements**: Requiring `[Nontrivial X]` (included in `IsIULfpChain X`) yields `exists_countable_bounded_dense_iulFpChain` and `exists_countable_bounded_dense_idempSymm_iulFpChain` in [`BoundedDensification.lean`](Papers/arxiv_2312_05845/BoundedDensification.lean).

## Source & Attribution

- **Title**: *Densification in classes of involutive commutative residuated lattices*
- **Author(s)**: Sándor Jenei
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2312.05845 (`arXiv:2312.05845v1`); arXiv math.LO (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes all compiled mathematical definitions, lemmas, propositions, theorems, corollaries, and remarks in `IULfp_SSC.tex` (lines `1–2062`, excluding `%`-commented passages, `\begin{comment}...\end{comment}` blocks, and post-`\end{document}` draft text at lines `2064–4423`).
- **Namespace**: Every Lean declaration resides strictly inside `namespace Papers.arxiv_2312_05845`.

## Canonical Upstream Carriers

The formalization states algebraic, order-theoretic, and model-theoretic results directly on shared upstream carriers:
- `CommResiduatedLattice`, `NormalDeductiveFilter`, `ResiduatedCon`, `residuatedConOrderIso` (`PaperLib.Logic.NonClassical.ResiduatedLattice`)
- `DedekindCut` (`PaperLib.Order.Lattice.MacNeilleCompletion`)
- `FirstOrder.Language.Variety`, `FirstOrder.Language.Quasivariety`, `IsSubdirectlyIrreducible`, `exists_subdirect_representation` (`PaperLib.ModelTheory.UniversalAlgebra.{Variety,Quasivariety,Subdirect,TermAlgebra}`)
- Mathlib `unitInterval`, `Order.iso_of_countable_dense`, `Prod.Lex`, `FirstOrder.Language.DirectLimit`, `Set.Countable.substructure_closure`.

## Module Architecture & Section Mapping

| Module | Source Location (`IULfp_SSC.tex`) | Key Formalized Content |
|---|---|---|
| [`Papers/arxiv-2312.05845/FLeAndBunch.lean`](Papers/arxiv_2312_05845/FLeAndBunch.lean) | Section 2 (lines 424–565) | Neighbors `upperNeighbor`/`lowerNeighbor`, `IsDiscretelyOrdered`, `FLeAlgebra`, `BoundedFLeAlgebra`, `IsInvolutiveFLe`, `IsOddFLe`, `IsEvenFLe`, `IsIdempSymmetric`, `DirectSystem`, `BunchOfLayerGroups` (`DEFbunch`). |
| [`Papers/arxiv-2312.05845/ChainToBunch.lean`](Papers/arxiv_2312_05845/ChainToBunch.lean) | Section 3, Thm. 3.1(A) (lines 574–683) | Positive-idempotent skeleton `Skeleton`, partition `partOfSkeleton`, layers `layerSet`, invertible subgroups `invertibleSubPred`, dotted sets `dotSet`, ordered layer groups `LayerGroupCarrier`, and bunch construction `chainToBunch`. |
| [`Papers/arxiv-2312.05845/BunchChainCarrier.lean`](Papers/arxiv_2312_05845/BunchChainCarrier.lean) | Section 3, Thm. 3.1(B) (lines 707–779, 892–1120) | Layered carrier `ChainCarrier`, transition extensions `zeta`/`rho`, linear order `instLinearOrderChainCarrier`, direct-system order `jenReprLt`, and equivalence proof `(I)`. |
| [`Papers/arxiv-2312.05845/BunchToChain.lean`](Papers/arxiv_2312_05845/BunchToChain.lean) | Section 3, Thm. 3.1(B) (lines 783–868, 1121–1299) | Monoidal product `szorzatJOL`, residuation, residual complement, involutive $\mathrm{FL}_e$-chain structure on `ChainCarrier`, odd/even classification, and equivalences `(II)–(III)`. |
| [`Papers/arxiv-2312.05845/FLeVariety.lean`](Papers/arxiv_2312_05845/FLeVariety.lean) | Sections 2 & 4 (lines 431–458, 552–565, 1378–1380) | First-order algebraic languages `FLeLanguage`/`BoundedFLeLanguage` and equational varieties $\mathfrak{I}_0$, $\mathfrak{I}^{\mathfrak{sl}}_0$, $\mathfrak{I}^{\mathfrak{sl}}_{0,\mathfrak{symm}}$, bounded odd involutive $\mathrm{FL}_e$, and $\mathbf{IUL}^{fp}$ (`iulFpVariety`). |
| [`Papers/arxiv-2312.05845/Semilinearity.lean`](Papers/arxiv_2312_05845/Semilinearity.lean) | Section 2 (lines 552–565) | Blok–Pigozzi isomorphism `residuatedConOrderIsoFLe`, chain characterization of subdirectly irreducibles, Birkhoff subdirect chain decomposition, and equational characterization of `IsIdempSymmetric`. |
| [`Papers/arxiv-2312.05845/BaldiTerui.lean`](Papers/arxiv_2312_05845/BaldiTerui.lean) | Section 4, Prop. 4.1 (lines 1374–1380) | General lattice-variety densification criterion `baldi_terui_densification` (Baldi–Terui) and countable specialization `exists_countable_dense_chain_of_countable_densifiable`. |
| [`Papers/arxiv-2312.05845/BridgeAndEmbeddings.lean`](Papers/arxiv_2312_05845/BridgeAndEmbeddings.lean) | Section 3, Thm. 3.1(C) (lines 870–890) | Odd/even preservation under `FLeEmbedding`/`FLeIso` and roundtrip isomorphisms `bunchIsoChainToBunch`, `fleIsoChainToBunch`. |
| [`Papers/arxiv-2312.05845/BunchEmbeddings.lean`](Papers/arxiv_2312_05845/BunchEmbeddings.lean) | Section 3, Cor. 3.2 (lines 1304–1367) | `BunchEmbedding`–`FLeEmbedding` equivalence, amended Corollary 3.2 (`cor3_2_repaired_iff`), and counterexample `cor3_2_counterexample`. |
| [`Papers/arxiv-2312.05845/MacNeilleFLe.lean`](Papers/arxiv_2312_05845/MacNeilleFLe.lean) | Section 4 (lines 1995–2015) | Dedekind–MacNeille completion of involutive/odd/linear $\mathrm{FL}_e$-algebras, `unitInterval` transport with supremum formula, and Remark 4.9 (`remark4_8_not_isIdempSymmetric_macneille` on $\mathbb{Z} \lex \mathbb{R}$). |
| [`Papers/arxiv-2312.05845/BunchExtensions.lean`](Papers/arxiv_2312_05845/BunchExtensions.lean) | Section 4, Lem. 4.3 (lines 1384–1490) | `BunchExtension`, $\mathcal{X}_{v^\star}$ (`insertAboveBunch`), repaired $\mathcal{X}_{v_\star}$ (`insertBelowBunch`), Lemma 4.3, exact `(v1)–(v5)` domain theorem (`literalInsertBelow_isBunch_iff`), and counterexample `lem4_2_counterexample`. |
| [`Papers/arxiv-2312.05845/Densification.lean`](Papers/arxiv_2312_05845/Densification.lean) | Section 4, Thm. 4.4 & Cor. 4.5 (lines 1695–1944) | Non-densifiability of classes containing even chains, densifiability of $\mathfrak{I}^{\mathfrak{sl}}_0$ and $\mathfrak{I}^{\mathfrak{sl}}_{0,\mathfrak{symm}}$, and countable dense chain embeddings (Corollary 4.5). |
| [`Papers/arxiv-2312.05845/BoundedDensification.lean`](Papers/arxiv_2312_05845/BoundedDensification.lean) | Section 4, Rem. 4.6 & Cor. 4.7 (lines 1946–1986) | Top-layer boundedness characterization (Remark 4.6), densifiability of `iulFpVariety` and `boundedIdempSymmIulFpVariety`, amended Corollary 4.7 (`exists_countable_bounded_dense_iulFpChain`), and `PUnit` counterexample `cor4_6_counterexample`. |
| [`Papers/arxiv-2312.05845/StandardCompleteness.lean`](Papers/arxiv_2312_05845/StandardCompleteness.lean) | Section 1 (lines 386–389) & Section 4, Thm. 4.8 (lines 1990–2006) | Cantor isomorphism to $\mathbb{Q} \cap [0,1]$, MacNeille extension onto `unitInterval`, strong standard completeness of $\mathbf{IUL}^{fp}$ (equational `strong_standard_completeness_iulFp_iff` and logical `strong_standard_completeness_iulFp_logic_iff`), and strong standard completeness of $\mathfrak{I}^{\mathfrak{sl}}_0$ via top-layer compactification. |
| [`Papers/arxiv_2312_05845/`](Papers/arxiv_2312_05845/) | — | Root barrel module re-exporting all 14 submodules. |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2312_05845'
lake exe axioms --module 'Papers.arxiv_2312_05845'
```
