-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor
-- RUN AS: SYSDBA in CDB$ROOT

-- If the user wasn't created by the PDB script, run this:
ALTER SESSION SET CONTAINER = group_i_29776_tertullien_solar_db;
CREATE USER tertullien_admin IDENTIFIED BY tertullien;
GRANT DBA TO tertullien_admin;