

## Introduction to discrete probability


- *Random variable* are functions that associate numerical values to the outcomes of experiments


## Probability theory 


***Assigning Probabilities***

- Let S be the sample space of an experiment with a finite or countable number of outcomes. We assign a probability p(s) to each outcome s
- $0 \leq p(s) \leq 1$ for each $s \in S$ 
- $\sum_{s \in S} p(s) = 1$ 
- The function p from the set of all outcomes of the sample space S is called a **probability distribution.**

- In case of a sample space of infinite possible outcomes. Integral calculus is usually required to study the probabilities of events 

![[Pasted image 20241031083015.png]]

![[Pasted image 20241031083355.png]]


***Independence***


- Pairwise independence: $p(E_i \cap E_j) = p(E_i).p(E_j)$  for all pairs of integers i and j with $1 \leq i$ 

- Mutual independence: 
	- $p(E_{i1} \cap E_{i2} \cap ··· \cap E_{im} ) = p(E_{i1} )p(E_{i2})···p(E_{im})$ 
	- whenever $i_j,j = 1,2,...,m$, are integers with $1 ≤ i_1$


***Monte Carlo Algorithm***


- Algorithms that make random choices at one or more steps are called **probabilistic algorithms**

- 