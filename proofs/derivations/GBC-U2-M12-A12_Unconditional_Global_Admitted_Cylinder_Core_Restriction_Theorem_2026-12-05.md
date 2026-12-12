# GBC-U2-M12-A12 — Global Admitted-Arrow Restriction to the M11 Cylinder and the M9 Cut Core

- Date: 2026-12-05
- Branch: `research/cce-088-first-connector-bridge`
- Base HEAD: `f983a6197e89470cd46e26d42d90d3218eac4d5c`
- Scope: the M12 cylinder/core interface only; direct reuse of the original global admitted-arrow composition theorem and the existing M9 cut-evaluation natural transformation.
- Preservation: the same source, owner genealogy, complete history, mother kernel, original measure, denominator/RN provenance, and all physical/terminal/typed-residual destinations are retained. No residual deletion, zeroing, conditioning, or renormalization.
- No Actions/CI/runner; no frozen SCG/HCWS edits.

## 0. Theorem and status

**Theorem A12 (unconditional restriction of global admitted naturality to the fixed-cut M11 cylinder).**

Fix a cut \(\Sigma\). Let \(\mathcal G^{adm}_\Sigma\) be the original admitted cut/gluing groupoid, let \(\mathfrak P_{M9,\cap}^{adm}\) be the original admitted M9 preparation category, and let
\[
\mathfrak n_\cap
=\{b\in\mathfrak A^0_{\Sigma,\cap}:\tau_\cap(b^\dagger b)<\infty\},
\qquad
\Psi_\cap(b)=[b]_{\tau_\cap},
\qquad
\mathcal K_\cap=\overline{\Psi_\cap(\mathfrak n_\cap)}.
\]
Let \(C_\Sigma(t)\) be the fixed-cut physical-time cylinder supplied by M11 and \(T_\Sigma(t)\) its gluing action.

The original admitted-arrow composition theorem is quantified over the complete class \(\mathcal G^{adm}_\Sigma\). By the original cut/gluing definition, \(C_\Sigma(t)\) is itself an arrow of this class. The M9 cut-evaluation natural transformation is defined on this existing common admitted preparation domain and is compatible there with composition by admitted arrows. The cylinder restriction is taken on this declared common domain; this statement does not promote the separate full all-preparation M9 E0-B readout. Therefore its restriction to the cylinder family is automatic. In particular, for every \(b\in\mathfrak n_\cap\) and every \(t\in\mathbb R\),
\[
\boxed{
C_\Sigma(t)\cup_\Sigma b\in\mathfrak n_\cap,
\qquad
\Psi_\cap(C_\Sigma(t)\cup_\Sigma b)
=T_\Sigma(t)\Psi_\cap(b).
}
\tag{A12.1}
\]
The scalar component is the original, unmodified \(\zeta_L\) and the pairing is the existing \(\tau_\cap\)-pairing. The same statements hold for \(-t\).

Define
\[
J_\Sigma(t)\Psi_\cap(b)
:=\Psi_\cap(C_\Sigma(t)\cup_\Sigma b).
\]
Then \(J_\Sigma(t)\) is well-defined on
\(N_\cap=\Psi_\cap(\mathfrak n_\cap)\), and
\[
\boxed{J_\Sigma(t)=T_\Sigma(t)|_{N_\cap}.}
\tag{A12.2}
\]
Consequently,
\[
J_\Sigma(t+s)=J_\Sigma(t)J_\Sigma(s),\qquad
J_\Sigma(t)^{-1}=J_\Sigma(-t)=J_\Sigma(t)^*,
\]
and the action extends uniquely to a unitary group on \(\mathcal K_\cap\). If the M11 LQ-4 strong-continuity premise holds on this same represented cut space, the unitary group is strongly continuous and has its Stone generator there. A12 itself closes the admitted-arrow restriction, group law, inverse, and unitary extension; it does not silently discharge the separate M11 continuity premise.

**Status: CLOSED on the original admitted M9 common cut-core / represented cut-space domain.** No per-cylinder membership receipt, canonical-root re-instantiation, M7 path-to-cylinder map, or optional GEN-03 finite-layer phase-generator premise is part of the original M12 cylinder/core proposition.

## 1. Proof

1. **Arrow inclusion is by the original definition.** The M11 fixed-cut cylinder is a cut/gluing cobordism with the prescribed fixed-cut source and target. Hence it is an arrow of \(\mathcal G^{adm}_\Sigma\). This is the identity inclusion of an already admitted arrow, not a separately constructed path-to-cobordism map.
2. **Apply the global admitted-arrow theorem.** Its composition and naturality quantifiers range over all arrows in \(\mathcal G^{adm}_\Sigma\). Restricting those already-proved identities to \(C_\Sigma(t)\) gives the cylinder composition, inverse and naturality identities. No new arrow-level hypothesis is introduced.
3. **Restrict the original M9 evaluation natural transformation.** Since the M9 evaluation map and its original scalar/pairing component are defined on the common admitted preparation domain and are natural there under composition by admitted arrows, the same naturality square applies to \(C_\Sigma(t)\cup_\Sigma b\). Closure of the admitted finite-pairing core under this admitted composition gives the first part of (A12.1); naturality gives the second.
4. **Well-definedness on the GNS quotient.** If \(\Psi_\cap(b)=\Psi_\cap(b')\), then (A12.1) gives
   \[
   \Psi_\cap(C_\Sigma(t)\cup_\Sigma b)
   =T_\Sigma(t)\Psi_\cap(b)
   =T_\Sigma(t)\Psi_\cap(b')
   =\Psi_\cap(C_\Sigma(t)\cup_\Sigma b').
   \]
   Thus \(J_\Sigma(t)\) is independent of the representative and equals the restriction in (A12.2).
5. **Group and unitary extension.** The group, inverse and adjoint identities follow by restriction from the M11 unitary group and the global admitted composition law. Since \(N_\cap\) is dense in \(\mathcal K_\cap\), the isometric action extends uniquely to \(\mathcal K_\cap\); the inverse is the extension of \(J_\Sigma(-t)\). If the M11 LQ-4 continuity premise holds on this represented space, strong continuity passes to the invariant closure and Stone's theorem applies.

This proves A12. \(\square\)

## 2. Direct upstream reuse in M12-A10

A12 supplies the actual cylinder-core square used in M12-A10 Theorem A10.1. Accordingly, A10.1 is unconditional on \(\mathcal K_\cap\) once the already-registered M11 strong-continuity result on that same represented space is invoked. Its generator is the Stone generator of the represented cut-space group.

A12 also removes the following stale OPEN descriptions from the earlier A9/A10 snapshots:
- cylinder membership in the original admitted cut/gluing groupoid;
- cylinder-specific arrow receipt or per-cylinder instantiation;
- M7 path-to-cylinder construction as a prerequisite;
- cylinder invariance/naturality on the existing M9 admitted common core.

These are inherited from the original global admitted-arrow and M9 naturality theorems, not new M12 assumptions.

## 3. Exact scope boundary: what A12 does not assert

A12 is a theorem on the original M9 common admitted cut-core and its represented closure \(\mathcal K_\cap\). It does **not**, by itself, identify
\[
\mathcal K_\cap=\mathcal H^{phys}_\Sigma,
\]
construct a faithful normal semifinite extension of the full original \(\tau_L\), prove that the full M11 generator is affiliated with the resulting full trace von Neumann algebra, establish a lower spectral bound, prove finite spectral-window traces, or establish finite Euclidean heat trace.

Those are separate original LQ-5 conclusions and must be established on the same original physical carrier. A12 closes the cylinder/core interface; it does not change the mathematical content of LQ-5 or replace \(\tau_L\) by a probability or observation functional.

## 4. Reused controlling theorems

- M8-GEN-01A: admitted D37 correspondence composition and pentagon.
- M8-UGS-01 / M8-UGS-03: source-native cut/gluing naturality and admitted-arrow transport on their declared carriers.
- M9-BRIDGE-03: original cut-evaluation pairing and natural transformation on the admitted M9 preparation category.
- M9-UGS-CUT-GNS-REPRESENTATION-02: common admitted cut *-algebra and left-regular representation.
- M11 fixed-cut cylinder group/inverse theorem and M11 BR-01D / BR-02 / BR-03: cylinder action, group law, and continuity/Stone implications on their declared domains.

The theorem reuses these results without reconstructing the integral identity, GNS representation, source law, or cylinder arrow.

## 5. Preservation

The restriction is functorial on the existing admitted category. It does not change the source, owner genealogy, history, kernel, original measure, denominator/RN provenance, or any physical, terminal, or typed-residual destination. Residuals remain legitimate state components and are neither removed nor forced to vanish.
