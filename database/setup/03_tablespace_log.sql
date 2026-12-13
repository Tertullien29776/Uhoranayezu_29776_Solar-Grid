-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor
-- RUN AS: tertullien_admin (inside the PDB)

-- 1. Create Data Tablespace
CREATE TABLESPACE solar_data
DATAFILE 'solar_data01.dbf' SIZE 100M
AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

-- 2. Create Index Tablespace
CREATE TABLESPACE solar_idx
DATAFILE 'solar_idx01.dbf' SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- 3. Create Temp Tablespace
CREATE TEMPORARY TABLESPACE solar_temp
TEMPFILE 'solar_temp01.dbf' SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- 4. Set as default for the admin user & grant quota
ALTER USER tertullien_admin DEFAULT TABLESPACE solar_data;
ALTER USER tertullien_admin TEMPORARY TABLESPACE solar_temp;
ALTER USER tertullien_admin QUOTA UNLIMITED ON solar_data;
ALTER USER tertullien_admin QUOTA UNLIMITED ON solar_idx;