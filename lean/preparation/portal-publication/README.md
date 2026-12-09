# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Quantum realizability of spin-1 rotation boxes with three or more outcomes

## Original statement

    Let $A$ be a finite outcome set with $|A|\ge 3$. The angle $\theta\in\mathbb R$ represents a rotation about a fixed axis. Consider a family of real functions $p(a\mid\theta)$ indexed by $a\in A$.
    
    The general spin-1 correlation set $\mathcal R_1^A$ consists of the families for which there are real coefficients $c_0(a),c_1(a),s_1(a),c_2(a),s_2(a)$ such that for every $a\in A$ and $\theta\in\mathbb R$,
    $$
    p(a\mid\theta)=c_0(a)+c_1(a)\cos\theta+s_1(a)\sin\theta+c_2(a)\cos(2\theta)+s_2(a)\sin(2\theta).
    $$
    In addition, $0\le p(a\mid\theta)\le 1$ for every $a,\theta$ and $\sum_{a\in A}p(a\mid\theta)=1$ for every $\theta$.
    
    The quantum spin-1 correlation set $\mathcal Q_1^A$ consists of the families realized as follows. Choose finite multiplicities $m_{-1},m_0,m_1\in\mathbb N_0$ and let $\mathcal H=\bigoplus_{j=-1}^{1}\mathbb C^{m_j}$ and $U_\theta=\bigoplus_{j=-1}^{1}e^{ij\theta}I_{m_j}$. There must be a density matrix $\rho$ on $\mathcal H$ and a positive operator-valued measure $(E_a)_{a\in A}$ on $\mathcal H$. Thus $\rho$ and every $E_a$ are positive semidefinite, $\operatorname{Tr}\rho=1$, and $\sum_{a\in A}E_a=I_{\mathcal H}$. The same $\rho$ and $(E_a)_{a\in A}$ must satisfy
    $$
    p(a\mid\theta)=\operatorname{Tr}(U_\theta\rho U_\theta^\dagger E_a)
    \qquad\text{for every }a\in A,\ \theta\in\mathbb R.
    $$
    
    Is $\mathcal Q_1^A=\mathcal R_1^A$ for every finite outcome set $A$ with $|A|\ge 3$?

## Source or original work

    Albert Aloy, Thomas D. Galley, Caroline L. Jones, Stefan L. Ludescher, and Markus P. Müller, “Spin-bounded correlations: rotation boxes within and beyond quantum theory,” arXiv:2312.09278v2 (18 November 2024), DOI 10.1007/s00220-024-05123-2. §IV.B.3 (§4.2.3), final paragraph, printed and PDF p. 17, beginning “Hence, even though the set of spin correlations”. The question is restated in the first paragraph of §VII, p. 27. Definition 1 and Eq. (4) are in §III.A, p. 7. Definition 2 and Lemma 5 are in §III.B, p. 9. The spin-1 expansion is Eq. (33) in §IV.B.3, p. 15.

## Definitions and assumptions

    The outcome set is finite with $|A|\ge 3$. All identities and probability conditions hold for every real angle. Each of the three frequency multiplicities may be any nonnegative integer.
