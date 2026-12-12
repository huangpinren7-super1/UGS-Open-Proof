# GBC-U2-M6E-3D — Leading 4D Curvature, Weyl Tidal Matrix and Local Optical-Shear Calculation

- Date: 2026-11-30
- Branch: \`research/cce-088-first-connector-bridge\`
- Scope: \`CCE test/gravity/\` only; no runner, Actions, CI, HCWS or SCG edits.
- Inputs: M6E-3A/3B/3C; M7-2D5A-2/B/C; M7-2D6D; EB1A-0C; M3A/M4A/M5A.
- Ruling: **The leading analytic 618D support-volume/Löwner field admits an explicit stationary 4D metric. Its scalar curvature is nonzero, and its Weyl tidal matrix has a nonzero trace-free screen part which generates local optical shear for a source-centred null geodesic pencil. This is a leading-field calculation, conditional on the still-open KKT \(C^2\) remainder and D15/common-kernel projection equality; it is not yet a full M6E closure.**

## 0. Scope and exact source lock

Keep the same registered \(N=100\), \(618=606+6+6\), \(H_*\) parent and narrow \(d_2\) Palm subcell:
\[
\delta=10^{-50},\quad q_0=10^{-10},\quad
R_0=\sqrt{0.99},\quad
s_0=\frac{496-R_0}{1-q_0}.
\]
The complete Palm normalizer remains \(\lambda_E(h)\). No subcell renormalization is made. The W2 denominator \(\bar D(Y)\) and GC partition \(Z_\epsilon(F_s)\) remain distinct. The regular subcell is a positive-mass tagged component; all complementary, terminal, unresolved, defective and other typed destinations retain their original masses.

This report does not differentiate \(r_{\rm LC}\). It uses only the separate smooth local support-volume field \(r_{\rm vol}\) from M6E-3A.

## 1. Complete leading spatial 2-jets

Use normalized position coordinates \(\ell=(\ell_x,\ell_y,\ell_z)\), with physical position \(X=x_{a99}+\epsilon\ell\), and define
\[
R=(1-\ell_y^2-\ell_z^2)^{1/2},\quad
U=\ell_x-R,\quad W=U+495,
\quad \omega_3=\frac{4\pi}{3}.
\]
The leading fields recovered in M6E-3B/C are
\[
\bar r(\ell)=\left(\frac{8W}{\omega_3s_0^2}\right)^{1/3},
\qquad r_{\rm vol}=\lambda\delta\,\bar r\,[1+o(1)],
\]
\[
A_3=
\begin{pmatrix}
W/s_0^2&-\ell_y/R&-\ell_z/R\\
0&1&0\\0&0&1
\end{pmatrix},\qquad
Q=3\lambda^2\delta^2 A_3A_3^T
\]
at leading order.

The exact derivative identities for the leading scale are
\[
W_x=1,\quad W_y=\ell_y/R,\quad W_z=\ell_z/R,
\]
\[
W_{xx}=W_{xy}=W_{xz}=0,\quad
W_{yy}=(1-\ell_z^2)/R^3,\quad
W_{yz}=\ell_y\ell_z/R^3,\quad
W_{zz}=(1-\ell_y^2)/R^3,
\]
\[
\bar r_i=\frac{\bar r}{3W}W_i,\qquad
\bar r_{ij}=\bar r\left(\frac{W_{ij}}{3W}
-\frac{2W_iW_j}{9W^2}\right).
\]
At \(\ell_0=(1,0.1,0)\), \(W_0=496-\sqrt{0.99}\), the evaluated leading scale jet is
\[
\bar r_0=0.156842561685794376318070627446,
\]
\[
\nabla_\ell\bar r_0=
(1.05616817140053088829\!\times10^{-4},
1.06148895153070659758\!\times10^{-5},0),
\]
\[
D_\ell^2\bar r_0=
\begin{pmatrix}
-1.42243431156681244808\!\times10^{-7}&-1.42960027284685055948\!\times10^{-8}&0\\
-1.42960027284685055948\!\times10^{-8}&1.07219669412887972672\!\times10^{-4}&0\\
0&0&1.06148895153070659758\!\times10^{-4}
\end{pmatrix}.
\]
Thus \(D_X r_{\rm vol}=(\lambda\delta/\epsilon)D_\ell\bar r\) and \(D_X^2r_{\rm vol}=(\lambda\delta/\epsilon^2)D_\ell^2\bar r\) for the leading field.

For the leading centre, after subtracting its constant Galilean centre value,
\[
c_1(\ell)=\lambda(q_c-q_0)
=-\frac{\lambda}{s_0}(W-W_0),\qquad c_2=c_3=0.
\]
Consequently
\[
(c_1)_{ij}=-\frac{\lambda}{s_0}W_{ij}.
\]
At the registered centre the only nonzero entries are
\[
(c_1)_{yy}=-0.00205086753975554447068\,\lambda,\qquad
(c_1)_{zz}=-0.00203035886435798902598\,\lambda,
\]
with all \(xx,xy,xz,yz\) entries zero. The first jet is the M7-2D5B/C same-source result, not a new boost or source.

The leading shape second derivatives, calculated by differentiating \(Q=3\lambda^2\delta^2A_3A_3^T\), are as follows. Each displayed matrix is \(Q_{ij}/(\lambda^2\delta^2)\):
\[
Q_{xx}/(\lambda^2\delta^2)=
\begin{pmatrix}9.99339061656138652\!\times10^{-11}&0&0\\0&0&0\\0&0&0\end{pmatrix},
\quad
Q_{xy}/(\lambda^2\delta^2)=
\begin{pmatrix}1.00437354723007662\!\times10^{-11}&0&0\\0&0&0\\0&0&0\end{pmatrix},
\]
\[
Q_{xz}=0,
\]
\[
Q_{yy}/(\lambda^2\delta^2)=
\begin{pmatrix}
6.36917079037348828&-0.922899738530038637&0\\
-0.922899738530038637&0&0\\0&0&0
\end{pmatrix},
\]
\[
Q_{yz}/(\lambda^2\delta^2)=
\begin{pmatrix}
0&0&-0.304556913714912750\\
0&0&0\\
-0.304556913714912750&0&0
\end{pmatrix},
\]
\[
Q_{zz}/(\lambda^2\delta^2)=
\begin{pmatrix}
6.12182435335947950&-0.304556913714912750&0\\
-0.304556913714912750&0&0\\0&0&0
\end{pmatrix}.
\]
These are the second derivatives of the explicit leading affine-source shape. They do not replace the missing outward interval evaluation of the full differentiated KKT system (M6E-3A, equation (5.1)). In particular, no \(D^2E_{\rm KKT}\) bound is asserted here.

## 2. The leading 4D metric in adapted coordinates

Let
\[
C=\frac13\left(\frac{8}{\omega_3s_0^2}\right)^{2/3},
\qquad W_0=496-\sqrt{0.99}=s_0(1-q_0).
\]
Since \(\bar r^2=3CW^{2/3}\), and since \(A_3^{-1}\) sends the normalized spatial coframe to \(s_0^2W^{-1}dU, d\ell_y,d\ell_z\), the leading metric from the M6E-3A candidate
\[
g^\star=r_{\rm vol}^2[-dt^2+(dX-c\,dt)^TQ^{-1}(dX-c\,dt)]
\]
takes the exact leading form
\[
\boxed{
ds^2=-3C\lambda^2\delta^2W^{2/3}dt^2
+\epsilon^2Cs_0^4W^{-4/3}
\left(dU-\frac{c_1(W)}{\epsilon}dt\right)^2
+\epsilon^2CW^{2/3}(d\ell_y^2+d\ell_z^2),
}
\tag{2.1}
\]
where
\[
c_1(W)=-\frac{\lambda}{s_0}(W-W_0),\qquad
U=\ell_x-\sqrt{1-\ell_y^2-\ell_z^2},\quad W=U+495.
\]
This is not an arbitrary lapse/shift choice: all three coefficients are the leading same-source \(r_{\rm vol},c,Q\) fields above. The \(\epsilon\) factors are retained because \(X=x_{a99}+\epsilon\ell\). The constant boost has only set the centre value of \(c\) to zero; its derivatives are unchanged.

The metric is a warped product of a two-dimensional Lorentzian \((t,U)\) base and a flat two-plane with warp factor \(\sqrt{B}\), where \(B=\epsilon^2CW^{2/3}\). Direct contraction of the base curvature and the warped-product terms gives the scalar curvature at the registered centre:
\[
\boxed{
{}^{(4)}R_{\rm lead}(p_0)
=\frac{2(s_0^2-\delta^2)}
{3C\delta^2\epsilon^2s_0^4W_0^{2/3}}>0.
}
\tag{2.2}
\]
Numerically,
\[
{}^{(4)}R_{\rm lead}(p_0)
=3.31805016822727340512292234391805\times10^{96}\,\epsilon^{-2}.
\]
The sign uses the same Riemann convention as M6E-3C, for which the leading spatial scalar is \(-2/(9Cs_0^4W^{2/3})\). Thus the leading 4D metric is not flat. The value is a leading-field result, not yet an interval enclosure for the full KKT-corrected metric.

For reference, the orthonormal Einstein tensor at the centre of this leading metric has
\[
G_{\hat0\hat0}
=-\frac{1}{9C\epsilon^2s_0^4W_0^{2/3}},\qquad
G_{\hat U\hat U}
=\frac{1}{3C\epsilon^2s_0^4W_0^{2/3}},
\]
\[
G_{\hat y\hat y}=G_{\hat z\hat z}
=-\frac{3s_0^2-\delta^2}
{9C\delta^2\epsilon^2s_0^4W_0^{2/3}},
\qquad G_{\hat0\hat U}=0.
\]
In particular, this leading candidate is not a vacuum solution. A source-coupled field equation must be derived from the original owner/source functional; these entries are not identified with a stress tensor by fiat.

## 3. Nonzero Weyl tidal anisotropy and generated local optical shear

At the centre \(c_1=0\). Use the orthonormal frame
\[
e_{\hat0}=N^{-1}\partial_t,\quad
e_{\hat U}=A^{-1/2}\partial_U,\quad
e_{\hat y}=B^{-1/2}\partial_{\ell_y},\quad
e_{\hat z}=B^{-1/2}\partial_{\ell_z},
\]
where \(N^2=3C\lambda^2\delta^2W_0^{2/3}\),
\(A=\epsilon^2Cs_0^4W_0^{-4/3}\), and
\(B=\epsilon^2CW_0^{2/3}\).
Choose the null initial tangent and screen
\[
k=e_{\hat0}+e_{\hat y},\qquad
E_1=e_{\hat U},\quad E_2=e_{\hat z}.
\]
These are a legitimate local null direction and orthonormal screen for the same leading metric. The exact Weyl contractions at the centre are
\[
\boxed{
C(E_1,k,E_1,k)
=-\frac{1}{6C\delta^2\epsilon^2s_0^2W_0^{2/3}},
\qquad
C(E_2,k,E_2,k)
=+\frac{1}{6C\delta^2\epsilon^2s_0^2W_0^{2/3}},
}
\tag{3.1}
\]
and the off-diagonal screen component vanishes by the \(y\leftrightarrow z\) reflection symmetry. The trace-free screen tidal matrix is therefore nonzero:
\[
[C_{AkBk}]^{TF}
=\frac{1}{6C\delta^2\epsilon^2s_0^2W_0^{2/3}}
\begin{pmatrix}-1&0\\0&1\end{pmatrix}.
\tag{3.2}
\]
Its eigenvalue magnitude at \(\epsilon=1\) is
\[
8.295125420568183512807306\times10^{95}.
\]

Let \(\eta\) be affine parameter on the null geodesic pencil emitted from the centre with this initial direction, and take the regular vertex condition (the limiting screen is round, so \(\sigma_{AB}(0)=0\)). The Sachs propagation equation gives
\[
\left.\frac{D\sigma_{AB}}{d\eta}\right|_{\eta=0}
=-[C_{AkBk}]^{TF}\ne0.
\]
Hence
\[
\sigma_{AB}(\eta)
=-\eta[C_{AkBk}]^{TF}+O(\eta^2),
\]
so the congruence has nonzero optical shear for all sufficiently small positive \(\eta\). The local geodesic and Jacobi equations give a non-caustic interval \(0<\eta<\eta_*\) after shrinking the interval if necessary; the Jacobi determinant has its standard positive \(\eta^4(1+O(\eta))\) vertex behavior.

This is a genuine optical-shear calculation from the Weyl tensor of the leading source-generated metric, not the M7-2D1 velocity-fibre boundary derivative. It does not reuse M4A's zero-shear result: M4A's exact zero shear belongs to the old M2 affine-flat metric and its old spherical generators. The new anisotropic metric requires its own null geodesics and its own characteristic data.

## 4. What this calculation closes and what it does not

**New leading-field computations:**
1. The leading \(r_{\rm vol}\) spatial 2-jet is evaluated analytically at the registered centre.
2. The leading \(c\) and \(Q\) spatial Hessians are explicitly differentiated.
3. The leading stationary 4D metric is reduced to a two-dimensional base warped over a flat two-plane.
4. Its scalar curvature is explicitly nonzero.
5. Its Weyl tidal matrix has a nonzero trace-free screen component, and the Sachs equation yields a local nonzero optical shear for a null pencil of that metric.
6. The leading metric is not vacuum; its Einstein tensor is displayed, so a source-coupled equation rather than a vacuum assertion is required.

**Still OPEN and not promoted:**
- The full KKT-corrected \(D^2c,D^2Q\) outward interval enclosure from the second differentiated contact system (M6E-3A (5.1)).
- A \(C^2\) error bound showing that the nonzero leading scalar/Weyl values persist for the exact KKT-corrected field.
- The explicit receipt identifying the physical-position projection in M7-2D6D (1.2) with the \(x\)-coordinate of this particular D15 owner segment, retaining the same owner, pointer, segment, root and conditional disintegration.
- Pullback of the new null geodesic pencil to that matched D15 chart and full M3/M5 cap/corner incidence/characteristic compatibility. The old M3/M4/M5 boundary data cannot be copied unchanged because they were derived for the affine-flat M2 metric.
- The source-tangent Hilbert descent, source-coupled Palatini–Holst equations, boundary-current transport, and D37 recursive recomputation on the new non-flat field.

The event-germ chart already available from EB1A-0C/M3A is
\[
X^0=t,\qquad X^i=x_o^i+t v_o^i+\epsilon E_o{}^i{}_A u^A,
\qquad \det D_{(t,u)}X=\epsilon^3\det E_o.
\]
On a matched chart, scalar curvature and the Weyl screen eigenvalues above are invariant under this coordinate pullback. But the chart-matching receipt is still required before calling the leading calculation a same-owner D15 spacetime theorem.

## 5. Non-regression

- \(r_{\rm cell}\) remains the LC-02 Borel admission witness; it is not differentiated.
- \(r_{\rm vol}\) remains the separate smooth local narrow-Palm scale.
- \(\lambda_E(h)\), \(\bar D(Y)\), and \(Z_\epsilon(F_s)\) remain distinct.
- The local eight-contact branch is not promoted to all parents or all source histories.
- No residual, terminal, unresolved, defective, contact-transition or geometry-unavailable mass is deleted, zeroed or renormalized.
- The rank-six source-response result is not upgraded to rank ten.
- No runner, Actions, CI, HCWS or SCG files are used or modified.

**Final ruling:** M6E-3D establishes nonzero 4D curvature and a local nonzero optical-shear mechanism for the leading same-source support-volume/Löwner field. It advances the calculation beyond intrinsic 3-curvature, but exact M6E closure remains conditional on the full KKT \(C^2\) enclosure, D15/common-kernel projection equality, and the source-coupled field/boundary equations.


---

## Controlling correction — vertex Sachs expansion normalization (2026-11-30)

The Weyl contractions (3.1)–(3.2), the nonzero trace-free tidal eigenvalues, and the resulting nonzero-shear conclusion are unchanged. The vertex expansion in the first version of §3 omitted the regular-cone transport factor.

For a smooth twist-free null cone with vertex at \(\eta=0\), the optical deformation endomorphism has the Jacobi expansion
\[
B^A{}_B=\eta^{-1}\delta^A{}_B
-\frac{\eta}{3}R^A{}_{kBk}+O(\eta^2).
\]
Taking its trace-free part and using that the Ricci contribution is pure trace on the screen gives
\[
\boxed{
\sigma^A{}_B(\eta)
=-\frac{\eta}{3}[C^A{}_{kBk}]^{TF}+O(\eta^2).
}
\]
Equivalently, with the covariant screen metric \(q_{AB}=\eta^2\delta_{AB}+O(\eta^4)\),
\[
\sigma_{AB}(\eta)
=-\frac{\eta^3}{3}[C_{AkBk}]^{TF}+O(\eta^4).
\]
Thus it is not correct to write \(D\sigma/d\eta|_{\eta=0}=-C^{TF}\) for the covariant shear at a cone vertex; the expansion term is singular there and the regular Jacobi expansion supplies the factor \(1/3\). Since the matrix in (3.2) is nonzero, the corrected expansion still proves \(\sigma\not\equiv0\) on every sufficiently short positive-affine-parameter segment. The Jacobi determinant remains \(\eta^4(1+O(\eta^2))\) times a positive screen normalization, so a sufficiently short punctured segment is caustic-free.

This correction supersedes only the vertex Taylor coefficient in the initial §3 text. The exact curvature and Weyl calculations are unaffected.


---

## Controlling correction — independent matrix-orientation check of the \(Q_{\ell_x}\) off-diagonal (2026-11-30)

A direct multiplication check of the source Jacobian convention in M7-2D5A §§9.2–9.4 reveals an inconsistency in the later M7-2D5B/2D5C correction that was inherited by M6E-3A.

The registered column-vector map is
\[
D_{(s,q_y)}(F,q_y)=A_2=
\begin{pmatrix}a&b\\0&1\end{pmatrix},
\]
and the three-dimensional extension is explicitly
\[
A_3=\begin{pmatrix}a&b_y&b_z\\0&1&0\\0&0&1\end{pmatrix},
\qquad Q=\lambda^2\delta^2 A_3 M A_3^T,
\quad M=\operatorname{diag}(3I_2+E_{\rm KKT}).
\]
At the reference leading value \(M=3I\),
\[
A_{3,\ell_x}=
\begin{pmatrix}s_0^{-2}&0&0\\0&0&0\\0&0&0\end{pmatrix}.
\]
Therefore
\[
3(A_{3,\ell_x}A_3^T+A_3A_{3,\ell_x}^T)
=
\begin{pmatrix}6a/s_0^2&0&0\\0&0&0\\0&0&0\end{pmatrix}.
\]
In particular, **the \(12\) and \(21\) entries are zero** under the displayed upper-triangular, column-vector convention. The value \(-1.2305080631261186\times10^{-6}\) asserted for those entries in M7-2D5B (5.1), M7-2D5C's later correction, and M6E-3A (4.1) is what the product would produce under the transposed/lower-triangular convention, not under the stated \(A_3 M A_3^T\) convention. The two conventions cannot be mixed.

The direct reduced-KKT calculation in this report uses the M7-2D5A column-vector convention. It gives
\[
\frac{Q_{\ell_x}}{\lambda^2\delta^2}
=
\begin{pmatrix}
4.946778447696870\times10^{-8}&0&0\\
0&0&0\\0&0&0
\end{pmatrix}
+\text{the differentiated KKT remainder}.
\]
The KKT contribution to the normalized \(12\) entry at the reference-square linearization is below \(10^{-50}\), not \(10^{-6}\).

This does **not** destroy the six-column rank certificate. With the source-consistent \(Q_{\ell_x,12}=0\), the minor on rows \((c_1,c_2,c_3,Q_{11},Q_{12},Q_{13})\) and the three position plus three common-boost columns is triangular after the exact boost cancellation, and its leading determinant is the original value
\[
\boxed{
d_e e_y f_z
=4.5424962788768323582746012768\times10^{-7}
\,\lambda^6\delta^6\ne0.
}
\]
Thus rank six remains. The alternative corrected determinant \(-1.8170\ldots\times10^{-6}\) must not be used until the source/velocity matrix convention is reconciled in the controlling 2D5B/2D5C records.

This is a genuine algebraic consistency issue, not a rounding effect. The exact source map and column convention in 2D5A control this calculation. The leading 4D metric and curvature formulas in §§2–3 use that same upper-triangular convention; their scalar and Weyl calculations are therefore internally consistent with the source map as written. The full KKT interval and the global record reconciliation remain open.


---

## Numerical implicit-KKT 2-jet — actual four-contact root (2026-11-30)

To go beyond differentiating only \(A_3\), I evaluated the actual four-contact 2D reduced KKT system from M7-2D5A §9.3. For the upper \(q_z=+\delta\) face, the four normalized contacts are
\[
Y_\sigma(\ell)=\left(
\frac{1}{a(\ell)}
\left[
\frac{F_\ell(s_0+\delta\sigma_1,\delta\sigma_2,\delta)-q_c(\ell)}{\delta}
-b_y(\ell)\sigma_2-b_z(\ell)
\right],\ \sigma_2
\right),
\quad \sigma_1,\sigma_2\in\{\pm1\}.
\]
All derivatives were taken from this exact square-root expression before numerical evaluation.

At \(\ell_0=(1,0.1,0)\), 100-digit arithmetic gives the four first coordinates \(Y_{\sigma,1}=\sigma_1+O(2.476\times10^{-45})\). Solving the nine exact KKT equations (four contact equations, two barycentre equations and three covariance equations) gives
\[
c_2=(-2.47492661165769095576383531456\times10^{-45},
\ 1.00503781535971585702534514227\times10^{-51}),
\]
\[
Q_2=
\begin{pmatrix}
2&-3.72526381266364979879842920860\times10^{-49}\\
-3.72526381266364979879842920860\times10^{-49}&2
\end{pmatrix},
\qquad
\alpha_\sigma=\frac12+O(10^{-45}).
\]
The root is inside the certified M7-2D5A KKT box. The reference Jacobian has \(\det J_0=-64\) and \(\|J_0^{-1}\|_\infty=3\).

For \(X=(c_{2,1},c_{2,2},Q_{2,11},Q_{2,22},Q_{2,12},\alpha_\sigma)\), the differentiated system is
\[
X_i=-J_X^{-1}J_Y Y_i,
\]
\[
X_{ij}=-J_X^{-1}\left(
D^2\mathcal K[(X_i,Y_i),(X_j,Y_j)]+J_Y Y_{ij}
\right).
\]
Using the Jacobian and Hessian evaluated at the actual 100-digit KKT root gives the following first derivatives of the five centre/shape coordinates:
\[
\begin{array}{c|rrrrr}
 &c_{2,1}&c_{2,2}&Q_{2,11}&Q_{2,22}&Q_{2,12}\\\hline
\ell_x&5.00010677471977487e{-48}&-2.0303588647640608e{-54}&-1.96391326049327505e{-51}&8.16234975135481774e{-105}&1.05827567007705386e{-51}\\
\ell_y&-5.00770212686252781e{-46}&2.37637077217639956e{-53}&-2.85164492661167947e{-52}&-9.55336995741139863e{-104}&4.75274154435279912e{-53}\\
\ell_z&-1.25001613373650224e{-92}&-4.28624612192475876e{-99}&1.85327573193363174e{-94}&-3.09427398910643402e{-146}&-4.97503794384094420e{-46}
\end{array}
\]
and second derivatives:
\[
\begin{array}{c|rrrrr}
 &c_{2,1}&c_{2,2}&Q_{2,11}&Q_{2,22}&Q_{2,12}\\\hline
xx&-2.02022470392033902e{-50}&8.20338708996847351e{-57}&7.93492272058052341e{-54}&-4.94682854367120687e{-107}&-4.27581799464139180e{-54}\\
xy&1.01063153712710227e{-48}&3.84056033674926439e{-56}&5.75483962959772586e{-55}&3.85990837060365534e{-107}&-7.68112067349852877e{-56}\\
xz&2.52530984117148401e{-95}&1.07155067932713280e{-101}&-9.00888765843696053e{-97}&6.31253375991403497e{-149}&1.00504799296529054e{-48}\\
yy&-5.23549084897393628e{-45}&-3.25037878077133838e{-52}&2.49101391627610709e{-51}&1.30444258034845939e{-102}&2.47954571688784560e{-52}\\
yz&-7.55690156803615146e{-93}&-5.16821350250569392e{-98}&1.90943261847138898e{-93}&-3.32033256231329876e{-145}&-5.12569565828797386e{-45}\\
zz&-5.00770249253313535e{-45}&-1.66263117839222314e{-52}&1.78729383967097573e{-51}&6.68402882912107982e{-103}&4.91481267016057225e{-52}
\end{array}
\]
These are high-precision implicit derivatives, not outward interval enclosures. Applying the exact three-dimensional lift
\[
Q_{\rm norm,3}=\operatorname{diag}\!\left(\frac32Q_2,3\right),
\qquad
Q_{\rm phys}=\lambda^2\delta^2 A_3Q_{\rm norm,3}A_3^T
\]
reproduces the six \(Q_{ij}\) matrices in §1. In particular the actual-root calculation gives
\[
\frac{(Q_{\ell_x})_{12}}{\lambda^2\delta^2}
=9.26368627804610269\times10^{-55},
\]
which is the tiny reduced-KKT remainder around zero, not the \(10^{-6}\) term claimed in the transposed-matrix correction. This independently confirms the matrix-orientation ruling above.

**Numerical status:** the full reduced KKT second jet has now been evaluated at the actual local root, so the earlier statement that no numerical \(D^2c,D^2Q\) calculation existed is superseded. What remains missing is the outward interval enclosure of this second-jet computation and its propagation through the exact 4D curvature/Weyl expressions. The calculation is still scoped to the registered fixed parent, fixed active eight-contact branch and local position neighbourhood.


### Notational precision for the matrix-orientation correction

In the preceding correction, the block matrix \(M\) is, exactly as in M7-2D5A (9.7) and (9.4),
\[
M=\operatorname{diag}\!\left(\frac32Q_2,\,3\right)
=\operatorname{diag}(3I_2+E_{\rm KKT}^{(2)},\,3),
\]
where \(E_{\rm KKT}^{(2)}=\frac32(Q_2-2I_2)\) is the small \(2\times2\) KKT correction. The shorthand \(\operatorname{diag}(3I_2+E_{\rm KKT})\) in the previous paragraph means this \(2+1\) block lift, not a diagonalization of a general matrix. The matrix orientation and the vanishing leading \(12\) entry are unchanged.


---

## Independent tensor-jet replay with the actual volume and KKT derivatives (2026-11-30)

I then assembled the four-dimensional metric 2-jet directly from:
- the \(r_{\rm vol}\) value, gradient and Hessian obtained from the exact integral (3.1)–(3.4) of M6E-3A, evaluated at 100-digit precision;
- the actual four-contact KKT root and its first/second implicit derivatives recorded above;
- the upper-triangular \(A_3\) source convention;
- the full \(g_{00}=r^2(-1+c^TQ^{-1}c)\), \(g_{0i}=-\epsilon r^2(Q^{-1}c)_i\), \(g_{ij}=\epsilon^2r^2(Q^{-1})_{ij}\) metric jet, including the \(2r^2c_i^TQ^{-1}c_j\) term in \(\partial_{ij}g_{00}\).

A constant time-coordinate rescaling was used only to condition the numerical tensor contraction; it does not change curvature invariants. The resulting independent 4D contraction gives
\[
\boxed{
R^{(4)}_{\rm 2jet}(p_0)
=3.3180501682272734051229223439180526\times10^{96}\epsilon^{-2}.
}
\]
This agrees with (2.2) to the displayed 35 significant digits. Thus the large nonzero scalar is not an artifact of omitting the shift-square term or of differentiating only the spatial metric.

Using the same tensor jet, transforming to the adapted \((U,\ell_y,\ell_z)\) frame and orthonormalizing at the centre gives
\[
C(E_1,k,E_1,k)
=-8.2951254205681835128073058598\times10^{95}\epsilon^{-2},
\]
\[
C(E_2,k,E_2,k)
=+8.2951254205681835128073058598\times10^{95}\epsilon^{-2},
\]
\[
C(E_1,k,E_2,k)
=-3.5382586608176364942754\times10^3\epsilon^{-2}.
\]
The off-diagonal term is only \(4.27\times10^{-93}\) of the diagonal magnitude. The two eigenvalues of the trace-free screen tidal matrix are
\[
\boxed{
\pm\,8.2951254205681835128073058598\times10^{95}\epsilon^{-2}.
}
\]
This is the actual-root reduced-KKT numerical replay, not just the closed-form leading affine approximation. It confirms the nonzero Weyl screen anisotropy and therefore the local shear-generation conclusion.

**Grade:** high-precision numerical tensor-jet replay on the registered fixed parent and active contact branch. It is not yet an outward-rounded interval proof. The \(C^2\) interval enclosure, the D15/common-kernel projection equality, and the full boundary/source-equation checks remain open.
