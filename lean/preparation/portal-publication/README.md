# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Comparing mean subtree order and mean connected-set order (Cambie–Jooken–Wagner, Question 1.9)

## Original statement

    Is $\mu(G)\ge \operatorname{av}(G)$ for every finite connected simple graph $G$?

## Source or original work

    Stijn Cambie, Jorik Jooken and Stephan Wagner, On the extrema of the mean subtree order of graphs, arXiv:2508.20593v2 (2026). DOI 10.48550/arXiv.2508.20593. §1, Question 1.9 and the preceding definition of a connected vertex set, printed and PDF p. 3. §1, p. 1, definition of a subtree and of the counts by order. §2, p. 3, definition of the mean subtree order.

## Definitions and assumptions

    Let $G=(V,E)$ be a finite connected simple graph with $n=|V|\ge 1$. A subtree is a subgraph that is a tree. Its vertex and edge sets both matter, so distinct trees on the same vertices count separately. Let $s_k(G)$ be the number of subtrees with $k$ vertices. The mean subtree order is $\mu(G)=\frac{\sum_{k=1}^{n}k\,s_k(G)}{\sum_{k=1}^{n}s_k(G)}$.
    
    Let $\mathcal C(G)=\{S\subseteq V : G[S]\text{ is connected}\}$. Each nonempty connected vertex set is counted once, and its mean size is $\operatorname{av}(G)=\frac{\sum_{S\in\mathcal C(G)} |S|}{|\mathcal C(G)|}$. Singletons contribute to both means.
