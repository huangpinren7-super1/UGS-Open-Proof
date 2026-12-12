# M12/LQ-5 — Three-Route Same-Trace Domination and Thermal-Majorant Audit

- Date: 2026-12-10
- Branch: research/cce-088-first-connector-bridge
- Target:
  \[
  \sup_m\tau_L\!\left(\chi_m(\widehat H_\Sigma)^2
  e^{-\beta\widehat H_\Sigma/\hbar}\right)<\infty.
  \tag{T}
  \]
- Scope: composition audit of existing M9/M10/M11/M12 trace, spectral, Hilbert-algebra, energy-domination and UGS recursive-tail receipts.
- Preservation: same EXT1–W2–618D source root, physical cut and Hilbert, original unnormalized \tau_L, source identity, owner genealogy, complete history, mother kernel, original measure, denominator/RN provenance, and every physical/terminal/typed-residual destination. No residual deletion, zeroing, conditioning or renormalization.
- Ruling: all three routes were tested. Their abstract implications are valid, but none presently derives (T) from H2-8/H2-9 because the source/event-fibre exponential moment has not been transferred to the original operator trace. No false GLOBAL_PASS for (T) is claimed.

## 0. Executive result

The repository contains many of the needed trace theorems:

1. M9 original unnormalized Lorentzian pairing and its preparation-generated cut-Hilbert representation.
2. M10 multiplicativity of already-finite admitted product pairings.
3. M12 Stage II: finiteness of every original admitted compatible inserted pairing.
4. M12 Stage III: Appendix E.2 Hilbert-algebra trace construction, the same original faithful normal semifinite trace on the declared left algebra, the identity
   \[
   \nu_\Sigma(B)=\tau_L(\mathbf1_B(\widehat H_\Sigma)),
   \]
   and finite trace of every bounded spectral window.
5. M7 H2-8/H2-9: a source-native exponential kinetic-energy moment summed over all finite regular words and residual-count strata on the certified common-chart/SW-2 RN domain.

The gap is not a lack of trace theory or source-energy estimates. It is the missing **same-trace comparison map** between the source/event-fibre measure in item 5 and the physical spectral-projection trace in item 4.

The rigorous implication is:
\[
\text{source exponential moment}
+\boxed{\text{trace-preserving spectral domination}}
\Longrightarrow
\text{uniform thermal bound (T)}.
\]
The boxed domination is not established by the current receipts. A source measure and an operator trace may share the same source root while remaining different mathematical functionals.

## 1. Existing trace theorem inventory — exact reuse

### 1.1 M9 original trace/pairing

The M9 original-global theorem supplies the original unnormalized Lorentzian scalar/pairing on the original admitted preparation class and its cut-Hilbert Gram representation. This is the correct original \tau_L input. It is not a probability expectation on D37 paths and does not identify the D37 probability law with an operator trace.

### 1.2 M10 product trace theorem

The M10 reuse/product-spectral theorem proves tensor/product factorization of pairings already in M10's original finite-pairing domain. Its product spectral theorem is explicitly conditional on the one-factor spectral/trace data. Multiplicativity cannot create the missing one-factor heat-trace bound.

### 1.3 M12 Stage II

The Stage-II report proves
\[
|\zeta_L(\operatorname{cl}_\Sigma(F^\dagger G))|<\infty
\]
for all pairs in the original admitted compatible-pair domain. Its multiplier inequalities apply to already-finite admitted preparations and compatible insertions. It expressly does not assert that a bare bounded cylinder multiplier is automatically in the original \(L^1(\tau_L)\) or \(L^2(\tau_L)\) ideal.

### 1.4 M12 Stage III / Appendix E.2

The Stage-III report constructs the original Hilbert-algebra trace on the declared admitted left algebra, with
\[
\tau_L(A)=\sup_m\langle e_m|A|e_m\rangle_L,\quad A\ge0,
\]
and identifies the same positive Radon measure with the same Stone spectral PVM:
\[
\nu_\Sigma(B)=\tau_L(\mathbf1_B(\widehat H_\Sigma)).
\]
It proves
\[
N_\Sigma(E)=\nu_\Sigma([E_{0,\Sigma},E])<\infty
\]
for each bounded E. This is local finiteness, not a quantitative growth law as \(E\to\infty\).

The Stage-III report itself states that the uninserted thermal trace is an extended nonnegative value and that finiteness is asserted only in the finite-thermal-trace sectors covered by the original Appendix E.2 scope. It does not derive a universal UGS-native thermal majorant for an arbitrary infinite-dimensional sector.

### 1.5 M7 dual-trace descent

The M7 dual-trace composition report composes source-record derivative descent and physical-edge readout on the registered \(U_{d_2}\) test charts. It explicitly does not prove full-carrier equality of source-record and physical-trace readouts on every admitted physical edge and every source tangent. It is a derivative/readout identity on a localized test domain, not an operator-valued conditional expectation or trace-preserving map for Stone spectral projections.

### 1.6 M9 trace-density audit

The M9 E0B trace-density audit distinguishes:
- original unnormalized Lorentzian closure trace;
- D37 probability measure and path Hilbert;
- source/observation correspondence measures.

It records that a D37 trace-density/diagonal-evaluation representation of the original operator trace is not supplied. The finite-dimensional source-Riesz inverse-density identity is conditional on an actual source-to-operator-algebra representation and faithful density; the full source representation and density are not instantiated. The later M9 exchange audit preserves this obstruction.

This is exactly why the H2-8/H2-9 source moment cannot simply be called a \tau_L moment.

## 2. Route I — source-tail domination of physical spectral projections

### 2.1 Abstract transfer theorem

Let X be the complete source/event-fibre carrier with unchanged measure \(\Lambda^{\rm ev}\), and let \(\mathcal E_{\rm src}\ge0\) be the source kinetic-energy observable. H2-9 gives
\[
M_\eta:=\int_X e^{\eta\mathcal E_{\rm src}(x)}
\,d\Lambda^{\rm ev}(x)<\infty.
\tag{2.1}
\]

A sufficient source-to-physical theorem would provide, for all R≥0, a trace-compatible comparison such as
\[
N_\Sigma(E_0+R)
\le C_0+C_1 e^{\eta cR}M_\eta,
\qquad \eta c<\beta/\hbar.
\tag{2.2}
\]
Then Stieltjes integration by parts gives
\[
\int_0^\infty e^{-aR}\,dN_\Sigma(E_0+R)<\infty,
\qquad a=\beta/\hbar,
\]
and hence (T) for \(0\le\chi_m\le1\).

A more structural sufficient condition is a positive normal map from the source energy algebra into the physical von Neumann algebra which preserves the original unnormalized \tau_L and provides operator-order domination of the relevant spectral projections. It must preserve \tau_L, not merely the source probability law.

### 2.2 Existing UGS composition attempt

H2-8/H2-9 prove the wordwise source moment
\[
\int e^{\frac{\beta}{2}S_{\rm all}}\,
d\Lambda^{\rm ev}_{q,w}(u_0)
\le C_hC_{\beta,*}
\frac{(\mu C_{\beta,*})^q}{q!},
\]
and after summing all registered disjoint regular \((q,w)\) cells,
\[
\sum_{q,w}\int e^{\frac{\beta}{2}S_{\rm all}}\,
d\Lambda^{\rm ev}_{q,w}(u_0)
\le C_hC_{\beta,*}e^{\mu C_{\beta,*}}<\infty.
\tag{2.3}
\]
All finite residual-count strata are retained. The scope remains the certified common-chart/SW-2 RN domain.

M12 Stage I separately gives the physical Stone lower bound through a compressed source-energy quadratic form. The two objects are:
- a multiplication energy observable on the complete D37 path Hilbert;
- the physical Stone generator on the M12 physical Hilbert.

The existing form comparison establishes the physical lower bound. It does not establish a trace-preserving spectral projection domination. A form compression alone does not count the multiplicity of physical states below energy E.

The M7 dual-trace composition supplies only the localized \(U_{d_2}\) physical-edge derivative/readout equality. It does not upgrade (2.3) to the full original operator-trace spectral measure.

**Route-I ruling: OPEN.** The source moment is proved; same-\tau_L spectral domination is not.

## 3. Route II — direct same-trace exponential moment

A sufficient direct theorem is
\[
\tau_L(e^{b(\widehat H_\Sigma-E_0I)})<\infty
\tag{3.1}
\]
for some b>0. It yields
\[
N_\Sigma(E_0+R)
\le e^{bR}\,
\tau_L(e^{b(\widehat H_\Sigma-E_0I)}),
\]
and for every \(a=\beta/\hbar>b\),
\[
\tau_L(e^{-a(\widehat H_\Sigma-E_0I)})
\le
\tau_L(e^{b(\widehat H_\Sigma-E_0I)})<\infty.
\]
More generally, a directly proved \tau_L-Laplace integral at the target value a suffices without a positive exponential moment.

The source moment (2.3) is not (3.1): its measure is \(\Lambda^{\rm ev}\), and its energy operator acts on the D37 path Hilbert. The M12 physical generator is related through a quadratic-form compression, not a trace-preserving unitary identification of the two Hilbert algebras. No current receipt proves equality or a one-sided inequality between these two moments.

The M9 E0B trace-density/diagonal-evaluation theorem is the missing operator-algebra coupling. Its source-observation *-representation, full density, and weighted diagonal readout remain uninstantiated on the full original cut. The localized M7 derivative descent cannot substitute for this.

**Route-II ruling: OPEN.** No same-original-\tau_L exponential moment has been obtained from the source moment.

## 4. Route III — direct trace-ideal majorant for the Euclidean half-cylinder

Let
\[
G=e^{-\beta\widehat H_\Sigma/(2\hbar)}.
\]
The desired result is exactly
\[
G\in L^2(\tau_L),\qquad
\|G\|_{2,\tau_L}^2
=\tau_L(G^\dagger G)
=\tau_L(e^{-\beta\widehat H_\Sigma/\hbar})<\infty.
\tag{4.1}
\]

There are two valid routes:
1. Prove G is an original admitted preparation/bounded insertion in the precise Stage-II domain. Then Stage II applies directly to (G,G).
2. Prove a trace-ideal estimate \(\|G\|_{2,\tau_L}^2\le C_{\Sigma,\beta}\) from a source-native trace-compatible module identity.

Neither has been found.

The half-cylinder is bounded by the Stone lower bound, but boundedness does not imply \(L^2(\tau_L)\)-membership. Stage II's multiplier inequality only controls multiplication of an already finite-norm admitted element. It does not make a bare bounded multiplier trace-class.

For the cutoffs
\[
G_m=\chi_m(\widehat H_\Sigma)e^{-\beta\widehat H_\Sigma/(2\hbar)},
\]
each \(\tau_L(G_m^\dagger G_m)\) is finite by the original compact-energy domain. However, no uniform bound in m follows from pointwise finiteness, operator-norm convergence, or the local approximate identity \(e_m\). The Pedersen/trace ideal is dense but is not generally norm closed.

**Route-III ruling: OPEN.** No original admitted-membership receipt for G and no trace-ideal majorant have been located.

## 5. Logical obstruction: current receipts do not entail (T)

The following standard model shows why finite spectral windows plus norm-convergent cutoffs plus finite individual cutoff traces are insufficient.

Let
\[
\mathcal H=\bigoplus_{n\ge1}\mathbb C^{d_n},\qquad
H|_{\mathbb C^{d_n}}=nI,\qquad
d_n=\lceil e^{2an}\rceil,
\]
where \(a=\beta/\hbar>0\). Then H≥I, every bounded spectral window has finite rank, and smooth compact-energy cutoffs \(G_m=\chi_m(H)e^{-aH/2}\) are finite rank and converge in operator norm to \(G=e^{-aH/2}\). Nevertheless,
\[
\operatorname{Tr}(G^\dagger G)
=\sum_{n\ge1}d_ne^{-an}
\ge\sum_{n\ge1}e^{an}
=\infty.
\]
This is not asserted to be a model of the UGS carrier. It proves that the established operator-theoretic facts alone cannot force (T). A quantitative same-trace growth or trace-ideal estimate is indispensable.

Likewise, an independent source probability space can have a finite exponential moment while the unrelated physical trace above is infinite. To rule this out for UGS, the source-to-physical trace-preserving map—not another source moment—is required.

## 6. Exact minimal missing theorem (no added acceptance conditions)

The three routes reduce to one source-native bridge, stated in the weakest useful form:

**Same-source trace domination theorem.** On the original fixed cut \Sigma, there exists a positive normal trace-compatible transfer/readout from the complete UGS source/event-fibre energy data to the original physical Stone spectral algebra such that:
1. it uses the same original unnormalized \tau_L and the same physical Stone generator;
2. it preserves the original source measure, owner genealogy, kernel, denominator/RN provenance and every typed physical/terminal/residual destination;
3. it gives spectral counting domination with Laplace exponent strictly below \beta/\hbar, or directly gives (T).

This is not a new M12 axiom. It is the single theorem-level implication needed to use the already-proved H2-8/H2-9 moment for the original trace.

The most direct way to prove it is to locate/complete the M9 E0B operator-algebra representation and weighted diagonal readout on the full original cut, then compose it with the existing source-energy/Stone form comparison. The current M7 \(U_{d_2}\) derivative identity is reusable on its localized domain but does not close the global trace map.

## 7. Three-route status matrix

| Route | Existing theorem reused | Missing source-native arrow | Status |
|---|---|---|---|
| I. Source-tail to spectral projection domination | H2-8/H2-9; M7 dual-trace local descent; M12 Stage III PVM identity | Full-carrier trace-preserving spectral domination on same \tau_L | **OPEN** |
| II. Same-\tau_L exponential moment | H2-9 source exponential moment; M12 Stone lower bound and PVM lift | Identify source moment with or dominate it by \tau_L exponential moment | **OPEN** |
| III. Direct Euclidean trace-ideal majorant | Stage II all admitted pairings; Stage III Hilbert-algebra trace and finite windows; C*-Fatou theorem | Original admitted membership of G or uniform \(L^2(\tau_L)\) bound | **OPEN** |

- Source/event-fibre exponential moment: **PASS_SCOPED** on the certified common-chart/SW-2 RN domain.
- Original trace \tau_L on the admitted left algebra and spectral projections: **CLOSED** by Stage III on its declared scope.
- Every bounded spectral window: **CLOSED**.
- Quantitative growth of \(N_\Sigma(E)\): **NOT ESTABLISHED**.
- Uniform thermal bound (T): **OPEN**.
- The original Stage-III finite-thermal-trace scope is retained as written; no universal heat-trace claim is added.

## 8. Controlling repository receipts

1. GBC-U2-M12-LQ5-THIRD-STAGE-APPENDIX-E2-TRACE-EUCLIDEAN-FINAL-CLOSURE-2026-12-10.md — same original trace, PVM identification, finite windows, explicit finite-thermal-trace scope.
2. GBC-U2-M12-LQ5-SECOND-STAGE-ALL-ADMITTED-PAIRINGS-FINITE-TRACE-IDEAL-COMPOSITION-2026-12-10.md — all original admitted inserted pairings; multiplier/trace-ideal scope.
3. GBC-U2-M12-LQ5-CSTAR-FATOU-TRANSFER-AND-UNIFORM-THERMAL-BOUND-2026-12-10.md — conditional Fatou and exact uniform cutoff target.
4. GBC-U2-M12-LQ5-DUAL-ROUTE-SPECTRAL-COUNTING-AND-UGS-ENERGY-TAIL-AUDIT-2026-12-10.md — polynomial counting implication and H2-8/H2-9 moment.
5. GBC-U2-M7-2D6E-H2-8_Source_Kinetic_Majorant_q0_and_Recursive_Residual_GC_Tail_2026-12-01.md — source kinetic moment.
6. GBC-U2-M7-2D6E-H2-9_Recursive_Source_Coarea_Cocycle_and_Complete_Envelope_Tail_2026-12-01.md — all-word, all finite residual-count strata exponential tail.
7. M7_AllWord_FixedFibre_Domination_and_Selector_Coercivity_Audit_2026-12-04.md — complete regular fixed-fibre mass tail and explicit no deterministic energy cap.
8. UGS_SourceNative_Uniform_Energy_and_Owner_Budget_Derivation_2026-12-04.md — pathwise/random source energy budgets; no deterministic support cap.
9. GBC-U2-M7-DUAL-TRACE-OVERLAP-COMPOSITION-01_Common-Regular-Stratum_and_Physical-Trace_Descent_2026-12-05.md — localized \(U_{d_2}\) physical-trace derivative/readout composition and full-carrier limitation.
10. GBC-U2-M9-E0B-TRACE-DENSITY-01_Original_Lorentzian_Trace_to_UGS_D37_Density_Bridge_2026-12-04.md — original trace versus D37 probability and missing trace-density/diagonal map.
11. GBC-U2-M9-E0B-EXCHANGE-05_Source_Representation_Obstruction_and_Readout_Transfer_Theorem_2026-12-05.md — conditional inverse-density readout transfer; full representation not instantiated.
12. GBC-U2-M12-M10-REUSE_PRODUCT_SPECTRAL_TRACE_THEOREM_AND_ORIGINAL_LQ5_VERDICT_2026-12-05.md — product trace multiplicativity is conditional on one-factor trace data.

**Final ruling:** all three routes have been followed to the current repository boundary. The source-side exponential moment and physical-side original trace/PVM identity are each established results, but their trace-preserving bridge is absent. It would be invalid to claim the uniform thermal bound by equating the D37 source expectation with \tau_L, promoting local \(U_{d_2}\) derivative descent to a global trace identity, or using operator-norm convergence of \(G_m\). The precise next proof target is the M9 E0B same-source operator-algebra/diagonal-trace transfer on the full original cut, composed with the existing M12 source-energy/Stone comparison.
