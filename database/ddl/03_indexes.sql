-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

-- 1. Index on foreign keys
CREATE INDEX idx_customer_zone_id ON customer(zone_id) TABLESPACE solar_idx;
CREATE INDEX idx_meter_customer_id ON meter(customer_id) TABLESPACE solar_idx;
CREATE INDEX idx_meter_battery_id ON meter(battery_bank_id) TABLESPACE solar_idx;
CREATE INDEX idx_tariff_zone_id ON tariff(zone_id) TABLESPACE solar_idx;
CREATE INDEX idx_reading_meter_id ON meter_reading(meter_id) TABLESPACE solar_idx;

-- 2. Index on frequently searched columns
CREATE INDEX idx_reading_time ON meter_reading(reading_time) TABLESPACE solar_idx;
CREATE INDEX idx_reading_status ON meter_reading(meter_status) TABLESPACE solar_idx;

-- 3. Composite Index (Meter + Time for fast history lookup)
-- NOTE: Oracle automatically created a composite index for (meter_id, reading_time) 
-- when we added the UNIQUE constraint uq_reading_meter_time in script 02. 
-- Attempting to create it manually returns ORA-01408, so it is skipped here.
-- CREATE INDEX idx_reading_meter_time ON meter_reading(meter_id, reading_time) TABLESPACE solar_idx;

-- 4. Function-Based Index (Case-insensitive search on zone name)
CREATE INDEX idx_zone_name_upper ON zone(UPPER(zone_name)) TABLESPACE solar_idx;