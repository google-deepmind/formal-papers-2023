# Two-Server Private Information Retrieval with Optimized Download Rate and Result Verification

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Stanislav Kruglik, Son Hoang Dau, Han Mao Kiah, and Huaxiong Wang,
*Two-Server Private Information Retrieval with Optimized Download Rate and Result Verification*
(`arXiv:2301.11730v3`), proved entirely under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

## Formalization Notes

See `## Formalization Notes`.

All four theorems in `full_version.tex` (`arXiv:2301.11730v3`)
hold as stated under the paper's standing assumptions (odd prime base-field order $p \ge 3$ and
distinct nonzero evaluation points $u_1, u_2 \in \mathbb{F}_p \setminus \{0\}$). Minor
notational slips in the source prose (such as writing $\frac{\Delta_0}{\Delta_1}$ instead of
$\frac{\Delta_1}{\Delta_0}$ in the proof of Theorem 2 at `full_version.tex:475`, or writing
$z_2, w_2$ instead of $z_1, w_1$ in the proof of Theorem 4 at `full_version.tex:691,694`) do not
affect the validity of any theorem statement.

## Source & Attribution

- **Title**: *Two-Server Private Information Retrieval with Optimized Download Rate and Result Verification*
- **Author(s)**: Stanislav Kruglik, Son Hoang Dau, Han Mao Kiah, Huaxiong Wang
- **Copyright**: Copyright © 2023 Stanislav Kruglik, Son Hoang Dau, Han Mao Kiah, Huaxiong Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.11730 (`arXiv:2301.11730v3`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, constructions, equations, theorems, and remarks in
`full_version.tex` (`arXiv:2301.11730v3`) are formalized in
`namespace Papers.arxiv_2301_11730` under standard Lean axioms:

- **Section 1 (PIR Capacity)**: Finite-database capacity `pirCapacity` and asymptotic limit
  `tendsto_pirCapacity`.
- **Section 2 (Shamir-Based PIR & Verifiable PIR Model)**: 2×2 Vandermonde inversion
  (`vandermonde2`, `reconCoeffA`, `reconCoeffB`, `vandermonde2_inv_mulVec_scaledShamir`),
  baseline scheme $\Pi_0$ (`schemePi0`, correctness, 1-privacy, download rate $1/2$, and
  non-verifiability with forging probability $1$), and Definitions 1–8 (`TwoServerVerifiablePIR`,
  `IsCorrect`, `IsPrivate`, `expPriV`, `expPubV`, `isNegligible_iff_paper` bridging to
  `Computability.IsNegligible`, `IsITVerifiable`, and `dlogExperiment`/`dlogAdvantage`).
- **Section 3.1 (Scheme $\Pi_1$, Theorem 1)**: Construction `schemePi1`, correctness, 1-privacy,
  download rate $1/4$, $(1, \frac{1}{p-1})$-verifiability (`schemePi1_isITVerifiable`), and
  sharpness (`schemePi1_verifiability_sharp`).
- **Section 3.2 (Scheme $\Pi_2$, Theorem 2)**: Publicly verifiable scheme `schemePi2` over a
  prime-order cyclic group (generalized to any finite extension $\mathbb{F}_{p^t}/\mathbb{F}_p$
  via coordinatewise exponentiation in a basis, specializing literally to $t = 1$), correctness,
  1-privacy, download rate $1/4$, explicit black-box discrete logarithm reduction
  `dlogReductionPi2`, concrete bound `schemePi2_expPubV_le_dlogAdvantage`, and asymptotic
  computational verifiability `schemePi2_isNegligible_of_dlog`.
- **Section 3.3 (Scheme $\Pi_3$, Theorem 3 & Remark 1)**: Order-$p$ subgroup `OrderPElem` of
  $(\mathbb{Z}/r\mathbb{Z})^\times$ for $p \mid (r - 1)$, homomorphic hash `homHash`, scheme
  `schemePi3`, correctness, 1-privacy, download rate bound `pi3DownloadRate_lt_half` and limit
  `tendsto_pi3_downloadRate` ($\to 1/2$ from below),
  hash-collision probability decomposition `schemePi3_expPriV_le_hashCollision_add`, explicit
  black-box discrete logarithm reduction `dlogReductionPi3` for collision resistance
  (`hashCollisionProb_le_mul_dlogAdvantage`), combined concrete bound
  `schemePi3_expPriV_le_dlogAdvantage`, asymptotic computational verifiability
  `schemePi3_isNegligible_of_dlog`, and the Remark 1 linearly homomorphic commitment
  generalization (`schemePi3Commitment`).
- **Section 4 (Comparisons & Scheme $\mathbb{A}$, Theorem 4)**: Alternative scheme `schemeAlt`
  with secret evaluation points, correctness, 1-privacy, download rate $1/4$, sharp
  $(1, \frac{1}{p-2})$-verifiability (`schemeAlt_isITVerifiable_sharp`,
  `schemeAlt_verifiability_sharp`), the Schwartz–Zippel polynomial root bound
  `card_alt_solutions_le_schwartz_zippel` and $(1, \frac{2(p-1)}{(p-2)^2})$-verifiability
  (`schemeAlt_isITVerifiable`), parameter comparison inequalities from Table 1, and concrete
  finite-field instantiations.

Computational verifiability (Definition 7) in Theorems 2 and 3 is formalized via explicit
black-box reductions (`dlogReductionPi2`, `dlogReductionPi3`) together with exact finite-group
advantage inequalities and asymptotic `Computability.IsNegligible` transfer for
security-parameter families, without introducing unverified complexity assumptions or extra
axioms.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2301_11730/` | Umbrella export for all modules |
| `Papers/arxiv_2301_11730/Defs.lean` | PIR capacity, Vandermonde/Shamir algebra, Definitions 1–6 and 8 |
| `Papers/arxiv_2301_11730/SchemePi0AndPi1.lean` | Baseline scheme $\Pi_0$ and IT-verifiable scheme $\Pi_1$ (Theorem 1) |
| `Papers/arxiv_2301_11730/SchemePi2.lean` | Publicly verifiable scheme $\Pi_2$ and DLog reductions (Theorem 2) |
| `Papers/arxiv_2301_11730/SchemePi3.lean` | Homomorphic-hash scheme $\Pi_3$, DLog reductions (Theorem 3), Remark 1 |
| `Papers/arxiv_2301_11730/SchemeAlt.lean` | Alternative scheme $\mathbb{A}$ (Theorem 4), comparisons, instantiations |
