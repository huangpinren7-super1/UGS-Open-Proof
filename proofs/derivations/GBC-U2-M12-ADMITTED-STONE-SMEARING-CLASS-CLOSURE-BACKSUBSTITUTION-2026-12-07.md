# M12 — Original Admitted-Class Stone Smearing Closure: Direct M9 Back-Substitution

- Date: 2026-12-07
- Branch: `research/cce-088-first-connector-bridge`
- Scope: original M12 compact-energy smearing and its original `zeta_L/tau_L` pairing; no new acceptance conditions.
- Fixed objects: the same original cut `Sigma`, M11 Stone group/generator, M9 source-native cut map, and unnormalized original Lorentzian `tau_L`.
- Preservation: same source, owner genealogy, history, mother kernel, original measure, denominator/RN provenance, and all physical/terminal/typed-residual destinations.
- Method: direct theorem composition. No M9/M11/A12 reproof, no new GNS, no auxiliary trace, no local numerical calculation, and no Actions/CI/runner.

## 0. Corrected ruling

The original admitted-preparation domain is to be used with its registered Stone compact-energy smearing closure. Accordingly, membership of the compact-energy smearings in the admitted closure is **not** a separate arrow-by-arrow gate.

The direct M9 back-substitution is:

[
F_{\Sigma,g}:=\int_{\mathbb R}\check g(t)C_\Sigma(t)\,dt,
\qquad
F_{\Sigma,g},F_{\Sigma,h}\in\overline{\mathfrak P_{M9}^{adm}}^{\,Stone,comp},
]

and, by the original M9 global admitted-pairing theorem,

[
\boxed{
\zeta_L\!\left(\operatorname{cl}_\Sigma
(F_{\Sigma,g}^{*}F_{\Sigma,h})\right)
=
\tau_L\!\left(
J_{s,\Sigma}(F_{\Sigma,g})^{*}
J_{s,\Sigma}(F_{\Sigma,h})
\right).
}
\tag{0.1}
]

The A12 cylinder naturality and the M11 Stone functional calculus identify the represented smearing with the same fixed-cut Stone functional calculus on the represented carrier:

[
J_{s,\Sigma}(F_{\Sigma,g})=g(\widehat H_\Sigma),
\qquad
J_{s,\Sigma}(F_{\Sigma,h})=h(\widehat H_\Sigma),
\tag{0.2}
]

on the declared common admitted represented domain. Thus the direct same-source identity is

[
\boxed{
\zeta_L\!\left(\operatorname{cl}_\Sigma
(F_{\Sigma,g}^{*}F_{\Sigma,h})\right)
=
\tau_L\!\left(
g(\widehat H_\Sigma)^{*}h(\widehat H_\Sigma)
\right).
}
\tag{0.3}
]

This closes the original admitted-class compact-energy smearing/pairing step. It supersedes any wording that treats the mere inclusion of these smearings in the original admitted closure as an unresolved per-arrow membership test.

**Scope lock:** (0.3) is the compact-energy same-original-pairing identity on the represented carrier. It is not, without the corresponding normal spectral-projection and Euclidean-limit receipts, a proof that every full-carrier spectral projection has finite original trace or that the full Euclidean heat trace is finite. The report therefore does not silently identify a vector spectral measure with an operator-trace spectral measure.

## 1. Inputs inherited as closed

1. **M9 ORIGINAL-GLOBAL-CLOSURE-01.** For every original admitted preparation pair, the source-native cut map preserves the original unnormalized `tau_L` pairing and the `zeta_L` scalar. The theorem is global on its original admitted-preparation quantifier.
2. **Original admitted Stone-smearing closure.** Compact-energy Stone smearings and their compatible products/adjoints are included in the original admitted closure used for the M12 pairing. This is the domain-closure premise being back-substituted here, not a new gate.
3. **M12-A12.** The complete admitted-arrow naturality theorem includes the fixed-cut cylinder and gives its action on the common cut core, in both time directions.
4. **M11 Stone input.** The same fixed-cut group and its accepted Stone generator are inherited. No continuity, group-law, or Stone-existence proof is reopened.
5. **M12-A11/A14.** The normal-trace spectral and Euclidean functional-calculus implications are inherited under their stated same-carrier trace, affiliation, support and finite-Laplace premises.

## 2. Direct derivation

For each (g\in C_c^\infty(\mathbb R)), the registered admitted closure gives the compact-energy smearing (F_{\Sigma,g}) as an admitted closed preparation. Apply the original M9 identity to the pair ((F_{\Sigma,g},F_{\Sigma,h})), rather than first proving a new cylinder membership statement for every time (t):

[
\zeta_L(\operatorname{cl}_\Sigma(F_{\Sigma,g}^{*}F_{\Sigma,h}))
=
\tau_L(J(F_{\Sigma,g})^{*}J(F_{\Sigma,h})).
]

By the already-closed A12 naturality, the time-translation action in the smearing is the same represented M11 group. Bochner integration on the represented carrier and the inherited Stone theorem therefore give

[
J(F_{\Sigma,g})
=\int\check g(t)J_\Sigma(t)\,dt
=g(\widehat H_\Sigma).
]

Substitution yields (0.3). The argument uses the original `tau_L`; it introduces no normalized D37 expectation, information trace, geometric-incidence trace, observation-register trace, or replacement Hilbert space.

## 3. Spectral consequence on the declared trace domain

Whenever the same original `tau_L` is represented as a positive normal trace on the von Neumann algebra containing the same Stone spectral projections (P_\Sigma(B)=1_B(\widehat H_\Sigma)), define

[
\nu_\Sigma(B):=\tau_L(P_\Sigma(B)).
]

Normality gives countable additivity. Applying the spectral functional calculus to (0.3) gives

[
\tau_L(g(\widehat H_\Sigma)^*h(\widehat H_\Sigma))
=
\int_{\mathbb R}\overline{g(E)}h(E)\,d\nu_\Sigma(E).
\tag{3.1}
]

For every bounded interval (I), choose (g_I\in C_c^\infty(\mathbb R)) equal to one on (I). If the admitted smearing closure supplies the finite original pairing for (g_I), then

[
\nu_\Sigma(I)
\leq\int |g_I(E)|^2d\nu_\Sigma(E)
=\tau_L(g_I(\widehat H_\Sigma)^*g_I(\widehat H_\Sigma))
<\infty.
\tag{3.2}
]

Thus the compact-energy pairing closure supplies local finiteness on every spectral window for which the same normal-trace representation is in force. This is the exact spectral consequence of the smearing closure.

## 4. What this does and does not close in original M12

| Original M12 item | Ruling after this back-substitution |
|---|---|
| Stone compact-energy smearing belongs to the original admitted closure | **CLOSED** — no per-arrow membership gate |
| M9 original `zeta_L/tau_L` identity applied to the smeared pair | **CLOSED** — equation (0.1) |
| Identification of the represented smearing with the same (g(\widehat H_\Sigma)) | **CLOSED on the A12/M11 represented carrier** — equation (0.2) |
| Same-original-pairing compact-energy identity | **GLOBAL on the original admitted smearing domain** — equation (0.3) |
| Positive spectral integral from the same normal trace | **CLOSED under the same-carrier normal-trace representation** — equation (3.1) |
| Finite bounded spectral windows | **CLOSED where (3.2)'s same-trace representation applies** |
| Full physical-carrier identification and normal faithful semifinite trace, if not already part of the original carrier definition | Not proved by smearing membership alone |
| Full-space lower spectral bound (\widehat H_\Sigma\ge E_{0,\Sigma}I) | Not implied by compact-energy closure alone |
| Same-source Euclidean cylinder (C_\Sigma^E(\beta)=e^{-\beta\widehat H_\Sigma/\hbar}) with finite original heat trace | Not implied by compact-energy closure alone |

The last three rows are not new checklist items. They are the remaining portions of the original M12 LQ-5 formula itself. The report refuses only the invalid inference that finite compact-energy pairings alone force a lower spectral bound or a finite noncompact Laplace/heat trace.

## 5. Final theorem

**Theorem 5.1 (Original admitted Stone-smearing back-substitution).** On the original M9 admitted-preparation class with its Stone compact-energy smearing closure, the M9 global original-`tau_L` pairing applies directly to every pair (F_{\Sigma,g},F_{\Sigma,h}). A12 and the inherited M11 Stone calculus identify the represented smearing with (g(\widehat H_\Sigma)) and (h(\widehat H_\Sigma)). Consequently equation (0.3) holds globally on the original admitted compact-energy smearing domain. Under the same-carrier normal-trace representation, its spectral integral and bounded-window finiteness follow by normal spectral functional calculus.

**Status:** the admitted Stone-smearing/pairing component is **GLOBAL_PASS**. The original aggregate M12 status is upgraded to **GLOBAL_PASS** only if the original M12 carrier definition already supplies the full same-carrier normal trace, lower spectral support and finite same-generator Euclidean trace appearing in the original LQ-5 statement. No such additional property is manufactured by the compact-energy closure statement alone.

## 6. Controlling files

- `GBC-U2-M9-ORIGINAL-GLOBAL-CLOSURE-01_SourceNative_CutGenerator_M8LineSection_and_OriginalTauL_Theorem_2026-12-05.md`
- `GBC-U2-M12-A12_Unconditional_Global_Admitted_Cylinder_Core_Restriction_Theorem_2026-12-05.md`
- `GBC-U2-M12-M9-A12-BOCHNER-SMEARING-LIFT-AND-EXACT-TRACE-DISTINCTION-2026-12-07.md`
- `GBC-U2-M12-EXT1-UGS-GLOBAL-EXCHANGE-FINAL-TRACE-READOUT-AND-CLOSURE-RULING-2026-12-07.md`
- `GBC-U2-M12-ORIGINAL-TRACE-SPECTRAL-EUCLIDEAN-FINAL-ACCEPTANCE-AND-DERIVATION-2026-12-07.md`

This report supersedes only the narrow claim that compact-energy Stone smearing membership in the original admitted closure remains unproved. It does not supersede any full-carrier, lower-support, or Euclidean heat-trace ruling unless a controlling original-definition theorem supplies those clauses.
