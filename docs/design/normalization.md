NORMALIZATION JUSTIFICATION

This database has been designed to strictly adhere to Third Normal Form (3NF) to eliminate data anomalies, reduce redundancy, and ensure data integrity.

1. First Normal Form (1NF)
Rule: Eliminate repeating groups and ensure all columns contain atomic (indivisible) values.
Application:
In the raw CSV data, a single row contained a mix of customer details, meter details, and battery readings. By separating this into distinct tables (CUSTOMER, METER, METER_READING), we ensure that each column holds only one value per row, and there are no repeating groups (like multiple meters for one customer in the same row).

2. Second Normal Form (2NF)
Rule: Meet all 1NF requirements and remove partial dependencies (no non-key attribute should depend on only part of a composite primary key).
Application:
All tables use a single-column Surrogate Primary Key (e.g., reading_id, meter_id). Because there are no composite primary keys, partial dependencies are inherently impossible. Every non-key column depends on the entire primary key.

3. Third Normal Form (3NF)
Rule: Meet all 2NF requirements and remove transitive dependencies (no non-key attribute should depend on another non-key attribute).
Application:
We eliminated transitive dependencies by extracting them into their own tables. 
For example, in the raw data, the zone name (e.g., 'Rubavu Zone A') and the tariff price were repeated on every reading. The price depended on the zone, which depended on the reading. 
To fix this, we created:
- ZONE table to store unique zones.
- TARIFF table linked to ZONE (removing the transitive dependency of price depending on the zone name).
- CUSTOMER table linked to ZONE.
- METER table linked to CUSTOMER and BATTERY_BANK.
- METER_READING table linked only to METER.

By resolving these many-to-many and transitive relationships into distinct junction and lookup tables, the schema is fully normalized to 3NF.