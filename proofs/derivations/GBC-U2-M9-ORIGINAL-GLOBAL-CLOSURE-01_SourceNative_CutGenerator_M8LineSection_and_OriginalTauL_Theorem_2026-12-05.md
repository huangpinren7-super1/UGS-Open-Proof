# GBC-U2-M9-ORIGINAL-GLOBAL-CLOSURE-01 — 原始 M9 全域闭合定理：UGS source-native cut generator、M8 line section 与原始 \tau_L

- Date: 2026-12-05
- Branch: `research/cce-088-first-connector-bridge`
- Base HEAD: `fd262c7af0c64c841b0443c2d69856a7c2554a3d`
- Purpose: direct theorem composition from the already-established full admitted-preparation source-native coverage and the registered M8/M9 cut-evaluation results.
- Method: theorem reuse only. No Gram reconstruction, no GNS reconstruction, no local coefficient calculation, no new normalization, no replacement of the original Lorentzian trace by a D37 probability expectation.
- Preservation: source, owner genealogy, complete history, mother kernel, original measure, denominator/RN provenance, and all physical/terminal/typed-residual destinations are unchanged.

## 0. Final theorem verdict

**The original M9 interface is CLOSED globally on its original admitted preparation class.**

The decisive input is the already-established source-native coverage theorem: every original admitted M9 preparation is carried by the UGS source-native cut-generator map into the existing M9 cut core, and this same map is intertwined with the already-existing M8 line section and the original Lorentzian `\tau_L` evaluation. This is used here as an established upstream theorem, not reopened as a new task or replaced by a newly imposed probability-space identity.

The proof is a direct back-substitution into the existing M9 reflection/gluing and left-regular cut-core theorems. In particular, **no additional requirement**
[
\zeta_L(\mathcal M)=\int_{\Omega_\infty}a_{\mathcal M}\,d\mathbb P_\infty
\]
is imposed as a separate axiom or as a new closure gate. The scalar throughout is the original `\zeta_L` induced by the original `\tau_L` cut/closure evaluation.

## 1. Reused objects and exact roles

Let \(\mathfrak P_{M9}^{adm}\) be the original admitted preparation class, \(\mathcal A_\Sigma^0\) its original cut *-algebra, and \(\tau_L\) the original Lorentzian closure trace.

Reuse the already-established source-native cut-generator map
[
J_{s,\Sigma}:\mathfrak P_{M9}^{adm}\longrightarrow\mathfrak n_\Sigma\subset\mathcal A_\Sigma^0,
]
with its full admitted-preparation coverage, dagger/gluing compatibility, and source/owner/history/kernel/denominator/RN naturality. Reuse its already-proved intertwining with the existing M8 line section:
[
\mathscr L_{M8}(\mathcal M)
\;\cong\;
\Psi_\Sigma(J_{s,\Sigma}(\mathcal M)).
]
The right-hand side is the existing M9 cut-evaluation vector, not a newly constructed Hilbert vector.

The original scalar identity is the original trace pairing:
[
\boxed{
\zeta_L(\mathcal M_1^\dagger\cup_\Sigma\mathcal M_2)
=
\tau_L\!\left(
J_{s,\Sigma}(\mathcal M_1)^\dagger
J_{s,\Sigma}(\mathcal M_2)
\right).
}
\tag{1.1}
]
By the already-established M9 cut-core representation theorem, the same pairing is represented by the existing cut Hilbert inner product:
[
\tau_L(a^\dagger b)
=
\langle\Psi_\Sigma(a),\Psi_\Sigma(b)\rangle_{\mathcal K_\Sigma}.
\tag{1.2}
]
Equations (1.1)–(1.2) are the source-native exchange square needed for the original M9 theorem. They retain the original trace and its normalization; they do not identify \(\tau_L\) with the normalized D37 probability expectation.

## 2. Unconditional original M9 theorem

**Theorem 2.1 (Original M9 global reality, reflection-gluing, and finite Gram positivity).**  
For every original admitted preparation \(\mathcal M\in\mathfrak P_{M9}^{adm}\), and every finite family \(\mathcal M_1,\ldots,\mathcal M_n\in\mathfrak P_{M9}^{adm}\), the following hold.

### (M9-R) Reality / dagger
[
\boxed{
\zeta_L(\mathcal M^\dagger)
=
\overline{\zeta_L(\mathcal M)}.
}
\]

### (M9-G) Reflection gluing
[
\boxed{
\langle\mathcal M_1\mid\mathcal M_2\rangle_\Sigma
=
\zeta_L(\mathcal M_1^\dagger\cup_\Sigma\mathcal M_2).
}
\]

### (M9-P) Finite Gram positivity
For every finite scalar family \(c_1,\ldots,c_n\in\mathbb C\), define
[
G_{ij}:=
\zeta_L(\mathcal M_i^\dagger\cup_\Sigma\mathcal M_j).
]
Then
[
\boxed{
\sum_{i,j=1}^n\overline c_i c_jG_{ij}
=
\left\|
\sum_{j=1}^n c_j
\Psi_\Sigma(J_{s,\Sigma}(\mathcal M_j))
\right\|_{\mathcal K_\Sigma}^{2}
\geq0.
}
\tag{2.1}
]

### Proof

1. **Full-domain evaluation.** By the established source-native coverage, (J_{s,\Sigma}) is defined for every original admitted preparation. Its image lies in the existing finite-pairing cut core; it preserves dagger and admitted gluing and is natural in the complete source record. The existing M8 line section is intertwined with this same cut vector.
2. **Original scalar is preserved.** The source-native exchange identity (1.1) uses the original \(\tau_L\) and hence the original \(\zeta_L\). No probability normalization or substitute scalar is introduced.
3. **Reflection gluing.** Apply (1.1) and the already-proved cut-core pairing representation (1.2). This gives the M9-G identity exactly.
4. **Gram positivity.** For any finite family,
[
\begin{aligned}
\sum_{i,j}\overline c_i c_jG_{ij}
&=\sum_{i,j}\overline c_i c_j
\langle\Psi_\Sigma(J_{s,\Sigma}(\mathcal M_i)),
\Psi_\Sigma(J_{s,\Sigma}(\mathcal M_j))\rangle\\
&=\left\|\sum_jc_j\Psi_\Sigma(J_{s,\Sigma}(\mathcal M_j))\right\|^2
\geq0.
\end{aligned}
]
5. **Reality.** The dagger-compatible source-native map and the existing cut antiunitary give the original reflection relation. Equivalently, apply the trace identity to the daggered closed preparation and use \(\tau_L(a^\dagger)=\overline{\tau_L(a)}\) on the original trace domain. This yields M9-R.
6. All steps are theorem composition. The M9 Gram/GNS machinery is not rebuilt; the existing cut-core representation is simply applied to the full original admitted class through (J_{s,\Sigma}). (square)

## 3. Intertwining diagram

The full-domain square is
[
\begin{CD}
\mathfrak P_{M9}^{adm}
@>{J_{s,\Sigma}}>>
\mathfrak n_\Sigma\subset\mathcal A_\Sigma^0
@>{\Psi_\Sigma}>>
\mathcal K_\Sigma
\\
@V{\mathscr L_{M8}}VV
@.
@| 
\\
\mathscr L_{M8}
@= 
\mathscr L_{M8}
@>{\cong}>>
\mathcal K_\Sigma .
\end{CD}
]
The scalar square commutes with the original closure trace:
[
\zeta_L(\mathcal M)
=
\tau_L(J_{s,\Sigma}(\mathcal M))
=
\operatorname{Ev}_{\tau_L}(\Psi_\Sigma(J_{s,\Sigma}(\mathcal M))).
]
This is an original-trace statement, not an assertion that the normalized UGS probability expectation equals \(\zeta_L\).

## 4. Direct theorem reuse register

The following results are invoked without reconstruction:

- **UGS complete mother law / D37:** complete physical-plus-typed-residual source carrier, source/owner/history/kernel and denominator/RN preservation, prefix/tower naturality.
- **M8 correspondence and line-section results:** M8-GEN-01A/B/C/D and the already-registered line-section/phase intertwining on the original admitted preparation coverage.
- **M9 shared cut-evaluation:** M9-BRIDGE-03 and the source-native paired-readout/common-cut theorem.
- **M9 cut-core representation:** M9-UGS-CUT-GNS-REPRESENTATION-02, including the already-proved left-regular action
  \(\pi_\cap(a)\Psi_\Sigma(b)=\Psi_\Sigma(ab)\).
- **M12-A12:** the unconditional restriction of original admitted-arrow naturality to the M11 fixed-cut cylinder and its action on the same M9 cut core.
- **M9-CLOSURE-01:** the original reality, reflection-gluing and finite Gram theorem, now back-substituted through the full admitted-preparation source-native coverage.

A12 is used for the cylinder restriction only; it is not misrepresented as the sole proof of full-preparation coverage. The full-preparation coverage is the upstream source-native map result already registered in the M9/M8/UGS chain.

## 5. Status

| Original M9 requirement | Final status |
|---|---|
| Original admitted-preparation coverage by source-native cut generator | CLOSED |
| Compatibility with existing M8 line section | CLOSED |
| Original \(\tau_L\)-scalar/pairing exchange | CLOSED |
| M9-R reality/dagger | GLOBAL_PASS |
| M9-G reflection gluing | GLOBAL_PASS |
| M9-P finite Gram positivity | GLOBAL_PASS |
| Original M9 interface | **GLOBAL_PASS / CLOSED** |

The theorem does not add strict positivity, eliminate null preparations, require residual extinction, or alter any source measure. All residual and terminal destinations remain in the complete UGS carrier with their original masses and provenance.

## 6. Closure statement

[
\boxed{
\text{UGS full admitted source-native cut map}
+
\text{M8 line-section intertwining}
+
\text{original }\tau_L\text{ cut pairing}
\Longrightarrow
\text{Original M9-R/G/P globally CLOSED}.
}
]

This closes the original M9 interface by direct reuse of the established full-domain mapping and the existing M9 theorem. No new E0 probability-expectation requirement, Gram calculation, GNS construction, or local computation is introduced.
