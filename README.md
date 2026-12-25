# The first eighty-five restricted Goldbach counts

## Original statement

Start with $2$. After a term $p$, take the least prime $q>p$ with $q-p=2^a3^b$ for integers $a,b\ge0$, if such a prime exists. Let $G$ be the set of primes reached after finitely many steps, including $2$. For an integer $n\ge1$, let $A(n)$ count pairs $p,q\in G$ with $p\le q$ and $p+q=2n$.

For $1\le n\le85$, the counts in increasing order of $n$ are as follows.

$(A(1),\ldots,A(10))=(0,1,1,1,2,1,2,2,2,2)$  
$(A(11),\ldots,A(20))=(3,3,3,2,3,2,4,4,2,3)$  
$(A(21),\ldots,A(30))=(4,3,4,5,4,3,5,3,4,6)$  
$(A(31),\ldots,A(40))=(3,5,6,2,5,6,5,5,7,4)$  
$(A(41),\ldots,A(50))=(5,8,5,4,9,4,5,7,3,6)$  
$(A(51),\ldots,A(60))=(8,5,6,8,6,7,10,6,6,12)$  
$(A(61),\ldots,A(70))=(4,5,10,3,6,8,5,5,7,6)$  
$(A(71),\ldots,A(80))=(8,10,5,5,11,3,7,9,4,7)$  
$(A(81),\ldots,A(85))=(9,4,5,11,8)$

## Source or original work

Lei Zhou introduced both sequences, gave the table and posed the conjecture. The finite path description draws on the membership rule of bear20252026. Following a reduction by goldjoshua81-dev, mkahugu verified existence through index 10000. After a further split by walterreade, KoaOkano extended this to 10300, crediting mkahugu and a checking technique by Genbox.

## Definitions and assumptions

The gap $1=2^0 3^0$ is allowed. The sequence need not be assumed infinite. Equal summands are allowed and reversing them gives the same pair.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Goldbach partitions using a greedy sequence of primes with smooth gaps

https://raw.githubusercontent.com/oeis/oeisdata/1e1949b90910bdfb004d00629912506087e5a27a/seq/A394/A394657.seq

Paper 6b2d8bb22bb559634f693dca / 5 / root

SHA-256: ad82d580e141d3f5873929d0019d90887b1b22141c217bc032b56818bb0e9243

OEIS A394657, revision nine, lines two through five, the three data rows and counting rule. The offset is one on line seventeen.

%S A394657 0,1,1,1,2,1,2,2,2,2,3,3,3,2,3,2,4,4,2,3,4,3,4,5,4,3,5,3,4,6,3,5,6,2,
%T A394657 5,6,5,5,7,4,5,8,5,4,9,4,5,7,3,6,8,5,6,8,6,7,10,6,6,12,4,5,10,3,6,8,5,
%U A394657 5,7,6,8,10,5,5,11,3,7,9,4,7,9,4,5,11,8
%N A394657 Number of decompositions of 2n into an unordered sum of two terms of A393798.
