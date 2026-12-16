Research Log

Student Name:Uhoranayezu Tertullien  
Student ID: 29776  
Group: I  
Project Name: Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor  

---

1. Background Research: The Problem
Off-grid solar micro-grids are a critical solution for electrifying rural areas in Rwanda. However, a major challenge faced by operators is the lifespan and reliability of Battery Banks. Literature indicates that discharging a battery below 20% State of Charge (SOC) or operating it above 45°C drastically reduces its State of Health (SOH). 

Furthermore, micro-grid operators often use manual cash collection, leading to revenue leakage. Research suggests that automated, prepaid smart metering (top-ups) increases revenue collection efficiency by up to 90%.

Sources Consulted:
   International Renewable Energy Agency (IRENA). (2023). Off-grid Renewable Energy Statistics. 
  World Bank. (2022). Mini Grids for Half a Billion People: Market Outlook and Handbook for Decision Makers.

---

2. Technology Stack Justification
For the database and application layer, we evaluated several tools before making a final decision.

Database: Oracle Database (21c Express Edition)
Why we chose it: Oracle is the industry standard for enterprise relational databases. It supports advanced PL/SQL features (Packages, Compound Triggers, Bulk Collect) which were required for Phases 5 and 6.
Alternative considered: MySQL / PostgreSQL. While easier to set up, they lack Oracle's robust, built-in PL/SQL programming environment and PDB (Pluggable Database) architecture.

Data Visualization & Innovation: Python + Streamlit
Why we chose it: We needed a tool that could interactively display our Oracle data and bypass manual SQL queries. Streamlit is a free, open-source Python library that creates beautiful web dashboards with minimal code.
Alternative considered: Oracle APEX. APEX is powerful but requires complex configuration inside the Oracle environment. Streamlit was faster to build and easier to connect using the `oracledb` library. Power BI was also considered, but the free desktop version makes live sharing difficult.

---

3. Data Quality Research (Phase 4)
Before designing the database, we researched how to handle messy CSV data. The raw dataset contained several issues:
Unit of measurement strings: Values like `2.95 kWh` were stored as text. We researched Oracle string manipulation functions and used `REPLACE()` and `TO_NUMBER()` to fix them.
Currency formatting: Values like `$0.25` prevented mathematical calculations. We stripped the dollar sign using `REPLACE()`.
Casing inconsistencies: Zones like `rubavu zone a` and `Rubavu Zone A` were treated as different entities. We resolved this by using the `LOWER()`, `TRIM()`, and `UPPER()` functions during the staging phase.

---

4. Security Research (Phase 6)
Security was a major focus. We researched the OWASP Top 10 vulnerabilities and identified **SQL Injection** as a primary risk for database applications.

Research finding: Concatenating user input directly into SQL queries (e.g., `SELECT FROM users WHERE name = '" + user_input + "'`) is dangerous.
Implementation:** We researched Oracle's Bind Variables and used `EXECUTE IMMEDIATE ... USING` in our PL/SQL procedures to ensure all inputs are treated as literal strings, not executable code.

Additionally, we researched database auditing. We found that standard triggers can cause audit logs to roll back if a transaction fails. To solve this, we researched Compound Triggers and Autonomous Transactions (`PRAGMA AUTONOMOUS_TRANSACTION`), which ensure that denied actions are permanently logged even when the main transaction is rejected.

---

5. Performance Tuning Research (Phase 7)
To ensure the database remains fast as it grows to millions of rows, we researched indexing and SQL Tracing.
TKPROF: We learned how to use `ALTER SESSION SET SQL_TRACE` and the `tkprof` command-line tool to analyze query execution plans. 
Indexes: We researched the difference between a `TABLE ACCESS FULL` and an `INDEX RANGE SCAN`. We discovered that Oracle does not automatically index Foreign Keys, so we manually created indexes for all FK columns to speed up JOINS.

---

 6. Future Research Directions
If this project were to continue, the next step would be researching **predictive analytics**. By analyzing historical `charge_cycles` and `battery_temp_c` data, we could train a Machine Learning model (using Oracle Machine Learning or Python) to predict exactly when a battery bank will fail, allowing the company to replace it before a power outage occurs.