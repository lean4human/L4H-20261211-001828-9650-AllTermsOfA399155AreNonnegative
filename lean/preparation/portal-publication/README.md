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

## Source attribution

Authors: Jaylen Dilkhush

Location: Third entry in the Comments section of OEIS A399155. The entry description defines the sequence and the Offset section gives its starting index.

The OEIS entry credits Jaylen Dilkhush as its author. The conjecture is the third Comments entry and carries no separate byline. The second Formula entry credits Antti Karttunen for the later cross-reference to OEIS A175126 and A309892. The fixed Trureturing dossier records that a formula for the smallest-factor count and a bound for the largest-factor count imply the comparison.

Previous manuscript commit: `57a333e4a2a23ee6f98b46178d62d389fb1440dc`

## 中文题面

对每个自然数 $n\ge 2$，从 $n$ 开始，每一步减去当前整数的最小质因子，记到达 $0$ 所需的步数为 $f(n)$。若每一步减去当前整数的最大质因子，记相应的步数为 $g(n)$。令 $a(n)=f(n)-g(n)$。

猜想断言

$$\forall n\in\mathbb{N},\quad n\ge 2\implies a(n)\ge 0.$$
