# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Spectra and energies of nonabelian subgroup generating graphs (Das–Erfanian–Nath, Problem 4.9)

## Original statement

    Do all finite nonabelian groups $G$ have subgroup generating bipartite graphs $B(G)$ satisfying every conclusion of Remark 4.1? Explicitly, writing $n=|V(B(G))|$, determine whether the following conjunction holds for every such $G$.
    
    1. The adjacency spectrum is nonintegral, while the Laplacian, signless Laplacian and common-neighborhood spectra are integral.
    2. $E(B(G))<n$.
    3. $E(B(G))\le 2(n-1)$, $LE(B(G))\le 2(n-1)$, $LE^{+}(B(G))\le 2(n-1)$, and $E_{CN}(B(G))\le 2(n-1)(n-2)$.
    4. $E(B(G))\le LE(B(G))$.
    
    The authors ask whether a finite nonabelian counterexample exists. Proving this universal conjunction answers their Problem 4.9 in the negative. A counterexample to any conjunct answers it in the affirmative.

## Source or original work

    Shrabani Das, Ahmad Erfanian and Rajat Kanti Nath, Various spectra and energies of subgroup generating bipartite graph, arXiv:2601.04004v1, 7 January 2026. DOI 10.48550/arXiv.2601.04004. Concluding remark, Remark 4.1(a)–(c) and Problem 4.9, printed p. 20 (PDF p. 20). Definitions on pp. 1–2.

## Definitions and assumptions

    Let $G$ be a finite group with $ab\ne ba$ for some $a,b\in G$. Write $\mathcal L(G)$ for the set of all subgroups of $G$. The graph $B(G)$ is the finite simple graph on the disjoint union $(G\times G)\sqcup\mathcal L(G)$. Its only edges join $(a,b)$ to $H$ when $\langle a,b\rangle=H$. Every ordered pair, including repeated entries, and every subgroup vertex is retained, including isolated vertices. Thus $m=|G|^2$ is the number of edges and $n=|G|^2+|\mathcal L(G)|$ is the number of vertices.
    
    For this graph write $A$ for its adjacency matrix, $D$ for its diagonal degree matrix, $L=D-A$, and $Q=D+A$. The common-neighborhood matrix $CN$ has zero diagonal and entry $CN_{ij}$ equal to the number of common neighbors of $i$ and $j$ for $i\ne j$. The spectrum of each real symmetric matrix counts every eigenvalue with its algebraic multiplicity. Integral spectrum means that every eigenvalue is an integer. Use the explicit signless matrix $Q=D+A$ in the first paragraph of the paper, which differs from the following sentence referring to $D$ in the description of that spectrum.
    
    Let $d=2m/n$ be the mean degree of the whole graph. If $\operatorname{Spec}(M)$ denotes the eigenvalue multiset of a matrix $M$, the energies used in the question are
    
    $$E(B(G))=\sum_{\lambda\in\operatorname{Spec}(A)}|\lambda|,\qquad E_{CN}(B(G))=\sum_{\lambda\in\operatorname{Spec}(CN)}|\lambda|,$$
    
    $$LE(B(G))=\sum_{\lambda\in\operatorname{Spec}(L)}|\lambda-d|,\qquad LE^{+}(B(G))=\sum_{\lambda\in\operatorname{Spec}(Q)}|\lambda-d|.$$
    
    Page 2 of the paper gives the complete-graph benchmarks $2(n-1)$ for $E,LE,LE^+$ and $2(n-1)(n-2)$ for $E_{CN}$.
