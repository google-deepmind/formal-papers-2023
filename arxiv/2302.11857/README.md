# Supertraces on Queerified Algebras (`arXiv:2302.11857v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Dimitry Leites and Irina Shchepochkina, *"Supertraces on queerified algebras"* (`arXiv:2302.11857v1`, *Arnold Math. J.* 10 (2024), 309–321), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Supertraces on queerified algebras*
- **Author(s)**: Dimitry Leites, Irina Shchepochkina
- **Copyright**: Copyright © 2023 Dimitry Leites, Irina Shchepochkina (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.11857 (`arXiv:2302.11857v1`); DOI: https://doi.org/10.1007/s40598-023-00232-7; Arnold Math. J. V.10, (2024) 309--321 (Rank #176)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

1. **Section 2, Theorem 2.1, Case 3 (`\label{2.2}`, `main.tex`, line 246 of `arXiv:2302.11857v1`)**:
   - In the Case 3 spanning table (`lines 238–241`), the $(1, 0)$-homogeneous generators are $[x, \Pi(a)] = \Pi(xa - ax)$ and $[a, \Pi(x)] = \Pi(ax + xa)$ ($x \in A_{\bar 0}$, $a \in A_{\bar 1}$). Over a ring $R$ with $2$ invertible, taking $\frac{1}{2}([a, \Pi(x)] \pm [x, \Pi(a)])$ produces both $\Pi(xa)$ and $\Pi(ax)$ in $\mathfrak{u}_{\bar 1, \bar 0}$. For unital associative superalgebras (line 248), $A_{\bar 0} \cdot A_{\bar 1} + A_{\bar 1} \cdot A_{\bar 0} = A_{\bar 1}$, whereas for general non-unital associative superalgebras $A_{\bar 1} \cdot A_{\bar 0}$ need not lie in $A_{\bar 0} \cdot A_{\bar 1}$ (line 246).
   - `Papers.arxiv_2302_11857.case3_derivedSubmodule_inf_one_zero_of_invertible_two` proves the sharp identity $\mathfrak{u}_{\bar 1, \bar 0} = \Pi(A_{\bar 0} \cdot A_{\bar 1} + A_{\bar 1} \cdot A_{\bar 0})$ for general (possibly non-unital) associative superalgebras with $2$ invertible, `Papers.arxiv_2302_11857.case3_unital_derivedSubmodule_inf_one_zero` recovers $\mathfrak{u}_{\bar 1, \bar 0} = \Pi(A_{\bar 1})$ in the unital case (line 248), and `Papers.arxiv_2302_11857.Case3CounterexampleAlg` (`Papers.arxiv_2302_11857.case3Counterexample_errata_field`, `Papers.arxiv_2302_11857.case3Counterexample_errata_rat`, `Papers.arxiv_2302_11857.case3Counterexample_errata_algClosureRat`) provides an explicit $6$-dimensional parity-dependent non-unital associative superalgebra inside $\mathrm{Mat}(2\mid 2, K)$ where $\mathfrak{u}_{\bar 1, \bar 0} \neq \Pi(A_{\bar 0} \cdot A_{\bar 1})$.
2. **Section 2 TeX section labels (`main.tex`, lines 197 and 217)**:
   - Case 2 carries `\label{2.3}` and Case 3 carries `\label{2.2}`.
3. **Section 3.1, Theorem 3.1.1 (`\label{ThM}`, `[Mon, Th. 3.8]`, `main.tex`, lines 263–268)**:
   - `Papers.arxiv_2302_11857.isSimpleLieSuperalgebra_sl` makes explicit the noncommutativity condition $\exists x, y \in A,\; xy \neq yx$, ensuring that $(A^S)^{(1)} \not\subseteq Z$ and $SL(A)$ is non-abelian (hence simple rather than trivial).

## Scope

- **Sections 1–2 (`Queerification`, `SupertraceGeneralities`, `QueerSuperBigrading`)**: Complete formalization of Lie traces, supertraces, parity splitting, associative/Lie queerifications $Q(A)$ and $\mathfrak{q}(A)$, and Theorem 2.1 Cases 1, 2, and 3 for general non-unital and unital associative algebras/superalgebras, together with the queertrace classification on $\mathfrak{q}(n)$ and the non-unital Case 3 counterexample and sharp repair.
- **Section 3.1 (`Applications`, `CliffordSuperalgebra`, `Montgomery*`)**: Complete formalization of the block embedding `\label{.1}` ($\mathfrak{q}(n) \hookrightarrow \mathfrak{gl}(n\mid n)$), $\mathrm{Mat}(p\mid q)$ and $\mathfrak{q}(\mathrm{Mat}(p\mid q))$ supertrace uniqueness, the graded isomorphism $\mathrm{Cl}(2n) \simeq \mathrm{Mat}(2^{n-1}\mid 2^{n-1})$ ($n \ge 1$) and supertrace classification on $\mathrm{Cl}(2n)$ and $\mathfrak{q}(\mathrm{Cl}(2n))$, and a complete proof of **Montgomery's Simplicity Theorem** (`\label{ThM}`, `[Mon, Th. 3.8]`, with condition `\label{Cond}`) in arbitrary characteristic $p \neq 2$, instantiated on $W_\sigma$, $W_n$ ($1 \le n$), and purely even $\mathrm{Mat}_n$, alongside the sharpness counterexample $\mathrm{Mat}(1\mid 1)$.
- **Sections 3.2–3.3 (`ComplexSizeAndSymplectic`)**: General algebraic characterizations of the Bernstein trace (`\tr(1) = \lambda` when $A^L = \mathbb{K}\cdot 1 \oplus [A^L, A^L]$) and exact supertrace-dimension transfer for quotiented/ungraded/super algebras, together with instantiations on $\mathrm{Mat}(p\mid q)$ and $\mathfrak{q}(\mathrm{Mat}(p\mid q))$.
- **Section 3.4 (`PseudoDifferential`, `PaperLib.Algebra.OreExtension.*`)**: Algebraic $N=0$ pseudo-differential operators $\Psi = F((D^{-1}))$ and $N=1$ super-pseudo-differential operators $\Psi_1 = F_0[\xi]((D^{-1}))$, proving absence of even supertraces and existence of $\ge 1$ odd supertrace on $\mathfrak{q}(\Psi)$ and $\mathfrak{q}(\Psi_1)$ for any nonzero integration functional vanishing on derivatives, plus uniqueness ($\dim = 1$) under exactness ($\ker\int \le \mathrm{range}\,\delta$, instantiated on $K[T;T^{-1}]$).
- **Section 4 (`IntegrableSystems`, `PseudoDifferential`)**: Algebraic theory of invariant symmetric/supersymmetric bilinear forms (`b(X, Y) = \tr(XY)`), non-degenerate invariant forms (`\mathfrak{g} \simeq \mathfrak{g}^*` and `\mathfrak{g} \simeq \Pi\mathfrak{g}^*`), Lax and $(1\mid 1)$-super-Lax conservation of power functionals, and pairwise/self-involution of $\tr(L^k)$ and $\mathrm{qtr}(L^k)$ under the KKS Poisson bracket and odd antibracket, including infinite-dimensional KdV/Schrödinger witnesses.
- **Section 5 (`SuperTensor`, `WeylSupertrace`, `WeylSupertraceUniqueness`)**: General Facts 1 and 2 on graded tensor products, Alexey Lebedev's `1/(x+1)` even supertrace on $W_n$, uniqueness $W_n = \mathbb{K}\cdot 1 \oplus [W_n, W_n]_s$, non-existence of ungraded Lie traces on $W_\sigma$, and vanishing of all supertraces on $\mathfrak{q}(W_\sigma)$.

## Module Map

### Supporting Library Modules (`PaperLib`)

| Module | Summary |
| :--- | :--- |
| `PaperLib/Algebra/OreExtension/AdlerPseudoDifferential.lean` | Laurent-series pseudo-differential operators `F((D⁻¹))`, Adler residue and integral traces, quotient trace, and exact-antiderivative uniqueness |
| `PaperLib/Algebra/OreExtension/SuperPseudoDifferential.lean` | $N = 1$ super-pseudo-differential operators `F₀[ξ]((D⁻¹))` via `2 × 2` blocks over `F₀((D⁻¹))`, Manin–Radul even supertrace, and odd vanishing |

### Paper Modules (`Papers.arxiv_2302_11857`)

| Module | Source Section / Labels | Summary |
| :--- | :--- | :--- |
| `Papers/arxiv_2302_11857/` | — | Top-level entry module re-exporting all 16 paper modules |
| `Papers/arxiv_2302_11857/Queerification.lean` | §1 | Lie traces, supertraces, parity splitting, `Q(A)`, `q(A)`, and Case 1/2/3 bracket tables |
| `Papers/arxiv_2302_11857/SupertraceGeneralities.lean` | §2 Thm. 2.1 Cases 1–2 | Non-unital and unital Case 1/2 classifications and `q(n)` queertrace uniqueness |
| `Papers/arxiv_2302_11857/QueerSuperBigrading.lean` | §2 Thm. 2.1 Case 3 | Bigraded supercommutant cells, odd supertrace equivalence, unital specialization, and line 246 counterexample |
| `Papers/arxiv_2302_11857/Applications.lean` | §1.2 `\label{.1}`, §3.1 (`Mat(p\|q)`) | Block embedding `q(n) ↪ gl(n\|n)`, graded transport, and `Mat(p\|q)` / `q(Mat(p\|q))` supertraces |
| `Papers/arxiv_2302_11857/CliffordSuperalgebra.lean` | §3.1 (`Cl(2n)`) | Graded isomorphism `Cl(2n) ≃ Mat(2^{n-1}\|2^{n-1})` (`n ≥ 1`) and supertraces on `Cl(2n)` and `q(Cl(2n))` |
| `Papers/arxiv_2302_11857/ComplexSizeAndSymplectic.lean` | §3.2, §3.3 | Bernstein trace characterization (`tr(1) = λ`) and exact supertrace-dimension transfer |
| `Papers/arxiv_2302_11857/PseudoDifferential.lean` | §3.4, §4 | Supertraces on `q(Ψ)` and `q(Ψ₁)`, Laurent-polynomial uniqueness witnesses, and KdV integrals |
| `Papers/arxiv_2302_11857/MontgomeryGradedStructure.lean` | §3.1 Thm. 3.1.1 | Graded two-sided ideals, quotient Lie superalgebras, supercenter field structure, and centralizer lemma |
| `Papers/arxiv_2302_11857/MontgomeryStep4.lean` | §3.1 Thm. 3.1.1 | Step 4: graded Lie ideals of `[A, A]_s` abelian modulo `Z` lie in `Z` (all chars `≠ 2`) |
| `Papers/arxiv_2302_11857/MontgomeryStep3.lean` | §3.1 Thm. 3.1.1 | Step 3: dichotomy `U ≤ Z ∨ U = [A, A]_s` for graded Lie ideals of `[A, A]_s` |
| `Papers/arxiv_2302_11857/MontgomerySimplicity.lean` | §3.1 Thm. 3.1.1 | Full simplicity proof for `SL(A)` and `(A^S)^{(1)}` (when `[A, A]_s ∩ Z = ⊥`) |
| `Papers/arxiv_2302_11857/MontgomeryApplications.lean` | §3.1 | Simplicity of `SL(W_σ)`, `[W_n, W_n]_s`, and `psl_n`; sharpness counterexample `Mat(1\|1)` |
| `Papers/arxiv_2302_11857/IntegrableSystems.lean` | §4 | Invariant forms, Lax & super-Lax conservation, KKS Poisson bracket & antibracket involution |
| `Papers/arxiv_2302_11857/SuperTensor.lean` | §5.1 | General Facts 1 and 2 on Koszul-signed and ungraded tensor products |
| `Papers/arxiv_2302_11857/WeylSupertrace.lean` | §5.2 | Weight grading and Lebedev's `1/(x+1)` even supertrace on `W_1` and `W_n` |
| `Papers/arxiv_2302_11857/WeylSupertraceUniqueness.lean` | §3.1, §5.2 | Uniqueness `W_n = K·1 ⊕ [W_n, W_n]_s`, vanishing of ungraded traces on `W_σ`, and vanishing of all supertraces on `q(W_σ)` |
