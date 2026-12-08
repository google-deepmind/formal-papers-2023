# Conway's Game of Life is Omniperiodic (`arXiv:2312.02799v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Conway's Game of Life is Omniperiodic* by Nico Brown, Carson Cheng,
Tanner Jacobi, Maia Karpovich, Matthias Merzenich, David Raucci, and Mitchell Riley. All main
theorems and constructions are proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), and the Section 2.7 remark claiming `(p14)` Tumbler is strictly volatile
(`omniperiodicity.tex:580`, `arXiv:2312.02799v1`) is formally refuted in
`Papers.arxiv_2312_02799.not_isStrictlyVolatile_gallery14` (with no downstream results affected).

## Source & Attribution

- **Title**: *Conway's Game of Life is Omniperiodic*
- **Author(s)**: Nico Brown, Carson Cheng, Tanner Jacobi, Maia Karpovich, Matthias Merzenich, David Raucci, Mitchell Riley
- **Copyright**: Copyright © 2023 Nico Brown, Carson Cheng, Tanner Jacobi, Maia Karpovich, Matthias Merzenich, David Raucci, Mitchell Riley (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.02799 (`arXiv:2312.02799v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

- **Section 2.7 strict-volatility remark (`omniperiodicity.tex:580`, `arXiv:2312.02799v1`):**
  The source paper defines *strictly volatile* oscillators as *"patterns where every cell oscillates
  at the full period"* and remarks: *"of all the oscillators displayed in this document, only figure
  eight, tumbler, pentadecathlon and Rob's p16 are strictly volatile."* While `(p8)` Figure eight,
  `(p15)` Pentadecathlon, and `Rob's p16` are indeed strictly volatile (proved in
  `Papers.arxiv_2312_02799.isStrictlyVolatile_gallery8`,
  `Papers.arxiv_2312_02799.isStrictlyVolatile_gallery15`, and
  `Papers.arxiv_2312_02799.isStrictlyVolatile_robsP16`), `(p14)` Tumbler (`gallery14Config`) is
  not strictly volatile of period `14`: along its `14`-generation orbit on an `11 × 9` grid, six
  cells—specifically `(2, 4)`, `(3, 4)`, `(4, 4)`, `(6, 4)`, `(7, 4)`, and `(8, 4)`—become alive and
  oscillate with minimal period `7 < 14`. Strict volatility of `(p14)` Tumbler is disproved under
  standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in
  `Papers.arxiv_2312_02799.not_isStrictlyVolatile_gallery14` (with all six period-`7` live cells
  verified in `Papers.arxiv_2312_02799.gallery14_period7_cells`, and standing-hypothesis
  non-vacuity verified in `Papers.arxiv_2312_02799.isFiniteOscillator_gallery14`). No downstream
  results are affected (omniperiodicity uses only `Dynamics.IsFiniteOscillator`, which holds for
  `(p14)` Tumbler in `Papers.arxiv_2312_02799.isFiniteOscillator_gallery14`).
- **Period-1 still life (`omniperiodicity.tex:141, 580`):** Section 1 reserves the term
  *oscillator* for patterns of period `≥ 2` (calling period-`1` patterns *still lifes*). Under
  `Dynamics.IsStrictlyVolatile`, any period-`1` still life such as `(p1)` Block (`gallery1Config`)
  satisfies strict volatility vacuously (`Papers.arxiv_2312_02799.isStrictlyVolatile_gallery1`).

## Scope

All results in `Papers.arxiv_2312_02799` are proved with zero `sorry`s on canonical carriers from
`PaperLib.Dynamics.CellularAutomaton.TwoDimensional` and
`PaperLib.Dynamics.CellularAutomaton.Bitboard`:

- **Main Theorem (`isOmniperiodic_conwayLife`)**: Conway's Game of Life (`Dynamics.conwayLife`
  on `ℤ × ℤ → Bool`) is omniperiodic (`Dynamics.IsOmniperiodic Dynamics.conwayLife`): for every
  `p ≥ 1`, there exists a finite-support pattern oscillating with exact minimal period `p`.
- **Small Periods `1 ≤ p ≤ 42` (`exists_isFiniteOscillator_gallery`)**: verified bitboard evolution
  and minimal-period certificates for all `42` Gallery oscillators in the paper, together with
  `isStillLife_gallery1` and `isStrictlyVolatile_gallery1` for `(p1)` Block.
- **Snark Loops `p ≥ 43` (`exists_isFiniteOscillator_snarkLoop`)**: verified bitboard certificate
  for `(p43) Snark loop` (`isFiniteOscillator_snarkLoop43`) and a parametric four-Snark loop
  construction with `8` equally spaced gliders (`snarkLoopConfig p`,
  `isFiniteOscillator_snarkLoop`) for all `p ≥ 44`, proved via a verified `30`-generation Snark
  reflection trace (`reflConfig`), closed-form incoming/outgoing glider trajectories (`gInLocal`,
  `gOut`), dihedral symmetries (`rot90Config`, `rot180Around`), and Chebyshev `3`-separation
  decoupling (`Dynamics.outerTotalisticCA_configIUnion_of_isSeparated`).
- **Additional Paper Constructions & Volatility Claims**:
  - Section 1 glider spaceship identification (`singleGlider_zero_eq_gliderConfig`,
    `isSpaceship_singleGlider`).
  - Infinite evenly-spaced diagonal glider-stream oscillators for all `p ≥ 14`
    (`gliderStream`, `isOscillator_gliderStream`, `exists_isOscillator_conwayLife_of_ge`,
    `not_isFinitePattern_gliderStream`, Section 2).
  - Section 2.4 general disjoint LCM period-multiplier construction
    (`exists_isFiniteOscillator_lcm`, `exists_isFiniteOscillator_lcm_trivial`) and welded
    period-`12` oscillator (`p12TrivialConfig`, `isFiniteOscillator_p12Trivial`,
    `not_hasLeastPeriod_p12Trivial`, `not_isStrictlyVolatile_p12Trivial`).
  - Section 2.7 strict-volatility certificates (`Dynamics.IsStrictlyVolatile`) for `(p8)` Figure
    eight, `(p15)` Pentadecathlon, `Rob's p16`, `(p2)` phoenix, and `statorless p5`, the formal
    counterexample (`not_isStrictlyVolatile_gallery14`, `gallery14_period7_cells`) for `(p14)`
    Tumbler, and negative strict-volatility certificates (`not_isStrictlyVolatile_gallery*`,
    `not_isStrictlyVolatile_snarkLoop43`, `not_isStrictlyVolatile_snarkLoop`) for all remaining
    Gallery oscillators (`p ∈ {2..42} \ {8, 15}`) and Snark loops (`p ≥ 43`).

## Module Guide

- `Papers/arxiv_2312_02799/` — top-level umbrella re-exporting all submodules.
- `Papers/arxiv_2312_02799/BitboardWitness.lean` — short-circuiting bitboard trace verifiers for
  oscillators and strict volatility.
- `Papers/arxiv_2312_02799/GalleryLow.lean` — Gallery oscillators for periods `1–20`.
- `Papers/arxiv_2312_02799/GalleryMid.lean` — Gallery oscillators for periods `21–27`.
- `Papers/arxiv_2312_02799/GalleryMidHigh.lean` — Gallery oscillators for periods `28–33`.
- `Papers/arxiv_2312_02799/GalleryHigh.lean` — Gallery oscillators for periods `34–40`.
- `Papers/arxiv_2312_02799/GalleryTop.lean` — Gallery oscillators for periods `41–42`.
- `Papers/arxiv_2312_02799/Gallery.lean` — combined `1 ≤ p ≤ 42` Gallery period dispatcher
  (`exists_isFiniteOscillator_gallery`).
- `Papers/arxiv_2312_02799/GliderStream.lean` — infinite diagonal glider streams for `p ≥ 14`
  (`exists_isOscillator_conwayLife_of_ge`, `not_isFinitePattern_gliderStream`) and
  `isSpaceship_singleGlider`.
- `Papers/arxiv_2312_02799/SpecialPatterns.lean` — Section 2.4 LCM period-multiplier theorems,
  `p12-trivial`, Section 2.7 strict-volatility certificates, and the `(p14)` Tumbler counterexample.
- `Papers/arxiv_2312_02799/SnarkLoop43.lean` — period-`43` Snark loop bitboard certificate.
- `Papers/arxiv_2312_02799/SnarkReflector.lean` — bare Snark still life, `30`-generation reflection
  orbit, incoming/outgoing glider trajectories, and local `3`-separation certificates.
- `Papers/arxiv_2312_02799/SnarkLoop.lean` — parametric four-Snark loop for `p ≥ 44`,
  `exists_isFiniteOscillator_snarkLoop`, and `isOmniperiodic_conwayLife`.
