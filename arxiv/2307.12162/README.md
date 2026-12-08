# Formalization of arXiv:2307.12162 — *A Refinement of Expurgation*

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Paper**: Giuseppe Cocco, Albert Guillén i Fàbregas, and Josep Font-Segura, *A Refinement of Expurgation* ([arXiv:2307.12162](https://arxiv.org/abs/2307.12162))
- **Source**: `TIT_Expu_ArXiv.tex`
- **Package modules**: `Papers/arxiv_2307_12162/` (`Papers.arxiv_2307_12162`)
- **`PaperLib` prerequisites authored/extended**:
  - `PaperLib.InformationTheory.ChannelCoding` (`PaperLib/InformationTheory/ChannelCoding/{Basic,Expurgation}.lean` and `PaperLib/InformationTheory/ChannelCoding`)
- **Reused foundations**:
  - `PaperLib.Probability.Independence.Tuplewise`, `PaperLib.InformationTheory.Renyi.Hellinger`, `PaperLib.InformationTheory.Entropy.{Shannon,SourceCoding}`, and `TauCeti.Probability.ProbabilityMassFunction.Finite`
- **Verification**: `0` errors, `0` warnings, `0` `sorry`s.

## Formalization Notes

All differences from the source statements found in `TIT_Expu_ArXiv.tex`
(*A Refinement of Expurgation*, Giuseppe Cocco, Albert Guillén i Fàbregas, and Josep Font-Segura)
are documented below: (1) exact source location,
(2) mathematical explanation of the counterexample, (3) compiling Lean 4 counterexample satisfying
all remaining original hypotheses, and (4) sharp amended theorem(s).

---

### 1. Naive $\ge M_n$ lower bound on expected Gallager-good codewords (Section 1, Eq. (3), lines 61–65)

1. **Source location**: `TIT_Expu_ArXiv.tex`, Section 1 ("Preliminaries"), Eq. (3) (lines 61–65), using Eq. (1) (lines 50–53) and Eq. (2) (lines 55–60) on a pairwise-independent ensemble with $M_n' = 2M_n - 1$ codewords.
2. **Counterexample explanation**: Eq. (1) gives $\mathbb{P}[P_{\mathrm{e},m}(\mathsf{C}) \ge 2^{1/s}\mathbb{E}[P_{\mathrm{e},m}(\mathsf{C})^s]^{1/s}] \le \frac{1}{2}$, so $\mathbb{E}[\varphi_m(\mathsf{C})] \ge \frac{1}{2}$ for each $m \in \{1, \dots, 2M_n - 1\}$. Summing over the $2M_n - 1$ codewords therefore yields only
   $$\mathbb{E}\Bigl[\sum_{m=1}^{2M_n - 1} \varphi_m(\mathsf{C})\Bigr] \ge \frac{2M_n - 1}{2} = M_n - \frac{1}{2},$$
   not $\ge M_n$ as printed in Eq. (3). (Indeed, $\mathbb{E}[\sum_{m=1}^{2M_n - 1} \varphi_m(\mathsf{C})] \ge M_n - \frac{1}{2} > M_n - 1$ still suffices to guarantee existence of a realization with $\sum_m \varphi_m \ge M_n$ by integrality, which is why Gallager's subcode existence claim remains valid.)

   Explicitly, take $M = 2$, $M' = 2M - 1 = 3$, input/output alphabet $\mathrm{Fin}\,4$, uniform input law $Q = \mathrm{Unif}(\mathrm{Fin}\,4)$, the noiseless channel $W(y \mid x) = \delta_{y,x}$ (`PMF.pure`), and $s = 1$. Consider the symmetric distribution $\mu$ on codebooks $(X_0, X_1, X_2) \in (\mathrm{Fin}\,4)^3$ assigning probability $0$ to constant triples $(a, a, a)$ (4 triples), probability $\frac{1}{48}$ to triples with exactly two equal coordinates (36 triples), and probability $\frac{1}{96}$ to triples with all three coordinates distinct (24 triples). Each pair $(X_m, X_k)$ ($m \neq k$) is uniformly distributed on $(\mathrm{Fin}\,4)^2$ (marginal pairs sum to $\frac{1}{16}$), so $X$ is a pairwise-independent ensemble with marginal $Q$. Under the noiseless channel with $s = 1$, every message $m$ has collision-driven error probability $P_{\mathrm{e},m}(\mathsf{C}) = \mathbf{1}\{\exists k \neq m,\, X_k = X_m\}$, which equals $1$ on two disjoint pair-collision events of probability $\frac{1}{4}$ each (no triple collision occurs), so $\mathbb{E}[P_{\mathrm{e},m}] = \frac{1}{2} > 0$, the threshold in Eq. (2) is $2 \cdot \frac{1}{2} = 1$, and $\varphi_m = 1 - P_{\mathrm{e},m}$. Consequently,
   $$\mathbb{E}\Bigl[\sum_{m=0}^{2} \varphi_m(\mathsf{C})\Bigr] = 3 \cdot \frac{1}{2} = \frac{3}{2} < 2 = M,$$
   matching the sharp amended bound $M - \frac{1}{2} = \frac{3}{2}$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2307_12162/GallagerBounds.lean`):
   - `Papers.arxiv_2307_12162.disproof_eq_gall_sum`
4. **Sharp amended theorems** (`Papers/arxiv_2307_12162/GallagerBounds.lean`, `PaperLib/InformationTheory/ChannelCoding/Expurgation.lean`):
   - `Papers.arxiv_2307_12162.repaired_gallager_sum_expectation`
   - `Papers.arxiv_2307_12162.exists_gallager_expurgation_msgCount`
   - `InformationTheory.exists_gallager_expurgation` / `InformationTheory.exists_gallager_expurgation_of_pairwise`

---

### 2. Naive $1 - 1/\gamma_n$ per-message tail bound for inflated mother codebooks (Section 3, Lemma 1, lines 125–131 & 137)

1. **Source location**: `TIT_Expu_ArXiv.tex`, Section 3, Lemma 1 (lines 125–131, Eq. (10)), together with its application in Eq. (12) (line 144), the accompanying Markov inequality in Eq. (11) (lines 133–136), and the Section 2 coupling $\delta_n = \frac{\hat{\rho}_n}{n}\log_2 \gamma_n$ ($\gamma_n \to \infty$, $\frac{1}{n}\log_2 \gamma_n \to 0$) recalled at line 137.
2. **Counterexample explanation**: Lemma 1 states that for a channel $W^n$ and *any* pairwise-independent ensemble of $M_n'$ codewords with marginal distribution $Q^n$ (applied to mother codebooks of size $M_n' = M_n(1 + \epsilon)$),
   $$\mathbb{P}\bigl[E_m(\mathsf{C}(M_n', n)) > E_{\mathrm{ex}}^n - \delta_n\bigr] \ge 1 - \frac{1}{\gamma_n}.$$
   Markov's inequality on the $s$-th moment ($s = 1/\hat{\rho}_n \in (0, 1]$, threshold $\gamma_n$ as in Eq. (11)) bounds the failure probability via
   $$\mathbb{P}\bigl[E_m(\mathsf{C}(M_n', n)) \le E_{\mathrm{ex}}^n - \delta_n\bigr]
   \le \frac{\mathbb{E}[P_{\mathrm{e},m}(\mathsf{C}(M_n', n))^s]}{2^{n R}\gamma_n\,\mu_s(W^n, Q^n)}
   \le \frac{M_n' - 1}{2^{n R}\gamma_n}.$$
   When $M_n' = M_n = \lceil 2^{n R} \rceil$, $M_n' - 1 < 2^{n R}$ yields $\ge 1 - \frac{1}{\gamma_n}$, **but for an inflated mother codebook** $M_n' = \lceil M_n(1 + \epsilon) \rceil$, the ratio $(M_n' - 1)/2^{n R}$ exceeds $1$ (approaching $1 + \epsilon > 1$ for large $n$ and potentially up to $2(1 + \epsilon)$ due to integer ceiling jumps), so the sharp bound is
   $$1 - \frac{M_n' - 1}{2^{n R}\gamma_n} \ge 1 - \frac{2(1 + \epsilon)}{\gamma_n}.$$
   In addition, the standalone statement of Lemma 1 (lines 125–131) omits the Section 2 coupling $\delta_n = \frac{\hat{\rho}_n}{n}\log_2 \gamma_n$, which is only recalled afterward at line 137 following Eq. (11).

   Even **with** full Section 2 coupling, constant optimal expurgation order $\hat{\rho}_n = \rho_0$, $\gamma_n = 2^{\sqrt{n}/40} \to \infty$, $\frac{1}{n}\log_2 \gamma_n \to 0$, and $0 < \delta_n = \frac{\rho_0}{n}\log_2 \gamma_n \to 0$, Lemma 1 fails concretely for the $n$-shot binary symmetric channel $\mathrm{BSC}(1/5)$ on $\mathbb{Z}/2\mathbb{Z}$ with uniform i.i.d. mother codebooks at rate $R = \frac{1}{10}$, excess factor $\epsilon = 3$, and blocklength $n = 1$:
   - We have $M_1 = \lceil 2^{1/10} \rceil = 2$ and $M_1' = \lceil 2(1 + 3) \rceil = 8$, while $E_{\mathrm{ex}}^1(\frac{1}{10}, \mathrm{Unif}, \mathrm{BSC}(1/5)) > \frac{3}{70}$ and $1 \le \rho_0 < \frac{5}{3}$, so $E_{\mathrm{ex}}^1 - \delta_1 = E_{\mathrm{ex}}^1 - \frac{\rho_0}{40} > 0$.
   - For message $m = 0$ at $n = 1$, the input alphabet $(\mathbb{Z}/2\mathbb{Z})^1$ has size $2$. If any of the $7$ competing codewords $c_1, \dots, c_7$ collides with $c_0$, then $P_{\mathrm{e},0}^{\mathrm{ML}} = 1$ and $E_0 = 0 < E_{\mathrm{ex}}^1 - \delta_1$. Thus the good event forces every $c_k \neq c_0$ ($k \in \{1, \dots, 7\}$), leaving at most $2$ out of $2^8 = 256$ mother codebooks in $(\mathbb{Z}/2\mathbb{Z})^8$, so
     $$\mathbb{P}\bigl[E_0(\mathsf{C}(8, 1)) > E_{\mathrm{ex}}^1 - \delta_1\bigr] \le \frac{2}{256} = \frac{1}{128} < 1 - 2^{-1/40} = 1 - \frac{1}{\gamma_1}.$$
   (Note that the main expurgation refinement result itself remains true because inflating the numerator constant $1$ to $2(1 + \epsilon)$ inside $C / \gamma_n$ still vanishes as $\gamma_n \to \infty$.)
3. **Compiling Lean counterexample** (`Papers/arxiv_2307_12162/Witnesses.lean`):
   - `Papers.arxiv_2307_12162.disproof_lemma1`
4. **Sharp amended theorems** (`Papers/arxiv_2307_12162/ExpurgationRefinement.lean`, `PaperLib/InformationTheory/ChannelCoding/Expurgation.lean`):
   - `Papers.arxiv_2307_12162.repaired_lemma1`
   - `Papers.arxiv_2307_12162.repaired_lemma1_of_optimalOrder`
   - `Papers.arxiv_2307_12162.repaired_lemma1_motherCode`
   - `InformationTheory.measureReal_lt_errExponent_ge` / `InformationTheory.ofReal_le_measure_lt_errExponent`

---

### Minor Domain & Notation Clarifications (Not Falsifying Source Claims)

- **Explicit integer ceiling in mother-code size (`line 82`)**: The source writes $M_n' = M_n(1 + \epsilon)$ (e.g., lines 82, 88, 101, 148) implicitly assuming integer rounding; we formalize `motherMsgCount R ε n = Nat.ceil ((msgCount R n : ℝ) * (1 + ε))` (`Papers/arxiv_2307_12162/Basic.lean`), which satisfies `(msgCount R n : ℝ) * (1 + ε) ≤ (motherMsgCount R ε n : ℝ)` and recovers the source bounds up to ceiling slack `< 1` (`2 * (1 + ε)` normalization).
- **Nonnegative rate $0 \le R$ (`lines 40, 142`)**: Section 3 (line 142) explicitly discusses $R = 0$ (subexponential $M_n$ growth); `repaired_lemma1_motherCode` and Theorem 1 (`expurgationRefinement_tendsto_one`, `expurgationRefinement_with_vanishing_slack`) cover all $R \ge 0$ (including $R = 0$, provided in `expurgationRefinement_with_vanishing_slack` that an optimal order exists with $\hat{\rho}_n / n \to 0$). Note that Theorem 1 relies implicitly on Section 2's coupling $\delta_n = \frac{\hat{\rho}_n}{n}\log_2 \gamma_n$ with $\gamma_n \to \infty$; `expurgationRefinement_tendsto_one_optimalOrder` captures the general $\gamma_n \to \infty$ statement while `expurgationRefinement_with_vanishing_slack` constructively produces $\gamma_n = 2^{\sqrt{n/\hat{\rho}_n}}$ and $\delta_n \to 0$ under $\hat{\rho}_n / n \to 0$.

## Source & Attribution

- **Title**: *A Refinement of Expurgation*
- **Author(s)**: Giuseppe Cocco, Albert Guillén i Fàbregas, Josep Font-Segura
- **Copyright**: Copyright © 2023 Giuseppe Cocco, Albert Guillén i Fàbregas, Josep Font-Segura (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.12162 (`arXiv:2307.12162v3`); DOI: https://doi.org/10.1109/TIT.2024.3388563
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview & Highlights

1. **Reusable Layer 3 Channel Coding & Expurgation Infrastructure (`PaperLib.InformationTheory.ChannelCoding`)**:
   - Models finite-alphabet discrete noisy channels `W : α → PMF β` as canonical Markov kernels `discreteChannelToKernel W : Kernel α β` with maximum-likelihood decoders (`IsMLDecoder`), worst-case tie-breaking error probability (`mlErrProb`), arbitrary-decoder error probability (`decoderErrProb`), ensemble-independent average error probabilities (`avgDecoderErrProb`, `avgMlErrProb`, and ML domination `IsMLDecoder.avgDecoderErrProb_le_avgMlErrProb`), and extended base-$2$ error exponents `errExponent n p : WithTop ℝ` (`Basic.lean`).
   - Proves the Hellinger-affinity identification `bhattacharyyaCoeff W x x' = (ehellingerAffinity (W x).toMeasure (W x').toMeasure).toReal`, concave power subadditivity `rpow_sum_le_sum_rpow` ($0 < s \le 1$), union Bhattacharyya bounds on `mlErrProb` and `decoderErrProb`, and closed-form $q$-ary symmetric channel formulas (`symChannel`).
   - Formalizes pairwise-independent random codebook ensembles `IsPairwiseIndepCodebook X Q μ` (equivalent to measurability, common marginal `Q`, and `IsTuplewiseIndepFun 2 X μ`), Gallager's $s$-moment and Markov tail bounds (`integral_mlErrProb_rpow_le`, `measureReal_lt_errExponent_ge`), finite optimal expurgation order attainment (`exists_isOptimalExpurgationOrder`), and deterministic $2M - 1 \to M$ and $(1 + \epsilon)M \to M$ expurgation existence theorems (`Expurgation.lean`).
2. **Codebook Ensembles, DMC Block Channels, and Counts (`Papers.arxiv_2307_12162.Basic`)**:
   - Formalizes integer code sizes `msgCount R n = Nat.ceil (2 ^ (n * R))` and `motherMsgCount R ε n = Nat.ceil (msgCount R n * (1 + ε))`, good/bad-codeword indicators and counts (`goodCodewordIndicator`, `goodCodewordCount`, `badCodewordCount`, `decoderGoodCodewordCount`), and $n$-shot discrete memoryless channels `dmcBlockChannel W n`.
   - Constructs both mutually independent uniform ensembles (`iidUniformCodebookMeasure`) and a concrete **strictly pairwise-independent, non-mutually-independent** binary XOR ensemble (`subsetXorCodebook`, `subsetXorMeasure`) satisfying `subsetXorCodebook_pairwise_indepFun` yet `¬ iIndepFun (subsetXorCodebook k M n) (subsetXorMeasure k n)`.
3. **Gallager Bounds & Eq. (3) Formalization Note (`Papers.arxiv_2307_12162.GallagerBounds`)**:
   - Proves `markov_mlErrProb_ge_le` (guarded by strict moment positivity), `pairwise_markov_mlErrProb_ge_le`, and `gallager_markov_half_of_pairwise`, formalizes `gallagerIndicator`, proves the sharp repaired expectation bound `repaired_gallager_sum_expectation` ($M - \frac{1}{2}$), and exhibits the compiling counterexample `disproof_eq_gall_sum` refuting Eq. (3).
   - Specializes Gallager's $2M - 1 \to M$ and Scarlett–Peng–Merhav–Martinez–Guillén i Fàbregas's $(1 + \epsilon)M \to M$ expurgation existence theorems to `msgCount` and `motherMsgCount`.
4. **Amended Lemma 1, Theorem 1, and DMC Invariance (`Papers.arxiv_2307_12162.ExpurgationRefinement`)**:
   - Formalizes the sharp amended Lemma 1 (`repaired_lemma1`, `repaired_lemma1_of_optimalOrder`, `repaired_lemma1_motherCode`) giving lower bound $1 - \frac{M_n' - 1}{2^{nR}\gamma_n} \ge 1 - \frac{2(1 + \epsilon)}{\gamma_n}$.
   - Proves Theorem 1 in four complementary forms: general (`expurgationRefinement_tendsto_one`), optimal-order (`expurgationRefinement_tendsto_one_optimalOrder`), arbitrary-ML-decoder (`expurgationRefinement_decoder_tendsto_one`), and constructive vanishing slack (`expurgationRefinement_with_vanishing_slack`, setting $\gamma_n = 2^{\sqrt{n/\hat{\rho}_n}}$ and proving $\gamma_n \to \infty$, $\frac{1}{n}\log_2 \gamma_n \to 0$, $0 < \delta_n \to 0$, and good-codeword concentration to $1$ whenever $\hat{\rho}_n / n \to 0$).
   - Proves blocklength product-channel invariance of `bhattacharyyaMoment`, `bhattacharyyaPosMass`, `expurgationAuxExponent`, `expurgationObj`, `IsOptimalExpurgationOrder`, and `expurgatedExponent` under `dmcBlockChannel W₀ n` and `PMF.pi`.
5. **$\mathrm{BSC}(1/5)$ Benchmarks, Lemma 1 Counterexample & Joint Witness (`Papers.arxiv_2307_12162.Witnesses`)**:
   - Computes closed-form $\mathrm{BSC}(1/5)$ invariants on `ZMod 2` (`bhattacharyyaMoment_bscOneFifthZMod2_uniform`, `exists_isOptimalExpurgationOrder_bscOneFifthZMod2`, `isOptimalExpurgationOrder_bscOneFifthZMod2_bounds`: $1 \le \hat{\rho} < 5/3$ and $E_{\mathrm{ex}}^1 > 3/70$).
   - Exhibits `disproof_lemma1` refuting Lemma 1 for $n$-shot $\mathrm{BSC}(1/5)$ mother codebooks at $R = 1/10$, $\epsilon = 3$, $n = 1$ even with optimal $\hat{\rho}_n$ and vanishing $\delta_n$.
   - Exhibits `expurgationRefinement_subsetXor_witness`, jointly realizing all hypotheses and conclusions of Theorem 1 and amended Lemma 1 on the $n$-shot $\mathrm{BSC}(1/5)$ paired with the non-i.i.d. pairwise-independent `subsetXorCodebook` ensemble.

## Source-to-Lean Correspondence

| Paper Item (`TIT_Expu_ArXiv.tex`) | Lean Module(s) | Key Declarations |
|:--- |:--- |:--- |
| Sec. 1, Channel, ML error prob, error exponent, pairwise ensemble (`lines 40–46`) | `PaperLib.InformationTheory.ChannelCoding.{Basic,Expurgation}`, `Basic.lean` | `discreteChannelToKernel`, `IsMLDecoder`, `mlErrProb`, `decoderErrProb`, `avgDecoderErrProb`, `avgMlErrProb`, `errExponent`, `IsPairwiseIndepCodebook`, `dmcBlockChannel`, `msgCount`, `motherMsgCount`, `subsetXorCodebook`, `iidUniformCodebookMeasure` |
| Sec. 1, Eq. (1) (`lines 50–53`) & Sec. 3, Eq. (11) (`lines 134–136`) | `GallagerBounds.lean` | `markov_mlErrProb_ge_le`, `pairwise_markov_mlErrProb_ge_le`, `gallager_markov_half_of_pairwise` |
| Sec. 1, Eq. (2) (`lines 55–60`) & Eq. (3) (`lines 62–65`) | `GallagerBounds.lean` | `gallagerIndicator`, `repaired_gallager_sum_expectation`, `disproof_eq_gall_sum` |
| Sec. 1, Eqs. (4), (5), (6) & Gallager / refined existence (`lines 66–82`) | `PaperLib.InformationTheory.ChannelCoding.Expurgation`, `GallagerBounds.lean`, `ExpurgationRefinement.lean` | `bhattacharyyaCoeff`, `bhattacharyyaMoment`, `expurgationAuxExponent`, `expurgationObj`, `IsOptimalExpurgationOrder`, `expurgatedExponent`, `exists_gallager_expurgation_msgCount`, `exists_refined_expurgation_motherCode`, `expurgatedExponent_dmcBlockChannel_pi` |
| Sec. 2, Eqs. (7), (8), Sec. 3 bad count (`lines 88–98, 154`) | `Basic.lean` | `goodCodewordIndicator`, `goodCodewordCount`, `badCodewordCount`, `decoderGoodCodewordCount`, `goodCodewordCount_le_decoderGoodCodewordCount` |
| Sec. 2, Theorem 1 (`lines 100–106, 142–176`) | `ExpurgationRefinement.lean`, `Witnesses.lean` | `expurgationRefinement_tendsto_one`, `expurgationRefinement_tendsto_one_optimalOrder`, `expurgationRefinement_decoder_tendsto_one`, `expurgationRefinement_with_vanishing_slack`, `expurgationRefinement_subsetXor_witness` |
| Sec. 3, Lemma 1 (`lines 125–131, 137`) | `ExpurgationRefinement.lean`, `Witnesses.lean` | `lt_errExponent_sub_iff_expurgatedExponent_lt_add`, `repaired_lemma1`, `repaired_lemma1_of_optimalOrder`, `repaired_lemma1_motherCode`, `disproof_lemma1` |

## Module Breakdown

| Module | Lines |
|:--- | ---: |
| `PaperLib/InformationTheory/ChannelCoding.lean` | 82 |
| `PaperLib/InformationTheory/ChannelCoding/Basic.lean` | 908 |
| `PaperLib/InformationTheory/ChannelCoding/Expurgation.lean` | 1,454 |
| `Papers/arxiv-2307.12162/Basic.lean` | 904 |
| `Papers/arxiv-2307.12162/GallagerBounds.lean` | 810 |
| `Papers/arxiv-2307.12162/ExpurgationRefinement.lean` | 547 |
| `Papers/arxiv-2307.12162/Witnesses.lean` | 432 |
| `Papers/arxiv_2307_12162/` | 106 |
| **Total (`Papers/arxiv-2307.12162*`)** | **2,799** |
| **Total including new Layer 3 `PaperLib` modules** | **5,243** |
