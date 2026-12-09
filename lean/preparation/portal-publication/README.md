# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    In-between-state optimality for Bayesian transmissivity sensing with a two-point prior

## Original statement

    Consider Bayesian estimation of the transmissivity of a single-mode pure-loss channel with two-point prior \(q\delta_{\tau_0}+(1-q)\delta_{\tau_1}\). For each fixed positive mean photon number \(\bar n\), the conjectured optimal probe is the “in-between state” of Eq. (27), up to the phase rotation of Eq. (33). With \(s=\lceil\bar n\rceil\), write this family as
    \[
      |\Phi_{\bar n,\phi}\rangle
       = e^{i\phi\hat n}\bigl(a|s-1\rangle+c|s\rangle\bigr),
      \qquad c=\sqrt{1-s+\bar n},\quad a=\sqrt{1-c^2}.
    \]
    Here \(\hat n|j\rangle=j|j\rangle\). When \(\bar n\) is an integer the family reduces to the corresponding Fock state up to a global phase.
    
    For every \(q,\tau_0,\tau_1\in[0,1]\) and every \(\bar n>0\), does every normalized pure probe \(\psi\) of finite Fock support and mean photon number \(\bar n\) admit a phase \(\phi\in\mathbb R\) such that
    \[
      \operatorname{MMSE}_{q,\tau_0,\tau_1}(\Phi_{\bar n,\phi})
      \le \operatorname{MMSE}_{q,\tau_0,\tau_1}(\psi)?
    \]
    Each MMSE is the infimum over all finite positive operator-valued measurements and real estimates on the corresponding finite output Fock span.

## Source or original work

    Boyu Zhou, Boulat A. Bash, Saikat Guha, Christos N. Gagatsos, Bayesian minimum mean square error for transmissivity sensing, arXiv:2304.05539v1, 12 April 2023. Journal DOI 10.1103/PhysRevResearch.5.043033. §V, printed p. 4, Eqs. (27)–(33), especially “For real n̄, our numerical results support the conjecture”. §V, printed p. 5, Eq. (34) and the following paragraph give phase invariance.

## Definitions and assumptions

    The cutoff \(N\) is any nonnegative integer. The probe \(\psi=\sum_{j=0}^N d_j|j\rangle\) has complex coefficients with \(\sum_{j=0}^N |d_j|^2=1\) and \(\sum_{j=0}^N j|d_j|^2=\bar n\). The prior includes endpoints and coincident transmissivities. For transmissivity \(\tau\), the pure-loss Kraus operator \(K_\ell(\tau)\) maps \(|j\rangle\) to \(\sqrt{\binom{j}{\ell}\tau^{j-\ell}(1-\tau)^\ell}|j-\ell\rangle\) for \(j\ge\ell\), and to zero otherwise. Define
    \[
      \rho_\psi(\tau)=\sum_{\ell=0}^N K_\ell(\tau)|\psi\rangle\langle\psi|K_\ell(\tau)^\dagger,
      \qquad
      \Gamma_k=q\tau_0^k\rho_\psi(\tau_0)+(1-q)\tau_1^k\rho_\psi(\tau_1).
    \]
    The risk for \(m\) outcomes with effects \(E_j\succeq 0\), \(\sum_j E_j=I\), and estimates \(x_j\in\mathbb R\) is
    \[
      \sum_{j=1}^m \operatorname{Re}\operatorname{tr}
         \bigl[E_j(x_j^2\Gamma_0-2x_j\Gamma_1+\Gamma_2)\bigr].
    \]
    The infimum ranges over all finite outcome counts \(m\) and all such effects and estimates.
