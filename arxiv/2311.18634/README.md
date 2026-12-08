# Formalization of *Maximal exponent of the Lorentz cones* (`arXiv:2311.18634`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Guillaume Aubrun and Jing Bai, *Maximal exponent of the Lorentz cones* (`arXiv:2311.18634`, DOI: `10.5802/crmath.649`), proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s inside `namespace Papers.arxiv_2311_18634`.

## Source & Attribution

- **Title**: *Maximal exponent of the Lorentz cones*
- **Author(s)**: Guillaume Aubrun, Jing Bai
- **Copyright**: Copyright © 2023 Guillaume Aubrun, Jing Bai (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.18634 (`arXiv:2311.18634v2`); DOI: `10.5802/crmath.649`; Comptes Rendus. Mathématique (Rank #136)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` documentation are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Main Results

- **Theorem 1 (`theorem:main`, `main.tex:121-123`)**: For every $n \ge 1$, every $\mathcal{L}_n$-primitive linear map $\Psi : \mathbb{R}^n \to \mathbb{R}^n$ satisfies $\gamma(\mathcal{L}_n, \Psi) \le n$, and there exists an $\mathcal{L}_n$-primitive map achieving $\gamma(\mathcal{L}_n, \Psi) = n$; equivalently $\gamma(\mathcal{L}_n) = n$.
  - Formalized as `Papers.arxiv_2311_18634.theorem_main` and `Papers.arxiv_2311_18634.maximalExponent_lorentzCone`.
- **Proposition 1 (`prop:sup-over-soles`, `main.tex:167-171`)**: For every proper cone $\mathcal{C}$ in a nontrivial finite-dimensional real normed space $V$, $\gamma(\mathcal{C}) = \sup_{K \text{ sole of } \mathcal{C}} \gamma_{\mathrm{aff}}(K)$.
  - Formalized as `Papers.arxiv_2311_18634.prop_sup_over_soles`.
- **Theorem 2 (`theorem:affine`, `main.tex:182-184`)**: For every integer $n \ge 1$, $\gamma_{\mathrm{aff}}(B_n) = n + 1$.
  - Formalized as `Papers.arxiv_2311_18634.theorem_affine` (with attainment in `Papers.arxiv_2311_18634.exists_unitBall_primitive_index_eq`).
- **Theorem 9 (`main.tex:397-399`)**: For $2 \times 2$ complex positive semidefinite matrices, $\gamma(\mathsf{M}_2^+) = 4$ and $\gamma^{\mathrm{cp}}(\mathsf{M}_2^+) = 3$.
  - Formalized as `Papers.arxiv_2311_18634.theorem_qubits` (combining `maximalExponent_psdCone_two_eq_lorentz`, `maximalExponent_lorentzCone`, and `cpMaximalExponent_two_eq_three`).

## Module Map

| Module | Contents | Paper Reference |
| --- | --- | --- |
| `Papers/arxiv_2311_18634/Defs.lean` | `lorentzCone`, `IsProperCone`, `IsConePositive`, `IsStrictlyConePositive`, `IsConePrimitive`, `primitivityIndex`, `maximalExponent`, `soleHyperplane`, `IsSole`, `IsAffinePositive`, `IsStrictlyAffinePositive`, `IsAffinePrimitive`, `affinePrimitivityIndex`, `affineMaximalExponent`, `unitBall`, `unitSphere`, `contactSet`, `IsSubsphere`, `IsEllipsoid`, `latitudeCircle`, `psdCone`, `IsStrictlyPsdPositive`, `IsPsdPrimitive`, `psdPrimitivityIndex`, `cpMaximalExponent` | Introduction, §§1–4 |
| `Papers/arxiv_2311_18634/ConesAndSoles.lean` | Proper cone duality (`dualCone_isProperCone`, `mem_interior_iff_forall_dualCone_pos`, `maximalExponent_dualCone`), finite-dimensional Krein–Rutman corollary (`exists_dual_eigenvector_of_isConePrimitive`), Proposition 1 (`prop_sup_over_soles`), Lorentz cone self-duality and affine equivalence of every sole of $\mathcal{L}_{n+1}$ with $B_n$ (`lorentzCone_sole_affineEquiv_unitBall`, `maximalExponent_lorentzCone_succ_eq_affine`, `maximalExponent_lorentzCone_one`) | §1 (`main.tex:129-186`) |
| `Papers/arxiv_2311_18634/UpperBound.lean` | Lemma 3 (`lemma_nonconstant`), explicit Lorentz boosts in $PO(1, n)$ and Lemma 4 (`lemma_subsphere`), contact-set descent (`contactSet_iterate_antitone`, `subsphere_strict_chain_empty`), and upper bound (`affinePrimitivityIndex_unitBall_le`, `affineMaximalExponent_unitBall_le`) | §2 (`main.tex:196-271`) |
| `Papers/arxiv_2311_18634/LowerBound.lean` | Lemma 5 (`lemma_parallels`), Lemma 6 $n = 1$ counterexample (`lemma_gram_matrix1_counterexample_one`) and $n \ge 2$ sharp repair (`lemma_gram_matrix1`), Lemma 7 (`lemma_gram_matrix2`), Gram matrix construction (`gramMatrix_posDef`), Lemma 8 (`lemma_yn_add_one`), Theorem 2 (`theorem_affine`), and Theorem 1 (`theorem_main`, `maximalExponent_lorentzCone`) | §3 (`main.tex:272-382`), Theorems 1–2 |
| `Papers/arxiv_2311_18634/QubitChannels.lean` | Bloch isomorphism $\mathsf{M}_2^+ \simeq \mathcal{L}_4$ (`hermitianToBloch`, `maximalExponent_psdCone_two_eq_lorentz`), CP-to-CPTP reduction (`exists_quantumChannel_of_cp_primitive`), 4-term Choi–Kraus representation (`exists_kraus_of_isCompletelyPositiveMap_two`), qubit no-pancake theorem (`card_contactSet_le_two_of_primitive_qubit_channel`) and bound `cpMaximalExponent_two_le`, Lemma 10 (`lemma_generic_unitary`), extremal qubit channel (`exists_qubit_channel_index_three`), and Theorem 9 (`theorem_qubits`) | §4 (`main.tex:383-428`) |
| `Papers/arxiv_2311_18634/` | Root export module importing all submodules | — |

## Formalization Notes

- **Lemma 6 (`lemma:gram-matrix1`, `main.tex:302-305`, `arXiv:2311.18634`) boundary case at $n = 1$**: Under the standing hypothesis $n \ge 1$ (`main.tex:198`), Lemma 6 (`main.tex:302-305`) states that for every $n \times n$ real positive definite symmetric matrix $A = (a_{ij})$ with $a_{ii} = 1$ for all $i \in \{1, \dots, n\}$, there exist $\alpha \in (0, \pi/2)$ and vectors $x_1, \dots, x_n \in E_{n,\alpha} = \{x \in S^{n-1} \mid x_n = \sin \alpha\}$ such that $a_{ij} = \langle x_i, x_j \rangle$. At $n = 1$, the $1 \times 1$ identity matrix $A = (1)$ is symmetric positive definite with $a_{11} = 1$, yet every $x \in S^0 \subset \mathbb{R}^1$ satisfies $|x_1| = 1$ whereas $0 < \sin \alpha < 1$ for all $\alpha \in (0, \pi/2)$, so $E_{1,\alpha} = \emptyset$ (geometrically, the hyperplane $H = \mathrm{aff}\{y_1\} = \{y_1\}$ lies at distance $1 = \sin(\pi/2)$ from the origin, giving $\alpha = \pi/2 \notin (0, \pi/2)$). We formalize both the explicit counterexample at $n = 1$ (`Papers.arxiv_2311_18634.lemma_gram_matrix1_counterexample_one`) and the sharp statement for $2 \le n$ (`Papers.arxiv_2311_18634.lemma_gram_matrix1`), and establish Theorems 1 (`theorem_main`, `maximalExponent_lorentzCone`) and 2 (`theorem_affine`, `exists_unitBall_primitive_index_eq`) for every $n \ge 1$ by handling $n = 1$ directly via $\Phi_1(x) = -\frac{1}{2} x + \frac{1}{2}$ on $B_1 = [-1, 1]$ and $\mathrm{id}$ on $\mathcal{L}_1$.
- **Ellipsoids (`main.tex:211`, `arXiv:2311.18634`)**: While `main.tex:211` writes "linear image of $B_n$", both the proof of Lemma 4 (`lemma:subsphere`, `main.tex:250-258`) and its application to affine iterates $\Phi^k(B_n)$ (`main.tex:268`) treat general affine images of $B_n$. Accordingly, `IsEllipsoid` is defined as an affine image of `unitBall n`.
- **Self-contained proofs of cited background**: Rather than axiomatizing external literature, the formalization uses the proved Krein–Rutman theorem from `PaperLib.Analysis.Normed.KreinRutman.Theorem`, explicit Lorentz boosts for Lemma 4 (`lemma:subsphere`), and a self-contained Choi–Kraus / Cauchy–Binet proof of the qubit no-pancake bound in Section 4.
