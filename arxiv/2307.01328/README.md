# A maximal inequality for local empirical processes under weak dependence (`arXiv:2307.01328v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Luis Alvarez and Cristine Pinto, *"A maximal inequality for local empirical processes under weak dependence"* (`arXiv:2307.01328v1`). This formalization proves all sound definitions, chaining/covariance/reduction lemmas, and the standalone Section 3 algebraic inequality (`Eq. (3)`), while establishing under **standard Lean axioms** that the paper's two main maximal inequalities (`Lemma 1` and `Theorem 1`) do not hold as stated under their standing hypotheses (see `## Formalization Notes`); downstream Section 3 rate claims depending on `Theorem 1` are omitted.

## Formalization Notes

All references below are to the compiled text `document.tex` of Luis Alvarez and Cristine Pinto, *"A maximal inequality for local empirical processes under weak dependence"* (`arXiv:2307.01328v1`).

### 1. Statement Discrepancy in Lemma 1 (`Appendix A`, `document.tex:189–205`)

`Lemma 1` (`Appendix A`, `document.tex:189–205`, `arXiv:2307.01328v1`) cannot hold as stated under all of its standing and local hypotheses, even if the constant $D > 0$ is allowed to depend on $c > 0$ and even under the tightened truncation condition $K < \lceil \log_2 n \rceil$.

- **Formal disproofs (under standard Lean axioms)**:
  - `Papers.arxiv_2307_01328.counterexample_lemma_maximal` (explicit counterexample family at $K = 0$, $q = 2$, $M_\kappa = 1$, $c = 1/12800$)
  - `Papers.arxiv_2307_01328.not_lemma_maximal` (negation of the literal quantified statement with $K \le \lceil \log_2 n \rceil$)
  - `Papers.arxiv_2307_01328.not_lemma_maximal_strictLt` (negation even with $K < \lceil \log_2 n \rceil$)
  - `Papers.arxiv_2307_01328.exists_standing_hypotheses_witness` (joint non-vacuity witness showing that all standing hypotheses of `Lemma 1` and `Theorem 1` are simultaneously satisfied)
- **Underlying proof discrepancy (`document.tex:226–255`)**:
  In Step 2 of Appendix A (`document.tex:234`), the set $T_l$ is chosen as a simultaneous $2 \delta_l \|\kappa\|_\infty$-cover of $\mathcal{F}$ with respect to both $L^q(\bar{\mathbb{P}}_n)$ and the *random* empirical measure $\hat{\mathbb{P}}_n = \frac{1}{n} \sum_{i=1}^n \delta_{Z_i}$, so $T_l = \{f_{1,l}, \dots, f_{\omega(\delta_l)^2, l}\}$ depends randomly on $(Z_1, \dots, Z_n)$. The subsequent application (`document.tex:240–254`) of the exponential Bernstein inequality (Merlevède, Peligrad, and Rio 2009, Theorem 2) and maximal Orlicz bound (van der Vaart and Wellner 1996, Lemma 2.2.10) treats each $f \in T_l$ as a fixed deterministic function, rather than a data-dependent random element. Under strong ($\alpha$-) mixing alone (without $\beta$-mixing or independent-block decoupling), uniform $L^q(P)$ covering bounds do not prevent slow-mixing trajectories from concentrating in a random member of $\mathcal{F}$ over horizon $n$.
- **Counterexample mechanism**:
  For $r \ge 4$ and $n = 2r$, take $Z_i$ to be a stationary lazy random walk on a finite bounded-degree ($\le 20$) high-girth ($\mathrm{egirth}(G) > 6r$) $(1/2)$-edge-expander graph on $m \ge 10 \cdot 21^r$ vertices, coupled with independent i.i.d. $U_i \sim \mathrm{Unif}[0, 1]$, and let $\mathcal{F}$ be the class of closed $r$-ball indicators on $G$. Because $\mathrm{egirth}(G) > 6r$, closed $r$-balls have VC dimension at most $2$, giving polynomial uniform covering numbers $\omega(\varepsilon) \le 141^2 \varepsilon^{-8}$ (`TreeBallVC.lean`, `VCCovering.lean`), while $\{(U_i, Z_i)\}$ has uniform exponential $\alpha$-mixing rate $c = 1/12800$. Yet the first $n = 2r$ walk steps always stay within graph distance $r$ of the initial vertex, making the empirical supremum at $u = 1/2$ have $\psi_1$-Orlicz norm $\Omega(\sqrt{n})$ whereas the right-hand complexity sum is $O(n^{1/4})$.
- **Index boundary note (`document.tex:195, 216`)**:
  `Lemma 1` states $K \le \lceil \log_2 n \rceil$, whereas the chaining step on line 216 sets $L = \lceil \log_2 n \rceil$ and requires $K < L$ so that $\Delta_L(f)$ appears in $\sum_{l=K+1}^L \Delta_l(f)$. `ChainingAndReduction.lean` proves the sound chaining step under $K < \lceil \log_2 n \rceil$ (`abs_uniformLocalizedProcess_chaining_le`), and `not_lemma_maximal_strictLt` shows that `Lemma 1` fails even under $K < \lceil \log_2 n \rceil$.

### 2. Statement Discrepancy in Theorem 1 (`Section 2`, `document.tex:95–114`)

`Theorem 1` (`Section 2`, `document.tex:95–114`, `arXiv:2307.01328v1`) likewise cannot hold as stated under all of its standing and local hypotheses because its proof (`document.tex:276–327`) reduces to `Lemma 1` via `Eq. (11)` (`document.tex:316–324`).

- **Formal disproofs (under standard Lean axioms)**:
  - `Papers.arxiv_2307_01328.counterexample_theorem_main` (explicit counterexample family at $a_n = 1/4$, $b_n = 1/2$, $g = \mathbf{1}_{[0,1]}$, $M_g = 1$, $M_\kappa = 1$, $q = 2$)
  - `Papers.arxiv_2307_01328.not_theorem_main` (negation of the literal quantified statement)
  - `Papers.arxiv_2307_01328.exists_standing_hypotheses_witness` (joint non-vacuity witness)
- **Minor display typos in Section 2 and Appendix A**:
  - `document.tex:99` writes $u \in [0, 1]$ in the index side-condition for $S_n(x, f; h)$, where $x \in \mathbb{R}$ is intended (matching `Eq. (1)` on line 105).
  - `document.tex:282` omits the factor $f(Z_i)$ inside $\sum_{i=1}^n \mathbf{1}\{X_i = x\}$ (carried as $S_n(x, f; h)$ components in `ChainingAndReduction.lean`, `indicator_Icc_split`).

### 3. Downstream Results Not Formalized and Section 3 Notes (`Section 3`, `document.tex:131–174`)

- **Downstream results not formalized (depend on `theorem_main` via `Papers.arxiv_2307_01328.not_theorem_main`)**:
  - The uniform polynomial-entropy convergence rate (`Section 3`, `document.tex:159–163`) and its kernel density estimation specialization (`document.tex:167–174`) rely directly on `Theorem 1` (`Section 2`) and are omitted from formalization.
- **Standalone sound inequality `Eq. (3)` (`document.tex:134–143`)**:
  - When $\delta \in (0, 1]$ (needed to invoke $\omega_n(\delta) \le C_n (1/\delta)^{v_n}$ from line 136), the upper bound `Eq. (3)` on $\psi_l(\delta)$ holds unconditionally for $q = 2$ and is formalized in `Papers/arxiv_2307_01328/SectionThreeUpper.lean` (`Papers.arxiv_2307_01328.thmPsiTerm_two_le_of_poly_covering`, `Papers.arxiv_2307_01328.thmPsiTerm_two_le_of_poly_covering_thmRange`).
- **Additional local formula notes in Section 3**:
  - `document.tex:148` defines $\delta_l$ without ensuring $\delta_l \le 1$ when applying the covering bound valid on $(0, 1]$, and `document.tex:152` prints $\sqrt{T a_t}$ instead of $\sqrt{n a_n}$.

### 4. Orlicz Norm Display Notation (`Section 2`, `document.tex:88–90`)

`document.tex:88–90` prints $\psi_p(x) := \exp(-x^p) - 1$ and $\|Z\|_{\psi_p} := \inf \{C > 0 : \mathbb{E}[\psi_p(|Z|/C)] < \infty\}$. The standard Orlicz norm intended by the paper (matching its citation to van der Vaart and Wellner 1996, Lemma 2.2.10) is $\psi_p(x) = \exp(x^p) - 1$ with threshold $\mathbb{E}[\psi_p(|Z|/C)] \le 1$, which is formalized in `ProbabilityTheory.psiOrliczNorm`.

## Source & Attribution

- **Title**: *A maximal inequality for local empirical processes under weak dependence*
- **Author(s)**: Luis Alvarez, Cristine Pinto
- **Copyright**: Copyright © 2023 Luis Alvarez, Cristine Pinto (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.01328 (`arXiv:2307.01328v1`); arXiv econ.EM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All committed Lean 4 declarations compile with zero `sorry`s under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), built on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`ProbabilityTheory.psiOrliczNorm`, `ProbabilityTheory.natProcessAlphaMixing`, `ProbabilityTheory.abs_covariance_le_four_mul_alphaMixing`, `ProbabilityTheory.HasVCDimLe`, `SimpleGraph.IsEdgeExpander`, `MeasureTheory.eLpNorm`, and `Metric.coveringNumber`):

- **Definitions (`Papers.arxiv_2307_01328.Defs`)**: local empirical processes $S_n(x, f; h)$, centered local empirical processes, uniform-localized processes $Z_n(u, f)$, dyadic projections $\Pi_J(u)$ and increments $\Delta_l(f)$, exponential $\alpha$-mixing decay, uniform $L^q(P)$ covering numbers, and complexity penalty functionals $\psi_l(\delta)$ with exact $\sqrt{n}$ scaling relation.
- **Chaining, covariance, and local-to-uniform reductions (`Papers.arxiv_2307_01328.ChainingAndReduction`)**: single-level dyadic refinement, telescoping dyadic chaining bound for $K < \lceil \log_2 n \rceil$, fine-cell monotonicity remainder bound, Rio-type covariance bound under exponential $\alpha$-mixing, three-way local interval decomposition, CDF increment bound under bounded Lebesgue density, and centering invariance under constant envelope shifts.
- **Graph ball VC dimension (`Papers.arxiv_2307_01328.TreeBallVC`)**: proof that closed $r$-balls in any simple graph with extended girth $\mathrm{egirth}(G) > 6r$ have VC dimension at most $2$.
- **Section 3 algebraic bound (`Papers.arxiv_2307_01328.SectionThreeUpper`)**: formalization of the sound algebraic inequality `Eq. (3)` (`thmPsiTerm_two_le_of_poly_covering`, `thmPsiTerm_two_le_of_poly_covering_thmRange`) for polynomial uniform $L^2$ covering numbers when $\delta \in (0, 1]$.
- **Expander-walk process and disproofs (`LazyGraphWalk`, `CounterexampleSuprema`, `Counterexample`)**: construction of the stationary lazy walk on a high-girth bounded-degree expander graph coupled with i.i.d. $\mathrm{Unif}[0, 1]$ coordinates, non-vacuity witness `exists_standing_hypotheses_witness`, $\Omega(\sqrt{n})$ $\psi_1$-Orlicz lower bounds, $O(n^{1/4})$ penalty sums, and literal disproofs of `Lemma 1` and `Theorem 1`.
- **Supporting `PaperLib` prerequisites**: `PaperLib.Probability.EmpiricalProcess.VCCovering` (VC-dimension polynomial $L^q(P)$ covering bound), `PaperLib.Combinatorics.SpectralGraph.HighGirthExpander` (existence of bounded-degree high-girth edge expanders), and `PaperLib.Statistics.TimeSeries.MarkovAlphaMixing` (exponential $\alpha$-mixing for reversible lazy Markov chains and product processes).

## Module Map

- `Papers/arxiv_2307_01328/`: top-level module re-exporting all submodules of the formalization.
- `Papers/arxiv_2307_01328/Defs.lean`: definitions of local and uniform-localized empirical processes, dyadic grid projections, exponential $\alpha$-mixing, uniform $L^q(P)$ covering numbers, and $\psi_l(\delta)$ complexity terms.
- `Papers/arxiv_2307_01328/ChainingAndReduction.lean`: multiscale dyadic chaining bounds, Rio-type $\alpha$-mixing covariance inequality, and local-to-uniform reduction lemmas.
- `Papers/arxiv_2307_01328/TreeBallVC.lean`: VC dimension bound $\le 2$ for closed $r$-balls in high-girth simple graphs.
- `Papers/arxiv_2307_01328/SectionThreeUpper.lean`: standalone Section 3 algebraic covering-number inequality (`Eq. (3)`).
- `Papers/arxiv_2307_01328/LazyGraphWalk.lean`: stationary lazy expander random walk coupled with i.i.d. $\mathrm{Unif}[0, 1]$ coordinates and joint non-vacuity witness.
- `Papers/arxiv_2307_01328/CounterexampleSuprema.lean`: measurability, `MemOrliczPsi 1`, and $\Omega(\sqrt{n})$ $\psi_1$-Orlicz lower bounds for the supremum variables.
- `Papers/arxiv_2307_01328/Counterexample.lean`: explicit counterexample families and literal disproofs of `Lemma 1` and `Theorem 1`.
- `## Formalization Notes`: formalization notes and statement discrepancies.
