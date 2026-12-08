# Formalization of Chaber--Pol (`arXiv:2305.10797v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A remark on Fremlin-Miller theorem concerning the Menger property and Michael concentrated sets*
- **Author(s)**: Jozef Chaber, Roman Pol
- **Copyright**: Copyright © 2023 Jozef Chaber, Roman Pol (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.10797 (`arXiv:2305.10797v1`); arXiv math.GN (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This directory contains a complete, `sorry`-free Lean 4 formalization of the main theorem and full proof of Józef Chaber and Roman Pol, *A remark on Fremlin--Miller theorem concerning the Menger property and Michael concentrated sets* (`arXiv:2305.10797v1`), verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

**Main Theorem (`exists_subset_all_finite_powers_menger_not_subset_isSigmaCompact`)**: Let $X$ be a nonempty completely metrizable, separable topological space containing no compact subset with nonempty interior. Then there exists a subset $M \subseteq X$ such that every finite power $M^m$ ($m \in \mathbb{N}$) has the Menger property, while $M$ is not contained in any $\sigma$-compact subset of $X$ (and in particular, $M$ itself is not $\sigma$-compact).

The formalization faithfully reproduces both cardinal-characteristic cases of the paper's proof:

1. **Case $\mathfrak{b} < \mathfrak{d}$**: A proper continuous surjection $f : \mathbb{N}^{\mathbb{N}} \twoheadrightarrow X$ maps an unbounded set $B \subseteq \mathbb{N}^{\mathbb{N}}$ of cardinality $\mathfrak{b}$ onto $M = f(B)$. Every finite power $M^m$ has cardinality at most $\max(\mathfrak{b}, \aleph_0) = \mathfrak{b} < \mathfrak{d}$ and hence is Menger by the Fremlin--Miller theorem, whereas any $\sigma$-compact $F \subseteq X$ has $\sigma$-compact preimage $f^{-1}(F) \subseteq \mathbb{N}^{\mathbb{N}}$ dominated by a single function $t \in \mathbb{N}^{\mathbb{N}}$, preventing $M \subseteq F$.
2. **Case $\mathfrak{b} = \mathfrak{d}$**: Fixing a countable dense subset $Q \subseteq X$ and enumerating all $\sigma$-compact subsets of $X$ as $\{F_\alpha : \alpha < \mathfrak{d}\}$ and all $G_\delta$ subsets of finite powers $X^m$ ($m \ge 1$) containing $Q^m$ as $\{G_\xi : \xi < \mathfrak{d}\}$ (indexed in $X^{m_\xi}$), transfinite recursion constructs $B = \{x_\alpha : \alpha < \mathfrak{d}\} \subseteq X$ such that $x_\alpha \notin F_\alpha$ and every tuple in $(Q \cup \{x_\beta : \beta \le \alpha\})^m$ outside the constant-coordinate hyperplanes $w_k = c$ ($c \in Q \cup \{x_\beta : \beta < \alpha\}$) lies in $G_\xi$ for every $\alpha \ge \xi$. Setting $M = Q \cup B$, induction on $m$ proves that $L \times M^m$ is Menger for every second-countable space $L$ with $|L| < \mathfrak{d}$ (splitting each open cover into even and odd indices and applying the union bound for fewer than $\mathfrak{b} = \mathfrak{d}$ Menger subspaces), yielding that $M^m$ is Menger for all $m \in \mathbb{N}$ while $M \not\subseteq F_\alpha$ for all $\alpha < \mathfrak{d}$.

## Module Map

- [`Papers/arxiv_2305_10797/`](Papers/arxiv_2305_10797/): public root module re-exporting all submodules below.
- [`Papers/arxiv_2305_10797/MengerFremlinMiller.lean`](Papers/arxiv_2305_10797/MengerFremlinMiller.lean): `IsMengerSpace` (alias for `Topology.IsMengerSpace` from `PaperLib.Topology.SelectionPrinciples.StarSelection`), equivalence with `Topology.HasFinSelection` on `Topology.properOpenCovers`, closure under continuous images, homeomorphisms, closed subspaces, countable unions, and $\sigma$-compactness, the Fremlin--Miller criterion $|Y| < \mathfrak{d} \implies \text{Menger}$, and existence of a scale of length $\mathfrak{d}$ when $\mathfrak{b} = \mathfrak{d}$.
- [`Papers/arxiv_2305_10797/PolishPerfectImages.lean`](Papers/arxiv_2305_10797/PolishPerfectImages.lean): eventually bounded subsets `eventuallyLeSet t` of $\mathbb{N}^{\mathbb{N}}$, $\sigma$-compact domination in $\mathbb{N}^{\mathbb{N}}$, existence of a proper continuous surjection $\mathbb{N}^{\mathbb{N}} \twoheadrightarrow X$ for nonempty Polish $X$ without compact sets of nonempty interior (via a Suslin/Lusin scheme of closed sets with empty interior), uncountability of nonempty Polish spaces without compact sets of nonempty interior, and enumeration of $G_\delta$ sets in $X^m$.
- [`Papers/arxiv_2305_10797/MichaelConcentration.lean`](Papers/arxiv_2305_10797/MichaelConcentration.lean): coordinate-merging and $G_\delta$ fiber/projection operations on $X^m$, the cardinality lower bound $\mathfrak{c} \le |G \setminus F|$ for dense $G_\delta$ sets $G$ and $\sigma$-compact sets $F$ in nonempty Polish spaces without compact sets of nonempty interior, and the transfinite construction of the Michael concentrated set $M = Q \cup B$.
- [`Papers/arxiv_2305_10797/MainTheorem.lean`](Papers/arxiv_2305_10797/MainTheorem.lean): union of strictly fewer than $\mathfrak{b}$ Menger subspaces of a second-countable space, constant-coordinate hyperplane homeomorphisms, inductive proof that $L \times M^m$ is Menger for $|L| < \mathfrak{d}$, the universe-polymorphic main theorem `exists_subset_all_finite_powers_menger_not_subset_isSigmaCompact`, its corollary `exists_subset_all_finite_powers_menger_not_isSigmaCompact`, and a Baire-space non-vacuity witness `exists_subset_all_finite_powers_menger_not_subset_isSigmaCompact_baire`.

## Source Correspondence

All declarations live in `namespace Papers.arxiv_2305_10797`.

| Source (`main.tex`, `arXiv:2305.10797v1`) | Lean Declaration | Module |
| :--- | :--- | :--- |
| `main.tex`, lines 36--39 (Menger property definition & closure) | `IsMengerSpace`, `IsMengerSpace.image`, `IsMengerSpace.of_isClosed`, `IsMengerSpace.iUnion`, `SigmaCompactSpace.isMengerSpace` | `MengerFremlinMiller.lean` |
| `main.tex`, lines 43--44 (Fremlin--Miller $|Y| < \mathfrak{d} \implies$ Menger) | `isMengerSpace_of_mk_lt_dominatingNumber` | `MengerFremlinMiller.lean` |
| `main.tex`, lines 58--61 (Main Theorem) | `exists_subset_all_finite_powers_menger_not_subset_isSigmaCompact` | `MainTheorem.lean` |
| `main.tex`, lines 60--61 (Corollary: $M$ not $\sigma$-compact) | `exists_subset_all_finite_powers_menger_not_isSigmaCompact` | `MainTheorem.lean` |
| `main.tex`, lines 75--77 & 97--122 (Scale & $G_\delta$ enumeration under $\mathfrak{b} = \mathfrak{d}$) | `exists_scale_of_boundingNumber_eq_dominatingNumber`, `exists_gdelta_scale_enumeration` | `MengerFremlinMiller.lean`, `PolishPerfectImages.lean` |
| `main.tex`, lines 80--83 & 100--103 ($\sigma$-compact subsets of $\mathbb{N}^{\mathbb{N}}$ and $F_\alpha = f(F(t_\alpha))$) | `exists_subset_eventuallyLeSet_of_isSigmaCompact`, `exists_idx_subset_image_eventuallyLeSet_of_isSigmaCompact` | `PolishPerfectImages.lean` |
| `main.tex`, lines 88--89 (Proper surjection $\mathbb{N}^{\mathbb{N}} \twoheadrightarrow X$) | `exists_isProperMap_surjective_baire` | `PolishPerfectImages.lean` |
| `main.tex`, lines 124--134 & 146--182 (Transfinite construction of Michael concentrated set) | `continuum_le_mk_diff_isSigmaCompact_of_dense_isGδ`, `exists_michael_concentrated_set` | `MichaelConcentration.lean` |
| `main.tex`, lines 136--140 (Union of $< \mathfrak{b}$ Menger subspaces & inductive proof that $L \times M^m$ is Menger) | `isMengerSpace_iUnion_of_mk_lt_boundingNumber`, `isMengerSpace_prod_fin_power_of_concentration` | `MainTheorem.lean` |
| Non-vacuity witness on $\mathbb{N}^{\mathbb{N}}$ | `exists_subset_all_finite_powers_menger_not_subset_isSigmaCompact_baire` | `MainTheorem.lean` |

## Formalization Notes

None.

## Scope & Verification Notes

- All theorems in `Papers/arxiv_2305_10797/` are proved unconditionally from standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.
- The main theorem `exists_subset_all_finite_powers_menger_not_subset_isSigmaCompact` is proved directly and universe-polymorphically over `{X : Type u}` (with the Hilbert-cube compactification $Z \subseteq [0, 1]^{\mathbb{N}}$ constructed in `PolishPerfectImages.lean` for $g_m : \mathbb{N}^{\mathbb{N}} \twoheadrightarrow Z^m \setminus Q^m$).
