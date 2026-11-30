# Data Modeling


## Dimensional Modeling

- Support multiple perspective. A perspective correspond to a table
- The table in the center hold all the metrics to be used among all views -> *fact table*

1. Select the business process. 
2. Declare the grain. 
3. Identify the dimensions. 
4. Identify the facts.
### Fact Table

- Each foreign key connects the fact table to a dimension table

- Types of "facts"
	- Additive: Columns that can sum between all dimensions -> valuable insights
	- Semi-additive: A fact is semi-additive if it can be summed across some dimensions but not all.
		- E.g., - You can sum balances across **accounts**. But summing balances across **time** doesn’t make sense → $1,000 today and $1,000 tomorrow ≠ $2,000.
	- Non-additive: opposite of additive, sum does not applicable

- **Granularity**: How detailed are the information to store in the fact table. *What does one row in this fact table represent?*
	- E.g. 
		- **Fine-grained fact table**: each row = one **sales transaction line** (Invoice #123, Product A, Qty=2, $20).
		- **Coarse-grained fact table**: each row = one **daily sales total per store** (Store #1, Date=2024-01-05, Total Sales=$50,000).
		- => The minimum granularity of information, e.g., if the revenue is stored in *1 entry/day* => It is only possible to see total revenue *per month/year/...* but revenue by *hour* is not possible.
	- The granularity must be **explicitly defined** before designing the DW schema, because it determines:
		- What dimensions you need.
		- What facts you can store.
		- What kinds of queries you can support.

### The Rule: “Detail the Dimensions”

In Kimball’s method, **dimensions** are the descriptive “who, what, where, when, how” context around numeric facts. The rule “Detail the Dimensions” means:
- **Dimensions should be fully descriptive**, not just cryptic codes.
- Instead of storing only keys or minimal references, dimensions should include **rich attributes** that let analysts slice, dice, and filter facts meaningfully.  
    - Example: Instead of just `Product_ID`, the **Product dimension** should also have attributes like `Product_Name`, `Category`, `Brand`, `Package_Size`, etc.

👉 Why? Because queries in OLAP are almost always framed in terms of _business language_, not IDs. Analysts want to ask:
- _“Sales by product category and brand?”_
- _“Trend by customer region and age group?”_

### The Role of Surrogate Keys in Detailed Dimensions

Kimball strongly advocates using **surrogate keys (DW-generated integers)** as primary keys in dimensions, instead of relying solely on **natural keys** from source systems.

**Why surrogate keys are preferred**:
1. **Stability**: Natural keys (like `Product_Code`, `Customer_ID`) may change, get reused, or differ across source systems. Surrogate keys stay stable inside the warehouse.
2. **Integration**: Surrogate keys unify data across multiple operational systems. Example: two systems might have different identifiers for the same customer — the surrogate key resolves that.
3. **Slowly Changing Dimensions (SCDs)**:
    - For tracking historical changes (e.g., customer moves city, product changes category), each new version of a dimension row gets a new surrogate key.
    - Fact tables then point to the correct version of the dimension, preserving historical accuracy.
4. **Performance**: Surrogate keys are typically compact integers, which make **joins between fact and dimension tables faster** than joins on long natural keys (e.g., alphanumeric codes).

### Normalization of Data Warehouse - Star -> Snowflake model

## Slowly Changing Dimension

| Type  | Technique                            | What Happens When a Change Occurs                                       | Historical Tracking                             | Best For / Notes                                          | Drawbacks                                                 |
| ----- | ------------------------------------ | ----------------------------------------------------------------------- | ----------------------------------------------- | --------------------------------------------------------- | --------------------------------------------------------- |
| **0** | **Retain Original**                  | Ignore changes — never update the record.                               | ❌ None                                          | “Fixed” attributes (e.g., Date of Birth).                 |                                                           |
| **1** | **Overwrite**                        | Replace old value with new value.                                       | ❌ None (history lost)                           | When only current data matters.                           |                                                           |
| **2** | **Add New Row**                      | Insert new record with new surrogate key; mark old as expired.          | ✅ Full history                                  | Most common type; time-accurate tracking.                 | Create a lot of new data. Suitable if data rarely change. |
| **3** | **Add New Column**                   | Keep both current and previous value in new columns.                    | ⚠️ Limited (1-level history)                    | When only need to compare current vs. last value.         |                                                           |
| **4** | **Mini-Dimension**                   | Split frequently changing attributes into separate “mini-dimension.”    | ✅ Fact table keeps historical link              | For large, volatile dimensions (e.g., customer profiles). |                                                           |
| **5** | **Mini-Dimension + Current Profile** | Type 4 + main dimension stores pointer to current mini-dimension state. | ✅ Fact table for history + main dim for current | Combines current + historical access.                     |                                                           |
| **6** | **Hybrid (1+2+3)**                   | Add new row, overwrite current, and retain previous value column.       | ✅ Full + current + previous                     | For comparing old/current states easily.                  |                                                           |
| **7** | **Dual-Key (Surrogate + Natural)**   | Fact stores both surrogate and natural keys.                            | ✅ Both “as-was” and “as-is”                     | Enables flexible joins: historical & current views.       |                                                           |
***(4)***
- Mini-dimensions can store all possible combinations of the frequently changing attributes. Whenever one changes. The fact table updates the key to a matched record.
- Required a date attribute to track history
- In case of numerical attribute in mini-dimension

***(6)***
- 

***(7)***

- Idea: split pipeline processing in type 6 into multiple pipelines 
- Example
	- Fact table (as type 1 logic) 
	- Product Dimension hold the historical data, (as type 2 logic)
	- Current Product Dimension hold latest current data (as type 3 logic)

| Query Type            | How It Joins                                                                         | Meaning                                                                  |
| --------------------- | ------------------------------------------------------------------------------------ | ------------------------------------------------------------------------ |
| “As was” (historical) | Join on **Surrogate Key** (`Fact.SurrogateKey = Dim.SurrogateKey`)                   | You see the city where the sale actually happened (Hanoi in 2021).       |
| “As is” (current)     | Join on **Natural Key** (`Fact.CustomerID = Dim.CustomerID AND Dim.CurrentFlag='Y'`) | You see all past sales attributed to the customer’s current city (HCMC). |

# Data Warehouse Design


## DWH - DSS design

### General-Purpose DW (Enterprise DW)

- Classic top-down Inmon/Kimball approach
- **Data Warehouse**
	- General-purpose data warehouse: centralized, integrated, historical repository for all organizational data
- **DSS Role:**
	- DSS is built _on top_ of the existing DW, pulling the data it needs.

### DSS-Specific DW (Data Mart)

- Bottom-up
- **Data Mart** = DSS-specific DW, tailored for one problem/domain.

### ***In practice***

- **DW → DSS** (top-down, broad → narrow) is the classic model.
- But **DSS → DW** (bottom-up, build marts for problems) is also common when quick insights are needed.

## Data warehouse architecture

![[Pasted image 20251023131409.png]]

### Components

- **Source Systems** (Databases & Other Data Inputs)
	- operational/OLTP systems
	- _Characteristics:_ highly normalized, volatile, constantly updated.

- **ETL Process**
	- **Extract:** Pull data from multiple, heterogeneous sources.
	- **Transform:** Clean, validate, standardize, integrate (handle inconsistent names, units, formats).
	- **Load:** Insert into the warehouse according to a *dimensional schema (star/snowflake)*.

- “From the operational environment to data warehouse → *data integration*”  

- **Data Warehouse**
	- The **central repository** that stores **integrated, subject-oriented, time-variant, non-volatile** data.
	- Divided conceptually into:
	    - **Data:** actual facts and dimensions (business data).
	    - **Metadata:** descriptions of data meaning, origin, transformations, and structure.
	- Data is stored using **dimensional modeling** — typically **star/snowflake schemas** with **fact tables** (measures) and **dimension tables** (descriptive context).

- **Analytical / Decision Systems**: These are the front-end tools or applications that use the DWH for decision-making:
	- **OLAP (Online Analytical Processing):** roll-up, drill-down, slice & dice of multidimensional data.
	- **DSS (Decision Support Systems):** interactive tools for exploring data, running models, “what-if” scenarios.
	- **EIS (Executive Information Systems):** dashboards for top management.
	- **Data Mining:** discovering hidden patterns (clustering, association, forecasting).
	
	- Each of these draws data **from the same DWH**, ensuring a single version of truth.

### “Backflushing” and “Updates/New Data”

- **Backflushing:** occasionally, derived or corrected data from the warehouse (e.g., analytical summaries, adjusted forecasts) are **sent back to operational databases** for synchronization or operational decision-making.
    
- **Updates/New Data:** The warehouse is updated periodically (batch/stream), but remains _non-volatile_ — old records aren’t overwritten; new versions or new snapshots are added.

## ETL pipeline 

- Read and load only new/updated data.

# Data Warehouse Design + Implementation

The designing and implementation of a data warehouse involves moving from an operational environment to an analytical one, utilizing specific architectural methodologies (primarily Inmon and Kimball), utilizing dimensional modeling, and establishing robust Extract, Transform, and Load (ETL) processes.

### 1. Architectural Approaches

Data warehousing is defined as a collection of subject-oriented, integrated, non-volatile, and time-variant data designed to support management decision-making,. There are two primary architectural schools of thought found in the sources:

- **The Corporate Information Factory (Inmon):** This approach advocates for a normalized, enterprise-wide data warehouse (EDW) that serves as the central repository of atomic data. From this EDW, dependent data marts are created for specific departmental needs. The EDW is characterized by 3rd Normal Form (3NF) structures to ensure data integrity, though this can make direct user querying difficult due to complexity.
- **The Enterprise Bus Architecture (Kimball):** This approach focuses on business processes rather than departments. It advocates for dimensional models (star schemas) that share "conformed dimensions" (common standardized data like Date, Customer, or Product) across the enterprise. This allows separate data marts to logically function as a single integrated warehouse without the need for a massive, centralized physical implementation upfront,.
- **Hybrid Architecture:** Many organizations adopt a hybrid approach where a normalized EDW is used to feed a dimensional presentation area.

### 2. Design Methodology

The sources detail specific processes for designing the warehouse, emphasizing that requirements must drive the design, not just available source data.

**The Four-Step Dimensional Design Process (Kimball)**

1. **Select the Business Process:** Identify a specific operational activity (e.g., Taking Orders, Processing Claims) rather than a business department.
2. **Declare the Grain:** Determine exactly what a single row in the fact table represents (e.g., one row per line item on a bill). This is considered the most critical design step,.
3. **Identify the Dimensions:** Determine the "who, what, where, when, why, and how" context associated with the event,.
4. **Identify the Facts:** Select the numeric performance measurements (e.g., quantity sold, dollar amount) that result from the business process event,.

**Data-Driven Methodology (Inmon)** In contrast to the requirements-driven "Waterfall" SDLC used in operational systems, data warehouse development often follows a "Spiral" or **CLDS** (reverse SDLC) lifecycle,. This approach begins with understanding available data, integrating it, and then iteratively refining requirements based on discovery.

### 3. Data Modeling Techniques

The implementation relies heavily on how data is structured for performance and understandability.

- **Dimensional Modeling:** This technique packages data into two types of tables:
    - **Fact Tables:** Large tables containing numeric performance measurements. They are the primary target of computations.
    - **Dimension Tables:** Tables containing the descriptive textual context of the business. They provide entry points and labeling for analysis,.
- **Star Schema vs. Snowflake Schema:**
    - **Star Schema:** A central fact table surrounded by denormalized dimension tables. This is preferred for performance and simplicity,.
    - **Snowflake Schema:** A structure where dimensions are normalized into multiple related tables. This is generally discouraged in the presentation layer as it increases complexity and reduces performance,.
- **Granularity:** The sources emphasize storing data at the lowest possible level of detail (atomic grain). High granularity (summary data) limits flexibility, while low granularity (atomic data) allows for answering unforeseen queries,.
- **Surrogate Keys:** It is recommended to replace operational "natural keys" with system-generated integers (surrogate keys) to insulate the data warehouse from changes in source systems and to improve performance,.

### 4. Implementation and ETL (Extract, Transform, Load)

The ETL system is described as the most resource-intensive part of the implementation, potentially consuming up to 80% of development resources.

- **Extraction:** Data is pulled from disparate operational source systems (legacy systems, ERPs, Web logs),.
- **Transformation (Cleaning and Conforming):**
    - **Integration:** Inconsistent data from various sources (e.g., gender encoded as 'M/F' in one system and '1/0' in another) must be standardized,.
    - **Data Quality:** Screens must be implemented to filter errors, deduplicate records, and validate relationships,.
    - **Conformed Dimensions:** Creating shared dimensions across different fact tables to ensure valid integration across the enterprise.
- **Loading:**
    - **Initial vs. Incremental:** Implementation requires strategies for the massive one-time historic load versus the ongoing incremental updates.
    - **Slowly Changing Dimensions (SCD):** Techniques to handle how attribute data changes over time. Common types include Type 1 (overwrite), Type 2 (add a new row to track history), and Type 3 (add a new column).

### 5. Specialized Design Considerations

- **Enterprise Bus Matrix:** A tool used to plan the warehouse by mapping business processes (rows) against shared dimensions (columns) to identify commonality and plan implementation order,.
- **Factless Fact Tables:** Tables used to track events that have no numeric metrics (e.g., student attendance) or coverage (e.g., products on promotion that did not sell),.
- **Accumulating Snapshots:** A specific type of fact table used for workflow processes (like order fulfillment or claims processing) where a single row is updated as the process moves through milestones,.

# Popular ETL tools

### **1. SSIS (SQL Server Integration Services)**
- **Vendor**: Microsoft
- **Type**: On-premises / Windows-based ETL tool
- **Key Features**:
  - Part of Microsoft SQL Server ecosystem
  - Visual drag-and-drop interface for building data pipelines
  - Strong integration with SQL Server, Azure, and other Microsoft products
  - Extensive built-in transformations and connectors
  - Can be deployed on-premises or in Azure (via Azure Data Factory's lift-and-shift)
### **2. OpenTalend (Talend Open Studio)**
- **Vendor**: Talend (Open Source)
- **Type**: Open-source data integration platform
- **Key Features**:
  - Free, open-source ETL/ELT tool with graphical development interface
  - Generates Java/Spark code for jobs
  - Connects to various sources and targets
  - Community-supported version; enterprise version available with additional features
  - Part of broader Talend Data Fabric platform



### **3. Xplenty**
- **Vendor**: Xplenty
- **Type**: Cloud-native, low-code ETL/ELT platform
- **Key Features**:
  - Simple drag-and-drop interface for building data pipelines
  - Focus on ease of use and quick deployment
  - Pre-built connectors for popular cloud apps, databases, and data warehouses
  - Handles transformations, scheduling, and monitoring
  - Fully managed service



### **4. Informatica PowerCenter**
- **Vendor**: Informatica
- **Type**: Enterprise-grade data integration platform
- **Key Features**:
  - Industry-leading ETL tool for large enterprises
  - Metadata-driven architecture with strong governance
  - Supports complex transformations, high-volume processing
  - Extensive connectivity options
  - Part of broader Informatica Intelligent Data Management Cloud
  - Known for reliability and scalability

### **5. IBM InfoSphere DataStage**
- **Vendor**: IBM
- **Type**: Enterprise ETL tool
- **Key Features**:
  - Part of IBM's InfoSphere Information Server suite
  - Parallel processing engine for high-volume data
  - Graphical job design with parallel and server editions
  - Strong integration with IBM ecosystem (Db2, Netezza, etc.)
  - Supports both on-premises and cloud deployments
  - Focus on complex, large-scale enterprise data integration

### **Comparison Summary**

| **Tool** | **Primary Strength** | **Deployment** | **Best For** |
|----------|----------------------|----------------|--------------|
| **SSIS** | Microsoft ecosystem integration | On-prem/Cloud | Organizations invested in Microsoft stack |
| **OpenTalend** | Open-source flexibility | On-prem/Cloud | Budget-conscious teams needing open-source ETL |
| **Xplenty** | Ease of use, quick setup | Cloud-native | Small to mid-sized businesses, rapid deployment |
| **Informatica** | Enterprise-scale, governance | On-prem/Cloud | Large enterprises with complex data needs |
| **IBM DataStage** | High-volume parallel processing | On-prem/Cloud | IBM shops, financial/regulated industries |

**Note**: Modern trends are shifting toward **ELT** (Extract-Load-Transform) and **data pipeline orchestration** tools (like Apache Airflow, dbt, Fivetran), but these traditional ETL tools remain widely used in enterprise environments.

# OLAP Types

**ROLAP, MOLAP, and HOLAP are three ways to implement OLAP, differing in where data and aggregates are stored.**
	
- **ROLAP** keeps all data in relational tables and computes aggregations using SQL. It scales well but can be slow.
    
- **MOLAP** stores data in precomputed multidimensional cubes, giving extremely fast queries but limited scalability.
    
- **HOLAP** stores aggregated data in cubes and detailed data in relational tables, balancing performance and scalability.
    

|Feature|ROLAP|MOLAP|HOLAP|
|---|---|---|---|
|Storage|Relational tables|Multidimensional cubes|Both|
|Query speed|Medium to slow|Very fast|Fast for summaries|
|Scalability|Very high|Limited|High|
|Data freshness|High|Lower|Medium|
|Typical use|Big data warehouses|Financial analytics|Enterprise BI|