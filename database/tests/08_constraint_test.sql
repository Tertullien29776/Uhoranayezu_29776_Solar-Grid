-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

-- TEST 1: PRIMARY KEY (Duplicate Zone) -> Should fail with ORA-00001
INSERT INTO zone (zone_id, zone_name, region) VALUES (1, 'Test Zone', 'Test Region');

-- TEST 2: FOREIGN KEY (Invalid Zone ID) -> Should fail with ORA-02291
INSERT INTO customer (customer_anon_id, zone_id) VALUES ('CUST-TEST', 9999);

-- TEST 3: CHECK CONSTRAINT (Invalid SOC > 100) -> Should fail with ORA-02290
INSERT INTO meter_reading (meter_id, reading_time, meter_status, balance_after_usd, soc_percent)
VALUES (1, SYSDATE, 'ACTIVE', 10.00, 150);

-- TEST 4: UNIQUE CONSTRAINT (Duplicate Customer ID) -> Should fail with ORA-00001
INSERT INTO customer (customer_anon_id, zone_id) VALUES ('CUST-1001', 1);

-- TEST 5: NOT NULL (Missing status) -> Should fail with ORA-01400
INSERT INTO meter_reading (meter_id, reading_time, balance_after_usd)
VALUES (1, SYSDATE, 10.00);