-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

-- 1. Enable SQL Trace for this session
ALTER SESSION SET SQL_TRACE = TRUE;

-- 2. Run a query to be traced (Example: Triggering the function)
SELECT fn_get_energy_cost(5.0, 1) FROM DUAL;

-- 3. Disable Tracing
ALTER SESSION SET SQL_TRACE = FALSE;

-- 4. (Optional) You can locate the trace file using this:
SELECT value FROM v$diag_info WHERE name = 'Default Trace File';