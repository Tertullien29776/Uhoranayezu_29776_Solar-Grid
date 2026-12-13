-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

-- PRIMARY KEYS
ALTER TABLE zone ADD CONSTRAINT pk_zone PRIMARY KEY (zone_id);
ALTER TABLE customer ADD CONSTRAINT pk_customer PRIMARY KEY (customer_id);
ALTER TABLE battery_bank ADD CONSTRAINT pk_battery_bank PRIMARY KEY (battery_bank_id);
ALTER TABLE meter ADD CONSTRAINT pk_meter PRIMARY KEY (meter_id);
ALTER TABLE tariff ADD CONSTRAINT pk_tariff PRIMARY KEY (tariff_id);
ALTER TABLE meter_reading ADD CONSTRAINT pk_meter_reading PRIMARY KEY (reading_id);

-- UNIQUE CONSTRAINTS
ALTER TABLE zone ADD CONSTRAINT uq_zone_zone_name UNIQUE (zone_name);
ALTER TABLE customer ADD CONSTRAINT uq_customer_anon_id UNIQUE (customer_anon_id);
ALTER TABLE battery_bank ADD CONSTRAINT uq_battery_bank_code UNIQUE (bank_code);
ALTER TABLE meter ADD CONSTRAINT uq_meter_code UNIQUE (meter_code);

-- FOREIGN KEYS (with Referential Actions)
ALTER TABLE customer ADD CONSTRAINT fk_customer_zone 
    FOREIGN KEY (zone_id) REFERENCES zone(zone_id) ON DELETE CASCADE;

ALTER TABLE meter ADD CONSTRAINT fk_meter_customer 
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE CASCADE;

ALTER TABLE meter ADD CONSTRAINT fk_meter_battery 
    FOREIGN KEY (battery_bank_id) REFERENCES battery_bank(battery_bank_id) ON DELETE SET NULL;

ALTER TABLE tariff ADD CONSTRAINT fk_tariff_zone 
    FOREIGN KEY (zone_id) REFERENCES zone(zone_id) ON DELETE CASCADE;

ALTER TABLE meter_reading ADD CONSTRAINT fk_reading_meter 
    FOREIGN KEY (meter_id) REFERENCES meter(meter_id); -- NO ACTION (Default)

-- CHECK CONSTRAINTS
ALTER TABLE tariff ADD CONSTRAINT ck_tariff_price CHECK (price_per_kwh > 0);
ALTER TABLE battery_bank ADD CONSTRAINT ck_battery_bank_capacity CHECK (capacity_ah > 0);
ALTER TABLE meter_reading ADD CONSTRAINT ck_reading_status CHECK (meter_status IN ('ACTIVE', 'DISCONNECTED'));
ALTER TABLE meter_reading ADD CONSTRAINT ck_reading_energy CHECK (energy_kwh >= 0);
ALTER TABLE meter_reading ADD CONSTRAINT ck_reading_topup CHECK (topup_amount_usd >= 0);
ALTER TABLE meter_reading ADD CONSTRAINT ck_reading_soc CHECK (soc_percent BETWEEN 0 AND 100);
ALTER TABLE meter_reading ADD CONSTRAINT ck_reading_dod CHECK (dod_percent BETWEEN 0 AND 100);
ALTER TABLE meter_reading ADD CONSTRAINT ck_reading_soh CHECK (soh_percent BETWEEN 0 AND 100);
ALTER TABLE meter_reading ADD CONSTRAINT ck_reading_cycles CHECK (charge_cycles >= 0);

-- Ensure one reading per meter per timestamp (prevents duplicate hourly records)
ALTER TABLE meter_reading ADD CONSTRAINT uq_reading_meter_time UNIQUE (meter_id, reading_time);