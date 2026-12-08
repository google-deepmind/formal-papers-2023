# LLMZip: Lossless Text Compression using Large Language Models

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, constructions, and theorems in *LLMZip: Lossless Text Compression using Large Language Models* (`arXiv:2306.04050v2`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *LLMZip: Lossless Text Compression using Large Language Models*
- **Author(s)**: Chandra Shekhara Kaushik Valmeekam, Krishna Narayanan, Dileep Kalathil, Jean-Francois Chamberland, Srinivas Shakkottai
- **Copyright**: Copyright © 2023 Chandra Shekhara Kaushik Valmeekam, Krishna Narayanan, Dileep Kalathil, Jean-Francois Chamberland, Srinivas Shakkottai (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.04050 (`arXiv:2306.04050v2`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers the mathematical framework in Sections 2 and 3 of `arXiv:2306.04050v2` under standard Lean axioms:

- **Variable-length sequential tokenization (`Papers.arxiv_2306_04050.Tokenizer`)**: causal variable-length tokenizers with uniformly bounded token character spans $1 \le B_i < \overline{B}$, emission hitting times $m_i(\mathbf{s}) = \min \{n \mid \mathrm{length}(T(\mathbf{s}_n)) \ge i\}$, non-injectivity on arbitrary truncated prefixes versus restricted injectivity at hitting times, equivalence of token-prefix and hitting-time character-prefix cylinder events, prefix-free dictionary construction, and a concrete binary-to-ternary example.
- **Rank-ordered prediction and lossless reconstruction (`Papers.arxiv_2306_04050.RankCoding`)**: descending probability sort permutation $\gamma_i$, sorted probability tail inequality $\tilde{q}_i(r) \le (r + 1)^{-1}$, Shannon entropy invariance under bijective rank relabeling, sequential rank encoding and decoding, and end-to-end lossless reconstruction when composed with injective bit compressors and prefix-free dictionary tokenizers.
- **Entropy rate scaling and cross-entropy upper bounds (`Papers.arxiv_2306_04050.EntropyBounds`, supported by `PaperLib.InformationTheory.UniversalCoding.CoverKing`)**: the Shannon–McMillan–Breiman theorem in bits, the Cover–King sequential cross-entropy lower bound (and its ergodic limit for stationary finite-memory causal predictors), the tokenization entropy rate identity $H(\mathbf{S}) = H(\mathbf{X}) / \mathbb{E}[B]$, and the asymptotic upper bound on $H(\mathbf{S})$ from causal and finite-memory language models.
- **Token-by-token compression, arithmetic coding, and joint witness (`Papers.arxiv_2306_04050.CompressionSchemes`)**: Kraft-inequality prefix-free token-by-token encoding ($\rho_{\mathrm{LLaMA+TbyT}}$), injectivity of sequential variable-length bit encoding, finite-horizon sandwich bounds between $\rho_{\mathrm{LLaMA+TbyT}}$, $\rho_{\mathrm{LLM+AC}}$, and empirical cross-entropy per character, asymptotic source-coding bounds, and a concrete fair Bernoulli shift witness jointly satisfying all hypotheses.

The empirical compression experiments in Section 4 (evaluating LLaMA-7B on `text8` and Project Gutenberg text samples) are numerical benchmarks rather than mathematical statements and are outside the formal scope.

## Module Map

- `Papers/arxiv_2306_04050/`: top-level umbrella importing all paper modules.
- `Papers/arxiv-2306.04050/Tokenizer.lean`: sequential variable-length tokenizers, hitting times, restricted injectivity, cylinder equivalence, prefix-free dictionary construction, and `boolThreeTokenizer`.
- `Papers/arxiv-2306.04050/RankCoding.lean`: descending probability ranking permutation, rank-tail bounds, entropy invariance, sequential rank encoder/decoder, and lossless reconstruction.
- `Papers/arxiv-2306.04050/EntropyBounds.lean`: full-measure convergence events, $H(\mathbf{S}) = H(\mathbf{X}) / \mathbb{E}[B]$, and asymptotic cross-entropy upper bounds for causal and finite-memory predictors.
- `Papers/arxiv-2306.04050/CompressionSchemes.lean`: token-by-token prefix-free compression, arithmetic coding block bounds, asymptotic rate bounds, and the joint Bernoulli shift witness.
- `PaperLib/InformationTheory/UniversalCoding/CoverKing.lean`: reusable library development of base-$2$ process entropy rate, process Shannon–McMillan–Breiman, the Cover–King sequential cross-entropy lower bound, and ergodic finite-memory predictor limits.
