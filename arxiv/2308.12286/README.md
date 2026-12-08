# Fixed Point Conditions for Non-Coprime Actions (`arxiv-2308.12286`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Michael C. Burkhart, *Fixed point conditions for non-coprime actions*
(`arXiv:2308.12286v1`, DOI `10.1017/prm.2023.96`), proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero imported megatheorems.

**Scope and Formalization Summary**: All definitions and Section 1–2 results (local conjugacy,
Equation (1), Lemma 1, Theorem 1, Corollary 1), as well as Equations (2)–(3), Propositions 1–2,
Lemma 2, and Corollary 2 from Section 3, are formalized and proved under standard Lean axioms.
However, Proposition 3 (`cohomol_decomp.tex:370–404`) and Theorem 2
(`cohomol_decomp.tex:142–150`, `408–417`) do not hold as written: we formally refute both under
standard Lean axioms using an explicit 162-element supersoluble semidirect product
`TauCeti.HeisenbergGroup (ZMod 3) ⋊ DihedralGroup 3` and prove joint inhabitation of all standing
and local hypotheses on its 9-element transitive coset space. Although the paper derives
Corollary 2 from Theorem 2, its conclusion remains true and is proved directly under standard Lean
axioms from Lemma 2.

## Formalization Notes

All citations refer to `cohomol_decomp.tex` in Michael C. Burkhart,
*Fixed point conditions for non-coprime actions*, `arXiv:2308.12286v1`, DOI `10.1017/prm.2023.96`.

### 1. Statement Discrepancy in Proposition 3 (`cohomol_decomp.tex:370–404`)

### Summary

Proposition 3 (`cohomol_decomp.tex:370–376`) states that if $H$ is a subgroup of a
finite supersoluble split extension $G \cong N \rtimes J$ with $N$ nilpotent, and for every prime $p$
the subgroup $H$ contains a $G$-conjugate of some Sylow $p$-subgroup $S \in \mathrm{Syl}_p(J)$, then
$H$ contains a $G$-conjugate of $J$ (and thus splits over $N \cap H$).

While $H$ does supplement $N$ in $G$ (and in our counterexample does split over $N \cap H$), the
conclusion that $H$ contains a $G$-conjugate of $J$ does not hold in general.

### Counterexample (`SupersolubleActions.lean`)

Let $N = \mathrm{Heis}_3(\mathbb{F}_3)$ (`TauCeti.HeisenbergGroup (ZMod 3)`, non-abelian nilpotent
of order $27$) and $J = D_3 \cong S_3$ (`DihedralGroup 3`, supersoluble of order $6$). Define the
action `heisAction` of $D_3$ on $N$ in which rotations $r_i$ map $(x, y, z) \mapsto (x + iy, y, z - iy^2)$
and the reflection $s = \mathrm{sr}_0$ maps $(x, y, z) \mapsto (x, -y, -z)$. Then the semidirect
product
$$G = \mathrm{Heis}_3(\mathbb{F}_3) \rtimes_{\mathrm{heisActionHom}} D_3$$
is a finite supersoluble group of order $162$ (`isSupersolvable_counterexampleG`), with
$N_0 = \mathrm{inl}(N) \trianglelefteq G$ normal, non-abelian, and nilpotent, complemented by
$J_0 = \mathrm{inr}(D_3)$.

Consider the 18-element subgroup `Papers.arxiv_2308_12286.counterexampleH` $\le G$ defined by
$$H = \{ ((x, 0, -x), r_i) : x, i \in \mathbb{F}_3 \} \cup \{ ((x, -1, x), \mathrm{sr}_i) : x, i \in \mathbb{F}_3 \}.$$
As verified in `prop_nil_split_counterexample`:

1. $H$ has order $18$ and supplements $N_0$ in $G$ ($N_0 H = G$).
2. For every prime $p$, $H$ contains a $G$-conjugate of a Sylow $p$-subgroup of $J_0$:
   - for $p = 3$, the unique Sylow $3$-subgroup of $J_0$ is $\{ ((0, 0, 0), r_i) \} \le H$;
   - for $p = 2$, any Sylow $2$-subgroup $\langle ((0, 0, 0), \mathrm{sr}_i) \rangle$ of $J_0$ is
     conjugated into $H$ by $\mathrm{inl}(0, 1, -i)$ (sending it to
     $\langle ((0, -1, 0), \mathrm{sr}_i) \rangle \le H$);
   - for $p \notin \{2, 3\}$, the Sylow $p$-subgroup of $J_0$ is trivial and contained in $H$.
3. However, $H$ contains no $G$-conjugate of $J_0$ (`refutes_prop_nil_split`).

### Obstruction in the Proof (`cohomol_decomp.tex:394–399`)

In the inductive step where $N$ is a $q$-group ($q = 3$) and $A \le N$ is minimal normal in $G$ with
$A \cap H = 1$ (here $A = Z(N) = \{ ((0, 0, z), 1) \}$ of order $3$), the argument finds a
$G/A$-conjugate $\overline{K} \le HA/A$ of $JA/A$ and asserts (`cohomol_decomp.tex:396–398`):
> *"Switching to a different conjugate if necessary, we may assume that $J_q A/A \le \overline{K}$."*

In our counterexample, the conjugate $\overline{K} = ((0, 1), 1)(J_0 A/A)((0, -1), 1)$ lies in
$HA/A$, yet its Sylow $3$-subgroup $\overline{K}_3 = \langle ((2, 0), r_1) \rangle$ is normal in
$HA/A$ and distinct from $J_3 A/A = \langle ((0, 0), r_1) \rangle$. Consequently, no $HA/A$-conjugate
of $\overline{K}$ contains $J_3 A/A$; passing to a $G/A$-conjugate that does contain $J_3 A/A$
moves the subgroup out of $HA/A$, so the preimage $K = \varphi^{-1}(\overline{K}) \le H$ is not
locally conjugate to $J_0$.

### Lean Formalization

- `Papers.arxiv_2308_12286.prop_nil_split_counterexample`: constructs and verifies all structural
  properties of $G$ and $H$ under standard Lean axioms.
- `Papers.arxiv_2308_12286.refutes_prop_nil_split`: proves the negation of the universal
  statement of Proposition 3 under standard Lean axioms (`propext`,
  `Classical.choice`, `Quot.sound`).

### 2. Statement Discrepancy in Theorem 2 (`cohomol_decomp.tex:142–150`, `408–417`)

### Summary

Theorem 2 (`cohomol_decomp.tex:142–150`) claims that if a finite group $J$ acts on a finite
nilpotent group $N$ with $N \rtimes J$ supersoluble and acting on a nonempty set $\Omega$ such that
$N$ acts transitively and each Sylow $p$-subgroup of $J$ fixes a point in $\Omega$, then $J$ fixes
a point in $\Omega$. The proof (`cohomol_decomp.tex:408–417`) applies Proposition 3 to
a point stabilizer $G_\alpha$.

Using the same 162-element supersoluble semidirect product $G = N \rtimes J$ and 18-element subgroup
$H = \mathrm{counterexampleH} \le G$ from Section 1, let $\Omega = G / H$ (a 9-element set on which
$G$ acts by left translation). Because $N_0 H = G$, $N$ acts transitively on $\Omega$. Because $H$
contains a $G$-conjugate of a Sylow $p$-subgroup of $J_0$ for every prime $p$, each Sylow
$p$-subgroup of $J$ fixes a coset in $\Omega$. Yet a point in $\Omega = G/H$ fixed by all of $J$
would yield a $G$-conjugate of $J_0$ inside $H$, which does not exist.

### Lean Formalization

- `Papers.arxiv_2308_12286.refutes_thm_nil`: proves the negation of Theorem 2 under
  standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- `Papers.arxiv_2308_12286.refuted_hypotheses_inhabited`: joint non-vacuity witness showing that
  all standing and local hypotheses of Theorem 2 are simultaneously satisfied on
  $N = \mathrm{Heis}_3(\mathbb{F}_3)$, $J = D_3$, and $\Omega = G/H$.

### 3. Direct Proof of Corollary 2 (`cohomol_decomp.tex:420–433`)

In the paper, Corollary 2 (`cohomol_decomp.tex:420–426`) is deduced from Theorem 2.
However, the statement of Corollary 2 is mathematically true: if $G$ is a finite
supersoluble split extension over a normal nilpotent subgroup $N$ and for every prime $p$ there is a
Sylow $p$-subgroup $S \in \mathrm{Syl}_p(G)$ in which any two complements of $S \cap N$ in $S$ are
$G$-conjugate, then any two complements $J, J'$ of $N$ in $G$ are locally conjugate in $G$ (each
intersects a conjugate of $S$ in a Sylow $p$-subgroup complementing $S \cap N$ in $S$, and these
are $G$-conjugate by hypothesis) and hence $G$-conjugate by Lemma 2 (`cohomol_decomp.tex:136`).

We prove Corollary 2 directly from `Papers.arxiv_2308_12286.lem_nil` under standard Lean
axioms in `Papers.arxiv_2308_12286.cor_nil`, together with the non-trivial, non-abelian nilpotent
inhabitation witness `Papers.arxiv_2308_12286.cor_nil_nonvacuous` on the 54-element supersoluble
group $\mathrm{Heis}_3(\mathbb{F}_3) \rtimes C_2$. No downstream results are left unformalized due
to Theorem 2.

## Source & Attribution

- **Title**: *Fixed point conditions for non-coprime actions*
- **Author(s)**: Michael C. Burkhart
- **Copyright**: Copyright © 2023 Michael C. Burkhart (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.12286v1 (`arXiv:2308.12286v1`); DOI: https://doi.org/10.1017/prm.2023.96; *Proceedings of the Royal Society of Edinburgh Section A: Mathematics*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

All declarations live in `namespace Papers.arxiv_2308_12286`:

- `Papers/arxiv_2308_12286/` — Root module re-exporting all six submodules below.
- `Papers/arxiv_2308_12286/Defs.lean` — Local conjugacy (`LocallyConjugate`, equivalence properties,
  complement Sylow conjugacy in `N`), cocycle conjugation (`cocycleConj`, `cohomConj`),
  `J`-invariant cohomology (`invJNonabelian`, `InvJMulCocycle₁`, `invJAbelian`), and the
  complement/cocycle correspondence (`twistedGraphOfCocycle`, `isComplement'_twistedGraphOfCocycle`,
  `exists_twistedGraphOfCocycle_eq_of_isComplement'`,
  `mk_eq_mk_iff_exists_conjAct_inl_smul_twistedGraph`).
- `Papers/arxiv_2308_12286/AbelianDecomposition.lean` — Identification
  `invJAbelianAddEquivStableSubmodule` with `groupCohomology.stableSubmodule`, Cartan–Eilenberg
  `p`-primary decomposition Equation (1) (`decompAddEquiv`, `decompAddEquiv_apply`), and
  the cohomological proof of Lemma 1 over `Type` (`lem_ab_of_decompAddEquiv`).
- `Papers/arxiv_2308_12286/AbelianActions.lean` — Crossed-transfer Sylow coboundary descent
  (`isMulCoboundary₁_iff_forall_sylow`) yielding universe-polymorphic `lem_ab`, followed by
  `thm_ab` and `cor_ab`.
- `Papers/arxiv_2308_12286/NilpotentPrimary.lean` — Solvable Schur–Zassenhaus conjugacy and coprime
  vanishing (`exists_mem_conjAct_smul_eq_of_isSolvable_of_coprime`,
  `subsingleton_nonabelianH1_of_isSolvable_of_coprime`), characteristicity of Sylow subgroups in
  finite nilpotent groups (`sylow_characteristic_of_isNilpotent`), the primary decomposition
  Equation (2) (`prodEquiv`, `invJNonabelianProdEquiv`), and the inflation–restriction sequence
  Equation (3) (`eq_inf_res`).
- `Papers/arxiv_2308_12286/NilpotentCohomology.lean` — Inductive proof of `prop_nilp`
  (`propNilpEquiv`), general nilpotent decomposition `prop_nil` (`propNilEquiv`), and `lem_nil`.
- `Papers/arxiv_2308_12286/SupersolubleActions.lean` — Direct proof of `cor_nil` from `lem_nil`,
  the 162-element supersoluble group `HeisenbergGroup (ZMod 3) ⋊ DihedralGroup 3` with
  `isSupersolvable_counterexampleG` and `counterexampleH`, disproofs `refutes_prop_nil_split` and
  `refutes_thm_nil`, and non-vacuity theorems `refuted_hypotheses_inhabited` and `cor_nil_nonvacuous`.

## Source-to-Lean Correspondence

All line numbers refer to `cohomol_decomp.tex` (`arXiv:2308.12286v1`).

| Source item (`cohomol_decomp.tex`) | Lean declaration(s) | Status |
|:--- |:--- |:--- |
| Local conjugacy (Section 1, lines 94–96) | `LocallyConjugate`, `LocallyConjugate.{refl,symm,trans,of_conj}` | Formalized |
| Cohomology & complement conventions (Section 1, lines 161–196) | `cocycleConj`, `cohomConj`, `invJNonabelian`, `invJAbelian`, `res_mem_invJNonabelian`, `res_mem_invJAbelian`, `twistedGraphOfCocycle`, `exists_twistedGraphOfCocycle_eq_of_isComplement'`, `mk_eq_mk_iff_exists_conjAct_inl_smul_twistedGraph` | Formalized |
| Equation (1) (Section 2, lines 216–219) | `invJAbelianAddEquivStableSubmodule`, `torsionBy_eq_pPowerTorsion`, `decompAddEquiv`, `decompAddEquiv_apply` | Formalized |
| Lemma 1 (lines 106–110, 206–226) | `lem_ab_of_decompAddEquiv`, `lem_ab` | Formalized |
| Theorem 1 (lines 114–121, 230–250) | `thm_ab` | Formalized |
| Corollary 1 (lines 124–130, 255–261) | `cor_ab` | Formalized |
| Equation (2) (Section 3, lines 273–276) | `prodEquiv`, `prodEquiv_one`, `prodEquiv_res`, `mem_invJNonabelian_iff_prodEquiv`, `invJNonabelianProdEquiv` | Formalized |
| Equation (3) (Section 3, lines 296–298) | `eq_inf_res` | Formalized |
| Proposition 1 (lines 280–285, 288–338) | `prop_nilp`, `propNilpEquiv` | Formalized |
| Proposition 2 (lines 345–352) | `prop_nil`, `propNilEquiv`, `propNilEquiv_one` | Formalized |
| Lemma 2 (lines 136–140, 355–366) | `lem_nil` | Formalized |
| Proposition 3 (lines 370–404) | `prop_nil_split_counterexample`, `refutes_prop_nil_split` | Refuted ([Formalization Notes](#formalization-notes)) |
| Theorem 2 (lines 142–150, 408–417) | `refutes_thm_nil`, `refuted_hypotheses_inhabited` | Refuted ([Formalization Notes](#formalization-notes)) |
| Corollary 2 (lines 420–433) | `cor_nil`, `cor_nil_nonvacuous` | Formalized (direct from `lem_nil`) |
