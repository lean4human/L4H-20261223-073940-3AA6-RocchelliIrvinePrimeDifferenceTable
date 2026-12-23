# The first two hundred and fifty counts of prime differences for primorials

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Counting prime differences between complementary divisors of a primorial

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A401/A401609.seq

Paper 6b2b68cd48baa47a9b8b39f4 / 3 / root

SHA-256: fb349b0ed0cd0b9193b4af48602ca6ff2c218f14c7b3011e8a9921bd950965ce

OEIS A401609, revision fifteen, lines two through five, nine through eleven and fifteen. Initial counts, table, examples and offset.

%S A401609 0,1,3,4,4,6,6,8,7,4,4,1,10,10,5,8,8,5,4,7,6,8,2,10,10,5,3,5,5,3,5,0,
%T A401609 10,11,6,11,6,10,15,4,7,8,5,4,10,9,7,6,6,5,6,3,6,3,9,5,7,5,8,3,8,8,4,
%U A401609 8,6,6,12,6,6,7,5,9,5,3,8,9,4,9,13,3,2,10,11,5
%N A401609 Number of distinct primes of the form P(n)/d - d, where P(n) is the n-th primorial A002110(n) and d<prime(n) is a divisor of P(n).
%C A401609 a(n) = number of integers k that make A002110(n)/A005117(k)-A005117(k) prime, A005117(k)<prime(n).
%C A401609 d is a squarefree number (A005117).
%C A401609 Conjecture: a(n) > 0 except for n = 1 and n = 32.
%H A401609 Sean A. Irvine, <a href="/A401609/b401609.txt">Table of n, a(n) for n = 1..250</a>
%e A401609 P(2)=6; prime(2)=3; A005117(1)=1, 6/1-1=5 is prime; A005117(2)=2, 6/2-2=1 is not prime; A005117(3)=3 is not less than prime(2)=3; so a(2)=1.
%e A401609 P(3)=30; prime(3)=5; A005117(1)=1, 30/1-1=29 is prime; A005117(2)=2, 30/2-2=13 is prime; A005117(3)=3, 30/3-3=7 is prime; A005117(4)=5 is not less than prime(3)=5; so a(3)=3.
%o A401609 (PARI) a(n) = my(S=0, P=prime(n)-1, Primo=vecprod(primes(n))); for(D=1, P, if(issquarefree(D) && ispseudoprime(Primo/D-D), S++)); return(S);
%Y A401609 Cf. A002110, A005117, A400506.
%K A401609 nonn
%O A401609 1,3
