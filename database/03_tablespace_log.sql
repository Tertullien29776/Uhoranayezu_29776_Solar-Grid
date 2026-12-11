-- ============================================================================
-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor
-- ============================================================================

-- Task 3: Configure Project Tablespaces and Assign to Admin User
ALTER SESSION SET CONTAINER = a_29776_tertullien_solar_db;

CREATE TABLESPACE solar_grid_data
  DATAFILE 'solar_grid_data01.dbf' SIZE 100M
  AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

CREATE TABLESPACE solar_grid_idx
  DATAFILE 'solar_grid_idx01.dbf' SIZE 50M
  AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

CREATE TEMPORARY TABLESPACE solar_grid_temp
  TEMPFILE 'solar_grid_temp01.dbf' SIZE 50M
  AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

ALTER USER tertullien_admin
  DEFAULT TABLESPACE solar_grid_data
  TEMPORARY TABLESPACE solar_grid_temp;

ALTER USER tertullien_admin QUOTA UNLIMITED ON solar_grid_data;
ALTER USER tertullien_admin QUOTA UNLIMITED ON solar_grid_idx;
