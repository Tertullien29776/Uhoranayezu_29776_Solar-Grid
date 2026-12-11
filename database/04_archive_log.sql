




-- ============================================================================
-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor
-- ============================================================================

-- Task 4: Archive Logging (CDB-level setting)
-- Archive logging is a Container Database (CDB) setting rather than a PDB-level
-- setting because redo logs and recovery streams are managed across the entire CDB
-- instance as a whole. Enabling or disabling ARCHIVELOG mode requires SYSDBA privileges
-- and a coordinated shutdown/startup of the entire CDB. Therefore, a single PDB cannot
-- independently turn ARCHIVELOG mode on or off without affecting the whole CDB.

-- Check current archive log mode
ALTER SESSION SET CONTAINER = CDB$ROOT;
ARCHIVE LOG LIST;
SELECT LOG_MODE FROM V$DATABASE;

-- Local installation steps to enable ARCHIVELOG mode (run only on your local DB):
-- SHUTDOWN IMMEDIATE;
-- STARTUP MOUNT;
-- ALTER DATABASE ARCHIVELOG;
-- ALTER DATABASE OPEN;
-- ALTER PLUGGABLE DATABASE ALL OPEN;
-- ALTER PLUGGABLE DATABASE ALL SAVE STATE;
