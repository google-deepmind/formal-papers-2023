# Invertibility Preserving Mappings onto Finite $C^*$-Algebras

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Martin Mathieu** and **Francois Schulz**, *"Invertibility preserving mappings onto finite $C^*$-algebras"*, `arXiv:2301.00208v1` (`arXiv:2301.00208v1`), *Studia Mathematica* (2023), DOI `10.4064/sm230101-27-3`.

## Formalization Notes

All main theorems, lemmas, and corollaries of **Martin Mathieu** and **Francois Schulz**, *"Invertibility preserving mappings onto finite $C^*$-algebras"* (`arXiv:2301.00208v1`, *Studia Mathematica*, 2023) hold as stated when a tracial state is understood in its standard operator-algebraic sense as a positive unital tracial linear functional (`PositiveLinearMap.IsTracialState`, matching lines 119–120 of the paper, where states are defined as positive linear functionals of norm $1$). We record one minor statement discrepancy in the introductory prose of Section 2.

---

### 1. Section 2, lines 115–118 (`main.tex`, `arXiv:2301.00208v1`)

#### Source statement

In Section 2 (, lines 115–118), the text introduces a faithful tracial state on a unital $C^*$-algebra $A$ as follows:

> Let $A$ be a unital $C^*$-algebra. We say that $A$ is *finite* if it comes equipped with a *faithful tracial state*, that is, a linear functional $\tau$ such that $\tau(1) = 1 = \|1\|$, $\tau(a b) = \tau(b a)$ for all $a, b \in A$ and $\tau(a^* a) = 0$ implies $a = 0$. Such a functional is necessarily positive and bounded.

#### Note

Writing $\tau(1) = 1 = \|1\|$ (rather than $\|\tau\| = 1$) without requiring either positivity ($\tau(a^* a) \ge 0$), real-valuedness on positive squares ($\mathrm{Im}\,\tau(a^* a) = 0$), or boundedness of norm $1$ ($\|\tau\| = 1$) allows purely algebraic $\mathbb{C}$-linear functionals with non-real values on positive elements:

1. **Failure of positivity on $\mathbb{C} \times \mathbb{C}$** (`Papers.arxiv_2301_00208.exists_unital_tracial_faithful_linearMap_not_pos_complex_prod` in `SpectralStates.lean`): on the commutative unital $C^*$-algebra $A = \mathbb{C} \times \mathbb{C}$, the $\mathbb{C}$-linear functional
   $$\tau(z, w) = (1 - i) z + i w$$
   satisfies $\tau(1, 1) = 1 = \|(1, 1)\|$, $\tau(a b) = \tau(b a)$ for all $a, b \in A$, and $\tau(a^* a) = (1 - i)|z|^2 + i|w|^2 = 0 \implies z = w = 0$, yet $(0, 1) \ge 0$ in $A$ while $\tau(0, 1) = i \notin [0, \infty)$.
2. **Simultaneous failure of positivity and boundedness on $\ell^\infty(\mathbb{N}, \mathbb{C})$** (`Papers.arxiv_2301_00208.exists_unital_tracial_faithful_linearMap_not_pos_not_continuous_bcf_nat` in `SpectralStates.lean`): on the commutative unital $C^*$-algebra $A = \mathrm{BoundedContinuousFunction}\,\mathbb{N}\,\mathbb{C}$, perturbing the faithful state $\omega(f) = \sum_{n=0}^\infty 2^{-(n+1)} f(n)$ by $i \psi$, where $\psi : A \to \mathbb{C}$ is an unbounded $\mathbb{C}$-linear functional real-valued on hermitian elements with $\psi(1) = 0$, produces a $\mathbb{C}$-linear functional $\tau = \omega + i \psi$ satisfying $\tau(1) = 1 = \|1\|$, $\tau(a b) = \tau(b a)$, and $\tau(a^* a) = 0 \implies a = 0$ (since $\mathrm{Re}\,\tau(f^* f) = \omega(f^* f)$) that is neither positive nor continuous.

#### Repaired characterizations and formalization

Both natural conditions restoring the intended statement are formalized in `Papers/arxiv_2301_00208/SpectralStates.lean`:

- **Real-valuedness on hermitian squares** (`Papers.arxiv_2301_00208.exists_positiveLinearMap_of_unital_faithful_im_star_mul_self_eq_zero`): if a $\mathbb{C}$-linear functional $\tau : A \to \mathbb{C}$ on a unital $C^*$-algebra $A$ satisfies $\tau(1) = 1$, $\tau(a^* a) = 0 \implies a = 0$, and $\mathrm{Im}\,\tau(a^* a) = 0$ for all $a \in A$, then an elementary intermediate-value argument on $t \mapsto \tau(((1 - t)1 + t x)^* ((1 - t)1 + t x))$ shows $\tau(a) \ge 0$ for all $a \ge 0$, whence $\tau$ is automatically positive and bounded.
- **Norm-one unitality** (`Papers.arxiv_2301_00208.pos_of_norm_eq_one_and_map_one`): if $\tau : A \to \mathbb{C}$ is continuous with $\|\tau\| = 1$ and $\tau(1) = 1$, then $\tau$ is automatically a positive state in `TauCeti.stateSpace A`.

In `IsFiniteCStarAlgebra` and throughout all downstream lemmas, theorems, and corollaries, tracial states are represented via `PositiveLinearMap.IsTracialState` (matching lines 119–120 of `main.tex`), under which every subsequent argument in `arXiv:2301.00208v1` holds verbatim.

## Source & Attribution

- **Title**: *Invertibility preserving mappings onto finite $C^*$-algebras*
- **Author(s)**: Martin Mathieu, Francois Schulz
- **Copyright**: Copyright © 2023 Martin Mathieu, Francois Schulz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.00208 (`arXiv:2301.00208v1` / `arXiv:2301.00208v1`); DOI: https://doi.org/10.4064/sm230101-27-3; *Studia Mathematica*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every definition, lemma, theorem, corollary, and mathematical remark in Sections 1–4 of `arXiv:2301.00208v1` is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero additional axioms or unproven conjectures assumed:

- **Main Theorem**: Every surjective unital invertibility-preserving $\mathbb{C}$-linear mapping $T : B \to A$ from a unital complex Banach algebra $B$ (without requiring $\|1_B\| = 1$) onto a unital $C^*$-algebra $A$ carrying a faithful tracial state is a Jordan homomorphism (`Papers.arxiv_2301_00208.isJordanHom_of_surjective_isUnitalInvertibilityPreserving`).
- **Faithful-Family & Two-Exponential Strengthening (Section 4)**: The conclusion continues to hold when $A$ admits a faithful family of tracial states $\{\tau_i\}_{i \in I}$ and $T$ maps products $e^x e^y$ of two exponentials in $B$ to invertible elements of $A$ (`Papers.arxiv_2301_00208.isJordanHom_of_surjective_preserves_two_exp_faithfulFamily`).
- **Spectrum-Preserving Maps (Corollary 4.1, )**: Every surjective spectrum-preserving $\mathbb{C}$-linear mapping between two Jacobson-semisimple unital complex Banach algebras, where either the codomain or the domain is a unital $C^*$-algebra equipped with a faithful tracial state, is a continuous unital Jordan isomorphism (`Papers.arxiv_2301_00208.isJordanIso_of_surjective_isSpectrumPreserving_codomain`, `Papers.arxiv_2301_00208.isJordanIso_of_surjective_isSpectrumPreserving_domain`, `Papers.arxiv_2301_00208.continuous_of_surjective_isSpectrumPreserving_domain`).
- **Simple $C^*$-Algebras (Corollary 4.2, )**: Every tracial state on a simple unital $C^*$-algebra is faithful (`Papers.arxiv_2301_00208.isFaithful_of_isSimpleCStarAlgebra`), so every surjective unital invertibility-preserving linear mapping onto a simple unital $C^*$-algebra with a tracial state is a Jordan homomorphism (`Papers.arxiv_2301_00208.isJordanHom_of_surjective_isSimpleCStarAlgebra`).
- **Principal Component & Exponential Spectrum (Corollary 4.4, )**: In any unital Banach algebra $B$, the identity connected component $G_1(B) \subseteq B^\times$ equals the set of finite products of exponentials (`Papers.arxiv_2301_00208.principalComponent_eq_prod_exp`), and any surjective unital linear mapping $T : B \to A$ onto a finite unital $C^*$-algebra satisfying $T(G_1(B)) \subseteq G(A)$ (or $\sigma(T x) \subseteq \sigma_\varepsilon(x)$) is a Jordan homomorphism (`Papers.arxiv_2301_00208.isJordanHom_of_surjective_maps_principalComponent`, `Papers.arxiv_2301_00208.isJordanHom_of_surjective_spectrum_subset_exponentialSpectrum`).
- **Noncommutative Sharpness Witness**: Matrix transposition on $\mathrm{M}_2(\mathbb{C})$ (`Papers.arxiv_2301_00208.cstarMatrix_finTwo_transpose_witness`) simultaneously satisfies all hypotheses of the main theorem and its corollaries while failing multiplicativity, confirming that the Jordan homomorphism conclusion cannot be strengthened to an algebra homomorphism.

## Module Structure

| Paper section | Lean module | Main contents |
|:--- |:--- |:--- |
| §1 (lines 79–91), §2 (lines 115–130), §4 (lines 296–303, 316, 321–332, 339–340) | `Papers/arxiv_2301_00208/SpectralStates.lean` | `IsFiniteCStarAlgebra`, Murray–von Neumann finiteness of $1$ (`Remark 4.3`), faithfulness on simple $C^*$-algebras, Section 2 positivity/boundedness discrepancy counterexamples and repaired characterizations, spectral states $Sp$, numerical range $V(a)$, Rota–Hildebrandt similarity-norm infimum, Berberian–Hildebrandt convex-hull identity $\mathrm{co}\,\sigma(a) = \bigcap_{u \in A^\times} V(u a u^{-1})$, Bonsall–Duncan traciality, Zemánek radical shift, $G_1(B)$ and $\sigma_\varepsilon(x)$, spectral isometries |
| §2 Lemma 2.1 (, lines 132–139, 161–166), §3 (lines 212–237) | `Papers/arxiv_2301_00208/HarmonicTraceLog.lean` | $C^*$-modulus $|a| = \sqrt{a^* a}$ (`cstarAbs`), operator logarithm $\log |a|$ (`cstarLogAbs`), real trace-logarithm $g_\tau(a)$ (`traceLogAbs`), Mercator series on $\|1 - p\| < 1$, tracial conjugation identity $\tau(\log(e^{x^*} H e^x)) = \tau(\log H) + 2\,\mathrm{Re}\,\tau(x)$, harmonicity of $\lambda \mapsto g_\tau(g(\lambda))$, global 1D entire and 2D separately entire primitives, Borel–Carathéodory linear-real-part rigidity |
| §1, §2 (lines 140–185), §3 (lines 192–287), §4 Corollaries 4.1, 4.2, 4.4 | `Papers/arxiv_2301_00208/MainTheorem.lean` | Automatic continuity via separating spaces and tracial Liouville bounds, bivariate perturbation $g(\lambda, \mu)$ and cubic Taylor expansion, Lemmas 2.2–2.4, trace identities, faithful-family theorem, Main Theorem, Corollaries 4.1, 4.2, 4.4, and $\mathrm{M}_2(\mathbb{C})$ transposition witness |
| Umbrella export | `Papers/arxiv_2301_00208/` | Re-exports all modules under `namespace Papers.arxiv_2301_00208` |

See `## Formalization Notes` for a minor preliminary-definition note in Section 2 (`arXiv:2301.00208v1`, lines 115–118).
