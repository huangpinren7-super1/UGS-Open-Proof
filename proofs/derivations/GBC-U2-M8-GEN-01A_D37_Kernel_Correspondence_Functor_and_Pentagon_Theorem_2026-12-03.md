# M8-GEN-01A — D37 Kernel-Correspondence Functor and Pentagon Theorem

- Date: 2026-12-03
- Branch: research/cce-088-first-connector-bridge
- Parent: M8-GEN-01 Global Functorial Amplitude and Groupoid-Phase Reuse Audit
- Method: source-native theorem composition from D37 complete path kernels, M8-UGS-01 disintegration/associativity, M8-UGS-03 R1 unitaries, and M6 boundary descent. No local numerical calculation, no root substitution, no runner/Actions/CI, no denominator merger, no residual deletion, and no SCG/HCWS edit.

## 0. Result

This report constructs the correct global categorical object for the stochastic part of UGS: a Hilbert-correspondence pseudofunctor on complete path-segment kernels, with a canonical composition associator and pentagon coherence.

It deliberately does not misidentify a stochastic Markov operator with a unitary map. A general conditional kernel loses information when one projects a complete history to its endpoint marginal. The correspondence construction keeps the complete intermediate history and therefore composes without that loss.

The result is global on the admitted standard-Borel D37 carrier and requires no canonical-root number.

## 1. Complete path-segment data

Let x,y be admitted UGS cut objects. Let Omega_x and Omega_y be their complete measurable boundary/path state spaces, with their D37 probability measures P_x and P_y. Let A_x = L-infinity(Omega_x,P_x) and A_y = L-infinity(Omega_y,P_y).

For an admitted arrow g:x->y, write Gamma_g for its complete measurable path-segment space. A point gamma in Gamma_g contains:
- its source state s_g(gamma) in Omega_x;
- its target state t_g(gamma) in Omega_y;
- the complete intervening source/history/owner/geometry/kernel/residual record;
- the actual conditional-kernel lineage and original denominator/RN provenance.

Let Pi_g be the registered joint segment measure. Its source marginal is P_x, and its target marginal is P_y when the arrow is a probability-preserving cut/cobordism transition in the declared domain. More generally, the corresponding measure-class/RN data are retained explicitly and are not silently normalized to a different source law.

The source and target evaluations define commuting normal multiplication representations of A_x and A_y on L2(Gamma_g,Pi_g). Thus

E_g := L2(Gamma_g,Pi_g)

is an A_x-A_y Hilbert correspondence.

The complete segment space, not merely the pair of endpoint states, is the correspondence's underlying measured space.

## 2. Composition by disintegration

Let g1:x->y and g2:y->z be composable. Define the composable fiber product

Gamma_(g2,g1) := Gamma_g1 x_(Omega_y) Gamma_g2,

where the two copies of the intermediate boundary state agree. The measure Pi_(g2,g1) is the disintegration/fiber-product measure obtained from Pi_g1 and Pi_g2 over their common intermediate marginal P_y.

The concatenation map

c_(g2,g1): Gamma_(g2,g1) -> Gamma_(g2 o g1)

joins the two complete path segments and retains the full intermediate history in the concatenated record.

Because D37 histories are append-only and prefix-consistent, concatenation is invertible modulo null sets onto the complete concatenated-history carrier: restriction to the two registered subsegments recovers the pair, and concatenation recovers the full history. The source, owner-once tokens, event chronology, pointer/segment/root, typed residual destinations, and denominator/RN lineage are carried unchanged.

The measure identity is the ordinary conditional-kernel composition identity:

Pi_(g2 o g1) = (c_(g2,g1))_* Pi_(g2,g1).

No endpoint marginalization is performed. In particular, the intermediate state is not discarded from the complete history.

## 3. Theorem 3.1 — canonical correspondence composition

There is a canonical unitary correspondence isomorphism

C_(g2,g1): E_g1 tensor_(A_y) E_g2 -> E_(g2 o g1),

with the order of tensor factors fixed by the source-to-target convention.

It is induced by the concatenation map c_(g2,g1) and the disintegration measure Pi_(g2,g1).

Proof.
The relative tensor product over A_y identifies the two intermediate boundary actions and realizes the L2 space of the fiber product measure. The map induced by c_(g2,g1) is isometric because Pi_(g2 o g1) is exactly the pushforward of Pi_(g2,g1). It is onto because complete-history concatenation and restriction are inverse modulo null sets. The left A_x and right A_z actions commute with concatenation, so the isometry is a correspondence map. The same construction preserves all carried source and residual labels because c only concatenates; it does not quotient or renormalize them. QED.

### Essential non-collapse condition

If one instead defines the composite arrow only by the endpoint marginal kernel K_(g2 o g1)(x,dz) and forgets the intermediate y/history, the map from the fiber-product L2 space to the endpoint-pair L2 space is generally conditional expectation, not a unitary. It is onto only under an additional sufficiency/determinism condition. Therefore the functorial object must be the complete D37 history/segment correspondence. This is exactly why the append-only history spine and typed residual carry are retained.

## 4. Theorem 4.1 — pentagon coherence

For three composable arrows g1:x0->x1, g2:x1->x2, g3:x2->x3, the two composites

C_(g3,g2 o g1) o (C_(g2,g1) tensor 1)

and

C_(g3 o g2,g1) o (1 tensor C_(g3,g2))

coincide under the canonical identification with

L2(Gamma_g1 x_(Omega_x1) Gamma_g2 x_(Omega_x2) Gamma_g3, Pi_(g3,g2,g1)).

Proof.
Both maps send a simple tensor/segment representative to the same concatenated triple history. The triple measure is the same iterated disintegration of the same complete mother law. The equality of the two iterated measures is the associativity/Fubini identity for conditional disintegration, already used in M8-UGS-01. Since simple bounded cylinder representatives are dense in the corresponding L2 spaces, the two isometries agree on a dense subspace and hence on the completion. This is the pentagon identity. QED.

No commutation of g1,g2,g3 is used. Their causal order is fixed; only the bracketing changes.

## 5. Theorem 5.1 — R1 naturality of the correspondence composition

Let T_x,T_y be certified invertible R1 chart arrows satisfying M8-UGS-03 U1-U4. Their registered Koopman/RN unitaries act on the source and target boundary Hilbert spaces. The induced map on each segment correspondence is the composition/pushforward unitary with the exact RN square-root factor.

The following diagram commutes:

E_g tensor_(A_y) E_h  --C_(g,h)-->  E_(g o h)
       |                               |
       | R1 transport                  | R1 transport
       v                               v
E_(Tg) tensor_(A_Ty) E_(Th) --C_(Tg,Th)--> E_(Tg o Th)

The proof is the change-of-variables identity for the joint segment measure and its RN derivative, together with the naturality of conditional disintegration. The source denominator, mother measure, owner token and residual mass are not replaced. This extends M8-UGS-03 from object Hilbert spaces to the composable segment correspondences on the same admitted R1 domain.

R2 inclusions, R3 directed generation arrows, and R4 distinct mother-source relations are not promoted to R1 unitaries by this theorem.

## 6. M6 boundary descent and the correspondence associator

M6-SC-001 and M6B-M6F supply the bulk-plus-edge presymplectic data, Lorentz edge action, orientation reversal at common joints, and paired-dY compensation. M8-CUT-FLUX-01 supplies the restricted zero swept-side flux on the M2 affine-flat source-family tangent with fixed physical edge data.

On the admitted M8 cut domain:
1. the internal boundary has opposite induced orientations on the two glued pieces;
2. the M6D joint contribution cancels in the oriented boundary sum;
3. the M6F paired-dY representative shift cancels between the two sides;
4. the M8-CUT-FLUX-01 swept-side term vanishes on its exact restricted tangent domain.

These identities are natural under the concatenation maps because the latter preserve the boundary incidence and induced orientation data. Consequently the correspondence associator intertwines the already-defined M6 boundary representative identifications.

This is a symplectic/boundary naturality statement. It is not yet a claim that every correspondence arrow has a prequantum line lift; that stronger statement is handled by the existing conditional M8-UGS-05 theorem.

## 7. Spin and phase refinement already available

On the rotation subgroup, tensor E_g with the M8-UGS-08 spin fiber V_j. The common path-spin Hilbert and the SU(2)->SO(3) multiplier are inherited without reconstruction. On certified equivariant R1 arrows, use the existing Koopman/RN unitary tensored with the spin action.

The M8-UGS-06/07 projective multiplier is therefore the already-proved rotation-subgroup restriction of the phase structure. This report does not extend that multiplier to non-rotational arrows by assumption.

For the full UGS groupoid, invoke M8-UGS-05 Theorem 8.1 and M8-UGS-07 Theorem IV once their global prequantum connection-preserving lift hypothesis is supplied. Associativity/pentagon coherence proved here is the required categorical compatibility input, but it does not alone prove prequantum integrality or eliminate flat U(1) characters.

## 8. Consequence for M8

The D37 stochastic recursion now has a coherent global Hilbert-correspondence realization:
- source and target boundary algebras act on each complete segment correspondence;
- kernel composition is represented by relative tensor product;
- the canonical associator satisfies the pentagon identity;
- certified R1 chart changes act naturally and unitarily;
- M6 boundary descent is compatible with the associator;
- the existing spin phase is inherited on the rotation subgroup.

Therefore the global cut/gluing reassociation and R1 naturality part of M8 can be formulated and proved at the correspondence-functor level without local numerical evaluation.

A scalar quantum amplitude with a unique full-groupoid U(1) phase is obtained only after the already-stated M8-UGS-05/07 prequantum line and all-arrow lift hypotheses are established. This report does not relabel those conditional hypotheses as proved.

## 9. Status

| Component | Status after M8-GEN-01A |
|---|---|
| D37 complete-history kernel carrier | Inherited GLOBAL_PASS |
| Segment Hilbert correspondences | Constructed on admitted standard-Borel segment kernels |
| Composition by conditional disintegration | Proved |
| Pentagon coherence | Proved |
| Certified R1 naturality | Proved under M8-UGS-03 U1-U4 |
| M6 boundary descent compatibility | Inherited on declared M6/M8 cut domain |
| Common path-spin Hilbert and rotation U(1) multiplier | Inherited from M8-UGS-08 |
| Full prequantum connection-preserving lift on every UGS arrow | Remains the M8-UGS-05/07 global lift hypothesis |
| Unique full-groupoid phase after holonomy fixing | Conditional on that lift and the stated holonomy convention |

## 10. Controlling inputs

- M8-UGS-01: source-native diffeomorphism, cut disintegration and gluing associativity.
- M8-UGS-03: D37 complete path Hilbert and certified R1 Koopman/RN unitaries.
- M6-SC-001 and M6B-M6F: bulk-edge presymplectic and boundary/joint/paired-dY matching.
- M8-CUT-FLUX-01: restricted swept-side flux cancellation.
- M8-UGS-05: conditional endogenous amplitude/prequantum groupoid theorem.
- M8-UGS-06/07: rotation-subgroup U(1) multiplier and abstract projective groupoid-cocycle theorem.
- M8-UGS-08: common path-spin Hilbert lift and endogenous rotation phase.
- UGS D32-D37 and TPR-001: complete path law, prefix consistency and typed residual carry.

No local point, corner area, spin value, or finite-cell enumeration is used.


## 终审状态纠偏（2026-12-04）

**定理状态：CLOSED（按本文件完整声明域）。** D37 complete-history correspondence functor、conditional disintegration、composition/associator 与 pentagon identity 已作为结构定理闭合；不得因后续 phase-line 的某种实现方式尚未采用而重新标为 OPEN。

**类型边界：** R3 仍为 directed correspondence，不因本定理而成为可逆 groupoid arrow。本定理不承担为每个 R3 correspondence 另造 same-primitive-mark line coefficient 的任务；只有原始 M8 定义明确纳入 admitted cut/gluing/diffeomorphism groupoid 的箭头才受 H5 的 groupoid-lift 量词约束。

本 CLOSED 只覆盖本定理明示的 carrier、kernel、correspondence 与条件性 disintegration 域，不扩大到未声明对象。

---

## 2026-12-05 cross-audit status — R3 correspondence is already globally coherent

**Latest status: GLOBAL_PASS on the admitted D37 correspondence carrier** for complete-history correspondence composition by disintegration, associator, pentagon coherence and naturality of certified R1 transformations. The later `UGS-CANONICAL-GEOMETRIC-DESCENT-02` incorporates this as Theorem C; this is not an unproved abstract R3 naturality task.

**Type boundary:** R3 remains a directed complete-history correspondence, not an invertible geometric chart map. The correspondence pentagon does not by itself prove a universal R3 geometric closure commutator. The remaining task is the geometric realization/closure-natural transformation on the geometric-admissible R3 domain, not rebuilding correspondence composition.
