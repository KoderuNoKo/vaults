
- Batch (MapReduce, Spark) and stream processing.
- **MapReduce**: Batch processing model from Hadoop (map = distribute work, reduce = aggregate results). Good for huge but static datasets.
- **Apache Spark**: Faster, in-memory data processing framework. Supports both **batch** and **stream** processing.

***Provide scalable parallel computation engines.***

---

# MapReduce

## Design

- *Reduce* is design before *map*,Reduce is designed base on requirements, the desired insights. 
- Map then designed later serving the Reduce

## Runtime

- Scheduling

- Data distribution

- Synchronization

- Errors and fault

- Handle Distributed System 

# HDFS

- Fault tolerance
	- Replicas: 
		- Stored on different chunk (spatial / geological separation) to avoid accidents shutting the whole system (e.g., power failure, natural disasters, etc...)

### MapReduce & HDFS

