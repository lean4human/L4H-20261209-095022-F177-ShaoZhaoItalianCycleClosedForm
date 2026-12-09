# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shao–Zhao’s closed-form question for the Italian domination polynomial of cycles

## Original statement

    Find an explicit nonrecursive formula for $d_I(C_n,2n-j)$ for general $j$. The formula to establish in Lean is the finite binomial sum obtained by TrureTuring.
    
    $$
    d_I(C_n,2n-j)=Z(n,j)+A(n,j)+\sum_{b=0}^{j}\sum_{a=0}^{j}G(n,j,a,b).
    $$
    
    Write $y_i=2-f(i)$ for the deficit at vertex $i$. With $r=j-n$ and $s=2n-j$, the term for deficit words without a zero is
    
    $$
    Z(n,j)=
    \begin{cases}
    \displaystyle \frac ns\binom sr, & 0\le r,\quad 2r\le n,\quad 0<s,\\
    0, & \text{otherwise}.
    \end{cases}
    $$
    
    For repetitions of the deficit block $022$, set $A(n,j)=3$ if $3\mid n$ and $3j=4n$, and $A(n,j)=0$ otherwise. To count the remaining deficit words, put $c=j-2a-4b$, $t=n-j+a+b$, and $m=t+b$ and use
    
    $$
    G(n,j,a,b)=
    \begin{cases}
    \displaystyle \frac nm\binom mb\binom{c+t-1}{c}\binom{c+t}{a}, & 0\le c,\quad 1\le t,\\
    0, & \text{otherwise}.
    \end{cases}
    $$
    
    The parameters $r,s,c,t,m$ are calculated in $\mathbb{Z}$. Binomial coefficients are zero unless $0\le v\le u$ for $\binom uv$. The displayed divisions are over $\mathbb{Q}$.

## Source or original work

    Pingping Shao and Chengye Zhao, Counting Weight-k Italian Dominating Sets on Trees and Cycles, arXiv:2610.00108v1 (2026). §9, printed and PDF p. 29, fourth future-work bullet, “Deriving explicit closed forms for d_I(C_n, 2n−j) for general j”.

## Definitions and assumptions

    Let $n\ge 3$ and $0\le j\le 2n$ be integers. The simple cycle $C_n$ has labelled vertices $0,\ldots,n-1$ with neighbours $i-1$ and $i+1$ modulo $n$. An Italian dominating function is a map $f\colon V(C_n)\to\{0,1,2\}$ such that $f(i)=0$ implies $f(i-1)+f(i+1)\ge 2$. Its weight is $\sum_i f(i)$. The coefficient $d_I(C_n,k)$ counts all such functions of weight $k$. Distinct functions on the labelled vertices are counted separately.
