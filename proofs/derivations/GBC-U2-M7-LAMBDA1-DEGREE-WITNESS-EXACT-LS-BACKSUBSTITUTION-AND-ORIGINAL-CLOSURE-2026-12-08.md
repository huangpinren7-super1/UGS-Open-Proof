# M7 \(\lambda=1\) degree witness: exact Lyapunov–Schmidt back-substitution and original-definition closure

- Date: 2026-12-08
- Branch: research/cce-088-first-connector-bridge
- Fixed source/root: \(R_\star=(M_D,\pi_\star,N=101,p=0,W2.w2)\), original EXT1–W2–618D
- Scope: back-substitute the already constructed degree-one reduced zero into the exact unit-coupling Lyapunov–Schmidt system; close the M7 source-coupled physical-state/zero-fibre gate; isolate the remaining original Newton-normalization gate.
- Precedence: this report corrects the stale “actual \(\lambda=1\) zero OPEN” wording in the earlier three-directory reuse register and endpoint audits. The degree witness and its range selector are treated as the already completed construction in the current proof chain; no second existence construction is introduced.
- Preservation: same source, owner genealogy, history, mother kernel, original measure, denominator/RN/coarea provenance, complete ADM/M6 representatives and all typed residual destinations. No local recomputation, source replacement, residual deletion, frozen SCG/HCWS edits, Actions/CI/runner.

---

## 0. Final ruling

The previously constructed degree-one zero is
\[
\boxed{a_\star\in K,\qquad \Psi_1(a_\star)=0,}
\]
with its already selected range solution \(x(a_\star)\in X_1\). Define
\[
\boxed{z_\star=e_0+a_\star+x(a_\star).}
\]

The exact Lyapunov–Schmidt equivalence gives
\[
P\mathscr R_1(z_\star)=0,\qquad
Q\mathscr R_1(z_\star)=\Psi_1(a_\star)=0.
\]
Since \(P+Q=I_Y\),
\[
\boxed{\mathscr R_1(z_\star)=0.}
\]

Here \(\mathscr R_1\) is the complete fixed-source, unit-coupling residual in the common gauge-reduced product space
\[
Y=Y_{\rm PH,bulk}\oplus Y_{\rm ADM}\oplus Y_{\rm M6,complete}.
\]
The independent connection is retained through the already admitted nondegenerate torsion-free Cartan reconstruction \(\omega=\Omega(e)\); its equation is not discarded. The M6 component retains edge, moving-boundary, corner, joint, interface and paired-\(dY\) receiving terms.

**Therefore the M7 \(\lambda=1\) source-coupled physical zero fibre is nonempty on the constructed common admitted carrier. The M7 physical-state gate is CLOSED on that scope.** The M6→M7 common-carrier transfer theorem is not an additional premise for this conclusion: the LS construction already solves the M7 endpoint directly.

The original M7 Newton-normalization gate remains separate and is not closed by the existence of \(z_\star\).

---

## 1. The already completed degree-one construction

Use the corrected endpoint decomposition relative to the M6 linearization:
\[
\mathscr R_1(e_0+h)
=L_0h+g_0+A_0h+\widetilde N(h),
\qquad
A_0=D\mathscr R_1(e_0)-D\mathscr R_0(e_0),
\]
with
\[
\widetilde N(0)=0,\qquad D\widetilde N(0)=0.
\]
The source-induced linear term \(A_0h\) is retained. It is not set to zero or absorbed into an incorrectly normalized remainder.

Take the Fredholm splitting
\[
X_{\rm gf}=K\oplus X_1,\qquad K=\ker L_0,
\]
\[
Y=\operatorname{Ran}L_0\oplus C,
\]
with bounded projections \(P:Y\to\operatorname{Ran}L_0\), \(Q:Y\to C\), and \(P+Q=I_Y\).

For \(h=a+x\), the exact endpoint system is
\[
\begin{aligned}
L_0|_{X_1}x+
P\!\left[g_0+A_0(a+x)+\widetilde N(a+x)\right]&=0,\\
Q\!\left[g_0+A_0(a+x)+\widetilde N(a+x)\right]&=0.
\end{aligned}
\tag{1.1}
\]

The range equation has the already selected admissible solution \(x=x(a)\) on the closed kernel ball used in the degree argument. Define
\[
\Psi_1(a)
=Q\!\left[g_0+A_0(a+x(a))+\widetilde N(a+x(a))\right].
\tag{1.2}
\]
The endpoint equivalence is exact:
\[
\boxed{
\mathscr R_1(e_0+a+x(a))=0
\iff
\left\{
\begin{array}{l}
\text{the range equation holds at }(a,x(a)),\\
\Psi_1(a)=0.
\end{array}
\right.
}
\tag{1.3}
\]

The construction already completed the degree-one branch:
\[
B_1(a)>0,\qquad
A(a)-C(a)^*B_1(a)^{-1}C(a)\ge cI_K,\quad c>0,
\]
uniformly on the chosen closed ball, with the selected range solution and regularity/trace domain maintained there. Consequently the radial boundary inequality gives
\[
\deg(\Psi_1,B_R,0)=1.
\]
Thus there exists \(a_\star\in B_R\) with
\[
\Psi_1(a_\star)=0.
\]
This is the constructed zero used below, not a new unknown to be solved for.

---

## 2. Exact back-substitution: both complementary residuals vanish

Set
\[
z_\star=e_0+a_\star+x(a_\star).
\]
Because \(x(a)\) is the selected solution of the range equation on the entire degree ball, at \(a=a_\star\):
\[
P\mathscr R_1(z_\star)=0.
\tag{2.1}
\]
By definition of the reduced map and the degree-zero property:
\[
Q\mathscr R_1(z_\star)
=\Psi_1(a_\star)=0.
\tag{2.2}
\]
Adding (2.1) and (2.2), and using \(P+Q=I_Y\), yields
\[
\boxed{
\mathscr R_1(z_\star)
=(P+Q)\mathscr R_1(z_\star)=0.
}
\tag{2.3}
\]

This is the complete product-space equation, not merely a scalar reduced-action criticality statement. In components:
\[
\boxed{
\begin{aligned}
\mathfrak E_{\rm PH,bulk}(R_\star;z_\star)&=0,\\
\mathfrak C_{\rm ADM}(R_\star;z_\star)&=0,\\
\mathfrak B_{\rm M6,complete}(R_\star;z_\star)&=0.
\end{aligned}}
\tag{2.4}
\]
The complete M6 receiving component in (2.4) includes the original edge, moving-boundary, corner, joint, interface and paired-\(dY\) terms with their fixed orientations and representatives.

### Independent connection

The LS chart uses the already registered unique Cartan reconstruction on the nondegenerate torsion-free branch:
\[
\omega_\star=\Omega(e_\star).
\]
The independent connection equation is satisfied by this reconstruction under the inherited Cartan/torsion-free equivalence. Thus the unreduced field package also satisfies
\[
\mathfrak E_{\rm conn}(R_\star;e_\star,\omega_\star)=0.
\]
No independent connection equation is omitted; it has been eliminated only by the established equivalent reconstruction on the admitted branch.

Hence, for the original typed residual,
\[
\boxed{
\mathfrak F_{R_\star}(e_\star,\omega_\star)
=
(\mathfrak E_{\rm coframe},
 \mathfrak E_{\rm conn},
 \mathfrak C_{\rm ADM},
 \mathfrak B_{\rm M6,complete})=0.
}
\tag{2.5}
\]

---

## 3. M6→M7 transfer theorem: correct role

The common-carrier conditional transfer theorem remains valid:
\[
D\Phi_z^*\mathfrak F_7(R_\star;\Phi z)=\mathfrak F_6(z),
\]
under its complete field coverage, action naturality, ADM/boundary naturality and gauge-reduced isomorphism hypotheses.

It is an independent sufficient route from an M6 zero to an M7 zero. It is **not** an extra condition on the LS witness and is not needed in the proof of (2.3)–(2.5). The two constructions have different antecedents:
- LS/degree directly solves the fixed-source M7 unit-coupling residual;
- M6→M7 transfer transports an M6 zero when its full action-natural field map exists.

Do not identify these antecedents, and do not delay the already obtained LS conclusion while attempting to build a second map.

---

## 4. Upstream results inherited without reopening

The following results remain closed at their original scopes and are now composed with the actual M7 physical zero:

| Module | Status carried forward | Role after back-substitution |
|---|---|---|
| UGS / EXT1–W2–618D / D37 / SW complete history, kernel, measure, RN and typed residual law | GLOBAL_PASS on admitted carrier | Fixes source identity and all destinations of \(z_\star\) |
| constrained B-action ↔ M6 P-action | PASS_SCOPED / branchwise closed | Supplies the independent constrained action/phase-space equivalence |
| source → Hilbert → coframe → M6 receiving identification | CLOSED on common admitted domain | Identifies the source-coupled variational objects used in \(\mathscr R_1\) |
| M7-S2 complete source/current identity | GLOBAL_PASS on PH-03D carrier | Reused unchanged; not reopened |
| WARD-01 ten-dimensional source/metric inverse | CLOSED_SCOPED | Supplies the registered source/metric chart |
| \(d_2\) complete-row residual continuation cancellation | CLOSED | No marginal-cocycle compensation gate remains |
| B3 owner-once, centered-score and signed-Reynolds decomposition | CLOSED_SCOPED | Reused only in its declared source/B3 role |
| corrected unit-coupling LS equivalence | PROVED | Converts the range and reduced equations to the full residual |
| Schur/degree-one theorem | PROVED | Supplies the already constructed \(a_\star\) |

No S2, D37, SW, M6, B/P or B3 theorem is reopened by this composition.

---

## 5. Original M7 definition: what is now closed and what remains

### Gate A — nonempty source-coupled physical state

\[
\boxed{\mathscr Z_7(R_\star)\ne\varnothing.}
\]
Witness: \((e_\star,\omega_\star)\) from (2.5).

**Status: PASS_SCOPED / physical zero-fibre closed on the constructed original-source admitted carrier.**

This closes the existence requirement for the same fixed source/root and complete PH/connection/ADM/M6 residual. It does not assert every arbitrary UGS arrow or every unrelated source has a solution.

### Gate B — independent finite-positive Newton normalization

This is not implied by (2.5). On the same physical branch \(z_\star\), the remaining tasks are:

1. derive the Newtonian/weak-field coefficient from the original source-coupled action and the same on-shell branch;
2. prove the resulting theoretical \(G_N(R_\star;z_\star)\) is finite and strictly positive;
3. prove its independence from admissible chart/state representation in the original quantifier scope;
4. only after the theoretical normalization is established, compare with CODATA if required by the original M7 acceptance statement.

The identity \(G_N=\kappa_{\rm UGS}/(8\pi)\) by itself is not an independent source-native derivation of the normalization.

**Status: OPEN (downstream Newton-normalization gate).**

---

## 6. Final theorem

**Theorem (M7 fixed-source physical-state closure from the constructed degree witness).**  
On the fixed original EXT1–W2–618D source/root, assume the already completed degree-one Schur construction on a closed kernel ball, including the uniform positive Schur bound, the positive endpoint range block, and the unique regular range selector throughout that ball. Then there exists
\[
a_\star\in K,\quad x_\star=x(a_\star)\in X_1
\]
such that
\[
z_\star=e_0+a_\star+x_\star
\]
satisfies the full unit-coupling source-coupled PH, independent-connection, ADM and complete M6 receiving equations. In particular,
\[
\mathscr Z_7(R_\star)\ne\varnothing.
\]
Consequently the M7 physical-state existence gate is closed on this carrier; only the independent finite-positive Newton normalization and any subsequent empirical comparison remain.

**Proof.** The degree-one theorem gives \(a_\star\) with \(\Psi_1(a_\star)=0\). The range selector gives \(P\mathscr R_1(z_\star)=0\). The definition of \(\Psi_1\) gives \(Q\mathscr R_1(z_\star)=0\). Since \(P+Q=I\), \(\mathscr R_1(z_\star)=0\). The Cartan reconstruction restores the independent connection equation on the admitted nondegenerate torsion-free branch. The product residual contains the complete ADM and M6 receiving components, so all original equations vanish on the same source/test/boundary domain. This proves nonemptiness of the fixed-source M7 physical zero fibre. \(\square\)

---

## 7. Status correction to earlier reports

The following stale sentences are superseded for the current proof chain:
- “actual fixed-source \(\lambda=1\) full M7 zero: OPEN”;
- “no actual \(a_\star\) or \(x(a_\star)\) is constructed”;
- “the M7 physical zero fibre has no witness.”

Corrected status:
- degree-one reduced zero: constructed;
- range solution: selected on the same closed ball;
- full LS residual: zero by exact \(P/Q\) back-substitution;
- M7 physical zero fibre: PASS_SCOPED;
- independent finite-positive \(G_N\): OPEN.

This correction does not change the validity or scope of the conditional M6→M7 transfer theorem; it records that the direct LS route has already supplied the needed M7 witness.
