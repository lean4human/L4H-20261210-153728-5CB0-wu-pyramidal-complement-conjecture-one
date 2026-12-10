# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wu’s Conjecture 1 on the complementary sequence of polygonal pyramidal numbers

## Original statement

    For positive integers $m$, define the $m$-th $k$-gonal pyramidal number by
    $$P_k(m)=\frac{m(m+1)\bigl(m(k-2)-(k-5)\bigr)}{6}.$$
    Let $a_k(n)$ be the $n$-th term of the increasing sequence of positive integers that are outside $\{P_k(m):m\ge 1\}$. Set $h=\left\lfloor\sqrt[3]{\frac{6n}{k-2}}\right\rfloor$ and
    $$U=(k-2)h^3+3(k-1)h^2+(2k-1)h+6,\qquad L=h(h-1)\bigl(h(k-2)+k+1\bigr).$$
    Wu’s Conjecture 1 asserts that for every integer $k\ge 9$ and every integer $n\ge 1$, Equation (6) gives
    $$
    a_k(n)=
    \begin{cases}
    n+h+1 & \text{if } U\le 6n,\\
    n+h-1 & \text{if } 6n<U \text{ and } 6n\le L,\\
    n+h & \text{otherwise.}
    \end{cases}
    $$

## Source or original work

    Chai Wah Wu, Algorithms for Complementary Sequences, INTEGERS 25 (2025), A95, §2.2.4, Conjecture 1 (p. 12) and Equation (6) (p. 11). DOI 10.5281/zenodo.17535229.

## Definitions and assumptions

    The integers $k$ and $n$ satisfy $k\ge 9$ and $n\ge 1$. The pyramidal index $m$ ranges over the positive integers, and the complementary sequence is indexed from one.
