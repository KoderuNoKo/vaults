

---
## Graphs


- **Simple graph:** A graph in which each edge connects two different vertices and where no two edges connect the same pair of vertices.
	- In a simple graph, each edge is associated to an unordered pair of vertices
	- No other edge is associated to this same edge. 
	- Consequently, when there is an edge of a simple graph associated to `{u,v}`, we can also say, without possible confusion, that `{u,v}` is an edge of the graph.
	  
	- **Regular graph:** simple graph with all edges are of equal degree


- **Multigraphs:** Graphs that may have multiple edges connecting the same vertices.

- **Loops:** Edges that connect a vertex to itself
- **Pseudographs:** multiple loops can appear on one vertex


- **Simple directed graph:** When a directed graph has no loops and has no multiple directed edges. 
- Because a simple directed graph has at most one edge associated to each _ordered pair_ of vertices `(u,v)`, we call `(u,v)` an edge if there is an edge associated to it in the graph.


- **Directed multigraphs:** Directed graphs that may have **multiple directed edges** from a vertex to a second (possibly the same) vertex.
	- When there are m directed edges, each associated to an ordered pair of vertices `(u,v)`, we say that `(u,v)` is an edge of **multiplicity** m.


![[Pasted image 20241107081439.png]]



---
## Graph Models


### Social networks


- Vertices: individuals or organizations.
- Edges: relationships between individuals or organizations.


- Acquaintanceship and Friendship Graphs
	- An undirected edge is used to connect two people when these people know each other
	- No multiple edges and usually no loops are used (except when we count self-knowledge).

- Influence Graph
	- There is a directed edge from vertex a to vertex b when the person represented by vertex a can influence the person represented by vertex b.
	- Does not contain loops and it does not contain multiple directed edges.

- Collaboration Graphs
	- Simple graph (undirected and there are no multiple edges or loops)
	- Hollywood graph


### Communication networks


- Vertices: devices 
- Edges: particular type of communications links of interest.


- Call Graphs
	- Directed multigraph
		- Vertex: telephone num
		- Directed edge: telephone call (direction in which the call is made matters)
		- Multiple directed edge: each call made from a particular telephone number to a second number.


### Information networks


- Web Graph
	- Vertex: Web page
	- Directed edge: Web page a and ends at the Webpage b if there is a link on a pointing to b. 
	- ![[Pasted image 20241114084221.png]]

- Citation Graph
	- Vertex: Document
	- Directed graph (One document cite another) without loops or multiple edges.
	- 


### Software design applications


- Module Dependency Graphs
	- Vertex: module
	- directed edge from a module to a second module if the second module depends on the first.
	- ![[Pasted image 20241114084250.png]]

- Precedence graph and Concurrent processing
	- Vertex: statement
	- Directed edge from one statement to a second statement if the second statement cannot be executed before the first statement.
	- ![[Pasted image 20241107092138.png|Precedence Graph]]                                                             Precedence graph 


### Transportation networks


- Airline routes
	- Vertex: airport
	- Directed graph: flight
	- Generally a directed multigraph

- Road networks
	- Vertex: intersection
	- Edges: Road
		- undirected edges to represent two-way roads
		- directed edges to represent one-way roads
	- Mixed graph


### Tournaments


- Round-robin Tournaments
	- Vertex: team
	- Directed edge: a -> b means team a beats team b
	- Simple directed graph
	- ![[Pasted image 20241114084352.png]]

- Single-Elimination Tournaments
	- Vertex: game
	- Directed edge: one game to another the winner of this game played in
	- Simple graph (no loops/multiple edge needed)
	- ![[Pasted image 20241114084411.png]]


### Biological Networks


- Niche overlap graph
	- Vertex: species
	- undirected edge: connects 2 species that share some of the same food
	- ![[Pasted image 20241114084603.png]]


- Protein Interaction
	- Vertex: protein
	- Undirected edge connects two protein that interact
	- ![[Pasted image 20241114085206.png]]


---
## Graph Terminologies


### In an undirected graph


- 2 vertices (u, v) are **adjacent** if they are endpoints of an edge e. And that edge is **incident** with those 2 vertices, i.e. e **connects** u and v
- **Neighborhood** of v: set of vertices  adjacent to v
	- A is a subset of V. $N(A)$ the set of all vertices in G that are adjacent to at least one vertex in A. So, $N(A) = \cup_{v∈A} N(v)$.
- **Degree** of a vertices: number of vertices adjacent to it.


![[Pasted image 20241114085433.png]]
- The degree sum of all vertices is x2 the number of edges


![[Pasted image 20241114085915.png]]


###  In a directed graph


- When (u, v) is an edge of the graph G with directed edges
	- u is **adjacent to** v. u is **initial vertex** of (u, v)
	- v is **adjacent from** u. v is **terminal** or **end vertex** of (u, v)
	  
	- **in-degree** of v, $deg^{-}(v)$: number of edges with v as their terminal vertex.
	- **out-degree** of v, $deg^{+}(v)$: number of edges with v as their initial vertex.
	- Loop at a vertex contributes 1 to both the in-degree and the out-degree of this vertex.


![[Pasted image 20241114090902.png]]
- The sum of in- and out-degree are the same and equal to the number of edges in the graph.



---
## Special Graphs


### n-dimensional hypercube

- Vertices represent the $2^n$ bit strings of length n.
- 2 vertices are adjacent if and only if the bit strings they represent differ in exactly 1 bit position
- The (n+1)-cube $Q_{n+1}$ can be constructed from the $Q_n$. By making 2 copies of $Q_n$, prefacing the labels on the vertices with a 0 in one copy of $Q_n$ and with a 1 in the other copy of $Q_n$, and adding edges connecting two vertices that have labels differing only in the first bit.



### Bipartite

- Vertex set V can be partitioned into two disjoint sets V1 and V2
	- Every edge in the graph connects a vertex in V1 and a vertex in V2
	- No edge in G connects either two vertices in V1 or two vertices in V2
	- (V1,V2) is a bipartition of the vertex set V of G

![[Pasted image 20241121075243.png]]

- ***Complete Bipartite Graph***
	- A bipartite graph that has an edge between every pair of the vertices in the two sets

- Matching with bipartite graph
	- Job assignment ![[Pasted image 20241121081021.png]]
	- **Matching** M in a simple graph G = (V,E) is a subset of the set E of edges of the graph such that no two edges are incident with the same vertex.
	- A vertex that is the endpoint of an edge of a matching M is said to be **matched** in M. Otherwise it is **unmatched**
	- **Maximum matching:** matching with the largest number of edges.
	- **Complete matching** from V1 to V2: every vertex in V1 is the endpoint of an edge in the matching, or equivalently, if |M|=|V1|.
	- ![[Pasted image 20241121081341.png]]



### Subgraph

- **Subgraph** of a graph G = (V, E) is a graph H = (W, F), where W ⊆ V and F ⊆ E.A subgraph H of G is a proper subgraph of G if H $\neq$ G.

- **Subgraph induced** by a subset W of the vertex set V is the graph (W, F), where the edge set F contains an edge in E if and only if both endpoints of this edge are in W.

- Removing/Adding edges from/to graph: 
	- G − e = (V, E − {e}).
	- G + e = (V, E ∪ {e}).
- **Edge contractions** remove the edge and merge the two end points into 1 vertex
	- Produce a new graph that is *not* a subgraph of the original graph
- **Vertices removal** remove a vertex and all its incident edges
	- Produce a new graph that is a subgraph of the original graph
- **Graph union**
	- G1 = (V1, E1) U G2 = (V2, E2) is a simple graph with vertex set (V1 U V2) and edge set (E1 U E2).



---
## Representing graph


### Adjacency list
![[Pasted image 20241121094456.png]]
![[Pasted image 20241121094515.png]]


### Adjacency matrix
![[Pasted image 20241121094641.png]]

![[Pasted image 20241121094615.png]]

![[Pasted image 20241121094734.png]]


### *List vs. Matrix*
- When a simple graph is parse, it is usually preferable to use adjacency list. If deg(v) < some const c (c << n) for all v $\in$ V
	- There are no more than $cn$ items in the adjacency list
	- The adjacency matrix will have $n^2$ entries
	- Note: the adjacency matrix of a sparse graph is a sparse matrix with their own special techniques for representing and computing.



### Incidence matrix
![[Pasted image 20241121095706.png]]
![[Pasted image 20241121095726.png]]



---
## Isomorphism of Graphs


- Given 2 simple graphs G1 = (V1,E1) and G2 = (V2,E2)
	- **Isomorphism:** a bijection function f from V1 to V2 such that any two vertices a and b are adjacent in G1 *if and only if* f(a) and f(b) are adjacent in G2
	- If such a function exist, the two graph are **isomorphic**
	- **Graph invariants:** graph properties that are preserved by isomorphism
		- Number of vertices
		- Number of edges
		- Degrees of vertices: vertex v of degree d in G1 must correspond to a vertex f(v) of degree d in G2
		- Connectivity: minimum number of vertices or edges that need to be removed to disconnect the graph
		- Chromatic number: The minimum number of colors needed to color the vertices such that no two adjacent vertices share the same color.
		- Diameter: The greatest distance between any two vertices in the graph.
		- Radius: The minimum eccentricity of any vertex in the graph (eccentricity is the greatest distance from a vertex to any other vertex).
		- Euler characteristic: For planar graphs, this is V − E + F (where F is the number of faces).
		- Clique number: The size of the largest complete subgraph (clique) in the graph.
		- Girth: The length of the shortest cycle (if any) in the graph.
		- Circuit: the existence of a simple circuit of a particular length



---
## Connectivity


### In undirected graph

- An undirected graph is **connected** if there exist a path between each of its vertices
- **Disconnect** a graph by removing its vertices or edges to produce a **disconnected subgraph** 
  
![[Pasted image 20241121123346.png]]

- **Cut edge**/**bridge**/**cut vertex**: an edge/vertex whose removal produces a graph with more connected components than in the original graph.
- A complete graph $K_n (k > 3)$ has no cut vertices.
- Connected graphs without cut vertices are called **non-separable graphs**

- **Connectivity:** mixnimum number of vertices/edges that needed to be removed to disconnect a graph
	- vertex connectivity: $\kappa(G)$ 
	- edge connectivity: $\lambda(G)$ 
	- ![[Pasted image 20241121124628.png]]



### In directed graph

- A directed graph is **strongly connected** if there is a path connects any 2 vertices.
- A directed graph is **weakly connected** if there is a path connects any 2 vertices in the underlying undirected graph.

- **Strong(ly connected) components** 
	- The subgraph of a directed graph that is strongly connected but not contained in larger strongly connected subgraphs.
	- If a and b are two vertices in a directed graph, their strong components are either the same or disjoint.


- #### Counting paths between vertices
	- ![[Pasted image 20241121131558.png]]
	- ![[Pasted image 20241121131622.png]]
	- 



---
## Euler and Hamilton Paths

- Euler path exist? -> examine the nodes' degree
- Hamilton path exist -> hard




- Necessary and sufficient condition for Euler circuit and paths 
	- If there exist an Euler circuit -> $deg(v) \mid 2, \forall v \in V$ ![[Pasted image 20241123180027.png]]
	- ![[Pasted image 20241123195442.png]]

- Sufficient condition for Hamilton circuit and paths 
![[Pasted image 20241123195739.png]]
![[Pasted image 20241123195754.png]]




---
## Shortest-Path Algorithms

### Dijkstra
![[Pasted image 20241128083055.png]]
![[Pasted image 20241128083128.png]]
