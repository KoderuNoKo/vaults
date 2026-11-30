


## Probability



### Disjoint and Independence events
$$
P[A \cup B] = P[A \text{ or } B] = P[A] + P[B] - P[A \cap B]
$$
For disjoint events A, B

$$P[A \cap B] = \emptyset$$
$$
P[A \cup B] = P[A \text{ or } B] = P[A] + P[B]
$$
![[Pasted image 20241221125525.png]]
![[Pasted image 20241221130110.png]]
![[Pasted image 20241221130202.png]]



### Conditional Probability
Bayes I
![[Pasted image 20241221130631.png]]

$$
p(B) = p(B|A).p(A) + p(B|\bar A).p(\bar A)
$$
Bayes II
![[Pasted image 20241221130657.png]]



### Random variable
Expected value
![[Pasted image 20241221131657.png]]

Variance
![[Pasted image 20241221131724.png]]

Standard deviation
![[Pasted image 20241221131743.png]]

#### Bernoulli
- Probability of success: $p$
- Probability of failure: $(1-p)$
![[Pasted image 20241221131908.png]]

#### Geometric
- Probability of success: $p$
- Number of trials until first success: $X$
![[Pasted image 20241221133718.png]]

#### Binomial
- Number of trials: $n$
- Prob of success: $p$
- Num of successes in n trials: $X$
![[Pasted image 20241221133929.png]]



---
## Graph
- **Connectivity:** mixnimum number of vertices/edges that needed to be removed to disconnect a graph
	- vertex connectivity: $\kappa(G)$ 
	- edge connectivity: $\lambda(G)$ 
	- Chromatic number: $\chi(G)$ 
	- ![[Pasted image 20241121124628.png]]
##### Planar Graph
With G is a **connected planar simple graph** ($v \geq 3$)
- $$e \leq 3v - 6$$ 
- $$e \leq 2v - 4 \text{ (if G has no circuit of length) 3}$$


##### Handshaking theorem
- For an undirected graph of m edges

$$
\sum_{v \in V}deg(v) = 2m 
$$

- *An undirected graph has an even number of odd degree vertices*

- For a directed graph G(V, E)
![[Pasted image 20241114090902.png]]


##### Decomposition of disconnected graph
![[Pasted image 20241221140422.png]]
- $n = |V|$ number of vertices 
- $m = |E|$ number of edges
- $p$ number of connected components

For a simple graph
$$
E \geq \frac{min\{deg\}.V}{2}
$$

### Graph invariants
- Graph properties that are preserved by **isomorphism**
	- Number of vertices
	- Number of edges
	- Number of connected components, simple circuits
	- Degrees of vertices: vertex v of degree d in G1 must correspond to a vertex f(v) of degree d in G2
	- Connectivity: minimum number of vertices or edges that need to be removed to disconnect the graph
	- Chromatic number: The minimum number of colors needed to color the vertices such that no two adjacent vertices share the same color.
	- Diameter: The greatest distance between any two vertices in the graph.
	- Radius: The minimum eccentricity of any vertex in the graph (eccentricity is the greatest distance from a vertex to any other vertex).
	- Euler characteristic: For planar graphs, this is V − E + F (where F is the number of faces).
	- Clique number: The size of the largest complete subgraph (clique) in the graph.
	- Girth: The length of the shortest cycle (if any) in the graph.
	- Circuit: the existence of a simple circuit of a particular length


### Euler paths and circuits
In a connected multigraph
- There is Euler circuit <-> *No odd degree nodes*
- There is Euler path <-> *There are 2 or no odd degree nodes*


### Hamilton paths and circuits
![[Pasted image 20241221142841.png]]
![[Pasted image 20241221143046.png]]


- For a complete graph **$K_n$** 
$$\text{Number of Hamilton circuit} = \frac{(n-1)!}{2}$$
$$\text{Number of Hamilton path} = n!$$



---
## Tree


#### Properties
- A tree with $n$ vertices has $n - 1$ edges
- In a **full m-ary tree**
	- $n$ vertices <-> $(n-1)/m$ internal vertices <-> $[(m−1)n+1]/m$ leaves
	- $i$ internal vertices <-> $n=mi+1$ <-> $(m−1)i+1$
	- $l$ leaves <-> $n=(ml−1)/(m−1)$ vertices <-> $(l−1)/(m−1)$ internal vertices
	
	- Height $h$ <-> $max(l) = m^h$  
		- $h \geq \lceil log_{m}l \rceil$ ($=$ if tree is _full and balanced_)

For every integer $n > 0$, number of trees on n labeled vertices is $n^{n-2}$  

