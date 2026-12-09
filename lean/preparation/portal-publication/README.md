# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s diagonal ghost-power integrality conjecture (OEIS A156216)

## Original statement

    Prove or disprove that replacing each $C_n$ by its own index power $C_n^n$ preserves integrality of the formal exponential. That is, for every $K$ and $C$ as below, does
    $$
    F_C(x)\in\mathbb Z[[x]]
    \quad\Longrightarrow\quad
    F_{(C_n^n)_{n\ge 1}}(x)\in\mathbb Z[[x]]
    $$
    hold?

## Source or original work

    Paul D. Hanna, OEIS A156216, internal revision #3, second %C comment. The %A author line dates the entry to 6 February 2009. The fixed revision is dated 30 March 2012 and the conjecture comment has no separate timestamp.

## Definitions and assumptions

    Let $K$ be a field of characteristic zero, and let $C=(C_n)_{n\ge 1}$ be any sequence in $K$. Define the ordinary formal power series
    $$
    F_C(x)=\exp\!\left(\sum_{n\ge 1} C_n\frac{x^n}{n}\right)\in K[[x]].
    $$
    The exponent has zero constant term, so the formal exponential is defined coefficientwise. Membership in $\mathbb Z[[x]]$ means that each coefficient is in the image of the canonical map $\mathbb Z\to K$.
