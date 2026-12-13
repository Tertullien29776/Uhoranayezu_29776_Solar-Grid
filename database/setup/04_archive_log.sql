-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor
-- RUN AS: SYSDBA in CDB$ROOT

/*
EXPLANATION:
Archive logging cannot be enabled for a single PDB because it is a CDB-wide setting.
The redo log mechanism is shared across the entire Container Database (CDB) and is managed at the root level. 
Enabling ARCHIVELOG mode requires shutting down the CDB, starting it in MOUNT state, altering the database, 
and then opening it. It is not a PDB-level configuration.
*/

-- Check current mode
SELECT log_mode FROM v$database;