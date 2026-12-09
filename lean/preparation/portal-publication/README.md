# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Davalos–Ziman–Pineda’s entanglement-breaking question for divisible qutrit channels

## Original statement

    Is every completely positive trace-preserving map $T\colon M_3(\mathbb{C})\to M_3(\mathbb{C})$ that factors as $T=T_1\circ T_2$ into two nonunitary quantum channels and lies outside $\mathsf C^P_3$ entanglement breaking? Here $\mathsf C^P_3$ is the closure of the endpoints of the P-divisible qutrit dynamics specified below.

## Source or original work

    David Davalos, Mario Ziman and Carlos Pineda. Divisibility of qubit channels and dynamical maps. Quantum 3, 144 (2019), DOI 10.22331/q-2019-05-20-144. Fixed text arXiv:1812.11437v4. Abstract, printed and PDF p. 1, last sentence, restricted to dimension three and a decomposition into two nonunitary channels. See §§2.1–2.2, pp. 2–3, Theorem 6, pp. 9–10, and §5, p. 12.

## Definitions and assumptions

    All maps on matrices are complex-linear. Both factors $T_1,T_2$ are completely positive and trace preserving. A unitary channel has the form $X\mapsto UXU^\dagger$ for one unitary $U$. Complete positivity means that every finite amplification $T\otimes\mathrm{id}_{M_n(\mathbb C)}$ preserves positive semidefiniteness. Trace preservation holds on all matrices.
    
    The dynamics is a continuous family $E_t$ of completely positive trace-preserving maps for $t\ge 0$ with $E_0=\mathrm{id}$. For every $0\le t<s$ there is a positive trace-preserving linear map $V$ with $E_s=V\circ E_t$ or $E_s=E_t\circ V$. Take the closure of all finite-time endpoints of all such families in the matrix-unit transfer-matrix coordinates, which also admits limits of endpoints.
    
    Entanglement breaking means that for every finite ancilla dimension $n$ and every positive semidefinite trace-one matrix $\rho$ on $\mathbb C^n\otimes\mathbb C^3$, the output $(\mathrm{id}_{M_n(\mathbb C)}\otimes T)(\rho)$ is a finite sum of tensor products of positive semidefinite matrices on the two factors.
