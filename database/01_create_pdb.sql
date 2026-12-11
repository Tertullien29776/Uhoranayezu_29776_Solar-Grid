-- ============================================================================
-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        :I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor
-- ============================================================================

-- Task 1: Create, open, and save state of the Pluggable Database (PDB)
-- Run connected as SYS / SYSDBA in the Container Database (CDB$ROOT)
ALTER SESSION SET CONTAINER = CDB$ROOT;

CREATE PLUGGABLE DATABASE a_29776_tertullien_solar_db
  ADMIN USER tertullien_admin IDENTIFIED BY tertullien
  FILE_NAME_CONVERT = (
    'C:\APP\HP\PRODUCT\21C\ORADATA\XE\PDBSEED\',
    'C:\APP\HP\PRODUCT\21C\ORADATA\XE\A_29776_TERTULLIEN_SOLAR_DB\'
  );

ALTER PLUGGABLE DATABASE a_29776_tertullien_solar_db OPEN;
ALTER PLUGGABLE DATABASE a_29776_tertullien_solar_db SAVE STATE;

-- Configure EM Express HTTPS port 5576 (last two digits of student ID 29776 -> 76)
ALTER SESSION SET CONTAINER = a_29776_tertullien_solar_db;
EXEC DBMS_XDB_CONFIG.SETHTTPSPORT(5576);