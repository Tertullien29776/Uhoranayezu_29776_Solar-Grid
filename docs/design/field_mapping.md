FIELD MAPPING (CSV TO ORACLE)

CSV Column          | Oracle Table    | Oracle Column     | Transformation / Notes
record_id           | Dropped         | N/A               | Replaced by generated reading_id.
timestamp           | METER_READING   | reading_time      | Converted from String to DATE via TO_DATE.
customer_anon_id    | CUSTOMER        | customer_anon_id  | Trimmed spaces.
microgrid_zone      | ZONE            | zone_name         | Merged case variants (e.g., rubavu zone a to Rubavu Zone A).
meter_id            | METER           | meter_code        | Trimmed spaces.
meter_status        | METER_READING   | meter_status      | Converted active/Disconnected to ALL CAPS ACTIVE/DISCONNECTED.
energy_kwh          | METER_READING   | energy_kwh        | Removed kWh text, converted to NUMBER.
tariff_usd_per_kwh  | TARIFF          | price_per_kwh     | Removed dollar sign, converted to NUMBER.
topup_amount_usd    | METER_READING   | topup_amount_usd  | Removed dollar sign, handled NULLs as 0.
balance_after_usd   | METER_READING   | balance_after_usd | Removed dollar sign.
battery_bank_id     | BATTERY_BANK    | bank_code         | Linked to METER table.
battery_voltage_v   | METER_READING   | battery_voltage_v | Converted to NUMBER.
battery_current_a   | METER_READING   | battery_current_a | Converted to NUMBER.
battery_temp_c      | METER_READING   | battery_temp_c    | Converted to NUMBER.
soc_percent         | METER_READING   | soc_percent       | Converted to NUMBER, constrained 0-100.
dod_percent         | METER_READING   | dod_percent       | Converted to NUMBER, constrained 0-100.
soh_percent         | METER_READING   | soh_percent       | Converted to NUMBER, constrained 0-100.
charge_cycles       | METER_READING   | charge_cycles     | Converted to NUMBER.