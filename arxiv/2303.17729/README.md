# Bethe Ansatz and Rogers-Ramanujan-Type Identities (`arXiv:2303.17729v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sergey M. Sergeev, *"Bethe Ansatz and Rogers-Ramanujan-type identities"*,
`arXiv:2303.17729v1` (`math-ph` / `math.MP`, 2023).

## Formalization Notes

Source version: Sergey M. Sergeev, *"Bethe Ansatz and Rogers-Ramanujan-type identities"*,
`arXiv:2303.17729v1` (`main.tex`).

### 1. Exponent Sign in the Unilateral Expansion of $H'(q x)$ (`main.tex`, line 214)

- **Location in `arXiv:2303.17729v1`**: Eq. (19) (`main.tex`, line 214, unlabeled `\begin{equation}`
  following Eq. (17)).
- **Printed formula**:
  $$
  H'(q x) = \kappa (1 - \omega^{-1} q^S \xi^N) Q'(q x) (\xi / x; q)_\infty^N
    \sum_{n=0}^\infty \frac{(\omega^{-1} q^S \xi^N)^n}{Q'(q^{n+1} x) Q'(q^n x)}
      \frac{(1 / (\xi x); q)_n^N}{(\xi / x; q)_n^N}.
  $$
- **Note**: Telescoping the dual Wronskian relation in Eq. (15) (`main.tex`, line 189),
  $$
  H'(y) Q'(y / q) - \omega^{-1} q^S (\xi - q / y)^N H'(y / q) Q'(y)
    = \kappa (1 - \omega^{-1} q^S \xi^N) (q \xi / y; q)_\infty^N,
  $$
  along $y = q^{1-n} x \to \infty$ (where $H'(y) \to 1$ and $Q'(y) \to \kappa$ because $|q| < 1$)
  produces the negative-power denominator $Q'(q^{-n} x) Q'(q^{1-n} x)$ rather than
  $Q'(q^{n+1} x) Q'(q^n x)$. Substituting $x \mapsto x / q$ and reindexing $n = m + 1 \ge 1$ in
  this repaired expansion also matches the negative-index summands $k = -(m + 1) < 0$ of the
  bilateral identity Eq. (20) (`main.tex`, lines 218–220), since
  $Q(q^{-m-2} x) Q(q^{-m-1} x)$ corresponds to $Q'(q^{-(m+1)}(x/q)) Q'(q^{1-(m+1)}(x/q))$.
- **Compiling counterexample**: `Papers.arxiv_2303_17729.printed_eq19_counterexample` in
  `Papers/arxiv_2303_17729/SpectralExamples.lean` instantiates all standing assumptions of the
  paper at $N = 1$, $S = 1$, $q = 1 / 4$, $\xi = 1 / 8$, $\omega = -1$, $Q(x) = 1 - x$,
  $t(x) = \frac{31}{32}(1 + x)$, and $x = 2$ ($|q| < 1$, $|\xi| < 1$, $|\omega^{\pm 1} q^S \xi^N|
  = 1 / 32 < 1$, and nonvanishing denominators at all shifts). Because $(\xi x)^{-1} = 4 = q^{-1}$,
  both the printed series and the telescoped series terminate after $n = 1$; their $n = 0$ terms
  agree, while their $n = 1$ denominators evaluate to $Q'(1/8) Q'(1/2) = 7$ versus
  $Q'(8) Q'(2) = 7 / 16$, proving that the printed right-hand side does not equal $H'(q x)$.
- **Amended formalization**: Proved in `Papers.arxiv_2303_17729.hasSum_auxHPrime_qPochhammer`
  and `Papers.arxiv_2303_17729.auxHPrime_eq_tsum_qPochhammer` in
  `Papers/arxiv_2303_17729/UnilateralSeries.lean` with denominator $Q'(q^{-n} x) Q'(q^{1-n} x)$.

## Source & Attribution

- **Title**: *Bethe Ansatz and Rogers-Ramanujan-type identities*
- **Author(s)**: Sergey Sergeev
- **Copyright**: Copyright © 2023 Sergey Sergeev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.17729 (`arXiv:2303.17729v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every mathematical definition, matrix-product representation, Jacobi $\theta$-function
factorization, spectral equivalence, and unilateral/bilateral $q$-hypergeometric identity in
`arXiv:2303.17729v1` (`main.tex`) is formalized and proved with zero
`sorry` placeholders. One exponent sign typo in the printed denominator of the unilateral expansion
for $H'(q x)$ (`main.tex` line 214) is documented with a compiling counterexample
(`Papers.arxiv_2303_17729.printed_eq19_counterexample`) and proved in amended form; see
`## Formalization Notes`.

## Module Map

All paper-specific declarations reside in `namespace Papers.arxiv_2303_17729` and are exported
by `Papers/arxiv_2303_17729/`:

- `Papers/arxiv_2303_17729/BaxterEquations.lean` — Baxter's $TQ$-equation (Eq. (1)),
  auxiliary transfer-matrix polynomial characterization (Eq. (2), `mkTransferPoly_injective`),
  dual polynomial $Q'(x)$ and dual transfer rational function $t'(x)$, Bethe Ansatz equations
  (Eq. (4)), existence and uniqueness of the transfer matrix solving Baxter's $TQ$-equation
  from the Bethe Ansatz equations or $S$ distinct Bethe roots, and the dual Baxter equation for
  $(t', Q')$.
- `Papers/arxiv_2303_17729/AuxiliarySeries.lean` — Auxiliary $q$-difference equations
  (Eq. (5)), recursive Taylor/Laurent coefficients $h_n$ and $h'_n$, power-series convergence,
  global holomorphy on $\mathbb{C}$ and $\mathbb{C} \setminus \{0\}$, and uniqueness of $H(x)$ and
  $H'(x)$, together with entrywise convergence of the semi-infinite matrix products
  $L(x) L(q x) L(q^2 x) \cdots$ and $\cdots L'(x/q^2) L'(x/q) L'(x)$ to rank-$1$ matrices built from
  $H$ and $H'$.
- `Papers/arxiv_2303_17729/SpectralEquivalence.lean` — The Wronskian $\Theta(x)$ of $H$ and $H'$,
  its quasi-periodicity $\Theta(x) = \omega (-x)^N \Theta(q x)$, its Jacobi $\theta$-product
  factorization $\Theta(x) = \Theta_0 \prod_{k=0}^{N-1} \theta_q(x / z_k)$ with
  $\prod_{k=0}^{N-1} z_k = \omega^{-1}$ (via `PaperLib.NumberTheory.QSeries.ThetaFactorization`
  and root-uniqueness `wronskianTheta_theta_factorization_of_roots`), its doubly-infinite matrix
  product realization, the Wronskians of $(H, Q)$ and $(H', Q')$ (Eq. (15)), the
  $\theta$-ratio formula for $Q(x)$ (Eq. (16)), the direct implication from Baxter's
  $TQ$-equation to `SpectralBAE2` (Eq. (17)), and elimination of $\kappa'$ into $N - 1$
  ratio equations (`spectralBAE2_iff_eliminated_kappaPrime`).
- `Papers/arxiv_2303_17729/SpectralCandidate.lean` — The meromorphic candidate $F(x)$ from
  Eq. (16), its $TQ$-difference identity away from the zeros of $\Theta(x)$, algebraic
  Wronskian-numerator shift identities propagating `SpectralBAE2` across all $q$-shifts
  $\{q^m z_k\}_{m \in \mathbb{Z}}$, and removable-singularity extension across simple $\theta$-zeros
  on $\mathbb{C} \setminus \{0\}$.
- `Papers/arxiv_2303_17729/SpectralConverse.lean` — Removable-singularity analysis at $x = 0$,
  polynomial growth at $x = \infty$ and Liouville's theorem, and the converse spectral equivalences
  (`spectralBAE2_implies_baxterTQEquation_full` and `spectralBAE2_implies_baxterTQEquation_of_roots`)
  constructing a polynomial $Q(x)$ of degree at most $S$ (with $Q(0) = 1$, exact degree
  $\deg Q = S$ for $\kappa' \ne 0$, and solving both `BaxterTQEquation` and `BetheAnsatzEquations`)
  from a solution $\{z_k\}$ of `SpectralBAE2`.
- `Papers/arxiv_2303_17729/UnilateralSeries.lean` — Telescoping derivations of the unilateral
  $q$-hypergeometric expansions of $H(x/q)$ and $H'(q x)$ (`main.tex` lines 210 and 214) and the
  bilateral shifted $q$-Pochhammer symbol $(a; q)_n$ (`qPochhammerInt`) for $n \in \mathbb{Z}$.
- `Papers/arxiv_2303_17729/RogersRamanujanIdentities.lean` — The bilateral $q$-hypergeometric
  summation identity Eq. (20), its $N = 1, S = 0, Q(x) = 1$ specialization to Ramanujan's
  ${}_1\psi_1$ summation (Abstract and line 222, including `ramanujan_psi11_eq_betheAnsatz_N1_S0`
  and the explicit evaluation of $\Theta_0$), and the general bilateral basic hypergeometric series
  $\psi(x)$ and pole-cleared function $W(x)$ with their $q$-difference equations and theta-product
  specialization bridge (Eq. (21) and lines 232–238).
- `Papers/arxiv_2303_17729/SpectralExamples.lean` — Explicit constructive non-vacuity witnesses
  jointly inhabiting the hypotheses and conclusions of the direct/converse spectral equivalences,
  the bilateral $q$-hypergeometric identity, Ramanujan's ${}_1\psi_1$ specialization, and the
  general bilateral $q$-difference system, together with the compiling counterexample for the
  exponent sign typo in `main.tex` line 214.

In addition, the general holomorphic multiplicative factorization theorem for solutions of
$f(x) = \omega (-x)^N f(q x)$ on $\mathbb{C} \setminus \{0\}$ into products of Jacobi
$\theta$-functions (`QSeries.exists_eq_const_mul_prod_qTheta`) and simple-zero derivative formula
(`QSeries.hasDerivAt_prod_qTheta_ne_zero`) reside in
`PaperLib/NumberTheory/QSeries/ThetaFactorization.lean`.
