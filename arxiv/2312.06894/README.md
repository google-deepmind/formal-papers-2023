# Schwarz-Pick Lemma for $(\alpha, \beta)$-Harmonic Functions in the Unit Disc

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Miloš Arsenović and Jelena Gajić, *Schwarz-Pick Lemma for $(\alpha, \beta)$-Harmonic Functions in the Unit Disc* (`arXiv:2312.06894`).

## Formalization Notes

Source: Miloš Arsenović and Jelena Gajić, *Schwarz-Pick Lemma for $(\alpha, \beta)$-Harmonic Functions in the Unit Disc*, `arXiv:2312.06894` (`main.tex`).

### 1. Auxiliary recurrence in Section 2 (Lemma 2.5, `main.tex:254–259`)

### Compiled statement in the preprint
For $\alpha, \beta \in \mathbb{C}$ and $k \in \mathbb{N}$, the lemma states that for $|z| < 1$,
$$\partial^k u_{\alpha,\beta}(z) = \frac{(\alpha+1)_k}{(1-z)^k} u_{\alpha,\beta}(z) + \overline{z}\, g_k(z),$$
where $g_1(z) = -\frac{\alpha+\beta+1}{1 - |z|^2} u_{\alpha,\beta}(z)$ and for $k \ge 2$,
$$g_k(z) = \frac{(\alpha+1)_{k-1}}{(1-z)^{k-1}} g_1(z) + \partial^{k-1} g_{k-1}(z).$$

### Discrepancy and counterexample
Differentiating the $(k-1)$-th identity with respect to $z$ yields a first-order derivative $\partial g_{k-1}(z)$ rather than $\partial^{k-1} g_{k-1}(z)$. The two expressions agree for $k = 2$, but diverge for $k \ge 3$.

Specifically, at $\alpha = \beta = 0$, $k = 3$, and $z = \tfrac{1}{2} \in \mathbb{D}$ (which satisfies all standing admissibility assumptions):
- $u_{0,0}(z) = (1 - \overline{z})^{-1} - 1 + (1 - z)^{-1}$ has $\partial^3 u_{0,0}(\tfrac{1}{2}) = 6 (1 - \tfrac{1}{2})^{-4} = 96$,
- $\frac{(1)_3}{(1 - 1/2)^3} u_{0,0}(\tfrac{1}{2}) = 48 \cdot 3 = 144$,
- the printed recurrence yields $g_3^{\mathrm{printed}}(\tfrac{1}{2}) = -416$ (from $\partial^2 g_2(\tfrac{1}{2}) = -384$), giving $144 + \tfrac{1}{2}(-416) = -64 \ne 96$, whereas the corrected recurrence yields $g_3(\tfrac{1}{2}) = -96$ and $144 + \tfrac{1}{2}(-96) = 96$.

### Formalization
- Counterexample to the literal printed recurrence: `Papers.arxiv_2312_06894.disproof_lemma_KO` in `Papers/arxiv_2312_06894/HigherDerivatives.lean`.
- Repaired recurrence (`g_k(z) = \frac{(\alpha+1)_{k-1}}{(1-z)^{k-1}} g_1(z) + \partial g_{k-1}(z)`) and proof for all $\alpha, \beta \in \mathbb{C}$ and $k \ge 1$: `Papers.arxiv_2312_06894.contDiffOn_koG` and `Papers.arxiv_2312_06894.lemma_KO_repaired` in `Papers/arxiv_2312_06894/HigherDerivatives.lean`.

---

### 2. Normalization constant in Section 3 (Theorem 3.2, (3.2), `main.tex:409–436`)

### Compiled statement in the preprint
For $1 \le p \le +\infty$ and conjugate exponent $q$, (3.2) prints
$$\sup_{\|\varphi\|_p \le 1} \|D P_{\alpha,\beta}[\varphi](0)\| = \frac{|c_{\alpha,\beta}|}{2\pi} \left( \int_{-\pi}^{\pi} \left| |\alpha+1| + |\beta+1| e^{2it} \right|^q dt \right)^{1/q},$$
with the $p = 1, q = +\infty$ modification.

### Discrepancy and counterexamples
The circle measure $m$ is normalized so that $m(\mathbb{T}) = 1$, i.e. $dm(e^{it}) = \frac{dt}{2\pi}$ (`main.tex:107`). In the proof (`main.tex:426–430`), applying $L^p(\mathbb{T}, m)$–$L^q(\mathbb{T}, m)$ duality to
$$\frac{1}{2\pi} \int_{-\pi}^{\pi} e^{-it} \varphi(e^{it}) \left(\lambda_1 + \lambda_2 \frac{\overline{\eta}}{\eta} e^{2it}\right) dt = \int_{\mathbb{T}} \overline{\zeta}\, \varphi(\zeta) \left(\lambda_1 + \lambda_2 \frac{\overline{\eta}}{\eta} \zeta^2\right) dm(\zeta)$$
produces the $L^q(\mathbb{T}, m)$ norm
$$\left( \frac{1}{2\pi} \int_{-\pi}^{\pi} \left| |\alpha+1| + |\beta+1| e^{2it} \right|^q dt \right)^{1/q} = (2\pi)^{-1/q} \left( \int_{-\pi}^{\pi} \left| |\alpha+1| + |\beta+1| e^{2it} \right|^q dt \right)^{1/q}$$
for $1 < p \le \infty$ ($1 \le q < \infty$), and $\operatorname*{ess\,sup}_{t \in (-\pi,\pi)} | |\alpha+1| + |\beta+1| e^{2it} | = |\alpha+1| + |\beta+1|$ (with no factor of $(2\pi)^{-1}$) for $p = 1, q = \infty$.

Because $(2\pi)^{-1}$ was left outside the $1/q$ power, the printed formula agrees with the true supremum only at $p = \infty, q = 1$ (which is the case specialized in Proposition 3.3 and Remark 3.4), and understates the supremum by a factor of $(2\pi)^{1/p}$ for all $1 \le p < \infty$.

Concrete counterexamples with admissible parameters $\alpha = \beta = 0$ ($c_{0,0} = 1$) and $\varphi(\zeta) = \zeta$ ($\|\varphi\|_{L^p(\mathbb{T}, m)} = 1$, $\|D P_{0,0}[\varphi](0)\| = 1$):
- At $p = 2, q = 2$: the printed right-hand side evaluates to $\frac{1}{2\pi}\sqrt{4\pi} = \pi^{-1/2} < 1 = \|D P_{0,0}[\varphi](0)\|$.
- At $p = 1, q = \infty$: the printed right-hand side with the outer $(2\pi)^{-1}$ evaluates to $\frac{1}{2\pi}(1 + 1) = \pi^{-1} < 1 = \|D P_{0,0}[\varphi](0)\|$.

### Formalization
- Counterexamples to the literal printed formula: `Papers.arxiv_2312_06894.disproof_theorem_Df0Lp_p_two` and `Papers.arxiv_2312_06894.disproof_theorem_Df0Lp_p_one` in `Papers/arxiv_2312_06894/OriginSchwarzPick.lean`.
- Sharp amended statements for all $1 \le p \le \infty$: `Papers.arxiv_2312_06894.theorem_Df0Lp_repaired_gt_one` ($1 < p \le \infty$, attained maximum via `IsGreatest`), `Papers.arxiv_2312_06894.theorem_Df0Lp_repaired_one` ($p = 1, q = \infty$, sharp supremum via `IsLUB`), and `Papers.arxiv_2312_06894.theorem_Df0Lp_top` (confirming exactness of the printed formula at $p = \infty, q = 1$) in `Papers/arxiv_2312_06894/OriginSchwarzPick.lean`.

## Source & Attribution

- **Title**: *Schwarz-Pick Lemma for $(\alpha, \beta)$-Harmonic Functions in the Unit Disc*
- **Author(s)**: Miloš Arsenović, Jelena Gajić
- **Copyright**: Copyright © 2023 Miloš Arsenović, Jelena Gajić (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.06894 (`arXiv:2312.06894v1`); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, lemma, proposition, theorem, remark, and auxiliary result compiled in `main.tex` — including the cited background theorems (Theorem 1.1, Lemma 1.2, Theorem 2.1, Proposition 2.3, Theorem 2.9, Colonna's harmonic Schwarz-Pick lemma, and the Chen-Vuorinen $T_\alpha$-harmonic Schwarz-Pick estimate) — is proved from scratch under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero additional axioms.

Two formalization notes in the source preprint (Lemma 2.5 at `main.tex:254–259` and Theorem 3.2 at `main.tex:409–436`) are documented in `## Formalization Notes`, together with formalized counterexamples to the literal printed statements and complete proofs of the amended statements.

## Module Structure

All declarations live in `namespace Papers.arxiv_2312_06894` under `Papers/arxiv_2312_06894/`.

| Module | Contents & Source Correspondence |
| --- | --- |
| `Papers/arxiv_2312_06894/Defs.lean` | Unit disc $\mathbb{D}$, normalized circle measure $m(\mathbb{T}) = 1$, Wirtinger derivatives $\partial_z, \partial_{\bar z}$, operator $L_{\alpha,\beta}$ and its $(\alpha,\beta) = (0,0)$ Laplacian specialization, $h_{\alpha,\beta}(\mathbb{D})$, $\alpha$-harmonic and $T_\alpha$-harmonic functions, admissible parameters, kernel $u_{\alpha,\beta}$, normalizing constant $c_{\alpha,\beta}$, Poisson kernel $P_{\alpha,\beta}$, Poisson integral $P_{\alpha,\beta}[f]$ (Definition 2.2), Hardy spaces $h^p_{\alpha,\beta}(\mathbb{D})$ (Definition 2.8), origin functional $I(\varphi)$, mixed derivatives $\partial^k \overline{\partial}^l$, and non-vacuity witness (`main.tex:106–134, 174–222, 311–316, 354–363`). |
| `Papers/arxiv_2312_06894/KernelEstimates.lean` | Proposition 2.3 (hypergeometric/Gamma integral bound), smoothness and Lemma 2.4 ($\partial_z u_{\alpha,\beta}$, $\partial_{\bar z} u_{\alpha,\beta}$), Theorem 2.1 ($u_{\alpha,\beta} \in h_{\alpha,\beta}(\mathbb{D})$, pointwise bound (2.2), $L^1$ bound (2.3)), Lemma 3.1 ($L^p$ kernel bound), and algebraic derivative identity (2.9) with its conjugate twin (`main.tex:183–195, 233–252, 303–307, 388–405`). |
| `Papers/arxiv_2312_06894/PoissonDifferentiation.lean` | Operator norm identity (1.1), smoothness and higher-order differentiation under the Poisson integral sign, $P_{\alpha,\beta}[f] \in h_{\alpha,\beta}(\mathbb{D})$, Proposition 2.6 ((2.7), (2.8)), (2.11), (2.12), and Lemma 2.7 ((2.13)) (`main.tex:119–121, 225–229, 262–352, 617`). |
| `Papers/arxiv_2312_06894/OriginSchwarzPick.lean` | Counterexamples (`disproof_theorem_Df0Lp_p_two`, `disproof_theorem_Df0Lp_p_one`) and adjusted formulations (`theorem_Df0Lp_repaired_gt_one`, `theorem_Df0Lp_repaired_one`, `theorem_Df0Lp_top`) for Theorem 3.2, elliptic and hypergeometric integral identities (`main.tex:438–446`), Proposition 3.3 with sharpness (`proposition_Df0infty_sharp`), and Remark 3.4 for $T_\alpha$-harmonic Poisson integrals and Colonna's origin bound (`main.tex:409–472`). |
| `Papers/arxiv_2312_06894/RadialFourierODE.lean` | Radial Fourier coefficients of $(\alpha,\beta)$-harmonic functions, explicit hypergeometric mode expansion of $P_{\alpha,\beta}(r, \zeta)$, boundary limit $\to 1$ as $r \to 1^-$ via Gauss summation, polar ODE for radial Fourier modes, and uniqueness of smooth solutions (`main.tex:368–371`). |
| `Papers/arxiv_2312_06894/PoissonRepresentation.lean` | Theorem 2.9: existence (with sharp boundary norm bound $\|\psi\|_p \le \|u\|_{\alpha,\beta;p}$) and a.e.-uniqueness of the $L^p(\mathbb{T})$ boundary representation $u = P_{\alpha,\beta}[\psi]$ for $u \in h^p_{\alpha,\beta}(\mathbb{D})$, $1 < p \le \infty$, plus boundary reproduction for functions continuous on $\overline{\mathbb{D}}$ (`main.tex:368–371`). |
| `Papers/arxiv_2312_06894/DiskSchwarzPick.lean` | Theorem 3.5 (for all $1 \le p \le \infty$, including (3.3) and (3.4)), (3.5) and strict comparison with Theorem 1.1, Legendre duplication and Beta form (3.6), strict monotonicity of $g(\alpha) = B(\alpha/2 + 1/2, 1/2)/\pi$ and strict comparison with Lemma 1.2, and proof of Lemma 1.2 for all $\alpha > -1$ (`main.tex:151–159, 474–516, 528–551`). |
| `Papers/arxiv_2312_06894/HarmonicDiskBounds.lean` | Theorem 1.1 (and its unit-disc specialization), Remark 3.4 bounded-disc $T_\alpha$-harmonic corollary, Chen–Vuorinen $T_\alpha$-harmonic Schwarz-Pick bound, and Colonna's Schwarz-Pick lemma for harmonic maps $\mathbb{D} \to \mathbb{D}$ (`main.tex:138–149, 468–471, 518–523`). |
| `Papers/arxiv_2312_06894/HigherDerivatives.lean` | Counterexample (`disproof_lemma_KO`) and repaired proof (`lemma_KO_repaired`) for Lemma 2.5, Lemma 3.6 (polynomial structure over $C^\infty(\mathbb{C})$ with exact total degree $k + l$), diagonal remark ($k = l$ constant coefficients in $U, V, W$), Proposition 3.8, and Theorem 3.9 for all $1 \le p \le \infty$ (`main.tex:254–259, 560–648`). |
