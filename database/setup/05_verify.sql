-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

-- 1. Verify PDB Exists and is Open
SELECT name, open_mode FROM v$pdbs WHERE name = 'GROUP_I_29776_TERTULLIEN_SOLAR_DB';

-- 2. Verify Admin User Default & Temp Tablespaces
SELECT username, default_tablespace, temporary_tablespace 
FROM dba_users 
WHERE username = 'TERTULLIEN_ADMIN';

-- 3. Verify Tablespaces (Size, Autoextend, Max size)
SELECT tablespace_name, file_name, bytes/1024/1024 AS size_mb, 
       autoextensible, maxbytes/1024/1024 AS max_size_mb
FROM dba_data_files
WHERE tablespace_name IN ('SOLAR_DATA', 'SOLAR_IDX')
UNION ALL
SELECT tablespace_name, file_name, bytes/1024/1024 AS size_mb, 
       autoextensible, maxbytes/1024/1024 AS max_size_mb
FROM dba_temp_files
WHERE tablespace_name = 'SOLAR_TEMP';