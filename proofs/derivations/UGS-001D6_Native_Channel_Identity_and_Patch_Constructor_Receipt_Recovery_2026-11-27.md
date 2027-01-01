# UGS-001D6 — Native Channel Identity and Patch Constructor Receipt Recovery

**Date:** 2026-11-27  
**Branch:** `research/cce-088-first-connector-bridge`  
**Target:** W2.w2 / (M_D,pi_*,N=101,p=0) / third-generation T/P frontier  
**Boundary:** D5 PASS payload, d3 hash, local geometry and 105-owner census are inherited unchanged; no reruns.

## 0. Governing correction: prove the generator, not enumerate points

D6 follows the structural principle:

> The object to recover is the deterministic mathematical rule by which an upper-level source state generates lower-level parent handles, successor slots, channels and patches. Concrete IDs and receipts are witnesses that the rule was instantiated correctly; they are not substitutes for the rule.

The target architecture is
\[
s\longmapsto \mathsf P(s)
\longmapsto \mathsf S(\mathsf P(s))
\longmapsto \mathsf C(s)
\longmapsto \mathsf A(s),
\]
where \(\mathsf P\) is the active-parent constructor, \(\mathsf S\) the successor-slot constructor, \(\mathsf C\) the typed channel constructor, and \(\mathsf A\) the parent-dependent patch constructor. Every map must preserve source history, branch/action slot, physical component lineage, owner identity, and the common source denominator.

## 1. What the existing results already prove

### 1.1 CCE-271: abstract channel and kernel contract

CCE-271 fixes a finite frontier channel as
\[
i=(\text{active-parent-ID},\text{successor-slot-ID}),
\]
with Borel candidate patches \(A_i(s)\), \(\operatorname{diam}A_i(s)<\epsilon\), canonical old-owner quotienting before frontier expansion, a joint fresh-owner incidence partition, and one common conditional denominator \(Z_\epsilon(F)\). It also specifies that unresolved aliases and incomplete payloads remain typed residuals.

This is the theorem-level contract. Its original ledger explicitly says actual source IDs and candidate patches on every frontier were not materialized. Thus it does not itself instantiate the D4 channels.

### 1.2 Active-parent identity rule recovered from FINAL-020

The FINAL-020 builder reconstructs source-native parent identities by the deterministic address rule
\[
\begin{aligned}
f&=\texttt{source-cell}/\texttt{pre:event},\\
p&=f/\texttt{physical-root:}r,
\end{aligned}
\]
where \(r\) is the canonical physical component root in the authenticated pre-event snapshot. The identity is bound to the mother source, history/source cell, event, snapshot hash and component lineage.

For the four archived CCE-260 histories this produced 19 pre-event frontiers and 25 active-parent records. In W2 it includes the pre-event frontiers \(eD,eP,eQ,eT,eA,eCD\). This is a real deterministic parent-ID construction rule on that registered domain.

**Scope boundary:** the rule is not automatically a constructor receipt for D4's later \(e12_T,e12_P\) parent states. Those are distinct branch-specific post-birth states, and the FINAL-020 pre-event registry does not serialize their active-parent handles. A shared d2 primitive owner does not collapse the full T/P parent-state identities.

### 1.3 Successor-slot rule: schema example found, D4 identity still missing

CCE-272 supplies explicit fields such as
\[
(\texttt{frontier.channel.0},
\texttt{W2.w2/pre:eD/physical-root:a0},
\texttt{CCE272.slot.a0.0}).
\]
Its verifier checks these supplied parent and slot IDs and uses the ordered channel IDs in a deterministic frontier-hash seed. It does **not** infer a successor-slot ID from matching endpoints or pointers.

CCE-273's recursor records action slots such as \(T:C\) and \(P:C\), while CCE-230 records the branch occurrences
\[
\texttt{OCC.T.d2|d3.after-e12_T-C},\qquad
\texttt{OCC.P.d2|d3.after-e12_P-C}.
\]
These are valuable structural lineage fields, but the inspected artifacts do not identify them as the original CCE-271 successor-slot IDs for the D4 channels. Therefore no slot token is synthesized from event names, geometry IDs or pointer strings.

## 2. General parent-affine patch constructor recovered

CCE-272's materializer gives a precise Borel affine construction:
\[
\boxed{
A_i(s)=x_{p(i)}(s)+\epsilon
\left(c_i+[-h_i,h_i]\right),
}
\]
with rational center offset \(c_i\) and half-width vector \(h_i\). The exact frontier hash seed binds the mother-source ID, source-snapshot hash, ordered channel IDs, constructor version/rule tag and per-channel offsets.

This is the desired *form* of a deterministic upper-to-lower construction: the parent state supplies \(x_{p(i)}(s)\); the registered constructor supplies the rational offset and width; the output is a Borel parent-dependent patch. The constructor is reusable as a structural interface.

D4's common patch is compatible with the one-parent specialization
\[
A_3(s)=x_{d_2}^0(s)+\epsilon
\left((1,1/10,0)+[-10^{-4},10^{-4}]^3\right).
\]
But compatibility is not provenance. CCE-272 and FINAL-020 explicitly label their own patches as newly chosen candidate patches, not original W2 DHM selector domains. Neither artifact is the original invocation that generated D4's \(A_3\).

## 3. Formal D4 target crosswalk

| D4 branch | Parent event / geometry | Successor event / geometry | Native active-parent ID | Native slot ID |
|---|---|---|---|---|
| T | \(e12_T\) / `occ:f8849d7f4b9969a66481bf2c` | \(e23_T\) / `occ:bd5d775bd1f93b40aedf52e4` | OPEN | OPEN |
| P | \(e12_P\) / `occ:1981b30e4ec31fd6a9c8fd08` | \(e23_P\) / `occ:9c2fb251f920e27b7222d0c1` | OPEN | OPEN |

Both rows retain the same d3 primitive owner pair
\[
(\mathrm{REL}@43c2f52483a83027278d,
\mathrm{BIRTH.V}@3a2322b67b711aea1fd8),
\]
but their parent event/geometry and successor occurrences remain branch-distinct.

The required common-patch identity is not merely equality of numerical boxes at one point. It is a source-native commuting condition:
\[
\begin{CD}
s_{d2} @>{\text{parent constructor}}>> x_{d2}^0(s)\\
@V{\text{T/P branch projections}}VV @VV{\text{same parent anchor}}V\\
(p_T,p_P) @>{\text{patch constructor}}>>
(A_{i_T}(s),A_{i_P}(s))
\end{CD}
\]
with the same canonical parent anchor, same offset/half-width rule and same constructor version/hash, yielding
\[
A_{i_T}(s)=A_{i_P}(s)=A_3(s)
\]
as an identity of Borel source-dependent maps, not just a pointwise numerical coincidence.

The D4/FINAL-087 records establish the shared d2/d3 owner and paired pointer genealogy. They do not contain the native CCE-271 channel IDs or the original constructor input/output receipt required to certify this commuting diagram.

## 4. D6 gate verdict

| Structural obligation | Verdict | Reason |
|---|---|---|
| CCE-271 abstract channel contract | **PASS** | Native pair schema and joint-kernel obligations explicit |
| Active-parent ID generation rule | **PASS on FINAL-020 domain** | Deterministic source-cell/event/component-root address rule |
| D4 \(e12_T/e12_P\) active-parent IDs | **OPEN** | Later branch-specific parent-state handles absent |
| Successor-slot ID schema | **PASS example only** | CCE-272 accepts explicit typed slot IDs |
| D4 successor-slot IDs | **OPEN** | No native slot receipt in CCE-271/230/FINAL-087 |
| General parent-affine patch constructor | **PASS as reusable schema** | CCE-272 exact rational Borel affine map |
| D4 common \(A_3(s)\) original constructor receipt | **OPEN** | Only semantic specialization recovered |
| Full D4 source-native kernel promotion | **OPEN** | Native D4 parent/slot and common-patch receipts not joined |

## 5. Exact remaining source request

The next retrieval target is **one original producer record**, not a new pointwise census: the serialized source-native constructor output for the post-\(e12_T/e12_P\) paired frontier. It must carry:

1. the immutable T/P parent-state IDs and source snapshot hashes;
2. active-parent handle IDs and canonical component lineage;
3. successor-slot IDs with sheet, action, segment and pointer lineage;
4. constructor name/version/commit and exact input-payload hash;
5. the ordered channel-to-patch output map;
6. a shared-parent binding showing both patches use the same canonical \(x_{d2}^0(s)\), offset and half-width rule;
7. the output patch receipt/hash.

Acceptance requires replaying that declared constructor from the original input and reproducing the channel IDs, slot IDs, common \(A_3(s)\) binding and output receipt. If the original input or producer is absent, the corresponding obligation remains OPEN. No endpoint-based aliasing, post hoc token synthesis, or pointwise replacement is permitted.

## 6. Nonclaims and preserved state

- No D5 \(Y_D/F_2\), d3 hash, local geometry or 105-owner census rerun.
- CCE-272's pre-eD selected frontier is not identified with D4's e12 T/P frontier.
- CCE-273 action labels \(T:C/P:C\) are not promoted to CCE-271 slot IDs.
- No original patch receipt or native D4 IDs fabricated.
- No all-parent W-family exhaustion or global kernel closure claimed.
- No Actions/runner invoked; no HCWS theory files modified.
- All D6 outputs are confined to `CCE test/`.
