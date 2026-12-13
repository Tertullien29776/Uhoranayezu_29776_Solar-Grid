-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

-- TEST 1: ON DELETE CASCADE
-- Delete a Zone and verify Customers are deleted.
SELECT COUNT(*) FROM customer WHERE zone_id = 1; -- Say it returns 5
DELETE FROM zone WHERE zone_id = 1;
SELECT COUNT(*) FROM customer WHERE zone_id = 1; -- Should return 0

-- TEST 2: ON DELETE SET NULL
-- Delete a Battery Bank and verify Meter's battery_bank_id becomes NULL.
SELECT COUNT(*) FROM meter WHERE battery_bank_id = 1; -- Say it returns 3
DELETE FROM battery_bank WHERE battery_bank_id = 1;
SELECT COUNT(*) FROM meter WHERE battery_bank_id IS NULL; -- Count should increase

-- TEST 3: NO ACTION
-- Attempt to delete a Meter that has readings. Should fail with ORA-02292.
DELETE FROM meter WHERE meter_id = 1;