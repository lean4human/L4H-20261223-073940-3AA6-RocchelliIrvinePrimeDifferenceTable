# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The first two hundred and fifty counts of prime differences for primorials

## Original statement

    For $n\ge 1$, let $p_n$ be the $n$th prime and put $P_n=\prod_{j=1}^n p_j$. For each positive divisor $d$ of $P_n$ with $d<p_n$, form the integer $P_n/d-d$. Let $a(n)$ be the number of distinct primes among these differences.
    
    For each $1\le n\le 250$, $a(n)$ equals row $n$ of Sean A. Irvine’s table linked from A401609. All rows are included in the declaration. The first $84$ counts, read across successive rows, are
    
    $(0,1,3,4,4,6,6,8,7,4,4,1,10,10)$
    
    $(5,8,8,5,4,7,6,8,2,10,10,5,3,5)$
    
    $(5,3,5,0,10,11,6,11,6,10,15,4,7,8)$
    
    $(5,4,10,9,7,6,6,5,6,3,6,3,9,5)$
    
    $(7,5,8,3,8,8,4,8,6,6,12,6,6,7)$
    
    $(5,9,5,3,8,9,4,9,13,3,2,10,11,5)$
    
    At $n=2$ we have $P_2=6$ and $p_2=3$. The allowed divisors $1,2$ give $5,1$. Only $5$ is prime, so $a(2)=1$. The divisor $3$ is excluded.
    
    At $n=3$ we have $P_3=30$ and $p_3=5$. The allowed divisors $1,2,3$ give $29,13,7$. All three are prime, so $a(3)=3$. The divisor $5$ is excluded.

## Source or original work

    Alain Rocchelli introduced the sequence. Sean A. Irvine corrected the first term and supplied the table through index two hundred and fifty. The two examples appear in the OEIS entry.

## Definitions and assumptions

    Use positive indices and positive divisors strictly smaller than the last prime. Count prime values without multiplicity. The difference is taken in the integers.
