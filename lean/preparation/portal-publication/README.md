# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sheppard’s Hermite absolute-coefficient tie enumeration (OEIS A381737, Conjecture 1)

## Original statement

    Let $a(n)$ be the $n$th order in the increasing list of all orders whose Hermite coefficient row has exactly two entries of maximal absolute value, starting at $n=1$. Mike Sheppard conjectured that for every $n\ge 1$,
    $$a(n)=2n(n+2)+(n+1)(-1)^{n+1}.$$
    In full, the displayed values are positive and strictly increasing on $n\ge1$, and every order $k\ge0$ has exactly two maximizing exponents if and only if it equals the displayed value for a unique $n\ge1$.

## Source or original work

    Mike Sheppard, OEIS A381737, revision 28, FORMULA Conjecture 1. Revision 2 records his submission of the formula on 5 March 2025.

## Definitions and assumptions

    For each integer $k\ge0$, use the physicists’ Hermite polynomial
    $$H_k(x)=k!\sum_{r=0}^{\lfloor k/2\rfloor}\frac{(-1)^r(2x)^{k-2r}}{r!(k-2r)!}.$$
    Compare $|[x^j]H_k(x)|$ over all exponents $0\le j\le k$, including zero coefficients. Exactly two distinct exponents must attain the largest value. The sequence uses the first component $1$ of the OEIS offset $(1,1)$ as its starting index.
