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



7. Data Privacy & Ethical Compliance

All customer records used in this project are strictly anonymised using synthetic identifiers (CUST-XXXX, MTR-XXX, BNK-XX). No personally identifiable information (PII) such as real names, national IDs, phone numbers, or GPS home addresses is collected or stored.
