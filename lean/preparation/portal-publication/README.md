# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fellman and Klyve’s Ducci four-number game conjecture on cocomposite cycle factorization

## Original statement

    For every integer $n\ge 2$, prove that each periodic position $u\in(\mathbb Z/n\mathbb Z)^4$ with four nonunit entries can be written as $u=A\cdot B\cdot C$, with multiplication taken coordinatewise. Here $A$ belongs to a constant cycle, and $B$ and $C$ each belong to a generator cycle.

## Source or original work

    Tasha Fellman and Dominic Klyve, “Existence of Cycles in Ducci’s Four-Number Game with Modular Multiplication,” INTEGERS 23 (2023), Article A86. DOI 10.5281/zenodo.10160456. §7, Conjecture 1, p. 14.

## Definitions and assumptions

    One move sends the ordered tuple $(a,b,c,d)$ to $(ab,bc,cd,da)$ modulo $n$. A position is periodic when a positive number of moves returns it to itself. Its cycle consists of the positions on that orbit. A cycle is cocomposite if its entries are all nonunits, and constant if every position on the cycle has four equal entries. A generator cycle contains a periodic tuple $(1,x,1,x^{-1})$, where $x$ is a unit modulo $n$.
