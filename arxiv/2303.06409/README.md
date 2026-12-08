# Formalization of `arXiv:2303.06409v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *"An Implementation of the Optimal Scheme for Energy Efficient Bus Encoding"* (`arXiv:2303.06409v2`, Sections II–III and Figures 1–4), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Formalization Notes

1. **Perfection hypothesis omitted in syndrome-code optimality claim** (`arxiv2024.tex:309`, Section III.C, `arXiv:2303.06409v2`):
   - **Source claim**: *"If we use a linear code with maximum correction capability $t$ the resulting scheme is therefore an implementation of the optimal bus encoder with codewords of maximum weight $t$."*
   - **Note**: Requiring only that a binary $(N, K)$ linear code have maximum error-correction capability $t = \lfloor (d_{\min} - 1)/2 \rfloor$ does not guarantee that every syndrome coset leader has weight at most $t$, nor that the induced $(N - K, N)$ syndrome-based bus encoder achieves the optimal average Hamming distance $D_\mathrm{opt}(N - K, K)$. These conclusions hold when the code is $t$-perfect (`TauCeti.IsPerfectCode`), which is satisfied by all three code families discussed in the paper (`arxiv2024.tex:310`: odd repetition codes, binary Hamming codes, and the punctured binary Golay $(23, 12)$ code).
   - **Formal counterexample (`Papers.arxiv_2303_06409.nonPerfectExampleCode_syndrome_counterexample`)**: Proved under standard Lean axioms using the $[8, 3, 3]$ binary linear code `nonPerfectExampleCode` (`N = 8`, `K = 3`, `k = 5`, `b = 3`, $d_{\min} = 3$, exact error-correction capability $t = 1$, non-perfect since $8 \cdot (1 + 8) = 72 \ne 256$). For every $5 \times 8$ parity-check matrix checking `nonPerfectExampleCode` and every complete coset-leader syndrome decoder `dec`, some syndrome maps to a coset leader of weight at least $3 > t$, and the resulting $(5, 8)$ bus encoder satisfies $D_\mathrm{opt}(5, 3) = 27/16 < \mathrm{avgHammingDist}(\mathrm{syndromeBusEncoder}\, \mathrm{dec}, x_{\mathrm{prev}})$ for all previous bus words $x_{\mathrm{prev}}$.
   - **Adjusted formulation (`Papers.arxiv_2303_06409.avgHammingDist_syndromeBusEncoder_of_isPerfectCode`)**: Under the additional hypothesis `TauCeti.IsPerfectCode (C : Set (Fin n → ZMod 2)) t` with $t \le n$, every coset leader has weight at most $t$, the differential codebook covers precisely the closed Hamming $t$-ball, and `syndromeBusEncoder dec` attains exact optimality $D_\mathrm{opt}(k, n - k)$.

## Source & Attribution

- **Title**: *An Implementation of the Optimal Scheme for Energy Efficient Bus Encoding*
- **Author(s)**: Lorenzo Valentini, Marco Chiani
- **Copyright**: Copyright © 2023 Lorenzo Valentini, Marco Chiani (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.06409 (`arXiv:2303.06409v2`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion documentation are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Implementation Notes

- **Syndrome-coding optimality refinement**: The syndrome-coding optimality claim at `arxiv2024.tex:309` omits $t$-perfection (`TauCeti.IsPerfectCode`). Both a counterexample on the $[8, 3, 3]$ non-perfect code (`Papers.arxiv_2303_06409.nonPerfectExampleCode_syndrome_counterexample`, together with explicit existence witness `Papers.arxiv_2303_06409.exists_nonPerfectExampleCode_syndrome_counterexample`) and the adjusted formulation assuming `IsPerfectCode` (`Papers.arxiv_2303_06409.avgHammingDist_syndromeBusEncoder_of_isPerfectCode`) are formally proved, together with full perfection and optimality proofs for odd repetition codes, binary Hamming codes, and the punctured binary Golay $(23, 12)$ code.
- **Circuit complexity & plot notes**: In Section III.D (`arxiv2024.tex:404-412`), the general per-word cost $n m\,\mathcal{C}_\mathrm{c}(n) + 2 m\,\mathcal{C}_\mathrm{a}(n)$ simplifies to $(n + 2) D_\mathrm{opt}(k, b)\,\mathcal{C}_\mathrm{c}(n)$ under the identification $\mathcal{C}_\mathrm{a}(n) = \mathcal{C}_\mathrm{c}(n)$; both the general formula (`avgStepCost_optCnsDiffEncode`) and the $\mathcal{C}_\mathrm{a}(n) = \mathcal{C}_\mathrm{c}(n)$ total (`totalAvgComplexity_optCnsEncoder`) are proved. Figure 2 (`StableFigures/SyndromeBasedCoding.pdf`) labels the transition word at time step $j$ as $\mathbf{d}_{j+1}$ rather than $\mathbf{d}_j$; the formalization uses the uniform-step transition vector $\mathbf{d}_j = \mathbf{x}_j \oplus \mathbf{x}_{j-1}$. In Figure 4 (`EnergySaving_OptimumBound.tex`), the `PPM_0` legend marker is placed at horizontal coordinate $2047$ ($n = 2^{11}-1$) on the $b$-axis whereas redundancy is $b = n - k = 2036$; `energySaving_11_eq_of_ge` verifies that the energy saving saturates at $9217/11264 \approx 0.81827$ for all $b \ge 2036$.

## Module Map

- `Papers/arxiv_2303_06409/` — Root module re-exporting all sections under `Papers.arxiv_2303_06409`.
- `Papers/arxiv_2303_06409/Defs.lean` — Section II (Sections II.A–II.B, Fig. 1): invertible differential bus encoders, average Hamming distance (`D_unc`, `D_opt`, `d_max`), universal optimality lower bound, equality characterization, redundancy monotonicity, $2 d_{\max}(k, b) \le k + b$ for $b > 0$, and binary-to-integer equivalence.
- `Papers/arxiv_2303_06409/ExtremalSchemes.lean` — Sections III.A–III.B: Data Bus Inversion (DBI) for $b = 1$ (invertibility, $\lceil k/2 \rceil$ transition bound, optimality) and $\mathrm{PPM}_0$ for $b = 2^k - 1 - k$ (`D_min(k) = 1 - 2^{-k}`, global minimality across all redundancies, and $(15, 11)$ ratio $15/32$).
- `Papers/arxiv_2303_06409/SyndromeCoding.lean` — Section III.C (Fig. 2): syndrome/coset-leader bus encoders, `IsPerfectCode` optimality refinement, and `[8, 3, 3]` non-perfect counterexample.
- `Papers/arxiv_2303_06409/PerfectCodeSchemes.lean` — Section III.C (`arxiv2024.tex:310-317`): odd repetition vs. DBI equivalence, binary Hamming `(2^m - 1, 2^m - 1 - m)` and `(15, 11)`, punctured binary Golay `(23, 12)` ($3$-perfection and $D_\mathrm{opt}(11, 12) = 2921/1024$), and block partitioning.
- `Papers/arxiv_2303_06409/CombinatorialNumberSystem.lean` — Section III.D (Figs. 3–4): bounded combinadic representation and greedy formula Eq. (11), MPPM bijection and $m$-clock accumulator circuit correctness, full optimal CNS encoder/decoder and $m \le n/2$ clock bound, $m(n - m + 1)$ binomial table size and reuse, expected gate complexity, and exact $k = 11$ energy-saving curve values.
