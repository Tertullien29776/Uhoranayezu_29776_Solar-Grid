-- ============================================================================
-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor
-- ============================================================================

-- Task 2: Configure PDB Admin User and Privileges inside the PDB
ALTER SESSION SET CONTAINER = a_29776_tertullien_solar_db;

DECLARE
    v_cnt NUMBER := 0;
BEGIN
    SELECT COUNT(*)
    INTO v_cnt
    FROM DBA_USERS
    WHERE USERNAME = 'TERTULLIEN_ADMIN';

    IF v_cnt = 0 THEN
        EXECUTE IMMEDIATE 'CREATE USER tertullien_admin IDENTIFIED BY tertullien TEMPORARY TABLESPACE TEMP';
    ELSE
        EXECUTE IMMEDIATE 'ALTER USER tertullien_admin IDENTIFIED BY tertullien TEMPORARY TABLESPACE TEMP';
    END IF;
END;
/

GRANT CONNECT, RESOURCE, DBA TO tertullien_admin;