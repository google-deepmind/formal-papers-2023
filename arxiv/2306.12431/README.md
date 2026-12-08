# On the Sum of Two Powered Numbers

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Jörg Brüdern and Olivier Robert
- **Source**: `arXiv:2306.12431v1` (*Acta Arithmetica*, 2024, DOI `10.4064/aa230609-26-9`)
- **Umbrella module**: `Papers.arxiv_2306_12431` (`Papers/arxiv_2306_12431/`)

## Source & Attribution

- **Title**: *On the sum of two powered numbers*
- **Author(s)**: Jörg Brüdern, Olivier Robert
- **Copyright**: Copyright © 2023 Jörg Brüdern, Olivier Robert (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.12431 (`arXiv:2306.12431v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview and Scope

For a positive integer $m$, let $k(m) = \mathrm{rad}(m) = \prod_{p \mid m} p$ denote its squarefree
kernel (the greatest squarefree divisor of $m$). Following Mazur's program of rounded Diophantine
problems, for $\theta \in (0, 1]$ one defines the set of $\theta$-powered positive integers

$$\mathcal{A}(\theta) = \{m \in \mathbb{N} : m \ge 1 \text{ and } k(m) \le m^\theta\}$$

and its binary sumset $\mathcal{A}(\theta) + \mathcal{A}(\theta) = \{u + v : u, v \in \mathcal{A}(\theta)\}$.

Every proved theorem, corollary, counting inequality, and Diophantine construction in
`arXiv:2306.12431v1` is formalized and proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with zero imported megatheorems and zero unproved hypotheses:

1. **Squarefree kernel, powered numbers, and counting bounds**:
   `UniqueFactorizationMonoid.radical m` is identified with the greatest squarefree divisor of any
   nonzero natural number $m$, $l$-th powers are shown to lie in $\mathcal{A}(1 / l)$ with
   multiplicity index $i(m^l) = \log(m^l) / \log k(m^l) \ge l$ for $m \ge 2$, and the counting
   function $S_\theta(x) = \#\{m \in \mathcal{A}(\theta) : m \le x\}$ is proved to satisfy both
   bounds $x^\theta \ll S_\theta(x) \ll_\varepsilon x^{\theta + \varepsilon}$.
2. **Main binary representation theorem and Diophantine proof**:
   With $A = \frac{1}{2}\sqrt[4]{27}$ and $C = 2\sqrt[4]{27} = 4A$, every integer $n \ge 4$ admits a
   representation $n = m_1 + m_2$ with $m_1, m_2 \ge 2$ and $k(m_j) \le C\sqrt{m_j}$ ($j = 1, 2$),
   proved for $n \ge 7$ via the explicit coprime dyadic-triadic linear Diophantine decomposition
   $n = 2^a(U - W) + 3^b w$ and for $4 \le n \le 6$ via $(2, n - 2)$.
3. **Eventual sumset corollary ($\theta > 1 / 2$) and natural-density obstruction ($\theta < 1 / 2$)**:
   For every $\theta > 1 / 2$, both constructed summands $u(n)$ and $v(n)$ grow at least on the
   scale $\sqrt{n}$ and therefore eventually belong to $\mathcal{A}(\theta)$, so all sufficiently
   large natural numbers lie in $\mathcal{A}(\theta) + \mathcal{A}(\theta)$ (which consequently has
   asymptotic natural density $1$). Conversely, at most $S_\theta(x)^2$ elements of
   $\mathcal{A}(\theta) + \mathcal{A}(\theta)$ lie below $x$, whence $\mathcal{A}(\theta) + \mathcal{A}(\theta)$
   has asymptotic natural density $0$ and omits infinitely many natural numbers for every
   $\theta < 1 / 2$.
4. **Critical-exponent conjectures**:
   The open log-power conjecture $k(m_j) \le \sqrt{m_j}(\log m_j)^\gamma$ and its tightened
   iterated-logarithmic variant $k(m_j) \le \sqrt{m_j}\exp(-\sqrt{\log m_j / \log\log m_j})$ are
   formalized as `Prop` predicates (`Papers.arxiv_2306_12431.LogConjecture` and
   `Papers.arxiv_2306_12431.IteratedLogConjecture`), together with the unconditional verification
   of `LogConjecture γ` for $\gamma > 0$ (`Papers.arxiv_2306_12431.logConjecture_of_pos`) and
   the implications `IteratedLogConjecture → LogConjecture 0` and eventual membership in
   $\mathcal{A}(1 / 2) + \mathcal{A}(1 / 2)$.

**Note on companion-paper heuristic remarks**: In the discussion of the critical case
$\theta = 1 / 2$ (`main.tex`, lines 329–333), the authors quote two finer asymptotic estimates for
$S_{1/2}(x)$ and $\#\{m \le x : k(m) \le \sqrt{m}(\log m)^\gamma\}$ from their
companion paper *On the distribution of powered numbers* solely as heuristic motivation for the open
conjecture `\label{logss}`; those companion-paper formulas are neither proved nor used in any
argument of `arXiv:2306.12431v1`.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** `Papers.arxiv_2306_12431.LogConjecture` and `Papers.arxiv_2306_12431.IteratedLogConjecture` are defined as `Prop` predicates (not axioms) and taken as explicit hypotheses in `Papers.arxiv_2306_12431.eventually_mem_poweredNumbers_half_add_of_logConjecture_zero` and `Papers.arxiv_2306_12431.logConjecture_zero_of_iteratedLogConjecture`.

## Formalization Notes

- **Strict versus non-strict intermediate inequality (`main.tex:359`, `arXiv:2306.12431v1`)**:
  Line 359 writes the displayed bound $3^{2-b} w < 2^a / 3^{b-2} < \frac{\sqrt{n}/A}{A\sqrt{n}/27} \le \frac{27}{A^2}$ with a strict first inequality. Because the Diophantine parameter range is $1 \le w \le 2^a$, only the non-strict inequality $3^{2-b} w \le 2^a / 3^{b-2}$ holds in general, with equality whenever $2^a \mid n$ (so that $V = 2^a$ and $3^b w \equiv V \equiv 0 \pmod{2^a}$ uniquely forces $w = 2^a$). In particular, at $n = 8$, every valid tuple $(a, b, W, w)$ satisfies $a = 1$, $b = 1$, $V = 2$, and $w = 2$, giving $3^{2-b} w = 6 = 2^a / 3^{b-2}$; this is disproved under standard Lean axioms in `Papers.arxiv_2306_12431.not_three_zpow_two_sub_triadicExp_mul_smallFactor_lt_at_eight` and universally over all parameter choices satisfying `\eqref{Defa}`, `\eqref{1}`, and `\eqref{2}` in `Papers.arxiv_2306_12431.not_three_zpow_two_sub_mul_lt_of_paper_specs_at_eight` (with joint-hypothesis non-vacuity witness `Papers.arxiv_2306_12431.exists_paper_specs_at_eight`). Because the second inequality $2^{a(n)} / 3^{b(n)-2} < 27 / A^2$ remains strict, the sharp chain $3^{2-b(n)} w(n) \le 2^{a(n)} / 3^{b(n)-2} < 27 / A^2$ (`Papers.arxiv_2306_12431.three_zpow_two_sub_triadicExp_mul_smallFactor_le_and_lt`) still yields $k(v) < (\sqrt{27}/A)\sqrt{v}$ (`Papers.arxiv_2306_12431.radical_secondSummand_lt_const_mul_sqrt`), so the main theorem and the sumset corollary hold without change.

## Module Mapping

| Module | Paper correspondence (`main.tex`) | Key declarations |
| :--- | :--- | :--- |
| `Papers/arxiv_2306_12431/PoweredNumbers.lean` | Opening definitions (`lines 287–294`) and Equation `(1)` (`\label{simple}`, `lines 295–297`) | `Papers.arxiv_2306_12431.isGreatest_squarefree_dvd_radical`, `Papers.arxiv_2306_12431.poweredNumbers`, `Papers.arxiv_2306_12431.multiplicityIndex`, `Papers.arxiv_2306_12431.pow_mem_poweredNumbers_inv`, `Papers.arxiv_2306_12431.poweredNumberCount`, `Papers.arxiv_2306_12431.one_div_eight_mul_rpow_le_poweredNumberCount`, `Papers.arxiv_2306_12431.rpow_isBigO_poweredNumberCount`, `Papers.arxiv_2306_12431.exists_poweredNumberCount_le_mul_rpow`, `Papers.arxiv_2306_12431.poweredNumberCount_isBigO_rpow_add` |
| `Papers/arxiv_2306_12431/DiophantineConstruction.lean` | Main Theorem (`\label{A}`, `lines 316–318`) and proof (`\label{Defa}`, `lines 342–370`) | `Papers.arxiv_2306_12431.auxConst`, `Papers.arxiv_2306_12431.const`, `Papers.arxiv_2306_12431.dyadicExp`, `Papers.arxiv_2306_12431.triadicExp`, `Papers.arxiv_2306_12431.quot`, `Papers.arxiv_2306_12431.rem`, `Papers.arxiv_2306_12431.smallFactor`, `Papers.arxiv_2306_12431.shift`, `Papers.arxiv_2306_12431.firstSummand`, `Papers.arxiv_2306_12431.secondSummand`, `Papers.arxiv_2306_12431.radical_firstSummand_lt_const_mul_sqrt`, `Papers.arxiv_2306_12431.radical_secondSummand_lt_const_mul_sqrt`, `Papers.arxiv_2306_12431.exists_add_eq_and_radical_le_mul_sqrt`, `Papers.arxiv_2306_12431.exists_add_eq_and_radical_le_two_mul_rpow_sqrt`, `Papers.arxiv_2306_12431.not_exists_two_le_add_eq_of_lt_four`, `Papers.arxiv_2306_12431.not_three_zpow_two_sub_triadicExp_mul_smallFactor_lt_at_eight`, `Papers.arxiv_2306_12431.not_three_zpow_two_sub_mul_lt_of_paper_specs_at_eight`, `Papers.arxiv_2306_12431.exists_paper_specs_at_eight`, `Papers.arxiv_2306_12431.three_zpow_two_sub_triadicExp_mul_smallFactor_le_and_lt` |
| `Papers/arxiv_2306_12431/SumsetCorollary.lean` | Sumset definition (`lines 305–307`), Corollary (`lines 324–325`), density-zero obstruction (`lines 327–328`), and open conjectures (`\label{logss}`, `lines 334–338`) | `Papers.arxiv_2306_12431.mem_poweredNumbers_add_iff`, `Papers.arxiv_2306_12431.eventually_mem_poweredNumbers_add`, `Papers.arxiv_2306_12431.exists_forall_ge_mem_poweredNumbers_add`, `Papers.arxiv_2306_12431.hasAsymptoticDensity_poweredNumbers_add_one`, `Papers.arxiv_2306_12431.ncard_poweredNumbers_add_inter_le_sq`, `Papers.arxiv_2306_12431.prefixCardIcc_poweredNumbers_add_le_sq`, `Papers.arxiv_2306_12431.hasAsymptoticDensity_poweredNumbers_add_zero`, `Papers.arxiv_2306_12431.not_eventually_mem_poweredNumbers_add`, `Papers.arxiv_2306_12431.eventually_mem_poweredNumbers_add_iff_of_ne_half`, `Papers.arxiv_2306_12431.LogConjecture`, `Papers.arxiv_2306_12431.logConjecture_of_pos`, `Papers.arxiv_2306_12431.IteratedLogConjecture` |
