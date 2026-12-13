DATA DICTIONARY AND NORMALIZATION

Table: ZONE
Purpose: Stores the distinct geographic micro-grid zones. 
Normalization: In 3NF. No repeating groups. Zone details depend only on zone_id.

Column          | Data type   | Null? | Constraint | Why / description
zone_id         | NUMBER(10)  | No    | PK         | Surrogate key for the zone.
zone_name       | VARCHAR2(50)| No    | UQ, NOT NULL | Natural identifier (e.g., Rubavu Zone A). Must be unique.
region          | VARCHAR2(50)| No    | NOT NULL   | The broader geographic region.

Table: CUSTOMER
Purpose: Stores customer accounts.
Normalization: In 3NF. Removes transitive dependencies. Uses zone_id as a Foreign Key.

Column          | Data type   | Null? | Constraint | Why / description
customer_id     | NUMBER(10)  | No    | PK         | Surrogate key for the customer.
customer_anon_id| VARCHAR2(20)| No    | UQ, NOT NULL | The original anonymized ID (e.g., CUST-1001).
zone_id         | NUMBER(10)  | No    | FK to ZONE | The zone where the customer is located.

Table: BATTERY_BANK
Purpose: Stores physical battery bank assets.
Normalization: In 3NF. Independent entity that meters draw from.

Column          | Data type   | Null? | Constraint | Why / description
battery_bank_id | NUMBER(10)  | No    | PK         | Surrogate key for the bank.
bank_code       | VARCHAR2(20)| No    | UQ, NOT NULL | Original ID (e.g., BNK-10).
capacity_ah     | NUMBER(10,2)| No    | CHECK > 0  | Rated capacity in Amp-hours.

Table: METER
Purpose: Links a customer to their physical meter and assigned battery bank.
Normalization: In 3NF. Resolves the many-to-many relationship between customers and battery banks.

Column          | Data type   | Null? | Constraint | Why / description
meter_id        | NUMBER(10)  | No    | PK         | Surrogate key for the meter.
meter_code      | VARCHAR2(20)| No    | UQ, NOT NULL | Original ID (e.g., MTR-200).
customer_id     | NUMBER(10)  | No    | FK to CUSTOMER | The customer who owns the meter.
battery_bank_id | NUMBER(10)  | Yes   | FK to BATTERY_BANK | The assigned battery bank (can be NULL).

Table: TARIFF
Purpose: Stores energy pricing per zone.
Normalization: In 3NF. Removes transitive dependency (zone to price) from the reading table.

Column          | Data type   | Null? | Constraint | Why / description
tariff_id       | NUMBER(10)  | No    | PK         | Surrogate key for the tariff.
zone_id         | NUMBER(10)  | No    | FK to ZONE | The zone this price applies to.
price_per_kwh   | NUMBER(5,2) | No    | CHECK > 0  | USD per kWh (e.g., 0.25).

Table: METER_READING
Purpose: The central fact table. Stores hourly energy usage, top-ups, and battery health.
Normalization: In 3NF. All columns depend strictly on the primary key (reading_id).

Column          | Data type   | Null? | Constraint | Why / description
reading_id      | NUMBER(10)  | No    | PK         | Surrogate key for the reading.
meter_id        | NUMBER(10)  | No    | FK to METER | The meter generating the reading.
reading_time    | DATE        | No    | NOT NULL   | Timestamp of the reading.
energy_kwh      | NUMBER(8,2) | Yes   | CHECK >= 0 | Energy consumed.
meter_status    | VARCHAR2(20)| No    | CHECK IN   | ACTIVE or DISCONNECTED.
topup_amount_usd| NUMBER(8,2) | Yes   | CHECK >= 0 | Top-up amount.
balance_after_usd| NUMBER(8,2)| No    | N/A        | Remaining balance.
battery_voltage_v| NUMBER(6,2)| Yes   | N/A        | Battery voltage.
battery_current_a| NUMBER(6,2)| Yes   | N/A        | Current.
battery_temp_c  | NUMBER(5,1) | Yes   | N/A        | Temperature.
soc_percent     | NUMBER(5,1) | Yes   | CHECK 0-100| State of Charge.
dod_percent     | NUMBER(5,1) | Yes   | CHECK 0-100| Depth of Discharge.
soh_percent     | NUMBER(5,1) | Yes   | CHECK 0-100| State of Health.
charge_cycles   | NUMBER(5)   | Yes   | CHECK >= 0 | Number of cycles.