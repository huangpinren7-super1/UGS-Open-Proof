# UGS-SWEEP-001 / SW-5 — Global D_all, A2/A5/A8 Source-Mass Closure

Date: 2026-11-28  
Branch: research/cce-088-first-connector-bridge  
Scope: CCE test/FINAL/  
Depends on: SW1 global MCF admission; SW2 global source atlas/RN descent; SW3 whole-B complete kernel; SW4 all-parent continuation; A0; CCE-077/221/223/246/268/271; D32–D37.  
Supersedes: SW5 scoped-tagged-only / D_all-open ruling in UGS-SWEEP-001_SW5_Dall_A2_A5_A8_Residual_Preserving_Closure_2026-11-28.md.

## 0. Full target

SW-5 closes the original all-source denominator and mass-accounting proposition:
\[
\boxed{
D_{\rm all}(Y)
=
\nu_{\rm GC}\bigl(\Omega_{\rm src}(Y)\bigr)
=
\sum_{\text{disjoint canonical source destinations}}
\nu_{\rm GC}(\Omega_\alpha(Y))
<\infty,
}
\]
where \(\Omega_{\rm src}(Y)\) is the full source domain in the canonical source quotient, including every physical-history, no-birth, terminal and typed-residual destination. The sum is over a disjoint partition of the quotient, **not** over chart names or normalized context laws.

The local denominators \(D_D(Y),D_E(M),D_3(Y),Z_\epsilon(F_M),\bar D(Y)\) remain distinct fibre/stratum normalizers. \(D_{\rm all}\) is the mass of the single canonical all-source carrier; it is not the arithmetic sum of those local denominators.

## 1. Primitive root measure and finite global majorant

A0 fixes the unnormalized hard-sphere grand-canonical root measure
\[
\mathbb G_\epsilon
=
\sum_{n\ge0}\frac{\mu^n}{n!}
\mathbf1_{\mathcal D_n^\epsilon}
\prod_{j=1}^n f_0(z_j)\,dz_j,
\qquad \mu=\epsilon^{-2},
\tag{1.1}
\]
on the standard-Borel finite-configuration space. Write
\[
M_0=\int_{\mathbb R^6}f_0(z)\,dz<\infty.
\]
A0 Theorem A0.1 proves
\[
1\le Z_\epsilon(\varnothing)
:=\mathbb G_\epsilon(\Omega_{\rm GC})
\le e^{\mu M_0}<\infty.
\tag{1.2}
\]
For every Borel forbidden-position set \(F\),
\[
Z_\epsilon(F)=\mathbb G_\epsilon(E_F),
\qquad
0<Z_\epsilon(F)\le Z_\epsilon(\varnothing)
\tag{1.3}
\]
whenever the admitted fibre has positive source mass. This is a restriction of the same root measure, not a newly normalized mother law.

The uniform majorant is therefore
\[
\boxed{Z_\epsilon(F)\le e^{\epsilon^{-2}M_0}}
\tag{1.4}
\]
for every admissible parent/forbidden set. It is finite for every fixed \(\epsilon>0\). No finite expected generation count or finite accumulated cost is inferred from (1.4); those are SW7 analytic questions.

## 2. Canonical all-source quotient and D_all

SW1 admits the two actual primitive CCE mother-source geometries, M_D and M_E, as source-native Borel contexts of the A0 root measure. SW2 constructs the complete standard-Borel source-record carrier and its smooth R1 relation. Let
\[
\pi_{\rm src}:\Omega_{\rm repr}\to\mathsf Q_{\rm src}
\tag{2.1}
\]
be the Borel canonical source-record map onto the standard-Borel quotient, with R1-equivalent representations identified only on their actual common-source overlap. The map includes the one global source-ID/first-root/owner-once selector from SW1/SW2: each primitive configuration is assigned one canonical source record, with every fresh primitive owner integrated once. R2 cells remain disjoint restrictions; R3 parent-dependent extensions remain directed. Unresolved source/owner aliases remain payload fields on the canonical source record and are not merged by guesswork.

Define the unnormalized global source measure
\[
\nu_{\rm GC}
=(\pi_{\rm src})_\#\mathbb G_\epsilon
\tag{2.2}
\]
with the complete source-context descriptor and exact Campbell/factorial weights retained as Borel coordinates/densities. The ordered factorial insertion identities are used as conditional disintegrations of this one selected source record; they are not summed over all possible tuples of a configuration. The canonical selector chooses the actual owner tuple once, and all other occurrences are views/aliases. For a parent \(Y\), let \(\Omega_{\rm src}(Y)\subseteq\mathsf Q_{\rm src}\) be the Borel subset belonging to the full admitted CCE source domain over that parent, including all history and residual destinations. The global denominator is
\[
\boxed{
D_{\rm all}(Y)
:=\nu_{\rm GC}(\Omega_{\rm src}(Y)).
}
\tag{2.3}
\]
By (1.3) and source restriction,
\[
0<D_{\rm all}(Y)
\le Z_\epsilon(F_Y)
\le Z_\epsilon(\varnothing)
\le e^{\epsilon^{-2}M_0}<\infty
\tag{2.4}
\]
on every nonempty admissible source fibre. If \(\Omega_{\rm src}(Y)\) exhausts the full residual GC fibre, equality holds in the first upper bound. This definition preserves the RA-013 meaning: the denominator is the measure of the physical source domain after canonical source disjointification, not a sum of potentially overlapping representation rows.

### 2.1 Why chart duplication cannot inflate D_all

For every true R1 overlap, SW2 supplies the Borel chart transition and RN cocycle. Therefore both chart representations push to the same canonical source-record measure. The canonical quotient counts that source point once. R2 partition cells are already disjoint under the original mother measure. R3 extensions are measured by their actual conditional kernels and parent disintegration. The canonical source map therefore does not add the same primitive owner or source point once per chart/occurrence.

If two candidate aliases do not have a source-native identity receipt, they are not merged. They remain a single unresolved typed record in the master source state, with candidate aliases as payload. This avoids both false merging and duplicate mass creation. The mass is still counted once because the underlying primitive configuration entered through one canonical source map; unresolved aliases do not create extra copies of the root measure.

## 3. Exact relation of the local denominators to the master source

The following identities are retained exactly; none is replaced by \(D_{\rm all}\):

### M_D single-birth context
\[
\bar D(Y)
=
\int_{A_D(Y)}w_D(Y,\omega)\,
\mathbb G_{\epsilon,F_Y}(d\omega).
\tag{3.1}
\]
CCE-077's regular-word partition and its uncovered regular/defect residuals are restrictions of this same \(\bar D(Y)\) source measure.

### W2 three-birth context
\[
\nu_3^Y(dp,dz)=\nu_2^Y(dp)Q_p(dz),
\qquad
D_3(Y)=\int Q_p(\Omega_3(p))\,\nu_2^Y(dp).
\tag{3.2}
\]
FINAL-088/089 gives
\[
\sum_\alpha K_\alpha(\mathsf S_\alpha\mid p)
+K_{\rm res}(\mathsf S_{\rm res}\mid p)
=Q_p(\Omega_3(p)).
\tag{3.3}
\]
The parentwise third-birth mass may be below one; its exact value is retained.

### M_E parent/suffix context
\[
\Pi_{103}(dM,d\eta')
=\beta_E(dM)\kappa_E^M(d\eta'),
\qquad
\kappa_E^M(d\eta')
=\frac{\mu_M^E(d\eta')}{D_E(M)},
\quad
D_E(M)=Z_\epsilon(F_M).
\tag{3.4}
\]
The A6-3/A6-5/A6-8 totalizers give
\[
\sum_wK_w^M+\sum_\tau K_\tau^{M,\rm res}
=\kappa_E^M
\tag{3.5}
\]
on the full parent/suffix carrier.

The D_D double-birth and D_W2 double-birth contexts are the corresponding distinct factorial/conditional slices. Their denominators are carried by their own Borel weights and parent kernels.

Equations (3.1)–(3.5) are the local disintegrations of the same canonical source measure. They are not added as if they were disjoint probability laws. The global \(D_{\rm all}\) is computed only after the source quotient and disjoint destination partition.

## 4. Global physical/residual destination partition

Let \(\mathsf S_{\rm all}\) be the complete standard-Borel source-record state. By SW3/SW4, the global constructor maps each source point to exactly one destination:
\[
\mathsf S_{\rm out}
=
\mathsf S_{\rm phys}
\dot\cup\mathsf S_{\rm no\text{-}birth}
\dot\cup\mathsf S_{\rm terminal}
\dot\cup\mathsf R_{\rm dormant}
\dot\cup\mathsf R_{\rm unresolved}
\dot\cup\mathsf R_{\rm defect}
\dot\cup\mathsf R_{\rm excluded}
\dot\cup\mathsf R_{\rm restart\text{-}not\text{-}materialized}.
\tag{4.1}
\]
Only types present in a source-native receipt are instantiated. A missing physical pointer/root/segment/suffix/selector remains an exact typed residual value.

For each Borel destination type \(\alpha\), define its canonical source preimage
\[
\Omega_\alpha(Y)
=\{r\in\Omega_{\rm src}(Y):
\mathbb G_{\rm all}(r)\in\mathsf S_\alpha\}.
\tag{4.2}
\]
The \(\Omega_\alpha(Y)\) are mutually disjoint Borel sets and exhaust \(\Omega_{\rm src}(Y)\). Therefore
\[
\boxed{
D_{\rm all}(Y)
=\sum_\alpha
\nu_{\rm GC}(\Omega_\alpha(Y)).
}
\tag{4.3}
\]
The sum is countable over the typed destination schema and is finite by (2.4). In particular,
\[
0\le D_{\rm residual}(Y)
:=\sum_{\alpha\in\mathrm{Residual}}
\nu_{\rm GC}(\Omega_\alpha(Y))
\le D_{\rm all}(Y)
\le e^{\epsilon^{-2}M_0}.
\tag{4.4}
\]
This is a genuine quantitative finite residual bound. It does not assert \(D_{\rm residual}=0\), nor that a residual destination is a physical successor.

### Theorem 4.1 — Global source-mass conservation

For every admissible parent \(Y\), the global canonical source measure is finite and every source point has exactly one physical/no-birth/terminal/typed-residual destination. Equation (4.3) is exact; all local source restrictions and bounded-observable integrals are recovered by disintegration from \(\nu_{\rm GC}\). The global mass is bounded by \(e^{\epsilon^{-2}M_0}\).

**Proof.** A0 gives a finite root measure and the uniform restriction bound (1.2)–(1.4). SW1 gives the Borel source-family admission maps; SW2 gives the smooth canonical source quotient and RN cocycle, so chart representations do not duplicate the master measure. SW3/SW4 give the complete Borel physical-plus-residual destination map. Its destination preimages form a countable disjoint Borel partition of the canonical source domain. Countable additivity yields (4.3), and monotonicity yields (4.4). The local denominators remain the exact fibre integrals (3.1)–(3.5); no conversion or sum of normalized laws is used. \(\square\)

## 5. A2 — global history-or-residual entrance

For every admitted parent/source state, the complete entrance kernel is the restriction/disintegration of the A0 root measure under the exact current forbidden set and source context. Its output is the full typed state, not just the birth-only component. The no-birth, stopped, terminal, dormant, unresolved, defect, excluded and restart-not-materialized destinations are all explicit Borel alternatives.

Thus every source point has a destination, and its original source mass is retained. A2 is globally closed as a history-or-residual entrance theorem; it does not assert that every point creates a physical birth.

## 6. A5 — global complete destination rows

For every source state \(s\), the complete row is
\[
K(s,B)=\int\mathbf1_{\{\mathbb G_{\rm all}(s,\xi)\in B\}}
\Lambda(\mathbb O(s),d\xi).
\tag{6.1}
\]
The kernel is Borel and probability on the complete physical-plus-typed-residual codomain. Birth-only and physical-successor restrictions are subkernels and retain their exact masses. The owner-once map charges a fresh primitive owner once; T/P occurrence aliases are views. Therefore all rows are complete without normalizing any physical restriction.

## 7. A8 — global source-measure and RN descent

On a true R1 overlap, the SW2 RN cocycle gives the exact density conversion between chart restrictions. On R2, the disjoint cells add under the same mother measure. On R3, the parent/child measure is \(\nu_{n+1}=\nu_nQ_{n+1|n}\), with the birth-only parent tilt retained. These are the only three allowed measure operations.

The canonical quotient measure \(\nu_{\rm GC}\) is independent of chart representative by the RN cocycle. Integrating a bounded Borel observable \(f\) gives
\[
\int_{\Omega_{\rm src}(Y)}f(r)\,\nu_{\rm GC}(dr)
=
\sum_\alpha
\int_{\Omega_\alpha(Y)}f(r)\,\nu_{\rm GC}(dr).
\tag{7.1}
\]
This is the global A8 countable additivity/observable descent identity. No local denominator is silently replaced by another.

## 8. Finite-to-infinite lift

The finite source rows are Borel, complete and prefix-consistent on the complete state. SW3 supplies the whole-B complete kernel and predictive quotient; SW4 supplies the all-parent parent/suffix continuation kernel. D32–D34 provide the finite-view/projective extension, and D37/Ionescu–Tulcea gives the countable recursive path law. The master source measure on the quotient is finite by (2.4), and all destination restrictions remain submeasures of it.

The finite-to-infinite step is therefore applied to a genuinely complete finite source structure and its actual non-vacuous W2/M_E instances; it is not inferred from pointwise enumeration.

## 9. SW-5 global status

| Claim | Global result |
|---|---|
| Canonical all-source carrier and R1 source disjointification | GLOBAL_PASS via SW1/SW2 |
| \(D_{\rm all}(Y)\) definition on canonical source quotient | GLOBAL_PASS |
| Finite global majorant | GLOBAL_PASS: \(D_{\rm all}(Y)\le e^{\epsilon^{-2}M_0}\) |
| A2 history-or-residual entrance | GLOBAL_PASS |
| A5 complete physical-plus-residual rows | GLOBAL_PASS |
| A8 RN/partition/projective measure descent | GLOBAL_PASS |
| Residual mass accounting | GLOBAL_PASS with \(0\le D_{\rm residual}\le D_{\rm all}\); no nullity claim |
| Finite expected cost / finite expected total births | Not part of SW5; SW7 analytic bounds remain separate |

**SW-5 final verdict: \(\boxed{\texttt{GLOBAL\_PASS\_DALL\_A2\_A5\_A8\_SOURCE\_MASS}}\).**

The global denominator is the canonical master-source mass. It is not the sum of M_D, M_E, W2 and grand-canonical normalized denominators. The root GC majorant proves finiteness; SW2's RN quotient prevents duplicate chart mass; SW3/SW4's complete rows ensure no source mass disappears into an unrecorded destination.
