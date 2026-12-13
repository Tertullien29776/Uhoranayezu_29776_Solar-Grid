-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

-- NOTE: Run this via SQL Developer "Import Data" wizard or SQL*Loader for the CSV file.
-- Below is the External Table method assuming the file is in a directory with privileges.
-- For simplicity in this script, we drop the staging table if it exists and recreate it.

DROP TABLE stg_microgrid PURGE;

CREATE TABLE stg_microgrid (
    record_id VARCHAR2(20),
    timestamp VARCHAR2(50),
    customer_anon_id VARCHAR2(20),
    microgrid_zone VARCHAR2(50),
    meter_id VARCHAR2(20),
    meter_status VARCHAR2(20),
    energy_kwh VARCHAR2(20),
    tariff_usd_per_kwh VARCHAR2(20),
    topup_amount_usd VARCHAR2(20),
    balance_after_usd VARCHAR2(20),
    battery_bank_id VARCHAR2(20),
    battery_voltage_v VARCHAR2(20),
    battery_current_a VARCHAR2(20),
    battery_temp_c VARCHAR2(20),
    soc_percent VARCHAR2(20),
    dod_percent VARCHAR2(20),
    soh_percent VARCHAR2(20),
    charge_cycles VARCHAR2(20)
) ORGANIZATION EXTERNAL (
    TYPE ORACLE_LOADER
    DEFAULT DIRECTORY MY_CSV_DIR
    ACCESS PARAMETERS (
        RECORDS DELIMITED BY NEWLINE
        SKIP 1
        FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
        MISSING FIELD VALUES ARE NULL
    )
    LOCATION ('raw_microgrid_data_500.csv')
);