# **Lecture 1: Introduction**
## **Data Warehouse (DWH) Overview**
---
- Problems to traditional manual approach
- Architected environment
- DWH definition, benefits, characteristics, architecture, use cases, products
---
- **Definition:** A central repository of information utilized for analysis to support informed decision-making. It is not a technology, but an architecture.
- **Benefits:** Implementation provides strong data consistency, facilitates better business decisions, offers easier access to enterprise data, creates a single source of data documentation, and ensures independence from operational systems.
---
- **Characteristics (Inmon's view):**
	1. **Subject-oriented:** Unlike operational systems organized around applications (e.g., auto, life, casualty insurance), the DWH organizes data around major subjects (e.g., customer, policy, premium, claim).
	2. **Integrated:** This is the most important aspect. Data from disparate sources (e.g., mainframe, web logs) must be unified in encoding (e.g., gender as m/f vs. 1/0), naming conventions, and physical attributes before entering the warehouse.
	3. **Non-volatile:** Operational data is regularly updated (record-by-record manipulation). DWH data is loaded en masse and accessed but not updated in the general sense; it remains stable to preserve history.
	4. **Time-variant:** Every record in the DWH is accurate relative to a specific moment in time (using timestamps or date keys), allowing for historical analysis (e.g., 5–10 years), whereas operational data usually reflects current values (e.g., 60–90 days).
---
- **Architecture:** The general architecture consists of three tiers: (1) a bottom tier (databases/inputs), (2) a middle tier (ETL and the warehouse storage), and (3) a top tier (front-end tools for OLAP, DSS, EIS, and Data Mining).
	- **Inmon’s Corporate Information Factory (CIF):** Inmon expands this into four levels: (1) Operational, (2) Atomic/Data Warehouse (integrated, historical primitive data), (3) Departmental (Data Marts), and (4) Individual.
- **Kimball’s Bus Architecture:** Kimball contrasts with Inmon by arguing against a massive, centralized normalized warehouse. Instead, he advocates for the **Enterprise Data Warehouse Bus Architecture**, where the DWH is a congruence of dimensional models tied together by **conformed dimensions**.
---
- **Usage Scenarios:** Warehouses are used for data analytics, data mining, machine learning, Business Intelligence (BI), and ad-hoc querying.
- **Products:** Common market products include Google BigQuery, Snowflake, Amazon Redshift, Teradata, Oracle 12c, and IBM Infosphere.
## **Decision Support System (DSS) Overview**
---
- Use-cases 
- About decision making
- DSS
---

- **Necessity:** DSS helps improve computation performance, enhance productivity, boost decision-making quality, and overcome human limitations in processing and storing information.
- **Definition:** A system that takes inputs regarding a decision-making process and provides the necessary information to make a selection among options.
- **Analysis Techniques:**
	- **What-if Analysis:** Determines the impact of changing a variable or assumption.
	- **Sensitivity Analysis:** Observes the impact of repeatedly changing one variable.
	- **Goal Seek Analysis:** Calculates necessary inputs to achieve a specific target goal.
	- **Optimization Analysis:** Finds the optimum value for a target variable by changing other variables repeatedly.
---
- **Components:** The main components include knowledge base management, model management, data management, and the user interface.
- **Relationship with DWH:** The Data Warehouse provides the "raw ingredients," while the DSS acts as the "tools that manipulate the ingredients". Inmon notes that the DWH is the foundation of all DSS processing.
- **Evolution:** DSS evolved from the "spider web" of extracts in legacy systems, which caused data credibility crises (e.g., Marketing reports +10% revenue while Finance reports -15% because of different data extracts). The DWH solves this by providing a "single version of the truth"

---

# **Lecture 2: OLTP vs. OLAP and Dataset Investigation**

### **OLTP (On-Line Transactional Processing)**
    
- **Focus:** Operational processing centered on high volumes of day-to-day transactions.
- **Operations:** Heavily utilizes data manipulation (SELECT, INSERT, UPDATE, DELETE) for tasks like adding products to a cart or updating prices.
- **Characteristics:** Prioritizes fast, simple query processing, data integrity in multi-access environments, and maintains current, detailed data in high normal forms.
- **Performance:** Requires fast response times, typically less than 1 second.
- **User Base:** Clerks, DBAs (DB Administrator), and database professionals managing day-to-day operations.
- **Access Pattern:** Accesses a single unit (record) at a time. The user usually knows the specific key (e.g., "Find Order #12345").
- **Concurrency:** Must handle thousands of concurrent users modifying data simultaneously while maintaining ACID (Atomicity, Consistency, Isolation, Durability) properties,.

- **Kimball’s Perspective:** Operational systems are "where you put the data in." They are optimized for processing transactions quickly (one record at a time) and maintaining the most current state of data. 
	- **(The Kitchen):** This is the back room where raw data (ingredients) is processed. It is optimized for throughput, consistency, and safety. You do not want customers wandering into the kitchen because it is chaotic, dangerous, and not designed for presentation.
### **OLAP (On-Line Analytical Processing)**
    
- **Focus:** Informational processing and analysis with a lower volume of transactions.
- **Operations:** Focuses on data selection (SELECT) for tasks like reporting total sales or identifying VIP customers.
- **Characteristics:** Involves complex, aggregated queries requiring data integration and quality; Subject-oriented, historical, summarized, and often denormalized (Star/Snowflake schemas)
- **Performance:** Response times are less critical and may range from hours to days.
- **User Base:** Knowledge workers such as managers, executives, and analysts.
- **Access Pattern:** Accesses massive sets of records at a time. A single query might scan millions of rows to answer a question like "What were the total sales for the Southern region in 2023?".
- **Concurrency:** Serves fewer users (managers/analysts) who are retrieving data (Read-Only) rather than writing it.

- **Kimball’s Perspective:** The DW/BI system is "where you get the data out." It is optimized for high-performance queries that scan thousands of records to compress them into an answer set.
	- **(The Dining Room):** This is the presentation area where data is served to the users. It is designed for comfort, ease of use, and service. The data (food) is presented in a way that is appealing and easy to consume (menu/reports),.
### **Data Characteristics**

|Feature|Transactions (OLTP)|Analytics (OLAP/DSS)|
|:--|:--|:--|
|**Volatility**|**Volatile.** Data is constantly updated, inserted, and deleted record-by-record. Values change as business conditions change (e.g., a bank balance updates immediately after a withdrawal),.|**Non-Volatile.** Data is loaded en masse and accessed but not updated. It represents a stable snapshot of the past that cannot be changed,.|
|**Time Horizon**|**Current.** Reflects the state of the business "right now." It typically retains data for only 60 to 90 days to maintain speed.|**Historical.** Reflects the state of the business over a long horizon (5 to 10 years). It allows for time-variant analysis (e.g., this year vs. last year).|
|**Granularity**|**Detailed/Primitive.** Stores data at the lowest level of detail required for operations. It is "primitive" data used to run the company,.|**Summarized/Derived.** Contains both detailed (atomic) data and summarized data (aggregations) to speed up analysis. It is "derived" data used to manage the company,.|
|**Integration**|**Unintegrated.** Data formats and naming conventions vary between different applications (e.g., one app uses "m/f" for gender, another uses "1/0").|**Integrated.** Data is cleaned, reformatted, and unified so that a single entity (like a Customer) is defined consistently across the enterprise.|

### **Data Modeling and Structure**

- **OLTP (Normalized):**
    - Uses **Entity-Relationship (ER) models** and **Third Normal Form (3NF)**.
    - **Why?** This structure removes data redundancy. By dividing data into many discrete tables, a transaction (like an address change) only needs to update one record in one place. This optimizes **write** performance and ensures data consistency,,.
- **OLAP (Dimensional):**
    - Uses **Star Schemas** and **Dimensional Modeling**.
    - **Why?** Normalization is disastrous for analytics because it requires complex joins across hundreds of tables. Dimensional modeling creates simple, symmetric structures (Fact and Dimension tables) that are optimized for **read** performance and are intuitive for business users to understand,.

### **Summary: Why the Split is Necessary**

Early database theory attempted to serve both purposes with a single database. This failed because the processing characteristics are fundamentally different. A query analyzing 5 years of sales history would lock rows in the database, preventing a clerk from processing a current sale. Therefore, the modern architecture strictly separates **Operational (OLTP)** systems from **Analytical (OLAP/Data Warehouse)** systems to ensure both efficiency and data credibility,.
### **Dataset Investigation**
    
- **WHAT:** Understanding the data objects (columns, tables) and business meaning. For example, identifying sales markets based on a database schema,.
- **WHEN:** Understanding data periods, such as operation time or sales periods, by querying minimum and maximum dates (e.g., `MIN([OrderDate])`).
- **HOW:** Understanding data relationships (dependencies) and business models. This involves analyzing table dependencies (e.g., Foreign Keys) to see how tables like `Sales.Customer`, `Sales.Store`, and `Person.Person` link together.
- **WHY:** Understanding the semantics behind rules and formulae. For instance, investigating why specific IDs (like `CustomerID` or `SalesPersonID`) exist in a Sales Order Header table to consolidate hypotheses about business processes.
  
- **Inmon’s Warning:** Merely pulling data from the legacy environment without investigation and integration achieves little. Legacy data is often unintegrated and undocumented. One must investigate to resolve encoding inconsistencies (e.g., pipeline measured in inches vs. centimeters) before loading.

---

# **Lecture 3: Data Warehouse Design**

## **Dimensional Data Modeling**
    
- **Concept:** A design technique that seeks to present data in a standard, intuitive framework that allows for high-performance access. It contrasts with Entity-Relationship (ER) modeling by focusing on analytics rather than operations.
- **Data modeling:** 
	- DWH architecture
	- Integrated data
	- importance to modeling
- **Operations:** Operational vs. analytical modeling / ER modeling vs. Dimensional modeling
	- **Drill Down/Roll Up:** Navigating among levels of data ranging from the most summarized (up) to the most detailed (down),.
	- **Slice & Dice:** Selecting a specific subset of a multidimensional array (e.g., specific time or location) for analysis.
- **Schemas:** Dimensional modeling
	- **Star Schema:** A relational database implementation where a central fact table is connected to dimension tables,.
	- **OLAP Cubes:** Dimensional models implemented in multidimensional database environments.
## **Data Warehouse Design Approach**

- **Kimball’s Philosophy (bottom-up):** Dimensional modeling is the dominant technique for DWH presentation. It prioritizes **simplicity** and **performance**. 
- **Four-Step Design Process (Kimball):**
	1. **Select the Business Process:** Do not focus on functional departments (e.g., Marketing); focus on processes (e.g., Orders, Claims).
	2. **Declare the Grain:** Determine what a single fact table row represents (e.g., one row per line item on a bill). This is the most critical step.
	3. **Identify Dimensions:** The "who, what, where, when, why" context.
	4. **Identify Facts:** The measurements (usually numeric) resulting from the process.
- Collaborative Dimensional Modeling (CDM) is an agile, business-focused approach to designing data warehouses, led by the Kimball Group, that involves data modelers working interactively with Subject Matter Experts (SMEs) in workshops to create user-friendly dimensional models (star schemas) from facts (measures) and dimensions (context) for faster, clearer business intelligence. 

## **Table Types**
    
- **Fact Table:** Stores performance measurements (facts) resulting from business events. Facts are typically numeric and additive.
- **Dimension Table:** Contains the textual context (the "who, what, where, when") associated with business events. These often contain hierarchical relationships.
## **Slowly Changing Dimensions (SCD)**

- **Concept:** Dimensions that handle data attributes changing over time (history preservation). These dimensions are relatively static, but attributes do change (e.g., customers move, products are recategorized).
- **Type 0 (Retain Original):** No updates; attributes like Date of Birth never change.
- **Type 1 (Overwrite):** Old values are replaced with new ones; history is lost.
- **Type 2 (Add New Row):** A new record is added for the change, often using surrogate keys and validity dates (`ValidFrom`, `ValidTo`) to preserve history.
- **Type 3 (Add New Attribute):** A new column is added to track changes (e.g., `CurrentValue` and `PreviousValue`).
- **Type 4 (Add Mini-Dimension):** Frequently changing attributes are separated into a "mini-dimension" to handle rapid growth.
- **Type 5:** Adds a mini-dimension plus a Type 1 outrigger.
- **Type 6:** Combines Types 1, 2, and 3 (Type 1 attributes added to Type 2 dimension).
- **Type 7:** Dual Type 1 and Type 2 dimensions.
---

# **Lecture 4: ETL and Data Integration Challenges**

## **ETL (Extract, Transform, Load) Overview**
		
- **Process:** Involves extracting data from sources, transforming it (cleaning, conforming), and loading it into the warehouse.
	- The ETL system is the "kitchen" of the DWH—it processes raw ingredients (data) into a meal (information). It consumes a disproportionate share of development time (often 80%).
- **ETL vs. ELT:** A choice between transforming before loading (ETL) or loading raw data and transforming inside the target (ELT).
- **Refresh Strategies:** Methods include 
	- Snapshots: periodically take a **full copy** of the source table and compare it with the previous snapshot.
	- Application code triggers: The **source application** explicitly flags or writes changes.
	- Log/audit files: Use the **database transaction log or audit log** to see what changed.
	- Timestamp-based updates: Each row has a column like `last_updated`. ETL loads `last_updated > last_run_time`
	- User defined: define custom logic for detecting change.
- **Tools:** Common tools include SSIS, Talend, Pentaho, and Informatica.
## **Key Subsystems (Kimball):**

- **Surrogate Key Generation:** Do not use operational keys (natural keys) as primary keys in the DWH. Use sequentially assigned integers (surrogate keys) to buffer the DWH from operational changes and support SCD Type 2.
- **Change Data Capture (CDC):** detecting what changed in the source to avoid reloading entire databases. Methods include timestamps, log scraping, or diff comparisons.
## **Data Integration**

- **Issues:**
	- **Heterogeneity:** Different DBMSs, file formats, and communication protocols.
	- **Semantic Ambiguity:** Concepts may be modeled differently (e.g., "Departure Time" vs. "Gate Time").
	- **Instance Representation:** The same data instance may appear differently (e.g., "Newark Liberty" vs. "Newark Liberty, NJ, US").
	- **Inconsistency:** Data values may conflict across different sources (e.g., different arrival times for the same flight recorded in different systems),.
	- **Data conflicts** E.g., data types, values, format, unit, precision
	- **Redundancy:** duplicates
	- **Constraints violation** E.g., primary key constraints, semantic constraints 
	- **Data quality** E.g., accuracy, completeness, uniqueness, timeliness, consistency
	- Integration requires schema alignment (linking) and record linkage.
- **Architecture:**
	- **Schema Alignment:** Creating a mediated schema and attribute matching.
	- **Record Linkage:** Identifying records that refer to the same distinct entity across sources.
	- **Data Fusion:** Resolving conflicting values to avoid mis-typing or out-of-date information.
- **Data warehouse monitoring**
- **Data profile**
- **Conformed Dimensions:** The "secret sauce" of the Bus Architecture. If two fact tables (e.g., Inventory and Sales) share a dimension (e.g., Product), that dimension must be identical or a strict subset (shrunken) to allow **Drill-Across** reporting. Without conformed dimensions, the DWH becomes a set of isolated stovepipes.
---
## **Data Quality**
    
- **Dimensions:** Quality is measured by accuracy, completeness, uniqueness, timeliness, validity, and consistency.
- **Problems:** Errors can stem from data entry, changes to source systems, data migration, and external data.
- **Management:** Involves launching a quality program, assessing data, cleaning data, and monitoring improvements.
- **Impact:** Poor quality leads to lost revenue and credibility. Problems arise from data entry errors, migration issues, and external data.
- **Audit Dimension:** A special dimension added to fact tables to track metadata context (e.g., data quality indicators, ETL version, time of extract) for every fact row loaded.
---

# **Lecture 5: Data Mining**

## **Overview**
- **Definition:** The process of discovering interesting patterns and knowledge from large amounts of data.
- **Functionality:** Divided into **Descriptive tasks** (characterizing properties of data) and **Predictive tasks** (performing induction to make predictions).
- **Patterns:** Includes class descriptions, frequent patterns, associations, classification, clustering, and outlier analysis.
	- **Data characterization**: summarizes the data of the class under study (often called the target class) in general terms
	- **Data discrimination**: compares the target class with one or a set of comparative classes (often called the contrasting classes)
- **Relation to DWH:** The DWH provides the cleansed, integrated, historical foundation necessary for mining. Inmon describes "Exploration Warehousing" as a specialized structure for this purpose, often used to feed data mining tools.
---
- **Data dispersion**: Range, Quartiles, Interquartile range, Five-number summary, Boxplots, Variance, Standard deviation.
- **Graphic displays:** Bar charts, Pie charts, Line charts, Quantile plots, Quantile-quantile plots, Histogram, Scatter plots.
---
### **Data Pre-processing**
- **Necessity:** Real-world data is dirty. Tasks include cleaning (filling missing values), integration (handling redundancy), and reduction (dimensionality reduction).
	- **Data quality:** Accuracy Completeness Consistency Timeliness Believability Interpretability
- **Cleaning:** Handling missing values (ignoring tuples, filling manually, using means/medians) and noisy data (binning, regression, clustering),.
- **Integration:** Addressing entity identification problems and redundancy (correlation analysis).
- **Reduction:** Dimensionality reduction (PCA, wavelets) and numerosity reduction (histograms, sampling).
- **Transformation:** Smoothing, Attribute construction, Aggregation, Normalization, Discretization, Concept hierarchy generation for nominal data
	- Skewed data normalization

### **Techniques**
- **Classification:** A two-step process involving learning (building a model) and classification (predicting labels). Examples include IF-THEN rules, decision trees, and neural networks,. Evaluation metrics include confusion matrices, precision, recall, and F-score.
- **Clustering:** Grouping objects so that objects within a cluster are similar to each other and dissimilar to those in other clusters. Methods include:
	- **Partitioning:** K-means, K-medoids.
	- **Hierarchical:** Agglomerative and Divisive.
	- **Density-Based:** DBSCAN (uses radius `eps` and minimum points `MinPts`).
	- **Grid-Based:** STING, CLIQUE.
- **Association Rules:** Finding relationships between variables (e.g., Market Basket Analysis). Interestingness is measured by **Support** (frequency), **Confidence** (probability of Y given X), and **Lift** (correlation). Algorithms include Apriori and FP-growth.
- **Regression:** Predicting continuous-valued functions (e.g., Simple Linear Regression $Y = a + bX$ or Multiple Linear Regression),.

---

# **Lecture 6: Management Support Systems**

### **Management & Decision Making**

- **Management:** Defined as a process to achieve organizational goals using resources; primarily revolves around decision-making.
- **Process:** The decision-making process consists of four phases: (1) **Intelligence** (identifying problems), (2) **Design** (constructing a model), (3) **Choice** (selecting a solution), and (4) **Implementation** (executing the decision). Systems like DSS and MIS support specific phases.
- **Factors:** Decision making is affected by trends like increasing technology, competition, and structural complexity.
- **Decision Styles:** Decision-makers are categorized by personality colors (Green: communicative/creative; Red: focused/leaders; Yellow: detail-oriented; Blue: analytical/introspective),. Gender, cognitive style, decision style 

### **Management Support Systems (MSS)**
    
- **Definition:** The application of technology to support management tasks.
- **Influence Diagrams:** Tools used to map relationships between decision variables (rectangles), uncontrollable variables (circles), and result variables (ovals).
### **Decision Support Systems (DSS)**

- **Characteristics:** Supports individuals/teams, used repeatedly, uses objective/subjective data, and aims for effectiveness rather than just efficiency.
- **Components:**
	- **Data Management:** Includes the database, query facility, and data directory.
	- **Model Management:** Includes the model base (strategic, tactical models) and model execution.
	- **User Interface:** The hardware and software allowing user interaction.
- **Classifications:** DSS can be text-oriented, database-oriented, spreadsheet-oriented, solver-oriented, or rule-oriented.

- **Inmon’s View:** The DWH is the heart of DSS processing. Operational systems (primitive data) serve clerical needs; DSS (derived data) serves managerial needs.
- **Architecture:** DSS allows for "What-if" analysis, sensitivity analysis, and goal seeking.
### **Modeling in MSS**
    
- **Static vs. Dynamic:** Static models take a single snapshot (e.g., make vs. buy), while dynamic models represent scenarios changing over time (e.g., 5-year profit projection).
- **Knowledge Categories:** Decisions are made under conditions of **Certainty** (outcomes known), **Risk** (probabilities known), or **Uncertainty** (outcomes unknown).
- **Influence Diagrams:** Visualizing relationships between decision variables, uncontrollable variables, and outcomes.
- **Risk vs. Uncertainty:**
	- **Risk:** Outcomes have known probabilities (can be modeled).
	- **Uncertainty:** Outcomes are unknown (cannot be modeled easily).