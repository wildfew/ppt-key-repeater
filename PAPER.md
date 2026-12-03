# Bound entanglement and minimum cuts in quantum key networks

**Qiwei Zhang**

*Research manuscript · 3 December 2026 · main text and supporting proofs*

## Abstract

For a quantum network with independent pure-state links, including ensembles of pure states with public labels, we ask where bound entanglement increases the capacity for key secret from Eve and all relays jointly. Adding independent states with positive partial transpose (PPT) and positive distillable key increases this capacity exactly when one auxiliary link crosses every minimum cut of the original network. If no auxiliary link crosses all the cuts, even arbitrarily large PPT resources on those links leave the capacity unchanged. A second maximum flow gives upper and lower bounds on the gain. For two qubit erasure links with transmission probabilities $p<q$, a fixed PPT resource on the weaker hop gives a gain of order $q-p$. The converse bounds the two-way repeater rate by the mean logarithmic negativity of the two links.

## Which links change the capacity?

Take two qubit erasure links in series, both with transmission probability $p$. Positive-key PPT states can give each hop arbitrarily large point-to-point key rates. The two terminals still obtain at most $p$ bits per round that are secret from the relay. If the second hop transmits with probability $q>p$, its surplus Bell pairs let the relay teleport its halves of some first-hop PPT states to the far terminal. The terminals can distill extra key from those states.

Maximum flow \[[1](#ref-1)\] determines the rate of Bell-pair routing \[[2](#ref-2)\]. Bound entanglement can supply distillable key on a link \[[3](#ref-3)\]. For key repetition, Bäuml et al. \[[4](#ref-4)\] and Christandl and Ferrara \[[5](#ref-5)\] obtained bounds under restrictions on the relay protocol or the input states. He \[[6](#ref-6), Thm. 3\] and Blakaj, Theurer and Horodecki \[[7](#ref-7)\] established conditions that force the repeater rate to vanish. Here the original network can already carry key. We determine where PPT assistance gives a strict gain and bound how much it gives.

### Network model

In each round, an edge $e$ of a finite undirected graph supplies a finite-dimensional bipartite pure state, or draws one from a fixed finite ensemble and announces its label publicly. The base resources are independent across edges and rounds. The weight $c_e$ is the mean entropy of entanglement in bits, averaged over the public label when present. An absent edge has weight zero.

Stations follow the protocol and may use quantum memories, local operations and arbitrary two-way public classical communication (LOCC). Terminals $s,t$ must keep their shared key secret from the joint system comprising all relays and their environments, Eve, and the public transcript. Capacity is the supremum of rates $\liminf_n n^{-1}\log_2 M_n$ achieved with vanishing error for a fixed $M_n$-symbol output on each block of $n$ simultaneous network rounds. Appendix D connects the private-state and classical-key criteria.

Write $c(U)=\sum_{e\in\partial U}c_e$ for the weight across a vertex set $U$, and put $C=\min_{s\in U,\ t\notin U}c(U)$. The original capacity is $C$. Concentrating the pure states on each edge and swapping Bell pairs along flow paths gives the lower bound. The converse below gives the upper bound.

Let $H$ be a set of unordered pairs of distinct vertices, which may include original edges. Each pair $e\in H$ receives one copy per round of a PPT state $\sigma_e$ with two-way distillable key $k_e>0$. Copies on all pairs and rounds are independent of each other and of the base resources. Denote the resulting capacity by $K_H$.

**Network theorem.** The capacity satisfies $K_H>C$ if and only if some pair in $H$ crosses every minimum $s,t$ cut of the original graph. Supplying the state on one such pair in any fixed positive fraction of rounds suffices. If there is no such pair, the capacity remains $C$ even for independent PPT resources with arbitrary finite dimension at each block length. At any fixed rate above $C$, the squared fidelity then decays exponentially.

**Trusted relays.** Give each hop of a two-hop chain one Bell pair and an independent copy of a PPT state with distillable key $k>0$ per round. The hops can distill independent strings $X,Y$ at a common rate strictly between $1$ and $1+k$. The relay broadcasts $X\oplus Y$, and the far terminal recovers $X$ using $Y$. The broadcast reveals no information about the ideal key $X$ to Eve, and the relay knows $X$ in full. The rate exceeds the unassisted rate of one bit per round even though each auxiliary link crosses only one minimum cut.

In Figure 1, the five-node chain has two minimum cuts of weight one. The dotted auxiliary links $u$–$w$ and $w$–$v$ cross one cut each. Adding both leaves the capacity at one bit per round. The upper link $u$–$v$ crosses both cuts and raises capacity when it supplies a positive-key PPT state.

![Five-node chain with base weights 3, 1, 1, 3. Dashed cuts separate u from w and w from v. Only the upper auxiliary arc from u to v crosses both.](figures/minimum-cuts.png)

**Figure 1.** The original edge weights along the chain are $3,1,1,3$. The dashed lines mark the two minimum cuts. The shaded sets $L=\{s,u\}$ and $B=\{v,t\}$ lie on the source and sink shores, respectively, in both cuts. [Vector figure](figures/minimum-cuts.pdf)

### Bounds on the gain

For a nonempty $H$, set $b_e=\log_2 D_e$, where $D_e$ is the larger local dimension of $\sigma_e$. Put $\kappa=\min_{e\in H} k_e/b_e$. For disjoint sets $S,T$ containing $s,t$, respectively, let $b(S,T)$ sum the $b_e$ of auxiliary pairs joining the two sets. Minimize over all such $S,T$ to obtain

$$
R=\min_{S,T}\big[c(S)+c(T)-2C+2b(S,T)\big].
\tag{N1}
$$

The gain obeys

$$
C+\frac{\kappa R}{2}\ \le\ K_H\ \le\ C+\frac R2 .
\tag{N2}
$$

The upper bound is an exponential strong-converse threshold. A second maximum flow computes $R$ using residual capacities and the auxiliary pairs.

## Proof of the network theorem

### The converse from two cuts

Group the vertices into laboratories $S$, $V\setminus(S\cup T)$ and $T$. Joint operations within each laboratory enlarge the class of protocols. Keep the original terminal outputs and trace out the other registers. For two independent states $\rho,\tau$ incident on the middle laboratory, Theorem 1 bounds the probability of passing the $M$-symbol privacy test by

$$
p_{\rm pass}\le M^{-1}\sqrt{\|\rho^\Gamma\|_1\,\|\tau^\Gamma\|_1}.
\tag{N3}
$$

Here $\Gamma$ transposes the middle half of each state. The partial-transpose norm of a PPT state is one. In Appendices A–C we prove (N3) by interpolating two positive blocks that share an off-diagonal entry. The tensor structure lets us bound the resulting diagonals using two comparisons, each replacing only one link. Trace preservation then fixes both sums.

A direct resource between $S$ and $T$ of Schmidt number at most $r$ multiplies the bound by at most $r$. In Schmidt bases, Cauchy–Schwarz gives $|\psi\rangle\langle\psi|\preceq r\sum_i p_i|ii\rangle\langle ii|$ for a vector with at most $r$ Schmidt probabilities $p_i$. Averaging over a Schmidt-number decomposition gives the same domination by $r$ times a separable state. Each product component of that comparison state can be absorbed into the two local laboratories, so (N3) applies to it. Positivity gives the factor $r$. With an empty middle laboratory, take trivial incident states.

Fix $\epsilon>0$. At block length $n$, condition on the public label strings and retain the Schmidt strings on each base edge whose conditional self-information is at most $n(c_e+\epsilon)$. The truncated edge has Schmidt rank at most $2^{n(c_e+\epsilon)}$. Under the joint law of labels and Schmidt outcomes, the discarded mass decays exponentially by concentration for bounded i.i.d. variables on the finite support. For each label string the half trace distance is at most the square root of its discarded mass, using a product state if the retained set is empty. Concavity bounds the mean error by the square root of the mean discarded mass. The errors over the finitely many edges add.

The partial-transpose norm of each truncated pure state is at most its Schmidt rank. Thus an original edge incident on the middle contributes half its weight to the exponent in (N3). An original edge joining $S$ to $T$ contributes its full weight through the direct-state argument and is counted twice in $c(S)+c(T)$. A PPT pair incident on the middle contributes zero. A PPT pair joining $S$ to $T$ contributes at most $n b_e$ through its Schmidt-number bound. Resources within each laboratory are local. Averaging the test over flags and restoring the truncation error gives

$$
p_{\rm pass}\le \frac{2^{n[(c(S)+c(T))/2+b(S,T)+|E|\epsilon]}}{M}
 + O(2^{-a_\epsilon n}),\qquad a_\epsilon>0 .
\tag{N4}
$$

Here $E$ is the original edge set. Minimize over the two shores and choose $\epsilon$ smaller than the rate gap divided by $|E|+1$ to obtain the exponential bound above $C+R/2$. When no auxiliary pair joins $S$ and $T$, (N4) holds uniformly in the dimensions of the PPT resources.

### The extremal minimum shores

Let $L$ be the intersection of all minimum source shores and $B$ the intersection of all minimum sink shores. Submodularity makes both sets minimum shores, and they are disjoint. A pair crossing every minimum cut must cross the nested source shores $L$ and $V\setminus B$. Its endpoint in $L$ is in both shores, so its other endpoint lies in $B$. Conversely, every minimum source shore contains $L$ and excludes $B$ \[[8](#ref-8)\].

If there is no auxiliary pair from $L$ to $B$, use these two shores in (N4) to get the strong converse at $C$. If such a pair exists, every choice of two minimum shores in (N1) pays a positive direct cost. Any other choice has $c(S)+c(T)>2C$. There are finitely many choices, so $R>0$.

### The residual flow

Choose an undirected maximum flow $f$ of value $C$ in antisymmetric notation, with $|f_{uv}|\le c_{uv}$. The residual capacity of $u\to v$ is $c_{uv}-f_{uv}$. Every minimum source shore has zero outgoing residual capacity. The set reachable from $s$ along positive residual arcs also has zero outgoing residual capacity and is itself a minimum source shore. It is therefore $L$. Reversing the directions shows that $B$ consists of the vertices that can reach $t$.

Retain the residual arcs internal to $L$ or to $B$. For each auxiliary pair $e=\{u,v\}$ with $u\in L$ and $v\in B$, add a directed arc $u\to v$ of capacity $2b_e$. To identify the cuts of this graph with (N1), first shrink the shores in (N1) to $S\cap L$ and $T\cap B$. Submodularity and $c(S\cup L)\ge c(L)=C$ give $c(S\cap L)\le c(S)$, and the sink shore obeys the same inequality. The direct cost $b(S,T)$ can only decrease. For the restricted shores, use the source set $S\cup(B\setminus T)$ in the new graph. The internal residual contributions are $c(S)-C$ and $c(T)-C$ by flow conservation. The arcs from $L$ to $B$ contribute $2b(S,T)$. The max-flow min-cut theorem gives residual flow value $R$.

Let $g$ be a flow of value $R$ in this graph, with flow $x_e$ on each added arc and flow $g^{\rm res}_{uv}$ on the residual arcs of original edges. The total on the added arcs is $\sum_e x_e=R$. Augment $f$ by $g$, combining the two directions on each original edge. The residual bounds give $|f_{uv}+g^{\rm res}_{uv}-g^{\rm res}_{vu}|\le c_{uv}$. Keep the added arcs distinct, even when they parallel an original edge. The combined flow has value $C+R$. The original boundary flows remain saturated outward from $L$ and inward to $B$. A path using an added arc therefore stays in $L$ before the arc and in $B$ after it, and no cycle contains an added arc. In a path decomposition, the paths through added arcs carry exactly $R$ and the paths using only original edges carry $C$.

After concentration and swapping, the latter paths supply $C$ end-to-end ebits per round. For each added arc $e=\{u,v\}$, the path legs on original edges supply $x_e$ ebits per round from $s$ to $u$ and from $v$ to $t$. A leg of zero length needs no ebits. Use the two legs to teleport the halves of $x_e/(2b_e)\le1$ copies of $\sigma_e$ per round to the terminals. Each nontrivial leg uses $x_e/2$ ebits per round. Distilling at the terminals gives an additional rate of at least $\sum_e k_e x_e/(2b_e)\ge\kappa R/2$. Ideal swapped pairs are pure and decoupled from the relays. Ideal teleportation transfers each auxiliary state together with its correlations with any purifying system, while its public outcomes carry no information about the input.

To implement the real-valued allocation, scale path rates by $1-\epsilon$ and round down the path counts in a block. On each edge, concentrate separately for each public label. The label frequencies converge to their means, so the probability of a shortfall vanishes. Teleporting a batch of $m$ halves requires at most $\lceil m b_e\rceil$ ebits \[[9](#ref-9)\]. The rounding overhead per block is bounded for the fixed graph. Use distillation rates approaching $k_e$ and then take $\epsilon\downarrow0$. If a qualifying state is supplied at a fixed density $\lambda>0$, an added arc of capacity $2\lambda b_e$ still carries positive flow \[[10](#ref-10)\].

## Qubit erasure links

A qubit erasure channel \[[11](#ref-11)\] with transmission probability $p$ produces a publicly flagged Bell pair with probability $p$ when the sender transmits half of a Bell pair and the receiver reports erasure. The flagged resource also simulates the channel. On success, teleport the input. On failure, output the erasure symbol and discard the input into the simulation environment. On the protocol registers this gives the same channel, including when the input is entangled with an adaptive memory. Composing the simulations preserves the endpoint state with its coherent shields, so the privacy-test converse applies to channel protocols under the same per-edge use budgets \[[12](#ref-12)\].

Take two such links in series with transmission probabilities $p\le q$. The $p$ hop receives one PPT state per round, with local dimensions at most $D$ and distillable key $k>0$. The $q$ hop can also have independent PPT assistance. The capacity obeys

$$
\frac{k}{\log_2 D}(q-p)\ \le\ K_H-p\ \le\ \frac{q-p}{2}.
\tag{N5}
$$

Swapping uses $p$ ebits per round from each hop. The remaining $q-p$ ebits per round on the second hop teleport the relay halves of $(q-p)/\log_2 D$ auxiliary copies per round. The first halves are already at a terminal, and $q-p\le1\le\log_2 D$ ensures the supply suffices. For the upper bound in (N5), use the two single-terminal shores in (N4). If assistance is confined to the $q$ hop, the cut of weight $p$ carries only the original resource and the capacity is $p$.

For the Fourier PPT state of Christandl and Müller-Hermes with $d=256$, the local dimension is $D=512$ and $k\ge1-h_2(1/17)$, with $h_2$ the binary entropy. At $p=0.6$ and $q=0.9$, (N5) gives a capacity above $0.6225$ and at most $0.75$ bits per round. Moving the same state to the stronger hop gives exactly $0.6$ \[[13](#ref-13), Eq. (30) and Thm. VI.1\].

For general mixed base links, Bell-pair distillation and the converse may give different edge weights. The placement criterion for such networks remains open.

---

## Appendices

Alice, Charlie and Bob hold $A$, $CD$ and $B$. A round supplies $\rho_{CA}\otimes\tau_{DB}$. The parties use two-way public communication, and Charlie can process $C$ and $D$ jointly. Alice and Bob target a private state after tracing out Charlie. All spaces are finite dimensional, and logarithms have base two unless specified. Write $\Gamma$ for transposition on the center half of a link and $E_N(\rho)=\log_2\|\rho^\Gamma\|_1$ for logarithmic negativity.

The endpoints keep key registers of dimension $M$ and shields $S_A,S_B$. For unitaries $U_i$ on the joint shield, define the isometry $V|\xi\rangle=M^{-1/2}\sum_i|ii\rangle U_i|\xi\rangle$. A private state is $\gamma=V\theta V^\dagger$, with $\theta$ a shield state. Its privacy test is the projection $\Pi=VV^\dagger$. We use squared fidelity $F$ and trace distance $T(\omega,\gamma)=\tfrac12\|\omega-\gamma\|_1$ \[[14](#ref-14), [15](#ref-15), [4](#ref-4)\].

**Theorem 1 (two-way repeater converse).** Let $\omega$ be the endpoint state produced by a trace-preserving tripartite separable operation on $\rho_{CA}\otimes\tau_{DB}$, followed by tracing out Charlie. Every $M$-symbol private state $\gamma$ and its test $\Pi$ satisfy

$$
F(\omega,\gamma)\le t:=\operatorname{Tr}(\Pi\omega)
\le \min\left\{1,\frac{\sqrt{\|\rho^\Gamma\|_1\|\tau^\Gamma\|_1}}{M}\right\},
\qquad T(\omega,\gamma)\ge 1-t. \tag{1}
$$

For a separable instrument with a success event, the upper bound applies to the joint probability of success and passing. For two PPT links, the conditional acceptance of any positive-probability separable branch is at most $1/M$. With $n$ copies of each link, the two-way repeater capacity satisfies

$$
K_{A\leftrightarrow C\leftrightarrow B}(\rho,\tau)
\le \tfrac12\big(E_N(\rho)+E_N(\tau)\big). \tag{2}
$$

At a rate exceeding the right side by $\delta>0$, acceptance and squared fidelity are at most $2^{-n\delta}$. Two equal maximally entangled links attain (2), so the universal coefficient $1/2$ is optimal.

Christandl and Ferrara bounded one-way repetition for key-correlated inputs when a key-attacked link is separable. Sikorski, Pawela and Horodecki extended that bound with an entanglement term for the attacked state. Theorem 1 uses logarithmic negativity \[[16](#ref-16)\] and allows messages back to the relay \[[5](#ref-5); [17](#ref-17), Corollaries 1–2\].

He and Blakaj, Theurer and Horodecki proved the PPT zero-rate result. Gao's supplement gives the sharp $1/M$ bound for two PPT links by a crossed-coherence argument using the operator geometric mean. We extend that argument to inputs whose partial transposes can have negative eigenvalues. Positive majorants yield two blocks with different diagonals, and their geometric means give two comparisons, each replacing one link. Das, Bäuml and Horodecki obtain privacy-test bounds under joint undistillability and a key-breaking theorem for PPT channel compositions \[[6](#ref-6); [7](#ref-7); [18](#ref-18), supplement §§5 and 8; [19](#ref-19), Thm. S4\].

### A. Three contractions of a repeater branch

Use input-first Choi matrices $J(L)=\sum_{ab}|a\rangle\langle b|\otimes L(|a\rangle\langle b|)=\rho_{CA}$ and $J(N)=\tau_{DB}$. Refine the separable operation into product Kraus operators $A_h\otimes C_h\otimes B_h$, where $C_h$ acts on $CD$. The product effects sum to the identity. A complete adaptive LOCC protocol has such a refinement.

In branch $h$, put $W=(C_h^\dagger C_h)^{\mathsf T}$, $L_0=\mathrm{Ad}_{A_h}\circ L$, $N_0=\mathrm{Ad}_{B_h}\circ N$ and $\mathcal C=L_0\otimes N_0$, where $\mathrm{Ad}_A(X)=AXA^\dagger$. The unnormalized endpoint state is $\omega_h=\mathcal C(W)$. Indeed, the term for $|a\rangle\langle b|\otimes|c\rangle\langle d|$ in the Choi expansion carries the coefficient $\langle bd|C_h^\dagger C_h|ac\rangle$. The full transpose on $CD$ gives the positive matrix $W$ \[[20](#ref-20); [7](#ref-7), Eq. (35)\].

Choose Hermitian majorants $Y_L,Y_R$ satisfying both signs of

$$
Y_L\succeq\pm\rho^\Gamma,\qquad Y_R\succeq\pm\tau^\Gamma. \tag{3}
$$

The state bound uses $Y_L=|\rho^\Gamma|$ and $Y_R=|\tau^\Gamma|$. Let $Q_L,Q_R$ be the completely positive (CP) maps with Choi matrices $Y_L,Y_R$. Compose with the endpoint filters to get $Q_{L,0}$ and $Q_{R,0}$. Set $\mathcal Q=Q_{L,0}\otimes Q_{R,0}$ and $\mathcal S=\mathcal C\circ\mathsf T$, where $\mathsf T$ is full input transpose. Equation (3) makes $Q_{L,0}\pm L_0\circ\mathsf T$ and $Q_{R,0}\pm N_0\circ\mathsf T$ CP. Averaging their tensor products with equal signs gives $\mathcal Q+\mathcal S$. Opposite signs give $\mathcal Q-\mathcal S$.

Let $X_i$ and $Y_j^{\rm key}$ be the endpoint key projectors tensored with shield identities, and put $D_{ij}=X_i\otimes Y_j^{\rm key}$. Define the positive operators on $C$ and $D$ by

$$
E_i=L_0^*(X_i),\quad F_j=N_0^*(Y_j^{\rm key}),\qquad
G_i=Q_{L,0}^*(X_i)^{\mathsf T},\quad H_j=Q_{R,0}^*(Y_j^{\rm key})^{\mathsf T}.
$$

The two comparisons give branch weights

$$
l_{ij}=\operatorname{Tr} W(G_i\otimes F_j),\qquad
r_{ij}=\operatorname{Tr} W(E_i\otimes H_j). \tag{4}
$$

The Choi contraction identifies these weights with the key weights on $Y_L^\Gamma\otimes\tau$ and $\rho\otimes Y_R^\Gamma$, respectively. The comparison inputs can be indefinite. Equation (4) still gives nonnegative weights because $W$ and the tensor factors are positive. Summing the key projectors and then the product Kraus effects gives

$$
\sum_{h,i,j}l_{h,ij}=\operatorname{Tr}Y_L,\qquad
\sum_{h,i,j}r_{h,ij}=\operatorname{Tr}Y_R. \tag{5}
$$

### B. A weighted crossed-coherence inequality

**Lemma.** For every branch and every ordered pair, including $i=j$,

$$
z_{ij}:=\|D_{ii}\omega_h D_{jj}\|_1
\le (l_{ij}r_{ji}l_{ji}r_{ij})^{1/4}. \tag{6}
$$

**Proof.** For a contraction $U$ on the output, put $Z=\mathcal C^*(D_{ii}UD_{jj})$. Compress the positive block with identity diagonals and upper-right entry $U$ by $\operatorname{diag}(D_{ii},D_{jj})$. Applying $\mathcal C^*$ entrywise gives the first of the two positive blocks

$$
\begin{pmatrix}E_i\otimes F_i&Z\\ Z^\dagger&E_j\otimes F_j\end{pmatrix}\succeq0,\qquad
\begin{pmatrix}G_j\otimes H_j&Z\\ Z^\dagger&G_i\otimes H_i\end{pmatrix}\succeq0. \tag{7}
$$

For the second block, apply $(\mathcal Q+\mathcal S)^*/2$ to the compressed output block and $(\mathcal Q-\mathcal S)^*/2$ to its copy with negated off-diagonals. The sum has diagonal map $\mathcal Q^*$ and upper-right entry $Z^{\mathsf T}$ since $\mathcal S^*=\mathsf T\circ\mathcal C^*$. Transpose the entire block matrix and swap its two block indices to put $Z$ back in the upper right.

For positive definite matrices use $P\#Q=P^{1/2}(P^{-1/2}QP^{-1/2})^{1/2}P^{1/2}$. Suppose two positive blocks have diagonals $(P,B)$ and $(Q,D)$ and common upper-right entry $Z$. Schur complements give $Z^\dagger P^{-1}Z\preceq B$ and $Z^\dagger Q^{-1}Z\preceq D$. Start with the positive block whose diagonals are $P^{-1},Q^{-1}$ and whose off-diagonal is $P^{-1}\#Q^{-1}$. Apply a congruence with $\operatorname{diag}(Z,Z)$ and enlarge the diagonals to $B,D$. The new off-diagonal is $X=Z^\dagger(P^{-1}\#Q^{-1})Z\succeq0$.

The Schur complement gives $(B^{-1/2}XB^{-1/2})^2\preceq B^{-1/2}DB^{-1/2}$. Operator monotonicity of the square root then gives $X\preceq B\#D$. Use $P^{-1}\#Q^{-1}=(P\#Q)^{-1}$, which follows from the positive solution of $XP^{-1}X=Q$. A final Schur complement proves positivity of the block with diagonals $(P\#Q,B\#D)$ and entry $Z$ \[[21](#ref-21)\].

Tensor factorization of the geometric mean gives

$$
(E_i\otimes F_i)\#(G_j\otimes H_j)
=(E_i\# G_j)\otimes(F_i\# H_j)
=(E_i\otimes H_j)\#(G_j\otimes F_i).
$$

The other diagonal exchanges $i$ and $j$. For singular factors, add $\varepsilon I$ to each local diagonal factor in (7) and take $\varepsilon\downarrow0$ in the scalar bound. Apply the positive functional $\operatorname{Tr}(W\,\cdot)$ to the block with diagonals $P,Q$ and off-diagonal $P\#Q$ to obtain $\operatorname{Tr}W(P\#Q)\le\sqrt{\operatorname{Tr}(WP)\operatorname{Tr}(WQ)}$. Applying the same functional to the interpolated block gives

$$
|\operatorname{Tr}WZ|^2\le \sqrt{r_{ij}l_{ji}}\sqrt{r_{ji}l_{ij}}.
$$

The supremum over $U$ is $z_{ij}^2$ by trace-norm duality.

### C. Summation, sharpness and a two-way rate

The twisted test gives $Mt\le\sum_{h,i,j}z_{h,ij}$ by the triangle inequality. For each branch, (6) and the arithmetic–geometric mean inequality give

$$
z_{ij}\le\sqrt{\frac{l_{ij}+l_{ji}}2\,\frac{r_{ij}+r_{ji}}2}.
$$

Cauchy–Schwarz over branches and ordered pairs bounds $Mt$ by the square root of the product of the two sums in (5). The absolute-value majorants in (3) give (1). On a subset of branches, both comparison sums are bounded by their complete totals. For PPT inputs the comparison operators are the original states, so each restricted sum equals the probability of that event. Dividing by this probability gives the conditional bound $1/M$, also for a separable suboperation considered on its own. A product input with a fixed matching key attains $1/M$ for the untwisted test.

The target passes its test with probability one, so data processing gives the fidelity and trace-distance bounds. Multiplicativity of the trace norm on tensor products gives (2) and its exponent. For sharpness, two rank-$q$ maximally entangled links have partial-transpose norms $q$. Swapping prepares a rank-$q$ maximally entangled output and attains (1) at $M=q$.

#### SWAP private bits

Let $S$ exchange two $d$-dimensional shields. In the matched key basis $00,11$, the SWAP private bit has matrix

$$
\gamma_d=\frac1{2d^2}\begin{pmatrix}I&S\\S&I\end{pmatrix},
$$

and vanishes on the mismatched sector. It has one bit of direct key. Its partial transpose retains diagonal blocks of total trace one on the matched sector and moves the off-diagonal to the mismatched sector, where it equals $S^\Gamma/(2d^2)=\Phi_d/(2d)$. Here $\Phi_d$ is the normalized maximally entangled projector. The resulting trace norm is $1+1/d$ \[[5](#ref-5), Ex. 33 and Corollary 34\].

**Corollary (unrestricted two-way scaling).** For every $d\ge2$,

$$
\frac1d\le K_{A\leftrightarrow C\leftrightarrow B}(\gamma_d,\gamma_d)
\le \log_2(1+1/d)\le\frac{1}{d\ln 2}. \tag{8}
$$

On each link, measure both shields in the same local basis and compare the outcomes publicly. Each matching outcome $aa$ has probability $1/d^2$ and leaves a Bell pair because $\langle aa|S|aa\rangle=1$. Store the successes on the two hops separately. With probability tending to one, each stock contains at least $\lfloor n(1/d-\epsilon)\rfloor$ pairs for fixed $0<\epsilon<1/d$. Pair the stocks and swap across rounds, with a dummy output on shortfall. Taking $\epsilon\downarrow0$ gives the lower bound. Equation (2) gives the upper bound and hence the scaling $\Theta(1/d)$ for two-way repetition.

For $d=16$, (8) gives an interval from $0.0625$ to approximately $0.087463$ bits per link pair. At $M\ge2^{0.1n}$ the acceptance is at most $2^{-n(0.1-\log_2(17/16))}$. The earlier one-way upper bound is $2\log_2(17/16)$ bits per link pair \[[5](#ref-5), Corollary 34\].

#### An exact capacity with unrestricted PPT side resources

**Corollary (balanced pure links).** At block length $n$ supply

$$
\big(\psi_{CA}^{\otimes n}\otimes\sigma_n\big)
\otimes\big(\varphi_{DB}^{\otimes n}\otimes\eta_n\big),
$$

where $\psi,\varphi$ are pure, and $\sigma_n,\eta_n$ are consumable PPT states of arbitrary finite dimensions. Write $h_L,h_R$ for the two entropies of entanglement. The rate $(h_L+h_R)/2$ is an exponential strong-converse threshold. When $h_L=h_R=h$, the ordinary and strong-converse capacities both equal $h$.

**Proof.** Fix $\epsilon>0$. On the left, keep Schmidt strings $x$ with $-\log p_x\le n(h_L+\epsilon)$ and renormalize. There are at most $2^{n(h_L+\epsilon)}$ such strings. Concentration of $-\log p_a$ on its finite support gives exponentially small discarded mass. Its square root bounds the half trace distance to the truncation. Truncate the right link at $n(h_R+\epsilon)$ in the same way. The total error is bounded by the sum of the two truncation errors, uniformly in the auxiliary states.

A pure state of Schmidt rank $r$ with coefficients $\sqrt{q_i}$ has partial-transpose eigenvalues $q_i$ and pairs $\pm\sqrt{q_iq_j}$. Its partial-transpose norm is $(\sum_i\sqrt{q_i})^2\le r$. Each auxiliary PPT factor has norm one after partial transpose. Applying (1) to the truncations and restoring the trace-distance errors gives, for some $c_\epsilon>0$,

$$
t_n\le M_n^{-1}2^{n((h_L+h_R)/2+\epsilon)}+O(2^{-c_\epsilon n}). \tag{9}
$$

Choose $\epsilon$ smaller than the rate gap to get the exponential converse. Separate concentration and swapping achieve rates up to $\min(h_L,h_R)$ in the limit. This meets the converse when the entropies agree \[[10](#ref-10)\].

For equal rank-$q$ maximally entangled links, the largest test acceptance is exactly $\min\{1,q^n/M\}$, even with the auxiliary states. After swapping, embed the rank-$q^n$ state into the $M$ key symbols when $M\ge q^n$. Its squared overlap with the rank-$M$ maximally entangled vector is $q^n/M$. For $M<q^n$, one party uses the rank-$M$ coordinate projections as Kraus operators, each divided by $\sqrt{\binom{q^n-1}{M-1}}$. Announcing the subset and relabeling prepares the desired rank-$M$ state on every outcome. Equation (1) gives the matching bound.

### D. Security against the center and Eve

For the classical secrecy criterion, dilate the endpoint operations and keep their private environments in the shields. Delay the reading of the final key registers. Put the relay's registers and environments, the input purification and a copy of the public transcript in the adversary system $E$. Keep a transcript copy in an endpoint shield as well. In a purification formed by summing over transcript branches, the copy in $E$ makes the endpoint marginal a mixture that the original LOCC can produce with enlarged shields. The copy in the shield keeps the transcript classical in the key-and-adversary state. The same construction puts all relay systems in $E$ for a network protocol \[[14](#ref-14)\].

Write the pre-readout purification as $\sum_{ij}|ij\rangle|v_{ij}\rangle_{S_A S_B E}$, and put $H_i=\operatorname{Tr}_{S_AS_B}|v_{ii}\rangle\langle v_{ii}|$. Its measured key has root fidelity $M^{-1/2}\sum_i f(H_i,\zeta)$ to an ideal classical key with adversary state $\zeta$, where $f(H,J)=\|\sqrt H\sqrt J\|_1$. Enlarge the shield if needed and choose a purification $z$ of $\zeta$. By Uhlmann's theorem, shield unitaries $V_i$ can be chosen so that $\langle z|(V_i\otimes I_E)|v_{ii}\rangle=f(H_i,\zeta)$. Cauchy–Schwarz then bounds the squared fidelity by

$$
\frac{1}{M}\left\|\sum_i(V_i\otimes I_E)|v_{ii}\rangle\right\|^2.
$$

This is the acceptance of the privacy test with $U_i=V_i^\dagger$, so (1) and the network converse apply to classical key as well. Exponentially vanishing fidelity implies that the trace distance from ideal key tends to one.

### E. A relative-entropy refinement

For a link state $\rho$ define

$$
B(\rho)=\inf_{\xi\ {\rm state}}\left[D(\rho\Vert\xi)+\tfrac12 E_N(\xi)\right],
\qquad B^\infty(\rho)=\lim_{k\to\infty}\frac{B(\rho^{\otimes k})}{k}.
$$

Here $D$ is quantum relative entropy and the infimum is over normalized states. Product comparisons give subadditivity, so the limit equals the infimum over block sizes. Taking $\xi=\rho$ gives $B^\infty\le E_N/2$. Restricting to PPT comparisons gives $B^\infty\le E_{\rm PPT}^\infty$, the regularized relative entropy to normalized PPT states.

**Theorem 2.** For arbitrary independent i.i.d. links, every rate strictly above $B^\infty(\rho)+B^\infty(\tau)$ has exponentially vanishing privacy-test acceptance and squared fidelity under completed separable repeater protocols.

**Proof.** Run the protocol and test on full-rank comparison states $\xi_n,\zeta_n$ on the two blocks. Equation (1) bounds the comparison acceptance by $b_n\le 2^{(E_N(\xi_n)+E_N(\zeta_n))/2}/M_n$. For actual acceptance $t_n>0$ we have $b_n>0$. Apply data processing for the sandwiched Rényi divergence at $\alpha>1$, keep the acceptance term of the binary divergence and use additivity across the two links. This gives

$$
\frac{\alpha}{\alpha-1}\log t_n\le
\widetilde D_\alpha(\rho^{\otimes n}\Vert\xi_n)+
\widetilde D_\alpha(\tau^{\otimes n}\Vert\zeta_n)
+\tfrac12(E_N(\xi_n)+E_N(\zeta_n))-\log M_n .
$$

Choose $R$ between the threshold and $\liminf_n(\log M_n)/n$. At a common fixed block size $k$, choose comparison states with combined objective below $kR$. Mixing in a small maximally mixed component gives full rank and preserves the strict gap. Choose $\alpha>1$ close enough to one that the combined Rényi objective is at most $k(R-\delta)$ for some $\delta>0$. For $n=jk+r$, use $j$ copies of the comparison blocks and a maximally mixed remainder of length $0\le r<k$. The right side is at most $-n\delta+O(1)$. Taking the binary event to be success and passing gives the same bound on that joint probability \[[22](#ref-22), [23](#ref-23), [15](#ref-15)\].

### F. Adaptive channel links

For a memoryless channel $\mathcal N:S\to T$ let $J^\circ=(\mathrm{id}\otimes\mathcal N)(\Phi_d)$ be its normalized Choi state, with $d=\dim S$. Use $\Gamma$ on the center leg, whether that leg is an input or an output. Define

$$
\nu(\mathcal N)=\min\{\lambda:\ Y\succeq\pm(J^\circ)^\Gamma,\quad
\operatorname{Tr}_T Y=\lambda I_S/d\}.
$$

This is the diamond norm of the channel with transposition on the center leg. In the dual semidefinite program for this Hermiticity-preserving map, average the two diagonal variables to obtain $Y\succeq\pm(J^\circ)^\Gamma$ in normalized Choi form. Add the partial-trace slack tensored with an output density operator to obtain the marginal equality. A full transpose exchanges the two orientations and preserves feasibility. Thus $\nu\ge1$, with equality for a PPT channel \[[24](#ref-24), §3.2\].

**Corollary 3.** Consider a finite adaptive two-way LOCC protocol starting with product laboratories conditional on public randomness. Calls from a finite menu can go in either direction on either link. On each completed path, suppose that the product of the $\nu$ factors for left calls is at most $v_L$ and the product for right calls is at most $v_R$. Then

$$
\Pr[\text{success and pass}]\le \frac{\sqrt{v_Lv_R}}{M}. \tag{10}
$$

For $n$ uses of each fixed channel, the exponential strong-converse threshold is $(\log\nu_L+\log\nu_R)/2$. When all calls are PPT, acceptance conditioned on any positive-probability success is at most $1/M$.

**Proof.** Fix a complete history. Replace each call by a fresh Choi state and a local Bell projection between the input and the reference half of that state. For input $\omega_{RS}$ the unnormalized output is

$$
\langle\Phi|_{SS'}(\omega_{RS}\otimes J^\circ_{S'T})|\Phi\rangle_{SS'}
=d^{-2}(\mathrm{id}_R\otimes\mathcal N)(\omega).
$$

The matrix-unit identity also holds for indefinite Choi matrices. To recover the actual protocol, divide each leaf's output and weights by the product of its own $d^{-2}$ factors. Equation (6) is homogeneous under this rescaling. The history fixes the Choi inputs and all product Kraus operations, including the local ancillas and discards.

Use the tensor product of the channel optimizers for each link in (3). The sign inequalities tensorize by the expansion in Appendix A. Replace the left calls by linear maps with normalized Choi matrices $Y^\Gamma/\nu$. Each map preserves trace by the marginal constraint, including when the center leg is the input. By the Bell contraction identity, the scalar weight of each comparison leaf is the sum of its rescaled $l$ weights divided by the product of its left $\nu$ factors. It is nonnegative by (4).

The normalized weights sum to one over the comparison tree. At an instrument the child traces sum to the parent trace, and at a comparison call trace is preserved on all matrices, including with a reference. These identities hold separately at each history, even for intermediate operators that are indefinite. By nonnegativity at the leaves, the rescaled $l$ sum on successful histories is at most $v_L$. Replacing the right calls gives the bound $v_R$ for the $r$ sum. The summation in Appendix C now gives (10). For PPT calls take $Y=(J^\circ)^\Gamma$. Both comparison trees then coincide with the actual protocol, so both restricted sums are the success probability.

#### An explicit separation at fixed dimension

The Fourier states of Christandl and Müller-Hermes are the Choi states of PPT channels $T_d:M_{2d}\to M_{2d}$. With $p(d)=1/(\sqrt d+1)$, their Theorem VI.1 gives

$$
\mathcal P_{\leftrightarrow}(T_d)\ge1-h_2(p(d)),\qquad \mathcal P_{A\leftrightarrow C\leftrightarrow B}(T_d,T_d)\le\log_2(1+p(d)).
$$

For each finite $d\ge2$, the direct lower bound is positive and Corollary 3 gives $\mathcal P_{A\leftrightarrow C\leftrightarrow B}(T_d,T_d)=0$. The direct lower bound tends to one bit per use as $d$ grows \[[13](#ref-13), Eq. (30) and Thm. VI.1\].

#### Network cuts

If two terminal laboratories share no direct resource and every link from them to the middle laboratory supplies independent PPT states, grouping those links gives one PPT input on each side. Internal resources are local to their laboratory. Theorem 1 gives zero capacity against the middle laboratory, in particular for nonadjacent terminals of an all-PPT independent-link network. Corollary 3 gives the channel version when each use between an endpoint laboratory and the middle has a PPT Choi state.

<a id="7-a-universal-bound-at-zero-distillable-key"></a>

### G. A universal bound at zero distillable key

Write $K_D$ for two-way distillable key against a purifying adversary. For key projectors $P_{ij}$, let $p_{ij}=\operatorname{Tr}(\rho P_{ij})$ and let $X_{ij}$ be the shield block between key values $(i,i)$ and $(j,j)$.

Gao's finite-block filter theorem gives the following bound. We use the form for key projectors in the one-way repeater application below. Earlier work gives the same test constant for a class of certified states \[[18](#ref-18); [25](#ref-25), Thm. 1.1\].

**Theorem 4 (Gao, specialized form).** If $K_D(\rho)=0$, every $M$-symbol privacy test accepts $\rho$ with probability at most $b_M=(1+\sqrt M)/(2M)$. For every pair of different key symbols,

$$
\|X_{ij}\|_1^4\le p_{ii}p_{jj}p_{ij}p_{ji}.
$$

**Proof.** Label the pair $0,1$ and put $d=\sqrt{p_{00}p_{11}}$, $h=\sqrt{p_{01}p_{10}}$ and $K=\|X_{01}\|_1$. Suppose first that all four populations are positive. After projecting onto the two symbols, apply diagonal local filters with squared amplitudes $a_0,a_1$ and $b_0,b_1$. Choose $a_0a_1=b_0b_1=1$ and

$$
\frac{a_0}{a_1}=\sqrt{\frac{p_{11}p_{10}}{p_{00}p_{01}}},\qquad
\frac{b_0}{b_1}=\sqrt{\frac{p_{11}p_{01}}{p_{00}p_{10}}}.
$$

Rescale the two filters to contractions. Up to a common factor, the successful branch then has populations $d,h,h,d$ and matched coherence of norm $K$. The branch has positive probability and zero distillable key. A positive rate on this branch would give a positive rate on $\rho$ by independent repetitions of the filter.

Measure the balanced key registers and keep the shields private. Alice's bit is uniform and independent of the error bit. The error probability is $\epsilon=h/(d+h)$. For the two matching outcomes, the trace norm of the cross block obtained by tracing out Eve equals the root fidelity of the subnormalized Eve states by Uhlmann's theorem. The matching outcomes have equal weight, so the normalized root fidelity is $f=K/d$.

For repetition-code advantage distillation, Alice masks $k$ independent bits with a single repeated uniform bit and sends the masked string. Bob accepts if the XOR of this string with his own is constant, and uses the constant as his estimate. Acceptance means the block has either zero or $k$ errors. The latter has conditional probability $\delta_k=t^k/(1+t^k)$, where $t=\epsilon/(1-\epsilon)$. Given the public mask and zero errors, the bit remains uniform. Eve's two product states then have root fidelity $f^k$. Purify them with overlap $f^k$ to lower-bound the conditional entropy of the bit by $1-h_2((1-f^k)/2)$. Giving Eve the zero-error flag can only lower the conditional entropy, and the all-errors branch contributes a nonnegative entropy. With the mask and acceptance flag public, the one-way key rate per accepted block is at least

$$
(1-\delta_k)\big[1-h_2((1-f^k)/2)\big]-h_2(\delta_k).
$$

The bracket is at least $f^{2k}/(2\ln 2)$ by the binary Pinsker inequality. If $0<t<f^2\le1$, the subtraction is $h_2(\delta_k)=O(k t^k)$. Fix $k$ large enough to give a positive rate on accepted blocks. The acceptance probability $(1-\epsilon)^k+\epsilon^k$ is then a fixed positive number, so repetition gives positive key per input \[[26](#ref-26), Thm. 1; [27](#ref-27); [28](#ref-28)\].

A violation $K^2>dh$ gives $f^2>t$. Positivity of the matched blocks gives $K\le d$, hence $f\le1$. The positive rate would contradict zero key on the filtered state. If any population vanishes, mix in a full-rank product state by LOCC and take its weight to zero. The populations and block norm are continuous.

For a privacy test of size $M\ge2$, put $s=\sum_i p_{ii}$. The triangle inequality gives $M\operatorname{Tr}(\Pi\rho)\le s+\sum_{i\ne j}\|X_{ij}\|_1$. By Cauchy–Schwarz and the pair inequality, the off-diagonal sum is at most $\sqrt{(M-1)s(1-s)}$. The two factors before taking the square root are bounded using $\sum_{i\ne j}\sqrt{p_{ii}p_{jj}}\le(M-1)s$ and $\sum_{i\ne j}\sqrt{p_{ij}p_{ji}}\le1-s$. Maximizing over $s$ gives

$$
\operatorname{tr}(\Pi\rho)\le b_M:=\frac{1+\sqrt M}{2M}.
$$

Since the target passes with probability one, $F(\rho,\gamma)\le b_M$ and

$$
\|\rho-\gamma\|_1\ge 2(1-b_M)=2-M^{-1/2}-M^{-1}.
$$

The bound surpasses the $1-1/M$ distance asked for by Horodecki, Ćwikliński, Rutkowski and Studziński in 2016 and tends to the maximum trace norm $2$ uniformly in the shields. Their 2018 lower bound tends to $1/6$ \[[29](#ref-29), 2016 version, Eq. (60); [29](#ref-29), 2018 version, Thm. 6\].

If $K_D(\rho)=0$, every positive-probability LOCC output of a fixed $n$-copy block has zero key by the same repetition argument. The bound $b_{M_n}$ therefore holds conditionally at every $n$, including for rare success events. A product Kraus branch can be realized by local filters after rescaling, so averaging test acceptance over branches also gives the bound for a separable operation. If $\liminf_n n^{-1}\log_2 M_n\ge R>0$, the squared fidelity is at most $2^{-nR/2+o(n)}$. Appendix D transfers this exponent to classical key under LOCC.

For a finite-dimensional memoryless channel of zero two-way assisted secret-key capacity, a positive-key output on any finite heralded block would give positive channel capacity by independent repetitions. Every such output of positive probability therefore obeys Theorem 4.

#### Consequence for the original one-way problem

Take key-correlated links $\rho,\tau$ supported on matched key values and write hats for dephasing in that key basis. Suppose $K_D(\widehat\rho)=0$ or $K_D(\widehat\tau)=0$, as when at least one link is an irreducible private state. Charlie sends messages to the endpoints and receives none. Alice and Bob may communicate in both directions. For $\Omega=\rho\otimes\tau$ across $CD:AB$, the one-way repeater rate obeys

$$
K_{\rm rep}^{\to}(\rho,\tau)\le 2 E_D^{CD\to AB}(\Omega). \tag{11}
$$

Let $\mathcal M$ measure Charlie's block, retain $AB$ and broadcast the outcome. Endpoint operations can be deferred until after this measurement. Applied to the joint matched key, Theorem 21 of Christandl and Ferrara gives the one-way entanglement bound

$$
n E_D^{CD\to AB}(\Omega)
\ge D\!\left(\mathcal M(\Omega^{\otimes n})\middle\Vert
             \mathcal M(\widehat\Omega^{\otimes n})\right).
$$

Here $\widehat\Omega=\widehat\rho\otimes\widehat\tau$. For a zero-key left attacked link, the right input is local across $A:CDB$. The protocol and discard are LOCC across that cut, so the attacked output has zero key across $A:B$. For a zero-key right attacked link, use the cut $ACD:B$ \[[5](#ref-5), Eq. (F6); [29](#ref-29), 2016 version, Obs. 3\].

Apply the same endpoint protocol and privacy test to both outputs. The true acceptance is $t_n$ and the attacked acceptance is at most $b_{M_n}\le M_n^{-1/2}$ by Theorem 4. Binary relative entropy gives $n E_D^{CD\to AB}(\Omega)\ge(t_n/2)\log M_n-h_2(t_n)$. Letting $t_n\to1$ proves (11). Under the zero-key hypothesis this gives a bound with coefficient two and no attacked-state entanglement term. If one attacked link has the $1/M$ bound after LOCC on every tensor power, the coefficient improves to one. This includes separable attacked links and Gao's certified class \[[17](#ref-17), Eq. (63); [29](#ref-29)\].

For the supremum $a_M$ over zero-key states, arbitrary finite shields and privacy tests, the bounds are $1/M\le a_M\le(1+\sqrt M)/(2M)$. A product state with matching key values attains the lower bound. A fixed-basis relaxation attains the upper expression but contains states with a distillable projection onto two key symbols. The sharp exponent for general zero-key states remains open \[[25](#ref-25)\].

## Reproducibility and use of AI

The repository contains 25 Lean lemmas for parts of the proof, matrix diagnostics, and 47,056 checks of the graph reduction. [Verification scope and reproduction](verification/README.md) · [Research record](RESEARCH_LOG.md)

OpenAI Codex assisted with the literature search, construction of candidates, derivation and drafting of proofs, generation of the verification programs and figures, and execution of the checks. The author takes responsibility for the accuracy and integrity of the manuscript, including material prepared with AI assistance.

## References

<a id="ref-1"></a>**[1]** L. R. Ford Jr. and D. R. Fulkerson, Maximal flow through a network, [Canad. J. Math. **8**, 399–404 (1956)](https://doi.org/10.4153/CJM-1956-045-5).

<a id="ref-2"></a>**[2]** S. Pirandola, Capacities of repeater-assisted quantum communications, [arXiv:1601.00966](https://arxiv.org/abs/1601.00966) (2016).

<a id="ref-3"></a>**[3]** K. Horodecki, M. Horodecki, P. Horodecki, and J. Oppenheim, Secure key from bound entanglement, [Phys. Rev. Lett. **94**, 160502 (2005)](https://doi.org/10.1103/PhysRevLett.94.160502).

<a id="ref-4"></a>**[4]** S. Bäuml, M. Christandl, K. Horodecki, and A. Winter, Limitations on quantum key repeaters, [Nat. Commun. **6**, 6908 (2015)](https://doi.org/10.1038/ncomms7908).

<a id="ref-5"></a>**[5]** M. Christandl and R. Ferrara, Private states, quantum data hiding, and the swapping of perfect secrecy, [Phys. Rev. Lett. **119**, 220506 (2017)](https://doi.org/10.1103/PhysRevLett.119.220506). Appendix numbering follows [arXiv:1609.04696v3](https://arxiv.org/abs/1609.04696v3).

<a id="ref-6"></a>**[6]** Z. He, Arbitrarily large link key, zero repeater key: two PPT barriers in quantum networks, [Zenodo (2026)](https://doi.org/10.5281/zenodo.23200366).

<a id="ref-7"></a>**[7]** V. Blakaj, T. Theurer, and K. Horodecki, Secret key cannot be repeated through jointly undistillable states, [arXiv:2611.37916](https://arxiv.org/abs/2611.37916) (2026).

<a id="ref-8"></a>**[8]** J.-C. Picard and M. Queyranne, On the structure of all minimum cuts in a network and applications, in *Combinatorial Optimization II*, [Math. Program. Stud. **13**, 8–16 (1980)](https://doi.org/10.1007/BFb0120902).

<a id="ref-9"></a>**[9]** C. H. Bennett, G. Brassard, C. Crépeau, R. Jozsa, A. Peres, and W. K. Wootters, Teleporting an unknown quantum state via dual classical and Einstein-Podolsky-Rosen channels, [Phys. Rev. Lett. **70**, 1895–1899 (1993)](https://doi.org/10.1103/PhysRevLett.70.1895).

<a id="ref-10"></a>**[10]** C. H. Bennett, H. J. Bernstein, S. Popescu, and B. Schumacher, Concentrating partial entanglement by local operations, [Phys. Rev. A **53**, 2046–2052 (1996)](https://doi.org/10.1103/PhysRevA.53.2046).

<a id="ref-11"></a>**[11]** C. H. Bennett, D. P. DiVincenzo, and J. A. Smolin, Capacities of quantum erasure channels, [Phys. Rev. Lett. **78**, 3217–3220 (1997)](https://doi.org/10.1103/PhysRevLett.78.3217).

<a id="ref-12"></a>**[12]** S. Pirandola, R. Laurenza, C. Ottaviani, and L. Banchi, Fundamental limits of repeaterless quantum communications, [Nat. Commun. **8**, 15043 (2017)](https://doi.org/10.1038/ncomms15043).

<a id="ref-13"></a>**[13]** M. Christandl and A. Müller-Hermes, Relative entropy bounds on quantum, private and repeater capacities, [Commun. Math. Phys. **353**, 821–852 (2017)](https://doi.org/10.1007/s00220-017-2885-y). See also [arXiv:1604.03448v2](https://arxiv.org/abs/1604.03448v2).

<a id="ref-14"></a>**[14]** K. Horodecki, M. Horodecki, P. Horodecki, and J. Oppenheim, General paradigm for distilling classical key from quantum states, [IEEE Trans. Inf. Theory **55**, 1898–1929 (2009)](https://doi.org/10.1109/TIT.2008.2009798).

<a id="ref-15"></a>**[15]** M. M. Wilde, M. Tomamichel, and M. Berta, Converse bounds for private communication over quantum channels, [IEEE Trans. Inf. Theory **63**, 1792–1817 (2017)](https://doi.org/10.1109/TIT.2017.2648825).

<a id="ref-16"></a>**[16]** G. Vidal and R. F. Werner, Computable measure of entanglement, [Phys. Rev. A **65**, 032314 (2002)](https://doi.org/10.1103/PhysRevA.65.032314).

<a id="ref-17"></a>**[17]** L. Sikorski, Ł. Pawela, and K. Horodecki, Limitations on quantum key repeaters for all key correlated states, [arXiv:2206.00993v4](https://arxiv.org/abs/2206.00993v4) (2026).

<a id="ref-18"></a>**[18]** L. Y. Gao, NPT entanglement with zero distillable secret key: Exact Werner certificates and a shield-independent converse, [Zenodo (2026)](https://doi.org/10.5281/zenodo.24663540).

<a id="ref-19"></a>**[19]** S. Das, S. Bäuml, and K. Horodecki, The composition of any two PPT channels is key breaking, [arXiv:2612.02372v1](https://arxiv.org/abs/2612.02372v1) (2026).

<a id="ref-20"></a>**[20]** M. Christandl, A. Müller-Hermes, and M. M. Wolf, When do composed maps become entanglement breaking?, [Ann. Henri Poincaré **20**, 2295–2322 (2019)](https://doi.org/10.1007/s00023-019-00774-7).

<a id="ref-21"></a>**[21]** M. Alakhrass, Singular value inequalities related to PPT blocks, [Appl. Math. Inf. Sci. **20**, 133–137 (2026)](https://www.naturalspublishing.com/files/published/58a3397bl15v1o.pdf).

<a id="ref-22"></a>**[22]** R. L. Frank and E. H. Lieb, Monotonicity of a relative Rényi entropy, [J. Math. Phys. **54**, 122201 (2013)](https://doi.org/10.1063/1.4838835).

<a id="ref-23"></a>**[23]** M. Müller-Lennert, F. Dupuis, O. Szehr, S. Fehr, and M. Tomamichel, On quantum Rényi entropies: a new generalization and some properties, [J. Math. Phys. **54**, 122203 (2013)](https://doi.org/10.1063/1.4838856).

<a id="ref-24"></a>**[24]** J. Watrous, Simpler semidefinite programs for completely bounded norms, [Chicago J. Theor. Comput. Sci. **2013**, 8 (2013)](https://cs.uwaterloo.ca/~watrous/Papers/SimplerSDPforCBnorm.pdf). See also [arXiv:1207.5726v2](https://arxiv.org/abs/1207.5726v2).

<a id="ref-25"></a>**[25]** V. Blakaj, K. Horodecki, S. Poszwa, T. Theurer, and M. Winczewski, NPT states with zero distillable secret key, [arXiv:2611.37775](https://arxiv.org/abs/2611.37775) (2026).

<a id="ref-26"></a>**[26]** E. Y.-Z. Tan, C. C.-W. Lim, and R. Renner, Advantage distillation for device-independent quantum key distribution, [Phys. Rev. Lett. **124**, 020502 (2020)](https://doi.org/10.1103/PhysRevLett.124.020502).

<a id="ref-27"></a>**[27]** I. Devetak and A. Winter, Distillation of secret key and entanglement from quantum states, [Proc. R. Soc. A **461**, 207–235 (2005)](https://doi.org/10.1098/rspa.2004.1372).

<a id="ref-28"></a>**[28]** A. Stasiuk, N. Lütkenhaus, and E. Y.-Z. Tan, Quantum Chernoff divergence in advantage distillation for quantum key distribution and device-independent quantum key distribution, [Phys. Rev. A **111**, 022631 (2025)](https://doi.org/10.1103/PhysRevA.111.022631).

<a id="ref-29"></a>**[29]** K. Horodecki, P. Ćwikliński, A. Rutkowski, and M. Studziński, On distilling secure key from reducible private states and (non)existence of entangled key-undistillable states, [New J. Phys. **20**, 083021 (2018)](https://doi.org/10.1088/1367-2630/aad75a). For Eq. (60) and Observation 3 see the [2016 preprint](https://arxiv.org/abs/1612.08938v1).
