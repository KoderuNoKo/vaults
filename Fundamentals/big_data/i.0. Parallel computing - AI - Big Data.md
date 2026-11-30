
![[Pasted image 20250825223853.png]]

# **1. Performance (Top-left, blue box)**

- **Speedup (Amdahl’s Law, Gustafson’s Law):**  
  Mathematical models that explain how much faster a task can run when parallelized.
    - _Amdahl_: Limited by the serial (non-parallel) part.
    - _Gustafson_: Assumes workload grows with the number of processors.
	
- **Efficiency:** Ratio of speedup to number of processors (how well resources are used).
    
- **Synchronization:** Coordinating tasks so they run correctly in parallel (avoiding race conditions).
    
- **Load balancing:** Ensuring all processors have roughly equal work, preventing idle time.
    

👉 This shows that performance is the _foundation_ of parallel computing.

---

# **2. Parallel & Distributed Computing (Middle-left, blue box)**

- **EPC, pipeline:** Execution models like pipelining (assembly-line style task execution).
    
- **Divide & Conquer:** Splitting large problems into smaller ones solved in parallel.
    
- **Synchronous computations:** Tasks proceed in lockstep (good for predictable workloads).
    
- **Asynchronous computations:** Tasks work independently and communicate only when needed (good for large distributed systems).
    

👉 This box highlights the _strategies and models_ for parallelization.

---

# **3. Parallel Models & Architectures (Bottom-left, blue box)**

- **PRAM, BSP:** Theoretical models for parallel algorithms (Parallel Random Access Machine, Bulk Synchronous Parallel).
    
- **Multi-core/Many-core/GPU:** Modern hardware that supports massive parallelism.
    
- **Multiprocessor, Multicomputer:** Different architectures — shared memory vs distributed nodes.
    
- **Interconnection network:** Communication backbone (e.g., network topology in clusters).
    

👉 This is the _hardware and theoretical backbone_ of parallel systems.

---

# **4. HPC/AI/Big Data Applications (Top-right, green box)**

This is the **intersection point** where parallel computing powers real-world use cases:

- High-Performance Computing (HPC) workloads.
    
- AI training and inference.
    
- Big Data analytics.
    

👉 It’s the “why” — the motivation for parallelism.

---

# **5. HPC – Big Data (Middle-right, dark blue box)**

- **MapReduce (Hadoop):** Batch data processing using map & reduce steps.
    
- **Spark:** In-memory, faster alternative for big data analytics.
    

👉 Parallel computing is the _engine_ that makes large-scale data processing feasible.

---

# **6. HPC – AI (Middle-right, light blue box)**

- **Distributed ML/DL:** Training machine learning / deep learning models across many GPUs or nodes.
    
- **Federated Learning:** Collaborative learning without centralizing data, useful for privacy.
    

👉 Parallelism enables scaling AI models to billions of parameters and across distributed datasets.

---

# **7. Parallel Programming Tools (Bottom-right, grey box)**

- **OpenMP (shared memory):** Used for parallelizing programs on multi-core CPUs.
    
- **MPI (Message Passing Interface):** Standard for distributed memory systems (clusters, supercomputers).
    

👉 These are the **practical tools** developers use to implement parallelism.

---

# **Overall View**

- **Left side (blue boxes):** Foundations — theory, performance, architectures.
    
- **Right side (green + blue boxes):** Applications — how HPC, AI, and Big Data benefit.
    
- **Bottom-right (grey):** Tools — the programming frameworks to make it all happen.
    

So, the big picture is:  
👉 **Parallel computing provides the models, architectures, and tools** → which enable **AI and Big Data applications** → delivering **high performance, scalability, and efficiency**.

---

Would you like me to also **redraw this diagram as a simplified concept map** (with arrows showing the flow: _Models → Tools → Applications_) so it’s easier to digest for a report or presentation?