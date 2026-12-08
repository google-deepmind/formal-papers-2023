# Centers of Quantum-Wajsberg Algebras (`arXiv:2311.02483v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Lavinia Corina Ciungu, *Centers of quantum-Wajsberg algebras*,
`arXiv:2311.02483v2`.

## Formalization Notes

Source: Lavinia Corina Ciungu, *Centers of quantum-Wajsberg algebras*, `arXiv:2311.02483v2`
(`https://arxiv.org/abs/2311.02483`).

All checks, counterexamples, and amended statements below are verified in Lean 4 under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Section 4, Proposition 4.4(2)

- **Printed statement**: Under the Section 4 standing assumption that $(X, \to, {}^*, 1)$ is a
  quantum-Wajsberg algebra, item (2) of Proposition 4.4 states that for all
  $x, y, z \in \mathcal{Z}(X)$,
  $$x \odot (y \Cap z) = (x \odot y) \Cap (x \Cup z) \quad (\text{distributivity of } \odot \text{ over } \Cap).$$
- **Typographical note**: In the second factor on the right-hand side, $x \Cup z$ is a
  typographical slip for $x \odot z$. As indicated by the parenthetical description
  "(distributivity of $\odot$ over $\Cap$)", by the derivation in the proof (concluding
  $= (x \odot y) \Cap (x \odot z)$), and by its invocation in the proof of Proposition 4.6(2),
  the intended identity is
  $$x \odot (y \Cap z) = (x \odot y) \Cap (x \odot z).$$
- **Counterexample to the literal printed formula**: In any nontrivial quantum-Wajsberg algebra $X$
  (for example `Bool` or the six-element quantum-Wajsberg algebra `SixElemOMLQW` of Example 5.13),
  the elements $x = 1$, $y = 1$, and $z = 0$ belong to $\mathcal{Z}(X)$ while
  $$1 \odot (1 \Cap 0) = 1 \odot 0 = 0 \neq 1 = 1 \Cap 1 = (1 \odot 1) \Cap (1 \Cup 0).$$
  This disproof is formalized on genuine `QuantumWajsbergAlgebra` carriers in
  `Papers/arxiv_2311_02483/Examples.lean` (`Papers.arxiv_2311_02483.odot_one_cap_one_zero_ne_cap_odot_cup`,
  `Papers.arxiv_2311_02483.not_forall_odot_cap_eq_cap_odot_cup`,
  `Papers.arxiv_2311_02483.exists_mem_centerSet_sixElemOMLQW_odot_cap_ne`, and
  `Papers.arxiv_2311_02483.exists_mem_centerSet_bool_odot_cap_ne`).
- **Formalized statement**: The intended distributivity law
  $x \odot (y \Cap z) = (x \odot y) \Cap (x \odot z)$ for $x, y, z \in \mathcal{Z}(X)$ is proved in
  `Papers/arxiv_2311_02483/CenterLattice.lean` as
  `Papers.arxiv_2311_02483.odot_cap_wajsbergCenter` and
  `Papers.arxiv_2311_02483.odot_cap_of_mem_centerSet`.

## Source & Attribution

- **Title**: *Centers of quantum-Wajsberg algebras*
- **Author(s)**: Lavinia Corina Ciungu
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2311.02483 (`arXiv:2311.02483v2`); arXiv math.LO (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, lemma, proposition, theorem, corollary, concrete example, and remark in
`arXiv:2311.02483v2` is formalized inside `namespace Papers.arxiv_2311_02483` and proved under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems
or unproved hypotheses.

All results are stated on shared upstream algebraic and order-theoretic carriers:
- `BEAlgebra`, `BoundedBEAlgebra`, `InvolutiveBEAlgebra` (`PaperLib.Logic.QuantumAlgebra.BEAlgebra`)
- `BCKAlgebra`, `BoundedBCKAlgebra`, `BEAlgebra.IsSupComm` (`PaperLib.Logic.QuantumAlgebra.BCKAlgebra`)
- `LeftMBEAlgebra`, `InvolutiveLeftMBEAlgebra`, `LeftQuantumMVAlgebra` (`PaperLib.Logic.QuantumAlgebra.MBEAlgebra`, `PaperLib.Logic.QuantumAlgebra.QuantumMVAlgebra`)
- `QuantumWajsbergAlgebra` (`PaperLib.Logic.QuantumAlgebra.QuantumWajsberg`)
- `WajsbergAlgebra` (`PaperLib.Algebra.MVAlgebra.Defs.Wajsberg`, `PaperLib.Logic.QuantumAlgebra.WajsbergEquivalence`)
- `KleeneLattice` (`PaperLib.Order.Lattice.InvolutionLattice`)
- `Ortholattice`, `ComplOrthomodularLattice`, `OrthomodularLattice` (`PaperLib.Logic.NonClassical.OrthomodularLattice`, `PaperLib.Order.Lattice.InvolutionKleeneLattice`)

One minor typographical slip in Section 4, Proposition 4.4(2) is documented alongside compiling
counterexamples and the intended distributivity law in `## Formalization Notes`.

## Module Map

- `Papers/arxiv_2311_02483/`: top-level umbrella re-exporting all modules of the formalization.
- `Papers/arxiv_2311_02483/Defs.lean`: bundled subalgebras (`QWSubalgebra`) of a quantum-Wajsberg
  algebra, the commutation relation `Commutes` ($x \mathcal{C} y$), the commutative center set
  `centerSet` ($\mathcal{Z}(X)$), quasi-linearity `IsQuasiLinear`, and the OML-center set
  `omlCenterSet` ($\mathcal{O}(X)$) and operations `cupL` ($\Cup_L$), `capL` ($\Cap_L$), and `leL`
  ($\le_L$).
- `Papers/arxiv_2311_02483/Basic.lean`: Section 2 preliminary identities in involutive BE algebras
  and quantum-Wajsberg algebras, equivalence of `(Pqmv)` and `(QW)`, characterizations of
  commutative quantum-Wajsberg (Wajsberg) algebras via $\Cap$-commutativity and coincidence of
  $\le$ with $\le_Q$, and quantum-order bounds in bounded commutative BCK algebras.
- `Papers/arxiv_2311_02483/WajsbergCenter.lean`: Section 3 properties of commuting elements,
  closure of $\mathcal{Z}(X)$ under $0$, $1$, ${}^*$, $\Cap$, $x^* \to y$, and $\to$, the Wajsberg
  subalgebra `wajsbergCenter X`, characterization of Wajsberg algebras by $\mathcal{Z}(X) = X$, and
  linear ordering of `wajsbergCenter X` when $X$ is quasi-linear.
- `Papers/arxiv_2311_02483/CenterLattice.lean`: Section 4 distributivity identities on
  $\mathcal{Z}(X)$, ambient and intrinsic lattice bounds, bounded distributive sublattice
  structure, and `KleeneLattice` structure on `wajsbergCenter X`.
- `Papers/arxiv_2311_02483/OMLCenter.lean`: Section 5 closure and equational characterizations of
  $\mathcal{O}(X)$, bounded lattice and orthomodular lattice structures on `OMLCenter X`, induced
  quantum-Wajsberg algebras from orthomodular lattices, and the termwise subvariety equivalence
  `equivOMLQuantumWajsbergAlgebra`.
- `Papers/arxiv_2311_02483/Examples.lean`: the six-element non-distributive orthomodular
  quantum-Wajsberg algebra (`SixElemOMLQW`, Example 5.13 and Remark 5.14), counterexamples to the
  literal printed formula in Proposition 4.4(2), a non-Wajsberg quasi-linear quantum-Wajsberg
  algebra (`QuasiLinearFour`), and direct-product witnesses with strictly intermediate centers.
