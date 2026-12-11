-- ============================================================================
-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I 
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor
-- ============================================================================

-- Task 5 & Task 6: Verification Queries for PDB, User Tablespaces, Tablespace Specs, and Archive Mode
SET LINESIZE 220
SET PAGESIZE 100
SET FEEDBACK ON

ALTER SESSION SET CONTAINER = CDB$ROOT;
SHOW CON_NAME;

-- 1. Confirm PDB exists and check status
COLUMN pdb_name FORMAT A32
COLUMN status FORMAT A15
SELECT PDB_NAME, STATUS
FROM CDB_PDBS
WHERE PDB_NAME = 'A_29776_TERTULLIEN_SOLAR_DB';

-- 2. Confirm PDB open mode
COLUMN name FORMAT A32
COLUMN open_mode FORMAT A15
SELECT NAME, OPEN_MODE
FROM V$PDBS
WHERE NAME = 'A_29776_TERTULLIEN_SOLAR_DB';

-- Switch into the project PDB to verify admin user and tablespaces
ALTER SESSION SET CONTAINER = a_29776_tertullien_solar_db;
SHOW CON_NAME;

-- 3. Confirm admin user default and temporary tablespaces
COLUMN username FORMAT A24
COLUMN default_tablespace FORMAT A24
COLUMN temporary_tablespace FORMAT A24
SELECT USERNAME, DEFAULT_TABLESPACE, TEMPORARY_TABLESPACE
FROM DBA_USERS
WHERE USERNAME = 'TERTULLIEN_ADMIN';

-- 4. Confirm each datafile and tempfile with size, autoextend, and max size
COLUMN tablespace_name FORMAT A24
COLUMN file_name FORMAT A65
COLUMN autoextensible FORMAT A14
SELECT TABLESPACE_NAME,
       FILE_NAME,
       SIZE_MB,
       AUTOEXTENSIBLE,
       MAX_MB
FROM (
    SELECT df.TABLESPACE_NAME,
           df.FILE_NAME,
           ROUND(df.BYTES / 1024 / 1024, 2) AS SIZE_MB,
           df.AUTOEXTENSIBLE,
           ROUND(df.MAXBYTES / 1024 / 1024, 2) AS MAX_MB
    FROM DBA_DATA_FILES df
    UNION ALL
    SELECT tf.TABLESPACE_NAME,
           tf.FILE_NAME,
           ROUND(tf.BYTES / 1024 / 1024, 2) AS SIZE_MB,
           tf.AUTOEXTENSIBLE,
           ROUND(tf.MAXBYTES / 1024 / 1024, 2) AS MAX_MB
    FROM DBA_TEMP_FILES tf
)
ORDER BY TABLESPACE_NAME, FILE_NAME;

-- 5. Confirm CDB archive log mode
ALTER SESSION SET CONTAINER = CDB$ROOT;
SHOW CON_NAME;
SELECT LOG_MODE FROM V$DATABASE;
ARCHIVE LOG LIST;