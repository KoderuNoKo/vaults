
- **Data Streaming**: Continuous flow of data from sources (IoT sensors, user clicks, logs).
	- **Apache Kafka**: A distributed streaming platform that ingests, stores, and forwards data streams.
	- **ZooKeeper**: A coordination service often used with Kafka for managing distributed systems.- Tools: Apache Kafka + Zookeeper

***Ensure real-time ingestion of high-velocity data.***

---

# Data streaming architecture

- **Data source**, e.g., sensors
	- Data source cannot be sent directly from source to application: 
		- We gets data from the sensor, not sensors sending data
		- Data is raw, require handling & analysis
- **Collection tier** 
	- A unit collecting data from multiple sensors
	- Gateway connecting to sensors, a centralized communication module to collect + send the data
	- 
- **Message queueing tier** 
	- Data comes from multiple sources, the queue acts like a buffer since the following tiers can be overloaded/underloaded (Speed difference collecting vs. processing)
	- 
- **Analysis tier**
- **In-memory data store** 
	- Can be shared memory for multiple applications
- **Data access tier**
- **Application**


# Data collection: data ingestion

• Request/response 
• Publish/subscribe 
• One-way 
• Request/acknowledge 
• Stream

Half-async RR vs. Full-async RR
- Making multiple request without waiting for one to response

### Cloudlet
- Cloud: 


---
# Data Streaming Algorithms & Probabilistic Data Structure

## Streaming Algorithms
- Sampling
	- Dont uses random 
		- Random sampling requires scanning all records and generating a random number for each row -> **Efficiency**
		- With random sampling, every run gives different samples → harder to compare experiments -> **Reproducible**
		- Hashing ensures each partition (in a distributed system) can independently decide inclusion without coordination -> **Scalability**
	- Fixed proportion vs fixed size
		- Growing storage vs. fixed storage as data grows
- Membership
	- Bloom filter: FP is possible, but not FN. Often time we prefer FP over FN, for FP, we can control it, at ~some %.
- Frequency
- Counting distinct elements

## Watermark
- Why?
	- Mismatch between Stream time (time the an event enters the streaming systems) vs. Event time (the time the event occurs)
	- At a point of time, an important piece of data may not yet arrived, the information derived maybe imcomplete.


# Data Streaming Tools


## Kafka

Point2Point: 1 sender -> 1 receiver 

Publish/Subscribe: n sender -> m receiver 

- **Topic:** a category or feed name to which messages are published.
- **Partition:** Each topic is split into partitions (basically ordered logs). A partition is an append-only sequence of records.
- **Offset:** the unique ID of a message within a partition.
- **Broker:** a single Kafka server (process). It stores topics and partitions, handles producer writes and consumer reads.
- **Replica:** a copy of a partition stored on another broker.
- **Kafka cluster:** a group of Kafka brokers working together.

#TODO Find out about DFSs

-  streaming system: 
	- In-flight data: The data is moved through the query 
		- A full database with sufficient storage for past data (to certain extend), it is possible to works with data for some time in the past, in all time.
	- Continuous query model: the query is constantly being evaluated as new data arrive
		- Query is certainly not a full database, with limited storage -> *Difficult to works with data in the past*, and *at different points of time*

## Spark

- Distributed computing platform

