# $G$-Circulant Matrices and the Classical Maschke Theorem

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jon Merzel's note *"$G$-circulant Matrices and the Classical Maschke Theorem"* (`arXiv:2301.05053`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *$G$-circulant Matrices and the Classical Maschke Theorem*
- **Author(s)**: Jon Merzel
- **Copyright**: Copyright © 2023 Jon Merzel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.05053 (`arXiv:2301.05053v2`); arXiv math.RT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All results in `arXiv:2301.05053` are proved from scratch under standard Lean axioms inside `namespace Papers.arxiv_2301_05053`, following the paper's $G$-circulant matrix proof rather than importing Mathlib's pre-existing Maschke module:

1. **Elementary nilpotency of the Jacobson radical of finite-dimensional algebras**: for any finite-dimensional associative algebra $R$ over a field $k$ and $\alpha \in \mathrm{rad}(R)$, $u + \alpha b$ is a unit for every unit $u \in R$ and $b \in R$ (`isUnit_add_mul_of_mem_jacobson`), $f(\alpha)$ is a unit whenever $f \in k[X]$ satisfies $f(0) \neq 0$ (`isUnit_aeval_of_mem_jacobson_of_eval_ne_zero`), and factoring a nonzero annihilating polynomial $g(\alpha) = 0$ as $g(X) = X^m f(X)$ with $f(0) \neq 0$ gives $m > 0$ and $\alpha^m = 0$ (`exists_pow_eq_zero_of_mem_jacobson_of_finiteDimensional`, `isNilpotent_of_mem_jacobson_of_finiteDimensional`).
2. **Right regular representation $A^g$ and $G$-circulant matrices**: for a finite group $G = \{g_1, \dots, g_n\}$ enumerated via $e : \mathrm{Fin}\, n \simeq G$, the Kronecker-delta matrices $A^g_{i, j} = \delta_{g_i g, g_j}$ (`rightRegMatrix`) are permutation matrices (`rightRegMatrix_eq_permMatrix`, `exists_permMatrix_eq_rightRegMatrix`) with pairwise disjoint entry supports (`disjoint_support_rightRegMatrix`), are linearly independent (`linearIndependent_rightRegMatrix`), satisfy $A^g A^h = A^{g h}$ (`rightRegMatrix_mul`), form a multiplicative group isomorphic to $G$ (`rightRegGroupMulEquiv`), and span the $k$-subalgebra of $G$-circulant matrices characterized by $A_{i, j} = A_{l, m}$ whenever $g_i^{-1} g_j = g_l^{-1} g_m$ (`IsGCirculant`, `gCirculantSubalgebra`, `mem_gCirculantSubalgebra_iff_exists_sum`), which is isomorphic as a $k$-algebra to $k[G]$ (`monoidAlgebraEquivGCirculant`) and reduces on cyclic groups $G = \langle g \rangle$ ordered as $1, g, g^2, \dots, g^{n-1}$ to classical circulant matrices (`isGCirculant_cyclic_iff_exists_rowCirculant`, `isGCirculant_cyclic_iff_exists_circulant`).
3. **Proof of the Classical Maschke Theorem via $G$-circulant trace**: ordering $G$ so that $g_1 = 1$ (`exists_fin_equiv_zero_eq_one`), shifting any nonzero element of $\mathrm{rad}(k[G])$ by $g_j^{-1}$ so its identity coefficient $a_1$ is nonzero (`coeff_one_mul_single_inv`), and contrasting nilpotency of the associated $G$-circulant matrix $B$ with $\mathrm{trace}(B) = n a_1 \neq 0$ (`sum_fin_smul_rightRegMatrix_diag_and_trace`, `trace_toGCirculantMatrix`) proves $\mathrm{rad}(k[G]) = 0$ (`jacobson_monoidAlgebra_eq_bot`) and therefore that $k[G]$ is semisimple whenever $\mathrm{char}(k) \nmid |G|$ (`isSemisimpleRing_monoidAlgebra`, `isSemisimpleRing_monoidAlgebra_of_natCard_ne_zero`). Non-abelian benchmarks on $S_3$ over $\mathbb{Q}$, $\mathbb{F}_5$, and modular characteristic $\mathbb{F}_3$ ($3 \mid 6$) confirm both intended-domain non-vacuity and sharpness of the characteristic hypothesis.

## Module Mapping

| Source section (`main.tex`) | Lean module | Key declarations |
|:--- |:--- |:--- |
| Elementary nilpotency of $\mathrm{rad}(R)$ (lines 207–221) | `Papers/arxiv_2301_05053/Maschke.lean` | `isUnit_add_mul_of_mem_jacobson`, `isUnit_aeval_of_mem_jacobson_of_eval_ne_zero`, `exists_aeval_eq_zero_of_finiteDimensional`, `exists_pow_eq_zero_of_mem_jacobson_of_finiteDimensional`, `isNilpotent_of_mem_jacobson_of_finiteDimensional` |
| Right regular matrices $A^g$, $G$-circulant subalgebra, and cyclic remark (lines 223–245) | `Papers/arxiv_2301_05053/Maschke.lean` | `rightRegMatrix`, `rightRegMatrix_eq_permMatrix`, `disjoint_support_rightRegMatrix`, `linearIndependent_rightRegMatrix`, `linearIndependent_rightRegMatrix_fin`, `rightRegMatrix_mul`, `rightRegGroupMulEquiv`, `IsGCirculant`, `gCirculantSubalgebra`, `monoidAlgebraEquivGCirculant`, `isGCirculant_cyclic_iff_exists_rowCirculant`, `isGCirculant_cyclic_iff_exists_circulant`, `cyclic_zmod3_gCirculant_witness` |
| Classical Maschke Theorem and trace proof (lines 202–205, 248–259) | `Papers/arxiv_2301_05053/Maschke.lean` | `exists_fin_equiv_zero_eq_one`, `sum_fin_smul_rightRegMatrix_diag_and_trace`, `trace_toGCirculantMatrix`, `jacobson_monoidAlgebra_eq_bot`, `isSemisimpleRing_monoidAlgebra`, `isSemisimpleRing_monoidAlgebra_of_natCard_ne_zero` |
| Umbrella export | `Papers/arxiv_2301_05053/` | Re-exports `Papers.arxiv_2301_05053.Maschke` |
