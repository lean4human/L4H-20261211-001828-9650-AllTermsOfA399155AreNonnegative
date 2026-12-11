# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nonnegativity Conjecture for OEIS A399155

## Original statement

    For each natural number $n\ge 2$, let $f(n)$ be the number of steps needed to reach $0$ from $n$ by repeatedly subtracting the smallest prime factor of the current integer. Let $g(n)$ be the corresponding count when each step subtracts the largest prime factor. Set $a(n)=f(n)-g(n)$.
    
    The conjecture asserts that
    
    $$\forall n\in\mathbb{N},\quad n\ge 2\implies a(n)\ge 0.$$

## Source or original work

    Jaylen Dilkhush, OEIS A399155 (2026), third entry in the Comments section.

## Definitions and assumptions

    Each walk starts at a natural number $n\ge 2$ and recomputes its chosen prime factor at each step. Subtracting a prime divisor strictly decreases the current integer and leaves a nonnegative multiple of that prime. A positive remainder is at least $2$, so each walk reaches $0$. The difference is taken in $\mathbb{Z}$.
