# Beyond Diagonal Reconfigurable Intelligent Surfaces Utilizing Graph Theory: Modeling, Architecture Design, and Optimization

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Matteo Nerini, Shanpu Shen, Hongyu Li,
and Bruno Clerckx, *"Beyond Diagonal Reconfigurable Intelligent Surfaces Utilizing Graph Theory:
Modeling, Architecture Design, and Optimization"*, `arXiv:2305.05013v2`.

## Source & Attribution

- **Title:** Beyond Diagonal Reconfigurable Intelligent Surfaces Utilizing Graph Theory: Modeling,
  Architecture Design, and Optimization
- **Authors:** Matteo Nerini, Shanpu Shen, Hongyu Li, and Bruno Clerckx
- **Source:** [arXiv:2305.05013v2](https://arxiv.org/abs/2305.05013) (`arXiv:2305.05013v2`)
- **Copyright:** Original paper copyright (c) 2023 the author(s).
- **License:** Creative Commons Attribution 4.0 International (`CC BY 4.0`,
  <https://creativecommons.org/licenses/by/4.0/>; legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Warranty & Adaptation Notice:** Provided without warranties of any kind (Section 5 of the
  CC BY 4.0 Public License). This formalization is an AI-generated Lean 4 adaptation translating and
  proving the mathematical definitions, propositions, lemmas, and algorithms in Lean 4; no
  endorsement by the original authors is implied.

## Formalization Notes

Five local statements or prose claims in `arXiv:2305.05013v2` omit non-degeneracy / phase-fixing
hypotheses or contain minor formula typos that are concretely demonstrated by compiling Lean 4
counterexamples in `Papers.arxiv_2305_05013` (`Errata.lean`) and proved in full sharp form in
`TreeOptimization.lean` and `Optimality.lean`:

1. **Lemma 1 (`\label{lem:connected}`, `main.tex:435-443`, `main.tex:1144-1190`,
   `arXiv:2305.05013v2`):**
   - *Boundary behavior:* The paper states unconditionally that a connected $N$-port BD-RIS achieves
     the global MISO capacity upper bound $\bar{P}_R = P_T \|\mathbf{h}_{RI}\|^2
     \|\mathbf{H}_{IT}\|^2$ for every channel realization $(\mathbf{h}_{RI}, \mathbf{H}_{IT})$.
     For the $N = 3$ path tree $P_3$ (`tridiagonalGraph 3`) with $\mathbf{h}_{RI} = [0, 0, 1]$ and
     $\mathbf{H}_{IT} = [1, 0, 0]^T$ at $Z_0 = 50\,\Omega$, achieving $\bar{P}_R = 1$ requires
     $|\Theta_{3,1}| = 1$; by unitarity of $\boldsymbol{\Theta}(Z_0, \mathbf{B})$ this forces
     $\Theta_{1,1} = \Theta_{2,1} = 0$ ($\boldsymbol{\Theta} e_1 = \Theta_{3,1} e_3$), which under
     the Cayley transform $(\mathbf{I} - j Z_0 \mathbf{B}) e_1 = \Theta_{3,1} (\mathbf{I} +
     j Z_0 \mathbf{B}) e_3$ and $B_{1,3} = 0$ yields $j Z_0 B_{1,1} = 1$, impossible for real
     $B_{1,1}$ — so $P_R < 1 = \bar{P}_R$ strictly (`erratum_lem_connected_counterexample`).
   - *Sharp formalization:* Connectedness is unconditionally necessary for $N \ge 2$
     (`lem_connected_necessary`) and is both necessary and sufficient for **generic MISO optimality**
     (`lem_connected_iff_genericallyMISOOptimal`), i.e., achieving $\bar{P}_R$ on an open dense set
     of channels (`isOpen_treeEdgeNonCollinear_channel`, `dense_treeEdgeNonCollinear_channel`).

2. **Proposition 1 (`\label{pro:N-1}`, `main.tex:448-450`, `main.tex:1191-1203`,
   `arXiv:2305.05013v2`):**
   - *Boundary behavior:* Under strict universal MISO optimality (`IsMISOOptimal`), any $3$-port
     graph with $\le 2$ edges omits at least one pair $\{a, b\}$ and hence fails to achieve
     $\bar{P}_R = 1$ on the unit coordinate channel supported on $\{a, b\}$
     (`erratum_pro_N1_universal_counterexample`).
   - *Sharp formalization:* Under generic MISO optimality (`IsGenericallyMISOOptimal`), $N - 1$ is
     the exact minimum edge count (`genericallyMISOOptimal_ncard_edgeSet_ge`,
     `misoOptimal_ncard_edgeSet_ge`), attained precisely by trees
     (`isTree_of_genericallyMISOOptimal_and_ncard_edgeSet_eq`,
     `tree_isGenericallyMISOOptimal_and_minEdges`).

3. **Propositions 2 & 3 (`\label{pro:rank1}`, `main.tex:742-755`,
   `main.tex:1205-1385`, `arXiv:2305.05013v2`):**
   - *Boundary behavior:* The paper states unconditionally that $\mathrm{rank}(\mathbf{A}) = 2N - 1$
     and $\mathrm{rank}([\mathbf{A} \mid \mathbf{b}]) = 2N - 1$ whenever $\|\mathbf{u}_{IT}\|_2 =
     \|\hat{\mathbf{h}}_{RI}^H\|_2 = 1$ and $\mathcal{G}$ is a tree (while noting "in general" /
     "with probability 1" in Appendices C–D, `main.tex:1222`, `main.tex:1290-1292`). On the
     $2$-port tree $P_2$ with aligned unit vectors $\mathbf{u}_{IT} = \hat{\mathbf{h}}_{RI}^H =
     (1/\sqrt{2}, 1/\sqrt{2})^T$ at $Z_0 = 50\,\Omega$, $\boldsymbol{\alpha} = j Z_0(\mathbf{u}_{IT}
     + \hat{\mathbf{h}}_{RI}^H) = (jc, jc)^T$ ($c = 50\sqrt{2}$) is collinear along edge $\{1, 2\}$
     and $\mathbf{b} = \mathbf{0}$, so $\mathrm{rank}(\mathbf{A}) = \mathrm{rank}([\mathbf{A} \mid
     \mathbf{b}]) = 2 < 3$ (`erratum_pro_rank_counterexample`).
   - *Sharp formalization:* We introduce `TreeEdgeNonCollinear T α` ($\alpha_v \ne 0$ for all $v$
     and $\Im(\overline{\alpha_u}\alpha_v) \ne 0$ for every tree edge $\{u, v\} \in E(T)$) and prove
     the exact equivalence $\mathrm{rank}(\mathbf{A}) = 2N - 1 \iff \mathrm{TreeEdgeNonCollinear}(T,
     \boldsymbol{\alpha})$ (`treeSystemMatrix_rank_eq_iff`), $\mathrm{rank}([\mathbf{A} \mid
     \mathbf{b}]) = 2N - 1$ (`augmentedMatrix_rank_eq`), and openness and density of the
     non-collinear channel locus (`isOpen_treeEdgeNonCollinear_channel`,
     `dense_treeEdgeNonCollinear_channel`).

4. **Section IV.A Phase Gauge & Uniqueness (`main.tex:164-166`, `main.tex:634-637`,
   `main.tex:666-668`, `main.tex:786-789`, `arXiv:2305.05013v2`):**
   - *Phase-gauge behavior:* The linear target equation $\boldsymbol{\Theta}(Z_0, \mathbf{B})
     \mathbf{u}_{IT} = \hat{\mathbf{h}}_{RI}^H$ (`\eqref{eq:optimal fully}`) is sufficient to
     achieve $\bar{P}_R$ with the MRT precoder, and necessary only up to an overall unit-modulus
     phase $\zeta \in S^1$ ($\boldsymbol{\Theta}\mathbf{u}_{IT} = \zeta \hat{\mathbf{h}}_{RI}^H$).
     On $P_2$ at $Z_0 = 50\,\Omega$ with $\mathbf{u}_{IT} = \hat{\mathbf{h}}_{RI}^H =
     (1/\sqrt{2}, -j/\sqrt{2})^T$, both $\mathbf{B}_1 = \mathbf{0}$ ($\zeta = 1$) and
     $\mathbf{B}_2 = \mathrm{algBDesign}(P_2, Z_0, \mathbf{u}_{IT}, j \mathbf{u}_{IT}) \ne
     \mathbf{0}$ ($\zeta = j$) achieve $\bar{P}_R = P_T$ (`erratum_optimal_phase_nonunique`).
   - *Sharp formalization:* Uniqueness holds once the target phase $\zeta = 1$ is fixed in
     `\eqref{eq:optimal fully}` (`algBDesign_unique`, `algBDesignFromChannel_optimal`,
     `algBDesign_mimo_optimal`, `algBDesign_multiUserMISO_optimal`, `algBDesignForestBStep_unique`).

5. **Appendix D Rank Proof Scaling & Imaginary-Unit Typo (`main.tex:1300-1336`,
   `main.tex:1375-1384`, `arXiv:2305.05013v2`):**
   - *Formula & division-by-zero issues:* In `main.tex:1302-1331`, the elimination proof scales rows
     by $\Im[\boldsymbol{\alpha}]_n / \Re[\boldsymbol{\alpha}]_n$, dividing by $0$ when
     $\Re[\boldsymbol{\alpha}]_n = 0$ (e.g., for purely real $\mathbf{u}_{IT} +
     \hat{\mathbf{h}}_{RI}^H$). Moreover, `main.tex:1375-1384` writes an extraneous factor $j$ in
     $+j Z_0(|\hat{h}_{RI,n}|^2 - |u_{IT,n}|^2)$ instead of the real quantity
     $+Z_0(|\hat{h}_{RI,n}|^2 - |u_{IT,n}|^2) = -Z_0(|u_{IT,n}|^2 - |\hat{h}_{RI,n}|^2)$ needed
     for the imaginary part sum to telescope to zero (`erratum_appendix_d_real_channel_zero_re`).
   - *Sharp formalization:* We prove the exact algebraic identity $\sum_n \Im(\overline{\alpha_n}
     \beta_n) = -Z_0 \sum_n (|u_{IT,n}|^2 - |\hat{h}_{RI,n}|^2) = 0$ directly without dividing by
     $\Re[\boldsymbol{\alpha}]_n$ (`sum_im_star_mul_eq_zero`, `erratum_appendix_d_sign_identity`)
     and establish `treeNullRow_vecMul_treeSystemMatrix` globally for all $\boldsymbol{\alpha} \in
     \mathbb{C}^N$.

## Module Map

- [Papers/arxiv_2305_05013/](Papers/arxiv_2305_05013/): Root umbrella module exporting the
  formalization.
- [Papers/arxiv_2305_05013/Cayley.lean](Papers/arxiv_2305_05013/Cayley.lean): Section II admittance synthesis and recovery
  (`admittanceOfComponents`, `interPortAdmittance`, `shuntAdmittance`), Cayley scattering
  transform (`cayleyScattering`, bridged to `TauCeti.Analysis.Matrix.Cayley`), unitarity, symmetry,
  connected-component decoupling, and inverse Cayley recovery.
- [Papers/arxiv_2305_05013/Model.lean](Papers/arxiv_2305_05013/Model.lean): Section II MISO channel model (`misoChannel`),
  received power (`receivedPower`), spectral-norm upper bound (`receivedPowerUpperBound`),
  optimality predicates (`AchievesMISOUpperBound`, `IsMISOOptimal`, `IsGenericallyMISOOptimal`),
  and fully-connected optimality (`top_isMISOOptimal`).
- [Papers/arxiv_2305_05013/Architectures.lean](Papers/arxiv_2305_05013/Architectures.lean): Section II.C off-diagonal entry
  count, Section III graph topologies (`singleConnectedGraph`, `fullyConnectedGraph`,
  `tridiagonalGraph`, `arrowheadGraph`, `forestPartitionGraph`, `forestTridiagonalGraph`,
  `forestArrowheadGraph`, `groupConnectedGraph`), tree/forest properties, and Section V.C tunable
  admittance complexity formulas and $N = 64$ benchmarks. (Sections V.A–V.B contain empirical
  Rayleigh/Rician Monte Carlo simulation plots; all analytical results in Section V.C are
  formalized.)
- [Papers/arxiv_2305_05013/TreeSystem.lean](Papers/arxiv_2305_05013/TreeSystem.lean): Section IV.A real linear system
  $\mathbf{A}\mathbf{x} = \mathbf{b}$ (`symmMatrixOfParams`, `treeSystemMatrix`,
  `augmentedMatrix`), edge non-collinearity (`TreeEdgeNonCollinear`), and leaf-peeling injectivity
  on trees (Appendix C).
- [Papers/arxiv_2305_05013/TreeOptimization.lean](Papers/arxiv_2305_05013/TreeOptimization.lean): Section IV.A and
  Appendices C–D rank characterizations (`pro:rank1`, `pro:rank2`), closed-form pseudoinverse
  optimization (`alg:B-design`), openness and density of the generic non-collinear locus, and
  unconditional non-vacuity witness.
- [Papers/arxiv_2305_05013/Optimality.lean](Papers/arxiv_2305_05013/Optimality.lean): Section III.A and Appendices A–B
  connected-component upper bound (`connectedComponentUpperBound`), generic MISO optimality
  characterization (`lem:connected`), and minimum edge and tunable admittance bounds (`pro:N-1`).
- [Papers/arxiv_2305_05013/ForestOptimization.lean](Papers/arxiv_2305_05013/ForestOptimization.lean): Section IV.B
  forest-connected block-diagonal optimization (`alg:B-design-forest`), group upper bound
  $\bar{P}_R^{\mathrm{eff}}$, per-group $\mathbf{B}$-step uniqueness
  (`algBDesignForestBStep_unique`), MRT precoder updates, monotone convergence
  (`algBDesignForestIter_monotone_and_tendsto`), and unconditional non-vacuity witness.
- [Papers/arxiv_2305_05013/OptimalityAndForest.lean](Papers/arxiv_2305_05013/OptimalityAndForest.lean): Compatibility
  re-export combining `Optimality` and `ForestOptimization`.
- [Papers/arxiv_2305_05013/MIMOExtensions.lean](Papers/arxiv_2305_05013/MIMOExtensions.lean): Section IV.A Moore–Penrose
  pseudoinverse bridge (`TauCeti.Analysis.InnerProductSpace.MoorePenrose`), cubic complexity
  bounds ($\mathcal{O}(8N^3)$, $\mathcal{O}(8NN_G^2)$), single-user single-stream MIMO optimality
  (`algBDesign_mimo_optimal`, `algBDesign_mimo_optimal_chosen`), multi-user MISO sum-power
  optimality (`algBDesign_multiUserMISO_optimal`, `algBDesign_multiUserMISO_optimal_chosen`), and
  unconditional non-vacuity witnesses.
- [Papers/arxiv_2305_05013/Errata.lean](Papers/arxiv_2305_05013/Errata.lean): Compiling counterexamples and algebraic
  repairs for the five `arXiv:2305.05013v2` boundary/typographical notes above.
