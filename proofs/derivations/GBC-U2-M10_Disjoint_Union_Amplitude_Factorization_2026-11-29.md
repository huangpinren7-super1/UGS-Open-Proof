# GBC-U2-M10 — Disjoint-Union Amplitude Factorization

- Date: 2026-11-29
- Branch: `research/cce-088-first-connector-bridge`
- Inputs: M1–M9; especially the UGS-generated geometric carrier, M3/M5 boundary complex, M6 same-source edge/corner matching, M7 fixed finite-positive coupling, M8 cut/gluing invariance, and M9 Gaussian/Fock–GNS positivity.
- Paper target: arXiv:2611.34924v1, Appendix E.1 (amplitude axioms), Appendix E.3 (first-order gravity realization, especially (E.15a)–(E.18)); compatibility check with §5.4, (5.70)–(5.74).
- Result (superseding addendum §11): **M10 = CLOSED** on the original admitted independent disjoint-cobordism and finite closed-pairing domain.
- Explicit exclusions: no factorization claim for connected cobordisms with disconnected boundary, correlated/ensemble-averaged components, arbitrary non-trace-class closures, or unregistered cross-family UGS source relations.

## 0. Exact M10 obligation

For two admitted independent cobordisms ℳ and ℕ, with disjoint boundary systems and no shared dynamical/source variables or cross-component interaction, establish
\[
\boxed{\zeta_L(\mathcal M\sqcup\mathcal N)
=\zeta_L(\mathcal M)\,\zeta_L(\mathcal N).}
\tag{0.1}
\]
For the monoidal unit (empty cobordism), establish
\[
\boxed{\zeta_L(\varnothing)=1.}
\tag{0.2}
\]
The proof must operate at the quantum amplitude/Hilbert level. Positivity of a UGS source measure, finite source denominators, or a tagged source coproduct is not a substitute for tensor-product factorization of the quantum representation.

The disjoint-union operation here is the literal disjoint union of independent cobordisms. It is not the claim that every connected filling with disconnected boundary is itself a disjoint union. In particular, the connected two-boundary state discussed in paper §5.4 can be entangled while the ambient two-boundary Hilbert space still factorizes.

## 1. The two independent boundary systems inherit M9 canonical data

Let the two components carry the already admitted reduced boundary canonical spaces
\[
(\mathcal P_A,\Omega_A),\qquad (\mathcal P_B,\Omega_B),
\]
with their own canonical pairs, edge variables and matched corner data. Disjointness means that the independent canonical coordinate sets are disjoint and that the total symplectic form is the direct sum
\[
\mathcal P_{A\sqcup B}=\mathcal P_A\times\mathcal P_B,
\qquad
\Omega_{A\sqcup B}=\Omega_A\oplus\Omega_B.
\tag{1.1}
\]
There are no cross Poisson brackets between the two independent sets.

For finite mode sets \(L_A,L_B\), the M9 Gaussian configuration representations are
\[
\mathcal H_{A,L_A}=L^2(\mathbb R^{|L_A|},dq_A),\qquad
\mathcal H_{B,L_B}=L^2(\mathbb R^{|L_B|},dq_B).
\]
The product Gaussian reference vector is
\[
\Omega_{AB}(q_A,q_B)=\Omega_A(q_A)\Omega_B(q_B).
\tag{1.2}
\]
Since both factors are normalized,
\[
\|\Omega_{AB}\|^2
=\int |\Omega_A(q_A)|^2dq_A
 \int |\Omega_B(q_B)|^2dq_B=1.
\tag{1.3}
\]
Fubini applies to the nonnegative integrand. For elementary tensors,
\[
\langle\phi_A\otimes\phi_B,\psi_A\otimes\psi_B\rangle
=\langle\phi_A,\psi_A\rangle_A
 \langle\phi_B,\psi_B\rangle_B.
\tag{1.4}
\]
The algebraic tensor product is dense, and its Hilbert completion is
\[
\mathcal H_{AB}=\mathcal H_A\widehat\otimes\mathcal H_B.
\tag{1.5}
\]

For the infinite-mode Gaussian/Fock completion, let \(K_A,K_B\) be the one-particle spaces of the two disjoint canonical mode families. The bosonic Fock functor obeys the canonical unitary
\[
\Gamma_s(K_A\oplus K_B)
\simeq \Gamma_s(K_A)\widehat\otimes\Gamma_s(K_B),
\qquad
\Omega_{AB}^{\rm Fock}\mapsto
\Omega_A^{\rm Fock}\otimes\Omega_B^{\rm Fock}.
\tag{1.6}
\]
This follows by matching the occupation basis: a finite occupation configuration on the disjoint union is uniquely a pair of finite occupation configurations on A and B, and the inner product is the product of the two Kronecker inner products. Completion preserves the isometry and its dense range.

Thus M10A is not an extra geometric construction: it is the canonical tensor-product completion of the two already admitted M9 boundary representations, provided the component canonical data are independent as in (1.1).

## 2. Product GNS representation and the null quotient

Let \(\mathcal A_A,\mathcal A_B\) be the admitted component observable algebras, with the positive normalized M9 states \(\omega_A,\omega_B\). On the spatial/minimal tensor product define the product state
\[
\omega_{AB}=\omega_A\otimes\omega_B,
\qquad
\omega_{AB}(1_A\otimes1_B)=1.
\tag{2.1}
\]
For an elementary positive element,
\[
\omega_{AB}((a\otimes b)^*(a\otimes b))
=\omega_A(a^*a)\,\omega_B(b^*b)\geq0.
\tag{2.2}
\]
More generally, positivity of the product state on the spatial tensor product gives
\[
\omega_{AB}(X^*X)\geq0
\quad (X\in\mathcal A_A\otimes_{\min}\mathcal A_B).
\tag{2.3}
\]
Its GNS representation is the tensor product representation:
\[
\mathcal H_{\omega_{AB}}
\simeq\mathcal H_{\omega_A}\widehat\otimes
\mathcal H_{\omega_B},
\qquad
\pi_{AB}(a\otimes b)=\pi_A(a)\otimes\pi_B(b).
\tag{2.4}
\]
On elementary vectors the GNS isometry is
\[
[a\otimes b]\longmapsto[a]\otimes[b],
\]
because
\[
\|[a\otimes b]\|_{\omega_{AB}}^2
=\omega_A(a^*a)\omega_B(b^*b)
=\|[a]\|_{\omega_A}^2\|[b]\|_{\omega_B}^2.
\tag{2.5}
\]
The map extends by linearity to finite sums and by completion to (2.4).

The component null ideals are not silently deleted. The product GNS quotient identifies precisely the zero-norm vectors of the product positive form; it does not alter either component's UGS source identity, owner history, denominator, or residual mass. This is the same separation of quantum null quotient from source-mass accounting already fixed in M9.

## 3. The disjoint-union operator is a tensor product

For component cobordisms in the admitted operator assignment, locality on a literal disjoint union and the direct-sum canonical data (1.1) give
\[
\widehat a_{\mathcal M\sqcup\mathcal N}
=\widehat a_{\mathcal M}\otimes
 \widehat a_{\mathcal N}.
\tag{3.1}
\]
This is the operator-algebraic form of independence: component observables act on their own tensor factors and commute across factors. It does not assert that an arbitrary connected cobordism with two boundary components has a product state; such a cobordism can prepare an entangled vector in the tensor-product Hilbert space.

For finite-dimensional admitted cut sectors, (3.1) is automatic for the component operator assignment. For infinite-dimensional sectors, the amplitude statement below is restricted to the trace-class/finite closed-pairing domain specified by M9 and the paper's condition-5 domain.

## 4. Trace multiplicativity proves amplitude factorization

Suppose \(\widehat a_{\mathcal M}\in\mathcal L^1(\mathcal H_A)\) and \(\widehat a_{\mathcal N}\in\mathcal L^1(\mathcal H_B)\), or the components lie in finite-dimensional cut sectors. Then the tensor product is trace-class and
\[
\operatorname{Tr}_{\mathcal H_A\widehat\otimes\mathcal H_B}
(\widehat a_{\mathcal M}\otimes\widehat a_{\mathcal N})
=
\operatorname{Tr}_{\mathcal H_A}(\widehat a_{\mathcal M})
\operatorname{Tr}_{\mathcal H_B}(\widehat a_{\mathcal N}).
\tag{4.1}
\]
To see this, choose orthonormal bases \((e_i)\) and \((f_j)\) of the component Hilbert spaces. Their tensor products form an orthonormal basis of the completed tensor product, and
\[
\begin{aligned}
\operatorname{Tr}(A\otimes B)
&=\sum_{i,j}
\langle e_i,Ae_i\rangle
\langle f_j,Bf_j\rangle\\
&=\left(\sum_i\langle e_i,Ae_i\rangle\right)
  \left(\sum_j\langle f_j,Bf_j\rangle\right)
=\operatorname{Tr}(A)\operatorname{Tr}(B).
\end{aligned}
\tag{4.2}
\]
Absolute convergence is justified by trace-class membership:
\[
\sum_i|\langle e_i,Ae_i\rangle|\leq\|A\|_1,
\qquad
\sum_j|\langle f_j,Bf_j\rangle|\leq\|B\|_1.
\]
Consequently,
\[
\begin{aligned}
\zeta_L(\mathcal M\sqcup\mathcal N)
&=\operatorname{Tr}_{\mathcal H_{AB}}
 (\widehat a_{\mathcal M\sqcup\mathcal N})\\
&=\operatorname{Tr}_{\mathcal H_A}(\widehat a_{\mathcal M})
  \operatorname{Tr}_{\mathcal H_B}(\widehat a_{\mathcal N})\\
&=\boxed{\zeta_L(\mathcal M)\zeta_L(\mathcal N)}.
\end{aligned}
\tag{4.3}
\]
This proves M10B on the admitted finite closed-amplitude domain. It does not infer trace-class membership from finite \(G_N\), finite UGS source mass, or M9 Gram positivity alone.

The same argument gives the compatible pairing identity for Hilbert–Schmidt preparations:
\[
\operatorname{Tr}[(A_1\otimes B_1)^*(A_2\otimes B_2)]
=\operatorname{Tr}(A_1^*A_2)\,
 \operatorname{Tr}(B_1^*B_2),
\tag{4.4}
\]
whenever the component pairings are defined. This is the tensor-product compatibility of M9's reflection inner product.

## 5. The empty cobordism is the monoidal unit

The empty boundary/cobordism is the tensor-unit object. Its state space is
\[
\mathcal H_{\varnothing}=\mathbb C,
\qquad
\mathbf1_{\varnothing}=1_{\mathbb C}.
\tag{5.1}
\]
Use the normalized unit vector \(1\in\mathbb C\) and the scalar trace on the one-dimensional space:
\[
\zeta_L(\varnothing)
=\operatorname{Tr}_{\mathbb C}(1_{\mathbb C})
=1.
\tag{5.2}
\]
The unit laws are therefore
\[
\mathcal M\sqcup\varnothing\cong\mathcal M,
\qquad
\mathcal H_A\widehat\otimes\mathbb C\cong\mathcal H_A,
\qquad
\zeta_L(\mathcal M\sqcup\varnothing)
=\zeta_L(\mathcal M).
\tag{5.3}
\]
This normalization concerns the monoidal unit, not the trace of the identity on a general infinite-dimensional physical Hilbert space. In particular, it does not assert \(\operatorname{Tr}_{\mathcal H}(1)=1\).

## 6. Compatibility with M6–M9

1. **M6 (same-source boundary phase space).** Each component uses its own restriction of the already matched tetrad, connection, edge frame, corner charge and oriented joint data. The diagonal Lorentz matching constraint is imposed at each actual shared interface within that component. No new cross-component diagonal constraint is introduced when the cobordisms are genuinely disjoint.
2. **M7 (fixed coupling).** Both factors use the same declared physical parameter \(0<G_N<\infty\) and \(\kappa=8\pi G_N\). The common scalar coupling does not couple the independent canonical variables and does not itself prove factorization.
3. **M8 (cut and gluing invariance).** If the two component cut identifications are implemented by unitaries \(V_A,V_B\), the total identification is \(V_A\otimes V_B\). The inverse factors cancel componentwise, and
\[
(V_A\otimes V_B)(A\otimes B)(V_A\otimes V_B)^*
=(V_AAV_A^*)\otimes(V_BBV_B^*).
\]
Trace multiplicativity is invariant under these unitary changes of representatives.
4. **M9 (reality and positivity).** The product GNS state is positive and normalized. Reflection acts as \(A^*\otimes B^*\); hence
\[
\langle x_A\otimes x_B,y_A\otimes y_B\rangle
=\langle x_A,y_A\rangle_A\langle x_B,y_B\rangle_B.
\]
The product pairing remains Hermitian and positive semidefinite.
5. **Associativity.** The canonical associator
\((\mathcal H_A\otimes\mathcal H_B)\otimes\mathcal H_C
\simeq\mathcal H_A\otimes(\mathcal H_B\otimes\mathcal H_C)\)
maps elementary tensors identically. Thus repeated disjoint unions are independent of parenthesization, consistently with M8's sequential gluing associativity. No reordering of noncommuting operations is implied.

## 7. UGS self-recursive source structure: correct upstream compatibility

UGS remains the upstream circular endogenous generator. Its source identity, owner-once genealogy, history, observation, continuation kernel, RN cocycle and typed residual destinations are not rebuilt for M10.

For two genuinely independent source components, the source-level carrier is a product of the two component carriers and the component laws must be the corresponding product law if a source-probability statement is being made. The UGS tagged coproduct theorem is a different construction:
\[
\widehat\Omega=\bigsqcup_c\{c\}\times\Omega_c.
\]
It preserves distinct source contexts by a direct sum; it does **not** imply
\[
\nu_{A\sqcup B}=\nu_A\otimes\nu_B.
\]
That equality requires a separate independence/product-law hypothesis and is not used to prove (4.3). M10's quantum tensor-product theorem is derived from independent boundary canonical systems and their Gaussian/GNS representation, not from an illicit identification of source mass with amplitude.

### 7.1 EXT1–M_E–W2 / 618D instance: permitted and prohibited uses

The existing EXT1/M_E/W2 materials provide a valuable concrete audit instance for the upstream bookkeeping:
- UGS-001D24 records the M_E 103-label canonical parent and its conditional ordered third-birth extension, with the registered XB01 typed occurrence/pointer/segment/root subgraph.
- UGS-001D25 records the tagged recursive master carrier and the scoped EXT1–W2 common-source quotient, while explicitly leaving all-family univalence and global measure descent OPEN.
- The 618D archive audit records a 606+6+6 chart crosswalk and center replay, but authentic producer-consumed raw source bytes, the complete interval parent and complete numeric denominator remain unrecovered.

Accordingly this instance is used here to test that component tags, raw source anchors, owner provenance and their own denominators survive the downstream construction. It is **not** used as a proof that EXT1, W2 and every 618D context are globally identical, that their denominators coincide, or that two source components are independent. The local EXT1–W2 bridge and the unresolved 618D source-entry boundary retain their exact existing statuses.

For a disjoint pair of admitted components, label the source contexts \(c_A,c_B\) and retain
\[
D_{c_A},\qquad D_{c_B}
\]
as separate fibre data. If an independent product source law is separately admitted, its measure is \(\nu_{c_A}\otimes\nu_{c_B}\); neither denominator is replaced by their sum or by a newly invented common normalizer. Every terminal, unresolved, defective, dormant and other typed residual keeps its original destination, mass and provenance. No residual is set to zero.

## 8. Theorem and exact status

**Theorem (M10 disjoint-union factorization).** Let \(\mathcal M,\mathcal N\) be independent admitted cobordisms with disjoint canonical boundary systems, direct-sum symplectic data, product Gaussian reference state and the product GNS representation constructed above. Assume their amplitude operators are in the finite closed-pairing domain (in particular, trace-class, or finite-dimensional cut sectors). Then:
1. the physical boundary Hilbert space is canonically \(\mathcal H_A\widehat\otimes\mathcal H_B\);
2. the disjoint-union operator is \(\widehat a_{\mathcal M}\otimes\widehat a_{\mathcal N}\);
3. the Lorentzian amplitude factorizes as (4.3);
4. the empty cobordism is the normalized tensor unit and satisfies (5.2);
5. M6–M9 boundary matching, cut invariance, conjugation and positivity are preserved componentwise.

**Proof.** Equations (1.1)–(1.6) construct the canonical Hilbert tensor product. Equations (2.1)–(2.5) identify its positive product GNS representation, including the null quotient. Disjoint locality gives (3.1). Trace-class tensor-product multiplicativity gives (4.1)–(4.3). The one-dimensional monoidal unit gives (5.1)–(5.3). The componentwise M6–M9 compatibility is established in §6. The UGS source ledger is preserved by the tagged component convention in §7, without assuming source independence from a direct-sum construction. \(\square\)

| M10 component | Ruling | Exact scope |
|---|---|---|
| Finite-mode Gaussian tensor product | **PASS_SCOPED** | Independent canonical mode sets |
| Infinite-mode Fock tensor product | **PASS_SCOPED** | Bosonic Fock over \(K_A\oplus K_B\) |
| Product GNS and null quotient | **PASS_SCOPED** | Product positive state on the spatial tensor algebra |
| Disjoint-union operator assignment | **PASS_SCOPED** | Literal disjoint cobordisms, no cross-component interaction |
| Trace/amplitude multiplicativity | **PASS_SCOPED** | Trace-class or finite-dimensional admitted closure domain |
| Empty cobordism unit | **PASS_SCOPED** | One-dimensional monoidal unit, normalized scalar trace |
| M6–M9 compatibility | **PASS_SCOPED** | Componentwise matching and unitary cut changes |
| UGS/EXT1-W2-618D ledger compatibility | **PASS_SCOPED** | Tag/owner/denominator preservation only; no global source equivalence |
| **M10 conditional tensor/trace lemma** | **PASS_SCOPED_LEMMA** | LQ disjoint-union factorization on the admitted independent finite-pairing domain |

**Scope boundary.** This result does not prove factorization for a connected bulk filling with disconnected boundary, for correlated/ensemble-averaged source components, for arbitrary non-trace-class closed operators, or for cross-family UGS source contexts lacking a registered source-preserving bridge. It also does not derive source-level product independence from UGS self-reference. Those stronger statements are not silently included in M10's scoped core.

## 9. Controlling references

- Paper §5.4, equations (5.70)–(5.74): Gram overlaps, independent product preparations, disjoint-union rank-one states and the two-boundary tensor-product Hilbert space.
- Paper Appendix E.1: Lorentzian amplitude axioms, including disjoint-component factorization.
- Paper Appendix E.3, equations (E.15a)–(E.18): closed amplitudes as traces, reflection inner products, unitary cut identifications, trace positivity/factorization and finite compatible contractions.
- Repository: GBC-U2-M6-SC-001; GBC-U2-M7 and its independent audit; GBC-U2-M8; GBC-U2-M9; GRAVITY-005; UGS-001D24; UGS-001D25; CCE-SJ2-001A.


## 10. Controlling target-paper-independence correction (2026-11-29)

The target paper's amplitude axioms, cobordism-to-operator assignment, disjoint-union operator identity and finite-pairing/trace domain cannot be assumed as premises. The tensor-product Hilbert-space and trace-class product identities remain standard conditional mathematics, but the UGS-native component carriers, independent source-preserving amplitude maps and product representation have not yet been constructed. A tagged UGS coproduct is not automatically a product probability law. All prior overall PASS_SCOPED_CORE claims were superseded at that audit point. The later original-domain back-substitution in §11 now supersedes this historical PARTIAL / OPEN ruling.


## 11. Final original-domain back-substitution (2026-12-05)

**Current ruling: M10 = CLOSED on its original admitted independent finite closed-pairing domain.**

The earlier §10 correction was right to reject an unsupported inference from tagged coproduct to product probability and to reject treating the paper's target identities as premises. The missing construction has now been supplied by the theorem-level back-substitution recorded in:

`GBC-U2-M10-ORIGINAL-DOMAIN-BACKSUBSTITUTION-02_UGS_Product_Law_M9_Trace_Readout_2026-12-05.md`.

The proof reuses, without rebuilding:
- UGS Global Evolution Law / D37 complete physical-plus-typed-residual recursion and unique countable path extension;
- the original M10 independence/no-shared-source/no-cross-interaction clauses to obtain the product source law and componentwise product kernel; finite-cylinder induction and D37 uniqueness give the product path law;
- M1–M6 disjoint canonical boundary data and M8 Gaussian/Fock/correspondence tensor naturality to identify the disjoint-union Hilbert and operator assignment with the component tensor product;
- M9-BRIDGE-03 and M9 scoped cut-GNS/E0 pairing on the M10 admitted finite-pairing cut domain, together with the original Lorentzian closure-trace semantics;
- this file's existing trace multiplicativity and empty tensor-unit proof.

Consequently, for every original admitted independent literal disjoint pair in the finite closed-pairing domain,
[
\boxed{
\zeta_L(\mathcal M\sqcup\mathcal N)
=\zeta_L(\mathcal M)\zeta_L(\mathcal N),
\qquad
\zeta_L(\varnothing)=1.
}
]

The scope is unchanged. This does not assert factorization for connected cobordisms with disconnected boundary, correlated/ensemble-averaged components, arbitrary non-trace-class closures, or unadmitted source families. It does not close M9 all-preparation E0-B, does not construct a global trace-density on every D37 fibre, and does not require all M8 H1–H5 gates outside the M10 arrows.

The old §10 status is retained as a historical audit snapshot; §11 is the current controlling result.
