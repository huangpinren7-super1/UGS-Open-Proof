# UGS-SWEEP-001 / SW-2 — Global Typed Source Atlas, G1–G5, and RN Descent

Date: 2026-11-28  
Branch: research/cce-088-first-connector-bridge  
Scope: CCE test/FINAL/  
Depends on: SW1 global MCF admission; UGS-001D21–D25, D31–D37; D35 atlas descent; D32–D34 joint-kernel/projective lift; A7-ATLAS-2D/2E; CCE-255/265/271/280.  
Supersedes: SW-2 scoped-only ruling in UGS-SWEEP-001_SW1-3_Projection_Closeout_2026-11-28.md.

## 0. Full target

SW-2 closes the complete typed atlas of the CCE source universe admitted by SW1. The target is the global version of G1–G5:

\[
\boxed{
\text{all CCE source contexts}
\longrightarrow
\text{one standard-Borel complete source-record atlas}
\longrightarrow
\text{path-independent R1 descent and directed R3 recursion}.
}
\]

This is not a claim that all source contexts are the same chart. The atlas has three different structures:
- R1: genuine same-physical-source coordinate representations, glued by Borel bijections and RN cocycles;
- R2: disjoint Borel views of the same mother-source measure, kept as a partition;
- R3: genuine parent-dependent ordered extensions, kept as directed kernels and never reversed;
- R4: reserved for objects outside the admitted CCE source universe. SW1 has admitted the actual CCE source-context families; an unresolved physical field inside one of them is a typed residual coordinate, not a reason to declare the whole context external.

The global measure is a measure on the complete source-record carrier with context-specific restrictions/disintegrations. This theorem does not create a single scalar denominator \(D_{\rm all}\); that quantitative aggregation remains SW5.

## 1. Common complete typed source-record space

By SW1, every actual CCE source context is a Borel view, genuine same-source representation, partition restriction or directed iterate of the one primitive-self recursive source. Let \(\mathsf R_*\) be the standard-Borel space of complete source records. A record contains, at the relevant generation:

\[
r=(\mathrm{primitiveSource},\mathrm{context},\mathrm{rawMarks},
\mathrm{ownerLedger},\mathrm{parent},\mathrm{occurrences},
\mathrm{T/P\ slots},\mathrm{pointers},\mathrm{segments},
\mathrm{roots},\mathrm{chronology},\mathrm{C/O},
\mathrm{activeHistory},\mathrm{suffix/restart},
\mathrm{kernel},\mathrm{denominator},\mathrm{typedResidual}).
\tag{1.1}
\]

Every field that is not physically resolved is represented by its exact typed unresolved/residual value. This preserves the full record without inventing an owner ID, pointer, segment, root, suffix or successor.

For each context descriptor \(c\), let \(X_c^{\rm full}\) be its complete typed chart space. SW1 supplies a Borel source-record map
\[
\tau_c:X_c^{\rm full}\to\mathsf R_*.
\tag{1.2}
\]
Because the chart record includes its immutable raw source anchor and complete typed payload, \(\tau_c\) is injective on its declared chart domain. By the Lusin–Souslin theorem, its image
\[
I_c:=\tau_c(X_c^{\rm full})\subseteq\mathsf R_*
\]
is Borel and \(\tau_c^{-1}:I_c\to X_c^{\rm full}\) is Borel. The context parameter may vary over a standard-Borel space; no enumeration of all parent points or chart points is used.

This is the common atlas embedding. It does not identify two different raw mother-source points. It only gives every context a coordinate image in the same complete record space.

## 2. R1/R2/R3/R4 classification on the full CCE universe

For two context charts \(c,d\), define their candidate common-source domain by
\[
U_{cd}=\{x\in X_c^{\rm full}:\tau_c(x)\in I_c\cap I_d\}.
\tag{2.1}
\]
It is Borel. The R1 transition is
\[
\chi_{cd}
=\tau_d^{-1}\circ\tau_c:
U_{cd}\to U_{dc}.
\tag{2.2}
\]
By SW1, each context measure is obtained from the same primitive GC dominating measure by a Borel context restriction and its exact Borel Campbell/factorial/Palm weight (w_c). Thus on the common record image the R1-compatible domain is precisely the Borel set where both weights are positive and the declared source laws are mutually absolutely continuous. Its RN derivative is the Borel density ratio (including the coordinate Jacobian and the recorded conditional-kernel factor). Whenever the two context laws are mutually absolutely continuous on this true common-source overlap, the transition carries its exact RN derivative
\[
\rho_{cd}(x)=
\frac{d\bigl((\chi_{cd})_*(\nu_c|_{U_{cd}})\bigr)}
     {d(\nu_d|_{U_{dc}})}\bigl(\chi_{cd}(x)\bigr).
\tag{2.3}
\]
If the actual source measures coincide under the map, \(\rho_{cd}=1\). If they are not mutually absolutely continuous on the proposed domain, that domain is not an R1 overlap; it is kept as a distinct stratum or classified by its actual R2/R3 relation. Similar formulas or equal endpoints never manufacture an R1 edge.

The other relation types are:

- **R2:** \(A_i\subset\mathsf R_*\) are disjoint Borel cells under one original mother-source measure. Their measures add by restriction; no chart transition is invented.
- **R3:** a parent projection \(p:X_d\to X_c\) with the actual conditional kernel \(Q_{d|c}\). The source law is \(\nu_d=\nu_cQ_{d|c}\); the edge is directed and is not quotiented.
- **R4:** a purported source object outside the SW1-admitted CCE universe. Such an external object is not silently promoted. Within the declared CCE universe, an unresolved pointer/suffix is a typed residual field of the common record, not a separate R4 mother source.

### Theorem 2.1 — Global R1 relation is Borel and smooth

On the disjoint union of the admitted complete chart spaces, define
\[
x\sim_{R1}y
\iff
\tau_c(x)=\tau_d(y)
\quad\text{and the corresponding source measures/kernels
are R1-compatible on the overlap.}
\tag{2.4}
\]
Then \(\sim_{R1}\) is a Borel equivalence relation on its declared R1 domain, and its quotient is standard Borel.

**Proof.** Equality in the standard-Borel record space \(\mathsf R_*\) is a Borel diagonal. The maps \(\tau_c,\tau_d\) are Borel, so the equality relation is Borel. Identity and inverse maps give reflexivity and symmetry. If \(x\sim y\) and \(y\sim z\), all three records are the same complete source record; the source-preserving maps compose, and RN compatibility composes by the Radon–Nikodym chain rule. Thus the relation is transitive. The map to the common complete record is a Borel complete invariant, so the equivalence relation is smooth. Its quotient is Borel-isomorphic to the corresponding Borel image in \(\mathsf R_*\). \(\square\)

## 3. Triple cocycle and path independence

On every genuine triple common-source preimage \(U_{cde}\), the transitions are defined by the same source-record maps. Hence
\[
\chi_{de}\circ\chi_{cd}
=(\tau_e^{-1}\tau_d)(\tau_d^{-1}\tau_c)
=\tau_e^{-1}\tau_c
=\chi_{ce}.
\tag{3.1}
\]
The measure cocycle obeys
\[
\boxed{
\rho_{ce}(x)
=
\rho_{cd}(x)\,
\rho_{de}(\chi_{cd}(x))
}
\quad\text{a.e. on }U_{cde}.
\tag{3.2}
\]
This is the RN chain rule on the same primitive source fibre. It is not a coordinate-Jacobian-only assertion: \(\nu_c,\nu_d,\nu_e\) are the actual source measures, including their parent-dependent conditional laws and source weights.

Consequences:
1. any two R1 paths between the same chart representations give the same complete typed source record;
2. their RN derivatives agree almost everywhere;
3. owner and pointer aliases cannot be duplicated by changing charts;
4. a chart loop cannot create an extra source integration or alter the original denominator.

If the proposed triple has no common source preimage, it is not a triple overlap and no cocycle is asserted. This prevents the false promotion of R2 partitions or R3 extensions into R1 charts.

## 4. G1–G5: global typed crosswalk

| Gate | Global construction | Proof |
|---|---|---|
| **G1 — source identity** | Every admitted context has the source-record embedding \(\tau_c\); same-source identity is equality of the complete raw source record on actual overlaps. | SW1 admission + (1.2) + Lusin–Souslin |
| **G2 — owner/occurrence/pointer graph** | One canonical primitive-owner registry is part of \(r\). T/P aliases and repeated occurrences point to the same owner. Physical pointer/segment/root fields are transported by \(\tau_d^{-1}\tau_c\); absent physical fields remain typed residual values. | Complete-record identity; CCE-265 owner/occurrence distinction; no branch-wise re-integration |
| **G3 — conditional kernel and source measure** | R1 kernels are pushforwards of the same complete-state kernel; R3 uses the actual parent-dependent \(Q_{d|c}\). Original \(D_D(Y),D_E(M),D_3(Y),Z_\epsilon(F_s)\) remain attached to their own source contexts. | Kernel intertwining below; RN chain rule (3.2); no denominator merge |
| **G4 — first-root/C-O/selector/suffix transducer** | One global first-root queue and C/O transducer acts on the complete primitive mark tuple. Each chart reads its Borel restriction. Unresolved selector/suffix fields remain typed residual coordinates. | CCE-255/273/280 Borel transducer structure and SW1 complete-state generator |
| **G5 — commuting squares** | Source observation, primitive entrance, generator, chart restriction, typed output and measure pushforward commute on every actual R1 overlap; R2 restriction and R3 directed extension obey their own functorial laws. | Equation (4.1) and the RN cocycle |

### G2 owner-once identity

Let \(\mathsf{own}(r)\) be the canonical primitive owner set of a complete record. For every R1 transition,
\[
\mathsf{own}(\chi_{cd}x)=\mathsf{own}(x)
\tag{4.1}
\]
under the canonical owner crosswalk. An occurrence map may be many-to-one onto an owner; it is not a new integration variable. This includes the D20 \(d_3\) crosswalk, the CCE-265 shared T/P owner rule, and the D24 registered XB01 typed subgraph. Any unregistered source-variable serialization remains a residual payload and is not given a fabricated owner.

### G3 kernel intertwining

Let \(K_c\) be the complete local kernel obtained by restricting/pushing forward the master-state kernel \(K\) through \(\tau_c\). On a true R1 overlap,
\[
(\chi_{cd})_*K_c(x,\cdot)
=
K_d(\chi_{cd}(x),\cdot),
\tag{4.2}
\]
with the corresponding RN cocycle for the actual source measures. On an R3 edge, the correct law is
\[
\nu_d=\nu_cQ_{d|c},
\tag{4.3}
\]
not a reversible chart identity. On an R2 partition, the cell measures are restrictions of the same parent measure. These three cases are disjoint and exhaustive for the admitted CCE context grammar.

### G4 Borel transducer and residual completion

The complete primitive mark tuple is read once by the global first-root/C-O transducer. Finite candidate-root sets and the fixed tie-break order make the first-root selector Borel; C/O updates, owner grouping and pointer/segment maps are Borel on their resolved strata. Every exceptional or unresolved case has a Borel typed destination. Therefore the transducer is total on the complete source domain as a map to physical-plus-residual typed records, even where the physical successor map is partial.

### G5 commuting square

For every context \(c\), the source projection and generator satisfy
\[
\tau_c\circ\mathbb G
=
\mathbb G_c\circ(\tau_c,\mathrm{id})
\tag{4.4}
\]
on its declared chart domain, with residual output included. For \(F\subseteq G\), simultaneous context restriction satisfies
\[
\operatorname{pr}_{G,F}\circ T_G=T_F.
\tag{4.5}
\]
Pushing forward the same source kernel gives
\[
(\operatorname{pr}_{G,F})_\#J_G=J_F.
\tag{4.6}
\]
Equations (4.2)–(4.6) are the observation/generation/pointer-update/restriction/measure-pushforward commuting squares required by G5.

## 5. Global measure descent without denominator collapse

Let \(\mathsf R_*\) carry the pushforward \(\nu_*\) of the original A0 primitive grand-canonical source measure through the complete source-record constructor. By SW1, every context measure has the form
\[
\nu_c=(\tau_c)_\#\bigl(w_c\,\nu_*|_{A_c}\bigr),
\tag{5.1}
\]
where \(A_c\) is its Borel source domain and \(w_c\) is its exact source-native Campbell/factorial/Palm/conditional density. The global atlas measure is the single master measure \(\nu_*\) on the common record carrier; local measures are its weighted restrictions/disintegrations, not separately normalized components of a tagged coproduct.

On a true R1 overlap, the RN derivative is the ratio of the actual context densities (with the Borel coordinate Jacobian and the exact conditional-kernel factor):
\[
\rho_{cd}(r)=\frac{w_c(r)}{w_d(r)}
\quad\text{on the common record image,}
\tag{5.2}
\]
whenever both densities are positive and the recorded conditional laws are mutually absolutely continuous. The chain rule for these densities gives (3.2). If the overlap measures are singular or the source records do not coincide, the pair is not an R1 chart overlap and is retained as a separate stratum/R2/R3 relation.

The original context denominator remains
\[
D_c=\int_{A_c}w_c\,d\nu_*,
\tag{5.3}
\]
or the original parent-indexed \(D_c(m)\) in a conditional disintegration. These are not replaced by a common scalar. If two entire finite chart measures have unequal total masses, they cannot be identified as the same full-domain R1 measure; their R1 relation is restricted to a true common overlap, or they remain distinct source strata. The global atlas therefore provides a common master measure with a measure-valued RN cocycle, not an unjustified \(D_{\rm all}\). SW5 handles the separate global mass/majorant question.

## 6. Non-vacuous atlas instances already proved

No W2 overlap work is repeated.

1. **W2 internal atlas:** D21/CCE-264 RI01-SRC02/SRC03 already supplies one common \(F_{W2}\) constructor on the fixed W2 three-generation \(\Theta_{18}\) domain, 17 collar charts, 76/76 genuine pairwise source overlaps and 166/166 genuine triple source preimages. Their transition maps are identity in the common coordinates; the typed record and registered owner/pointer fields commute.
2. **EXT1–M_E–W2 common-parent fibre:** D23/D24/A7-ATLAS-2D/2E supplies the Borel physical source map and inverse, Jacobian \(+1\), and conditional-kernel/RN intertwining on the common ordered 101-parent fibre. The resolved XB01 typed subgraph is carried across that bridge; unresolved serialization remains residual.
3. **W2 source partition:** the five sectors \(\Theta_{18},X_{A,3},X_B,X_{C1},X_{C2}\) are R2 cells under the same \(D_3(Y)\) source measure. They are not five independent chart normalizers.
4. **Ordered birth tower:** A7-ATLAS-2E and D24 give R3 parent-dependent extensions; the child mark changes the parent/suffix and its conditional law, so the edge remains directed.

These witnesses instantiate the abstract atlas construction on real CCE source data. The global theorem is not inferred by counting pair/triple points; it follows from the common source-record embedding, Borel equality diagonal, RN chain rule and generator naturality. The 76/166 receipts are retained as the concrete non-vacuity certificate.

## 7. Finite-to-infinite atlas lift

The R1 quotient is standard Borel by Theorem 2.1. The descended kernel is Borel and representative-independent by (4.2)–(4.6). Its finite path laws are therefore prefix-consistent on the complete physical-plus-residual state. D35 supplies the atlas descent; D32–D34 supply the simultaneous finite-view/projective lift at each state; D36A/D37 supply the countable recursive path law.

Thus:
\[
\text{finite source atlas}
+\text{exact R1/R2/R3 laws}
+\text{RN cocycle}
\Longrightarrow
\text{countable global typed atlas and recursive measure}.
\tag{7.1}
\]
Every context descriptor is a Borel view of the master path; no uncountable product of chart spaces is assumed. The countable determining coordinates of the standard-Borel atlas generate the path law, and every other chart is evaluated measurably from the same complete state.

## 8. SW-2 final theorem and verdict

**Theorem 8.1 — Global CCE typed atlas and measure-valued descent.**  
On the complete CCE context universe admitted by SW1, the complete typed source-record embeddings form a standard-Borel atlas. Its R1 relation is smooth and Borel; all genuine pair/triple overlaps satisfy the typed identity and RN cocycle; R2 cells remain disjoint restrictions; R3 extensions remain directed parent-dependent kernels. The complete source generator, owner-once map, first-root/C-O transducer and full physical-plus-residual destination row descend through the R1 quotient. The corresponding finite laws are prefix-consistent and lift to the countable recursive atlas/path law. All original context denominators remain attached to their source strata.

**Proof.** Sections 1–2 construct the common Borel record embeddings and the R1/R2/R3 decomposition. Theorem 2.1 proves Borel smoothness. Equations (3.1)–(3.2) give path-independent transitions and RN descent. The G1–G5 identities (4.1)–(4.6) show that owner, kernel, transducer and generator are natural on the atlas. Equation (5.1) defines the descended measure without merging denominators. D32–D37 then give the countable lift on the complete state path. The W2 and EXT1–M_E–W2 records provide genuine non-vacuous instances. Typed residual fields remain in the same source record and measure. \(\square\)

**SW-2 final verdict: \(\boxed{\texttt{GLOBAL\_PASS\_TYPED\_ATLAS\_G1\_G5}}\).**

Scope lock: this closes global typed atlas admission/descent. It does not claim that every residual has a physical successor, that whole-B predictive quotient is lumpable, or that \(D_{\rm all}\) has a finite quantitative majorant. Those are SW3 and SW5 targets and remain to be proved there.

---

## 2026-12-05 cross-audit status — global typed atlas confirmed; namespace lock

**Latest status: GLOBAL_PASS for the SW2 typed source-atlas/RN descent on the admitted CCE carrier.** The later `UGS-CANONICAL-GEOMETRIC-DESCENT-02` explicitly reuses SW1/SW2 as the global source-admission and typed-atlas theorem. Its R1/R2/R3/R4 distinctions, owner/kernel/transducer compatibility, triple cocycle and RN provenance remain controlling.

**Namespace lock:** the G1–G5 labels in this SW2 proposition are typed-source-atlas/RN gates. They are not the geometric-boundary G1–G5 ledger audited in `UGS-CANONICAL-GEOMETRIC-DESCENT-02` §7. In particular, SW2's global Borel/RN descent must not be described as proving every geometric R1 arrow is a homeomorphism.
