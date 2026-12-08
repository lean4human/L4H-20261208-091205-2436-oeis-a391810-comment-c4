# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s OEIS A391810 (C.4) on the Laurent coefficient T(n,3)

## Original statement

    For each integer $n\ge 1$ and integer $k\ge 0$, define $T(n,k)$ using the formal Laurent expansion at $x=0$ over $\mathbb Q$.
    
    $$S_n(x)=\sum_{j\in\mathbb Z}x^j(1-x^j)^{n+j},\qquad T(n,k)=[x^{-k}]S_n(x).$$
    
    The sum runs over all integers $j$, and a negative power denotes an inverse power in $\mathbb Q((x))$. The $j=0$ summand is zero. Each coefficient of $S_n$ is a finite sum of contributions. For the nonpositive powers, set $y=x^{-1}$. The terms with $j=-h$ for $1\le h\le n$ give the polynomial summands below, and $j=-(n+1)$ contributes the constant $-1$ to this part. The other indices contribute only to positive powers or are zero.
    
    $$P_n(y)=-1+\sum_{h=1}^{n}y^h(1-y^h)^{n-h},\qquad T(n,k)=[y^k]P_n(y).$$
    
    The finite row displays these integer coefficients for $0\le k\le B_n=\lfloor(n+1)/2\rfloor^2$. They vanish for $k>B_n$. The OEIS table linked in the entry lists the first 50 such rows.
    
    Hanna’s conjecture (C.4) asserts the following identity.
    
    $$T(n,3)=\frac{n(n-3)}{2}+2\qquad(n\ge 3).$$

## Source or original work

    Paul D. Hanna proposed (C.4) in the COMMENTS of OEIS A391810 in December 2025. Haobo Ma and Wenlin Zhang proved the full statement in Corollary 2 of version 4 of their note. TrureTuring’s divisor_formula formalizes this clause for all rows in its stated range.

## Definitions and assumptions

    The row definition uses integers $n\ge 1$ and columns $k\ge 0$. In (C.4), $n$ ranges over every integer $n\ge 3$ and $k=3$. The division by $2$ is in $\mathbb Q$.
