# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s modulo-8 conjecture for OEIS A397346

## Original statement

    Let $(a(m))_{m\ge 0}$ be the integer sequence OEIS A397346 whose ordinary generating function satisfies
    
    $$A(x)=\sum_{m\ge 0}a(m)x^m=\exp\!\left(x+\sum_{m\ge 2}\frac{2m^2-1}{2m^2}a(m)x^m\right).$$
    
    Paul D. Hanna conjectured that the residues of $a(n)$ modulo $8$ repeat as $4,2,0,2$ starting at $n=2$. Equivalently, for every integer $n\ge 2$,
    
    $$a(n)\equiv\begin{cases}4 & \text{if }n\bmod 4=2,\\ 0 & \text{if }n\bmod 4=0,\\ 2 & \text{if }n\bmod 4\in\{1,3\}\end{cases}\pmod{8}.$$

## Source or original work

    Paul D. Hanna, OEIS A397346 (2026), NAME for the defining equation and the first item under COMMENTS for the conjecture. The archived entry credits Hanna in AUTHOR, dated June 26, 2026.

## Definitions and assumptions

    The identity is in $\mathbb Q[[x]]$. The series inside the formal exponential has zero term in degree zero. Indices start at $0$ and the congruence is in $\mathbb Z$.
