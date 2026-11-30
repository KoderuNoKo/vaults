# Final Exam

- Duration: 90 mins
- Questions: 60 (9 pages)
- Materials: 01 A4 page
- Content
	- State space search: 9
	- CSP space search: 4
		- estimation (heuristic in CSP): E.g. MRV. Run step by step
	- Hill climbing + Simulated Annealing + Genetic Algorithm: 5
		- Compute + run step by step
	- Prob + Reasoning (probability + Bayes network): 17
		- Naive bayes: review the example in the slides (categorical distribution), calculation
		- Tables from the slide
	- Decision tree: 4
	- Neural net: 13
		- Calculate the (learnable) parameters
		- Given network -> Determine the problem (classification, regression)
		- Compute forward, backward pass
	- Machine Learning (the rest of ML): 8
		- General concepts
		- regression + classification

# Revision

## Search

A*: f(n) = g(n) + h(n)
h(n) = 0 $\forall n$ -> UCS
g(n) = 0 $\forall n$ -> Greedy / best first search
g(n) = c $\forall n$ -> BFS

- Heuristic is...
	- Admissible?
	- Consistent?

- CSPs


# Probability BN

A -> B -> C

- $P(A, B, C) = P(A).P(B|A).P(B|C)$ 
- $P(C-|A+) = P(C-|B+).P(B+|A+) + P(C-|B-).P(B-|A+)$ 
- $$P(A+|C+) = \frac{P(C+|A+).P(A+)}{P(C+)}$$
- 