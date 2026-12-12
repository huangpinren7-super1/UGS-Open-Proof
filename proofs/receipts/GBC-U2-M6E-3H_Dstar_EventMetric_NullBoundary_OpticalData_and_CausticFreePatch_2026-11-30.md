# GBC-U2-M6E-3H — D-star Event Metric: Null-Boundary Optical Data and Caustic-Free Patch

- Date: 2026-11-30
- Branch: research/cce-088-first-connector-bridge
- Scope: the two conditional D-star Bianchi-I branches computed in M6E-3G.
- Ruling: **The null optical tidal matrices, vertex Jacobi maps, area expansions, and shear coefficients are explicitly computed for both \(\delta_z\) regimes. Each branch has an open caustic-free null-boundary patch with nonzero shear. This supplies the local geometric data needed by M3/M5; it does not yet construct the Palatini–Holst boundary current or corner charge.**

## 1. Optical equations used

For a twist-free null cone from a regular vertex, choose an orthonormal screen basis \(E_A\) and normalize the affine tangent \(k\) by \(k=e_{\hat0}+e_{\hat n}\). Let
\[
\mathcal R_{AB}=R(E_A,k,E_B,k),\qquad
\mathcal C_{AB}=C(E_A,k,E_B,k).
\]
The vertex Jacobi matrix satisfies
\[
D''(\eta)=-\mathcal R(\eta)D(\eta),\qquad
D(0)=0,\quad D'(0)=I_2.
\]
At the vertex,
\[
D(\eta)=\eta I_2-\frac{\eta^3}{6}\mathcal R_0+O(\eta^4),
\]
\[
B=D'D^{-1}
=\frac1\eta I_2-\frac{\eta}{3}\mathcal R_0+O(\eta^2).
\]
The expansion and shear are
\[
\theta=\operatorname{tr}B,\qquad
\sigma=B-\frac{\theta}{2}I_2
=-\frac{\eta}{3}\mathcal C_0^{TF}+O(\eta^2).
\]
The area density is \(\sqrt{\det q}=\det D\) relative to the vertex screen area.

## 2. Case A: \(\delta_z\ge s_t10^{-12}\), exponents \((0,1,1)\)

Use \(k=e_{\hat0}+e_{\hat y}\), screen \((e_{\hat x},e_{\hat z})\). M6E-3G gives
\[
\mathcal R_A
=\frac1{\tau_A^2}
\begin{pmatrix}0&0\\0&1\end{pmatrix},
\qquad
\mathcal C_A
=\frac1{\tau_A^2}
\begin{pmatrix}-1/2&0\\0&1/2\end{pmatrix}.
\]
Hence
\[
D_A(\eta)
=\eta
\begin{pmatrix}
1&0\\
0&1-\eta^2/(6\tau_A^2)
\end{pmatrix}
+O(\eta^4),
\]
\[
\boxed{
\det D_A(\eta)
=\eta^2\left(1-\frac{\eta^2}{6\tau_A^2}+O(\eta^3)\right)>0
}
\]
for all sufficiently small \(\eta>0\). The expansion and shear are
\[
\boxed{
\theta_A(\eta)=\frac2\eta-\frac{\eta}{3\tau_A^2}+O(\eta^2),
}
\]
\[
\boxed{
\sigma_A{}^A{}_B(\eta)
=\frac{\eta}{\tau_A^2}
\begin{pmatrix}1/6&0\\0&-1/6\end{pmatrix}
+O(\eta^2)\ne0.
}
\]
The null convergence is \(R_{\mu\nu}k^\mu k^\nu=1/\tau_A^2>0\).

## 3. Case B: \(0<\delta_z<s_t10^{-12}\), exponents \((-1/2,1,5/2)\)

Use \(k=e_{\hat0}+e_{\hat z}\), screen \((e_{\hat x},e_{\hat y})\). M6E-3G gives
\[
\mathcal R_B
=\frac1{\tau_B^2}
\begin{pmatrix}-2&0\\0&5/2\end{pmatrix},
\qquad
\mathcal C_B
=\frac1{\tau_B^2}
\begin{pmatrix}-9/4&0\\0&9/4\end{pmatrix}.
\]
Thus
\[
D_B(\eta)
=\eta
\begin{pmatrix}
1+\eta^2/(3\tau_B^2)&0\\
0&1-5\eta^2/(12\tau_B^2)
\end{pmatrix}
+O(\eta^4),
\]
\[
\boxed{
\det D_B(\eta)
=\eta^2\left(1-\frac{\eta^2}{12\tau_B^2}+O(\eta^3)\right)>0
}
\]
for all sufficiently small \(\eta>0\). The expansion and shear are
\[
\boxed{
\theta_B(\eta)=\frac2\eta-\frac{\eta}{6\tau_B^2}+O(\eta^2),
}
\]
\[
\boxed{
\sigma_B{}^A{}_B(\eta)
=\frac{\eta}{\tau_B^2}
\begin{pmatrix}3/4&0\\0&-3/4\end{pmatrix}
+O(\eta^2)\ne0.
}
\]
The null convergence is \(R_{\mu\nu}k^\mu k^\nu=1/(2\tau_B^2)>0\).

## 4. Boundary-geometry consequence

In either active-thickness regime:
- the null cone is regular at its vertex;
- the area density is positive on a sufficiently short positive-\(\eta\) interval;
- the chosen generator has nonzero Weyl screen shear;
- the optical shear is therefore not an artifact of the narrow \(10^{-50}\) subcell alone: it also occurs for the fixed-thickness D-star support, in either possible \(\delta_z\) branch.

By continuity of the Weyl screen operator, nonzero shear persists on an open neighbourhood of the displayed null direction. This gives an open local characteristic patch, rather than a single isolated generator.

**Still OPEN:** the M3/M5 Palatini–Holst presymplectic current, cap/corner incidence, and source birth/terminal/residual boundary-current transport must be evaluated on this induced null geometry. The optical data above are their geometric input, not a substitute for those variational calculations. The numerical \(\delta_z\) and complete parent conditional support remain open exactly as recorded in M6E-3G.
