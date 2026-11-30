


---
## Introduction to Tree

##### Rooted Tree
- A **rooted tree** is a tree in which one vertex has been designated as the root and every edge is directed away from the root.
- A rooted tree is called an **m-ary tree** if every internal vertex has no more than m children. The tree is called a full m-ary tree if every internal vertex has exactly m children.
	- An m-ary tree with m = 2 is called a **binary tree**.
- An **ordered rooted tree** is a rooted tree where the children of each internal vertex are ordered. Ordered rooted trees are drawn so that the children of each internal vertex are shown in order from left to right. 

- **Level** of a vertex v in a rooted tree: the length of the unique path from the root to this vertex. 
	- The level of the root is defined to be zero. 
- **Height** of a rooted tree: the maximum of the levels of vertices. I.e. the length of the longest path from the root to any vertex

- A rooted *m-ary tree of height h* is **balanced** if all leaves are at levels *h or h − 1*.


#### Properties of Trees

![[Pasted image 20241128090244.png]]

![[Pasted image 20241128090324.png]]
![[Pasted image 20241128090415.png]]

![[Pasted image 20241128090945.png]]



---
## Application of Tree

### Comparison-based sorting algorithms
- Given n elements, there are n! possible orderings of these elements, because each of the n! permutations of these elements can be the correct order.
- Most commonly used sorting algorithms based on binary comparisons, comparing 2 elements at a time
- A sorting algorithm based on binary comparisons can be represented by a binary decision tree in
	- Each internal vertex represents a comparison of two elements. 
	- Each leaf represents one of the n! permutations of n elements.
	- ![[Pasted image 20241128093340.png]]
![[Pasted image 20241128093426.png]]
![[Pasted image 20241128093650.png]]
![[Pasted image 20241128093729.png]]


### Prefix Codes and Huffman Coding
- **Prefix code** ensure that no bit string corresponds to more than one sequence of letters is to encode letters so that the bit string for a letter never occurs as the first part of the bit string for another letter.
![[Pasted image 20241128094056.png]]

- **Huffman coding** takes as input the frequencies of symbols in a string and produces as output a prefix code that encodes the string using the fewest possible bits.
![[Pasted image 20241128094626.png]]


### Game Trees

- Considers games where each player knows the moves made by the other player and no element of chance enters into the game.
- We model such games using game trees; 
	- Vertices: positions that a game can be in as it progresses; 
	- Edges: legal moves between these positions.

- The **value of a vertex** in a game tree is defined recursively
	- Leaf: the payoff to the first player when the game terminate in its position
	- Internal vertex: 
		- At even level: maximum of the values of its children.
		- At odd level: minimum of the values of its children.

![[Pasted image 20241128095918.png]]



---
## Tree Traversal

##### Universal Address System
![[Pasted image 20241128113237.png]]



---
## Spanning Tree

- A spanning tree of a simple graph G is a subgraph that is a tree containing every vertex of G

![[Pasted image 20241128115902.png]]

##### Minimum Spanning Tree

- A **minimum spanning tree** in connected weighted graph is a spanning tree that has the smallest possible weight sum of all its edges 
- ![[Pasted image 20241205082930.png]]
- 