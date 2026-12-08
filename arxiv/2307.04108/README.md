# Asynchronous Proportional Response Dynamics in Markets with Adversarial Scheduling

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2307.04108v2` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

Source: Yoav Kolumbus, Menahem Levy, and Noam Nisan, *Asynchronous Proportional Response Dynamics
in Markets with Adversarial Scheduling* (`arXiv:2307.04108v2`, compiled from
`camera_ready_with_prices_convergence.tex`).

### 1. Lemma 10 (Appendix C, lines 827–850)

#### Source statement and proof step

In `camera_ready_with_prices_convergence.tex` (lines 827–829), Lemma 10 states:

> For any subset of the players $v \subset \mathcal{B}$ and any bid profile $b_{-v}$ of the other
> players and for every $b_v, b'_v \in S_v$ it holds that $D(p \Vert p') \le D(b_v \Vert b'_v)$,
> with equality only when $b_v = b'_v$.

In the proof (lines 830–850):

1. For $v = \{i\}$ (lines 831–847), the proof writes $p = \theta_i + b_i$ and
   $p' = \theta_i + b'_i$ and invokes strict joint convexity of KL divergence on
   $\frac{1}{2}\theta_i + \frac{1}{2} b_i$ and $\frac{1}{2}\theta_i + \frac{1}{2} b'_i$ to conclude
   $D(p \Vert p') \le D(b_i \Vert b'_i)$ "with equality only if $b_i = b'_i$."
2. For general $v$ (lines 849–850), the proof asserts that for all $i \in v$ one has
   $D(p \Vert p') \le D(b_i \Vert b'_i)$ for the *simultaneously* updated prices $p, p'$, sums over
   $i \in v$ to claim $|v| D(p \Vert p') \le \sum_{i \in v} D(b_i \Vert b'_i) = D(b_v \Vert b'_v)$,
   and uses $D(p \Vert p') \le |v| D(p \Vert p')$.

#### Discrepancies

While the inequality $D(p \Vert p') \le D(b_v \Vert b'_v)$ itself holds unconditionally on all
feasible bid profiles with support domination (`priceKL_le_bidKLDiv`), two claims in Lemma 10 and
its proof do not hold without additional hypotheses:

1. **Equality clause ("with equality only when $b_v = b'_v$")**:
   - Even for a singleton $v = \{i\}$ ($1 = |v| < |\mathcal{B}|$) in a normalized market
     ($\sum_k B_k = 1$) with strictly positive valuations ($a_{kj} > 0$ for all $k, j$) and
     strictly positive interior bids for player $i$ ($b_{ij} > 0, b'_{ij} > 0$ for all $j$),
     equality $D(p \Vert p') = D(b_i \Vert b'_i)$ holds whenever the outside players place zero bid
     ($\theta_{ij} = 0$) on the goods where $b_i$ and $b'_i$ differ: on those coordinates
     $p_j = b_{ij}$ and $p'_j = b'_{ij}$, while on coordinates where $b_{ij} = b'_{ij}$ both terms
     have $\ln(p_j / p'_j) = \ln(b_{ij} / b'_{ij}) = 0$.
   - Similarly, when $|v| \ge 2$ and $\sum_{k \notin v} b'_{kj} = 0$ (for example $v = \mathcal{B}$
     in synchronous PRD), any two distinct profiles $b_v \ne b'_v$ whose columns inside $v$ are
     proportional ($b_{ij} p'_j = b'_{ij} p_j$ for all $i \in v, j$, e.g. identical rows across
     buyers) satisfy $b_{ij} / b'_{ij} = p_j / p'_j$ and hence $D(p \Vert p') = D(b_v \Vert b'_v)$.
2. **Multi-player proof step ($|v| D(p \Vert p') \le \sum_{i \in v} D(b_i \Vert b'_i)$)**:
   - When multiple players in $v$ change bids simultaneously, $p_j - b_{ij}$ is no longer fixed
     between $b$ and $b'$, so the single-player inequality $D(p \Vert p') \le D(b_i \Vert b'_i)$
     does not apply to the simultaneously updated prices. When $|v| = 2$ and identical strictly
     positive rows move together from $b'$ to $b \ne b'$, one has
     $0 < D(b_v \Vert b'_v) = D(p \Vert p') < 2 D(p \Vert p')$.

#### Compiling counterexamples and formalized resolution

- **Singleton counterexample** (`klCounterexample_singleton_disproof` in
  `Papers/arxiv_2307_04108/Counterexamples.lean`): in the normalized $2 \times 3$ market with
  $B = (1/2, 1/2)$ and $a_{ij} = 1/3 > 0$, taking $v = \{0\}$, $b_1 = b'_1 = (0, 0, 1/2)$,
  $b_0 = (1/8, 1/8, 1/4)$, and $b'_0 = (1/16, 3/16, 1/4)$ gives strictly positive bids on $v$ with
  $b_0 \ne b'_0$ and $D(p \Vert p') = D(b_{\{0\}} \Vert b'_{\{0\}})$.
- **Multi-player counterexample** (`klCounterexample_multiPlayer_ineq_disproof` in
  `Papers/arxiv_2307_04108/Counterexamples.lean`): on the generic normalized $2 \times 2$ market
  `genericWitnessMarket` with strictly positive valuations and $v = \{0, 1\}$, taking
  $b_0 = b_1 = (1/8, 3/8)$ and $b'_0 = b'_1 = (3/8, 1/8)$ gives strictly positive bids with
  $b \ne b'$, $D(p \Vert p') = D(b_v \Vert b'_v) > 0$, and
  $|v| D(p \Vert p') > D(b_v \Vert b'_v)$.
- **Unconditional contraction and sharp equality criteria** (`Papers/arxiv_2307_04108/SubsetUpdates.lean`):
  - `priceKL_le_bidKLDiv` proves $D(p \Vert p') \le D(b_v \Vert b'_v)$ unconditionally for all
    subsets $v \subseteq \mathcal{B}$ via the log-sum / perspective decomposition of KL divergence
    across the summands $(\theta_{vj}, (b_{ij})_{i \in v})$.
  - `priceKL_eq_bidKLDiv_iff` proves the exact necessary and sufficient condition for equality:
    $D(p \Vert p') = D(b_v \Vert b'_v)$ holds if and only if $b_{ij} = b'_{ij}$ for all $i \in v$ on
    every good $j$ with $\sum_{k \notin v} b'_{kj} > 0$ and $b_{ij} p'_j = b'_{ij} p_j$ for all
    $i \in v, j$. In particular, `priceKL_eq_bidKLDiv_iff_eq_of_pos_outside` recovers $b_v = b'_v$
    whenever $\sum_{k \notin v} b'_{kj} > 0$ on goods where $b_v$ and $b'_v$ differ.
- **No impact on Lemma 1 or downstream theorems**:
  In Lemma 1 (`potentialPhi_prdStep_sub`, `potentialPhi_lt_prdStep`), $\Phi(f_v(b)) - \Phi(b)$
  equals $(D(f_v(b)_v \Vert b_v) - D(p(f_v(b)) \Vert p(b))) + D(b_v \Vert f_v(b)_v)$. The first
  term is nonnegative by `priceKL_le_bidKLDiv`, while the second term $D(b_v \Vert f_v(b)_v)$
  comes from unique maximization in Lemma 11 and is strictly positive
  whenever $f_v(b) \ne b$. Consequently, $\Phi(f_v(b)) > \Phi(b)$ for $f_v(b) \ne b$ (and Theorem 1
  as well as all downstream convergence results) holds unconditionally without any outside-bid
  positivity assumption.

## Source & Attribution

- **Title**: *Asynchronous Proportional Response Dynamics in Markets with Adversarial Scheduling*
  (compiled TeX title: *Asynchronous Proportional Response Dynamics: Convergence in Markets with
  Adversarial Scheduling*)
- **Author(s)**: Yoav Kolumbus, Menahem Levy, Noam Nisan
- **Copyright**: Copyright © 2023 Yoav Kolumbus, Menahem Levy, Noam Nisan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.04108 (`arXiv:2307.04108v2`); arXiv cs.GT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: Formalizes every definition, lemma, proposition, theorem, corollary, and algorithm
  in Sections 1–7 and Appendices A–E of `arXiv:2307.04108v2` inside
  `namespace Papers.arxiv_2307_04108`. Section 8 (Simulations) consists solely of
  empirical simulation plots comparing convergence trajectories and contains no mathematical
  theorems or claims to formalize.
- **Valuations and strategy sets**: Consistent with Footnote 2 of Section 2, `LinearFisherMarket`
  allows general nonnegative normalized valuations $a_{ij} \ge 0$ ($\sum_j a_{ij} = 1$) with arbitrary
  positive budgets $B_i > 0$ (no normalization $\sum_i B_i = 1$ required). Results are proved both
  on `effectiveBidSet` / `effectiveBidProfileSet` (where $a_{ij} = 0 \implies b_{ij} = 0$) and on
  the full simplex `bidSet` / `bidProfileSet` (both under $a_{ij} > 0$ and, for $T$-live PRD and
  best-response trajectories, for arbitrary $a_{ij} \ge 0$ via activation into
  `effectiveBidProfileSet`).

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2307_04108/` | Top-level re-export module for `Papers.arxiv_2307_04108`. |
| `Papers/arxiv_2307_04108/Defs.lean` | `LinearFisherMarket`, `IsMarketEquilibrium` (Definition 1), bang-per-buck KKT characterization, First Welfare Theorem (`IsParetoEfficient`), Shapley–Shubik trading post mechanism, `associatedUtility` ($\tilde{u}_i$), `logPriceUtility` ($u'_i$), `potentialPhi` ($\Phi$), `IsGeneric` (Definition 3), `bidGraph`, `prdStep`, `prdTrajectory`, `IsTLive`, and `stableSet`. |
| `Papers/arxiv_2307_04108/SubsetUpdates.lean` | KL divergences (`InformationTheory.discreteKLDiv` and `bidKLDiv`), linear-Bregman identity (Lemma 9), unconditional price-to-bid KL contraction and sharp equality characterization (Lemma 10), variational uniqueness of `prdStep` (Lemma 11), and strict potential increase of subset PRD updates (Lemma 1). |
| `Papers/arxiv_2307_04108/AssociatedGame.lean` | Exact potential property (Theorem 3), strategy-space convexity and compactness, strict and quantitative strong concavity (Lemma 3), first-order variational characterizations (Lemma 4), and simplex weight equalization (Lemma 5). |
| `Papers/arxiv_2307_04108/EquilibriumPotential.lean` | Single-valued water-filling best responses `assocBestResponse` and `bestResponseThreshold` (Lemma 6), equivalence of Nash equilibria of $\tilde{G}$, market equilibria, and global maximizers of $\Phi$ (Theorem 2), existence/compactness/convexity of equilibria, uniqueness of `equilibriumPrice` and utilities, and Nash social welfare maximization (`IsMarketEquilibrium.nashSocialWelfare_le`). |
| `Papers/arxiv_2307_04108/BestResponse.lean` | Subset bang-per-buck maximization (Lemma 7), best-response continuity (Lemma 8), $\mathcal{O}(m \log m)$ sorted prefix-scan algorithm (Algorithm 1, Proposition 1), sequential $T$-live best-response convergence (Theorem 4), and single-player PRD convergence to best response (Proposition 2). |
| `Papers/arxiv_2307_04108/Convergence.lean` | Uniform positive price floor (`prdPriceFloor`), continuity of `prdStep`, distance-from-equilibrium lemma (Lemma 12), Appendix D `stableSet` and finite-composition lemmas, condensation-point exclusion, and convergence of $T$-live asynchronous PRD (Theorem 1 and its Appendix D convergence lemma) in sup-norm, Euclidean ($\ell_2$) norm, and prices. |
| `Papers/arxiv_2307_04108/GenericMarkets.lean` | Support-graph acyclicity (Lemma 2) and average buyer degree bound, uniqueness of generic market equilibrium (Theorem 5), Neyman correlated-equilibrium concentration (`IsAssocCorrelatedEquilibrium`), and no-swap regret convergence (`HasNoSwapRegret`). |
| `Papers/arxiv_2307_04108/GenericConvergence.lean` | Generic point convergence for asynchronous PRD (Corollary 1) and sequential best-response dynamics, general `bidProfileSet` trajectory convergence without positive-valuation restrictions, and empirical-frequency / continuous-observable / `bidSet` no-swap-regret extensions (Corollary 2). |
| `Papers/arxiv_2307_04108/Counterexamples.lean` | Compiling counterexamples for the equality clause and multi-player proof inequality of Lemma 10 (see Formalization Notes above) and a concrete generic $2 \times 2$ market witness jointly instantiating the main convergence theorems. |
