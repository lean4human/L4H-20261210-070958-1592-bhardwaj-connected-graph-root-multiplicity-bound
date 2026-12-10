# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bhardwaj et al.’s Question 5.8 on the multiplicity of −1 in independence polynomials

## Original statement

    Let $G$ be a finite connected simple graph on $n\ge 2$ vertices. Its independence polynomial is
    $$
    P_G(x)=\sum_{S\subseteq V(G),\,S\text{ independent}} x^{|S|},
    $$
    where the empty independent set contributes $1$. Is it true that every such graph satisfies
    $$
    \operatorname{mult}_{-1}P_G\le \left\lceil\frac{n}{2}\right\rceil-1?
    $$

## Source or original work

    Om Prakash Bhardwaj, Trung Chau, Sayeed Ikram, Gargi Lather, Vasudeva Nanjangud, and Chitra Venugopal, “Multiplicity of negative one of independence polynomials of graphs,” arXiv:2607.08480v1, 9 July 2026. DOI 10.48550/arXiv.2607.08480. §5, Question 5.8 and the paragraph immediately preceding it, printed and PDF p. 16.

## Definitions and assumptions

    The multiplicity $\operatorname{mult}_{-1}P_G$ is the largest integer $m\ge 0$ for which $(x+1)^m$ divides $P_G(x)$ in $\mathbb{Z}[x]$.
