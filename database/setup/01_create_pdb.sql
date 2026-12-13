-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor
-- RUN AS: SYSDBA in CDB$ROOT

-- Create the PDB
CREATE PLUGGABLE DATABASE group_i_29776_tertullien_solar_db
ADMIN USER tertullien_admin IDENTIFIED BY tertullien
ROLES = (DBA)
FILE_NAME_CONVERT = ('pdbseed', 'group_i_29776_tertullien_solar_db');

-- Open the PDB (Run these lines one by one)
ALTER SESSION SET CONTAINER = CDB$ROOT;
ALTER PLUGGABLE DATABASE group_i_29776_tertullien_solar_db OPEN;
ALTER PLUGGABLE DATABASE group_i_29776_tertullien_solar_db SAVE STATE;