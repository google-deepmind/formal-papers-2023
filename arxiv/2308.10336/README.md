# Lean 4 Formalization of `arXiv:2308.10336`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization of Begüm Ateşli, Oğul Esen, Manuel de León, and Cristina Sardón, *On Non-autonomous Hamiltonian Dynamics, Dual Spaces, and Kinetic Lifts* (`arXiv:2308.10336`, math.DG, 2023), in Lean 4 inside `namespace Papers.arxiv_2308_10336`.

## Source & Attribution

- **Title**: *On Non-autonomous Hamiltonian Dynamics, Dual Spaces, and Kinetic Lifts*
- **Author(s)**: Begüm Ateşli, Oğul Esen, Manuel de León, Cristina Sardón
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2308.10336 (`arXiv:2308.10336v1`); arXiv math.DG (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and this `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification Status

All compiled mathematical definitions, constructions, coordinate formulas, ODEs, Lie algebra isomorphisms, momentum and density kinetic lifts, Tables 1–5, and the symplectic-to-cocontact pullback diagram (§3.2, `main.tex:1093-1096`) are formalized in `Papers/arxiv_2308_10336/` **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), reusing canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (including `PaperLib/Geometry/Manifold/CartanDivergence.lean` and `PaperLib/Geometry/Contact/Cocontact.lean`).

Seven statement discrepancies in `main.tex` (sign differences, omitted Reeb factors, an omitted time derivative and minus sign in Table 5 row 1, and domain/target details in the cocontactization quantomorphism isomorphism in §3.3, `main.tex:1438-1443`) are proved via explicit counterexample and sharp-repair theorems in [KineticSummaryAndErrata.lean](Papers/arxiv_2308_10336/KineticSummaryAndErrata.lean) and documented under [Formalization Notes](#formalization-notes) below.

## Module Map

- [Papers/arxiv_2308_10336/](Papers/arxiv_2308_10336/): Root module publicly re-exporting all 18 formalization modules.
- [SymplecticAndJacobiFoundations.lean](Papers/arxiv_2308_10336/SymplecticAndJacobiFoundations.lean): Opposite-bracket `NegLieBracket`, Jacobi and almost-Poisson biderivation carriers (Appendix A.1–A.2), Lie–Poisson coadjoint action (Appendix A.3), and symplectic volume, `Ω_Q = -dΘ_Q`, `sympHamLieHom`, and Darboux model (§2.1).
- [CosymplecticManifolds.lean](Papers/arxiv_2308_10336/CosymplecticManifolds.lean): Signed cosymplectic volume, cosymplectization, symplectization, and musical sharp maps `♯^{cs}` and `♯_{Λ^{cs}}` (§2.2).
- [CosymplecticPoisson.lean](Papers/arxiv_2308_10336/CosymplecticPoisson.lean): Cosymplectic Poisson bracket `{·, ·}^{cs}`, Poisson morphism on symplectization, nonconstant time Casimirs, and Darboux coordinate formulas (§2.2).
- [CosymplecticDynamics.lean](Papers/arxiv_2308_10336/CosymplecticDynamics.lean): Weakly cosymplectic diffeomorphisms/vector fields, `X_H^{cs}`, `grad H`, `E_H`, divergence/volume laws, Table 1 (`cosymplectic_table_summary`), Darboux ODEs, and non-conservation witness (§2.3).
- [CosymplecticKinetic.lean](Papers/arxiv_2308_10336/CosymplecticKinetic.lean): Symplectic and cosymplectic kinetic momentum and density formulations, `div_lieBracket`, `div_const_topForm`, $L^2$ duality, flip-flow identities, intertwiners, Darboux Vlasov PDEs, and symplectic/cosymplectic Tables 4–5 rows (§2.4–§2.5).
- [ContactManifolds.lean](Papers/arxiv_2308_10336/ContactManifolds.lean): Signed contact volume, contactization, symplectization, `♯^c`, `♯_{Λ^c}`, almost-Poisson biderivation, and contact Jacobi bracket `{·, ·}^c` (§3.1).
- [ContactDynamics.lean](Papers/arxiv_2308_10336/ContactDynamics.lean): Contact diffeomorphisms/quantomorphisms, `X_H^c`, `E_H`, `ξ_H`, Lie isomorphism `Ψ` (`contactHamLieEquiv`), and divergence formulas (§3.1).
- [ContactMorphismsAndDarboux.lean](Papers/arxiv_2308_10336/ContactMorphismsAndDarboux.lean): Contactization isomorphism `ζ`, Table 2 (`contact_table_summary`), and Darboux contact formulas and Hamilton equations (§3.1).
- [CocontactManifolds.lean](Papers/arxiv_2308_10336/CocontactManifolds.lean): Signed cocontact volume, commuting Reeb divergence laws, symplectic-to-cocontact extension diagram (`cocontactDiagram_pullback`), `♯_{Λ^{cc}}`, `{·, ·}^{cc}`, and Darboux formulas (§3.2).
- [CocontactDiffeomorphisms.lean](Papers/arxiv_2308_10336/CocontactDiffeomorphisms.lean): Weakly cocontact and strict cocontact diffeomorphisms and their vector field Lie algebras `X_{cc}` and `X_{qcc}` (§3.3).
- [CocontactHamiltonian.lean](Papers/arxiv_2308_10336/CocontactHamiltonian.lean): Cocontact Hamiltonian (`X_H^{cc}`), energy (`E_H^{cc}`), and strict (`ξ_H^{cc}`) vector fields, Cartan formulas, and divergences (§3.3).
- [CocontactHamiltonianMorphisms.lean](Papers/arxiv_2308_10336/CocontactHamiltonianMorphisms.lean): Cocontact Lie isomorphism `\bar{Ψ}` (`cocontactHamLieEquiv`), Jacobi identity, strict brackets, and Darboux ODEs (§3.3).
- [CocontactCocontactizationAndEvolution.lean](Papers/arxiv_2308_10336/CocontactCocontactizationAndEvolution.lean): Strict Hamiltonian subalgebra `X_{qcc-ham}`, repaired cocontactization isomorphism `\bar{ζ}` (`cocontactizationQuantomorphismLieEquiv`), `R^τ ∈ X_{qcc} \ X_{qcc-ham}`, and evolution vector fields `\bar{X}_H^{cc}`, `\bar{E}_H^{cc}`, `\bar{ξ}_H^{cc}` (§3.3–§3.4).
- [CocontactGradientAndTable.lean](Papers/arxiv_2308_10336/CocontactGradientAndTable.lean): Cocontact gradient vector fields, Table 3 (`cocontact_table_summary`), Darboux ODEs, and non-conservation witness (§3.5).
- [CocontactKineticMomentum.lean](Papers/arxiv_2308_10336/CocontactKineticMomentum.lean): Cocontact and autonomous contact momentum-to-density maps `\bar{Ψ}^*` and `\Psi^*`, $L^2$ pairings, coadjoint actions, and Darboux formulas (§3.6).
- [CocontactKineticDensity.lean](Papers/arxiv_2308_10336/CocontactKineticDensity.lean): Cocontact flip-flow identities, repaired $L^2$ density dual `\bar{Ξ}^*_{X_H^{cc}}`, intertwiners, and Darboux Vlasov PDE equivalences (§3.7).
- [ContactKineticDensity.lean](Papers/arxiv_2308_10336/ContactKineticDensity.lean): Autonomous contact flip-flow identities, repaired $L^2$ density dual `\Xi^*_{X_H^c}`, intertwiners, and Darboux Vlasov PDE equivalence (§3.7).
- [KineticSummaryAndErrata.lean](Papers/arxiv_2308_10336/KineticSummaryAndErrata.lean): Bundled Tables 4–5 summaries (`tables_4_5_contact_cocontact_summary`, `tables_4_5_summary`) and seven counterexample and sharp-repair witnesses (`erratum_*`).

## Formalization Notes

All items below concern the compiled LaTeX source `main.tex` (`arXiv:2308.10336`, *On Non-autonomous Hamiltonian Dynamics, Dual Spaces, and Kinetic Lifts*, Begüm Ateşli, Oğul Esen, Manuel de León, Cristina Sardón, 2023). Each statement discrepancy is established by an explicit counterexample and sharp repair under standard Lean axioms in [KineticSummaryAndErrata.lean](Papers/arxiv_2308_10336/KineticSummaryAndErrata.lean), alongside its repaired formulation in the main modules.

### Statement Discrepancies and Verified Counterexamples

1. **Cocontactization quantomorphism isomorphism (§3.3, `main.tex:1438-1443`)**
   - **Printed statement**: Refers to $\bar{N}$ as a `"contact manifold"`, writes the domain Lie algebra as $(C^\infty(\bar{M}), \{\bullet,\bullet\}^s)$ rather than the cosymplectic Poisson algebra $(C^\infty(\bar{M}), \{\bullet,\bullet\}^{cs})$, and writes the target map as $H \mapsto X^c_{\bar{\pi}^* H}$ into $\mathfrak{X}_{\mathrm{qcc-ham}}(\bar{N})$.
   - **Sharp repair**: On the cocontactization $(\bar{N}, \tau, \eta) = (\bar{M} \times \mathbb{R}, \bar{\pi}^* \tau_{\bar{M}}, dz - \bar{\pi}^* \Theta)$ of an exact cosymplectic manifold $(\bar{M}, \tau_{\bar{M}}, \Omega_{\bar{M}} = -d\Theta)$ of odd dimension $2n + 1$, $\bar{N}$ is an even-dimensional cocontact manifold of dimension $2n + 2$, the domain Lie bracket is the cosymplectic Poisson bracket $\{\bullet,\bullet\}^{cs}$, and `cocontactizationQuantomorphismLieEquiv` maps $(C^\infty(\bar{M}), \{\bullet,\bullet\}^{cs})$ isomorphically onto the proper subalgebra $\mathfrak{X}_{\mathrm{qcc-ham}}(\bar{N}) = \{X \in \mathfrak{X}_{\mathrm{qcc}}(\bar{N}) \mid \iota_X \tau = 0\} \subsetneq \mathfrak{X}_{\mathrm{qcc}}(\bar{N})$ via $H \mapsto \xi^{cc}_{\bar{\pi}^* H}$.
   - **Witness theorem**: `Papers.arxiv_2308_10336.erratum_cocontactization_iso_target_witness` on `DarbouxSpace 1 × ℝ` ($\dim = 4$, $\Theta = p_0\, dq^0$), showing the isomorphism `cocontactizationQuantomorphismLieEquiv`, strictness $\mathcal{R}^\tau \in \mathfrak{X}_{\mathrm{qcc}} \setminus \mathfrak{X}_{\mathrm{qcc-ham}}$ (`reebTau_mem_strictCocontact_notMem_ham`), and that the nonconstant cosymplectic Poisson Casimir $t$ has $X_t^{cs} = 0$ yet nonzero cocontactization lift $\xi^{cc}_{\bar{\pi}^* t}((0, 0, 1), 0) \neq 0$.

2. **Table 5 row 1 symplectic momentum–Vlasov equation (`main.tex:2110-2111` vs Eq. (2.73) at `main.tex:628`)**
   - **Printed statement**: Table 5 (`kinetic-table`) prints $\Pi = \mathcal{L}_{X_H} \Pi$ (omitting the time derivative $\dot{\Pi}$, the minus sign, and the superscript $s$ on $X_H^s$), whereas Eq. (2.73) (§2.4, `main.tex:628`) writes $\dot{\Pi} = -\mathcal{L}_{X_H^s}\Pi$.
   - **Sharp repair**: Time-dependent Lie–Poisson dynamics on $\mathfrak{X}^*_{\mathrm{ham}}(M)$ is $\dot{\Pi} = -\mathcal{L}_{X_H^s}\Pi$.
   - **Witness theorem**: `Papers.arxiv_2308_10336.erratum_table5_symp_momentum_eq_witness` on `((Fin 1 → ℝ) × (Fin 1 → ℝ), stdSymplectic 1)` with $H(q, p) = p_0$, proving $\mathcal{L}_{X_H^s}(dq^0) = 0 \neq dq^0$, contrasting $\Pi_2(0, 0)(\partial_{q^0}) = 0$, $(\mathcal{L}_{X_H^s} \Pi_2)(0, 0)(\partial_{q^0}) = 1$, and $(-\mathcal{L}_{X_H^s} \Pi_2)(0, 0)(\partial_{q^0}) = -1$ for $\Pi_2 = q^0\, dq^0$, and verifying that $\Pi_t(s) = (q^0 - s)\, dq^0$ solves $\partial_s \Pi_t(s) = -\mathcal{L}_{X_H^s} \Pi_t(s)$.

3. **Table 5 row 2 cosymplectic momentum-to-density sign (`main.tex:2112` vs Eq. (2.66) at `main.tex:593`)**
   - **Printed statement**: Table 5 prints $f = \mathrm{div}(\sharp^{cs}\bar{\Pi}) + \mathcal{L}_{\mathcal{R}^\tau}\langle \bar{\Pi}, \mathcal{R}^\tau\rangle$, whereas Eq. (2.66) (§2.4, `main.tex:593`) has a minus sign: $f = \mathrm{div}(\sharp^{cs}\bar{\Pi}) - \mathcal{L}_{\mathcal{R}^\tau}\langle \bar{\Pi}, \mathcal{R}^\tau\rangle$.
   - **Sharp repair**: $\bar{\Phi}^*(\bar{\Pi}) = \mathrm{div}(\sharp^{cs}\bar{\Pi}) - \mathcal{L}_{\mathcal{R}^\tau}\langle \bar{\Pi}, \mathcal{R}^\tau\rangle = \mathrm{div}(\sharp_{\Lambda^{cs}}\bar{\Pi})$ (`cosympMomentumToDensity_eq_div_sharpLambda`).
   - **Witness theorem**: `Papers.arxiv_2308_10336.erratum_table5_cosymp_density_sign_witness` on `(DarbouxSpace 1, stdCosymplectic 1)` with $\bar{\Pi} = t\,\tau$, where $\bar{\Phi}^*(\bar{\Pi})(0) = 0$, $\mathrm{div}(\sharp^{cs}\bar{\Pi})(0) = 1$, and $\mathcal{R}^\tau\langle\bar{\Pi}, \mathcal{R}^\tau\rangle(0) = 1$, giving $1 - 1 = 0$ versus $1 + 1 = 2 \neq 0$.

4. **Cocontact density dual action $\bar{\Xi}^*_{X_H^{cc}}$ (§3.7, `main.tex:1933`)**
   - **Printed statement**: Prints $\bar{\Xi}^*_{X_H^{cc}}(f) = \{H, f\}^{cc} - (n + 2) f$, omitting the factor $\mathcal{R}^\eta(H)$ and using $-$ instead of $+$.
   - **Sharp repair**: By the cocontact flip-flow identity (§3.7, `main.tex:1923`) and $\int X_H^{cc}(F) f\,\bar{\nu} = \int F\,\bar{\Xi}^*_{X_H^{cc}}(f)\,\bar{\nu}$, the $L^2$ dual action is $\bar{\Xi}^*_{X_H^{cc}}(f) = \{H, f\}^{cc} + (n + 2) f \mathcal{R}^\eta(H) = -\mathrm{div}(f X_H^{cc})$ (`cocontactDensityDualAction_eq_neg_div_smul`).
   - **Witness theorem**: `Papers.arxiv_2308_10336.erratum_cocontact_density_dual_witness` on `(CocontactDarbouxSpace 1, stdCocontact 1)` with $H = z$, $f = 1$ at $x_0 = 0$: $\bar{\Xi}^*_{X_H^{cc}}(1)(0) = -\mathrm{div}(1 \cdot X_H^{cc})(0) = 2$, whereas $\{H, 1\}^{cc}(0) - (1 + 2)\cdot 1 = -4 \neq 2$.

5. **Cocontact density Lie–Poisson PDE sign (§3.7, `main.tex:1937` and Table 5 row 4, `main.tex:2120` vs Darboux PDE at `main.tex:1941-1942`)**
   - **Printed statement**: The cocontact density Lie–Poisson equation (§3.7, `main.tex:1937`) and Table 5 row 4 write $\dot{f} = -\bar{\Xi}^*_{X_H^{cc}}(f) = -\{H, F\}^{cc} + (n + 2) f \mathcal{R}^\eta(H)$ (with $F$ for $f$ in `1937` and inverted signs compared to the Darboux PDE at `main.tex:1941-1942`).
   - **Sharp repair**: Both the Lie–Poisson pairing sign and the Darboux coordinate PDE (§3.7, `main.tex:1941-1942`; `stdCocontact_density_vlasov_iff`, `stdCocontact_density_evolution_vlasov_iff`) satisfy $\dot{f} = \bar{\Xi}^*_{X_H^{cc}}(f) = \{H, f\}^{cc} + (n + 2) f \mathcal{R}^\eta(H)$.
   - **Witness theorem**: `Papers.arxiv_2308_10336.erratum_cocontact_density_pde_sign_witness` on `(CocontactDarbouxSpace 1, stdCocontact 1)`, verifying that at $x_0 = 0$: for $(q^0, p_0)$ the Darboux PDE requires $\dot{f} = 1$ while the printed formula gives $-1$ ($1 \neq -1$), and for $(z, 1)$ the Darboux PDE requires $\dot{f} = 2$ while the printed formula gives $4$ ($2 \neq 4$).

6. **Contact density dual action $\Xi^*_{X_H^c}$ (§3.7, `main.tex:1959`)**
   - **Printed statement**: Prints $\Xi^*_{X_H^c}(f) = \{H, f\}^c - (n + 2) f$, omitting $\mathcal{R}^\eta(H)$ and using $-$ instead of $+$.
   - **Sharp repair**: By the contact flip-flow identity (§3.7, `main.tex:1950`), $\Xi^*_{X_H^c}(f) = \{H, f\}^c + (n + 2) f \mathcal{R}^\eta(H) = -\mathrm{div}(f X_H^c)$ (`contactDensityDualAction_eq_neg_div_smul`).
   - **Witness theorem**: `Papers.arxiv_2308_10336.erratum_contact_density_dual_witness` on `(DarbouxSpace 1, stdContactOneForm 1)` with $H = z$, $f = 1$ at $x_0 = 0$: $\Xi^*_{X_H^c}(1)(0) = -\mathrm{div}(1 \cdot X_H^c)(0) = 2 \neq -4$.

7. **Contact density Lie–Poisson PDE sign (§3.7, `main.tex:1963` and Table 5 row 3, `main.tex:2116` vs Darboux PDE at `main.tex:1967-1968`)**
   - **Printed statement**: The contact density Lie–Poisson equation (§3.7, `main.tex:1963`) and Table 5 row 3 print $\dot{f} = -\Xi^*_{X_H^c}(f) = -\{H, F\}^c + (n + 2) f \mathcal{R}^\eta(H)$.
   - **Sharp repair**: The coordinate PDE (`stdContact_density_vlasov_iff`, replacing $\partial f / \partial t$ by $\dot{f}$ on the autonomous contact manifold $N$) matches $\dot{f} = \Xi^*_{X_H^c}(f) = \{H, f\}^c + (n + 2) f \mathcal{R}^\eta(H)$.
   - **Witness theorem**: `Papers.arxiv_2308_10336.erratum_contact_density_pde_sign_witness` on `(DarbouxSpace 1, stdContactOneForm 1)` at $x_0 = 0$: $(q^0, p_0)$ gives $1 \neq -1$ and $(z, 1)$ gives $2 \neq 4$.

### Editorial, Cross-Reference, and Notation Notes (`main.tex`)

- `main.tex:114`: prints $\partial^2\phi$ where the first-order kinetic PDE uses $\partial\phi$.
- `main.tex:800-803`: refers to $\tau$ instead of $dt$ and $(M, \eta)$ instead of $(N, \eta)$ in the contact volume / product summary.
- `main.tex:811, 1021, 1727`: cross-reference Eq. (2.28) (the cosymplectic flat map) instead of the contact / cocontact flat definitions (e.g., Eq. (3.7) in §3.1).
- `main.tex:837`: prints $(M, \Lambda^c)$ instead of $(N, \Lambda^c)$.
- `main.tex:1051`: the contactization strict quantomorphism isomorphism (§3.1, `main.tex:1051`) writes $X^c_{\pi^* H}$ instead of $\xi_{\pi^* H}$ for `contactizationQuantomorphismLieEquiv`.
- `main.tex:1312`: writes `"contact"` instead of `"cocontact"`.
- `main.tex:1620, 1657, 1663, 1674, 1679`: Section 3.5 intermittently labels the gradient vector fields ($\mathrm{grad}\,X_H^{cc}$, $\mathrm{grad}\,E_H^{cc}$, $\mathrm{grad}\,\xi_H^{cc}$) as `"evolution"` / `"Hamiltonian"` and cross-references the cocontact Hamiltonian Lie derivative identity instead of the gradient Lie derivative identity.
- `main.tex:1731`: writes $H(t, q, p, z)$ on contact/gradient formulas where $t$ is absent or part of cocontact coordinates.
- `main.tex:1769`: writes $\mathfrak{X}^*_{\mathrm{cc}}$, `"contact"`, and Eq. (3.29) in place of cocontact dual notation.
- `main.tex:1832`: writes `"three terms"` for an expression containing four terms.
- `main.tex:1843, 1846`: writes $\Upsilon$ instead of $\bar{\Upsilon}$ and Eq. (3.27) instead of the cocontact divergence formula in §3.3.
- `main.tex:1914`: drops the density volume factor $\overline{\nu}$ under the integral sign.
- `main.tex:1922-1923`: omits outer parentheses on $\{F, H\}^{cc} K - F \mathcal{R}^\eta(H) K$.
- `main.tex:1943, 1969`: the LaTeX equation labels `LP-cont-Psi` and `LP-cont-Psi-` appear immediately after `\end{equation}` rather than inside the `equation` environment.
- `main.tex:1967`: prints $\partial f / \partial t$ in the contact Darboux density Vlasov PDE (§3.7, `main.tex:1967-1968`) on an autonomous contact manifold $N$ lacking a time coordinate $t$ (intended $\dot{f}$).
- `main.tex:2092, 2097`: Table 4 cites $\mathfrak{X}_{\mathrm{ham}}(M)$ (vs $\mathfrak{X}_{\mathrm{s-ham}}$ in Eq. (2.17), `main.tex:266`) and places the cocontact dual-space equation reference after the cocontact dual entry.
- `main.tex:2148, 2187, 2192`: Appendix A uses $M$ vs $P$ inconsistently and omits $J$ superscripts on Jacobi/biderivation components at `main.tex:2187`.
- `main.tex:2252, 2257, 2259`: writes `\mapsto` instead of `\to` on Lie–Poisson domain/codomain arrows.
