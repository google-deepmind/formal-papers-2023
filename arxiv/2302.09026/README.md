# Port Maps of Irreversible Port Hamiltonian Systems (`arXiv:2302.09026v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Bernhard Maschke and Jonas Kirchhoff's paper *Port maps of Irreversible Port Hamiltonian Systems*, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2302_09026`.

## Formalization Notes

All formalizable definitions, structural derivations, and physical models in `PortMapIPHS_arxiv.tex` (`arXiv:2302.09026v1`) hold after repairing three compiled typographical/formula discrepancies recorded below, each verified with compiling `TwoCompartmentIdealGas` counterexamples under the paper's standing assumptions.

1. **Section 2.1,  line 1 (`PortMapIPHS_arxiv.tex:213`): $\frac{\partial H}{\partial x}^\top$ printed in place of $\frac{\partial S}{\partial x}^\top$**
   - *Source discrepancy*: The first displayed line of  writes
     \[
       \frac{dS}{dt} = \frac{\partial S}{\partial x}^{\top}\!\left(\gamma\!\left(x, \tfrac{\partial U}{\partial x}\right)\{S, H\}_J J \frac{\partial H}{\partial x}\right) + \frac{\partial H}{\partial x}^{\top}(W + gu),
     \]
     using $\frac{\partial H}{\partial x}^{\top}(W + gu)$ in place of $\frac{\partial S}{\partial x}^{\top}(W + gu)$ (which appears in the second line at line 214). Whenever $\nabla H(x) \cdot (W + gu) \neq \nabla S(x) \cdot (W + gu)$, the literal line-1 equation is false.
   - *Counterexample*: [`TwoCompartment.lean`](Papers/arxiv_2302_09026/TwoCompartment.lean) (`exists_idealGas_entropyBalance_line1_ne`) exhibits a closed ideal gas (`TwoCompartmentIdealGas`) with $T_0 = 2$, $c_1 = c_2 = 1$, $\lambda = \lambda_e = 1$, $x = (0, 0)$, and $u = (1) \in \mathrm{posThermostatInputs}$, where $\frac{dS}{dt} = -1/2 \neq -1$.
   - *Formal repair*: [`PortMaps.lean`](Papers/arxiv_2302_09026/PortMaps.lean) (`AffineIrreversiblePortHamiltonian.dotProduct_grad_S_drift`, `AffineIrreversiblePortHamiltonian.hasDerivAt_entropy_balance`) proves the balance with $\nabla S(x) \cdot (W + gu)$.

2. **Section 2.2, two-compartment external-wall entropy balance (, `PortMapIPHS_arxiv.tex:294–302`): $(T_2 - T_2)^2$ and omitted $\lambda_e$ in $f_{\mathrm{port}}^S$**
   - *Source discrepancy*: Both the unsplit entropy balance (line 294) and  (line 301) print $\frac{\lambda}{T_1 T_2}(T_2 - T_2)^2$ instead of $\frac{\lambda}{T_1 T_2}(T_2 - T_1)^2$ for $\sigma_{\mathrm{int}}$, causing the internal entropy production term to vanish identically even when $T_1 \neq T_2$. Additionally, line 298 defines the incoming thermostat entropy flow as $f_{\mathrm{port}}^S = \frac{u - T_2}{u}$, omitting the external heat-conduction coefficient $\lambda_e$ (compare Section 3.4, line 599, where the conjugate port output is $y = \frac{\lambda_e}{u}(u - T_2)$).
   - *Counterexamples*: [`TwoCompartment.lean`](Papers/arxiv_2302_09026/TwoCompartment.lean) provides compiling `TwoCompartmentIdealGas` counterexamples with $u \in \mathrm{posThermostatInputs}$ isolating the $(T_2 - T_2)^2$ discrepancy (`exists_idealGas_literal_sigmaInt_typo_ne`), isolating the omitted $\lambda_e$ factor in $f_{\mathrm{port}}^S$ (`exists_idealGas_literal_fPortS_typo_ne`), and giving a counterexample to the literal combined equation (`exists_idealGas_literal_wallExt_entropyBalance_ne`).
   - *Formal repair*: [`TwoCompartment.lean`](Papers/arxiv_2302_09026/TwoCompartment.lean) (`toAffineIPHS_entropy_balance_raw`, `toAffineIPHS_entropy_balance_repaired`, `toAffineIPHS_hasDerivAt_S_repaired`, `toPortIPHS_entropy_balance`) restores $(T_2 - T_1)^2$ in $\sigma_{\mathrm{int}}$ and $f_{\mathrm{port}}^S = \frac{\lambda_e(u_0 - T_2)}{u_0}$.

3. **Section 3.4, two-compartment irreversible port constitutive coefficient (`PortMapIPHS_arxiv.tex:571`): $\gamma_{\mathrm{port}}(x) = \frac{\lambda}{T_2 u}$ printed in place of $\frac{\lambda_e}{T_2 u}$**
   - *Source discrepancy*: Line 571 prints $\gamma_{\mathrm{port}}(x) = \frac{\lambda}{T_2 u}$ using the internal wall coefficient $\lambda$ instead of the external wall coefficient $\lambda_e$, whereas the state, simplified input-map, output, and entropy-balance equations in lines 584–607 all use $\lambda_e$. Whenever $\lambda \neq \lambda_e$ and $u \neq T_2$, substituting $\lambda/(T_2 u)$ disagrees with both the two-compartment dynamics and the conjugate port output $y = \frac{\lambda_e}{u}(u - T_2)$.
   - *Counterexample*: [`TwoCompartment.lean`](Papers/arxiv_2302_09026/TwoCompartment.lean) (`exists_idealGas_sec34_gammaPort_condInt_ne`) exhibits a closed ideal gas with $\lambda = 1 \neq 2 = \lambda_e$, $T_0 = 1$, $c_1 = c_2 = 1$, $x = (0, 0)$, and $u = (2) \in \mathrm{posThermostatInputs}$ for which both the port-IPHS drift and conjugate output using $\lambda/(T_2 u)$ differ from the Section 2.2 drift and Section 3.4 output.
   - *Formal repair*: [`TwoCompartment.lean`](Papers/arxiv_2302_09026/TwoCompartment.lean) (`toPortIPHS`) defines $\gamma_{\mathrm{port}}(x, p, u) = \frac{\lambda_e}{u_0 p_1}$, matching the Section 2.2 affine-input drift (`toPortIPHS_drift_eq_toAffineIPHS_drift`), output (`toPortIPHS_output_apply`), and entropy balance (`toPortIPHS_entropy_balance`) for all $u \in \mathrm{posThermostatInputs}$.

## Source & Attribution

- **Title**: *Port maps of Irreversible Port Hamiltonian Systems*
- **Author(s)**: Bernhard Maschke, Jonas Kirchhoff
- **Copyright**: Copyright © 2023 Bernhard Maschke, Jonas Kirchhoff (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.09026 (`arXiv:2302.09026v1`, dated 2023-02-17; compiled source `PortMapIPHS_arxiv.tex`); arXiv math.DS (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, algebraic and thermodynamic balance derivations, environment-embedding restrictions, irreversible port-map factorizations, block-matrix representations, and two-compartment heat-conduction / closed ideal-gas examples in the compiled TeX source (`PortMapIPHS_arxiv.tex`, ending at `\end{document}`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms. Sections 1 (*Introduction*) and 4 (*Conclusion*) contain only prose overview and remarks.

The formalization builds directly on the shared finite-dimensional non-canonical Poisson and port-Hamiltonian operators in `Dynamics` (`Dynamics.noncanonicalBracket`, `Dynamics.IsSkewSymmetricOperatorField`, `Dynamics.IsPoissonOperatorField`, `Dynamics.extendedPortMatrix`, `Dynamics.interfacePortMatrix`, `Dynamics.losslessPortDrift`, `Dynamics.portOutput`, `Dynamics.extendedPortLinearMap`, `Dynamics.portBundleLinearMap`, `Dynamics.separableObservable`, `Dynamics.linearPortPotential`, `Dynamics.linearPortPotentialEquiv`, and `Dynamics.PortHamiltonian`). Three compiled formula/typographical discrepancies in `arXiv:2302.09026v1` are documented with compiling `TwoCompartmentIdealGas` counterexamples and formal repairs in `## Formalization Notes`.

## Module & Section Mapping

| Module | Paper Section / Content | Key Declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2302_09026/`](Papers/arxiv_2302_09026/) | Top-level export module | Re-exports all four submodules |
| [`Defs.lean`](Papers/arxiv_2302_09026/Defs.lean) | §2.1, §§3.2–3.3: operators, port maps & bundled structures | `iphsPoissonBracket`, `iphsInternalDrift`, `affineIPHSDrift`, `AffineIrreversiblePortHamiltonian`, `totalPortHamiltonian`, `totalPortEntropy`, `interfaceDrivingBracket`, `irreversiblePortInput`, `irreversiblePortOutput`, `portIPHSDrift`, `portIPHSOperatorMatrix`, `IrreversiblePortHamiltonianOn`, `IrreversiblePortHamiltonian` |
| [`PortMaps.lean`](Papers/arxiv_2302_09026/PortMaps.lean) | §2.1 (affine balances, Second Law) & §3.1 (reversible port maps) | `iphsPoissonBracket_swap`, `AffineIrreversiblePortHamiltonian.hasDerivAt_energy_balance`, `not_exists_impedance_passive_of_dotProduct_W_pos`, `AffineIrreversiblePortHamiltonian.hasDerivAt_entropy_balance`, `internalEntropyProd_eq_zero_iff`, `extendedReversibleDrift_linearPortPotential`, `reversiblePortHamiltonian_bundle_eq`, `reversiblePortHamiltonian_energy_balance` |
| [`IrreversibleInterface.lean`](Papers/arxiv_2302_09026/IrreversibleInterface.lean) | §§3.2–3.3: $(n + m)$-dim embedding, matrix form, balances & witness | `splitStateEnv_iphsInternalDrift_interface`, `hasDerivAt_totalPortHamiltonian_eq_zero`, `hasDerivAt_totalPortEntropy_eq_portEntropyProduction`, `irreversiblePortMap_eq_smul_portBundle`, `exists_irreversiblePortMap_nonAffine_and_inputDependentOutput`, `IrreversiblePortHamiltonianOn.operatorMatrix_skew`, `IrreversiblePortHamiltonianOn.hasDerivAt_energy_balance`, `IrreversiblePortHamiltonianOn.hasDerivAt_entropy_balance`, `totalEntropyProd_eq_zero_iff`, `canonicalIrreversiblePortHamiltonian` |
| [`TwoCompartment.lean`](Papers/arxiv_2302_09026/TwoCompartment.lean) | §§2.2, 3.4: two-compartment conduction, ideal gas & formalization notes witnesses | `twoCompartmentJ`, `twoCompartmentPortMatrix`, `TwoCompartmentConduction`, `TwoCompartmentIdealGas`, `posThermostatInputs`, `toAffineIPHS`, `toPortIPHS`, `toPortIPHS_drift_eq_toAffineIPHS_drift`, `toAffineIPHS_entropy_balance_repaired`, `toPortIPHS_entropyProd_eq_zero_iff`, `exists_idealGas_pos_entropyProd`, `exists_idealGas_equilibrium`, formalization notes counterexamples |
