# UGS-001D7 — Paired Parent-State Constructor Recovery

**Date:** 2026-11-27  
**Branch:** `research/cce-088-first-connector-bridge`  
**Target:** (M_D/\pi_*/N=101/p=0/W2.w2), paired post-(e12_T/e12_P) frontier feeding (e23_T/e23_P)  
**Boundary:** D5 payload, 105-owner census, d3 canonical hashes and geometry remain frozen; no rerun.

## 0. Executive verdict

**PARTIAL_STRUCTURAL_RULE_RECOVERED — ORIGINAL_PAIRED_PARENT_PRODUCER_RECEIPT_OPEN.**

The repository contains authoritative pieces of the construction architecture, but the inspected CCE test artifacts do not contain one original serialized producer invocation/output that joins all seven requested fields for the paired D4 frontier.

The decisive distinction is:

- **Recovered rule layer:** CCE-294 defines the full typed C/O occurrence-key grammar; XB03D gives the exact structured keys and directed d2 pointer transition for (e12_T\to e23_T) and (e12_P\to e23_P); XB03K supplies the all-source tagged Borel generator/residual interface; CCE-271 defines the abstract channel pair and common-kernel contract.
- **Recovered witness layer:** FINAL-087/089B preserve the two branch-specific event geometry IDs, pointer lineage, shared d2/d3 owner references, and the selected paired local frontier.
- **Not recovered:** immutable post-(e12) parent-state IDs and snapshot hashes, explicit CCE-271 successor-slot IDs, original constructor invocation/input hash, ordered channel-to-patch output map, common (x_{d2}^0(s)) parent-binding receipt, and original patch output receipt/hash.

No modern or adjacent producer has been relabelled as the historical D4 producer. In particular, the CCE-280 extractor is a different q12 finite two-owner family; the P1 modern W2 producer explicitly identifies itself as a modern reconstruction with producer-issued IDs, not historical recovery; and XB03I is a source-term pairing intake producer, not the e12 parent-frontier constructor.

## 1. Authoritative structural contract recovered

### 1.1 Source-state and Borel generator layer — XB03K

XB03K Theorem K1 gives a Borel totalization of the five-sector W-family source into branch-tagged history records or explicit source-preserving residual records. It keeps all terms under the single (\nu_3^Y) and (D_3(Y)), and expressly does not claim that selector-not-materialized residuals vanish or that all W-family dynamic histories are exhausted.

This is the right universal generator architecture for the structural theorem: a source state is routed through a registered Borel constructor where one exists; otherwise its marks/owners are preserved in a typed residual. It is not itself a serialized invocation receipt for the D4 paired frontier.

### 1.2 Event/occurrence transducer — CCE-294 and XB03D

CCE-294's source-occurrence identity is not a geometry hash alone. Its typed key includes the mother source, source variable/primitive owner, event ID, sheet/action, ordered labels, incoming segment/pointer pair, and unique incoming-lower-root branch.

XB03D instantiates this grammar for the four directed occurrences:
[
\begin{aligned}
\kappa_{12,T}&=(W2.w2,\mathrm{birth}(d_2),\mathrm{owner}(d_2),e12_T,T,C,(d_1,d_2),\mathrm{in}_{12,T},\tau_-),\\
\kappa_{23,T}&=(W2.w2,\mathrm{birth}(d_3),\mathrm{owner}(d_3),e23_T,T,C,(d_2,d_3),C(\kappa_{12,T},d_2),T:d_3\text{-birth-line},\tau_-),\\
\kappa_{12,P}&=(W2.w2,\mathrm{birth}(d_2),\mathrm{owner}(d_2),e12_P,P,C,(d_1,d_2),\mathrm{in}_{12,P},\tau_-),\\
\kappa_{23,P}&=(W2.w2,\mathrm{birth}(d_3),\mathrm{owner}(d_3),e23_P,P,C,(d_2,d_3),C(\kappa_{12,P},d_2),P:d_3\text{-birth-line},\tau_-).
\end{aligned}
]
The exact incoming pointers are:
- T (e12_T): (T:d_1\)-after-(eD)-C and (T:d_2\)-birth-line;
- P (e12_P): (P:d_1\)-after-(eCD)-C and (P:d_2\)-birth-line.

The C transducer advances both endpoint pointers to (C(\kappa,\ell)). Because no intervening same-sheet action updates d2, XB03D proves the exact directed equalities
[
\mathrm{out}_{d_2}(e12_T)=\mathrm{in}_{d_2}(e23_T),\qquad
\mathrm{out}_{d_2}(e12_P)=\mathrm{in}_{d_2}(e23_P).
]
These are exact structured pointer equalities on the registered XB01 cell. They are not byte-level parent-state snapshot receipts and do not create native CCE-271 slot IDs.

### 1.3 Channel and patch interface — CCE-271/272

CCE-271 fixes a channel as
[
i=(\text{active-parent-ID},\text{successor-slot-ID}),
]
with Borel (A_i(s)), diameter below \(\epsilon\), a common residual source/common denominator, owner quotienting and typed residual preservation.

CCE-272 provides a reusable exact-rational parent-affine patch materializer and explicit slot-ID input schema. It verifies supplied IDs and binds ordered channel IDs into its hash seed; it does not infer D4 successor slots from endpoint or pointer equality. Its sample pre-eD frontier is not the post-(e12_T/e12_P) D4 frontier. Therefore CCE-272 is an interface/schema precedent, not the historical D4 invocation.

## 2. The closest candidate producers and why none is the original D4 producer

| Candidate | Authoritative contribution | Exclusion from D7 target |
|---|---|---|
| XB03D | Exact W2 three-generation structured occurrence keys and d2 pointer joins | No immutable post-e12 parent-state ID/snapshot hash, no explicit successor-slot token, no patch constructor receipt |
| XB03K | Full-source W-family Borel tagged generator and residual conservation | Generator theorem/interface, not the serialized D4 producer invocation |
| CCE-272 materializer | Exact rational parent-affine patch constructor schema and hash-seed contract | Different pre-eD selected frontier; explicit slots are inputs, not derived for D4 |
| FINAL-020 builder | Deterministic pre-event active-parent address rule on its registered CCE-260 domain | Does not cover branch-specific post-e12 T/P parent states |
| CCE-280 successor-parent extractor | Finite q12 two-owner successor-parent extraction | Different input family and denominator; not D4 e12 frontier |
| P1 modern W2 producer | Byte-exact modern three-generation parent/no-op serialization interface | Explicitly `MODERN_SOURCE_NATIVE_RECONSTRUCTION_NOT_HISTORICAL`; producer-issued modern namespace |
| XB03I source-term producer | Fail-closed numerator/normalizer term pairing interface | Does not generate event parent states, successor slots or patches |
| FINAL-087 / FINAL-089B | Exact local branch event/pointer/geometry witnesses | Witness registries, not original constructor source/input/output receipt |

## 3. Seven-field recovery ledger

| Required field | D7 finding | Status |
|---|---|---|
| 1. Immutable T/P parent-state IDs and snapshot hashes | Parent event and geometry IDs are present; complete post-e12 state object IDs and source snapshot hashes are not exported | **OPEN** |
| 2. Active-parent handle and component lineage | CCE-294 occurrence grammar and XB03D component/pointer lineage are explicit; no D4 active-parent handle IDs | **PARTIAL / OPEN** |
| 3. Successor-slot ID plus sheet/action/segment/pointer lineage | Sheet/action, ordered labels, segment/pointer lineage and branch occurrences are explicit; native CCE-271 slot IDs absent | **PARTIAL / OPEN** |
| 4. Constructor name/version/commit and exact input payload hash | Several adjacent builders have versions/hashes, but none is authenticated as the D4 parent-frontier producer | **OPEN** |
| 5. Ordered channel-to-patch output map | No original ordered map from the T/P channel pair to D4 patch receipts found | **OPEN** |
| 6. Shared (x_{d2}^0(s)) parent binding | CCE-230 gives the actual d3 insertion dependence on (x_{d2}^0); D4's common patch is mathematically compatible, but no constructor-level shared-parent binding receipt | **PARTIAL / OPEN** |
| 7. Original output patch receipt/hash | No original D4 constructor output receipt/hash found | **OPEN** |

## 4. What is now a reusable structural proposition

The evidence supports the following **conditional construction proposition**, not yet the D4 producer-instantiation theorem.

Let (s) be a registered source state in the Borel domain of a W-family constructor. Suppose the source-native record contains:
1. the immutable source/snapshot identity and parent component lineage;
2. a deterministic active-parent map (P(s));
3. a deterministic sheet/action/ordered-label/pointer transducer (S(P(s),\theta));
4. explicit successor-slot records (q\in Q(P(s),\theta));
5. a Borel parent-patch rule (A_q(s)=x_{P(q)}(s)+\epsilon(c_q+[-h_q,h_q]));
6. a single canonical parent-anchor map shared by the paired T/P projections.

Then the ordered channel map
[
s\mapsto
\bigl((P_T(s),q_T(s),A_{q_T}(s)),
(P_P(s),q_P(s),A_{q_P}(s))\bigr)
]
is Borel whenever its component constructors are Borel. If the shared-anchor receipt proves
[
x_{P_T}(s)=x_{P_P}(s)=x_{d_2}^0(s),quad
(c_T,h_T)=(c_P,h_P),
]
then
[
A_{q_T}(s)=A_{q_P}(s)
=x_{d_2}^0(s)+\epsilon(c+[-h,h])
]
as an identity of source-dependent Borel maps.

**This proposition describes the correct constructor theorem and its proof obligations.** It does not assert that the original D4 producer satisfies the hypotheses: the immutable producer/input/output receipts are exactly what remains missing.

## 5. Exact remaining producer intake — no substitute generation

The only admissible next evidence is the original producer package or its immutable serialized receipt containing, in one provenance chain:

- producer repository/path, immutable commit/blob, executable/version and dependencies;
- canonical input bytes and SHA-256, including T/P parent-state IDs and snapshot hashes;
- active-parent handles and component-root lineage;
- explicit successor-slot IDs with sheet/action/segment/pointer fields;
- ordered channel-to-patch map;
- common (x_{d_2}^0(s)) binding and shared offset/half-width rule;
- canonical output bytes, output receipt/hash and an independent replay procedure.

The replay must regenerate the same typed IDs, ordered map, common-parent binding and output hash. A modern reconstruction, a newly minted namespace, a geometry-only alias, or a numerical equality at one source point is not an admissible substitute.

## 6. Frozen evidence and nonclaims

- D5's (Y_D/F_2) payload, 105-owner census, d3 hash and geometry are inherited without modification or rerun.
- D4's two branch geometries and shared d3 primitive owner remain as previously registered.
- No CCE-272 pre-eD ID is mapped onto a D4 post-e12 parent.
- No (T:C/P:C) action label is promoted to a CCE-271 successor-slot ID.
- No modern P1/CCE-280 producer is relabelled as historical D4 provenance.
- No source point is enumerated, no new ID is minted, no runner/Actions is invoked, and no HCWS theory file is modified.
- No all-parent W-family exhaustion, full source-native kernel, or global closure is claimed.

## 7. D7 gate verdict

**D7 remains OPEN at the original-producer instantiation gate.** The structural generator/occurrence/patch contracts are now cross-linked and reusable; the exact D4 producer invocation and its paired parent-state/slot/patch receipts have not been recovered from the authoritative records inspected.

