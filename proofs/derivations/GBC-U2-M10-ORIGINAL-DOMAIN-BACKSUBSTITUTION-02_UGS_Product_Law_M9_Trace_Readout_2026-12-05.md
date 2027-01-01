# GBC-U2-M10-ORIGINAL-DOMAIN-BACKSUBSTITUTION-02 — UGS Product Law + M9 Cut Readout Reuse

- Date: 2026-12-05
- Branch: `research/cce-088-first-connector-bridge`
- Base HEAD: `3b94680ee118c5b7a7f69da98d72ac7c380f40e6`
- Scope: exact original M10 domain only: admitted independent literal disjoint cobordisms with disjoint boundary/source systems, no shared dynamical variables, no cross-component interaction, and finite closed-pairing amplitudes.
- Method: reuse UGS Global Evolution Law / D37, M8 correspondence and tensor theorems, M9 common-domain cut-GNS / E0 pairing, and M10 trace multiplicativity + empty-unit theorem. No numerical or concrete component instantiation.
- Constraints: no Actions/CI/runner; no SCG/HCWS edits; no source/owner/history/kernel/denominator/RN/residual changes.

---

## 0. Ruling

**M10 ORIGINAL ADMITTED DOMAIN: CLOSED.**

This is the original M10 theorem, not an enlargement of it. The closure statement is:

[
\boxed{
\zeta_L(\mathcal M\sqcup\mathcal N)
=\zeta_L(\mathcal M)\,\zeta_L(\mathcal N),
\qquad
\zeta_L(\varnothing)=1
}
]

for every pair of admitted independent literal disjoint cobordisms in the original finite closed-pairing domain.

No claim is made for connected cobordisms with disconnected boundary, correlated/ensemble-averaged components, non-admitted source families, or arbitrary non-finite/non-trace-class closures. No global M9 E0-B extension beyond the M10 domain is claimed.

The two upstream gates are reused at their exact relevant scopes:
- M10 Gate A: UGS endogenous product realization, derived from the admitted independence/no-cross-interaction clauses and the complete UGS component kernel.
- M9 Gate B: original Lorentzian closure trace / cut-amplitude pairing on the admitted finite-pairing cut core. The full all-preparation M9 trace-density/readout problem is not an M10 premise and is not promoted here.

## 1. Controlling original definitions and reusable theorems

1. `GBC-U2-M10_Disjoint_Union_Amplitude_Factorization_2026-11-29.md`: original M10 quantifier and conclusions; literal disjoint union of independent admitted cobordisms; finite closed-pairing domain; excludes connected-boundary, correlated, and arbitrary non-trace-class claims.
2. `UGS_Global_Evolution_Law_and_TPR-001_Closure_Theorem_2026-12-03.md` and `UGS-001D37_Global_Endogenous_Self_Recursive_Closure_Theorem_2026-11-28.md`: one complete source-native Borel recursion, complete physical-plus-typed-residual state, source/owner/history/kernel/denominator/RN preservation, prefix-consistent finite laws and unique countable path law on the admitted PSC/D37 carrier.
3. `GBC-U2-M8-GEN-01A_D37_Kernel_Correspondence_Functor_and_Pentagon_Theorem_2026-12-03.md`, M8-UGS-08 and M8-GEN-01B/01D: component correspondence composition, path-spin tensor factor, canonical cut/unitary naturality and amplitude composition on their admitted domains.
4. `GBC-U2-M9-BRIDGE-03_UGS_TwoSided_CutEvaluation_NaturalTransformation_2026-12-04.md` and `GBC-U2-M9-UGS-CUT-GNS-REPRESENTATION-02_M1-M9_Backward_Chain_Conversion_and_UGS_Left_Regular_Representation_2026-12-05.md`: original Lorentzian cut pairing and unital left-regular *-representation on the common admitted *-domain; finite-pairing vectors and E0/B1/B2/B3 identity.
5. `GBC-U2-M9-E0B-TRACE-DENSITY-01_Original_Lorentzian_Trace_to_UGS_D37_Density_Bridge_2026-12-04.md`: identifies the original scalar as the unnormalized Lorentzian closure trace and states its precise scope distinction from D37 probability expectation.
6. M10 §§1–6 and §8: Gaussian/Fock tensor factorization, product GNS/null quotient, disjoint-union operator tensor assignment, trace multiplicativity, empty unit, and componentwise M6–M9 compatibility.

These inputs are used without expanding their quantifiers.

## 2. Gate A — endogenous UGS product realization on the original independent pair

Let the two admitted component carriers be the complete augmented standard-Borel UGS states
[
(S_A,\nu_A,K_A),\qquad(S_B,\nu_B,K_B).
]
Each state includes its own source identity, owner genealogy, history, geometry, pointer/segment/root, physical and typed-residual destinations, conditional kernel, original denominator and RN cocycle.

The original M10 independence clauses say that the two source systems are disjoint, have no shared dynamical/source variables, and have no cross-component interaction. Thus the independent pair has the product source law and componentwise continuation:
[
\nu_{A\sqcup B}=\nu_A\otimes\nu_B,
\qquad
K_{A\sqcup B}((x_A,x_B),\cdot)
=K_A(x_A,\cdot)\otimes K_B(x_B,\cdot).
\tag{2.1}
]
This is not inferred from a tagged coproduct. It follows from the stated independence of the two source systems and the absence of a cross-interaction term in the transition rule. A tagged coproduct alone would only retain labels and would not prove (2.1).

For every finite cylinder (C_A\times C_B), induction on the recursion depth gives
[
\mathbb P^{A\sqcup B}_n(C_A\times C_B)
=\mathbb P^A_n(C_A)\,\mathbb P^B_n(C_B).
\tag{2.2}
]
The induction uses the product initial law and (2.1); the transition integral separates by Tonelli/Fubini for nonnegative cylinder indicators. The finite laws are prefix-consistent by the inherited D37 theorem. Uniqueness of the countable path extension therefore yields
[
\boxed{\mathbb P^{A\sqcup B}_\infty
=\mathbb P^A_\infty\otimes\mathbb P^B_\infty.}
\tag{2.3}
]

Because each factor is the complete augmented state, (2.1)–(2.3) preserve the two component source identities and their own owner/history/kernel/denominator/RN provenance. Physical and typed-residual destinations remain in their original component fibres under the product kernel. No residual is removed, zeroed, or renormalized; (D_A,D_B) remain distinct component data.

The source-product map and canonical boundary product are natural for the literal disjoint union:
[
\mathcal P_{A\sqcup B}=\mathcal P_A\times\mathcal P_B,
\qquad
\Omega_{A\sqcup B}=\Omega_A\oplus\Omega_B.
\tag{2.4}
]
Disjoint canonical coordinates imply vanishing cross Poisson brackets. The already-admitted Gaussian/Fock construction then gives
[
\mathcal H_{A\sqcup B}
\cong\mathcal H_A\widehat\otimes\mathcal H_B,
\qquad
\Gamma_s(K_A\oplus K_B)
\cong\Gamma_s(K_A)\widehat\otimes\Gamma_s(K_B).
\tag{2.5}
]
The M8 correspondence associator/pentagon and component cut unitaries act factorwise, so their tensor product is the disjoint-union transport. Hence the operator assignment commutes with the canonical product map:
[
\boxed{
\widehat a_{\mathcal M\sqcup\mathcal N}
=\widehat a_{\mathcal M}\otimes\widehat a_{\mathcal N}.
}
\tag{2.6}
]
This is the Gate-A exchange diagram: source recursion, canonical data, Hilbert/Fock assignment, M8 correspondence transport and operator assignment all commute on the original independent admitted pair.

## 3. Gate B — M9 original Lorentzian trace/readout on the M10 domain

The original scalar is the unnormalized Lorentzian closure trace:
[
\zeta_L(\mathcal M)
=\tau_L(\widehat a_{\mathcal M})
=\operatorname{Tr}_{\mathcal H_A}(\widehat a_{\mathcal M}),
\tag{3.1}
]
and similarly for ℕ. This is the original M9/M10 scalar semantics, not a D37 probability expectation.

On the M10 admitted finite closed-pairing domain, the M9 common-domain cut-evaluation theorem gives
[
\langle\mathfrak E_\Sigma(a),\mathfrak E_\Sigma(b)\rangle
=\tau_L(a^\dagger b)
\tag{3.2}
]
and the scoped cut-GNS left action preserves multiplication, dagger and unit. M10 component preparations are admitted M9 preparations, and the finite closed-pairing clause places the products used below in this domain. Thus the M9 pairing/readout needed for M10 is available without extending it to every original M9 preparation.

Crucially, the M10 proof uses (3.1)–(3.2) only on the admitted finite-pairing component/product elements. It does **not** require:
- a global measurable trace-density (h_s) over every D37 path;
- full original M9 trace-core exhaustion;
- a global source-self map for every Lorentzian cut generator outside the M10 admitted domain;
- all M8 H1–H5 hypotheses on unrelated preparations.

This is exactly the original M10 scope, not a weakening or a new prerequisite.

## 4. Product GNS and operator representation

Let ((\mathcal A_A,\omega_A)) and ((\mathcal A_B,\omega_B)) be the admitted component cut algebras and their M9 positive pairings. The product functional is
[
\omega_{AB}=\omega_A\otimes\omega_B.
]
For elementary tensors,
[
\omega_{AB}((a_A\otimes a_B)^*(a_A\otimes a_B))
=\omega_A(a_A^*a_A)\,\omega_B(a_B^*a_B)\ge0.
]
The product GNS isometry
[
[a_A\otimes a_B]\longmapsto[a_A]\otimes[a_B]
]
extends by completion to
[
\mathcal H_{\omega_{AB}}
\cong\mathcal H_{\omega_A}\widehat\otimes\mathcal H_{\omega_B},
\quad
\pi_{AB}(a_A\otimes a_B)
=\pi_A(a_A)\otimes\pi_B(a_B).
\tag{4.1}
]
The null quotient is solely the GNS zero-norm quotient. It does not quotient the UGS source carrier or erase typed residuals.

By (2.6), the disjoint-union operator in the product representation is exactly the tensor product of the original component operators. M8 cut/gluing naturality acts as (V_A\otimes V_B); conjugation and cut-representative changes therefore preserve (2.6).

## 5. Amplitude factorization and empty unit

The original M10 finite closed-pairing condition ensures the component closure traces appearing in (3.1) are finite and defined. On the trace-class/finite-pairing tensor domain, M10's already-proved trace identity gives
[
\operatorname{Tr}_{\mathcal H_A\otimes\mathcal H_B}
(\widehat a_{\mathcal M}\otimes\widehat a_{\mathcal N})
=
\operatorname{Tr}_{\mathcal H_A}(\widehat a_{\mathcal M})
\operatorname{Tr}_{\mathcal H_B}(\widehat a_{\mathcal N}).
\tag{5.1}
]
Combining (2.6), (3.1) and (5.1):
[
\begin{aligned}
\zeta_L(\mathcal M\sqcup\mathcal N)
&=\operatorname{Tr}_{\mathcal H_{A\sqcup B}}
  (\widehat a_{\mathcal M\sqcup\mathcal N})\\
&=\operatorname{Tr}_{\mathcal H_A\otimes\mathcal H_B}
  (\widehat a_{\mathcal M}\otimes\widehat a_{\mathcal N})\\
&=\operatorname{Tr}_{\mathcal H_A}(\widehat a_{\mathcal M})
  \operatorname{Tr}_{\mathcal H_B}(\widehat a_{\mathcal N})\\
&=\boxed{\zeta_L(\mathcal M)\zeta_L(\mathcal N)}.
\end{aligned}
\tag{5.2}
]

For the empty cobordism, the original M10 monoidal unit is the one-dimensional tensor unit ℂ, and its scalar trace is the normalized one-dimensional trace:
[
\mathcal H_\varnothing=\mathbb C,
\qquad
\zeta_L(\varnothing)=\operatorname{Tr}_{\mathbb C}(1)=1.
\tag{5.3}
]
This does not assert Τ(I)=1 on a general physical Hilbert space.

Equations (5.2)–(5.3) are precisely the two original M10 conclusions.

## 6. Exact status boundary

| Item | Ruling after back-substitution |
|---|---|
| UGS complete physical-plus-typed-residual recursion | Reused: GLOBAL_PASS on admitted PSC/D37 carrier |
| Product source/path law for independent M10 pair | Proved by product initial law + componentwise product kernel + finite-cylinder induction + D37 uniqueness |
| Canonical phase-space and Gaussian/Fock tensor product | Reused: PASS_SCOPED on independent admitted boundary systems |
| M9 cut pairing / GNS left action | Reused: CLOSED_SCOPED on the M10 admitted finite-pairing cut domain |
| Product GNS / null quotient | Reused: PASS_SCOPED |
| Disjoint-union operator assignment | Established by literal disjoint locality and M8 tensor naturality on the original admitted pair |
| Lorentzian trace multiplicativity | Reused: PASS_SCOPED on finite closed-pairing domain |
| Empty cobordism unit | Reused: PASS_SCOPED |
| M10 original amplitude factorization | **CLOSED on its original admitted independent finite closed-pairing domain** |
| M9 all-preparation E0-B / global trace-density | Remains PARTIAL / OPEN; not an M10 requirement |
| Arbitrary non-trace-class, correlated components, connected fillings | Explicitly outside original M10 scope |

No further M10 condition has been introduced. In particular, this report does not demand a concrete instance, all-sector source univalence, arbitrary semifinite extension, a full M9 trace-density field, or unrelated M8 H1–H5 closure.

## 7. Final theorem

**Theorem (M10 original-domain disjoint-union factorization).** For every pair of admitted independent literal disjoint cobordisms (mathcal M,mathcal N) in the original M10 finite closed-pairing domain, the complete UGS source/path law, canonical boundary data, M8 correspondence/Hilbert transport, M9 cut pairing and the M10 trace-class tensor identity combine to give
[
\boxed{
\zeta_L(\mathcal M\sqcup\mathcal N)
=\zeta_L(\mathcal M)\zeta_L(\mathcal N),
\qquad
\zeta_L(\varnothing)=1.
}
]
The proof preserves each component's source, owner genealogy, history, kernel, original denominator/RN provenance and all physical/typed-residual destinations. The theorem has exactly the original M10 quantifier and no stronger one.
