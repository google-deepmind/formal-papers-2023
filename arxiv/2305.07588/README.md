# Structural Rigidity and Flexibility Using Graphs of Groups (`arXiv:2305.07588v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Joannes Vermant and Klara Stokes, *Structural rigidity and flexibility
using graphs of groups* (`arXiv:2305.07588v3`, `First_revision27August2024.tex`).

## Scope

Every compiled definition, lemma, proposition, theorem, corollary, and worked example of
`First_revision27August2024.tex` is formalized in
`namespace Papers.arxiv_2305_07588` and proved unconditionally under **standard Lean axioms**
only (`propext`, `Classical.choice`, `Quot.sound`), with zero additional axioms or megatheorems.
Three minor boundary-case discrepancies in the source preprint are documented with compiling
counterexamples and sharp amended statements in `## Formalization Notes`.

## Module Map

Package modules: [`Papers/arxiv_2305_07588/`](Papers/arxiv_2305_07588/).

| Module | Paper section(s) | Main contents |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2305_07588/Defs.lean) | §§2.1, 3.1 (L130–316) | Hypergraphs (`IncidenceHypergraph`), incidence graphs, dual hypergraphs, graph-of-groups realisations, motions, equivalence, congruence, and global rigidity. |
| [`Groupoid.lean`](Papers/arxiv_2305_07588/Groupoid.lean) | §3.1 (L319–430) | Groupoid $\mathcal{M}_\Gamma^G$, homomorphism functors (`GroupHom`), duality isomorphism (`Dualhypergraph`), self-normalizing stabilisers (`normalizer-lemma` + Note #1), and isotropy subgroup (`normalizer-lemmaMotions`). |
| [`ConnectivitySections.lean`](Papers/arxiv_2305_07588/ConnectivitySections.lean) | §§3.4–3.5 (L735–849) | Separating vertex sets and non-rigidity (`banana`, continuous version, + Note #2), coset incidence graph $X$, and bijection between motions and graph sections (`sections - motions`). |
| [`LieRigidity.lean`](Papers/arxiv_2305_07588/LieRigidity.lean) | §§3.2–3.3 (L432–489, 558–734) | Lie graph-of-groups realisations, continuous motions, local & infinitesimal rigidity, trivial motions (`trivialmotions`), subspace intersection lemma (`intersection-subspaces`), Maxwell bounds (`maxwellboundLie`, `maxwellincLieRk2`), and sparsity (`sparsity`). |
| [`EuclideanLieGroup.lean`](Papers/arxiv_2305_07588/EuclideanLieGroup.lean) | §§2.2, 4.1.1 (L853–988) | Homogeneous matrix Lie group $E(d)$, Lie algebra $\mathfrak{e}(d)$, distance preservation (`dist-group`), self-normalizing point stabilisers (`E(d)-self_normalising`), continuous path lifting (`continuous-dist-group`), and affine-span stabiliser dimensions (`dim_stab_E`). |
| [`BarJointFrameworks.lean`](Papers/arxiv_2305_07588/BarJointFrameworks.lean) | §§2.3, 4.1.1 (L185–252, 853–1035) | Equivalence of bar-joint framework global (`equivalent_iff_motion`, `gl_rig_E(d)`), local (`smooth_eq`), and infinitesimal (`inf_eq`) rigidity with graph-of-groups realisations in $E(d)$. |
| [`BarJointExamples.lean`](Papers/arxiv_2305_07588/BarJointExamples.lean) | §§3.2, 4.1.2 (L490–555, 1040–1085) | Planar triangle infinitesimal-rigidity example, bar-joint Maxwell & sparsity bounds, and the 3D double banana local-flexibility example (`Example_banana`). |
| [`CentresOfRotation.lean`](Papers/arxiv_2305_07588/CentresOfRotation.lean) | §4.1.3 (L1087–1154) | Correspondence between points of $\mathbb{R}P^2$ and $1$-dimensional subalgebras of $\mathfrak{e}(2)$, collinearity criterion (+ Note #3), and bar centres of rotation. |
| [`ProjectiveConfigs.lean`](Papers/arxiv_2305_07588/ProjectiveConfigs.lean) | §4.2 (L1155–1260) | Projective configurations of points, lines, and $(k, \ell)$-subspaces in $\mathbb{R}P^n$, $\mathrm{PGL}_{n+1}(\mathbb{R})$ Lie group realisations, projective duality, and Maxwell-type bounds. |
| [`SceneGroup.lean`](Papers/arxiv_2305_07588/SceneGroup.lean) | §4.3.1 (L1264–1306) | The closed matrix Lie group $G_{\mathrm{scene}}$ of scene transformations, point and hyperplane stabilisers, and the scene Maxwell-type bound. |
| [`ParallelRedrawings.lean`](Papers/arxiv_2305_07588/ParallelRedrawings.lean) | §§4.3.2–4.3.3 (L1308–1405) | The dilation-translation Lie group $D$, parallel-redrawing Maxwell bound, and Crapo–Whiteley Lie/groupoid duality isomorphism $G_{\mathrm{scene}} \simeq^* D$. |
| [`LinearlyConstrained.lean`](Papers/arxiv_2305_07588/LinearlyConstrained.lean) | §4.4 (L1406–1451) | Linearly constrained bar-joint frameworks in $E(d)$ and $SE(d)$, affine-subspace stabiliser Lie algebras, and the constrained Maxwell-type lower bound. |
| [`GraphColorings.lean`](Papers/arxiv_2305_07588/GraphColorings.lean) | §4.5 (L1453–1491) | Proper $n$-colourings ($n \ge 3$) as graph-of-groups realisations in $S_n$, unique colourability, and the tensor-product section example. |

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2305_07588'
lake exe axioms --module 'Papers.arxiv_2305_07588'
```

## Formalization Notes

The notes below record mathematical discrepancies found in the compiled source
`First_revision27August2024.tex` (`arXiv:2305.07588v3`, Joannes
Vermant and Klara Stokes, *Structural rigidity and flexibility using graphs of groups*) during
formalization in Lean 4, together with compiling counterexamples and sharp amended statements.

### 1. Self-Normalizing Stabilisers for Infinite Transitive Actions (Section 3.1, Lemma `normalizer-lemma`, L391–410)

* **Compiled statement**: For a group $G$ acting transitively on a set $X$ and $y \in X$, the
  lemma asserts that $\mathrm{Stab}_G(y)$ is self-normalizing ($N_G(\mathrm{Stab}_G(y)) =
  \mathrm{Stab}_G(y)$) if and only if $\mathrm{Fix}(\mathrm{Stab}_G(y)) = \{y\}$.
* **Note**: In the proof of the forward direction (L401–404), knowing that $g \cdot y$ is
  fixed by $\mathrm{Stab}_G(y)$ gives the one-sided subgroup inclusion
  $\mathrm{Stab}_G(y) \subseteq g\,\mathrm{Stab}_G(y)\,g^{-1}$, i.e.,
  $g^{-1}\,\mathrm{Stab}_G(y)\,g \subseteq \mathrm{Stab}_G(y)$. For infinite stabilisers this
  inclusion can be strict, so it does not imply $g \in N_G(\mathrm{Stab}_G(y))$.
* **Compiling counterexample**: `Papers.arxiv_2305_07588.normalizer_lemma_counterexample`
  (`Papers/arxiv_2305_07588/Groupoid.lean`) constructs the affine group
  $G = \mathbb{Q} \rtimes \mathbb{Q}_{>0}$ (`PosRatAffine`) acting transitively on the left coset
  space $G / H$ of the dyadic subgroup $H = \mathbb{Z}[1/2] \rtimes 2^{\mathbb{Z}}$
  (`dyadicAffineSubgroup`). There $N_G(H) = H$ yet $H$ fixes a second distinct coset, so
  $\mathrm{Fix}(H) \ne \{1H\}$.
* **Amended statements**:
  * The reverse implication $\mathrm{Fix}(\mathrm{Stab}_G(y)) = \{y\} \implies
    N_G(\mathrm{Stab}_G(y)) = \mathrm{Stab}_G(y)$ holds unconditionally
    (`normalizer_stabilizer_eq_of_fixedPoints_eq_singleton`).
  * The full biconditional holds whenever no conjugate of $\mathrm{Stab}_G(y)$ is strictly
    contained in $\mathrm{Stab}_G(y)$ (`normalizer_stabilizer_eq_iff_fixedPoints_eq_singleton`),
    and in particular whenever $\mathrm{Stab}_G(y)$ is finite
    (`normalizer_stabilizer_eq_iff_fixedPoints_eq_singleton_of_finite`).

### 2. Disconnecting Sets in Hypergraphs of Rank $\ge 3$ (Section 3.4, Theorem `banana`, L740–759)

* **Compiled statement**: Given a hypergraph $\Gamma = (V, E)$ and $V_0 \subseteq V$, the text
  defines the deleted hypergraph $\Gamma[V \setminus V_0]$ with edge set
  $E(V \setminus V_0) = \{e \in E \mid e \subseteq V \setminus V_0\}$, takes a connected component
  $C_1$ of $\Gamma[V \setminus V_0]$, and constructs a tuple $M$ acting by $g$ on $C_1$ and by $1$
  on vertices outside $C_1$ (and on edges meeting $V \setminus (C_1 \cup V_0)$).
* **Note**: When a hyperedge $e$ of size $\ge 3$ contains a vertex of $V_0$, a vertex of
  $C_1$, and a vertex of another component $C_2$ of $(V \setminus V_0, E(V \setminus V_0))$, the
  hyperedge $e$ is omitted from $E(V \setminus V_0)$, so $C_1$ and $C_2$ remain disconnected in
  $(V \setminus V_0, E(V \setminus V_0))$. Yet at the incidence $(v, e)$ with $v \in C_1$ (or
  $v \in C_2$), the tuple $M$ assigns different group elements to $v$ and $e$ whose ratio need not
  lie in $\rho(v) \cap \rho(e)$, violating the motion condition.
* **Compiling counterexample**: `Papers.arxiv_2305_07588.banana_strict_induced_counterexample`
  (`Papers/arxiv_2305_07588/ConnectivitySections.lean`) exhibits a 4-vertex hypergraph with
  hyperedges $\{0, 1, 2\}$ and $\{2, 3\}$, $V_0 = \{2\}$, and $G = \mathbb{Z}/2\mathbb{Z}$ where
  every standing hypothesis of the literal deleted-hypergraph formulation holds while the
  constructed tuple $M$ is not a motion.
* **Amended statements**: Taking components of the trace adjacency graph `traceGraph Γ V₀`
  (paths in $\Gamma$ avoiding $V_0$, which coincides with the induced subgraph for ordinary
  2-uniform graphs) ensures that no hyperedge can meet both $C_1$ and another component of
  $V \setminus V_0$; under this definition both the discrete theorem (`banana_isMotion`,
  `banana_not_equiv_trivial`) and its continuous analogue (`banana_continuous`) hold for arbitrary
  hypergraphs.

### 3. Equal-Point Boundary Case for Centres of Rotation (Section 4.1.3, Lemma, L1107–1109)

* **Compiled statement**: For $x, y, z \in \mathbb{R}P^2$, the lemma asserts that $x, y, z$ are
  collinear if and only if $\dim(\mathfrak{h}_x + \mathfrak{h}_y + \mathfrak{h}_z) = 2$.
* **Note**: When $x = y = z$, the three points lie on every projective line through $x$ and
  are therefore collinear, while
  $\mathfrak{h}_x + \mathfrak{h}_y + \mathfrak{h}_z = \mathfrak{h}_x$ has dimension $1 \ne 2$.
* **Compiling counterexample**:
  `Papers.arxiv_2305_07588.centres_of_rotation_equal_points_counterexample`
  (`Papers/arxiv_2305_07588/CentresOfRotation.lean`) verifies for $x = [0: 0: 1] \in
  \mathbb{R}P^2$ that $(x, x, x)$ is projectively collinear whereas
  $\dim(\mathfrak{h}_x + \mathfrak{h}_x + \mathfrak{h}_x) = 1 \ne 2$.
* **Amended statements**:
  * Unconditionally, $x, y, z \in \mathbb{R}P^2$ are collinear if and only if
    $\dim(\mathfrak{h}_x + \mathfrak{h}_y + \mathfrak{h}_z) \le 2$
    (`areProjectivelyCollinear_iff_finrank_centerSubspace_le_two`).
  * When $x, y, z$ are not all equal, $x, y, z$ are collinear if and only if
    $\dim(\mathfrak{h}_x + \mathfrak{h}_y + \mathfrak{h}_z) = 2$
    (`areProjectivelyCollinear_iff_finrank_centerSubspace_eq_two`).

## Source & Attribution

- **Title**: *Structural rigidity and flexibility using graphs of groups*
- **Author(s)**: Joannes Vermant, Klara Stokes
- **Copyright**: Copyright © 2023 Joannes Vermant, Klara Stokes (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.07588 (`arXiv:2305.07588v3`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
