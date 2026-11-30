# Data Storage Facilities
### 1. Operational Databases (OLTP)

Operational systems, often referred to as Online Transaction Processing (OLTP) systems, are the primary source of data for the data warehouse environment.

- **Function:** They are optimized to process transactions quickly and predictably, executing the organization's business processes (e.g., taking orders, logging complaints). They focus on data entry and manipulation (INSERT, UPDATE, DELETE).
- **Data Characteristics:** These systems contain *"current value"* data, meaning the data is accurate as of the moment of access. The data is detailed, application-oriented, and dynamic; it can be updated.
- **User Community:** They serve the clerical community and operational management.
- **Technical Constraints:** They require high availability and are performance-sensitive regarding transaction throughput. They must maintain data integrity in multi-access environments.

### 2. The Data Warehouse (DWH)

The data warehouse is the central repository for informational data, designed to support decision-making and analytical processing.

- **Definition:** A data warehouse is defined as a *"collection of data in support of management’s decisions"*.
- **Data Characteristics:**
    - **Integrated:** Data from disparate sources is converted, reformatted, and summarized to present a single physical corporate image.
    - **Time-Variant:** Data records are sophisticated snapshots accurate as of a specific moment in time, often covering a horizon of 5 to 10 years.
    - **Non-Volatile:** Data is loaded (usually en masse) and accessed but not updated in the general sense.
    - **Granularity:** The warehouse contains atomic (detailed) data to withstand unpredictable user queries. It may store data at dual levels of granularity: "lightly summarized" data for quick access and "true archival" detail for deep analysis.
- **Architecture:**
    - **Inmon’s View (Corporate Information Factory):** The warehouse holds integrated, historical primitive data and serves as the source for departmental data.
    - **Kimball’s View (Bus Architecture):** The presentation area of the warehouse consists of dimensional models (star schemas) organized by business process using conformed dimensions.

### 3. Data Marts

Data marts are specialized storage facilities, often focused on a specific department or business line.

- **Function:** They contain data shaped by end-user requirements, specifically suited to the needs of a department (e.g., marketing, accounting).
- **Relationship to DWH:**
    - **Inmon's View:** Data marts contain derived data sourced exclusively from the data warehouse. They are fundamentally different from the warehouse; trying to mix them is like mixing "oil and water".
    - **Kimball's View:** Data marts are often dimensional models (star schemas or OLAP cubes). Independent data marts (those not integrated via a bus architecture) are discouraged as they lead to inconsistent "stovepipe" solutions.
- **Structure:** They are typically optimized for "slicing and dicing" data and may utilize multidimensional structures.

### 4. Operational Data Store (ODS)

The ODS is a hybrid structure acting as an intermediary between operational systems and the data warehouse.

- **Function:** It integrates data like a data warehouse but supports high-performance transaction processing like an operational system.
- **Usage:** It is often used for "real-time" or "low latency" requirements where the data warehouse cannot respond fast enough. It allows for immediate access to integrated data, such as for Web-based e-business environments.
- **Data Content:** Unlike the DWH, the ODS typically contains "profile" data (interpretive data) rather than deep historical transaction history. It may be updated frequently (e.g., class I ODS is synchronous, class II/III are delayed).

### 5. OLAP Cubes (Multidimensional Databases)

Online Analytical Processing (OLAP) cubes are dimensional structures implemented in multidimensional database environments.

- **Function:** They are optimized for high-performance queries and allow users to drill down or up by adding/removing attributes. They provide richer analytic capabilities than standard SQL.
- **Relationship to DWH:** They are often populated from the atomic data in a relational star schema. They are geared toward heavy, unpredictable access and analysis.

### 6. Staging Area

This is a storage area within the ETL (Extract, Transform, Load) system.

- **Function:** It is a work area used to extract, clean, and conform data before it is loaded into the presentation area.
- **Access:** It is strictly "back room" territory and is off-limits to business users.
- **Storage:** Data here may be staged to disk for recovery, archiving, and lineage tracking.

### 7. Specialized Storage Facilities

The sources mention several other specific storage types utilized within the broader architecture:

- **Exploration Warehouse:** A specialized warehouse designed for statistical analysis, pattern recognition, and data mining. It allows data miners to act on data without performance penalties to the main warehouse.
- **Web Logs:** Storage for unstructured "clickstream" data generated by web activity. This data must be filtered and aggregated (often by a "Granularity Manager") before entering the DWH.
- **Overflow / Alternate Storage:** Storage media (such as optical disk or magnetic tape) used for "dormant" or inactive data that is too bulky or infrequently accessed to remain on high-performance disk storage.
- **Big Data Storage (Hadoop/HDFS):** Used for storing structured, semistructured, and unstructured data. It can scale to petabytes and supports distributed processing. It can act as a low-cost backup or archiving technology.

## Data warehouse products

### **Cloud-Native Data Warehouses**

1. **Google BigQuery**  
   - Fully managed, serverless data warehouse on Google Cloud.  
   - Uses SQL and separates storage and compute; pay for queries and storage.  
   - Known for fast analytics on large datasets without infrastructure management.

2. **Snowflake**  
   - Cloud-native SaaS data warehouse, runs on AWS, Azure, or GCP.  
   - Separates storage, compute, and cloud services layers.  
   - Supports structured and semi-structured data, strong in data sharing and concurrency.

3. **Amazon Redshift**  
   - AWS’s fully managed, petabyte-scale data warehouse.  
   - Originally based on ParAccel (MPP), now offers serverless option.  
   - Integrates tightly with AWS ecosystem, strong performance with columnar storage.

4. **Azure Synapse Analytics**  
   - Microsoft’s integrated analytics service in Azure.  
   - Combines data warehousing and big data analytics with SQL and Spark engines.  
   - Integrates with Power BI and Azure Data Factory.

5. **Panoply**  
   - Cloud data warehouse with built-in ETL automation.  
   - Uses columnar storage (based on Amazon Redshift or ClickHouse) and simplifies data ingestion.  
   - Focus on ease of setup for analytics.

### **On-Prem / Legacy Enterprise Warehouses**

6. **Teradata**  
   - Enterprise data warehousing pioneer, known for massively parallel processing (MPP).  
   - Strong in complex analytics and mixed workloads; now offers Vantage platform (multi-cloud/on-prem).

7. **Oracle Database 12c / Oracle Exadata**  
   - Traditional RDBMS with data warehousing features (partitioning, in-memory option).  
   - Exadata is engineered system for high-performance OLAP/OLTP.  
   - Now also has Autonomous Data Warehouse in Oracle Cloud.

### **Big Data / Hadoop Ecosystem**

8. **Cloudera**  
   - Provides enterprise data platforms (Cloudera Data Platform - CDP) combining Hadoop, Spark, and cloud services.  
   - Includes data warehousing capabilities via Impala, Hive, and cloud data warehouse options.  
### **Data Integration / ETL Tools (not warehouses themselves)**

9. **Informatica**  
   - Enterprise data integration tool for ETL, data quality, and governance.  
   - Often used to move data into warehouses.

10. **IBM InfoSphere (DataStage)**  
    - IBM’s ETL platform for designing data integration jobs.  
    - Part of IBM’s broader data management suite.

11. **Xplenty**  
    - Cloud-based ETL/ELT platform for data pipelines into warehouses (like Redshift, BigQuery).  
    - Low-code, focuses on simplicity and integration.

### **Key Distinctions**
- **True data warehouses**: BigQuery, Snowflake, Redshift, Teradata, Azure Synapse, Panoply, Oracle ADW.  
- **Big data platforms**: Cloudera (can support data warehousing via SQL engines).  
- **ETL tools**: Informatica, IBM InfoSphere, Xplenty — used to prepare and load data into warehouses.

Let me know if you’d like a **comparison table** or deeper details on any of these!
# Management Support Systems

Management Support Systems (MSS) and their variants (such as Decision Support Systems and Executive Information Systems) are technologies designed to assist in the complex task of management and decision-making.

### 1. Definition and Purpose of MSS

Management Support Systems (MSS) refer to the application of any technology, either independently or in combination with other information technologies, to support management tasks in general and decision-making in particular.

- **The Role of Management:** Management is defined as a process by which organizational goals are achieved using resources. Since all managerial activities revolve around decision-making, the manager is primarily viewed as a decision-maker.
- **Efficiency:** Managers require efficient information systems to support this process. MSS are designed to help decision-makers utilize their own styles, skills, and knowledge rather than enforcing a specific process.

### 2. Variants of MSS

The sources identify several specific systems that fall under the umbrella of support systems, categorized by the level of management they serve and the type of decisions they support.

#### Decision Support Systems (DSS)

A DSS takes inputs regarding a known (or partially known) decision-making process and provides the information necessary to make a decision.

- **Characteristics:** DSS supports semi-structured and unstructured problems and is intended to help managers at all levels. It supports both individual and group decision-making and focuses on effectiveness rather than just efficiency.
- **Analysis Techniques:** DSS utilizes specific analytical techniques to aid decision-making:
    - **What-if analysis:** Outlines the impact of a change in a variable or assumption.
    - **Sensitivity Analysis:** Outlines the impact when one variable is changed repeatedly.
    - **Goal Seek Analysis:** Finds the inputs necessary to achieve a specific goal.
    - **Optimization Analysis:** Finds the optimum value for a target variable by changing other variables.
- **Evolution:** The concept of DSS evolved from early "Management Information Systems" (MIS). In the early days, a single database attempted to serve both operational and analytical needs, which proved impossible. DSS emerged as a distinct environment for analytical processing where data is not updated record-by-record but accessed for trend detection.

#### Executive Information Systems (EIS)

EIS represents a high-level form of computing designed for executives.

- **Function:** EIS allows executive analysts to pinpoint problems, detect trends, and perform "slice-and-dice" analysis.
- **Drill-Down:** A critical capability of EIS is "drill-down" analysis, where a manager starts with a summary number and breaks it down into successively finer sets of detail to find anomalies.
- **Relationship to Data Warehousing:** Early EIS failed because they lacked an infrastructure to provide credible data. Modern EIS relies on the data warehouse as a foundation to provide the necessary integrated, historical, and granular data.

#### Expert Systems (ES)

These are systems designed to help in specific, expert domains, such as exploring for oil, scheduling employee work shifts, or diagnosing illnesses.

### 3. The Decision-Making Context

MSS are designed to align with specific types of decisions and management levels.

- **Decision Types:** Decisions are categorized as **Structured**, **Semi-structured**, or **Unstructured**.
- **Management Levels:**
    - **Strategic Level:** Handles unstructured decisions (supported by EIS). Examples include mergers or pursuing new product lines.
    - **Managerial Level:** Handles semi-structured decisions (supported by DSS).
    - **Operational Level:** Handles structured decisions (supported by Transaction Processing Systems).

### 4. Components of DSS

A Decision Support System typically consists of four main components:

1. **Data Management:** Includes the database, query facility, data directory, and the extraction of data from internal and external sources.
2. **Model Management:** Includes the model base (strategic, financial, statistical models), model directory, and model execution/integration.
3. **Knowledge-based Management:** A subsystem that supports the other components.
4. **User Interface:** The system that allows users to interact with the system (input/output).

### 5. MSS Modeling

Modeling is a core aspect of MSS, used to simulate reality and predict outcomes.

- **Static vs. Dynamic Models:**
    - **Static Models:** Take a single snapshot of a situation where everything occurs in a single interval (e.g., a buy-vs-make decision).
    - **Dynamic Models:** Represent scenarios that change over time (e.g., a 5-year profit-and-loss projection).
- **Decision Environments:** Models must account for the environment in which decisions are made:
    - **Certainty:** Outcomes are known.
    - **Uncertainty:** Outcomes are unknown; managers may use optimistic or pessimistic approaches.
    - **Risk:** Outcomes have associated probabilities (e.g., a 50% chance of solid growth).
- **Influence Diagrams:** These are used to graphically represent the relationships between variables in a decision problem.
- **Mathematical Models:** MSS employs mathematical programming (linear, integer, non-linear) and simulations to test specific values of decision variables and observe impacts on output variables.

### 6. The Role of the Data Warehouse

The Data Warehouse is described as the "heart" of the informational, DSS processing environment.

- **Foundation:** The data warehouse provides the "raw ingredients," while the DSS provides the tools to manipulate those ingredients.
- **Necessity:** Without a data warehouse, DSS analysts face a "spider web" of unintegrated extracts, leading to a lack of data credibility and low productivity. The warehouse provides a single, integrated source of truth necessary for effective MSS and EIS.

The documents provide extensive information on the designing and implementation of Data Warehouses (DWH) and Decision Support Systems (DSS), primarily contrasting the methodologies of W.H. Inmon (Corporate Information Factory) and Ralph Kimball (Dimensional Modeling).

### 1. Development Methodologies
Designing a data warehouse requires a different lifecycle than traditional operational systems.

*   **The CLDS (Spiral) Methodology:** Inmon argues that while operational systems follow the System Development Life Cycle (SDLC) of requirements $\rightarrow$ design $\rightarrow$ code, the data warehouse follows the reverse, or **CLDS** (Data $\rightarrow$ Program $\rightarrow$ Results $\rightarrow$ Requirements). This is a data-driven "spiral" development methodology where requirements are the *last* thing to be discovered, not the first,.
*   **The Kimball Lifecycle:** This approach outlines a roadmap involving concurrent tracks. It begins with program planning and business requirements, then splits into three concurrent tracks: Technology (architecture and product selection), Data (dimensional modeling and ETL), and BI Applications. These tracks converge at deployment,.

### 2. The Design Process
The sources detail specific steps and philosophies for designing the data models and architecture.

#### Kimball’s Four-Step Dimensional Design Process
Kimball advocates a specific four-step process for designing dimensional models:
1.  **Select the Business Process:** Identify the operational activity (e.g., taking an order, processing a claim) rather than a functional department.
2.  **Declare the Grain:** Establish exactly what a single fact table row represents (e.g., one row per line item on a bill). This is a binding contract on the design.
3.  **Identify the Dimensions:** Determine the "who, what, where, when, why, and how" context associated with the event.
4.  **Identify the Facts:** Identify the numeric measurements that result from the business process event.

#### Inmon’s Data-Driven Design
Inmon’s approach begins with a corporate data model that identifies major subject areas (e.g., customer, product). This involves:
*   **ERD and DIS:** Using Entity Relationship Diagrams (high-level) and Data Item Sets (mid-level) to define keys, attributes, and relationships.
*   **System of Record:** Defining the "best" data in the existing operational environment to map to the data model.
*   **Stability Analysis:** Grouping attributes based on their propensity for change to isolate stable data from volatile data.

### 3. Critical Design Decisions
Regardless of the methodology, specific design decisions are cited as critical for success.

*   **Granularity:** This is the single most important design issue. It refers to the level of detail held in the warehouse.
    *   **Trade-off:** High detail (low granularity) allows for flexible analysis but requires massive storage and resources. Low detail (high granularity) is efficient but limits analysis,.
    *   **Dual Levels:** Most organizations require dual levels of granularity: a "lightly summarized" level for efficient queries and a "true archival" level for detailed analysis.
*   **Partitioning:** Data must be broken into small, manageable physical units (usually by date) to allow for efficient loading, indexing, and archiving. Partitioning is typically done at the application level rather than the system level,.
*   **Time Variancy:** Unlike operational data which is current-valued, DWH data must be time-variant. Every record must be accurate relative to a specific moment in time, often requiring the addition of time elements to keys,.

### 4. Dimensional Modeling Concepts
*   **Star Schemas:** A structure where a central fact table (containing measurements) is surrounded by dimension tables (containing descriptive context).
*   **Fact Tables:** These store performance measurements. They fall into three categories:
    *   **Transaction:** One row per event (e.g., a sale).
    *   **Periodic Snapshot:** One row per period (e.g., monthly account balance).
    *   **Accumulating Snapshot:** One row per lifecycle, updated as the process moves through milestones (e.g., order fulfillment).
*   **Dimensions:** These contain textual context. They should use surrogate keys (integers) rather than operational natural keys to insulate the warehouse from operational changes and improve performance.
*   **Conformed Dimensions:** To ensure integration across the enterprise, dimensions (like Customer or Product) must be standardized and shared across different fact tables.

### 5. Implementation and ETL
The Extract, Transform, and Load (ETL) system is described as the most resource-intensive part of the implementation.

*   **Extraction:** Moving data from legacy systems. This is complex due to the need to minimize disruption to operational systems and handle diverse data formats,.
*   **Transformation:** This involves cleaning data, resolving synonyms/homonyms, and converting data types. It also involves a "time-basis shift" to convert current-value data into historical snapshots,.
*   **Loading:** Data is physically loaded into the presentation area. This often involves bulk loading utilities and must manage indexes and referential integrity,.
*   **Surrogate Key Pipeline:** The ETL system must replace operational natural keys with data warehouse surrogate keys to maintain referential integrity.

### 6. Decision Support Systems (DSS) Implementation
The implementation of DSS relies heavily on the underlying data warehouse structure.
*   **Heuristic Processing:** DSS development is iterative. The analyst operates in a "discovery mode," often stating, "Give me what I say I want, then I can tell you what I really want".
*   **Data Access:** DSS analysts access data through various levels, from highly summarized data marts down to the detailed archival data.
*   **Performance:** Response time in DSS is relaxed compared to operational systems (minutes/hours vs. milliseconds), but it is critical for user productivity during iterative analysis,.

## Decision
![[Pasted image 20250910091253.png]]
- Difference (from bottom -> top) difference in level of management
- **Operational**: Daily decisions drive daily operations, 
	- *Certainty*: Decision made with clear, explicit information
	- Structured: `if something < THRESHOLD then do_something()`
- **Managerial**: 
	- *Risky*: Missing information, ...
	- Decision *support* system: help making decision, not really making it
	- 
- **Strategic**: Important decision affect the entire organization
	- *Uncertainty*: No info
	- Great impact