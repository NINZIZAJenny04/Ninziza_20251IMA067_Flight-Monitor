# Phase VI – SQL Trace and TKPROF Reports

This folder contains the TKPROF performance reports generated from two SQL transactions in the RwandAir Flight Schedule and Delay Monitoring System.

## Files

- `transaction1_tkprof.prf` – Performance report for the flight status summary query.
- `transaction2_tkprof.prf` – Performance report for the flight schedules grouped by origin airport.

## Purpose

These reports provide information about SQL execution, CPU time, elapsed time, physical disk reads, consistent reads, and rows processed.

The reports were used to compare the performance characteristics of the two transactions.
