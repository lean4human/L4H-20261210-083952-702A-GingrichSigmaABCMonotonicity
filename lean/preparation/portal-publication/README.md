# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gingrich's proposal on the monotonicity of sigma ABC for three-qubit pure states

## Original statement

    Write a three-qubit pure state as $\psi=\sum_{i,j,k=0}^1 t_{ijk}\lvert ijk\rangle$. For permutations $\pi,\rho\in S_n$, define the polynomial invariant
    $$
    P_{\pi,\rho}(\psi)=\sum_{i_1,j_1,k_1,\ldots,i_n,j_n,k_n=0}^1
    \prod_{r=1}^n t_{i_rj_rk_r}\,\overline{t_{i_rj_{\pi(r)}k_{\rho(r)}}}.
    $$
    Set $I_1=P_{e,(12)}$, $I_2=P_{(12),e}$, $I_3=P_{(12),(12)}$, and let $I_4=P_{(123),(132)}$ be the Kempe invariant. Gingrich proposed
    $$
    \sigma_{ABC}(\psi)=3-(I_1(\psi)+I_2(\psi)+I_3(\psi))I_4(\psi).
    $$
    
    For $X\in\{A,B,C\}$, write $K_s^{(X)}$ for the operator acting by $K_s$ on qubit $X$ and by the identity on the other two qubits. Set $p_s=\|K_s^{(X)}\psi\|^2$. Does every normalized three-qubit pure state $\psi$, every choice of $X$, and every finite complete instrument $(K_s)_{s=1}^m$ on $X$ satisfy
    $$
    \sum_{s:\,p_s>0} p_s\,\sigma_{ABC}\!\left(\frac{K_s^{(X)}\psi}{\sqrt{p_s}}\right)
    \le \sigma_{ABC}(\psi)?
    $$

## Source or original work

    R. M. Gingrich, “Properties of entanglement monotones for three-qubit pure states,” Phys. Rev. A 65, 052302 (2002), doi:10.1103/PhysRevA.65.052302. arXiv:quant-ph/0106042v2, 4 July 2001. §III, p. 5, Eq. (31) and the paragraph immediately following it (“and numerical results suggest that it is an EM”). The monotonicity test and the invariants are in §II, p. 2, Eqs. (5)–(6), (8), and (10).

## Definitions and assumptions

    The input normalization is $\sum_{i,j,k=0}^1 |t_{ijk}|^2=1$. Each Kraus operator $K_s$ is a complex $2\times2$ matrix, and completeness means $\sum_{s=1}^m K_s^\dagger K_s=\mathrm{Id}_2$. The symbol $e$ denotes the identity permutation in $S_2$.
