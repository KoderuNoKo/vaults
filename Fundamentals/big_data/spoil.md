### 1. AI in Big Data: Pros, Cons, and Example

**Information from Slides:** The sources highlight the intersection of AI and Big Data in the evolution of technology, noting a progression from "PC – Internet" to "Mobile – Cloud" and finally to "IoTs – Big Data – AI". AI is used to extract hidden knowledge and value from data whose scale and complexity exceed standard database capabilities.

- **Example:** Recommendation Systems (e.g., Netflix) are a primary application of AI/Machine Learning in Big Data. These systems use techniques like Latent Factor Models (SVD) to predict user ratings based on historical data,. Another example is fraud detection in financial transactions, where real-time analysis detects anomalies.

**Information from Online Search (External to Slides):**

- **Pros:**
    - **Pattern Discovery:** AI can identify complex patterns and correlations in multi-dimensional data that humans or traditional statistical methods miss.
    - **Automation:** Automates data analysis tasks, allowing for real-time decision-making (e.g., dynamic pricing).
    - **Predictive Power:** Moves beyond descriptive analytics (what happened) to predictive analytics (what will happen).
- **Cons:**
    - **Data Quality Dependence:** AI models are only as good as the data they are fed; "dirty" big data leads to inaccurate models.
    - **Computational Cost:** Training AI models on massive datasets requires significant processing power and energy.
    - **Black Box Nature:** Complex Deep Learning models can be difficult to interpret, making it hard to explain _why_ a decision was made.

---

### 2. Comparison Between Pipelines and Prevention of Congestion

**Comparison of Architectures (Pipelines):**

- **Lambda Architecture:**
    - **Structure:** Uses three layers: **Batch Layer** (historical accuracy), **Speed Layer** (low latency), and **Serving Layer** (merges views).
    - **Pros:** Robust, fault-tolerant, and allows for comprehensive historical analysis and real-time responsiveness,.
    - **Cons:** High complexity due to maintaining two separate processing paths (batch and speed) which can lead to code divergence,.
- **Kappa Architecture:**
    - **Structure:** Treats all data as a stream. Removes the Batch Layer and relies solely on a **Stream Processing** layer,.
    - **Pros:** Simpler (single code path), lower latency, and easier maintenance,.
    - **Cons:** Handling extensive historical analysis or "late-arriving" data is more complex than in Lambda.
- **Delta Lake / Lakehouse:**
    - **Structure:** Combines data lakes and warehouses. Uses a "Medallion" architecture (Bronze/Raw -> Silver/Refined -> Gold/Aggregated).
    - **Pros:** Supports ACID transactions and updates/deletes, which Lambda/Kappa struggle with.

**How to Prevent Congestion (Flow Control):**

- **Load Shedding:** When resource constraints occur (e.g., data volume exceeds processing speed), the system may drop tuples that cannot be processed in time.
- **Sampling:** Instead of processing the entire stream, algorithms process a representative sample (e.g., Reservoir Sampling) to reduce volume while maintaining statistical accuracy,.
- **Windowing:** Discretizing the stream into chunks (Tumbling or Sliding windows) allows the system to process finite sets of data based on time or count, managing the flow of computation,.
- **External (Online Search):** **Backpressure** is a critical mechanism where downstream consumers signal upstream producers to slow down data generation when they are overwhelmed, preventing buffer overflows.

---

### 3. Detailed Presentation of MapReduce

**MapReduce** is a programming model and an associated implementation for processing and generating large data sets in a distributed computing environment. It abstracts the complexity of parallelization, fault tolerance, and data distribution from the developer,.

#### A. Core Functions

The programmer specifies two primary functions:

1. **Map $(k1, v1) \rightarrow \text{list}(<k2, v2>)$:**
    - Takes an input pair and produces a set of intermediate key/value pairs.
    - _Analogy:_ Imagine a pile of mixed coins. The mapper's job is to categorize them by face value (e.g., putting all pennies in one bucket, quarters in another).
2. **Reduce $(k2, \text{list}(v2)) \rightarrow \text{list}(<k3, v3>)$:**
    - Takes an intermediate key ($k2$) and a list of all values associated with that key. It merges these values to form a possibly smaller set of values.
    - _Analogy:_ The reducer takes the bucket of pennies and counts them to give a final total.

#### B. Execution Workflow

1. **Input Split:** The input data (e.g., a large file) is split into chunks (usually 64MB or 128MB) and distributed across the cluster.
2. **Map Phase:** Worker nodes apply the `Map` function to local data.
3. **Shuffle and Sort:** This is the "magic" of the framework. The system gathers all intermediate pairs produced by the mappers, sorts them by key, and groups values with the same key together. It ensures that all values for a specific key end up at the same Reducer,.
4. **Reduce Phase:** The `Reduce` function iterates over the sorted key-value pairs and aggregates the results.

#### C. Key Features & Runtime Responsibilities

- **Data Distribution:** The framework moves the computation to the data (data locality) rather than moving data to the CPU, which is essential for processing petabytes of data.
- **Fault Tolerance:** The system detects worker failures. If a node fails, the framework restarts the tasks on a healthy node.
- **Synchronization:** It manages the barrier between the map and reduce phases, ensuring mappers finish before reducers finalize their output.

#### D. Optimization: The Combiner

- **Definition:** A "mini-reducer" that runs in memory on the Mapper node immediately after the Map phase.
- **Purpose:** It performs local aggregation to reduce network traffic. For example, in a Word Count program, instead of sending `<"the", 1>` multiple times across the network, the combiner sums them locally and sends `<"the", 50>` to the reducer.
- **Constraint:** Combiners must be side-effect free and usually require the operation to be commutative and associative (like `SUM` or `MAX`, but not `MEAN`).

#### E. Example: Word Count

- **Input:** Text files containing sentences.
- **Map:** Reads text lines and emits `<word, 1>` for every word found.
- **Shuffle:** Groups all `1`s for the same word. Example: `<"Car",>`.
- **Reduce:** Sums the list of values. Result: `<"Car", 3>`.