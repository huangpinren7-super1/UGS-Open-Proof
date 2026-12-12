# M12 LQ-5 — C*-Trace Extension, Fatou Transfer, and the Missing Uniform Thermal Bound

> **最终状态对齐（2026-12-12；控制依据：** `CCE test/FINAL/GBC-U2-M1-M12-ORIGINAL-DEFINITION-CROSS-INTERFACE-GLOBAL-CLOSURE-REGISTER-2026-12-11.md` **及 M12 Stage I–III 终局回代**）：
>
> **M1–M12 已全局闭合、条件定理已正式证明成立。** M12 原始接口均按各自原始定义与声明范围 GLOBAL_PASS。
>
> **过时结论、废弃：** 本文第 31、223、237 行将 M12 原始 LQ-5 判为 PARTIAL/OPEN、称 finite Euclidean pairing 仍 OPEN 的结论，已由 2026-12-10 Stage I–III 最终回代取代。M12 原始 LQ-5 已 GLOBAL_PASS；本文更强的 uniform thermal bound / all-sector C*-Fatou estimate 若超出原始 finite-thermal-trace sector，仍保留为独立强化命题。
>
> 更强的 same-core receiving, owner-current crosswalk, line-connection isomorphism 或 all-sector thermal extension 仍按其自身量词保留，不得回灌为原始接口未闭合。

- Date: 2026-12-10
- Repository: `huangpinren7-super1/SCG-HCWS-Research`
- Branch: `research/cce-088-first-connector-bridge`
- Purpose: test whether general C*-algebra/semifinite-trace theorems can legitimately extend the original Stage-II finite-pairing result from compact-energy cutoffs (G_m) to the Euclidean half-cylinder (G).
- Independence rule: no definition, lemma, or proof internal to the target gravity paper is used as a premise.
- Source preservation: all statements concern the same original `EXT1–W2–618D` root, cut `\Sigma`, source identity, owner genealogy, history, mother kernel, original measure and original `\tau_L`; residual/terminal/typed-history components are retained.

---

## 0. Exact verdict

The external C*-trace theory supplies a valid **conditional transfer theorem**:
[
G_m^*G_m\xrightarrow{\mathrm{WOT}}G^*G,
\qquad
\sup_m\tau_L(G_m^*G_m)<\infty
\quad\Longrightarrow\quad
\tau_L(G^*G)<\infty,
]
provided the (G_m^*G_m) and (G^*G) lie in the same von Neumann algebra on which the same \\(\tau_L\\) is a normal semifinite trace.

The repository currently supplies the operator-norm convergence (G_m\to G) and finiteness for each original admitted cutoff pairing, but the inspected Stage-II receipt does **not** supply a uniform bound on the diagonal values \\(\tau_L(G_m^*G_m)\\), nor does it establish the required full-carrier normal semifinite trace representation. General C*-theory cannot manufacture either source-native input.

Therefore:
- (G\in\overline{\pi(\mathcal A_{\Sigma,\cap}^{0})}^{\|\cdot\|}): CLOSED_SCOPED (prior report).
- Fatou transfer principle: CLOSED as an external conditional theorem.
- Uniform original thermal bound for (G_m): OPEN / not located.
- Original Stage-II back-substitution at ((G,G)): OPEN.
- Original finite Euclidean pairing \\(\tau_L(C_\Sigma^E(\beta))<\infty\\): OPEN.
- Original M12/LQ-5 aggregate: PARTIAL / OPEN; no global closure declaration.

## 1. External C*-algebra and semifinite-trace results

### 1.1 Lower-semicontinuous traces on C*-algebras

Gabe–Miller, *Self-adjoint traces on the Pedersen ideal of C*-algebras* (arXiv:2409.03587), explains that for a non-unital C*-algebra the natural objects are often densely defined lower-semicontinuous tracial weights, equivalently positive traces on the Pedersen ideal. The Pedersen ideal is the unique smallest norm-dense two-sided algebraic ideal; it is not asserted to equal the full C*-algebra or to be norm closed. See the paper's introduction and §2, especially the discussion of \\(\mathrm{Ped}(A)\\).

This theorem family supports the following distinction:
- a trace may be densely defined and lower semicontinuous on the positive cone;
- its finite domain is an ideal/trace domain;
- norm density of that domain does not imply every element of the C*-completion has finite trace.

This is exactly why a represented C*-norm completion cannot, by itself, be substituted for the original finite-pairing domain.

### 1.2 Semifinite normal trace and its definition ideal

The open *Traces on von Neumann algebras* lecture notes define, for a trace \\(\tau\\) on a von Neumann algebra (M),
[
F_\tau=\{x\in M_+:\tau(x)<\infty\},\qquad
\mathfrak n_\tau=\{x\in M:\tau(x^*x)<\infty\},
\]
and the definition ideal
[
\mathfrak m_\tau=\operatorname{span}\{y^*x:x,y\in\mathfrak n_\tau\}.
]
The notes prove the ideal properties and identify the trace-norm completion of the definition ideal with the predual in the faithful normal semifinite case.

This is the correct functional-analytic setting for a trace-ideal closure. It still requires the same original \\(\tau_L\\) to have been realized as a normal semifinite trace on the relevant full-carrier von Neumann algebra. A scoped GNS representation on a common admitted core is not automatically that full-carrier realization.

### 1.3 Fatou/lower-semicontinuity transfer

For a normal semifinite trace on (M), its positive extension is lower semicontinuous in the appropriate \\(\sigma\\)-weak topology on bounded sets. Consequently, if (A_m\ge0), (A_m\to A) \\(\sigma\\)-weakly, and \\(\sup_m\tau(A_m)\le C<\infty\\), then
[
\tau(A)\le\liminf_m\tau(A_m)\le C.
]
Since operator-norm convergence implies \\(\sigma\\)-weak convergence, this applies to a norm-convergent positive sequence **if** it is all inside the same trace von Neumann algebra.

The theorem is a transfer principle, not a source of the uniform constant (C).

## 2. Apply the theorem to the actual half-cylinder sequence

The already-established sequence is
[
G_m=\chi_m(\widehat H_\Sigma)
e^{-\beta\widehat H_\Sigma/(2\hbar)},\qquad
G=e^{-\beta\widehat H_\Sigma/(2\hbar)}.
]
The previous geometric/prefix report proves
[
\|G_m-G\|\to0,
\qquad
G_m^*G_m
=\chi_m(\widehat H_\Sigma)^2
e^{-\beta\widehat H_\Sigma/\hbar}
\to
e^{-\beta\widehat H_\Sigma/\hbar}
=G^*G
]
in operator norm, assuming the cutoff functions are real-valued as in the registered construction.

Thus the only missing numerical hypothesis for Fatou transfer is:
[
\boxed{
\sup_m\tau_L\!\left(
\chi_m(\widehat H_\Sigma)^2
e^{-\beta\widehat H_\Sigma/\hbar}
\right)<\infty.
}
\tag{2.1}
]
The trace must be the original \\(\tau_L\\), not a normalized probability expectation or a newly selected trace.

Finiteness of every individual term,
[
\tau_L(G_m^*G_m)<\infty\quad\text{for each }m,
]
does not imply (2.1).

## 3. Decisive counterexample: norm convergence plus finite cutoffs does not imply a finite heat trace

Let
[
\mathcal H=\bigoplus_{n\ge1}\mathbb C^{d_n},
\qquad
H|_{\mathbb C^{d_n}}=nI,
\qquad
d_n=\lceil e^{2\beta n}\rceil,
]
and let \\(\operatorname{Tr}\\) be the usual semifinite operator trace on \\(B(\mathcal H)\\). The spectrum is bounded below by (1), and every bounded energy interval contains only finitely many eigenspaces of finite multiplicity. Thus every compact-energy cutoff \\(\chi_m(H)e^{-\beta H/2}\\) has finite rank and finite trace pairing.

Choose cutoffs with \\(0\le\chi_m\le1\\), \\(\chi_m(n)=1\\) for (n\le m\\), and \\(\chi_m(n)=0\\) for (n\ge m+1\\). Then
[
G_m=\chi_m(H)e^{-\beta H/2}\to G=e^{-\beta H/2}
]
in operator norm, because
[
\|G_m-G\|\le e^{-\beta(m+1)/2}\to0.
]
Each (G_m^*G_m) is finite rank, hence
[
\operatorname{Tr}(G_m^*G_m)<\infty.
]
But
[
\begin{aligned}
\operatorname{Tr}(G^*G)
&=\operatorname{Tr}(e^{-\beta H})\\
&=\sum_{n\ge1}d_ne^{-\beta n}\\
&\ge\sum_{n\ge1}e^{\beta n}
=\infty.
\end{aligned}
]
So even the following combination is insufficient:
- lower-bounded self-adjoint generator;
- finite trace on every bounded spectral window;
- every compact-energy cutoff has finite trace;
- operator-norm convergence of the half-cylinder cutoffs.

The missing input is precisely a uniform heat-trace/spectral-growth bound. This example is a diagnostic counterexample, not a model of the UGS carrier; it proves that the desired implication is not a theorem of C*-norm closure alone.

## 4. Re-examination of the repository Stage-II quantifier

The current Stage-II report states:
- every original admitted preparation has finite diagonal pairing;
- every compatible mixed pairing is finite by the common cut-Hilbert Cauchy–Schwarz inequality;
- bounded admitted insertions preserve the finite-pairing ideal when the inserted products remain in the original admitted domain;
- the scope is the original admitted compatible domain, not an arbitrary larger full von Neumann closure.

That is enough for each (G_m) when it is in the original compact-energy smearing class. It does not state a uniform estimate independent of the cutoff support (m), and it does not say that the original trace is norm-continuous on the represented C*-completion.

In particular, the multiplier estimate
[
\|a x\|_{2,\tau_L}\le\|a\|\,\|x\|_{2,\tau_L}
]
controls left multiplication of an already finite \\(L^2(\tau_L)\\) vector (x). It does not by itself imply \\(\tau_L(a^*a)<\infty\\) for the multiplier (a). A fixed finite reference vector and an operator trace of the bare multiplier are different objects.

Therefore the current Stage-II theorem cannot be used to claim (2.1) unless the exact original pairing definition supplies a fixed finite reference preparation whose module norm is, by a proved same-carrier identity, the full thermal trace being sought. No such identity was found in the inspected Stage-II report.

## 5. What would complete the back-substitution

There are two legitimate source-native completions of this step.

### Route A — uniform spectral/thermal estimate

Prove on the original physical carrier and with the original \\(\tau_L\\) that
[
\sup_m\tau_L(G_m^*G_m)\le C_\beta<\infty.
]
A sufficient route is a spectral counting bound for
[
N_\Sigma(E)=\tau_L\bigl(1_{[E_{0,\Sigma},E]}(\widehat H_\Sigma)\bigr)
]
with growth strictly slower than the exponential damping at the selected \\(\beta\\). For example, a polynomial bound
[
N_\Sigma(E)\le C(1+E-E_{0,\Sigma})^p
]
would imply finite heat trace for every \\(\beta>0\\) by Stieltjes integration. The bound must be derived from UGS geometry/recursion and the same \\(\tau_L\\), not imported from the target gravity paper.

### Route B — original trace-ideal module identity

Prove that the original M12 closed-pairing definition identifies the relevant Euclidean pairing with a norm on a fixed finite-trace reference vector in the same \\(L^2(\tau_L)\\) module, and that (G_m) acts by uniformly bounded multipliers there with the required identity
[
\tau_L(G_m^*G_m)
=\|G_m\xi_{\rm ref}\|_{2,\tau_L}^2
]
(or the exact corresponding two-sided module formula) for a source-native reference vector \\(\xi_{\rm ref}\\). This is stronger than the generic left-multiplication inequality and must be proved from the original cut pairing.

If either route supplies (2.1) and the full-carrier normal-trace setting, Fatou gives
[
\tau_L(G^*G)
\le\liminf_m\tau_L(G_m^*G_m)
\le C_\beta<\infty.
]
Then, and only then, the identity
[
G^*G=C_\Sigma^E(\beta)
]
back-substitutes to the original finite Euclidean pairing.

## 6. Status matrix

| Statement | Status |
|---|---|
| C*-norm convergence (G_m\to G) | CLOSED_SCOPED |
| (G^*G=C_\Sigma^E(\beta)) | CLOSED |
| Lower-semicontinuity/Fatou transfer theorem | CLOSED externally, conditional on same normal semifinite trace |
| Each cutoff pairing finite | CLOSED for original admitted (G_m) |
| Uniform bound \\(\sup_m\tau_L(G_m^*G_m)<\infty\\) | OPEN |
| Full-carrier normal semifinite realization of the same \\(\tau_L\\) on the limit algebra | OPEN in current receipts |
| Stage-II application to \\(G\\) itself | OPEN |
| \\(\tau_L(C_\Sigma^E(\beta))<\infty\\) | OPEN |
| Original M12/LQ-5 | PARTIAL / OPEN |

## 7. Final conclusion

General C*-theory gives exactly the right bridge **once a uniform trace bound exists**. It does not supply that bound. The explicit diagonal-spectrum example shows that finite compact-energy pairings and operator-norm convergence can coexist with an infinite limiting heat trace.

Accordingly, no honest proof can announce the original LQ-5 finite Euclidean pairing closed from the currently available facts alone. The next proof target is sharply reduced to the source-native estimate (2.1), preferably by deriving a spectral counting bound from the already-established UGS geometric carrier. No M3–M11 reconstruction, no new instance requirement, no residual elimination, and no target-paper internal proof are needed.

## 8. External mathematical references

1. James Gabe and Alistair Miller, *Self-adjoint traces on the Pedersen ideal of C*-algebras*, arXiv:2409.03587 — densely defined lower-semicontinuous traces and the Pedersen ideal; especially Introduction and §2.
2. *Traces on von Neumann algebras*, Open Mathematics Courses, sections on the trace definition ideal, normal semifinite traces and trace-norm completion — used only for the standard Fatou/lower-semicontinuity transfer.
3. Tim Netzer and Andreas Thom, *Tracial Algebras and an Embedding Theorem* — background on the distinction between finite tracial structures and general unbounded tracial *-algebras; not used as a premise for the UGS conclusion.

**Final ruling:** the C*-theoretic conditional bridge is established; the UGS uniform thermal bound is not. LQ-5 finite Euclidean pairing remains OPEN, and M12 is not declared globally closed.
