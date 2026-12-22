# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Conjecture of Ito, Teruyama and Yoshida that six is the only exception, from two piles on, to Winkler's bound for reversing piles of two cards

## Original statement

    For every $n\ge2$ with $n\ne6$, the order of the $n$ piles $\{1,1\},\dots,\{n,n\}$ can be reversed with exactly $\lceil n(2n-1)/3\rceil$ moves, so that $a(n)=\lceil n(2n-1)/3\rceil$. Thus six is the only number of piles, from two on, for which Winkler's lower bound is not attained.

## Source or original work

    Martin Strehler, arXiv 2612.11309 version 1, Section 1, restating the conjecture of Hiro Ito, Junichi Teruyama and Yuichi Yoshida.

## Definitions and assumptions

    Cards are named by their starting pile, so pile $i$ starts as $\{i,i\}$ and must end as $\{n+1-i,n+1-i\}$. A move exchanges a card $x$ of pile $i$ with a card $y\ne x$ of pile $i+1$, and $a(n)$ is the least number of moves that reverse the order of the $n$ piles.
