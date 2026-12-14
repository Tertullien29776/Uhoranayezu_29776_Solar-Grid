Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

Course: INSY 8311 — Database Development with PL/SQL

Institution: Adventist University of Central Africa (AUCA) — Faculty of Information Technology

Academic Year: 2026–2027 (Semester I)

Instructor: Eric Maniraguha

Student Name: Uhoranayezu Tertullien

Student ID: 29776

Group: I

1. Project Overview & Problem Statement

Decentralized off-grid solar micro-grids provide vital electricity access to rural and peri-urban communities, yet operators frequently struggle with revenue leakage, manual prepaid credit reconciliation, and unexpected battery bank failures. When prepaid meter consumption is not accurately matched against customer balances—or when battery State of Health (SoH), temperature, and Depth of Discharge (DoD) degrade undetected—communities face unscheduled blackouts and costly equipment replacements.

The Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor is an Oracle PL/SQL database system designed to automate prepaid energy billing, track smart meter consumption logs, monitor battery telemetry in real time, and trigger proactive maintenance and low-credit alerts.

2. Project Objectives

Automated Prepaid Billing & Metering: Track customer prepaid balances, tariff rates, top-up transactions, and interval energy deductions accurately.

Battery Health & Telemetry Diagnostics: Store and evaluate periodic battery bank telemetry—including voltage, current, temperature, State of Charge (SoC), Depth of Discharge (DoD), State of Health (SoH), and cumulative charge cycles.

Proactive Alerting & Maintenance: Automatically detect and log operational exceptions such as low prepaid credit, disconnected meters, thermal spikes, and degraded battery health.

Data Integrity & Auditability: Enforce strict relational constraints (3NF), PL/SQL business rules, triggers, and transaction audit trails across the entire micro-grid lifecycle.

3. Target Users & Stakeholders

Stakeholder

Role in System

Micro-Grid Operator / Admin

Manages customer onboarding, configures tariffs, monitors prepaid balances, and reviews system-wide energy and revenue reports.

Field Maintenance Technician

Monitors battery health telemetry (SoH, SoC, temperature) and responds to hardware or relay maintenance alerts.

Prepaid Micro-Grid Customer

Purchases prepaid energy top-ups and consumes electricity tracked via an assigned smart meter.

4. Technical Stack

Database Engine: Oracle Database 21c Express Edition (XE) — Pluggable Database (a_29776_tertullien_solar_db)

Procedural Language: Oracle PL/SQL (Packages, Procedures, Functions, Triggers, Cursors)

Development & Admin Tools: Oracle SQL Developer, SQL*Plus / SQLcl, Oracle Enterprise Manager (EM) Express

Version Control & Documentation: Git & GitHub, Markdown, Mermaid / Draw.io (BPMN & ERD diagrams)

5. Planned Capstone Roadmap

Phase

Milestone

Key Deliverables

Phase 0

Repository & Scope Setup

GitHub repository initialization, folder structure, problem statement, and initial README.md

Phase I

Business Process Modeling

Domain workflows, actor interactions, and BPMN/UML process diagrams

Phase II

Data Sourcing & Logical Design

Anonymised 500-record dataset (raw_microgrid_data_500.csv), dataset card, 3NF normalization, ERD, and data dictionary

Phase III

Database (PDB) Creation

Oracle PDB creation, admin user setup, custom tablespaces, archive log analysis, and EM Express verification

Phase IV

Physical Schema & Data Ingestion

DDL table creation, constraints, indexes, data cleaning, and loading scripts

Phase V

PL/SQL Programming & Automation

Stored procedures, functions, packages, triggers, and automated billing/alert logic

Phase VI

Testing, Analytics & Final Reporting

End-to-end verification tests, analytical queries, and final capstone presentation

6. Repository Structure

├── README.md
├── data/
│   ├── dataset_card.md
│   └── raw/
│       └── raw_microgrid_data_500.csv
├── docs/
│   ├── process/
│   │   └── business_process.md
│   └── design/
│       ├── data_dictionary.md
│       ├── erd.png
│       └── normalization.md
├── database/
│   ├── setup/
│   │   ├── 01_create_pdb.sql
│   │   ├── 02_create_user.sql
│   │   ├── 03_tablespaces.sql
│   │   ├── 04_archive_log.sql
│   │   └── 05_verify.sql
│   ├── schema/
│   └── plsql/
└── screenshots/
Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

Course: INSY 8311 — Database Development with PL/SQL

Institution: Adventist University of Central Africa (AUCA) — Faculty of Information Technology

Academic Year: 2026–2027 (Semester I)

Instructor: Eric Maniraguha

Student Name: Uhoranayezu Tertullien

Student ID: 29776

Group: I

Current Milestone: Phase I — Business Process Modeling

1. Phase I Overview

Phase I defines the operational workflows, system boundaries, participating actors, and business rules for the Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor. Before designing relational tables or writing PL/SQL procedures, this phase maps how prepaid electricity billing, smart meter telemetry, and battery health diagnostics interact in real time.

2. Core Business Processes & Actors

Participating Swimlanes / Actors

Prepaid Customer: Initiates credit top-ups and consumes electricity through an assigned smart meter.

Smart Meter & Battery Telemetry Edge: Captures interval energy usage (kWh) and periodic battery bank readings (Voltage, Current, Temperature, SoC, DoD, SoH, Cycles).

Micro-Grid Billing & Health Engine (Oracle PL/SQL): Validates credit balances, deducts consumption charges, evaluates battery degradation thresholds, and triggers operational alerts.

Micro-Grid Operator & Field Technician: Reviews low-credit or disconnected meter statuses, manages tariff configurations, and dispatches maintenance for battery warnings.

3. End-to-End Business Process Workflows

Process A: Prepaid Top-Up & Account Activation

Start Event: Customer submits a prepaid energy payment/top-up request for a registered meter.

Validation: System verifies customer account status and active smart meter assignment.

Credit Update: Top-up amount is recorded as a credit transaction, updating the customer's current_balance.

Reconnection Check: If the meter was previously DISCONNECTED due to zero/negative balance and the updated balance is positive (> 0), the system updates the meter status to ACTIVE and resolves any open low-credit alert.

End Event: Updated balance and receipt confirmation are logged.

Process B: Interval Consumption Billing & Relay Cutoff

Start Event: Smart meter transmits periodic energy consumption (energy_consumed in kWh) with a reading timestamp.

Tariff Calculation: System retrieves the account's active tariff_rate and calculates energy cost (cost = energy_consumed * tariff_rate).

Balance Deduction: System deducts the calculated cost from current_balance and logs both the consumption reading and energy deduction transaction.

Credit Threshold Gateway:

Sufficient Credit (balance > low_credit_threshold): Meter remains ACTIVE; normal operation continues.

Low Credit (0 < balance <= low_credit_threshold): System triggers a LOW_CREDIT alert (MEDIUM severity) to notify the operator/customer.

Depleted Credit (balance <= 0): System transitions the smart meter status to DISCONNECTED and triggers a DISCONNECTED_METER alert (HIGH severity).

End Event: Consumption log and resulting account state are persisted.

Process C: Battery Bank Telemetry & Predictive Maintenance

Start Event: Battery bank sensors transmit periodic electrical and thermal telemetry (voltage, current, temperature, SoC, DoD, SoH, charge_cycles).

Telemetry Logging: System records the timestamped snapshot in battery health logs.

Health & Safety Evaluation Gateway:

Normal Range (SoH >= 80% and Temp <= 45°C): Battery bank status remains NORMAL.

Warning Condition (70% <= SoH < 80% or 45°C < Temp <= 55°C): Battery bank status updates to WARNING, triggering a HIGH_TEMP or LOW_SOH alert (HIGH severity).

Critical Condition (SoH < 70% or Temp > 55°C): Battery bank status updates to MAINTENANCE, triggering a CRITICAL maintenance alert for immediate technician dispatch.

End Event: Technician acknowledges and resolves the alert after inspection.

4. Visual Process Diagram (BPMN / Flow Representation)

flowchart TD
    subgraph Customer_Edge [Customer & Smart Meter / Battery Edge]
        A([Customer Top-Up Request]) --> B[Submit Payment & Meter ID]
        M([Periodic Meter Telemetry]) --> N[Send kWh Usage & Timestamp]
        T([Periodic Battery Telemetry]) --> U[Send Voltage, Temp, SoC, DoD, SoH]
    end

    subgraph PLSQL_Engine [Micro-Grid Billing & Health Engine]
        B --> C{Valid Account & Meter?}
        C -- No --> C1([Reject Transaction])
        C -- Yes --> D[Record Top-Up & Add Credit]
        D --> E{Meter Disconnected & Balance > 0?}
        E -- Yes --> F[Set Meter ACTIVE & Resolve Alert]
        E -- No --> G([Confirm Updated Balance])
        F --> G

        N --> O[Log Consumption & Compute Cost = kWh * Tariff]
        O --> P[Deduct Cost from Prepaid Balance]
        P --> Q{Evaluate Remaining Balance}
        Q -- "Balance > Threshold" --> Q1([Keep Meter ACTIVE])
        Q -- "0 < Balance <= Threshold" --> Q2[Trigger LOW_CREDIT Alert]
        Q -- "Balance <= 0" --> Q3[Set Meter DISCONNECTED & Trigger Alert]

        U --> V[Store Battery Health Snapshot]
        V --> W{Evaluate SoH & Temperature}
        W -- "SoH >= 80% & Temp <= 45°C" --> W1([Status: NORMAL])
        W -- "Warning Threshold" --> W2[Set WARNING & Trigger HIGH Alert]
        W -- "Critical Threshold" --> W3[Set MAINTENANCE & Trigger CRITICAL Alert]
    end

    subgraph Ops_Tech [Operator & Field Technician]
        Q2 --> R[Review Low-Credit Queue]
        Q3 --> R
        W2 --> X[Inspect Battery Bank & Resolve Alert]
        W3 --> X
    end


5. Key Business Rules Summary

Rule ID

Business Rule Description

System Enforcement

BR-01

Every smart meter must belong to one registered customer and be linked to one supplying battery bank.

Foreign key & mandatory relationship constraints

BR-02

Energy consumption cost is calculated using the tariff rate active on the customer's prepaid account at reading time.

Automated billing calculation during log ingestion

BR-03

A smart meter with a prepaid balance $\le 0$ must automatically transition to DISCONNECTED status.

Triggered status update & DISCONNECTED_METER alert

BR-04

A disconnected meter automatically returns to ACTIVE status once a top-up brings its balance above $0$.

Top-up transaction validation & alert resolution

BR-05

Battery State of Health ($\text{SoH} < 80\%$) or high temperature ($> 45^\circ\text{C}$) must generate a maintenance alert.

Telemetry threshold evaluation & alert logging

BR-06

All customer identities must remain anonymised (CUST-XXXX) across logs and operational reports.

Anonymised identifier standard (no PII stored)

6. Phase I Deliverables & Repository Structure

README.md — Project overview, actors, business workflows, BPMN diagram, and business rules.

docs/process/business_process.md — Detailed process specifications, swimlane narratives, and exception handling.

docs/process/bpmn_diagram.png — Exported BPMN/UML business process model diagram.


7. Data Privacy & Ethical Compliance

All customer records used in this project are strictly anonymised using synthetic identifiers (CUST-XXXX, MTR-XXX, BNK-XX). No personally identifiable information (PII) such as real names, national IDs, phone numbers, or GPS home addresses is collected or stored.
Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

Course: INSY 8311 — Database Development with PL/SQL

Institution: Adventist University of Central Africa (AUCA) — Faculty of Information Technology

Academic Year: 2026–2027 (Semester I)

Instructor: Eric Maniraguha

Student Name: Uhoranayezu Tertullien

Student ID: 29776

Group: I

Current Milestone: Phase II — Data Sourcing, Normalization & Logical Database Design

1. Phase II Overview

Phase II transitions the operational workflows defined in Phase I into a structured, normalized relational database model. Specifically, this milestone covers:

Raw Data Sourcing & Privacy Governance: Establishing a 500-record raw telemetry and prepaid billing dataset (data/raw/raw_microgrid_data_500.csv) with full customer anonymisation.

Relational Normalization (1NF $\rightarrow$ 2NF $\rightarrow$ 3NF): Decomposing flat telemetry and billing records to eliminate repeating groups, partial dependencies, and transitive dependencies.

Logical Entity-Relationship Modeling (ERD) & Data Dictionary: Defining the 8 core logical entities, primary/foreign keys, relationships, and business constraints without premature physical implementation details.

2. Data Sourcing & Raw Dataset Summary

Raw Dataset File: data/raw/raw_microgrid_data_500.csv (kept strictly unmodified as the raw source of truth).

Record Volume: 500 interval records across 65 anonymised customers/smart meters and 10 battery banks.

Privacy & Compliance: All customer records use anonymised identifiers (CUST-1001 through CUST-1065) with zero personally identifiable information (PII).

Raw Data Anomalies Documented for Phase IV ETL Cleaning

Missing Values: Omitted timestamp and energy_kwh readings on select telemetry rows.

Mixed Unit Formatting: Numeric strings mixed with unit suffixes in energy_kwh (e.g., 1.25 vs. 1.25 kWh).

Currency Symbol Inconsistencies: Currency prefixes embedded in numeric fields ($0.25 vs. 0.25 in tariff_usd_per_kwh; $10.00 vs. 10.00 in topup_amount_usd).

Case & Whitespace Variations: Inconsistent text casing in microgrid_zone (Rubavu Zone A vs. rubavu zone a) and meter_status (ACTIVE, active, DISCONNECTED, Disconnected).

3. Normalization Summary (1NF $\rightarrow$ 3NF)

First Normal Form (1NF):

Enforced atomic values per attribute (separating unit labels like kWh and currency symbols $ from numeric measurements) and assigned a unique primary key (record_id) to eliminate repeating groups.

Second Normal Form (2NF):

Separated static entity attributes from time-series event logs so non-key attributes depend on the whole primary key rather than part of a composite key (isolating customer profiles, battery bank metadata, and meter assignments from interval logs).

Third Normal Form (3NF):

Removed transitive dependencies (such as deriving microgrid_zone from customer_id/bank_id, tariff rates from account_id, and operational warnings into a dedicated alerts entity), resulting in 8 normalized logical tables.

4. Logical Database Architecture (8 Core Entities)

Entity Name

Purpose

Primary Key

Key Foreign Keys

CUSTOMERS

Stores anonymised customer profiles, service zones, and account status

customer_id

—

BATTERY_BANKS

Stores battery bank hardware metadata, capacity, and operational status

bank_id

—

METERS

Tracks smart meter installations assigned to customers and battery banks

meter_id

customer_id, bank_id

PREPAID_ACCOUNTS

Manages current prepaid credit balances and active tariff rates

account_id

customer_id, meter_id

ENERGY_TRANSACTIONS

Records prepaid credit top-ups, energy deductions, and balance snapshots

transaction_id

account_id, meter_id

CONSUMPTION_LOGS

Captures periodic smart meter energy usage readings (kWh)

consumption_id

meter_id

BATTERY_HEALTH_LOGS

Stores periodic battery voltage, current, temperature, SoC, DoD, SoH, and cycles

health_log_id

bank_id

MAINTENANCE_ALERTS

Logs low-credit, disconnected meter, thermal, and battery degradation alerts

alert_id

bank_id, meter_id

5. Logical Entity-Relationship Overview

erDiagram
    CUSTOMERS ||--o{ METERS : "assigned"
    CUSTOMERS ||--o{ PREPAID_ACCOUNTS : "holds"
    BATTERY_BANKS ||--o{ METERS : "supplies"
    BATTERY_BANKS ||--o{ BATTERY_HEALTH_LOGS : "records"
    BATTERY_BANKS ||--o{ MAINTENANCE_ALERTS : "triggers"
    METERS ||--|| PREPAID_ACCOUNTS : "linked_to"
    METERS ||--o{ CONSUMPTION_LOGS : "logs"
    METERS ||--o{ ENERGY_TRANSACTIONS : "associated_with"
    METERS ||--o{ MAINTENANCE_ALERTS : "triggers"
    PREPAID_ACCOUNTS ||--o{ ENERGY_TRANSACTIONS : "accumulates"


6. Phase II Deliverables & Repository Structure

README.md — Phase II overview, raw data summary, normalization progression, logical schema summary, and ERD overview.

data/raw/raw_microgrid_data_500.csv — Unmodified 500-row raw telemetry and billing dataset.

data/dataset_card.md — Dataset provenance, schema documentation, privacy compliance, and raw anomaly audit.

docs/design/normalization.md — Step-by-step 1NF, 2NF, and 3NF decomposition and column-to-table mapping.

docs/design/data_dictionary.md — Logical attribute definitions, keys, relationships, and required/unique constraints.

docs/design/erd.png — Crow's-Foot logical Entity-Relationship Diagram (ERD).
Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

Course: INSY 8311 — Database Development with PL/SQL

Institution: Adventist University of Central Africa (AUCA) — Faculty of Information Technology

Academic Year: 2026–2027 (Semester I)

Instructor: Eric Maniraguha

Student Name: Uhoranayezu Tertullien

Student ID: 29776

Group: I

Current Milestone: Phase III — Oracle Pluggable Database (PDB) & Storage Creation

1. Phase III Overview

Phase III establishes the physical Oracle 21c XE container environment that will host the Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor database schema. Specifically, this milestone covers:

Pluggable Database (PDB) Creation: Provisioning a_29776_tertullien_solar_db from PDB$SEED, opening it in READ WRITE mode, and saving its state so it auto-starts on CDB restart.

PDB Administrative User & Privileges: Configuring tertullien_admin with CONNECT, RESOURCE, and DBA roles inside the PDB.

Dedicated Project Tablespaces: Creating separate data (solar_grid_data), index (solar_grid_idx), and temporary (solar_grid_temp) tablespaces with exact initial sizes, autoextend increments, and maximum size limits, plus unlimited quotas on data and index tablespaces.

Archive Logging Scope & Configuration: Documenting why ARCHIVELOG mode operates at the Container Database (CDB$ROOT) level rather than per-PDB, checking current log mode, and providing local CDB enablement steps.

Enterprise Manager Express & Verification: Configuring HTTPS port 5576 (derived from student ID 29776) and executing verification queries confirming PDB status, admin defaults, tablespace specs, and archive mode.

2. Database & Storage Specifications

Configuration Item

Value / Specification

Notes

Oracle Version & OS

Oracle Database 21c Express Edition (XE) on Windows

Local instance (XE)

PDB Name

a_29776_tertullien_solar_db

Follows Group_ID_FirstName_Project_DB ($\le 30$ chars)

PDB Admin User

tertullien_admin (password: tertullien)

Granted DBA role inside PDB

Data Tablespace

solar_grid_data — 100M, AUTOEXTEND ON NEXT 10M MAXSIZE 1G

Admin DEFAULT TABLESPACE (UNLIMITED quota)

Index Tablespace

solar_grid_idx — 50M, AUTOEXTEND ON NEXT 10M MAXSIZE 500M

UNLIMITED quota granted to tertullien_admin

Temporary Tablespace

solar_grid_temp — 50M, AUTOEXTEND ON NEXT 10M MAXSIZE 500M

Admin TEMPORARY TABLESPACE

EM Express HTTPS Port

5576 (https://localhost:5576/em)

Uses 55xx where xx = 76 (last 2 digits of 29776)

Archive Logging

Managed at CDB$ROOT level

Verified via V$DATABASE and ARCHIVE LOG LIST

3. SQL Setup Scripts & Execution Order

Run all scripts sequentially in SQL Developer (using Run Script / F5) or SQL*Plus while connected as SYS AS SYSDBA:

Order

Script Path

Purpose

1

database/setup/01_create_pdb.sql

Creates a_29776_tertullien_solar_db using Windows FILE_NAME_CONVERT, opens the PDB, saves its state, and sets EM Express HTTPS port 5576.

2

database/setup/02_create_user.sql

Verifies/updates tertullien_admin inside the PDB and grants CONNECT, RESOURCE, and DBA roles.

3

database/setup/03_tablespaces.sql

Creates solar_grid_data, solar_grid_idx, and solar_grid_temp with required sizes/autoextend rules, assigns default/temp tablespaces, and grants unlimited quotas.

4

database/setup/04_archive_log.sql

Explains CDB vs. PDB archive logging scope, checks LOG_MODE, and provides local CDB ARCHIVELOG enablement steps.

5

database/setup/05_verify.sql

Confirms PDB existence and READ WRITE mode, admin user default/temp tablespaces, datafile/tempfile sizes & autoextend settings, and CDB archive mode.

4. Archive Logging Scope (CDB vs. PDB)

Archive logging is a Container Database (CDB) setting rather than an individual PDB setting because redo log groups, log switches, and media recovery streams are shared across the entire CDB instance. Enabling or disabling ARCHIVELOG mode requires SYSDBA privileges and a full CDB shutdown and mount cycle (SHUTDOWN IMMEDIATE $\rightarrow$ STARTUP MOUNT $\rightarrow$ ALTER DATABASE ARCHIVELOG), meaning a single PDB cannot toggle archive logging independently.

5. Phase III Deliverables & Repository Structure

├── README.md                                  # Phase III documentation & setup guide
├── database/
│   └── setup/
│       ├── 01_create_pdb.sql                  # PDB creation, open, save state & EM port 5576
│       ├── 02_create_user.sql                 # PDB admin user & DBA privilege configuration
│       ├── 03_tablespaces.sql                 # Data, index, and temporary tablespace creation
│       ├── 04_archive_log.sql                 # CDB archive log explanation, check & local steps
│       └── 05_verify.sql                      # Full environment & storage verification script
└── screenshots/
    ├── 01_pdb_created_and_open.png            # Proof of PDB creation & READ WRITE state
    ├── 02_admin_user_connection.png           # tertullien_admin connected to PDB
    ├── 03_em_express_or_dba_tablespaces.png   # EM Express (port 5576) / SQL Developer DBA view
    └── 04_verification_query_output.png       # Output from 05_verify.sql showing all specs



6. Verification Checklist

[x] PDB a_29776_tertullien_solar_db created, opened (READ WRITE), and state saved.

[x] Admin user tertullien_admin configured with DBA role inside the PDB.

[x] Tablespaces solar_grid_data (100M $\rightarrow$ 1G), solar_grid_idx (50M $\rightarrow$ 500M), and solar_grid_temp (50M $\rightarrow$ 500M) created and assigned.

[x] CDB vs. PDB archive logging explanation included and LOG_MODE verified.

[x] Verification script (05_verify.sql) executed and screenshots saved under screenshots/.
