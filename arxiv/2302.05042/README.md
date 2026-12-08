# Lattice Hexagonal Crystallization for Non-Monotone Potentials (`arXiv:2302.05042`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Senping Luo and Juncheng Wei, *"On lattice hexagonal crystallization for non-monotone potentials"* (`arXiv:2302.05042v1`, *J. Math. Phys.* 2024), adapted from the staged TeX source `Lattice-Hex-2023-02-09.tex`.

## Formalization Notes

The notes below record literal-statement discrepancies identified during formal verification of Senping Luo and Juncheng Wei, *"On lattice hexagonal crystallization for non-monotone potentials"* (`arXiv:2302.05042v1`, compiled TeX source `Lattice-Hex-2023-02-09.tex`). Every item below is accompanied by a compiling genuine-carrier counterexample under the stated source assumptions and a verified amended formulation inside `namespace Papers.arxiv_2302_05042`, proved under standard Lean axioms.

### Section 1, Section 2, and Section 3 (Theorem 1.3, Jacobi Theta Quotients, and Horizontal Monotonicity)

1. **Theorem 1.3, Part 1 (`Lattice-Hex-2023-02-09.tex:439-454`) — missing hypothesis $a > 1$ (or $a \ge 1$)**
   - **Literal discrepancy**: The potential $f_{\alpha, P}(r) = \int_1^\infty (e^{-\pi \alpha x r} - b e^{-\pi a \alpha x r}) P(x)\,dx$ in Theorem 1.3 (`L443`) omits the constraint $a > 1$ (needed when passing Theorem 1.2 into the Laplace superposition).
   - **Counterexample**: [`thm4_missing_a_ge_one_counterexample`](Papers/arxiv_2302_05042/ErrataHorizAndThm4.lean) constructs $a = 1/4$, $b = 1/2 = \sqrt{a}$, $\alpha = 4$, and $P = \mathbf{1}_{[1,2]}$, for which the tall rectangular unit-covolume lattice at $z_{\mathrm{rect}} = 3i$ has strictly smaller energy than the hexagonal lattice.
   - **Formalized statement**: [`thm4_diffGauss`](Papers/arxiv_2302_05042/Thm4Applications.lean) and [`thm4_diffGauss_strict`](Papers/arxiv_2302_05042/Thm4Applications.lean) assume `1 < a` (with joint non-vacuity verified in `thm4_diffGauss_nonvacuous`, and strict uniqueness under `¬ (P =ᵐ[volume.restrict (Set.Ioi 1)] 0)`).

2. **Lemma 2.7 (`Lattice-Hex-2023-02-09.tex`) — sharpness point $Y = k\pi$ versus limit $Y \to k/2$**
   - **Literal discrepancy**: Lemma 2.7 states that the sharp upper bound $C(n) = \frac{2\pi}{3}(n-1)n(n+1)$ for $\left|\frac{1}{\sin(2\pi Y)}\left(\frac{\sin(2 n\pi Y)}{\sin(2\pi Y)}\right)'\right|$ is attained at $Y = k\pi$ ($k \in \mathbb{N}$). In fact, $\sin(2\pi Y)$ vanishes at $Y = k/2$ ($k \in \mathbb{Z}$), where the quotient has a removable singularity whose limit equals $C(n)$ (whereas at $Y = k\pi$ for $k \neq 0$, $2\pi Y = 2k\pi^2 \notin \pi\mathbb{Z}$).
   - **Formalized statement**: [`lemma27`](Papers/arxiv_2302_05042/ThetaQuotients.lean) proves the uniform bound $\le C(n)$ for all $Y \in \mathbb{R}$, and [`lemma27_sharp_tendsto`](Papers/arxiv_2302_05042/ThetaQuotients.lean) proves that as $Y \to k/2$ ($Y \neq k/2$, $k \in \mathbb{Z}$), the absolute quotient converges to $C(n)$.

3. **Theorem 3.4 (`Lattice-Hex-2023-02-09.tex:1016-1020`) — strict inequality at $\alpha = 1$**
   - **Literal discrepancy**: Theorem 3.4 states $\partial_x \mathcal{W}_{1/(2\pi)}(\alpha; z) < 0$ on $\mathcal{D}_{\mathcal{G}}$ for $\alpha \ge 1$. At $\alpha = 1$, Lemma 3.5 (`L1076`) gives $\mathcal{W}_{1/(2\pi)}(1; z) \equiv 0$, so $\partial_x \mathcal{W}_{1/(2\pi)}(1; z) = 0$ (as noted at `L1101`).
   - **Counterexample**: [`thm32_alpha_one_counterexample`](Papers/arxiv_2302_05042/ErrataHorizAndThm4.lean) evaluates at $\alpha = 1$ and $z = \frac{1}{4} + i \in \mathcal{D}_{\mathcal{G}}$.
   - **Formalized statement**: [`thm32_repaired`](Papers/arxiv_2302_05042/HorizontalMonotonicity.lean) assumes `1 < α`, and [`thm32_nonpos`](Papers/arxiv_2302_05042/HorizontalMonotonicity.lean) proves `≤ 0` for `1 ≤ α`.

4. **Lemma 3.7 (`Lattice-Hex-2023-02-09.tex:1116-1126`) — prefactor exponent $e^{-2\pi y}$ versus $e^{-\alpha \pi y}$**
   - **Literal discrepancy**: The quotient identity in Lemma 3.7 prints `e^{-2\pi y}` (`L1119`) instead of `e^{-\alpha \pi y}` factored out from Lemma 3.6 (`n = 1` diagonal term).
   - **Counterexample**: [`lemma37_counterexample`](Papers/arxiv_2302_05042/ErrataHorizAndThm4.lean) shows that at $\alpha = 3$, $y = 1$, $x = 1/4$ (where $z = \frac{1}{4} + i \in \mathcal{D}_{\mathcal{G}}$ and $-\partial_x \mathcal{W}_{1/(2\pi)} > 0$), replacing $e^{-3\pi}$ by $e^{-2\pi}$ makes the literal right-hand side strictly exceed $-\partial_x \mathcal{W}_{1/(2\pi)}$.
   - **Formalized statement**: [`lemma37_repaired`](Papers/arxiv_2302_05042/HorizontalExpansions.lean) states the exact identity with `Real.exp (-α * Real.pi * y)`.

5. **Lemma 3.9, second inequality (`Lattice-Hex-2023-02-09.tex:1344-1348`) — omitted exponential damping factor**
   - **Literal discrepancy**: The quantitative lower bound prints $\frac{1}{2}(\alpha^2 - 1)\sin(2\pi x)$ without the exponential factor $e^{-\pi y(\alpha + \alpha^{-1})}$ coming from $\mathcal{A}_{1,1}(\alpha; y)$.
   - **Counterexample**: [`lemma39_exp_counterexample`](Papers/arxiv_2302_05042/ErrataHorizAndThm4.lean) proves that at $\alpha = 11/10$ and $z = \frac{1}{4} + i \in \mathcal{D}_{\mathcal{G}}$, the double sine series is strictly less than $\frac{1}{2}((11/10)^2 - 1)\sin(\pi/2) = 21/200$.
   - **Formalized statement**: [`lemma39_lower_bound`](Papers/arxiv_2302_05042/HorizontalExpansions.lean) proves the lower bound $\frac{1}{2}(\alpha^2 - 1)e^{-\pi y(\alpha + \alpha^{-1})}\sin(2\pi x)$, which yields strict positivity [`lemma39`](Papers/arxiv_2302_05042/HorizontalExpansions.lean).

6. **Lemmas 3.10 and 3.11 (`Lattice-Hex-2023-02-09.tex:1360-1366, 1424-1431`) — diagonal sine zeros**
   - **Literal discrepancy**: Both lemmas bound off-diagonal sums by $B \mathcal{A}_{m,m} |\sin(2 m^2 \pi x)|$ (respectively $B \mathcal{A}_{n,n} |\sin(2 n^2 \pi x)|$). Whenever $2 m^2 x \in \mathbb{Z}$, the factor $\sin(2 m^2 \pi x)$ vanishes while the off-diagonal series remains nonzero.
   - **Counterexamples**: [`lemma310_counterexample`](Papers/arxiv_2302_05042/ErrataHorizAndThm4.lean) and [`lemma311_counterexample`](Papers/arxiv_2302_05042/ErrataHorizAndThm4.lean) at $\alpha = 11/10$, $y = 1$, $x = 1/8$, and $m = n = 2$, where $\sin(2\cdot 4\cdot \pi / 8) = \sin \pi = 0$.
   - **Amended formulations**: [`lemma310_repaired`](Papers/arxiv_2302_05042/HorizontalExpansions.lean) and [`lemma311_repaired`](Papers/arxiv_2302_05042/HorizontalExpansions.lean) bound the right-hand sides via $m^2 \sin(2\pi x)$ (and $n^2 \sin(2\pi x)$) using $|\sin(2 m n \pi x)| \le m n \sin(2\pi x)$.

### Section 4.1 (Region $\mathcal{R}_b$ and Vertical Theta Expansions)

7. **Lemma 4.6 (`Lattice-Hex-2023-02-09.tex:1700-1715`) — omitted prefactor $\pi^{-1} \alpha^{-5/2}$**
   - **Literal discrepancy**: Differentiating the borderline expansion of $\mathcal{W}_{1/(2\pi)}$ (`L1038`) with respect to $y$ omits the overall positive factor $\frac{1}{\pi}\alpha^{-5/2}$.
   - **Counterexample**: [`lemma46_counterexample`](Papers/arxiv_2302_05042/ErrataVertical.lean) at $\alpha = 6/5$, $y = 1$, $x = 1/2$.
   - **Formalized statement**: [`lemma46_repaired`](Papers/arxiv_2302_05042/VerticalLineZeros.lean) restores `(1 / Real.pi) * α ^ (-(5 / 2 : ℝ))`.

8. **Lemma 4.5 (`Lattice-Hex-2023-02-09.tex:1676-1696`) — omitted prefactor $\pi^{-1} \alpha^{-5/2}$**
   - **Literal discrepancy**: Inherits the omitted $\frac{1}{\pi}\alpha^{-5/2}$ factor from Lemma 4.6.
   - **Counterexample**: [`lemma45_counterexample`](Papers/arxiv_2302_05042/ErrataVertical.lean) at $\alpha = 6/5$, $y = 1$.
   - **Formalized statement**: [`lemma45_repaired`](Papers/arxiv_2302_05042/VerticalLineZeros.lean).

9. **Lemma 4.4 (`Lattice-Hex-2023-02-09.tex:1624-1629`) — placement of $1 \pm B$ and numerical bound $0.316(\alpha^2 - 1)$**
   - **Literal discrepancy**: In the stated formula for $\mathcal{L}_b(\alpha; y)$ (copied from Lemma 4.3), $3\pi(1 - B) - 2(1 + B)\frac{\alpha^2 + 1}{\alpha} y$ misplaces $(1 - B)$ and $(1 + B)$ relative to the negative $D_2$ term and positive $D_4$ term in Lemma 4.5; moreover, at $(\alpha, y) = (6/5, 1)$, the literal expression is strictly smaller than $0.316(\alpha^2 - 1)$ for every $\alpha_0 \in (5/6, 6/5)$ (its $y = 1$ limit as $\alpha \to 1^+$ is $\approx 0.165$, whereas $0.316$ holds for $y \ge 1.05$ or with the overall $2 \pi y / \alpha \dots$ algebraic form).
   - **Counterexample**: [`lemma44_counterexample`](Papers/arxiv_2302_05042/ErrataVertical.lean) at $(6/5, 1) \in \mathcal{R}_b$.
   - **Formalized statement**: [`lowerBoundLb`](Papers/arxiv_2302_05042/VerticalLineRb.lean) uses the exact coefficient structure $2\pi(y/\alpha)(1 - B)(\alpha^2 + 1) - 3(1 + B)$ obtained from Lemma 4.5 and Lemma 4.8, for which [`lemma44_repaired`](Papers/arxiv_2302_05042/VerticalLineRb.lean) establishes $0.316(\alpha^2 - 1) \le \mathcal{L}_b(B, \alpha, y)$ throughout $\mathcal{R}_b$ whenever $B \le 0.07$.

10. **Lemma 4.3 (`Lattice-Hex-2023-02-09.tex:1600-1620`) — omitted $\alpha^{-5/2}$ and mismatched $\mathcal{L}_b$**
    - **Literal discrepancy**: Omits $\alpha^{-5/2}$ from the positive prefactor $2\alpha^{-5/2}\sqrt{y}e^{-\pi y / \alpha}$ and writes $\pi$ instead of the factor structure matching `lowerBoundLb`.
    - **Counterexample**: [`lemma43_counterexample`](Papers/arxiv_2302_05042/ErrataVertical.lean) at $(6/5, 1) \in \mathcal{R}_b$.
    - **Formalized statement**: [`lemma43_repaired`](Papers/arxiv_2302_05042/VerticalLineRb.lean).

### Section 4.2 (Region $\mathcal{R}_c$)

11. **Lemma 4.14 (`Lattice-Hex-2023-02-09.tex`) — numerical upper bound on $\epsilon_{c,4}$**
    - **Literal discrepancy**: Lemma 4.14 claims $\epsilon_{c,4} \le 1.24 \cdot 10^{-5}$ on $\mathcal{R}_c$. At the corner $(\alpha, y) = (6/5, 1) \in \mathcal{R}_c$, $\epsilon_{c,4}(6/5, 1) > 1.24 \cdot 10^{-5}$.
    - **Counterexample**: [`epsC4_at_six_fifths_one_gt`](Papers/arxiv_2302_05042/VerticalLineRcBounds.lean) proves `1.24e-5 < epsC4 (6 / 5) 1`.
    - **Formalized statement**: [`epsC4_le`](Papers/arxiv_2302_05042/VerticalLineRcBounds.lean) establishes the repaired uniform bound `epsC4 α y ≤ 1.25e-5` throughout $\mathcal{R}_c$, which suffices for [`lemma414`](Papers/arxiv_2302_05042/VerticalLineRcMoments.lean) and downstream region-$\mathcal{R}_c$ estimates.

12. **Lemma 4.13 (`Lattice-Hex-2023-02-09.tex:1897-1919`) — omitted factor of $2$ in $\epsilon_{c,1}, \epsilon_{c,3}$**
    - **Literal discrepancy**: The expressions for $\epsilon_{c,1}$ and $\epsilon_{c,3}$ write $1 \pm \sum_{k=1}^\infty e^{-\pi k^2 y / \alpha}$ instead of $1 \pm 2\sum_{k=1}^\infty e^{-\pi k^2 y / \alpha}$ from $\vartheta(y/\alpha; x) = 1 + 2\sum_{k=1}^\infty e^{-\pi k^2 y / \alpha} \cos(2\pi k x)$.
    - **Counterexample**: [`lemma413_second_counterexample`](Papers/arxiv_2302_05042/VerticalLineRcMoments.lean) shows the literal fourth-moment bound fails at $(6/5, 1) \in \mathcal{R}_c$ without the factor of $2$.
    - **Formalized statement**: [`epsC1_repaired`](Papers/arxiv_2302_05042/VerticalLineRcBounds.lean), [`epsC3_repaired`](Papers/arxiv_2302_05042/VerticalLineRcBounds.lean), and [`lemma413_repaired`](Papers/arxiv_2302_05042/VerticalLineRcMoments.lean) restore the factor of $2$ (which still satisfies the stated numerical upper bounds $\le 5.68 \cdot 10^{-4}$ and $\le 2.27 \cdot 10^{-3}$ on $\mathcal{R}_c$).

13. **Lemma 4.12 (`Lattice-Hex-2023-02-09.tex:1859-1867`) — omitted $S_1$/$\vartheta$ terms and constant $1/2$**
    - **Literal discrepancy**: At $(6/5, 1) \in \mathcal{R}_c$, the literal left-hand side of Lemma 4.12 is $\approx 0.451 < 1/2$; additionally, `lowerBoundLc` omits both the positive $S_1$ contribution and the $\vartheta(y/\alpha; 1/2)$ factor multiplying the negative moment term.
    - **Counterexample**: [`lemma412_counterexample`](Papers/arxiv_2302_05042/ErrataVertical.lean) at $(6/5, 1) \in \mathcal{R}_c$.
    - **Formalized statement**: [`lowerBoundLc`](Papers/arxiv_2302_05042/VerticalLineRc.lean) retains all positive and negative terms from `lemma411_repaired`, and [`lemma412_repaired`](Papers/arxiv_2302_05042/VerticalLineRc.lean) proves the uniform lower bound $1/40 \le \mathcal{L}_c(\alpha, y)$ on $\mathcal{R}_c$.

14. **Lemma 4.11 (`Lattice-Hex-2023-02-09.tex:1843-1855`) — omitted $\alpha^{-5/2}$, $S_1$ term, and $\vartheta(y/\alpha; 1/2)$**
    - **Literal discrepancy**: Uses prefactor $2\pi \sqrt{y} e^{-\pi y / \alpha}$ instead of $2 \alpha^{-5/2} \sqrt{y} e^{-\pi y / \alpha}$, drops the positive $S_1$ term, and drops $\vartheta(y/\alpha; 1/2)$.
    - **Counterexample**: [`lemma411_counterexample`](Papers/arxiv_2302_05042/ErrataVertical.lean) at $(6/5, 1) \in \mathcal{R}_c$.
    - **Formalized statement**: [`lemma411_repaired`](Papers/arxiv_2302_05042/VerticalLineRc.lean).

15. **Lemma 4.10 (`Lattice-Hex-2023-02-09.tex:1829-1838`) — omitted $\pi^{-1}\alpha^{-5/2}$, $S_1$ term, and exponent $-\pi y$**
    - **Literal discrepancy**: Drops $\pi^{-1}\alpha^{-5/2}$ and the positive $S_1$ term, and prints $e^{-\pi y}$ instead of $e^{-\alpha \pi y}$ in the third term (`L1834`).
    - **Counterexample**: [`lemma410_counterexample`](Papers/arxiv_2302_05042/ErrataVertical.lean) at $(4, 4) \in \mathcal{R}_c$.
    - **Formalized statement**: [`lemma410_repaired`](Papers/arxiv_2302_05042/VerticalLineRc.lean).

### Section 4.3 (Region $\mathcal{R}_d$)

16. **Lemma 4.25 (`Lattice-Hex-2023-02-09.tex:2205-2216`) — omitted lattice points and constant $3.92 \cdot 10^{-4}$**
    - **Literal discrepancy**: The decomposition in the proof of Lemma 4.25 omits `(0, ±4)` and `(±1, ±3)` lattice pairs and halves the `(±2, 0)` contribution, so both the numerical bound $3.92 \cdot 10^{-4}$ and the closed-form $\epsilon_{d,1}$ expression underbound $S_{d,3}$ at $(6/5, 1)$.
    - **Counterexample**: [`lemma425_counterexample`](Papers/arxiv_2302_05042/ErrataVertical.lean) at $(6/5, 1) \in \mathcal{R}_d$.
    - **Formalized statement**: [`lemma425_repaired`](Papers/arxiv_2302_05042/VerticalLineRd.lean) establishes the uniform bound with constant `0.005` on $\mathcal{R}_d$.

17. **Lemma 4.26 (`Lattice-Hex-2023-02-09.tex:2276-2286`) — omitted lattice points and constant $9.27 \cdot 10^{-4}$**
    - **Literal discrepancy**: Similarly omits `(±1, ±3)` / `(0, ±4)` pairs in the proof of Lemma 4.26, causing both $9.27 \cdot 10^{-4}$ and the closed-form $\epsilon_{d,2}$ formula to underbound $S_{d,4}$ at $(6/5, 1)$.
    - **Counterexample**: [`lemma426_counterexample`](Papers/arxiv_2302_05042/ErrataVertical.lean) at $(6/5, 1) \in \mathcal{R}_d$.
    - **Formalized statement**: [`lemma426_repaired`](Papers/arxiv_2302_05042/VerticalLineRd.lean) establishes the uniform bound with constant `0.005` on $\mathcal{R}_d$.

18. **Lemma 4.21 (`Lattice-Hex-2023-02-09.tex:2118-2132`) — dropped cross terms and error constants in $\mathcal{L}_d$**
    - **Literal discrepancy**: Omits the negative $-10(y^2 - 1/4)^2$ and positive $+12 y^3 / (\pi \alpha)$ subleading terms arising from Lemmas 4.24 and 4.25, and uses the underestimated error constants `3.92e-4` and `9.27e-4`. At $(6/5, 1) \in \mathcal{R}_d$, the literal lower bound exceeds $(\partial_{yy} + \frac{2}{y}\partial_y)\mathcal{W}_{1/(2\pi)}$.
    - **Counterexample**: [`lemma421_counterexample`](Papers/arxiv_2302_05042/ErrataVertical.lean) at $(6/5, 1) \in \mathcal{R}_d$.
    - **Formalized statement**: [`lowerBoundLd`](Papers/arxiv_2302_05042/VerticalLineRd.lean), [`lemma421_repaired`](Papers/arxiv_2302_05042/VerticalLineRd.lean), and the corresponding positivity proof [`lemma422_repaired`](Papers/arxiv_2302_05042/VerticalLineRd.lean) (replacing Lemma 4.22's `L_d` formula with `lowerBoundLd`).

### Section 4.4 (Region $\mathcal{R}_a$)

19. **Lemma 4.33 (`Lattice-Hex-2023-02-09.tex:2435-2444`) — omitted $y^2$ factor and lattice pairs**
    - **Literal discrepancy**: The decomposition in the proof of Lemma 4.33 drops the $y^2$ factor from `(0, ±4)` (which contributes $2 \cdot 16^2 y^2 e^{-4\pi\alpha y}$ rather than $2 \cdot 16^2 e^{-4\pi\alpha y}$) and omits `(±1, ±3)` / `(0, ±4)` pairs, so even at $(1, 1) \in \mathcal{R}_a$ the exact `(±2, 0)` + `(0, ±4)` sum already gives $4 \cdot 16^2 e^{-4\pi} > 3 \cdot 16^2 e^{-4\pi}$.
    - **Counterexample**: [`lemma433_counterexample`](Papers/arxiv_2302_05042/ErrataVertical.lean) at $(1, 1) \in \mathcal{R}_a$.
    - **Formalized statement**: [`lemma433_repaired`](Papers/arxiv_2302_05042/VerticalLineRaSums.lean) absorbs the full anisotropic tail into $(1 + 0.11)\frac{2}{y^6} e^{-\pi\alpha/y}$ throughout $\mathcal{R}_a$.

20. **Lemma 4.30 (`Lattice-Hex-2023-02-09.tex:2380-2399`) — omitted tail factors in $\mathcal{L}_a$**
    - **Literal discrepancy**: The literal lower-bound formula for $\mathcal{L}_a(\alpha; y)$ drops the $(1 + 0.015)$ and $(1 + 0.11)$ tail factors on the negative `-5`, `-2\pi^2\alpha^2/y^2`, and `-20 y^3 (y + 1/(4y))` contributions from `S_d3`, `S_d4`, and `S_d5`. At $(1, 1) \in \mathcal{R}_a$, the literal right-hand side strictly exceeds $(\partial_{yy\alpha} + \frac{2}{y}\partial_{y\alpha})\mathcal{W}_{1/(2\pi)}$.
    - **Counterexample**: [`lemma430_counterexample`](Papers/arxiv_2302_05042/ErrataVertical.lean) at $(1, 1) \in \mathcal{R}_a$.
    - **Formalized statement**: [`lowerBoundLa_repaired`](Papers/arxiv_2302_05042/VerticalLineRaSums.lean), [`lemma430_repaired`](Papers/arxiv_2302_05042/VerticalLineRaSums.lean), and positivity `1/2 ≤ lowerBoundLa_repaired α y` in [`lemma431_repaired`](Papers/arxiv_2302_05042/VerticalLineRa.lean) (updating Lemma 4.31 to the repaired $\mathcal{L}_a$).

## Source & Attribution

- **Title**: *On lattice hexagonal crystallization for non-monotone potentials*
- **Author(s)**: Senping Luo, Juncheng Wei
- **Copyright**: Copyright © 2024 Senping Luo, Juncheng Wei (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.05042 (`arXiv:2302.05042`); DOI: https://doi.org/10.1063/5.0200485; Journal of Mathematical Physics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Axiom footprint**: Every definition, intermediate lemma, main theorem, and counterexample in `Papers.arxiv_2302_05042` (as well as the supporting `PaperLib.NumberTheory.ModularForms.JacobiTheta.*` modules) is verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axioms.
- **Namespace isolation**: All paper declarations live inside `namespace Papers.arxiv_2302_05042`.
- **Statement discrepancies & repairs**: Where literal formulas or parameter ranges in the compiled preprint require additional hypotheses or corrected prefactors/tail bounds (notably $a > 1$ in Theorem 1.3 Part 1, $\alpha > 1$ for strict inequality in Theorem 3.4, the sharpness limit $Y \to k/2$ in Lemma 2.7, the $\epsilon_{c,4} \le 1.25 \cdot 10^{-5}$ bound in Lemma 4.14, and several intermediate Section 3–4 estimates), explicit genuine-carrier counterexamples and amended formulations are proved and cataloged in `## Formalization Notes`. Unproved open questions and remarks in Section 1 are historical motivation and are not formalized as theorems.

## Overview of Formalized Results

1. **Lattice Energy Functionals & Fundamental Domains (`Defs.lean`)**:
   - Per-particle lattice energy `latticeEnergy` on $\mathbb{Z}$-submodules of real normed spaces, linear-isometry invariance, and the isometric characterization `IsUnitHexagonalLattice` in $2$-dimensional real inner product spaces.
   - All seven radial potential classes: `polyGaussPotential`, `purePolyGaussPotential`, `diffGaussPotential`, `laplaceDiffGaussPotential`, `laplacePolyGaussPotential`, `diffYukawaPotential`, and `rationalGaussPotential`.
   - Reduced functional `W` ($b \in \mathbb{R}$, $\alpha > 0$, $z \in \mathbb{H}$), linear deformation in $b$, differentiation formula via $\partial_\alpha \theta(\alpha; z)$ (`W_eq_neg_one_div_pi_mul_deriv_sub`), and identical vanishing $\mathcal{W}_{1/(2\pi)}(1; z) = 0$ (`W_one_div_two_pi_one`).
   - Fundamental domains `IsFundamentalDomain`, modular and extended symmetry groups `groupS`, `groupG`, fundamental domains `fdS`, `fdG`, vertical ray `verticalLine`, parameter subregions `regionRa`–`regionRd`, $\mathcal{G}$-invariance, $C^\infty$ regularity, and hexagonal critical-point vanishing.
2. **Jacobi Theta Derivative Quotients (`ThetaQuotients.lean`)**:
   - Section 2 quotient, Poisson-moment, trigonometric, and signed-envelope estimates for $\vartheta(X; Y)$: `lemma23_large`, `lemma23_small`, `lemma24_mixed_quotient`, `lemma24_mixed_div_snd`, `lemma24_mixed_div_snd_one`, `lemma25`, `lemma25_one`, `lemma26`, `lemma27`, `lemma27_sharp_tendsto`, `lemmaT1`, and `lemmaT2`.
3. **Horizontal Monotonicity & Global Reduction (`HorizontalExpansions.lean`, `HorizontalMonotonicity.lean`)**:
   - Jacobi-theta expansions (`lemma34_int`, `lemma34_nat`, `lemma32`, `lemma36`, `lemma37_repaired`), double sine-series representation (`lemma38`), off-diagonal bounds (`lemma310_repaired`, `lemma311_repaired`), and strict positivity near $\alpha = 1$ (`lemma39_lower_bound`, `lemma39`, `prop32b`).
   - Comparison principle (`lemma31`), large-$\alpha$ horizontal monotonicity (`prop32a`), full $\alpha > 1$ strict horizontal decrease (`thm32_repaired`) and $\alpha \ge 1$ non-positivity (`thm32_nonpos`), and infimum reduction from $\mathbb{H}$ to the vertical ray $\Gamma$ (`thm31_pointwise`, `thm31_pointwise_strict`, `thm31`).
4. **Vertical-Ray Analysis (`VerticalLineZeros.lean`, `VerticalLineRb.lean`, `VerticalLineRc*.lean`, `VerticalLineRd*.lean`, `VerticalLineRa*.lean`)**:
   - Critical-line zeros (`lemma41_zero_alpha_one`, `lemma41_zero_hexagonal_im`), first-order positivity and mixed limit $\partial_{yy\alpha}\mathcal{W}_{1/(2\pi)}(\alpha; \frac{1}{2} + iy)|_{(\alpha, y) = (1, \sqrt{3}/2)} > 0$ (`lemma41_first_order_alpha`, `lemma41_first_order_y`, `lemma41_mixed_pos`, `lemma41_eq_HHH`).
   - Repaired theta/double-sum expansions (`lemma46_repaired`, `lemma45_repaired`) and four-region positivity of $\partial_y \mathcal{W}_{1/(2\pi)}(\alpha; \frac{1}{2} + iy)$ across $\mathcal{R}_a$, $\mathcal{R}_b$, $\mathcal{R}_c$, and $\mathcal{R}_d$, yielding `prop41`, `prop41_strict`, `thm41`, and `thm41_strict`.
5. **Main Crystallization & Application Theorems (`Thms1To3.lean`, `Thm4Applications.lean`)**:
   - **Theorems 3.1 & 3.2**: `thm30a`, `thm30a_strict`, `thm30a_sInf`, `lemma1_comp`, `lemma1_comp_strict`, `thm30_le`, `thm30_strict`, `thm30_tendsto_atBot`, `thm30_gt_not_bddBelow`, `thm30_gt_no_min`.
   - **Theorem 1.1 & Corollary 1.1**: `thm1`, `thm1_strict`, `thm1_gt_not_bddBelow`, `thm1_no_min`, `thm2_coro`, `thm2_coro_strict`.
   - **Theorem 1.2 & Corollary 1.2**: `latticeTheta_sub_sqrt_mul_latticeTheta_eq_integral`, `thm3_upper`, `thm3_upper_strict`, `thm3_tendsto_atBot`, `thm3_gt_not_bddBelow`, `thm3_lattice`, `thm3_lattice_strict`, `coro2_upper`, `coro2_strict`, `coro2_gt_not_bddBelow`.
   - **Theorem 1.3 & Corollaries 1.3–1.4**: `thm4_diffGauss`, `thm4_diffGauss_strict`, `thm4_diffGauss_nonvacuous`, `thm4_polyGauss`, `thm4_polyGauss_strict`, `thm4_polyGauss_nonvacuous`, `coro1_yukawa`, `coro1_yukawa_strict`, `coro1_rationalGauss`, `coro1_rationalGauss_strict`.

## Module Map

| Module | Summary |
|:--- |:--- |
| [`Papers/arxiv_2302_05042/`](Papers/arxiv_2302_05042/) | Public umbrella re-exporting all 17 paper modules |
| [`Defs.lean`](Papers/arxiv_2302_05042/Defs.lean) | Lattice energy, potentials, `W`, fundamental domains `fdS`/`fdG`, groups `groupS`/`groupG`, `R_a`–`R_d`, smoothness |
| [`ThetaQuotients.lean`](Papers/arxiv_2302_05042/ThetaQuotients.lean) | Section 2 derivative quotient, Poisson-moment, and envelope bounds (`lemma23_*`–`lemma27_*`, `lemmaT1`–`lemmaT2`) |
| [`HorizontalExpansions.lean`](Papers/arxiv_2302_05042/HorizontalExpansions.lean) | Exponential/sine-series expansions and $\alpha \in (1, 1.1]$ horizontal decrease (`lemma32`–`lemma311_repaired`, `prop32b`) |
| [`HorizontalMonotonicity.lean`](Papers/arxiv_2302_05042/HorizontalMonotonicity.lean) | Comparison lemma, $\alpha \ge 1.1$ monotonicity (`prop32a`), `thm32_repaired`/`thm32_nonpos`, and vertical-ray reduction (`thm31*`) |
| [`ErrataHorizAndThm4.lean`](Papers/arxiv_2302_05042/ErrataHorizAndThm4.lean) | Counterexamples for `Th4` ($a < 1$), `Th32` ($\alpha = 1$), `Lemma37`, `Lemma39`, `Lemma310`, and `Lemma311` |
| [`VerticalLineZeros.lean`](Papers/arxiv_2302_05042/VerticalLineZeros.lean) | Vertical-line zeros (`lemma41_zero_*`), repaired expansions (`lemma46_repaired`, `lemma45_repaired`), and `lemma47` |
| [`VerticalLineRb.lean`](Papers/arxiv_2302_05042/VerticalLineRb.lean) | Region $\mathcal{R}_b$ bounds (`lemma48*`, `lemma43_repaired`, `lemma44_repaired`, `lemma42`, `lemma42_strict`) |
| [`VerticalLineRcBounds.lean`](Papers/arxiv_2302_05042/VerticalLineRcBounds.lean) | Error ratios `epsC1`–`epsC4`, `epsC1_repaired`, `epsC3_repaired`, and uniform bounds on $\mathcal{R}_c$ |
| [`VerticalLineRcMoments.lean`](Papers/arxiv_2302_05042/VerticalLineRcMoments.lean) | Theta-series moments (`lemma413_repaired`, `lemma413_second_counterexample`, `lemma414`–`lemma416`) |
| [`VerticalLineRc.lean`](Papers/arxiv_2302_05042/VerticalLineRc.lean) | Region $\mathcal{R}_c$ lower bounds and strict positivity (`lemma410_repaired`–`lemma412_repaired`, `lemma409`) |
| [`VerticalLineRdSums.lean`](Papers/arxiv_2302_05042/VerticalLineRdSums.lean) | Second-order vertical sums (`S_d1`–`S_d4`), identities (`lemma419`–`lemma420`), and `lemma423`–`lemma424` |
| [`VerticalLineRd.lean`](Papers/arxiv_2302_05042/VerticalLineRd.lean) | Region $\mathcal{R}_d$ positivity (`lemma425_repaired`, `lemma426_repaired`, `lemma421_repaired`, `lemma422_repaired`, `lemmaw1`, `lemmaw2*`) |
| [`VerticalLineRaSums.lean`](Papers/arxiv_2302_05042/VerticalLineRaSums.lean) | Mixed $\alpha$-derivative sums (`S_d5`, `S_d6`), `lemma429`, `lemma432`, `lemma433_repaired`, and `lemma430_repaired` |
| [`VerticalLineRa.lean`](Papers/arxiv_2302_05042/VerticalLineRa.lean) | Region $\mathcal{R}_a$ positivity (`lemma431_repaired`, `lemmad1`, `lemmad2*`), `lemma41_*` (mixed limit), `prop41*`, `thm41*` |
| [`ErrataVertical.lean`](Papers/arxiv_2302_05042/ErrataVertical.lean) | Section 4 counterexamples (`lemma46`–`lemma43`, `lemma412`–`lemma410`, `lemma425`–`lemma421`, `lemma433`–`lemma430`) |
| [`Thms1To3.lean`](Papers/arxiv_2302_05042/Thms1To3.lean) | Theorems 3.1, 3.2, 1.1, 1.2 and Corollaries 1.1, 1.2 (`thm30a*`, `thm30*`, `thm1*`, `thm2_coro*`, `thm3*`, `coro2*`) |
| [`Thm4Applications.lean`](Papers/arxiv_2302_05042/Thm4Applications.lean) | Theorem 1.3 (`thm4_diffGauss*`, `thm4_polyGauss*`, non-vacuity witnesses) and Corollaries 1.3–1.4 (`coro1_yukawa*`, `coro1_rationalGauss*`) |

### Upstream Jacobi Theta Modules (`PaperLib`)

Paper-independent theory added for this formalization (building on `PaperLib.NumberTheory.ModularForms.JacobiTheta.CosineTheta`, `CosineThetaBounds`, and `PaperLib.NumberTheory.EpsteinZeta.RadialEnergy`) resides in the following four modules:
- `PaperLib.NumberTheory.ModularForms.JacobiTheta.HigherDerivatives`
- `PaperLib.NumberTheory.ModularForms.JacobiTheta.DerivativeBounds`
- `PaperLib.NumberTheory.ModularForms.JacobiTheta.LatticeTheta`
- `PaperLib.NumberTheory.ModularForms.JacobiTheta.LatticeThetaMinimal`
