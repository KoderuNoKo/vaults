
### Exercise 1

**R = (A, B, C, D, E)**
**F = {AB -> C, CD -> E, DE -> B}**

N = {A, B, C, D, E} – {C, E, B} = {A, D}
N+= {A, D} 
D = {C, E, B} – {A, B, C, D, E} = {}
L = {A, B, C, D, E} – {A, D} = {B, C, E}
Subsets of L: L1 = {B},  L2 = {C}, L3 = {E}, L4 = {B, C}, L5 = {B, E}, L6 = {C, E}, L7 = {B, C, E} 

-	(N ∪ L1)+ = {A, D, B, C, E } => K1 = {A, D, B}
-	(N ∪ L2)+ = {A, D, C, E, B} => K2 = {A, D, C}
-	(N ∪ L3)+ = {A, D, E, B, C} => K3 = {A, D, E}
-	(N ∪ L4)+ = {A, D, E, B, C} => K4 = {A, D, B, C}
-	(N ∪ L5)+ = {A, D, E, B, C} => K5 = {A, D, B, E}
-	(N ∪ L6)+ = {A, D, E, B, C} => K6 = {A, D, C, E}
-	(N ∪ L7)+ = {A, D, E, B, C} => K7 = {A, D, B, C, E}


### Exercise 2

##### Find key for R
**R = (A, B, C, D, E, F, G, H, I, J)**
**F = {AB -> C, A -> DE, B -> F, F -> GH, D -> IJ}**

N = {A, B}
N+ = {A, B, C, D, E, F, G, H, I, J} = R
=> K = N = {A, B}

##### Decompose R into 2NF
Consider the partial dependencies to primary key:
- **A -> DE** => Decompose R into *R1 = (A, D, E)* and *R2 = (A, B, C, F, G, H, I, J)*
- **B -> F** => Decompose R2 into *R21 = (B, F)* and *R22 = (A, B, C, G, H, I, J)*

=> After decomposition
	- R1 = (A, D, E)
	- R21 = (B, F)
	- R22 = (A, B, C, G, H, I, J)

##### Decompose further into 3NF
Consider the dependencies between non-key attributes:
- **F -> GH**: No problem
- **D -> IJ**: No problem

=> No further decomposition is needed


### Exercise 3

##### Find key for R
**R = {A, B, C, D, E, F, G, H, I, J}**
**F = {AB -> C, BD -> EF, AD -> GH, A -> I, H -> J}**

N = {A, B, D}
N+ = {A, B, C, D, E, F, G, H, I, J} = R
=> K = N = {A, B, D}

##### Decompose R into NF2
Consider the partial dependencies to primary key:
- **AB -> C** => Decompose R into *R1 = (A, B, C)* and *R2 = (A, B, D, E, F, G, H, I, J)*
- **BD -> EF** => Decompose R2 into *R2 = (B, D, E, F)* and *R3 = (A, B, D, G, H, I, J)*
- **AD -> GH** => Decompose R3 into *R3 = (A, D, G, H)* and *R4 = (A, B, D, I, J)*
- **A -> I** => Decompose R4 into *R4 = (A, I)* and *R5 = (A, B, D, J)*

=> After decomposition
	- R1 = (A, B, C)
	- R2 = (B, D, E, F)
	- R3 = (A, D, G, H)
	- R4 = (A, I)
	- R5 = (A, B, D, J)

##### Decompose further into NF3
Consider the dependencies between non-key attributes:
- **H -> J**: No problem

=> No further decomposition is needed


### Exercise 4

##### Find key for R
**R = {ShipName, ShipType, VoyageID, Cargo, Port, Date}**
**F = {
	ShipName → ShipType, 
	VoyageID →ShipName, Cargo,
	ShipName, Date → VoyageID, Port 
}**

N = {VoyageID, Date}
N+ = {ShipName, ShipType, VoyageID, Cargo, Port, Date} = R
=> K = N = {VoyageID, Date}

##### Decompose into NF2
Consider the partial dependencies to primary key:
- **VoyageID → ShipName, Cargo** -> Decompose R into *R1 = (VoyageID, ShipName, Cargo)* and *R2 = (ShipType, VoyageID, Port, Date)*

=> After decomposition
- R1 = (VoyageID, ShipName, Date)
- R2 = (ShipType, VoyageID, Port, Date)

##### Decompose further into NF3
Consider the dependencies between non-key attributes:
- **ShipName -> ShipType**: No problem
- **ShipName, Date -> ShipName, Date → VoyageID, Port**: No problem

=> No further decomposition is required




