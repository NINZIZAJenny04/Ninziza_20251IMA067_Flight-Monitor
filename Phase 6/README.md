
# Phase 6 – Database Security, Auditing and Performance

This phase implements database security, auditing, holiday restrictions,
SQL injection protection, and SQL performance analysis for the
RwandAir Flight Schedule and Delay Monitoring System.

## Main Components

1. **Holiday Management:** Created the HOLIDAYS table to store public holidays.
2. **Audit Logging:** Created the FLIGHT_AUDIT_LOG table to record allowed and denied database operations.
3. **Database Triggers:** Implemented simple and compound triggers to enforce restrictions and record audit activities.
4. **Security:** Implemented SQL injection protection using a safe flight lookup function.
5. **Performance Analysis:** Used SQL Trace and TKPROF to analyze and compare two transactions.

## Project Deliverables

- `database/ddl/phase6_tables.sql` – Phase 6 table creation script.
- `plsql/triggers/` – Functions, procedures, and triggers.
- `queries/` – Audit log queries.
- `trace/` – TKPROF output files.
- `docs/` – Phase 6 report and performance comparison.
- `screenshots/` – Evidence of Phase 6 tests.

## Conclusion

Phase 6 demonstrates database security, audit logging, access restrictions,
SQL injection prevention, and performance analysis using Oracle PL/SQL.
