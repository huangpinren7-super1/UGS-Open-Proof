# UGS-001D20 — PG-3G-A2: Canonical Third-Birth Owner Crosswalk and Source-Map Identification

日期：2026-11-27  
分支：research/cce-088-first-connector-bridge  
写入范围：仅 CCE test/；不修改 HCWS/SCG 冻结理论；未运行 Actions/runner。  
承接：CCE-077、CCE-162A、CCE-218、CCE-230、CCE-244、CCE-294、XB03D、FINAL-015/016/017、FINAL-082、FINAL-089、UGS-001D19。

## 0. 最终裁决

**固定 W2 三代 source-owner crosswalk 已完成到结构来源、坐标槽和 owner genealogy 层级。**

仓库已有一条可审计的三段映射：

[
	ext{CCE-230 local d3 aliases}
longrightarrow
	ext{FINAL-016 canonical d3 coordinate tokens}
longleftrightarrow
	ext{XB03D/FINAL-082 canonical d3 owner pair}.
]

精确映射：

| Coordinate slot | CCE-230 local alias | FINAL-016 canonical coordinate token | XB03D/FINAL-082 owner |
|---|---|---|---|
| position offset \(\ell_3\) | CCE230.REL.d3.9170c347bc42700acca4 | cce-token:v1:949193380179ab609d60a8d6f5133ddecfaeb7ddf221bb271113994c2f4d8987 | REL@43c2f52483a83027278d |
| birth velocity \(v_3\) | CCE230.BIRTH.V.d3.8449c3fe8d581ae92fc5 | cce-token:v1:2e87bf8c844b794024ac5a1f1c8be95f057d47c6e3a5d2c7547d0f28ba2f4aa8 | BIRTH.V@3a2322b67b711aea1fd8 |

这里的对应关系是同一 primitive d3 coordinate slot 的 typed provenance/owner crosswalk；**不表示不同 token namespace 的字符串或 SHA payload 字节相等**。

最终状态：

1. d3 canonical birth bundle：PASS_VERIFIED。
2. CCE-230 local aliases → FINAL-016 canonical coordinate slots：PASS_STRUCTURAL_PROVENANCE。
3. FINAL-016 slots ↔ XB03D/FINAL-082 owner pair：PASS_SCOPED_TYPED_JOIN。
4. T/P e23 occurrence → same d3 owner：PASS_LOCAL_EXACT_STRUCTURED。
5. CCE-077/162A source-recursion bridge：PASS_CONDITIONAL_FIXED_W2。
6. Actual third-generation kernel alignment：PASS_INHERITED_EXACT_SOURCE_LAW。
7. Byte-level CCE-230 local payload equality：OPEN_NOT_CLAIMED，不影响结构来源身份。
8. All-source A1/A3 与跨 M-base/partition/graft/restart registry exhaustion：OPEN。

## 1. FINAL-016 的 d3 canonical bundle

FINAL-016 registry 对 d3 的 canonical birth payload 明确登记：

[
egin{aligned}
mathsf{BirthPayload}_{d_3}={&
	exttt{schema}=	exttt{cce-primitive-birth-bundle/1.0},\
&	exttt{root_source_id}
=	exttt{sha256:40aaf8e4c7a1a2f34668caf7101e5a3bbc63bb4910e549fa480d476def1e51f},\
&	exttt{source_context}=(M_D,\pi_*,N=101,p=0/1),\
&	exttt{source_family_id}
=	exttt{CCE076-077.M_D.pi_star.rooted_tail},\
&	exttt{birth_order}=3,\
&	exttt{parent_bundle_id}
=	exttt{cce-birth:v1:1d65e5bc5627bd918f737841394d97e4631756cf69a192380448bde44f89bd9b}
}.
end{aligned}
]

Canonical bundle ID：

[
B_3=	exttt{cce-birth:v1:5960d5d84c3d4938ec793b2486a15a9b8cfa3b17aa657fd1c0b51707b08ebef0}.
]

其 parent bundle 是 d2，birth order 为 3；source family 明确指向 CCE-076/077 rooted-tail chain。因此 CCE-077 residual-birth source family 与 d3 的三代 source lineage 已由 FINAL-016 放入同一 canonical bundle genealogy。

一个 6D primitive birth mark 拆成两个 3D slots：

- offset token：cce-token:v1:949193380179ab609d60a8d6f5133ddecfaeb7ddf221bb271113994c2f4d8987；
- velocity token：cce-token:v1:2e87bf8c844b794024ac5a1f1c8be95f057d47c6e3a5d2c7547d0f28ba2f4aa8。

FINAL-016 §2.3 对 CCE-230 两个 local aliases 的 relation 明确登记为 STRUCTURAL_PROVENANCE_CROSSWALK_NOT_BYTE_LEVEL_ALIAS。证据字段是同一 root source、同一 M_D/pi_*/N=101 context、同一 parent genealogy b→d1→d2、同一 fresh child d3，以及 offset/velocity slot 分别对应 ell3/v3。不是根据数值坐标相等猜测 owner。

## 2. 与 XB03D/FINAL-082 canonical owner 的接合

XB03D §5 与 FINAL-082 §2.1 对 d3 登记同一 owner pair：

[
o_3=
(	exttt{REL@43c2f52483a83027278d},
	exttt{BIRTH.V@3a2322b67b711aea1fd8}).
]

FINAL-082 对其登记：
- primitive integrations = 1；
- branch occurrences = T、P；
- status = PASS_CANONICAL_OWNER_ONCE。

XB03D 的 mother source ID 与 FINAL-016 d3 bundle 的 root source ID 完全相同。两者 source context 都是 M_D/pi_*/N=101/p=0/W2.w2；parent chain 都是 b→d1→d2；实际新插入变量都是 d3 的 (ell3,v3)，其 kernel 都是同一个 Q3|1,2。

因此将 FINAL-016 的 canonical d3 coordinate slots 与 XB03D/FINAL-082 的 REL/BIRTH.V owner pair 作 typed slot join 是有据可查的。这个 join 不把 cce-token、REL@、BIRTH.V@ 三种字符串 namespace 混作同一 hash 字符串。

### 2.1 完整 T/P occurrence keys

XB03D 的 CCE-294 occurrence key 包含 mother source ID、source variable/primitive owner、event ID、sheet/action、ordered labels、incoming segment/pointer pair 与 unique lower-root branch。

[
egin{aligned}
\kappa_{23,T}
={}&(W2.w2,\mathrm{birth}(d_3),o_3,e_{23,T},T,C,(d_2,d_3),\
&\quad(C(\kappa_{12,T},d_2),T:d_3\text{-birth-line}),\tau_-),\
\kappa_{23,P}
={}&(W2.w2,\mathrm{birth}(d_3),o_3,e_{23,P},P,C,(d_2,d_3),\
&\quad(C(\kappa_{12,P},d_2),P:d_3\text{-birth-line}),\tau_-).
end{aligned}
]

T/P occurrence keys 的 event/sheet/action/pointer 字段不同；primitive owner 字段相同，均为 o3。d2 incoming pointer 分别是上一 e12 C occurrence 生成的 child pointer，而不是自由 alias 选择。

XB03D 还精确证明：

[
\operatorname{out}_{d_2}(e_{12,T})=
\operatorname{in}_{d_2}(e_{23,T}),qquad
\operatorname{out}_{d_2}(e_{12,P})=
\operatorname{in}_{d_2}(e_{23,P}),
]

两侧 intervening d2 updates 均为 0。由此 d3 occurrence 具有完整 parent-pointer ancestry；T/P 只是两条 branch-distinct event readouts，不是两个 birth owners。

## 3. CCE-077/162A 第三代 source-recursion 接口

CCE-077 的固定 source slice 输入是 parent M-base Y、指定 pi_*、offset 与 residual birth velocity：

[
z=(\ell,v_d),\qquad x_d^0=x_b^0+\ell.
]

其真实 factorial birth kernel：

[
K_{\rm birth}^{\rm fact}(d\ell,dv\mid Y)
=\mu\mathbf1_{\mathcal D_{\rm hc}}
f_0(x_b^0+\ell,v)R_\epsilon(Y,\ell,v)d\ell\,dv.
]

CCE-077 的核心定理是同一个有限 Borel history generator 对全部 admissible residual velocities 工作，不依赖先列出有限 word 清单。

第三代实例化时，parent state 改为已含 d1/d2 marks、owner genealogy、active affine lines、canonical pointers、C/O history、M anchors 与 restart state 的 \(s_2\in\mathcal F_2\)。新增变量是：

[
z_3=(\ell_3,v_3),\qquad
x_{d_3}^0=x_{d_2}^0(s_2)+\ell_3.
]

FINAL-016 的 source family CCE076-077.M_D.pi_star.rooted_tail、birth_order=3 与 parent_bundle_id=d2，正是把 CCE-077 single-birth schema 提升到第三代 parent filtration 的 canonical genealogy。这里把旧 generic variable v_d 实例化为 birth-order-3 slot v3；不是把 d1/d2 的 velocity token 重命名或重复积分。

CCE-162A 的完整递归状态包含两张 sheet 的 affine-line registries、P collision graph、physical first-merger graph、task-M anchors、owner/occurrence registries、root branch、chronology 与 slab state。第三代入口定义为：

[
\mathfrak X_0^{(3)}
=\mathsf{Init}_{162A}(s_2,\ell_3,v_3).
]

之后同一 first-root selector 扫描全部 active label pairs；C update 创建由 occurrence key 决定的 child pointers，O update 保持 physical pointer 并记录 consumed-root key。owner resolver 将 d3 primitive field 固定为 o3，T/P event occurrences 分别登记但不再分配第二个 owner。

## 4. 第三代 canonical Borel source map

定义：

[
\boxed{
\mathcal S_3:
(s_2,\ell_3,v_3)
\mapsto
(B_3,\tau_{\ell,3},\tau_{v,3},o_3,
\Phi_{s_2}(\ell_3,v_3)).
}
]

其中 \(\tau_{\ell,3},\tau_{v,3}\) 是 FINAL-016 的 canonical coordinate tokens，\(\Phi\) 是 CCE-162A first-root/C-O history map。

在以下条件下，\(\mathcal S_3\) 是 Borel：
1. parent state space standard Borel；
2. \(s_2\mapsto x_{d_2}^0\) 与 affine-line/pointer registries Borel；
3. \(Q^Y_{3|1,2}\) 是 parent-dependent Borel kernel；
4. CCE-162A finite first-root selector 与 C/O updates 在 regular domain 满足其原假设；
5. FINAL-016 owner/token resolver 是固定 source context 上的有限离散 Borel lookup。

证明：第三代 position update 是 Borel addition；canonical token resolver 是有限离散 registry lookup；CCE-162A 的 finite first-root/C-O recursion 在 regular domain Borel；有限次 Borel composition仍 Borel。tie/grazing/zero-speed/unmapped-pointer 不强行合并，保留 typed residual。

唯一性分两层：
- primitive owner：固定 root source、source context、parent bundle 与 birth order 时，FINAL-016 给出唯一 B3 和两个 coordinate slots；
- event occurrence：给定完整 source state 与 regular first-root selector，CCE-162A 给出唯一 earliest occurrence；T/P 各有独立 occurrence key，但共享 o3。

这是固定 W2 source context 上的 owner-enriched Borel source map，不是整个 \(\Omega_3^Y\) 上的全局单射。

## 5. 接入真实第三代 conditional insertion kernel

真实第三代 kernel：

[
Q^Y_{3|1,2}(d\theta_3\mid\theta_1,\theta_2)
=
\mathbf1_{\mathrm{HC}_3}\,
\mu f_0(x_{d_2}^0+\ell_3,v_3)
R_{\epsilon,3|1,2}\,d\ell_3\,dv_3.
]

其中 \(\theta_3=(\ell_3,v_3)\) 正是 FINAL-016 d3 bundle B3 的两个 coordinate slots。

定义 pushforward：

[
\widehat Q^Y_{3|1,2}(s_2;A)
=
\int
\mathbf1_A(\mathcal S_3(s_2,\ell_3,v_3))
Q^Y_{3|1,2}(s_2;d\ell_3,dv_3).
]

因 \(\mathcal S_3\) Borel 且 Q 是 Borel kernel，\(\widehat Q\) 是 Borel pushforward kernel。它不引入新的 birth mark，只把同一真实 d3 insertion 记录为 canonical owner + Borel history。

所以：

[
\nu_3^Y=\nu_2^YQ^Y_{3|1,2},\qquad
D_3(Y)=D_{W2}^{(3)}(Y).
]

T/P occurrence 不形成 \(Q_TQ_P\)，也不形成两个 d3 integrals。所有 history/owner/branch/residual cells 都是同一个 \(\nu_3^Y\) 下的 Borel restrictions；没有 per-word/per-owner/per-branch denominator。CCE-271 内部 \(Z_\epsilon(F_s)\) 不替代外层 D3。

## 6. 与 H3/G18 三角识别的连接

PG-3G-A1 的 parent-first / child-fibre-second 结构现在以 canonical d3 slots 表示：

[
\mathcal G_3(x,y)=(P_2(x),H_3(P_2(x),y)),
\qquad y=(\tau_{\ell,3},\tau_{v,3}).
]

owner-enriched map：

[
\mathcal G_3^{\rm own}(x,y)
=(P_2(x),B_3,\tau_{\ell,3},\tau_{v,3},o_3,H_3(P_2(x),y)).
]

在原注册 W2.w2 box 上，G12 parent injectivity 与 H3 child-fibre injectivity 给出 G18 triangular injectivity。canonical owner fields 是确定性离散字段，不增加 Euclidean source dimension。该 PASS 仍限于注册 box；不外推至完整 \(\Omega_3^Y\)、其他 M-base 或 restart charts。

## 7. 状态表与非主张

| 门 | 状态 | 严格范围 |
|---|---|---|
| CCE-077 residual-birth schema | PASS_INHERITED | 固定 M/pi_* source family |
| CCE-162A finite first-root/C-O Borel recursor | PASS_INHERITED | regular fixed-source domain；defect typed |
| FINAL-016 d3 canonical bundle | PASS_VERIFIED | root source + context + birth order 3 + d2 parent |
| CCE-230 local offset/velocity aliases → canonical d3 slots | PASS_STRUCTURAL_PROVENANCE | 非 byte-level equality |
| FINAL-016 slots ↔ XB03D/FINAL-082 owner pair | PASS_SCOPED_TYPED_JOIN | 同一 root source/genealogy/kernel |
| T/P e23 → same d3 owner | PASS_LOCAL_EXACT_STRUCTURED | 两个 occurrences，一个 owner |
| d2 e12→e23 incoming pointer | PASS_LOCAL_EXACT_STRUCTURED | T/P 各自精确 |
| Third-generation Borel source map | PASS_CONDITIONAL_FIXED_W2 | 标准 Borel + regular finite recursion |
| Actual Q3|1,2 source-kernel alignment | PASS_INHERITED_EXACT_SOURCE_LAW | 无重复积分 |
| H3/G18 triangular identification | PASS_FIXED_REGISTERED_BOX | 不外推 |
| CCE-230 local payload bytes = canonical token bytes | OPEN_NOT_CLAIMED | 不影响结构来源身份 |
| Complete CCE-294 atom/source-variable ID on every record | OPEN_TYPED_SUBFIELD | FINAL-089 保留 |
| all-M/all-word/all-graft/all-restart canonical token census | OPEN | global A1/A3 |
| all-sector first-root selector/restart source map | OPEN | XB03K tagged totalization 不等于全动力学物化 |
| master-atlas univalence / G1–G5 gluing | OPEN | PG-3G-B/C |

## 8. PG-3G-A2 定理

**定理（固定 W2 三代 source 的 canonical d3 owner crosswalk 与 Borel source-map identification）。**

固定 mother source \(Y=(M_D,\pi_*,N=101,p=0,W2.w2)\) 及三代 genealogy \(b\to d_1\to d_2\to d_3\)。假设 CCE-077/162A 固定-slice regular finite-history hypotheses 成立，CCE-230 的第三代 actual conditional insertion kernel 如上，FINAL-016 registry 与 XB03D/FINAL-082 pointer/owner records 如登记一致。则：

1. 存在唯一 d3 canonical birth bundle B3，其 parent 是 d2 bundle、birth order 为 3；
2. CCE-230 两个 local IDs 分别映到 B3 的唯一 position-offset 与 birth-velocity slots；
3. 两个 slots 与 XB03D/FINAL-082 的 d3 REL/BIRTH.V owner pair 具有同一 source genealogy 与 primitive coordinate identity；
4. T/P e23 是 branch-distinct typed events，但引用同一 d3 owner；
5. CCE-077 residual-birth input 以 F2 parent state 实例化并交由 CCE-162A recursor，得到 Borel owner-enriched third-generation source map；
6. 其 joint source law 是 \(\nu_3^Y=\nu_2^YQ^Y_{3|1,2}\) 的确定性 Borel graph pushforward，保持完整 D3，不产生第二次 T/P birth integration。

**证明。** (1) 由 FINAL-016 d3 bundle payload、parent bundle、birth order 与 root source ID 得到。(2) 由 FINAL-016 §2.3 两条 local alias records 得到，其 relation 明确为 structural provenance crosswalk。(3) 由 XB03D §5 与 FINAL-082 §2.1 的 canonical d3 owner pair 得到；共同 source ID、context、parent genealogy 与实际第三代 kernel 一致。(4) 由 XB03D 两个完整 \(\kappa_{23,T/P}\) keys 得到，owner 字段相同而 sheet/action 不同。(5) 由 CCE-077 source schema、CCE-162A theorem 5.1 与有限离散 owner resolver 的 Borel 复合得到。(6) 由 Borel kernel pushforward 与实际 Q3|1,2 公式得到；owner-once 保证没有重复积分。证毕。

## 9. 对 UGS-001D19 的状态修正

UGS-001D19 将 canonical owner crosswalk 暂列为 OPEN_INTERFACE_GATE。结合 FINAL-016、XB03D、FINAL-082 后，应修正为：

- CCE-230 local IDs → FINAL-016 canonical d3 slots：PASS_STRUCTURAL_PROVENANCE；
- FINAL-016 d3 bundle/slots ↔ XB03D/FINAL-082 canonical d3 owner lineage：PASS_SCOPED_TYPED_JOIN；
- CCE-077/162A → third-generation owner-enriched Borel source map：PASS_CONDITIONAL_FIXED_W2；
- byte-level payload equality：仍 OPEN，但不是结构 source identity 或 owner-once 的必要条件；
- all-source canonical registry exhaustion：仍 OPEN。

因此 PG-3G-A2 在固定 W2 三代母源上完成。PG-3G-B 不应再回头寻找 d3 owner，而应以 B3、两个 coordinate tokens、o3 与 S3 作为已固定共同输入，研究不同 M-base/partition/graft/restart 图册的真实 transition maps 与 master-source univalence。

## 10. 下一道门：PG-3G-B1 — Cross-Chart Transition and Triangular Compatibility

1. 从 CCE-184 G1–G5 的真实 overlap records 抽取 M-base/partition/graft/restart transition maps；
2. 在 transition maps 上保持 canonical birth bundle IDs 与 parent genealogy；
3. 验证 parent-first/child-fibre-second 三角结构在 overlap 上交换；
4. 将每个 overlap 的 source map、owner map、endpoint map 写成同一个 commutative diagram；
5. 未通过 pointer/owner/root receipt 的 overlap 保留 typed residual，不把 source-coordinate similarity 当作图册等价。

不重算 H3，不重放 CCE-230 center，不枚举新 word，不改变 \(\nu_3^Y,D_3(Y)\)。
