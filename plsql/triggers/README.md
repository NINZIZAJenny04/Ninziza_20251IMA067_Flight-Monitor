Phase VI: Trigger and function scripts# Phase VI – PL/SQL Triggers and Functions

This folder contains the PL/SQL functions, procedures, and triggers developed for the RwandAir Flight Schedule and Delay Monitoring System.

## Files

- `fn_safe_flight_lookup.sql` – Provides parameterized flight-number lookup to protect against SQL injection.
- `fn_check_restricted_day.sql` – Checks whether a date is a weekday or public holiday.
- `pr_log_flight_audit.sql` – Records allowed and denied database operations.
- `trg_flight_audit.sql` – Controls restricted operations on the FLIGHT table.
- `trg_flight_schedule_audit.sql` – Compound trigger controlling operations on FLIGHT_SCHEDULE.
- `trg_flight_performance_audit.sql` – Controls restricted operations on FLIGHT_PERFORMANCE.

## Purpose

These database objects enforce restricted-day rules, maintain audit records, and improve database security..
