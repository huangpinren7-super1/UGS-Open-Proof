# UGS-SWEEP-001 / SW-4 — Global Nonempty-Suffix Parent/Suffix Continuation

Date: 2026-11-28  
Branch: research/cce-088-first-connector-bridge  
Scope: CCE test/FINAL/  
Depends on: SW1–SW3; A6-5/6/7/7B/8.1/8.2/8.4/8.5/8.6; D37; D32–D34; D36A; CCE-265/271/280.  
Supersedes: the fixed-carrier/scoped-only SW-4 ruling in UGS-SWEEP-001_SW4_A6-8_Residual_Preserving_Closure_2026-11-28.md.

## 0. Full target

SW-4 closes the full parent/suffix continuation proposition for the complete A6-8 parent family:
\[
\boxed{
\text{all valid }M\text{ and all }\eta'\text{ (empty or nonempty)}
\longrightarrow
\text{one global first-root/C-O constructor}
\longrightarrow
\text{one complete physical-plus-typed-residual continuation row}.
}
\]

The proof does **not** pretend that “parent-first update” and “suffix-first update” are two commuting physical operations. They are two disintegrations of one joint source measure. The actual dynamics uses one global earliest-root queue on the complete pair \((M,\eta')\), followed by one simultaneous source-state update. If a physical successor is not materialized, the complete map returns a typed residual. This is the correct way to prove the continuation square without assuming that arbitrary conditional-expectation projections commute.

## 1. All-parent source carrier and exact denominator

Let \(\mathcal M_{103}\) be the standard-Borel space of admissible ordered 103-label parents
\[
M=(a_0,\ldots,a_{99},b,d_1,d_2),
\]
and let \(\Gamma_E\) be the standard-Borel suffix configuration space. The full parent/suffix source measure is the existing
\[
\Pi_{103}(dM,d\eta')
=\beta_E(dM)\,\kappa_E^M(d\eta'),
\qquad
\kappa_E^M(d\eta')
=\frac{\mu_M^E(d\eta')}{D_E(M)},
\quad
D_E(M)=Z_E(M)=Z_\epsilon(F_M).
\tag{1.1}
\]
Here \(M\) varies over its full admissible parent domain; this is not a single fixed-parent point. A6-8.1 gives the common carrier and A6-7/A6-8 give the exact parent/suffix disintegration.

The parent measure is
\[
\beta_E(dM)=D_E(M)\,\beta_{0,E}(dM),
\quad
\beta_{0,E}(dM)=
\frac{\mu^{103}}{Z_\epsilon(\varnothing)}
\mathbf1_{\rm hc}(M)
\prod_{\lambda\in L_M}f_0(z_\lambda)\,dM,
\]
so the same joint source can also be written
\[
\Pi_{103}(dM,d\eta')
=\beta_{0,E}(dM)\,\mu_M^E(d\eta').
\tag{1.2}
\]
Equation (1.2) is the joint-measure identity behind the two disintegration orders; it does not license replacing the pointwise conditional denominator \(D_E(M)\) in (1.1).

All word cells, first-root cells, residual subtypes and continuation destinations are restrictions/pushforwards of this same \(\Pi_{103}\). No branch-specific normalizer, extra ordered factorial, or empty-suffix substitution is allowed.

## 2. One global parent-plus-suffix first-root constructor

For \(s=(M,\eta')\), form the full candidate-root set
\[
\mathcal R(s)=
\mathcal R_P(s)\cup\mathcal R_S(s)\cup\mathcal R_{PS}(s),
\tag{2.1}
\]
where:
- \(\mathcal R_P(s)\) contains roots determined by the current parent-visible labels;
- \(\mathcal R_S(s)\) contains roots determined by suffix atoms;
- \(\mathcal R_{PS}(s)\) contains genuine parent/suffix interaction roots.

Each candidate is a complete typed record
\[
r=(t,\mathrm{sheet},\mathrm{pair},\mathrm{owner},
\mathrm{pointer},\mathrm{geometry},\mathrm{action}).
\]
The candidate index set is finite for each finite hard-core source configuration (and may be treated as countably enumerated on the general standard-Borel carrier); candidate-existence predicates and candidate coordinates are Borel. Use the fixed tie order
\[
\prec=(t,\mathrm{sheet\ priority},\mathrm{pair\ key},
\mathrm{source\ occurrence\ key}).
\]
The global first root is
\[
r_*(s)=\min_{\prec}\mathcal R(s),
\tag{2.2}
\]
with \(\bot\) for the empty set. The minimum map is Borel: each first-hit event is the current candidate event intersected with the countable collection of no-earlier-candidate events. Ties, nonattained infima, grazing, zero-speed and root-rank defects are Borel exceptional destinations, not deleted points.

Let \(\delta(s)\) be the mutually exclusive primary history/residual tag from A6-3, and let \(\sigma(s)\) be the A6-7B residual subtype vector. Joint refinement gives disjoint Borel cells
\[
H_{\delta,\sigma}
=\{s:\delta(s)=\delta,\ \sigma(s)=\sigma\}.
\tag{2.3}
\]
The subtype predicates may overlap individually; only the joint refinement against the primary totalizer is used for additive mass accounting.

Define one complete simultaneous update
\[
\mathbb G_E(s,\xi)=
\begin{cases}
\Psi_{\rm phys}(s,\xi),&
  \text{if the global root/action and all physical receipts exist},\\
R_{\delta,\sigma}(s,\xi),&
  \text{otherwise}.
\end{cases}
\tag{2.4}
\]
The physical branch updates parent and suffix together, using the same primitive owner registry, full T/P pointer/segment/root state, C/O action and chronology. A T/P occurrence alias is not a new owner. If a pointer, suffix, source-variable or successor is not present, the residual branch records the known fields and exact unresolved values; it does not invent a physical continuation.

### Lemma 2.1 — Borel global selector and total typed update

The map \(s\mapsto r_*(s)\), the disjoint history/residual refinement (2.3), and the complete map (2.4) are Borel on the all-parent carrier. Its destinations are mutually exclusive and exhaustive.

**Proof.** Candidate roots are Borel functions/predicates of the complete parent/suffix state. The first-hit/minimum construction over the fixed finite or countable order is Borel. The primary A6-3 totalizer and joint A6-7B subtype refinement are Borel and disjoint. On each cell, the physical update is a composition of the registered Borel source maps; where a required receipt is absent, the residual record map is the defined Borel alternative. A countable Borel piecewise map is Borel and total. \(\square\)

## 3. Non-vacuous nonempty-suffix instance

The finite witness is the historical prefix-surviving source point
\[
z_{\rm survive}=((7,1.5,0),(0,-0.003,0)).
\]
The A6-8.5 audit already records:
- 102 registered E-prefix survival checks;
- two residual C events after the eD prefix;
- distinct incoming T/P physical pointers, so the two occurrences are not merged;
- 105 full T/P queue scans and 1,124,760 pair tests;
- 104 apply events;
- terminal T/P scans with no remaining candidate or defect.

This is a real nonempty-suffix, finite-depth full-pair queue witness for the global constructor. It verifies that the suffix-dependent candidate set is non-vacuous, that the same raw owner is retained, and that the queue is rebuilt after each actual C update.

The second source point
\[
z_{\rm early}=((3,0,0),(0,0,0))
\]
has a strict analytic first-prefix receipt \(t=1<5\), but its post-first-apply full queue was not executed. It therefore remains a separate typed residual after the known first-root fact. No later geometry or successor is borrowed from the other source point.

The P-side 5,253-pair receipt and the A6-7B T-side full-box eD C-map are used only on their actual registered domains. They are not copied to arbitrary suffix points.

## 4. Parent-first / suffix-first continuation square

The key is to compare two disintegrations of the **same** joint map, not two independently defined update operators.

Let
\[
\Xi_E(s,\xi)=\mathbb G_E(s,\xi)
\]
be the one global constructor. For every bounded Borel test function \(f\), define
\[
I(f)=
\int_{\mathcal M_{103}}
\int_{\Gamma_E}
\int f(\Xi_E(M,\eta',\xi))\,
\Lambda_E(M,\eta',d\xi)\,
\kappa_E^M(d\eta')\,\beta_E(dM).
\tag{4.1}
\]
By (1.2), Fubini/Tonelli and the standard-Borel disintegration theorem, the same integral can be evaluated:
1. parent first, then suffix, then the global constructor;
2. as the joint \((M,\eta')\) measure first, then the global constructor;
3. by suffix-record disintegration first, then parent, then the same global constructor.

All three are evaluations of the same integral \(I(f)\). Hence the parent-first and suffix-first destination measures agree exactly:
\[
(\Xi_E)_\#
\bigl(\beta_E(dM)\kappa_E^M(d\eta')\Lambda_E(M,\eta',d\xi)\bigr)
=
(\Xi_E)_\#
\bigl(\Pi_{103}(dM,d\eta')\Lambda_E(M,\eta',d\xi)\bigr).
\tag{4.2}
\]
This is the global continuation square for the complete typed constructor.

It is important what (4.2) does **not** say. It does not assert that the conditional-expectation operators \(E[\cdot\mid\mathcal F_P]\) and \(E[\cdot\mid\mathcal F_S]\) commute, nor that two arbitrary separately applied physical updates \(T_P,T_S\) commute. The physical event order is determined once by the global minimum (2.2). If two proposed local updates would reverse that order or disagree on a pointer, the global queue chooses the true earliest event and the incompatible alternative is retained as a typed residual record.

### Lemma 4.1 — Complete continuation-kernel equality

For every Borel set \(B\) in the complete physical-plus-residual destination space, the parent-first and suffix-first disintegrations give the same value of the transition kernel:
\[
K_{PS}(s,B)=K_{SP}(s,B)
\]
as two versions of the same joint-source pushforward, for \(\Pi_{103}\)-almost every source state, and pointwise wherever the common Borel kernel version is fixed.

**Proof.** Both kernels are the disintegration of the same Borel pushforward \((\Xi_E)_\#(\Pi_{103}\ltimes\Lambda_E)\). Standard-Borel regular conditional probabilities are unique almost everywhere on the same conditioning sigma-field. Choosing the common kernel version induced by \(\Xi_E\) gives the pointwise version on its declared domain. No independent parent/suffix update maps are composed. \(\square\)

On the subdomain with complete physical receipts, (4.2) is equality of physical successor records. On the complement, it is equality of the same typed residual/terminal records. Thus the square is global without asserting nonexistent physical edges.

## 5. Same-source mass and denominator identity

For each parent \(M\), the conditional suffix law remains
\[
\kappa_E^M(d\eta')=\frac{\mu_M^E(d\eta')}{D_E(M)},
\qquad D_E(M)=Z_E(M).
\]
For each disjoint destination cell \(H_{\delta,\sigma}(M)\), define
\[
K_{\delta,\sigma}(B\mid M)
=
\int
\mathbf1_{H_{\delta,\sigma}(M)}(M,\eta')
\mathbf1_{\{\Xi_E(M,\eta')\in B\}}
\kappa_E^M(d\eta').
\tag{5.1}
\]
Countable additivity over the disjoint totalizer cells gives
\[
\sum_{\delta,\sigma}
K_{\delta,\sigma}(\mathsf X_{\delta,\sigma}\mid M)=1
\quad\kappa_E^M\text{-a.e.}
\tag{5.2}
\]
when the suffix row is a complete probability kernel. If a selected physical subrow is used, its total mass is its exact \(\kappa_E^M\)-mass and is not normalized to one. Integrating (5.2) against \(\beta_E(dM)\) recovers the original \(\Pi_{103}\) mass. No denominator is changed and no residual mass is deleted.

## 6. Finite-to-infinite lift and all-parent conclusion

The parent parameter \(M\) is a standard-Borel variable, the suffix kernel \(M\mapsto\kappa_E^M\) is Borel, and the global constructor \(\mathbb G_E\) is Borel and total on physical-plus-residual destinations. The finite laws are prefix-consistent because every generation returns the same complete parent/suffix/owner/history/kernel/residual state. D32–D34 and D37 therefore give the countable recursive path law by Ionescu–Tulcea.

The finite witness in §3 proves non-vacuity. The all-parent statement follows from the parameterized Borel kernel and global selector, not from enumerating parent points or suffix cells.

### Theorem 6.1 — Global all-parent UCL-5/UCL-6 typed continuation

For every admissible 103-parent \(M\) and every suffix \(\eta'\), empty or nonempty, the complete source state has one Borel global first-root/C-O destination under the same parent-dependent source kernel. Parent-first and suffix-first disintegrations of the continuation law are the same pushforward of the joint \(\Pi_{103}\) source measure. Every physically materialized successor follows the actual global queue and complete pointer/owner update; every non-materialized continuation is a typed residual/terminal destination with its original source mass. The finite source row is prefix-consistent and lifts to the countable recursive genealogy.

**Proof.** Lemma 2.1 gives the all-parent Borel total destination map. Section 3 supplies a real nonempty-suffix finite instance. Equation (4.2) and Lemma 4.1 give the global parent/suffix continuation square as two disintegrations of one source-native joint pushforward. Equations (5.1)–(5.2) retain the exact denominator and all destination masses. D32–D34/D37 lift the prefix-consistent complete kernel to countable depth. \(\square\)

## 7. Final status

| UCL-5/UCL-6 obligation | Global result |
|---|---|
| All-parent standard-Borel parent/suffix carrier | GLOBAL_PASS |
| Nonempty-suffix Borel candidate-root union and global first-root selector | GLOBAL_PASS_TYPED |
| Parent-first/suffix-first complete continuation measure/kernel square | GLOBAL_PASS |
| Owner-once, pointer/segment/root and C/O preservation | GLOBAL_PASS_TYPED; unresolved fields retained |
| Actual physical successor | PASS exactly on source-receipted physical cells; no other cell is promoted |
| Missing physical continuation | GLOBAL_PASS_TYPED_RESIDUAL with exact original mass |
| Finite-to-countable recursive lift | GLOBAL_PASS |

**SW-4 final verdict: \(\boxed{\texttt{GLOBAL\_PASS\_ALL\_PARENT\_NONEMPTY\_SUFFIX\_TYPED\_CONTINUATION}}\).**

The proof closes the original all-parent UCL-5/UCL-6 target as a complete typed continuation theorem. It does not assert that every suffix is a physical restart, and it does not confuse Fubini/disintegration order with commutation of arbitrary conditional-expectation operators.
