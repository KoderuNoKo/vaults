# Introduction

## What is big data

- 4 Vs
	- Volume: huge existing data at rest to process
	- Velocity: Streaming data in motion, requires low respond time (~msec)
	- Variety: Data comes in many forms (structured -> unstructured)
	- Veracity: Data in doubt due to inconsistency, incompleteness, latency, etc...

- Philosophical perspective
- Business perspective
- Technical perspective

## Application
**IoT**
* Data generation layer
* Massive number of sensors → continuous streams
* High volume, velocity, variety
* Data is noisy, unbounded

**5G**
* Data transmission layer
* High bandwidth, ultra-low latency
* Supports real-time analytics
* Enables edge → cloud streaming

**HPC**
* Computation layer
* Parallel processing (CPU/GPU, clusters)
* Used for large-scale analytics, ML training, graphs, SVD
* Compute-centric

**AI / ML**
* Intelligence layer
* Pattern discovery, prediction, decision-making
* Turns raw data into value
* Improves with more data

**Blockchain**
* Trust & governance layer
* Data integrity, immutability, auditability
* Stores metadata / hashes, NOT raw big data

**3D Printing**
* Physical actuation layer
* Data-driven manufacturing
* Closes sense → analyze → act loop

**VR / AR**
* Visualization & interaction layer
* Human-in-the-loop analytics
* Helps understand complex data systems

> **Sense (IoT) → Transmit (5G) → Compute (HPC) → Learn (AI) → Trust (Blockchain) → Act / Visualize (3D / VR-AR)**

* Big Data = **system**, not single technology
* These technologies **complement**, not replace, each other

| Feature               | HPC (High Performance Computing)                                 | HTC (High Throughput Computing)                                         |
| --------------------- | ---------------------------------------------------------------- | ----------------------------------------------------------------------- |
| **Primary Metric**    | Speed (Time to solution)                                         | Throughput (Total work over time)                                       |
| **Coupling**          | **Tightly Coupled:** Nodes must "talk" to each other constantly. | **Loosely Coupled:** Tasks are independent ("embarrassingly parallel"). |
| **Network Req.**      | Expensive, low-latency networks.                                 | Standard Ethernet, across geographically distributed grids.             |
| **Hardware**          | Homogeneous supercomputers.                                      | Heterogeneous clusters, cloud, or desktop grids.                        |
| **Failure Tolerance** | Low.                                                             | High. Only tasks of down nodes is requeued.                             |

# Data Streaming
## General Stream Processing Model 
**Streams**
- Infinite, ordered sequences of tuples
- Multiple streams, different data types

**Time**
- Data arrives sequentially    
- One-pass, online processing

**Processor**
- Executes continuous computation
- Must keep up with stream rate

**Standing Queries**
- Predefined, always-running queries
- Produce continuous results

**Ad-Hoc Queries**
- On-demand, interactive
- Query summaries or stored data

**Limited Working Storage**
- Small memory (RAM)
- Stores sketches, windows, summaries

**Archival Storage**
- Long-term storage
- Enables historical and batch analysis

**Output**
- Continuous stream of results
- Often approximate and time-based

> Infinite streams + limited memory → continuous, approximate computation

## Streaming Algorithms
### Sampling
- Fixed proportion: keep a fixed portion of the data
	- At random -> not good, unexpectable, non-replicable behavior
	- Hashing into buckets, keep some, discard others
- Fixed size: keep a fixed-size sample of data
	- Reservoir 

### Filtering problem (Bloom filter)
##### Key idea
- Need membership test for **huge set**
- Exact storage infeasible
- Allow **probabilistic answers**
##### Bloom Filter solution
- Bit array + multiple hash functions
- Insert: set bits
- Query:
    - Any 0 → definitely not in set
    - All 1 → probably in set
##### Properties
- No false negatives
- False positives possible
- Very memory efficient
- Fast, streaming-friendly
##### Why Big Data uses it
- Infinite streams
- Limited memory
- Approximation acceptable

> “Bloom filters solve large-scale membership problems using space-efficient probabilistic summaries.”

# Map-Reduce

### Common Friends — MapReduce
**Mapper**
- Input: `(Person, FriendsList)`
- Emit:
    `(Friend_i, Friend_j) → Person`
    for all friend pairs
**Reducer**
- Input: `(Friend_i, Friend_j) → [Persons]`
- Output:
    `Friend_i, Friend_j → CommonFriends`
**Key idea**
- Common friends = intersection of friend lists
- MapReduce computes intersections via grouping

> “The mapper emits friend pairs with the person as value; the reducer aggregates values to produce common friends.”

# Finding similar Items

1. **Shingling** 
	- Convert document → set of k-grams
	- Enables Jaccard similarity
	- Captures local structure
2. **Min-Hashing**
	- Compress shingle sets into signatures
	- Preserves Jaccard similarity probabilistically
	- Fixed-size representation
3. **Locality-Sensitive Hashing**
	- Avoids all-pairs comparison
	- Hash signatures into buckets
	- Only similar documents become candidates
	- *Two documents become a candidate pair if they hash to the same bucket in at least one band.*
### LSH Banding
- Split MinHash signature into `b` bands of `r` rows
- Hash each band separately
- Two documents are candidates if **any band matches exactly**
**Why it works**
- Similar docs → likely match in some band
- Dissimilar docs → unlikely to match all rows in any band
**Tuning**
- Larger `r` → fewer false positives
- Larger `b` → fewer false negatives

- Traditional hashing try to minimize collision, LSH (or also min-hashing) tries to maximize them. *We're trying to groups similar items*

# Dimensionality Reduction
## Power Iteration (PCA)
- Finds dominant eigenvector of covariance matrix
- Iteratively multiplies by matrix and normalizes
- Converges to first principal component
**Update rule**$$ vt+1=\frac{X^T X v_t}{\|X^T X v_t\|}$$​
**Advantages**
- Simple
- Memory efficient
- Scales to big data
**Limitations**
- Only top PC
- Slow if eigenvalues close
*Important Big Data trick*  
Never explicitly compute $C=X^T X$
### Good for
- Large sparse matrices
- Graph PCA (PageRank!)
- Streaming / online PCA
- Only need **top 1–2 components**
### Used in:
- Recommendation systems
- Network analysis
- Text embeddings
- Preprocessing for ML

> Repeated multiplication amplifies the dominant eigenvector

## PCA Dimension Reduction Algorithm
1. Center data matrix $X$
2. Compute top-k eigenvectors (Power Iteration / SVD / Randomized PCA)
3. Form projection matrix $V_k$
4. Compute reduced data: $$Z=X V_k$$​
5. Use $Z$ instead of $X$
In Big Data:
- Step 2 dominates
- Often computed **approximately**
### Good for:
- Very high-dimensional data
- Correlated features
- Noise reduction
### Common use cases:
- Text (TF-IDF → PCA)
- Image compression
- Preprocessing for ML
- Visualization (k=2 or 3)
- Speeding up clustering / classification

> Project data onto top-k eigenvectors to keep most variance.

## SVD
In Big Data:
- We only keep top-k components $$X \approx U_k \Sigma_k V_k^T$$
This is the **best rank-k approximation** of $X$
(Eckart–Young theorem).
### Classical SVD
- QR iteration
- Householder transformations
- O(n³) (not Big Data friendly)
### Big Data SVD
- Power Iteration (for top singular vectors)
- Lanczos method
- Randomized SVD (very important)
### Core uses
- PCA / dimensionality reduction
- Latent Semantic Analysis (text)
- Recommendation systems
- Image compression
- Noise reduction
### Pros
- Works for any matrix
- Optimal low-rank approximation
- Numerically stable
- Strong theoretical guarantees
### Cons
- Computationally expensive
- Full SVD not scalable
- Hard to interpret components

> SVD factorizes any matrix into rotations and scalings.

## CUR
### Good for:
- Interpretability is critical
- Sparse matrices
- Feature selection
### Common uses:
- Text mining (words = columns)
- Recommender systems
- Bioinformatics
- Exploratory data analysis
### Pros
- Uses actual rows and columns
- Interpretable factors
- Preserves sparsity
- Sampling-based → scalable
### Cons
- Approximate, not optimal
- Sensitive to sampling
- Requires pseudoinverse
- Weaker guarantees than SVD
### CUR vs SVD

|Aspect|SVD|CUR|
|---|---|---|
|Optimality|Optimal|Approximate|
|Factors|Abstract|Real rows/columns|
|Interpretability|Low|High|
|Sparsity|Lost|Preserved|
|Scalability|Hard|Easier|

### Why CUR Is a Big Data Algorithm
- Sampling instead of full computation
- Works on sparse data
- Avoids dense matrix factors
- Friendly to distributed systems
### CUR Decomposition
- Approximate matrix as: $X \approx CUR$
- C = sampled columns
- R = sampled rows
- U = pseudoinverse of intersection
**Advantages**
- Interpretable
- Preserves sparsity
- Scalable via sampling
**Limitations**
- Approximate
- Depends on sampling quality

> “CUR approximates a matrix using its actual rows and columns.”

# PAGERANK — COMPLETE ALGORITHM SUMMARY

## 0. What problem PageRank solves

Given:

- A **directed graph** (e.g. web graph)
    
- Nodes = pages
    
- Edges = hyperlinks
    

Goal:

> Assign each node an **importance score**  
> based on link structure, not content.

Key idea:

> _A page is important if it is linked to by other important pages._

## 2. Mathematical Formulation

Let:

- $N$ = number of nodes
    
- $PR(i)$ = PageRank of node i
    
- $d$ = damping factor (usually 0.85)
    
- $L(j)$ = out-degree of node j
    

### PageRank equation

$$
PR(i) = \frac{1-d}{N} + d \sum_{j \rightarrow i} \frac{PR(j)}{L(j)}  
$$

Interpretation:

- Base score: random jump
    
- Recursive score: contributions from in-links

## Matrix form (important insight)

Let:

- ( M ) = column-stochastic transition matrix
    

Then:  
$$
PR = d M PR + \frac{1-d}{N}\mathbf{1}  
$$

This is an **eigenvector problem**.

## 3. Algorithm: Power Iteration for PageRank

PageRank is computed using **power iteration** (same idea as PCA earlier).

### Step-by-step algorithm

1. Initialize:  
	$$
    PR^{(0)}(i) = \frac{1}{N}  
    $$
    
2. Iterate until convergence:  
    $$
    PR^{(t+1)}(i) = \frac{1-d}{N} + d \sum_{j \rightarrow i} \frac{PR^{(t)}(j)}{L(j)}  
    $$
    
3. Stop when:  
    $$
    | PR^{(t+1)} - PR^{(t)} |_1 < \epsilon  
    $$

## Handling special cases (exam-important)

### Dangling nodes (no outgoing links)

- Redistribute their PageRank uniformly to all nodes
    

### Dead ends / spider traps

- Solved by damping factor
## 5. Why PageRank Scales to Big Data

Key properties:

- Uses **local link structure**
    
- Iterative matrix–vector multiplication
    
- Easily distributed
## MapReduce / Spark formulation

### Map step

For each node j:

- Emit contribution:
    
    ```
    (i, PR(j) / L(j))
    ```
    
    for each outgoing edge j → i
    

### Reduce step

- Sum incoming contributions
    
- Apply damping factor
    

## 6. Applications

- Web search ranking
    
- Citation networks
    
- Social network influence
    
- Recommendation systems
    
- Fraud detection

### Pros

- Simple, elegant
    
- Global importance measure
    
- Robust to manipulation (to some extent)
    
- Scales well
    

### Cons

- Query-independent
    
- Slow convergence on large graphs
    
- Sensitive to graph changes
    
- Not topic-specific

## 8. Relation to Earlier Topics (Big Picture)

| Topic           | Connection                   |
| --------------- | ---------------------------- |
| Power Iteration | Same convergence mechanism   |
| PCA             | Eigenvector computation      |
| Streaming       | Iterative approximation      |
| Big Data        | Distributed graph processing |


> **“PageRank is the stationary distribution of a random walk with restarts.”**

# Graph Computing

## 0. What problem Graph Computing addresses

**Traditional approaches:**

- Adjacency matrix → too big
    
- MapReduce → inefficient for iterative graph algorithms
    

**Graph problems:**

- PageRank
    
- Shortest paths
    
- Connected components
    
- Community detection
    

**Key challenge:**

> Graph algorithms are **iterative and stateful**, but Big Data systems are **distributed and stateless**

## 1. Mathematical / Conceptual Intuition

### Graph definition

A graph:  $G = (V, E)$

- (V): vertices (nodes)
    
- (E): edges (relationships)
    

Graph algorithms:

- Repeatedly update **vertex states**
    
- Based on **neighbor information**
    

Key idea:

> Move computation **to the vertices**, not the data to the computation

### The mental model

Each vertex:

- Knows its own state
    
- Knows its neighbors
    
- Exchanges messages
    

This leads to:

> **Vertex-centric programming**

## 2. Formal Graph Computing Model (Pregel-style)

Each vertex (v) maintains:

- State $s_v^{(t)}$
    
- Receives messages $m_v^{(t)}$
    

Update rule:  
$$
s_v^{(t+1)} = f\big(s_v^{(t)}, {m_u^{(t)} : u \in N(v)}\big)  
$$

Where:

- (f) is a user-defined function
    
- (N(v)) are neighbors of (v)
    

### Supersteps (very exam-important)

Graph computation proceeds in **supersteps**:

1. Receive messages
    
2. Update local state
    
3. Send messages to neighbors
    
4. Synchronize
    

This is called the **Bulk Synchronous Parallel (BSP)** model.

## 3. Generic Graph Computing Algorithm

### Algorithm template

1. Initialize vertex states
    
2. Repeat until convergence:
    
    - For each active vertex:
        
        - Process incoming messages
            
        - Update state
            
        - Send messages
            
3. Terminate when no vertex is active
    

This template supports **many algorithms**.
## 5. Another Example: Single-Source Shortest Path (SSSP)

Vertex state:

- Distance from source
    

Initialization:

- Source = 0
    
- Others = ∞
    

Each superstep:

- Receive distance updates
    
- Keep minimum
    
- Propagate to neighbors

## 6. Why This Model Scales

### Key properties

- Local computation
    
- Minimal communication
    
- Iterative-friendly
    
- Fault-tolerant
    

Systems implementing this:

- Google Pregel
    
- Apache Giraph
    
- GraphX
    
- Flink Gelly
    

### Pros

- Natural expression of graph algorithms
    
- Scales to billions of nodes
    
- Efficient for iterative workloads
    
- Fault tolerant
    

### Cons

- High communication overhead
    
- Poor fit for dense graphs
    
- Synchronization cost
    
- Harder debugging

## 8. Comparison with MapReduce (Exam Table)

|Aspect|MapReduce|Graph Computing|
|---|---|---|
|Iterative|Poor|Excellent|
|State|Stateless|Stateful|
|Communication|Disk-based|Message-based|
|Graph algorithms|Inefficient|Natural|


# 9. When to Use Graph Computing

Use when:

- Data is naturally a graph
    
- Algorithms are iterative
    
- Local neighbor interaction dominates
    

Do NOT use when:

- One-pass aggregation
    
- Simple joins or filters
    
- Dense matrix computation

### Graph Computing (Vertex-Centric)

- Graph = vertices + edges
    
- Computation happens at vertices
    
- Vertices exchange messages
    
- Iterative supersteps (BSP model)

**Used for**

- PageRank
    
- Shortest paths
    
- Connected components
    

**Systems**

- Pregel, Giraph, GraphX


> “Think like a vertex: update state using neighbor messages.”