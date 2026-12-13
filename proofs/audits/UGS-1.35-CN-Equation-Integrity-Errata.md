# UGS 1.35 中文稿：公式完整性校正清单

本文件由私有源分支同版中文稿与英文稿逐式比对生成。它不是正式正文修订版，也没有自动改写中文论文。

- 中文源稿：`CCE test/Books/UGS论文正式版本底稿1.35正式发布版本-cn.md`
- 中文源稿 Git blob：`4eac32896355d6c780733a4572db6617947a169a`
- 英文参照稿：`CCE test/Books/1.35正式发布版本-en.md`
- 英文参照稿 Git blob：`15cf4f486c5425395c11be6d490032923b42846d`
- 对照规则：相同 `\tag{...}` 编号下，中文公式块未出现 `=`，而英文对应公式块出现 `=`。
- 确认条数：**130**。

## 全局符号与标签修复

- 中文稿中的 `\端帽`（18 处）应按英文同版对应式核对为 `\cap`。
- 中文稿中的 `\星`（10 处）应按英文同版对应式核对为 `\star`。
- 以下 6 个标签缺少 `\t`：`ag{9.8.1}`、`ag{9.8.2}`、`ag{9.8.3}`、`ag{9.8.4}`、`ag{9.8.5}`、`ag{10.8.1}`；应恢复为 `\tag{...}`。9.8.1–9.8.5 与 Chapter 9 的编号一致，不建议改编号。

## 130 个缺失等号的同版公式参照

下列公式采用同版英文稿的数学表达作为恢复参照。修复中文稿时，应保留中文叙述并逐项核对变量下标、定义域与公式标签，不要把本清单当作未经复核的批量替换脚本。

### 编号前缀 14

#### `14.43`

```latex
q_{v_c,r}(\tau,\xi)=|\xi-v_c\tau|^2-r^2\tau^2.
```

#### `14.44`

```latex
\boxed{\mathcal C_{v_c,r}^{+} =\{(\tau,\xi):q_{v_c,r}(\tau,\xi)\le0,\ \tau\ge0\}.}
```

#### `14.59`

```latex
\operatorname{supp}\bigl(\lambda_s|_{B(c(s),r(s))}\bigr) =\overline B(c(s),r(s)).
```

#### `14.60`

```latex
C_s^+=\{(\tau,\xi):\tau\ge0,|\xi-c(s)\tau|\le r(s)\tau\},
```

#### `14.61`

```latex
q_s(\tau,\xi)=|\xi-c(s)\tau|^2-r(s)^2\tau^2,
```

#### `14.67`

```latex
\Theta(s')=\Theta(\mathbb G(s,z)).
```

#### `14.69`

```latex
\boxed{\Theta\circ\mathbb G =\mathsf U_n^{\mathrm{cone}}\circ(\Theta,\mathrm{id}).}
```

#### `14.78`

```latex
e_s^0\wedge e_s^1\wedge e_s^2\wedge e_s^3 =r_s\,dt\wedge dx^1\wedge dx^2\wedge dx^3>0.
```

#### `14.80`

```latex
\boxed{B_s^{IJ} =\frac12\epsilon^{IJ}{}_{KL}\, e_s^K\wedge e_s^L.}
```

#### `14.83`

```latex
\mathfrak T_{\mathrm{tetrad}}(s') =\mathfrak T_{\mathrm{tetrad}}(\mathbb G(s,z)).
```

#### `14.88`

```latex
T(s)=\min\left\{q_k: \begin{array}{l} [t_0-q_k/2,t_0+q_k/2]\subset I_o,\\[2pt] \dfrac{q_k}{2\epsilon}(|c_s-v_o|+r_s)<m_s \end{array}\right\}.
```

#### `14.92`

```latex
t_-,t_+]\), its chart coordinate is \[ u_c(t)=u_s+\epsilon^{-1}E_o^{-1}(c_s-v_o)(t-t_0).
```

#### `14.102`

```latex
\boxed{ \overline{\mathcal D}_s =J^+(p_s)\cap J^-(q_s) =\left\{ \begin{array}{l} t_-\le t\le t_+,\\ |y|\le r_s\min(t-t_-,t_+-t) \end{array} \right\}.}
```

#### `14.105`

```latex
X_s^-(t,n)= \bigl(t,x_c(t)+r_s(t-t_-)n\bigr), \quad t_-+\delta_s\le t\le t_0,
```

#### `14.106`

```latex
X_s^+(t,n)= \bigl(t,x_c(t)+r_s(t_+-t)n\bigr), \quad t_0\le t\le t_+-\delta_s.
```

#### `14.112`

```latex
\partial\Sigma_s^-= \mathcal H_s^{-,\delta}\cap\Sigma_s^-, \qquad \partial\Sigma_s^+= \mathcal H_s^{+,\delta}\cap\Sigma_s^+.
```

#### `14.118`

```latex
\boxed{\mathfrak D\circ\mathbb G =\mathsf U_n^{\mathrm{diamond}}\circ(\mathfrak D,\mathrm{id}).}
```

### 编号前缀 15

#### `15.73`

```latex
\boxed{ [C(E_A,k,E_B,k)]_{A,B} =\frac1{\tau^2} \begin{pmatrix}-9&0\\0&9\end{pmatrix}\ne0.}
```

#### `15.78`

```latex
\Xi_y(v_2)-\Xi_y(v_1) =\frac18\int_{v_1}^{v_2} s(\partial_s\bar q)^{AB}\partial_s\bar q_{AB}\,ds>0,
```

#### `15.111`

```latex
\mathcal C_n(\tau,\Gamma) =\{\alpha:\text{parent hard-core, first-root, incoming-root, owner/segment genealogy, and current history-prefix constraints hold}\}.
```

#### `15.115`

```latex
\Omega_{\rm atlas} = \underbrace{\bigsqcup_jS_j}_{\Omega_{\rm patch}} \sqcup \underbrace{\bigsqcup_j(G_j\sqcup N_j)}_{\Omega_{\rm geo-res}},
```

#### `15.116`

```latex
\nu_3^Y|_{\Omega_{\rm atlas}} = \nu_3^Y|_{\Omega_{\rm patch}} + \nu_3^Y|_{\Omega_{\rm geo-res}}.
```

### 编号前缀 16

#### `16.72`

```latex
\boxed{ \Theta_{\Sigma,Y}^{\rm bulk} +\Theta_{S,Y}^{\rm edge} = \Theta_{\Sigma,0}^{\rm bulk} +\Theta_{S,0}^{\rm edge}.}
```

### 编号前缀 17

#### `17.17`

```latex
K_n(X_n,B)=\int \mathbf1_{\{\mathbb G_n(X_n,\xi)\in B\}} \,\Lambda(\mathcal O_n(X_n),d\xi).
```

#### `17.18`

```latex
\mathsf X_{n+1} =\mathsf X_{n+1}^{\rm phys} \sqcup\mathsf X_{n+1}^{\rm typed},
```

#### `17.20`

```latex
\boxed{ \mathcal A_{\rm GC}(s) =-\log Z_\epsilon(F_s) =\inf_Q\left\{ D(Q\Vert m)+\mathbb E_QH_s \right\}.}
```

#### `17.25`

```latex
\frac{R_{2|1}(h;d_2)}{Z_\epsilon(F_{h'})} = \frac{Z_\epsilon(F_{h'})/Z_\epsilon(F_h)} {Z_\epsilon(F_{h'})} =\frac1{Z_\epsilon(F_h)}.
```

#### `17.26`

```latex
S^{\rm joint}_{u,\rm int} =\epsilon\nu_{\rm evt}(1-q_0) \partial_{x_x}\log f_0(x_2,v_2),
```

#### `17.28`

```latex
g^\star =r^2\left[-dt^2+(dx-c\,dt)^TQ^{-1}(dx-c\,dt)\right],
```

#### `17.33`

```latex
\delta\mathcal A_{\rm GC} =-\frac12\langle T_H,\delta g\rangle_{g^\star},
```

#### `17.35`

```latex
a_c =\rho_gr^2\bigl(HT_H^{0\cdot}-T_H^{00}Hc\bigr),
```

#### `17.36`

```latex
A_Q =\frac{\rho_gr^2}{2} \left[ HT_H^{\rm sp}H -\operatorname{sym}(HT_H^{0\cdot},Hc) +T_H^{00}(Hc)(Hc)^T \right],
```

#### `17.37`

```latex
a_r =\rho_gr \left[ T_H^{00} -\frac{2\operatorname{tr}(QA_Q)}{\rho_gr^2} \right].
```

#### `17.38`

```latex
\boxed{ T_H^{00} =\frac{a_r}{\rho_gr} +\frac{2\operatorname{tr}(QA_Q)}{\rho_gr^2},}
```

#### `17.39`

```latex
\boxed{ T_H^{0i} =c^iT_H^{00} +\frac{(Qa_c)^i}{\rho_gr^2},}
```

#### `17.40`

```latex
\boxed{ T_H^{ij} =Q\left[ \frac{2A_Q}{\rho_gr^2} +\operatorname{sym}\left(\frac{a_c}{\rho_gr^2},Hc\right) +T_H^{00}(Hc)(Hc)^T \right]Q.}
```

#### `17.41`

```latex
\boxed{ D\mathcal A_{\rm GC}[u] =-\frac12\langle T_H,Ju\rangle.}
```

#### `17.44`

```latex
\widehat{\mathscr S}_- =\{\Lambda\cdot\Phi_-(e): e\text{ nondegenerate}\}
```

#### `17.46`

```latex
P(e)=\eta(e\wedge e)+\gamma^{-1}(e\wedge e).
```

#### `17.48`

```latex
\boxed{ J_\gamma^{-1} =\frac{I+\gamma^{-1}\eta}{1+\gamma^{-2}}.}
```

#### `17.54`

```latex
\theta_B =\frac1{2\kappa_{\rm UGS}} (J_\gamma B)_{IJ}\wedge\delta\omega^{IJ} =\frac1{2\kappa_{\rm UGS}} P_{IJ}\wedge\delta\omega^{IJ} =\theta_{\rm M6}.
```

#### `17.55`

```latex
S_{\rm PH}[e,\omega] =\frac1{2\kappa_{\rm UGS}} \int_M P_{IJ}(e)\wedge F^{IJ}(\omega),
```

#### `17.56`

```latex
P_{IJ}(e) =\frac12\epsilon_{KLIJ}e^K\wedge e^L +\frac1\gamma e_I\wedge e_J.
```

#### `17.58`

```latex
\delta S_{\rm PH} =\frac1{2\kappa_{\rm UGS}} \int_M\left[ \delta P_{IJ}\wedge F^{IJ} +P_{IJ}\wedge D_\omega\delta\omega^{IJ} \right].
```

#### `17.59`

```latex
P_{IJ}\wedge D_\omega\delta\omega^{IJ} =D_\omega P_{IJ}\wedge\delta\omega^{IJ} +d(P_{IJ}\wedge\delta\omega^{IJ}),
```

#### `17.61`

```latex
\delta\mathcal A_{\rm GC} =-\frac12\int_M\sqrt{-g}\, T_H^{\mu\nu}\delta g_{\mu\nu},
```

#### `17.62`

```latex
\delta g_{\mu\nu} =\eta_{IJ} (\delta e_\mu^I e_\nu^J +e_\mu^I\delta e_\nu^J).
```

#### `17.63`

```latex
\delta S_{\rm PH}|_{\rm metric} =\frac1{2\kappa_{\rm UGS}} \int_M\sqrt{-g}\, G^{\mu\nu}\delta g_{\mu\nu} +\text{connection equation} +\text{M6 boundary variation}.
```

#### `17.64`

```latex
\boxed{ G_{\mu\nu}[g^\star] =\kappa_{\rm UGS}T_{H,\mu\nu}^\star.}
```

#### `17.66`

```latex
G_{\mu\nu}^{(1)}[h] =-\frac12\Box\bar h_{\mu\nu}.
```

#### `17.67`

```latex
\boxed{ \Box\bar h_{\mu\nu} =-2\kappa_{\rm UGS}T_{\mu\nu}^{(0)}.}
```

#### `17.73`

```latex
Y=Y_{\rm PH,bulk}\oplus Y_{\rm ADM} \oplus Y_{\rm M6,complete}.
```

#### `17.75`

```latex
\Psi_1(a) =Q\left[g_0+A_0(a+x(a)) +\widetilde N(a+x(a))\right].
```

#### `17.84`

```latex
\mathcal G_u=\langle G[g^\star],\Phi_u\rangle, \qquad \mathcal T_u=\langle T_H^\star,\Phi_u\rangle.
```

#### `17.85`

```latex
D_u\mathcal A_{\rm GC} =-\frac12\mathcal T_u.
```

#### `17.86`

```latex
\mathcal G_u =\kappa_{\rm UGS}\mathcal T_u =-2\kappa_{\rm UGS}D_u\mathcal A_{\rm GC}.
```

#### `17.88`

```latex
\mathcal W_{\rm clk} D\mathcal A_{\rm GC}[u_{\rm clk}] =\rho_{g^\star} T_{H,\mu\nu}^\star n^\mu n^\nu,
```

#### `17.89`

```latex
\boxed{ G_N =\frac{\rho_{g^\star} G_{\mu\nu}[g^\star]n^\mu n^\nu} {8\pi\mathcal W_{\rm clk}}.}
```

#### `17.90`

```latex
\mathcal W_{\rm clk}\rho_{g^\star} =\mathsf M_{\rm prim},
```

#### `17.102`

```latex
\boxed{ C_{\rm N3} =D_\theta\mathcal I_{\rm PH}^{\rm geom} (\theta_\star)[v_{\rm N3}],}
```

#### `17.103`

```latex
C_{\rm N3} =\langle G[g_\star],h_{\rm N3}\rangle_{\rm full\ M6\ pairing}.
```

#### `17.106`

```latex
\boxed{ \kappa_{\rm UGS} =-\frac{C_{\rm N3}}{2A_{\rm N3}}\in(0,\infty), \qquad G_N=-\frac{C_{\rm N3}}{16\pi A_{\rm N3}}\in(0,\infty).}
```

#### `17.108`

```latex
\mathfrak V_7(X_{n+1}) =\mathfrak V_7(\mathbb G_n(X_n,\xi_{n+1})).
```

### 编号前缀 18

#### `18.26`

```latex
(F_{0:m})_*\mathbb P_{0:m} =\mathbb P_{0:m}^{\,f}.
```

#### `18.27`

```latex
\int\mathcal O^f\,d\mathbb P_{0:m}^{\,f} =\int\mathcal O\,d\mathbb P_{0:m}.
```

#### `18.29`

```latex
K_{k:n}(x_k,\cdot) =K_kK_{k+1}\cdots K_{n-1}(x_k,\cdot), \qquad k<n.
```

#### `18.30`

```latex
\mathbb E[\Phi(X_n)\mid X_k] =\int K_{k:n}(X_k,dx_n)\Phi(x_n).
```

#### `18.31`

```latex
\boxed{K_{k:n}=K_{k:j}K_{j:n}.}
```

#### `18.32`

```latex
\int\mathbb P(dh_{\le k})K_{k:n}(h_k,dh_{>k}) = \int\mathbb P(dh_{\le j})K_{j:n}(h_j,dh_{>j}).
```

#### `18.33`

```latex
(K_3K_2)K_1=K_3(K_2K_1).
```

#### `18.35`

```latex
J_{ji}=\frac{d\nu_j}{d((\Xi_{ij})_*\nu_i)}.
```

#### `18.36`

```latex
\boxed{J_{ki}=J_{kj}\circ\Xi_{ij}\,J_{ji},}
```

#### `18.43`

```latex
\Theta_{\Sigma,i}^{\rm edge} =\Theta_{\Sigma,0}^{\rm edge}-\int_\Sigma Y_i.
```

#### `18.46`

```latex
G_F(u,v)=D^2\mathcal A_{\rm GC}^{\rm red}(u,v) \quad\text{only when the proof adopts this Hessian identity}.
```

#### `18.47`

```latex
\langle T_H,\varphi\rangle_{\rm source} = \langle T_H,\varphi\rangle_{\rm covariant},
```

#### `18.65`

```latex
\boxed{ \widehat b\,\widehat a =c(b,a)\widehat{b\circ a}, \qquad c(b,a)\in U(1). }
```

#### `18.66`

```latex
(\widehat d\,\widehat b)\widehat a =\widehat d\,(\widehat b\,\widehat a).
```

#### `18.67`

```latex
c(d,b)c(d\circ b,a)\widehat{d\circ b\circ a}, \] and the right-hand side equals \[ c(b,a)c(d,b\circ a)\widehat{d\circ b\circ a}. \] Since the common final lift can be cancelled, \[ \boxed{ c(d,b)c(d\circ b,a) =c(b,a)c(d,b\circ a). }
```

#### `18.69`

```latex
\widehat U(\mathfrak m_2)\widehat U(\mathfrak m_1) =c(\mathfrak m_2,\mathfrak m_1) \widehat U(\mathfrak m_2\circ\mathfrak m_1).
```

#### `18.70`

```latex
\mathcal A_{\mathfrak m}(\psi_{\rm out},\psi_{\rm in}) =\langle\psi_{\rm out}, \widehat U(\mathfrak m)\psi_{\rm in}\rangle
```

#### `18.72`

```latex
I_{\mathcal H_\Sigma} =\sum_\alpha|e_\alpha\rangle\langle e_\alpha|
```

#### `18.73`

```latex
\boxed{ \langle\phi|U_{M_2}U_{M_1}|\psi\rangle =\sum_\alpha \langle\phi|U_{M_2}|e_\alpha\rangle \langle e_\alpha|U_{M_1}|\psi\rangle. }
```

#### `18.83`

```latex
\widehat\Phi_{m,n}\circ\widehat\Phi_{n,k} =c_{m,n,k}\widehat\Phi_{m,k},
```

### 编号前缀 19

#### `19.2a`

```latex
\zeta_L(\mathcal M_1^\dagger\cup_\Sigma\mathcal M_2) = \tau_L\!\left( J_\Sigma(\mathcal M_1)^\dagger J_\Sigma(\mathcal M_2) \right).
```

#### `19.3`

```latex
\tau_L(a^\dagger b) = \langle\Psi_\Sigma(a),\Psi_\Sigma(b)\rangle_{\mathcal K_\Sigma}.
```

#### `19.4`

```latex
\begin{aligned} \sum_{i,j}\overline c_i c_j\, \zeta_L(\mathcal M_i^\dagger\cup_\Sigma\mathcal M_j) &= \left\| \sum_jc_j\Psi_\Sigma(J_\Sigma(\mathcal M_j)) \right\|^2\\ &\ge0. \end{aligned}
```

#### `19.6`

```latex
\mathbb P_\infty^{A\sqcup B} =\mathbb P_\infty^A\otimes\mathbb P_\infty^B.
```

#### `19.13`

```latex
K_n(x,B)= \int\mathbf1_{\{\mathbb G_n(x,\xi)\in B\}}\, \Lambda(\mathcal O_n(x),d\xi).
```

#### `19.18`

```latex
\boxed{ \zeta_L(\mathcal M^\dagger) =\overline{\zeta_L(\mathcal M)}. }
```

#### `19.19`

```latex
\boxed{ \langle\mathcal M_1\mid\mathcal M_2\rangle_\Sigma =\zeta_L(\mathcal M_1^\dagger\cup_\Sigma\mathcal M_2). }
```

#### `19.20`

```latex
G_{ij}=\zeta_L(\mathcal M_i^\dagger\cup_\Sigma\mathcal M_j).
```

#### `19.24`

```latex
\boxed{ \zeta_L(\mathcal M_1^\dagger\cup_\Sigma\mathcal M_2) = \tau_L\!\left( J_{s,\Sigma}(\mathcal M_1)^\dagger J_{s,\Sigma}(\mathcal M_2) \right). }
```

#### `19.25`

```latex
\boxed{ \tau_L(a^\dagger b) = \langle\Psi_\Sigma(a),\Psi_\Sigma(b)\rangle_{\mathcal K_\Sigma} }
```

#### `19.30`

```latex
\langle[a],[b]\rangle_{\tau_L} =\tau_L(a^\dagger b),
```

#### `19.35`

```latex
\boxed{ \nu_{A\sqcup B}=\nu_A\otimes\nu_B,\qquad K_{A\sqcup B}((x_A,x_B),\cdot) =K_A(x_A,\cdot)\otimes K_B(x_B,\cdot). }
```

#### `19.37`

```latex
\boxed{ P_\infty^{A\sqcup B}=P_\infty^A\otimes P_\infty^B. }
```

#### `19.39`

```latex
\boxed{ \mathcal P_{A\sqcup B}=\mathcal P_A\times\mathcal P_B, \qquad \Omega_{A\sqcup B}=\Omega_A\oplus\Omega_B. }
```

#### `19.40`

```latex
\mathcal H_{A,L_A} =L^2(\mathbb R^{|L_A|},dq_A),\qquad \mathcal H_{B,L_B} =L^2(\mathbb R^{|L_B|},dq_B).
```

#### `19.41`

```latex
\Omega_{AB}(q_A,q_B)=\Omega_A(q_A)\Omega_B(q_B).
```

#### `19.43`

```latex
\langle\phi_A\otimes\phi_B,\psi_A\otimes\psi_B\rangle =\langle\phi_A,\psi_A\rangle_A \langle\phi_B,\psi_B\rangle_B.
```

#### `19.47`

```latex
\begin{aligned} &\omega_{AB}\!\left( (a_A\otimes a_B)^*(a_A\otimes a_B)\right)\\ &\qquad=\omega_A(a_A^*a_A)\, \omega_B(a_B^*a_B)\ge0. \end{aligned}
```

#### `19.49`

```latex
\boxed{ \mathcal H_{\omega_{AB}} \cong \mathcal H_{\omega_A}\widehat\otimes\mathcal H_{\omega_B}, \qquad \pi_{AB}(a_A\otimes a_B) =\pi_A(a_A)\otimes\pi_B(a_B). }
```

#### `19.52`

```latex
\boxed{ \widehat a_{\mathcal M\sqcup\mathcal N} = \widehat a_{\mathcal M}\otimes \widehat a_{\mathcal N}. }
```

#### `19.54`

```latex
\boxed{ \operatorname{Tr}_{\mathcal H_A\widehat\otimes\mathcal H_B}(A\otimes B) = \operatorname{Tr}_{\mathcal H_A}(A) \operatorname{Tr}_{\mathcal H_B}(B). }
```

#### `19.63`

```latex
\zeta_L(\mathcal M) =\tau_L(J(\mathcal M)) =\langle\Psi_\Sigma(J(\mathcal M)),\Psi_\Sigma(1)\rangle. \] If a source-expectation representation is used, \[ \zeta_L(\mathcal M) =\int_{\Omega_\infty}a_{\mathcal M}\,d\mathbb P_\infty,
```

### 编号前缀 20

#### `20.18`

```latex
\boxed{ \nu_\Sigma(B) = \tau_L(\mathbf1_B(\widehat H_\Sigma)) = \Lambda_\Sigma^\tau \bigl(\{\omega: c_\Sigma+\overline{\mathcal E}_\Sigma(\omega)\in B\}\bigr), }
```

#### `20.19`

```latex
\overline{\mathcal E}_\Sigma = \mathbb E_{\Lambda_\Sigma^\tau} [\mathcal E_{\rm src}\mid\sigma(X_\Sigma)].
```

#### `20.27`

```latex
K_n(X_n,B) =\int\mathbf1_{\{\mathbb G_n(X_n,\xi)\in B\}}\, \Lambda(\mathcal O_n(X_n),d\xi).
```

#### `20.29`

```latex
\mathcal C_{[\tau_1,\tau_3]} = \mathcal C_{[\tau_2,\tau_3]} \circ \mathcal C_{[\tau_1,\tau_2]}.
```

#### `20.31`

```latex
H_{\rm M6}^{\rm red}[\xi] = H_{\rm bulk}^{\rm constr}[\xi] +Q_{\partial\Sigma}^{\rm M6}[\xi],
```

#### `20.34`

```latex
U_{\rm cyl}(\tau)^*U_{\rm cyl}(-\tau)=I,
```

#### `20.40`

```latex
U_{\rm cyl}(t/n)^n = U_{\rm cyl}(t/(mn))^{mn} = U_{\rm cyl}(t/m)^m,
```

#### `20.43`

```latex
\mathcal D(H) = \left\{\Psi\in\mathcal H_\Sigma: \lim_{t\to0}\frac{U(t)\Psi-\Psi}{t} \text{ exists in }\mathcal H_\Sigma \right\},
```

#### `20.44`

```latex
H\Psi =i\hbar\lim_{t\to0}\frac{U(t)\Psi-\Psi}{t}.
```

#### `20.45`

```latex
H\psi=H_{\rm M6}^{\rm red}[\xi]\psi.
```

#### `20.46`

```latex
\boxed{ \overline{ H_{\rm M6}^{\rm red}[\xi]\big|_{\mathcal D_{\rm cyl}} } =H. }
```

#### `20.49`

```latex
\mu_\Psi(\Delta) =\langle\Psi,P_H(\Delta)\Psi\rangle.
```

#### `20.50`

```latex
\boxed{ U(t)=\int_{\mathbb R}e^{-iEt/\hbar}\,dP_H(E). }
```

#### `20.51`

```latex
\|U(t)\Psi\|^2 =\int_{\mathbb R}|e^{-iEt/\hbar}|^2\,d\mu_\Psi(E) =\|\Psi\|^2,
```

#### `20.54`

```latex
P_\Lambda=P_H([E_0,\Lambda]).
```

#### `20.55`

```latex
\boxed{ \operatorname{rank}P_\Lambda=N_\Lambda<\infty }
```

#### `20.56`

```latex
\mathcal H_{\Sigma,\Lambda}=P_\Lambda\mathcal H_\Sigma
```

#### `20.57`

```latex
H_\Lambda=H|_{\mathcal H_{\Sigma,\Lambda}}
```

#### `20.59`

```latex
\boxed{ C_\beta =e^{-\beta(H-E_0I)} =\int_{[E_0,\infty)} e^{-\beta(E-E_0)}\,dP_H(E). }
```

#### `20.62`

```latex
\boxed{ C_{\beta,\Lambda} =P_\Lambda e^{-\beta(H-E_0I)}P_\Lambda. }
```

#### `20.63`

```latex
C_{\beta,\Lambda} =\int_{[E_0,\Lambda]} e^{-\beta(E-E_0)}\,dP_H(E).
```

#### `20.65`

```latex
\operatorname{Tr}C_{\beta,\Lambda} =\sum_{E_j\in[E_0,\Lambda]}e^{-\beta(E_j-E_0)} \le N_\Lambda.
```

#### `20.71`

```latex
\mathfrak C_{11,12}(X_{n+1}) =\mathfrak C_{11,12}(\mathbb G_n(X_n,\xi_{n+1})).
```

### 编号前缀 26

#### `26.20`

```latex
\overline\tau_{L,\Sigma} (e^{-\beta\widehat H_\Sigma/\hbar}) = \int e^{-\beta E/\hbar}\,d\nu_\Sigma(E) \in[0,\infty].
```

### 编号前缀 x-9

#### `x-9.13`

```latex
D_u\int_{\mathcal D_m(u)}\varphi p_m = \int_{\mathcal D_m(u)}\varphi p_m S^{\rm joint}_{u,\rm int} + \int_{\partial\mathcal D_m(u)} \varphi p_m W_u\cdot n\,d\mathcal H^{d-1}.
```

## 80 个未能与英文稿同号匹配的中文公式标签

这些标签不自动判为错误；它们表示两份同版稿件的标签体系不完全对应，需人工建立映射或确认其为中文稿新增公式：

2.2, 2.3, 2.4, 3.1, 14.1, 14.2, 14.3, 14.4, 14.5, 14.6, 14.7, 14.8, 14.9, 14.10, 14.11, 14.12, 14.13, 14.14, 14.15, 14.16, 14.17, 14.18, 14.19, 14.20, 14.21, 14.22, 14.23, 14.24, 14.25, 14.26, 14.27, 14.28, 14.29, 14.30, 14.31, 14.32, 14.33, 14.34, 14.35, 14.36, 14.37, 14.38, 14.39, 14.40, 14.41, 14.42, 16.43, 16.44, 16.45, 24.1, 24.2, 24.3, 24.4, 24.5, 24.6, 24.7, 24.8, 24.10, 24.11, 24.12, 24.13, 18.1, 18.2, 18.3, 18.4, 18.5, 18.6, 18.7, 18.8, 18.9, 18.10, 18.11, 18.12, 18.13, 18.14, 18.15, 18.16, 18.17, 18.19, 18.20

## 处理状态

- 本清单仅记录校正目标；未修改 `docs/UGS论文正式版本1.35发布版本-cn.md`。
- 所有参照公式均来自同一私有分支的英文 1.35 文件，不来自外部论文或旧版本。
- 条件性热迹/下游结论按用户指示不作为本清单的阻断判断。