# On Lacunary Statistical Convergence and Lacunary Strong Cesàro Convergence by Moduli

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of María del Pilar Romero de la Rosa, *"On lacunary statistical convergence and lacunary strong Cesàro convergence by moduli"*, `arXiv:2302.10218v1` (submitted 2023-02-17).

## Source & Attribution

- **Title:** On lacunary statistical convergence and lacunary strong Cesàro convergence by moduli
- **Author:** María del Pilar Romero de la Rosa
- **Copyright:** Copyright © 2023 María del Pilar Romero de la Rosa (retained under the source license below).
- **Source:** https://arxiv.org/abs/2302.10218 (`arXiv:2302.10218v1`, 2023-02-17)
- **Source Paper License:** Creative Commons Attribution 4.0 International (`CC BY 4.0`) — https://creativecommons.org/licenses/by/4.0/ (legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties:** The original preprint is licensed without warranties of any kind, as set forth in Section 5 of Creative Commons Attribution 4.0 International (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice:** The Lean 4 modules under `Papers/arxiv_2302_10218/` (exported via `Papers/arxiv_2302_10218/`) together with `Papers/arxiv_2302_10218/README.md` constitute an AI-generated formalization adapted from `arXiv:2302.10218v1`, translating the informal mathematical definitions, propositions, theorems, corollaries, and proofs into machine-checked Lean 4 code. No endorsement by, or affiliation with, the original author is implied.

## Formalization Notes

None.

## Scope & Verification Summary

All compiled definitions, benchmark modulus examples, lemmas, propositions, theorems, and corollaries in `arXiv:2302.10218v1` — along with every cited prerequisite (Nakano–Maddox modulus functions, the principal branch $W_0$ of the Lambert $W$ function, Freedman–Sember–Raphael lacunary Cesàro equivalence, and compatible-modulus Cesàro/statistical equivalences) — are formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Zero external axioms, `megatheorem` declarations, or conditional open-conjecture hypotheses are used.

For the converse theorems that construct separating sequences inside the ambient normed space $X$ (Theorem 3.4, Theorem 4.3, Proposition 5.1(ii), Proposition 5.2(2), and Corollary 5.3), the standard tacit non-triviality assumption $X \neq \{0\}$ is stated explicitly via `[Nontrivial X]`. Consecutive lacunary ratios $q_r = k_r / k_{r-1}$ and block tail suprema are valued in `ℝ≥0∞` so that $\liminf_{r \to \infty} q_r$, $\limsup_{r \to \infty} q_r < \infty$, and unbounded sequence tails behave faithfully without conditionally complete real default values. In Section 4, Theorem 4.3 is proved both for the literal uniform integrability predicate of Definition 4.2 (`Papers.arxiv_2302_10218.IsLacunaryUniformlyIntegrable`) and for the step-normalized Khan–Orhan counterpart (`Papers.arxiv_2302_10218.IsLacunaryMeanUniformlyIntegrable`) appearing in equation (4.4).

## Mathematical Overview & Module Mapping

Reusable foundations live in `PaperLib/Analysis/Summability/` (`ModulusFunction.lean`, `LacunaryCesaro.lean`, and `ModulusCesaro.lean` in `namespace SequenceSpace`) and `PaperLib/Analysis/SpecialFunctions/LambertW.lean`. Paper-specific modules live under `Papers/arxiv_2302_10218/` (in `namespace Papers.arxiv_2302_10218`) under `Papers/arxiv_2302_10218/`:

| Paper Section | Module | Formalized Content |
| :--- | :--- | :--- |
| Section 2 | `Papers/arxiv_2302_10218/Defs.lean` (`PaperLib/Analysis/Summability/ModulusFunction.lean`, `LacunaryCesaro.lean`) | Lacunary sequences $\theta = (k_r)$ with $k_0 = 0$ and $h_r \to \infty$; lacunary density $d_\theta$, modulus density $d_f$, and lacunary $f$-density $d_{f,\theta}$; spaces $N_\theta$, $S_\theta$, $S_\theta^f$, and $N_\theta^f$ (Definition 2.1); compatible moduli (Definition 2.2), $\theta$-compatible moduli (Definition 2.4), compatibility $\implies$ $\theta$-compatibility; Remark 2.3 benchmark moduli $x^p + x^q$, $x^p + \ln(x + 1)$, $x + \frac{x}{x + 1}$, $\ln(x + 1)$, and $W_0(x)$. |
| Section 3 | `Papers/arxiv_2302_10218/ThetaCompatibility.lean` | Theorem 3.1 ($N_\theta^f \subseteq N_\theta$ and $S_\theta^f \subseteq S_\theta$ for every modulus $f$); Theorem 3.2 ($S_\theta = S_\theta^f$ for $\theta$-compatible $f$); Theorem 3.3 ($N_\theta^f = N_\theta$ for $\theta$-compatible $f$); Theorem 3.4 ($S_\theta = S_\theta^f \implies f$ is $\theta$-compatible and $N_\theta = N_\theta^f \implies f$ is $\theta$-compatible), resolving the question of Bhardwaj and Dhawan ($S_\theta^f = S_\theta \iff f$ is $\theta$-compatible). |
| Section 4 | `Papers/arxiv_2302_10218/UniformIntegrability.lean` | Theorem 4.1 ($N_\theta^f \subseteq S_\theta^f$); Definition 4.2 lacunary uniform integrability $I_\theta$ ($\ell_\infty(X) \subseteq I_\theta$ and shift invariance $x \in I_\theta \implies x - L \in I_\theta$) alongside its step-normalized counterpart; Theorem 4.3 ($S_\theta^f \cap I_\theta \subseteq N_\theta^f \iff f$ is $\theta$-compatible). |
| Section 5 | `Papers/arxiv_2302_10218/CesaroComparison.lean` (`PaperLib/Analysis/Summability/ModulusCesaro.lean`) | Proposition 5.1 ($1 < \liminf q_r \implies N^f \subseteq N_\theta^f$, and converse for compatible $f$); Proposition 5.2 ($\limsup q_r < \infty \implies N_\theta^f \subseteq N^f$ for compatible $f$, and converse under $\theta$-compatibility alone); Corollary 5.3 ($N_\theta^f = N^f \iff 1 < \liminf q_r \le \limsup q_r < \infty$ for compatible $f$); infinite-dimensional $\ell^2(\mathbb{N}, \mathbb{R})$ witnesses and strict-inclusion counterexamples. |
