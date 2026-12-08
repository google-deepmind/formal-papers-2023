# A Formalized Extension of the Substitution Lemma in Coq (`arXiv:2309.13801v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`) formalization of Maria J. D. Lima and Flávio L. C. de
Moura, *A Formalized Extension of the Substitution Lemma in Coq* (`arXiv:2309.13801v1`, EPTCS 389,
2023, pp. 80–95, `doi:10.4204/EPTCS.389.7`).

## Formalization Notes

None.

All formalizable definitions, lemmas, and corollaries in `mourafrom2023.tex` (`arXiv:2309.13801v1`) hold verbatim and are formalized without modification or extra axioms.

Note on informal proof prose (`arXiv:2309.13801v1`):
- In the prose discussion of `m_subst_notin` (`mourafrom2023.tex:492`), the informal English text writes "either $z = y$ or $z \in fv(t_1)$" (meaning $z \notin fv(t_1)$) and writes $\swap{x}{y}{t'}$ in one occurrence of the induction hypothesis schematic before immediately applying the correct $z \notin fv(t_1)$ and $\swap{y}{z}{t_1}$ in the two proof cases; the formal statement (`Lemma m_subst_notin`) and proof structure are completely sound.
- In the informal text on `aeq_swap` (`mourafrom2023.tex:376`), the counterexample illustrating why variable substitution does not respect $\alpha$-equivalence writes $\metasub{\lambda_y.x (\lambda_y.z)}{z}{x}$ (a typo for $\metasub{(\lambda_y.z)}{z}{x}$ or similar) in prose outside any formal statement.
- In `mourafrom2023.tex:560`, the Coq formalization adds `Axiom Eq_implies_equality : forall t1 t2, t1 =a t2 -> fv_nom t1 = fv_nom t2` because Coq Metalib finite sets use setoid equivalence `[=]` rather than Leibniz equality; in Lean 4 with `Finset Atom`, extensional equality (`Finset.ext`) makes this a theorem (`Papers.arxiv_2309_13801.AlphaEq.fv_eq`).

## Source & Attribution

- **Title**: A Formalized Extension of the Substitution Lemma in Coq
- **Authors**: Maria J. D. Lima and Flávio L. C. de Moura
- **Copyright**: Copyright © 2023 Maria J. D. Lima and Flávio L. C. de Moura (retained under CC BY 4.0)
- **Source**: <https://arxiv.org/abs/2309.13801> (`arXiv:2309.13801v1`); published in *EPTCS* 389,
  2023, pp. 80–95, DOI: [`10.4204/EPTCS.389.7`](https://doi.org/10.4204/EPTCS.389.7)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  <https://creativecommons.org/licenses/by/4.0/> (legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The source work and this adapted formalization are provided as-is,
  without warranties or representations of any kind (see Section 5 of CC BY 4.0,
  <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: This directory (`Papers/arxiv_2309_13801/`, `README.md`,
  `## Formalization Notes`, and `Papers/arxiv_2309_13801/`) is an AI-generated Lean 4 formalization adapted
  from the source paper, translating the nominal $\lambda$-calculus with explicit substitutions,
  $\alpha$-equivalence relation, capture-avoiding metasubstitution, and all formal lemmas and proofs
  into Lean 4. Notably, whereas the Coq formalization postulated the axiom `Eq_implies_equality`
  (`t1 =a t2 -> fv_nom t1 = fv_nom t2`), Lean's extensional `Finset` equality (`Finset.ext`)
  discharges that equality directly as a theorem (`Papers.arxiv_2309_13801.AlphaEq.fv_eq`). No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Formalization Scope and Module Structure

- Package modules: [`Papers/arxiv_2309_13801/`](Papers/arxiv_2309_13801/)
  (`Papers.arxiv_2309_13801`, declarations in `namespace Papers.arxiv_2309_13801`).
- Every formalizable definition, lemma, and corollary in `mourafrom2023.tex`
  is formalized completely under standard Lean axioms (`propext`, `Classical.choice`,
  `Quot.sound`), with zero extra axioms and zero `sorry`s.

| Module | Source section (`mourafrom2023.tex`) | Key Lean declarations |
|:--- |:--- |:--- |
| [`Syntax.lean`](Papers/arxiv_2309_13801/Syntax.lean) | Section 2 (lines 66–314) | `Atom`, `freshAtom`, `vswap`, `vswap_id`, `vswap_neq`, `Term`, `Term.size`, `Term.fv`, `Term.swap`, `Term.swap_size_eq`, `Term.swap_symmetric`, `Term.swap_involutive`, `Term.shuffle_swap`, `Term.swap_equivariance`, `Term.fv_nom_swap`, `Term.induction`, `Term.notin_fv_nom_equivariance`, `Term.notin_fv_nom_remove_swap` |
| [`AlphaEq.lean`](Papers/arxiv_2309_13801/AlphaEq.lean) | Section 2.2 (lines 315–413) | `AlphaEq`, `AlphaEq.size_eq`, `AlphaEq.fv_eq`, `AlphaEq.refl`, `AlphaEq.symm`, `AlphaEq.trans`, `equivalence_alphaEq`, `alphaEq_swap_iff`, `Term.swap_reduction`, `Term.aeq_swap_swap` |
| [`Metasubst.lean`](Papers/arxiv_2309_13801/Metasubst.lean) | Section 3 (lines 414–657) | `Term.msubst`, `Term.msubst_notin`, `Term.msubst_abs_eq`, `Term.msubst_sub_eq`, `Term.aeq_msubst_in`, `Term.aeq_msubst_out`, `Term.aeq_msubst_eq`, `Term.swap_msubst`, `Term.msubst_abs_neq`, `Term.msubst_sub_neq`, `Term.msubst_lemma` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe module-system PaperLib Papers
lake exe axioms --module Papers.arxiv_2309_13801
```

## Related formalizations

- **Companion Rocq/Coq formalization (Maria J. D. Lima, Flávio L. C. de Moura)** ([https://github.com/plclub/metalib](https://github.com/plclub/metalib)) — Original Rocq/Coq formalization referenced in arXiv:2309.13801; this Lean 4 package is an independent AI-generated formalization from the paper.
