DATA QUALITY REPORT

During the staging and cleaning phase (06_clean.sql), the following data quality issues were identified and resolved:

1. Inconsistent Casing (Zones)
Occurrence: 248 rows
Resolution: The zone rubavu zone a was merged into the standard Rubavu Zone A.

2. Inconsistent Casing (Status)
Occurrence: 15 rows
Resolution: Values like active and Disconnected were standardized to ACTIVE and DISCONNECTED.

3. Dirty Numbers (Energy)
Occurrence: 4 rows
Resolution: Removed the kWh string from values (e.g., 2.95 kWh became 2.95).

4. Currency Formatting
Occurrence: 496 rows
Resolution: Removed all dollar symbols from tariff, topup, and balance columns so they could be cast to NUMBER.

5. Missing Timestamps
Occurrence: 4 rows
Resolution: Rows without a timestamp were deleted from the staging table because they cannot be linked to a time period.

6. Missing Values (Battery)
Occurrence: Several rows
Resolution: Blank strings in battery metrics were converted to NULL to prevent TO_NUMBER crashes.

Row Count Validation:
Raw Staging Rows: 496
Successfully Loaded METER_READING Rows: 496
Orphaned Records: 0 (All FKs successfully matched).