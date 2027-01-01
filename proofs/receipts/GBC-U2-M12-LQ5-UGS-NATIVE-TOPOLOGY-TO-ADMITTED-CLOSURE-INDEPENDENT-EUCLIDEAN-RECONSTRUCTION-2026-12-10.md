# M12/LQ-5 — UGS-Native Topology-to-Admitted-Closure Bridge and Independent Euclidean Reconstruction

> **M12 原始 LQ-5 终局范围更正（2026-12-11）**：本文件所审计的 Euclidean 半柱 admitted-membership / UGS-prefix-topology / all-sector Laplace-tail 路线，是比原始 LQ-5 更强的扩展问题，不是原始接口的必要验收条件。后续 `GBC-U2-M12-LQ5-THIRD-STAGE-APPENDIX-E2-TRACE-EUCLIDEAN-FINAL-CLOSURE-2026-12-10.md` Theorem 6.1 已在同一原始物理载体上完成 Stage III：同一 Hilbert-algebra、faithful normal semifinite τ_L、M11 Stone affiliation、原始谱投影读出与同一正 Radon 测度。M1–M12 原始定义总登记据此将 M12 记为 **GLOBAL_PASS**。本文件旧的 M12 PARTIAL/OPEN 或“唯一剩余目标”只适用于此处更强的辅助路线，不再控制原始 LQ-5。无截断热迹仅在原始 finite-thermal-trace sectors 的量词内适用。

- Date: 2026-12-10
- Branch: `research/cce-088-first-connector-bridge`
- Scope: independent audit and reconstruction of the Euclidean half-cylinder interface from UGS/M11 data, without using the target paper's Appendix E.2 definitions or conclusions as proof premises.
- Reused inputs: the registered M11 self-adjoint generator and full-carrier lower bound; the original UGS/M9 admitted compact-energy smearing representation; Stage-II finiteness on its exact original admitted-pair domain.
- Preservation: same source root, owner genealogy, complete history, mother kernel, original measure, denominator/RN provenance, and all physical, terminal, and typed-residual destinations. No residual deletion, zeroing, conditioning, or renormalization.
- Status convention: this report distinguishes a proved strong-operator closure statement from the still-unproved identification of that closure with any separately specified UGS prefix/source topology, and from finiteness of the uninserted heat trace.

## 0. Ruling

The Euclidean half-cylinder can be reconstructed independently from the already-established UGS/M11 self-adjoint generator. In particular, no Euclidean cylinder, reflection-positive Euclidean axiom, Hilbert-algebra local unit, or trace extension from the target Appendix E.2 is needed to construct the semigroup or prove the half-cylinder strong limit.

The independent construction proves:

1. a positive self-adjoint Euclidean semigroup from the same M11 generator;
2. a uniformly bounded sequence of already-admitted compact-energy smearings converging strongly to its half-time operator;
3. membership of that limit in the strong-operator closure of the represented UGS admitted smearing algebra;
4. the exact same-generator square identity.

It does **not yet prove** that the source/history prefix topology on the full UGS carrier is identical to, or continuously represented by, the strong-operator topology on the admitted operator algebra. Nor does it prove that Stage II's finiteness quantifier, which is stated on the original admitted compatible-pair domain, automatically extends to every element of the SOT closure. Finally, a lower spectral bound and local finiteness of the spectral measure alone do not imply a finite full heat trace.

Accordingly, this is a genuine independent reconstruction and a sharper topology audit, but it does not falsely promote the remaining topology/trace continuity gates to CLOSED. The exact missing implication is isolated in §§5–7.

## 1. Independent Euclidean construction from UGS/M11

Fix the same cut \(\Sigma\), the same physical Hilbert space \(\mathcal H_\Sigma^{phys}\), and the already-established M11 self-adjoint generator \(\widehat H_\Sigma\). Inherit the full-carrier lower bound
\[
\widehat H_\Sigma\ge E_{0,\Sigma}I,
\qquad E_{0,\Sigma}>-\infty.
\tag{1.1}
\]

For \(s\ge0\), define
\[
S_\Sigma(s):=\exp(-s\widehat H_\Sigma/\hbar)
\tag{1.2}
\]
by the spectral functional calculus of this self-adjoint operator. This is a definition made from the UGS/M11 operator, not from a Euclidean continuation axiom in the target paper.

The spectral theorem gives
\[
S_\Sigma(s+t)=S_\Sigma(s)S_\Sigma(t),\qquad
S_\Sigma(s)^*=S_\Sigma(s),\qquad
S_\Sigma(s)\ge0,
\tag{1.3}
\]
and
\[
S_\Sigma(s)=S_\Sigma(s/2)^*S_\Sigma(s/2).
\tag{1.4}
\]
The lower bound gives
\[
\|S_\Sigma(s)\|\le e^{-sE_{0,\Sigma}/\hbar}.
\tag{1.5}
\]
Thus the positive Euclidean semigroup and its reflection-square identity are independent consequences of M11 self-adjointness plus the already-proved Stage-I lower bound.

No claim is made that the UGS generation-depth index is physical Euclidean time. The parameter \(s\) here is the semigroup parameter of the already-established physical-time Stone generator.

## 2. Compact-energy approximants are already admitted

Take the registered nested smooth cutoffs \(\chi_m\in C_c^\infty(\mathbb R)\) with
\[
0\le\chi_m\le1,\qquad
\chi_{m+1}=1\text{ on }\operatorname{supp}\chi_m,
\qquad
\chi_m(E)\uparrow1\quad(E\ge E_{0,\Sigma}).
\tag{2.1}
\]
For fixed \(\beta>0\), set
\[
g_m(E):=\chi_m(E)e^{-\beta E/(2\hbar)}
\in C_c^\infty(\mathbb R),
\qquad
G_m:=g_m(\widehat H_\Sigma).
\tag{2.2}
\]
The membership used here is only the already-registered UGS/M11 compact-energy Stone-smearing membership. It does not use a Euclidean half-cylinder admitted rule.

The nested cutoff identity gives
\[
g_m\chi_{m+1}=g_m.
\tag{2.3}
\]
Where the original UGS cut algebra has its already-admitted identity cylinder and compatible composition, (2.3) is the algebraic support identity that realizes each \(G_m\) as an element of the existing compact-energy admitted smearing algebra. No noncompact multiplier is declared admitted at this stage.

By (1.1),
\[
\sup_m\|G_m\|
\le e^{-\beta E_{0,\Sigma}/(2\hbar)}.
\tag{2.4}
\]
For every \(\psi\in\mathcal H_\Sigma^{phys}\), the spectral theorem gives
\[
\begin{aligned}
\|(G_m-G)\psi\|^2
&=\int_{[E_{0,\Sigma},\infty)}
|1-\chi_m(E)|^2e^{-\beta E/\hbar}
\,d\langle\psi,P_\Sigma(E)\psi\rangle\\
&\longrightarrow0,
\end{aligned}
\tag{2.5}
\]
where
\[
G:=e^{-\beta\widehat H_\Sigma/(2\hbar)}.
\tag{2.6}
\]
Dominated convergence applies because the integrand is bounded by the constant \(e^{-\beta E_{0,\Sigma}/\hbar}\), and \(\chi_m(E)\to1\) on the full spectral support. Hence
\[
G_m\xrightarrow{SOT}G.
\tag{2.7}
\]

Consequently, with \(\pi_\Sigma(\mathcal A_{adm}^{Stone,comp})\) denoting only the already-registered represented compact-energy admitted smearing algebra,
\[
\boxed{
G\in
\overline{\pi_\Sigma(\mathcal A_{adm}^{Stone,comp})}^{\,SOT}.
}
\tag{2.8}
\]
This statement is independent of Appendix E.2. It is a theorem about the strong closure of the represented UGS admitted smearing algebra on the same physical Hilbert space. It is not a claim that \(G\) is an element of the uncompleted algebraic span.

## 3. Same-generator square identity

Since \(G\) is a bounded real Borel function of the same self-adjoint \(\widehat H_\Sigma\),
\[
\boxed{
G^*G
=e^{-\beta\widehat H_\Sigma/\hbar}
=S_\Sigma(\beta).
}
\tag{3.1}
\]
No Hilbert space, source root, cut, representation, generator, or spectral measure has changed.

Equations (1.2)–(3.1) provide an independent Euclidean semigroup and half-cylinder construction. In particular, reflection positivity in the operator sense follows directly:
\[
\langle\psi,S_\Sigma(\beta)\psi\rangle
=\|G\psi\|^2\ge0.
\tag{3.2}
\]
This is not imported from the target's Euclidean axioms.

## 4. What the UGS topology contributes — and what it does not

The UGS source/history carrier has its own measurable and prefix structure. Its complete state retains source identity, owner genealogy, active history, typed residual history, geometric/frontier data, kernel and original measure/RN provenance. Finite-prefix compatibility and the complete path law are established on their declared UGS carrier.

Those facts supply a source-faithful domain and the compatible admitted preparations. They do not, by themselves, define a topology on the represented operator algebra. In particular:

- Borel measurability of the source recursion is not operator-norm continuity.
- Projective/prefix consistency is not, without a continuity theorem for the representation, strong-operator convergence.
- Coverage of source/history objects by the UGS graph is not inclusion of their operator images in a von Neumann algebra.
- A source probability measure is not the original amplitude trace \(\tau_L\).

The natural operator topology on a represented algebra is the strong-operator topology, generated by seminorms
\[
p_\psi(A):=\|A\psi\|,
\qquad \psi\in\mathcal H_\Sigma^{phys}.
\tag{4.1}
\]
On a uniformly bounded family, it is enough to test convergence on any dense subset of the Hilbert space. This gives a precise candidate bridge: if the UGS prefix/source topology is shown to make the represented action on every vector in a dense admitted preparation core continuous, then its bounded convergence topology maps continuously into the SOT topology. But that compatibility statement must be proved; it is not a consequence of Borel path-law existence alone.

## 5. The exact missing topology-to-admission lemma

Let \(\mathcal X_{UGS}\) be the complete UGS source/history carrier with its registered prefix topology (or the topology actually specified by the controlling UGS theorem), and let \(\mathcal D_\Sigma\) be the dense invariant linear span of original admitted preparation vectors in \(\mathcal H_\Sigma^{phys}\).

The required bridge is a representation-continuity theorem of the following form.

**Candidate Theorem 5.1 (UGS-to-admitted strong-topology compatibility).** Suppose the already-defined source-native representation
\[
\Pi_\Sigma:\mathcal X_{UGS}^{adm}\longrightarrow
\operatorname{End}(\mathcal D_\Sigma)
\]
is compatible with the original source/owner/history/cut maps, and suppose that for every \(\psi\in\mathcal D_\Sigma\), the orbit/action map
\[
x\longmapsto\Pi_\Sigma(x)\psi
\]
is continuous from the UGS admitted topology to the Hilbert norm topology, on uniformly bounded operator families. Then the induced representation is continuous from bounded UGS-admitted convergence to SOT convergence on \(\mathcal H_\Sigma^{phys}\). Its bounded SOT completion is a strongly closed operator algebra containing the limit in (2.8).

The proof of the last implication is standard and short. For a uniformly bounded net \(A_i\) and \(A\), convergence \(A_i\psi\to A\psi\) on a dense invariant core, together with the uniform bound, implies convergence on every Hilbert vector by approximation. This is exactly SOT convergence. Strong closure then contains the limit.

**Critical qualification:** The continuity premise in Candidate Theorem 5.1 has not been located as an already-proved theorem on the complete UGS prefix carrier in the controlling receipts inspected for this audit. The available Borel/projective source-history results do not supply it automatically. Therefore Theorem 5.1 is recorded as the precise missing bridge, not falsely labeled proved.

There is a second possible route that avoids identifying the entire prefix topology: define the operator topology on the represented admitted algebra directly by the seminorms (4.1). Then (2.7) proves membership in its SOT closure. This is mathematically valid and independent of the target paper, but it establishes the represented admitted-operator closure, not an equivalence with the UGS source-prefix topology. These two routes must not be conflated.

## 6. Why Stage II does not automatically pass through the limit

Stage II proves
\[
|\zeta_L(\operatorname{cl}_\Sigma(F^\dagger G))|<\infty
\]
for every pair in its stated original admitted compatible-pair domain. That quantifier cannot be silently enlarged to every element of the SOT closure.

Strong convergence of \(G_m\) to \(G\) does not by itself imply
\[
\tau_L(G^*G)=\lim_m\tau_L(G_m^*G_m)<\infty.
\tag{6.1}
\]
A faithful normal semifinite trace, if independently constructed on a von Neumann algebra containing all these operators, gives lower-semicontinuity/monotone convergence for the appropriate positive nets. But normality alone does not make the supremum finite.

There is a useful monotone version of the cutoff family:
\[
G_m^*G_m
=\chi_m(\widehat H_\Sigma)^2
 e^{-\beta\widehat H_\Sigma/\hbar}
\uparrow
e^{-\beta\widehat H_\Sigma/\hbar}
\tag{6.2}
\]
when the registered cutoffs are chosen pointwise increasing between zero and one. If the same original trace is already known to be normal on the containing algebra, then
\[
\tau_L(S_\Sigma(\beta))
=\sup_m\tau_L(G_m^*G_m).
\tag{6.3}
\]
But the right side is finite only if there is a UGS-native uniform Laplace/thermal bound, or a direct source-native estimate for the same original trace. Finite values term by term, or local finiteness of bounded spectral windows, do not prove that the supremum is finite.

Thus the independent reconstruction separates two distinct gates:
- **membership gate:** the half-cylinder is in the SOT closure of the represented admitted smearing algebra, proved by (2.7)–(2.8);
- **finite-trace gate:** the original trace of the full Euclidean cylinder is finite, requiring a same-trace global Laplace bound in the target sector.

## 7. Exact remaining theorem needed for a fully independent M12/LQ-5 closure

A completely UGS-native final theorem can be obtained if the existing UGS receipts supply both of the following, without invoking the target paper's Appendix E.2:

**(T) Topology compatibility.** The source-native representation is continuous from the relevant UGS admitted/prefix topology on a dense invariant preparation core to the bounded SOT topology, or the original M9 admitted closure is explicitly defined as the SOT closure of this represented algebra.

**(L) Original-trace Laplace bound.** For the same \(\tau_L\), same \(\widehat H_\Sigma\), and each target \(\beta>0\) in the original finite-thermal-trace sector,
\[
\sup_m\tau_L\!\left(
\chi_m(\widehat H_\Sigma)^2
e^{-\beta\widehat H_\Sigma/\hbar}
\right)<\infty.
\tag{7.1}
\]
Then normality and (6.2)–(6.3) give
\[
\boxed{
\tau_L(S_\Sigma(\beta))<\infty.
}
\tag{7.2}
\]
Combining (2.8), (3.1), the original M9 scalar/pairing identity, Stage II on its valid domain, and (7.2) yields the desired original finite Euclidean pairing without importing the target's Euclidean definition.

Neither (T) nor (L) is replaced by a geometric graph coverage statement. The graph is useful only if a structure-preserving theorem proves the representation-continuity and same-trace estimate.

## 8. Audit of the existing Stage-III receipt

The current Stage-III report explicitly uses the target Appendix E.2 Hilbert-algebra construction, its local-unit argument, its left/right gluing estimate, and its trace extension. Its proof is therefore not an independent UGS-native derivation of those objects. This report does not invalidate its internal conditional mathematical implications; it classifies its proof provenance correctly.

The current half-cylinder report proves the spectral strong limit, but its final move from that limit to the target's original left von Neumann algebra relies on the Stage-III identification of that algebra as the SOT closure. The independent statement (2.8) is available without that import, while identifying it with a pre-existing UGS-defined admitted topology still requires (T).

The target paper is used only as a comparison checklist after the independent construction, not as a source of definitions, axioms, or proof steps.

## 9. Status matrix

| Component | Independent result | Status |
|---|---|---|
| UGS/M11 same physical Hilbert and self-adjoint generator | Inherited closed input | INHERITED |
| Full-carrier lower spectral bound | Stage I | PASS_GLOBAL |
| Positive Euclidean semigroup from spectral calculus | (1.2)–(1.5) | CLOSED |
| Compact-energy approximants are already admitted | Existing M11 smearing receipt | INHERITED CLOSED |
| Uniform boundedness and half-cylinder SOT limit | (2.4)–(2.7) | CLOSED |
| Half-cylinder in SOT closure of represented admitted smearing algebra | (2.8) | CLOSED |
| Equality of SOT closure with UGS prefix/source topology | Candidate Theorem 5.1 | OPEN — compatibility receipt not located |
| Extension of Stage-II finite-pair quantifier to the entire SOT closure | Requires continuity/normality on that closure | OPEN |
| Same-original-trace global Laplace bound | (7.1) | OPEN unless an independent sector receipt supplies it |
| Original Euclidean heat-trace finiteness | Follows from (7.1) | PASS only on sectors with independent receipt |
| Independent UGS-native proof of all of LQ-5 Stage III | Not yet supplied | OPEN |

## 10. Final conclusion

The independent Euclidean construction itself is complete: it is the positive semigroup of the UGS/M11 self-adjoint generator, and its half-time operator is the bounded strong limit of already-admitted compact-energy smearings. The same-generator square is exactly the full Euclidean semigroup.

The strongest unconditional statement established here is
\[
\boxed{
e^{-\beta\widehat H_\Sigma/(2\hbar)}
\in
\overline{\pi_\Sigma(\mathcal A_{adm}^{Stone,comp})}^{SOT},
\qquad
G^*G=e^{-\beta\widehat H_\Sigma/\hbar}.
}
\]

The requested stronger identification with the UGS source-prefix topology and the final original-trace finiteness have not been manufactured. They are isolated as (T) and (L). If the repository contains an existing UGS theorem proving either one, it can be substituted directly; otherwise those are the genuine remaining mathematical statements. No new Euclidean admitted class is introduced, and no claim of full M12 closure is made on the basis of a topology identification or thermal bound that has not been proved.

\(\square\)


## 2026-12-11 terminal status correction

The 2026-12-10 Appendix E.2 Stage III final theorem closes the original full-carrier LQ-5 readout. Any remaining Euclidean half-cylinder membership or topology-closure question in this file belongs to a stronger auxiliary extension and does not reopen original M12. **M12 = GLOBAL_PASS / CLOSED.**
