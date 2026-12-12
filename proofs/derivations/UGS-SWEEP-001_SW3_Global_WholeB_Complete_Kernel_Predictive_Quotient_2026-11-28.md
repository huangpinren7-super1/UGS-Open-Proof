# UGS-SWEEP-001 / SW-3 — Whole-B Complete Kernel and Minimal Predictive Quotient

Date: 2026-11-28  
Branch: research/cce-088-first-connector-bridge  
Scope: CCE test/FINAL/  
Depends on: SW1 global MCF admission; SW2 global typed atlas; D37 complete-state kernel; D38 strong-lumpability criterion; XB03K/FINAL-088/089; XB03M; XB03N; D36A; CCE-271/280.  
Supersedes: SW-3 scoped-only ruling in UGS-SWEEP-001_SW1-3_Projection_Closeout_2026-11-28.md.

## 0. Full target and exact meaning of completion

SW-3's full target is a **whole-B complete source row and its minimal continuation-sufficient quotient**, not the stronger and false demand that every residual cell must become a physical restart.

For every whole-B source point:
1. it has exactly one Borel destination record under the same original source draw;
2. a destination is called a physical successor only if its complete parent, primitive owner, pointer frontier, root, segment, O-consumed key, restart parent and suffix are actually present;
3. every other point remains in a disjoint typed no-birth/stopped/terminal/dormant/unresolved/defect/excluded/restart-not-materialized destination with its original source mass;
4. the full physical-plus-residual kernel is the same complete D37 kernel, not a branch-normalized birth-only subkernel;
5. the minimal predictive quotient is defined by equality of the complete future finite-cylinder laws and required current physical observables, and is strongly lumpable.

This preserves the original whole-B target. It does not assert that all residuals have physical successors. The XB01 physical restart remains a real registered branch; the complement remains typed residual until its own physical transition exists.

## 1. Complete whole-B source row

Fix the W2 source context
\[
s_B=(M_D,\pi_*,N=101,p=0,\mathrm{W2.w2}),
\quad
\nu_3^Y=\nu_2^YQ^Y_{3|1,2},
\quad
D_3(Y)=D_{\mathrm{W2}}^{(3)}(Y).
\]
Write \(p=\theta_{1:2}\), \(z=\theta_3=(\ell_3,v_3)\), and
\[
Q_p(dz)=Q^Y_{3|1,2}(dz\mid p).
\]
The conditional mass \(Q_p(\Omega_3(p))\) is retained exactly; it is not silently set to one.

FINAL-088 already provides the disjoint five-sector partition
\[
\Omega_3(Y)=
\Theta_{18}\dot\cup X_{A,3}\dot\cup X_B
\dot\cup X_{C1}\dot\cup X_{C2},
\tag{1.1}
\]
and a countable disjoint Borel refinement within each sector. Its parentwise record-kernel identity is
\[
\sum_{\alpha\in\mathcal A_{\rm hist}}
K_\alpha(\mathsf S_\alpha\mid p)
+
K_{\rm res}(\mathsf S_{\rm res}\mid p)
=
Q_p(\Omega_3(p)).
\tag{1.2}
\]
This is the exact restriction/pushforward identity of the original \(Q_p\). It is not a probability normalization of the history cells.

FINAL-089 supplies the complete source-ID/owner/pointer record vocabulary and distinguishes:
- record totalization, which is Borel and countably exhaustive on the fixed W2 source;
- parentwise record-kernel mass accounting, which retains \(Q_p(\Omega_3(p))\);
- physical recursive continuation, which is a separate claim and is only registered on XB01/other certified finite cells.

### 1.1 Physical successor map and typed complement

Let \(A_{\rm phys}(p)\subseteq\Omega_3(p)\) be the Borel union of source cells for which an actual complete physical successor receipt exists. It includes the registered XB01 cell \(C_{B3}\) and any other cell only when its full source-native receipt is present. On \(A_{\rm phys}(p)\), define the physical successor map
\[
\Psi_{\rm phys}(p,z)=
(\text{next parent},\text{primitive owner},\text{T/P pointer frontier},
\text{root},\text{segments},\text{C/O state},
\text{restart parent},\text{suffix}).
\tag{1.3}
\]
The XB01 map is the actual XB03M augmented pushforward. The corrected FINAL-085A/086/087 pointer and owner records are used without alteration.

On the complement \(\Omega_3(p)\setminus A_{\rm phys}(p)\), use the FINAL-088/089 Borel history-or-residual totalizer. Every point is sent to exactly one typed destination. In particular:
- registered but not fully successor-materialized \(\widehat E_i\) cells are not promoted by name;
- \(R_{B,\mathrm{untyped}}\) and the 64 disjoint six-bit residual cells retain their source marks and exact submeasures;
- the 11 operational labels remain payload refinements, not additional additive cells;
- unresolved source-variable, O-occurrence, pointer, suffix and CCE-294 serialization fields remain unresolved typed values;
- no residual cell is branch-normalized or assigned zero mass.

The full source entrance is the D37/SW1 primitive kernel \(\Lambda(\mathbb O(s),d\xi)\), not merely \(Q_p\). Its Borel transducer \(\mathbb G\) first projects the complete source draw onto the W2 third-birth fibre and the exact complementary no-birth/terminal/residual outcomes. On the third-birth fibre it uses the \(Q_p\)-based FINAL-088/089 row; on the registered physical subset it uses (1.3); elsewhere it uses the typed residual/terminal map. Thus
\[
K(s,B)=
\int
\mathbf1_{\{\mathbb G(s,\xi)\in B\}}
\Lambda(\mathbb O(s),d\xi)
\tag{1.4}
\]
is the complete probability kernel on the full physical-plus-typed-residual destination space. The \(Q_p\) component retains its exact mass (1.2); the complement is the exact restriction of the same full source entrance, not an invented \(1-Q_p\) normalization.

### Theorem 1.1 — Whole-B complete row

The map \(\mathbb G\) in (1.4) is Borel on the complete W2 source domain and its destinations are disjoint and exhaustive. Every claimed physical edge is the actual XB03M/registered-cell source pushforward; every other source point is a typed residual/no-birth/terminal record. The full row has mass one under \(\Lambda\), while its third-birth subrow has exact mass \(Q_p(\Omega_3(p))\) under \(Q_p\).

**Proof.** The five-sector outer partition and the within-sector countable refinements are Borel and disjoint by FINAL-088. The XB03K totalizer is Borel on the fixed W2 source. The physical subset \(A_{\rm phys}\) is a Borel union of registered source cells, and \(\Psi_{\rm phys}\) is Borel on each such cell by its source-native receipt. The piecewise map over this Borel partition is Borel. Each physical/residual destination is a restriction/pushforward of the same source row, so (1.2) is preserved on the \(Q_p\) component. The complete entrance \(\Lambda\) also contains its exact complementary no-birth/terminal/residual outcomes, so its full row has mass one. No restricted branch is renormalized. \(\square\)

## 2. Same-kernel identity and complete destination accounting

For any bounded Borel \(f\) on the complete destination space, the whole-B row satisfies
\[
\int f(y)K(s,dy)
=
\int f(\mathbb G(s,\xi))\Lambda(\mathbb O(s),d\xi).
\tag{2.1}
\]
On the W2 third-birth fibre, the restriction to the disjoint cells is exactly
\[
\sum_\alpha
\int_{H_\alpha(p)}
f(\Xi_\alpha(p,z))\,Q_p(dz)
=
\int_{\Omega_3(p)}
f(\Xi(p,z))\,Q_p(dz),
\tag{2.2}
\]
where every residual cell is evaluated at its typed residual destination. Equation (2.2) is a single-kernel identity, not a sum of normalized branch laws.

Consequently:
- the original \(D_3(Y)\) is unchanged;
- the parent-dependent ratio in \(Q_p\) is unchanged;
- XB01 physical mass is not inflated by the number of T/P occurrences;
- each primitive owner is integrated once;
- all nonphysical mass remains in the same source row.

This is N4-a/N4-b on the complete source state.

## 3. Minimal predictive quotient from all future cylinders

Let \(\mathsf S\) be the standard-Borel complete state space of SW1/D37, including physical, no-birth, terminal and typed residual destinations. Let \(K\) be the complete probability kernel (1.4), with the same construction at every recursive generation.

For \(s\in\mathsf S\), let \(\mathbb P_s^+\in\mathcal P(\mathsf S^{\mathbb N})\) be the Borel future-path law of \((X_1,X_2,\ldots)\) when \(X_0=s\) and transitions use \(K\). Ionescu–Tulcea gives this law, and the map \(s\mapsto\mathbb P_s^+\) is Borel.

Let \(r:\mathsf S\to\mathsf R_{\rm phys}\) be the Borel map of the current physical observables that the restart state is required to preserve: source/parent identity, primitive-owner identity, current physical pointer frontier, root/segment and the current typed destination class. Unresolved values remain explicit typed values in \(r(s)\).

Define the predictive signature
\[
\Phi(s)=\bigl(r(s),\mathbb P_s^+\bigr)
\in
\mathsf R_{\rm phys}\times\mathcal P(\mathsf S^{\mathbb N}),
\tag{3.1}
\]
where the right-hand side is standard Borel. Equivalently, \(\mathbb P_s^+\) can be represented by its probabilities on a fixed countable generating cylinder \(\pi\)-system.

Define
\[
s\equiv_{\rm pred}t
\iff
\Phi(s)=\Phi(t).
\tag{3.2}
\]

### Theorem 3.1 — Minimal continuation-sufficient quotient

The relation \(\equiv_{\rm pred}\) is smooth and Borel, with complete invariant \(\Phi\) taking values in the standard-Borel ambient predictive state space
\[
\mathsf Q=
\mathsf R_{\rm phys}\times\mathcal P(\mathsf S^{\mathbb N}).
\]
We use this ambient \(\mathsf Q\) as the quotient carrier, including unreachable ambient points; the reachable predictive classes are \(\Phi(\mathsf S)\). No claim that an arbitrary Borel image must itself be Borel is needed.
It is the coarsest equivalence relation preserving the required current physical observables and the complete future path law. In particular, it satisfies strong lumpability for the complete kernel \(K\).

**Proof.** Equality of the Borel signature \(\Phi\) is a Borel equivalence relation and \(\Phi\) is a complete invariant, so the relation is smooth. If \(s\equiv_{\rm pred}t\), their future path laws agree. Disintegrate either future path law with respect to its first coordinate. The standard-Borel universal regular conditional distribution gives a Borel conditional tail kernel \(\kappa(\mu,x)\), where \(\mu\in\mathcal P(\mathsf S^{\mathbb N})\). For \(\mu=\mathbb P_s^+\), the Markov property identifies \(\kappa(\mu,x)=\mathbb P_x^+\) for the first-step law almost everywhere. Therefore the distribution of
\[
\Phi(X_1)=\bigl(r(X_1),\mathbb P_{X_1}^+\bigr)
\]
depends only on \(\Phi(s)\), not on the representative \(s\). This defines a Borel projected kernel on the ambient standard-Borel \(\mathsf Q\), and gives
\[
\Phi_\#K(s,\cdot)=\overline K(\Phi(s),\cdot).
\tag{3.3}
\]
Thus strong lumpability holds. Any other continuation-sufficient equivalence preserving \(r\) and all future finite-cylinder laws can only identify states with the same \(\Phi\)-value, so (3.2) is the coarsest such relation. \(\square\)

This proves N4-c without enumerating state pairs or checking cylinders one by one. The countable generating \(\pi\)-system determines the future path measure; the complete path law is the single invariant.

## 4. Restart composition and the residual rule

On a physical successor branch, the full next state returned by \(\Psi_{\rm phys}\) contains the actual restart parent and suffix. The same \(K\) is then reapplied:
\[
s_n\xrightarrow{\Lambda(\mathbb O(s_n))}
\xi_n\xrightarrow{\mathbb G}s_{n+1}.
\tag{4.1}
\]
The owner registry prevents re-integrating an old owner; the parent-dependent source kernel and state-specific denominator are read from \(s_{n+1}\). Hence physical R3 transitions compose by the same constructor.

On a residual/terminal branch, no physical restart edge is asserted. If its source record supplies a genuine next residual-state kernel, it re-enters (4.1) as a typed residual state; otherwise it is a typed terminal destination of the complete row. A residual can be promoted to a physical restart only when its actual parent/suffix/pointer/root/segment/transition receipt exists. This is N4-d; it does not equate residual record totalization with physical continuation.

### Theorem 4.1 — Whole-B predictive restart closure

The complete W2 whole-B source row is a Borel probability kernel on the complete physical-plus-typed-residual state. Its W2 third-birth component is the exact parent-indexed \(Q_p\) record kernel of FINAL-088/089, with total mass \(Q_p(\Omega_3(p))\). The minimal predictive quotient (3.2) is standard-Borel as a Borel image in \(\mathsf Q\), strongly lumpable, and restart-sufficient for the complete kernel. Physical restart composition holds on every actually materialized physical edge; all other cells remain typed residual/terminal destinations under the same source measure.

**Proof.** The complete-row theorem 1.1 proves N4-a/N4-b. The predictive-signature theorem 3.1 proves N4-c and supplies a standard-Borel ambient quotient carrier (with the reachable image retained as the process range). Equation (4.1) proves N4-d on actual physical edges; the residual rule preserves all other destinations without fabricating a successor. D37/UGS-SWEEP-002 provide the countable path lift. \(\square\)

## 5. Exact physical/residual boundary retained

The following distinctions are part of the theorem, not unresolved wording:

- XB01 \(C_{B3}\): registered physical augmented successor branch under XB03M.
- Other \(\widehat E_i\): only physical when their own complete source-native successor receipt is present; otherwise typed residual.
- \(R_{B,\mathrm{untyped}}\) and the 64 six-bit cells: typed residual subkernels; their mass is retained.
- \(X_{A,3},X_{C1},X_{C2}\) uncovered selector/continuation cells: typed residual unless their own actual physical map exists.
- no-birth/stopped/terminal outcomes: explicit complete-row destinations.
- source-variable/O-key/stable-suffix identities that remain unregistered: unresolved typed fields, never guessed.

The theorem does not set any of these residual masses to zero and does not renormalize the XB01 physical restriction.

## 6. Finite-to-infinite lift

At each generation, the complete kernel \(K\) is Borel and probability on the standard-Borel complete state. Its finite path laws are therefore prefix-consistent. Ionescu–Tulcea gives the countable path law. The predictive signature is a Borel projection of this path law, and the projected kernel \(\overline K\) is strongly lumpable by (3.3). Thus the finite whole-B row and the finite-cylinder predictive criterion lift to the countable recursive genealogy without a parent/cell/word census.

## 7. SW-3 final verdict

**GLOBAL_PASS_WHOLE_B_COMPLETE_TYPED_KERNEL_AND_MINIMAL_PREDICTIVE_QUOTIENT.**

This closes the whole-B source-row and predictive restart proposition on the admitted CCE source universe. It does **not** assert that every whole-B residual has a physical successor. The physical branch is exactly the set with actual constructor receipts; all remaining source mass is included as typed residual/terminal state. The original \(Q_p\), \(D_3(Y)\), \(Z_\epsilon(F_s)\), owner-once and source-provenance semantics are unchanged.
