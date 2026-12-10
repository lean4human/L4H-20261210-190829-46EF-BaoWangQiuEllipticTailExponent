# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bao–Wang–Qiu Open Problem 3.5(2) on the elliptic integral remainder exponent

## Original statement

    Let $n$ be a positive integer and $a$ a real parameter. Define
    
    $$
    (x)_k=\prod_{j=0}^{k-1}(x+j),\qquad
    g_{6,k}(a)=a(a)_k(1-a)_k,\qquad
    S_n(a)=\sum_{k=0}^n\frac{g_{6,k}(a)}{(k+1)(k!)^2}.
    $$
    
    The empty product equals $1$. For $a\in(0,\tfrac{1}{2}]$, the paper's parameter exponent is
    
    $$
    \lambda_{10,n}(a)=\frac{a}{1-a}\,
    \frac{\sin(\pi a)+\pi(1-a)\cos(\pi a)-\pi(1-a)^2 S_n'(a)}
    {\sin(\pi a)-\pi(1-a)S_n(a)}.
    $$
    
    Here $S_n'(a)$ denotes the derivative with respect to $a$. Let
    
    $$
    \bar\lambda_{10}(n)=\sup_{a\in(0,\tfrac{1}{2}]}\lambda_{10,n}(a).
    $$
    
    Open problem 3.5(2) asks for $\bar\lambda_{10}(n)$ for each positive integer $n$. Prove that $\bar\lambda_{10}(n)=2$ for every such $n$.

## Source or original work

    Qi Bao, Miao-Kun Wang, and Song-Liang Qiu. Monotonicity Properties of Gaussian Hypergeometric Functions with Respect to the Parameter. arXiv:2112.13993v1 (28 December 2021). §3, Open problem 3.5(2) and Remark 3.4, p. 21. The convention for positive integers and the Pochhammer symbol is on p. 1. Equations (3.2) and (3.6) on p. 15 define the coefficient and exponent. Lemma 3.2(4), pp. 16–17, defines the supremum and proves its value for zero truncation order.

## Definitions and assumptions

    The truncation index is a positive integer $n\ge 1$. The supremum ranges over real $a$ with $0<a\le \tfrac{1}{2}$.
