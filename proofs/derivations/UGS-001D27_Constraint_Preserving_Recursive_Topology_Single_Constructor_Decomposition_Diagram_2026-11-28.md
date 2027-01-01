# UGS-001D27 — Constraint-Preserving Recursive Topology and the Single Constructor Decomposition Diagram

- Date: 2026-11-28
- Branch: `research/cce-088-first-connector-bridge`
- Scope: CCE test / UGS / PG-3G-B
- Status: **TOPOLOGICAL FORMALIZATION ESTABLISHED; GLOBAL TOPOLOGICAL GRI AND MCF ADMISSION OPEN**
- This is a new CCE test result only. No frozen SCG/HCWS theory file is modified. No runner or Actions used.

## 0. Mathematical correction

The SCG meaning of a genuinely nontrivial generated structure is not merely that an algebraic expression has a nonzero summand. A structure is retained only if it is:

1. admissible under the actual constraint rules;
2. preserved by the recursive generation/re-entry operations;
3. topologically organized in a way that the allowed recursion cannot tear apart;
4. not an artefact of a single finite-depth truncation or visible-label presentation.

Accordingly, the primary PG-3G-B language should be **constraint-preserving recursive topology**. Operator-algebra irreducibility remains a powerful representation-level consequence/gate where a valid Hilbert representation exists; it should not be used as the definition of topological nontriviality.

The relevant historical SCG proposal is the recursive orbit groupoid, its connected-component invariant \(\pi_0\), and degree-zero invariant functions \(H^0\). This report makes that proposal precise for UGS while distinguishing reversible source identifications from genuinely directed ordered-birth/restart continuations.

## 1. The topological carrier

Let \(X_0\) be the primitive source-state space. It contains the immutable raw parent tuple, source-law provenance, primitive-owner registry, and all fields required to interpret the source law. Choose a Polish topology \(\tau_0\) compatible with its declared standard-Borel structure.

Let \(\mathcal C=\{C_\alpha\}_{\alpha\in I}\) be the actual UGS constraint family. Define the admissible locus
\[
X_{\rm adm}=\bigcap_{\alpha\in I}C_\alpha.
\]
The topology used below is the relative topology on \(X_{\rm adm}\). The constraints are not merely labels: admissibility is part of the carrier definition. Where the constraints are not closed, record the exact Borel/analytic regularity and do not silently replace the admissible locus by its closure.

Let \(\mathcal R=\{R_j\}\) be the **joint source-native constructor family**: self-observation/re-entry, ordered primitive insertion, owner update, C/O transduction, first-root/segment selection, restart, suffix continuation, and typed residual transition. Each \(R_j\) is a partial map or a Borel kernel on its declared domain. For the topological statement, require a compatible Polish realization on which the deterministic source maps are continuous (or explicitly state the weaker measurable-only version, which does not imply topological persistence).

The finite-depth admissible history spaces are
\[
X_n=\{x_n:\ x_n=R_{j_n}\cdots R_{j_1}(x_0),x_0\in X_{\rm adm},\text{ and every intermediate state is admissible}\}.
\]
The full recursive carrier is the history/path space
\[
X_\infty=\varprojlim_n X_n
\]
when the prefix maps form an inverse system; otherwise use the corresponding direct-limit/cylinder topology on the disjoint union of finite histories. The construction must retain active **and residual** state coordinates. A residual is a point/type in the carrier, not a deleted boundary.

## 2. One constructor, two arrow types

The recursive history object is a typed topological category \(\mathbf C_{\rm UGS}\) (or topological semigroupoid), with objects the admissible typed states and arrows the actual source-native constructor receipts.

There are two distinct arrow types:

- **R1 / reversible source identification:** an actual Borel/topological isomorphism between two presentations of the same physical source. Only these arrows have inverses, and they must preserve source ID, primitive owner, pointer/segment/root, source law and RN cocycle.
- **R3 / directed recursive continuation:** a parent-to-child ordered extension or restart continuation with its true parent-dependent conditional kernel. It is a directed arrow; no inverse is invented.

An R4 different-mother-source genealogy is initially a distinct tagged object. It joins the same recursive component only after a source-native constructor receipt supplies a genuine admissible arrow from the common primitive seed. A visible-label match is never an arrow.

The invertible R1 arrows form the **recursive source-identification groupoid** \(\mathcal G_{\rm id}\). The full R1+R3 history is the category/semigroupoid \(\mathbf C_{\rm UGS}\). This distinction prevents groupoid completion from manufacturing fictitious reverse restart maps.

## 3. Constraint-preserving topological GRI

A subset \(U\subseteq X_\infty\) is recursively saturated if every actual constructor arrow with one endpoint in \(U\) has its other endpoint in \(U\). It is constraint-admissible if \(U\subseteq X_{\rm adm}\) at every finite stage.

### Definition 3.1 — topological recursive decomposition

A nontrivial topological recursive decomposition is a partition
\[
X_\infty=U\sqcup V
\]
where \(U,V\) are both nonempty, disjoint, clopen (in the declared history topology), recursively saturated, and consist entirely of admissible histories. Equivalently, no allowed constructor arrow crosses the partition.

### Definition 3.2 — topological GRI (t-GRI)

The UGS carrier satisfies t-GRI if no such nontrivial clopen saturated decomposition exists.

This is the correct topological translation of “the generated structure is nontrivial and cannot be broken by the allowed recursive process.” It excludes a decomposition into two independently admissible, recursively closed topological components. It does **not** exclude arbitrary set-theoretic partitions, nor does it identify states solely because their current visible labels agree.

A stronger connectedness condition may be used when justified: the geometric realization of the nerve of \(\mathbf C_{\rm UGS}\) is connected. The clopen-saturation definition is the safer primary criterion because it directly encodes the actual arrow semantics.

## 4. The historical invariants: \(\pi_0\) and \(H^0\)

Let \(\lVert N\mathbf C_{\rm UGS}\rVert\) be the geometric realization of the nerve of the typed history category. Define
\[
\pi_0^{\rm rec}:=\pi_0(\lVert N\mathbf C_{\rm UGS}\rVert).
\]
This counts topological recursive components, not raw event IDs.

Define degree-zero recursive cohomology over a coefficient field \(\Bbbk\) by
\[
H^0_{\rm rec}
=\{f\in C^0(X_\infty;\Bbbk):
 f(s(a))=f(t(a))\text{ for every actual constructor arrow }a\}.
\]
Thus \(H^0_{\rm rec}\) consists of continuous functions constant along all admitted recursive arrows. When the component quotient is sufficiently well behaved (for example, a finite discrete component space), its dimension counts the components:
\[
\dim_{\Bbbk}H^0_{\rm rec}=|\pi_0^{\rm rec}|.
\]
Without those separation/finiteness hypotheses, do not use this equality as an automatic cardinality formula; retain the invariant-function definition.

The strong topological target is
\[
\boxed{|\pi_0^{\rm rec}|=1}
\]
on the claimed master carrier, equivalently absence of nonconstant locally constant recursive invariants under the stated component-space regularity. A weak asymptotic version, inherited from the historical SCG discussion, is
\[
\log\dim H^0_{\rm rec}(X_L)=o(V_L),
\]
for a declared finite-volume/depth exhaustion \(X_L\) and volume scale \(V_L\). This weak condition controls component growth; it is not a substitute for the strong one-component theorem.

## 5. Persistence: what it means for a structure to survive recursion

For each finite depth \(n\), let \(X_n^{\rm adm}\) be the admissible history space and choose coefficients \(\Bbbk\). If the depth-extension maps are continuous, they induce maps on singular homology:
\[
H_k(X_n^{\rm adm};\Bbbk)\longrightarrow
H_k(X_{n+1}^{\rm adm};\Bbbk).
\]
A topological feature is **recursively persistent** if its class is not killed by later admissible extensions; equivalently it gives a nonzero class in the relevant direct-limit persistence module
\[
\operatorname{Pers}_k(X_\bullet)
=\varinjlim_n H_k(X_n^{\rm adm};\Bbbk).
\]
For \(k=0\), this tracks connected recursive components. Higher \(k\) detects loops, cavities, and higher-order topological organization when the source spaces actually possess such structure.

The first target is not to assume nonzero higher homology. It is to prove that the constraint-admissible recursive carrier is nonempty, invariant, and has one persistent recursive component. Higher homology is an additional structural invariant, not a decorative requirement.

## 6. The single recursive-constructor decomposition diagram

The one mathematical object to recover is the following commutative diagram. It places the primitive source, constraint topology, recursive constructor, typed history category, topological component invariant, and source law in one structure.

\[
\begin{CD}
A_0
@>{\mathfrak R_{\rm UGS}}>>
X_{\rm adm}^{(\infty)}
@>{\Pi_{\rm rec}}>>
\pi_0^{\rm rec}
\\
@V{\iota_{\rm source}}VV
@V{\mathsf{forget}_{\rm presentation}}VV
@VV{H^0_{\rm rec}}V
\\
(\Omega_{\rm raw},\nu_{\rm raw},\mathsf{Owner}_0)
@>{\text{source-native Borel/kernel map}}>>
\mathbf C_{\rm UGS}
@>{\text{component-invariant functions}}>>
H^0_{\rm rec}
\end{CD}
\]
Here:
- \(A_0\) is the primitive seed, not a hand-selected visible-label slice;
- \(\mathfrak R_{\rm UGS}\) is the one recursive constructor on the full augmented state;
- \(X_{\rm adm}^{(\infty)}\) is its constraint-preserving infinite history carrier;
- \(\mathbf C_{\rm UGS}\) records R1 reversible identifications and R3 directed continuations separately;
- \(\Pi_{\rm rec}\) maps a history to its recursive topological component;
- \(H^0_{\rm rec}\) detects invariant component labels/functions;
- the lower source-law map preserves the true parent-dependent conditional kernel, original denominator and RN cocycle.

The diagram is required to commute on source IDs, primitive owners, pointer/segment/root, C/O state, restart/suffix projections, and active/residual tags. “Commutes” means equality of the actual induced maps on each declared projection, not merely equality of visible labels.

The topological decomposition question is now exactly: does \(X_{\rm adm}^{(\infty)}\) admit a nontrivial clopen saturated split under the arrows generated by \(\mathfrak R_{\rm UGS}\)? If not, the recursive history carrier is topologically indecomposable.

## 7. Relation to HCWS and the earlier algebraic GRI

HCWS-1.0 minimal closure supplies the smallest invariant carrier generated from \(A_0\). HCWS-1.6 typed target closure supplies the correct observable family: close all source/owner/genealogy/kernel/residual observables under pullback by the **joint** generator family before quotienting. This prevents future recursive distinctions from being erased.

The topological quotient must obey the same rule: only quotient by a relation whose equivalence classes are invariant under every actual constructor arrow and whose quotient map is continuous/Borel as claimed. The quotient-dynamics criterion remains \(R_j(N)\subseteq N\) for each generator; topological saturation alone does not replace that criterion.

The earlier SCG operator-algebra condition
\[
\pi(\mathfrak A_{\rm UGS})'=\mathbb C I
\]
is a representation-level strengthening when a valid *-representation exists. Topological t-GRI does not, by itself, imply scalar commutant or unitary equivalence. Conversely, scalar commutant does not by itself establish that the physical constraint-admissible history topology has one component. The proof should therefore be layered:

1. **Topology:** constraint-preserving recursive carrier and t-GRI;
2. **Source geometry:** actual Borel/source-kernel constructor maps and R1/R3 receipts;
3. **Representation:** only after boundedness/domain and measure-class hypotheses, derive the operator-algebra GRI consequence;
4. **Measure:** preserve original denominators and countably additive residual mass.

## 8. What the existing instance establishes

The EXT1–W2 three-generation component remains the concrete non-vacuous instance from A7-2D/2E and UGS-001D24/25. It establishes a real common physical source component, source/kernel naturality, and a resolved typed subdomain. It is a witness for the diagram's local legs.

It does **not** yet prove that the entire UGS history category is connected, that every M_D/M_E or dormant restart object has a constructor arrow into the same component, or that the global topological GRI holds. Those are exactly the universal admission questions, now expressed as a single topological constructor problem rather than an event-ID census.

## 9. Exact remaining global theorem

### Constraint-Preserving Master-Constructor Theorem (CP-MCT) — OPEN

Prove that the actual UGS recursive constructor \(\mathfrak R_{\rm UGS}\):

1. is defined on the full primitive-plus-active-plus-residual source state;
2. preserves the declared constraint-admissible locus at every recursive step;
3. generates every admitted restart history by its finite/countable Borel iterates, without inventing inverse arrows for directed continuations;
4. preserves source-law provenance, owner-once, pointer/segment/root, parent-dependent kernels, original denominators and RN cocycles;
5. induces the typed topological category above, with all constructor arrows continuous in the chosen compatible topology (or states exactly which measurable-only parts cannot support persistence);
6. has no nontrivial clopen saturated decomposition on the claimed master carrier.

If CP-MCT is proved, the master history carrier is topologically recursively indecomposable. With the additional valid source-native intertwiners and the operator GRI hypotheses of UGS-001D26, this supplies the intended global PG-3G-B route.

## 10. Status

| Mathematical item | Status |
|---|---|
| SCG topological reading of genuine nontriviality | **FORMALIZED** |
| Constraint-admissible recursive history carrier | **DEFINED; global carrier admission OPEN** |
| R1 groupoid vs R3 directed continuation distinction | **FORMALIZED** |
| \(\pi_0^{\rm rec}\), \(H^0_{\rm rec}\) invariants | **DEFINED** |
| Persistent homology across finite-depth recursion | **DEFINED CONDITIONALLY on continuous depth maps** |
| Single recursive-constructor decomposition diagram | **FORMALIZED** |
| EXT1–W2 concrete three-generation witness | **PASS_SCOPED** |
| Global t-GRI / CP-MCT | **OPEN** |
| Global PG-3G-B | **OPEN** |

## 11. Final principle

\[
\boxed{
\text{Constraint admissibility}
+\text{recursive topological persistence}
+\text{one source-native constructor}
+\text{topological GRI}
\Longrightarrow
\text{one recursively indecomposable master history carrier}.
}
\]

The algebraic SCG/HCWS tools then describe the effective representation and legal quotient of this carrier. The topology identifies which generated structures are genuinely retained; the source law identifies which histories are physically the same; the recursion explains why the structure survives. No residual is discarded, no denominator is merged, and no global closure is claimed before CP-MCT is proved.
