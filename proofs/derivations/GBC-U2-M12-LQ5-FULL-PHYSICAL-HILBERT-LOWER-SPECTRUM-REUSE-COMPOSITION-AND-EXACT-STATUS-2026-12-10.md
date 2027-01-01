# M12 LQ-5 — Full Physical Hilbert Lower-Spectrum Composition (Corrected 2026-12-10)

- Repository: huangpinren7-super1/SCG-HCWS-Research
- Branch: research/cce-088-first-connector-bridge
- Correction target: the previous 2026-12-10 audit at this path.
- Scope: original LQ-5 item 1 only — a finite lower bound for the original M11 physical-time generator on the complete original M12 physical Hilbert.
- Non-regression: M1–M11 are inherited inputs. No M11 group, physical-time generator, Stone theorem, M11 form stability, M12 physical-Hilbert cutoff density, or already-established closed-form identity is reopened as a new proof task. No B3/R1/owner-receiving reconstruction is initiated here.

---

## 0. Controlling correction

The previous version of this report incorrectly listed three already-established interfaces as new OPEN proof obligations:

1. M11 group stability in the energy-form norm;
2. energy-cutoff density on the original M12 physical Hilbert;
3. the same-carrier closed quadratic-form identity
   \[
   \mathfrak e_\Sigma(\phi,\psi)
   =
   \mathfrak q_{\rm Stone,\Sigma}(\phi,\psi)
   -c_\Sigma\langle\phi,\psi\rangle.
   \]

Those OPEN labels are withdrawn. These are inherited completed results and are not to be re-proved in the LQ-5 first-item task.

The original M11 physical-time generator is fixed:
\[
T_\Sigma(t)=e^{-it\widehat H_\Sigma/\hbar},
\qquad
\widehat H_\Sigma=\widehat H_\Sigma^*,
\]
with its already-identified complete M6 fixed-cut Hamiltonian representative on the registered common Stone core. The moving-embedding surface term and the exact \(\partial_t\chi_t\) term remain included. M11 is not reopened.

The original M12 physical-Hilbert spectral projections are also already available. Once the lower support is placed at \(E_{0,\Sigma}\), define
\[
P_\Lambda
=
\mathbf1_{[E_{0,\Sigma},\Lambda]}(\widehat H_\Sigma).
\]
For \(\Lambda\uparrow\infty\), the spectral theorem gives
\[
P_\Lambda\xrightarrow{\rm strong}I_{\mathcal H_\Sigma^{phys}}.
\]
This is the physical-Hilbert spectral cutoff/exhaustion. It must not be confused with an auxiliary source-energy cutoff on the larger D37 path space.

## 1. Compare the two energy operators on their actual carriers

There are two operators, with different native carriers.

**D37 source-energy multiplication.** On the complete path Hilbert
\[
\mathcal H_{\rm path}=L^2(\Omega_\infty,\mathcal F_\infty,P_\infty)
\]
(or its already-constructed M8 line-section lift), the source-native energy is the nonnegative self-adjoint multiplication operator
\[
(M_{\mathcal E_{\rm src}}f)(\omega)
=
\mathcal E_{\rm src}(\omega)f(\omega),
\qquad
M_{\mathcal E_{\rm src}}\ge0.
\]
It acts on the complete physical-plus-typed-residual path carrier. Its definition does not delete, renormalize, or freeze any history or residual destination.

**M11 physical-time generator.** The operator \(\widehat H_\Sigma\) acts on the original M12 physical Hilbert \(\mathcal H_\Sigma^{phys}\). It is the already-determined Stone generator of the actual physical-time cylinder group and is identified with the closure of the complete M6 reduced Hamiltonian on the original common core.

These operators are **not literally the same operator on the same Hilbert space**: their native Hilbert carriers differ. The correct comparison is through the already-constructed M9/M8 isometric embedding
\[
J_\Sigma:\mathcal H_\Sigma^{phys}
\longrightarrow
\mathcal H_{\rm path}^{\rm line}.
\]
The source-energy form on the M12 carrier is the closed restriction/compression of the full path-space form:
\[
\mathfrak e_\Sigma[\psi]
=
\int_{\Omega_\infty}
\mathcal E_{\rm src}(\omega)
\|J_\Sigma\psi(\omega)\|_{\mathscr L_\omega}^{2}
\,dP_\infty(\omega)
\ge0.
\]
Equivalently, where the conditional cut readout is used,
\[
\overline{\mathcal E}_\Sigma
=
\mathbb E_{P_\infty}
[\mathcal E_{\rm src}\mid\sigma(X_\Sigma)],
\]
and the compressed form is represented by that conditional-energy multiplication on the admitted cut-measurable carrier.

Thus the physical-Hilbert operator to compare with \(\widehat H_\Sigma\) is the self-adjoint operator associated with this **compressed closed form**, not the uncompressed multiplication operator acting on every vector of the larger path Hilbert. In quadratic-form notation it is the compression \(J_\Sigma^*M_{\mathcal E_{\rm src}}J_\Sigma\), interpreted through its closed form when the multiplier is unbounded.

This resolves the type question precisely:
\[
\boxed{
\widehat H_\Sigma
\text{ is not literally }M_{\mathcal E_{\rm src}}
\text{ on }\mathcal H_{\rm path};
\quad
\widehat H_\Sigma
\text{ is the M12-carrier realization of the compressed source-energy form,}
}
\]
with the fixed scalar phase/energy shift \(c_\Sigma\) in the already-established form identity below.

No full-path surjectivity of \(J_\Sigma\) is required for this form comparison. Surjectivity would only be required to identify the two uncompressed operators as operators on one and the same full Hilbert space.

## 2. Reuse the closed M11/M12 form identity and derive the lower bound

Reuse, without reopening, the established same-carrier closed-form identity:
\[
\boxed{
\mathfrak e_\Sigma(\phi,\psi)
=
\mathfrak q_{\rm Stone,\Sigma}(\phi,\psi)
-c_\Sigma\langle\phi,\psi\rangle,
}
\]
on the already-established common form domain, with the same original M12 physical Hilbert, the same M11 generator, and the same closed-form completion. The constant \(c_\Sigma\) is the original fixed finite phase/energy normalization; it is not replaced by \(C_\Sigma\), \(C_{BV}\), or a newly fitted constant.

Since the compressed source-energy form is nonnegative,
\[
\mathfrak e_\Sigma[\psi]\ge0.
\]
Putting \(\phi=\psi\) in the inherited identity gives
\[
\mathfrak q_{\rm Stone,\Sigma}[\psi]
=
\mathfrak e_\Sigma[\psi]
+c_\Sigma\|\psi\|^2
\ge
c_\Sigma\|\psi\|^2
\]
on the common form core. The already-established common-form closure and density extend this inequality to the full closed Stone form domain. By the representation theorem for closed semibounded forms,
\[
\boxed{
\widehat H_\Sigma\ge c_\Sigma I
\quad\text{on the full }
\mathcal H_\Sigma^{phys}.
}
\]
Therefore the original first LQ-5 item has the finite lower support
\[
\boxed{
E_{0,\Sigma}=c_\Sigma>-\infty,
\qquad
\operatorname{spec}(\widehat H_\Sigma)
\subseteq[c_\Sigma,\infty),
\qquad
P_{\widehat H_\Sigma}((-\infty,c_\Sigma))=0.
}
\]

This conclusion uses the inherited closed form identity and the nonnegative source-energy compression. It does not infer a lower bound merely from Stone self-adjointness, positive source mass, or a local preparation vector.

### Theorem 2.1 — Full physical-Hilbert source-energy lower bound

On the original M12 physical Hilbert, let \(\mathfrak e_\Sigma\) be the closed nonnegative source-energy form obtained by the existing M9/M8 embedding and D37 conditional-energy readout. Let \(\mathfrak q_{\rm Stone,\Sigma}\) be the already-closed form of the original M11 Stone generator. Their already-established same-carrier closed-form identity is
\[
\mathfrak e_\Sigma
=
\mathfrak q_{\rm Stone,\Sigma}
-c_\Sigma\langle\cdot,\cdot\rangle.
\]
Then
\[
\widehat H_\Sigma\ge c_\Sigma I
\]
on the complete original physical Hilbert.

**Proof.** Nonnegativity of the source-energy multiplier is preserved by restriction/compression to the isometrically embedded M12 carrier. The inherited closed-form identity gives the diagonal inequality on the common form core. The common closed-form completion extends it to the full form domain. The self-adjoint operator associated with that form is the original M11 Stone generator, hence its spectrum is contained in \([c_\Sigma,\infty)\). \(\square\)

## 3. Cutoff density and form stability: corrected status

The following are inherited completed items, not additional work orders:

| Item | Correct status | Use in this proof |
|---|---|---|
| M11 physical-time unitary group and Stone generator | INHERITED CLOSED | Fixes the actual \(\widehat H_\Sigma\) |
| Complete M6 Hamiltonian/Stone-core identification | INHERITED CLOSED | Fixes the physical generator, including moving and corner terms |
| M11 energy-form norm stability | INHERITED CLOSED | Preserves the already-established Stone/source form domain and norm |
| Original M12 physical-Hilbert energy/spectral cutoff density | CLOSED | Supplies the full physical-Hilbert form/spectral exhaustion |
| Same-carrier closed-form identity \(\mathfrak e_\Sigma=\mathfrak q_{\rm Stone,\Sigma}-c_\Sigma\langle\cdot,\cdot\rangle\) | INHERITED CLOSED | Directly transfers nonnegativity to the Stone form |
| D37 complete source-energy multiplication \(M_{\mathcal E_{\rm src}}\ge0\) | CLOSED on complete path carrier | Supplies the positive source form before M12 compression |
| M9/M8 isometric embedding and conditional-energy compression | CLOSED on its declared carrier/domain | Places the source-energy form on the original M12 Hilbert |
| Full physical-Hilbert lower bound \(\widehat H_\Sigma\ge c_\Sigma I\) | **CLOSED by Theorem 2.1** | Closes original LQ-5 item 1 |

**Cutoff distinction.** The spectral cutoffs \(P_\Lambda=\mathbf1_{[c_\Sigma,\Lambda]}(\widehat H_\Sigma)\) on the original physical Hilbert converge strongly to its identity. An auxiliary multiplier cutoff \(Q_n=\mathbf1_{[0,n]}(M_{\mathcal E_{\rm src}})\) on the larger D37 path Hilbert is a different object; invariance of an embedded subspace under every such ambient cutoff is not a new LQ-5 axiom and is not the route used in Theorem 2.1.

## 4. Exact status boundary after this correction

| Original M12/LQ-5 item | Correct status |
|---|---|
| Full original physical-Hilbert finite lower spectral support | **PASS_GLOBAL** by Theorem 2.1 |
| Self-adjoint M11 Stone generator and physical-time group | INHERITED CLOSED; not reopened |
| Physical-Hilbert spectral projections and cutoff strong exhaustion | CLOSED |
| Finite trace of every bounded spectral window under original \(\tau_L\) | Separate trace-realization question |
| Finiteness/representation of every original admitted compatible closed pairing | Separate original LQ-5 item; do not infer it merely from lower boundedness |
| Finite Euclidean heat trace and equality with original Lorentzian trace | Separate downstream trace-class/Euclidean realization question |
| Original M12/LQ-5 aggregate | Do not upgrade from item 1 alone; assess its remaining original clauses independently |

The lower-bound theorem does not imply trace-classness. In particular, \(\widehat H_\Sigma\ge c_\Sigma I\) makes \(e^{-\beta(\widehat H_\Sigma-c_\Sigma I)}\) a bounded positive contraction for \(\beta\ge0\), but does not by itself make it trace class. The remaining original LQ-5 pairing and trace clauses must be judged separately, with no invented owner-form axiom or extra M11 gate.

## 5. Non-regression and correction of the previous report

The following statements in the previous 2026-12-10 version are withdrawn and superseded:

- “M11 group stability in source-energy form norm = OPEN” as a new proof task;
- “M12 physical-Hilbert energy cutoff density = OPEN” as a new proof task;
- “same-carrier closed quadratic-form identity = OPEN” as a new proof task;
- a proposed F1/F2 proof order that would rebuild those completed inputs.

No M11 proof is reopened. No Stone group, physical generator, M6 Hamiltonian, dense form core, form-norm stability, or already-established M12 Hilbert cutoff is recomputed. No B3/R1/owner receiving work is restarted. The current operation is the direct comparison of the complete D37 nonnegative energy multiplier with the **compressed** M12 source-energy form, followed by the already-established Stone-form identity.

The comparison also avoids an invalid claim: the uncompressed path-space multiplier and the M12 physical-space generator are not literally equal operators on different Hilbert spaces. Their correct relation is the isometric-embedding compression and the same-carrier form identity.

## 6. Controlling repository inputs

- **CCE test/gravity/GBC-U2-M12-UGS-EMBEDDED-CORE-ENERGY-COMPRESSION-AND-CYLINDER-PHASE-ACTION-TEST-2026-12-07.md** — complete D37 source-energy multiplier, M8 line lift, M12 compressed source-energy form, and conditional cut readout.
- **CCE test/gravity/GBC-U2-M12-M9-COMPATIBLE-WORD-GRAM-CLOSURE-AND-UGS-ENERGY-TO-STONE-IDENTIFICATION-AUDIT-2026-12-07.md** — positive multiplication operator on the complete D37 path carrier and the carrier distinction.
- **CCE test/gravity/GBC-U2-M12-M11-ORIGINAL-TAU-CYLINDER-QUADRATIC-FORM-AND-M6-M7-BRIDGE-REDUCTION-2026-12-07.md** — original \(\tau_L\) Stone quadratic form; M11 reused as closed input.
- **CCE test/gravity/GBC-U2-M12-M11-UGS-JOINT-CYLINDER-INSERTION-IDENTITY-2026-12-07.md** — M11/UGS/M6 common-core composition; M11 inherited, not reopened.
- **CCE test/gravity/GBC-U2-M12-M6-RECEIVING-TO-STONE-CORE-REPRESENTATION-AND-LQ5-CLOSURE-DECISION-2026-12-07.md** — complete M6 Hamiltonian and M11 Stone input reused without reproof.
- **CCE test/gravity/GBC-U2-M11-M12-M3M5-M11-FIXED-CUT-EXACT-CYLINDER-IDENTIFICATION-AND-HAMILTONIAN-BACKSUBSTITUTION-2026-12-08.md** — physical parameter \(t=\tau\), exact fixed-cut cylinder and full M6 Hamiltonian back-substitution.
- **CCE test/Books/UGS-Special-Edition_Part-3_Chapter-12_M11-M12_Endogenous-Stone-Generator-Spectral-Measure-Finite-Contraction_Revision-1.1_2026-12-09.md** — M11 Stone generator/M6 Hamiltonian closure, PVM, and physical-Hilbert spectral cutoff strong convergence.
- **CCE test/gravity/GBC-U2-M12-A11_SameCarrier_Lorentzian_Trace_Spectral_Projection_and_Euclidean_Identity_2026-12-05.md** — abstract same-carrier trace/spectral theorem; lower bound and trace-class consequences kept distinct.

**Final corrected result:** M11 is an inherited closed input; M12 form stability, original physical-Hilbert cutoff density and the same-carrier closed-form identity are not reopened. The D37 nonnegative multiplication operator is compared with the M11 physical generator through the existing M12 compression, not by conflating their ambient Hilbert spaces. The inherited form identity gives the full-space bound
\[
\boxed{\widehat H_\Sigma\ge c_\Sigma I_{\mathcal H_\Sigma^{phys}}.}
\]
This closes the first original LQ-5 item. It does not, by itself, close the separate finite-pairing and Lorentzian/Euclidean trace clauses.
