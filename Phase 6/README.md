# Phase 6 – Database Security, Auditing and Performance

## 1. Introduction

This phase implements database security, auditing, public holiday restrictions, SQL injection protection, and SQL performance analysis for the **RwandAir Flight Schedule and Delay Monitoring System** using Oracle Database 21c and PL/SQL.

## 2. Main Components

1. **Holiday Management:** Created the `HOLIDAYS` table to store public holidays used by the database restriction rules.
2. **Audit Logging:** Created the `FLIGHT_AUDIT_LOG` table to record permitted and denied database operations.
3. **Database Triggers:** Implemented triggers on `FLIGHT`, `FLIGHT_SCHEDULE`, and `FLIGHT_PERFORMANCE` to enforce restrictions and record audit activities.
4. **Security Functions:** Implemented `FN_CHECK_RESTRICTED_DAY` to check restricted days and `FN_SAFE_FLIGHT_LOOKUP` to support safe, parameterized flight lookups.
5. **Audit Procedure:** Implemented `PR_LOG_FLIGHT_AUDIT` to record audit information, including the database user, date, table, operation, result, and details.
6. **Performance Analysis:** Used SQL Trace and TKPROF to analyze two database transactions.

## 3. Security Rules and Testing

The database restricts INSERT, UPDATE, and DELETE operations on weekdays and public holidays. Permitted operations are recorded as `ALLOWED`, while blocked operations are recorded as `DENIED`.

Testing confirmed that the restriction mechanism blocked INSERT, UPDATE, and DELETE operations on the protected tables.

The audit log contains denied operations for:

- `FLIGHT`
- `FLIGHT_SCHEDULE`
- `FLIGHT_PERFORMANCE`

The audit records include the user name, action date, table name, operation, result, and explanation.

## 4. Unauthorized Access Prevention

A separate database user, `RWA_TEST_USER`, was used to test access restrictions.

An attempt to execute:

```sql
SELECT * FROM RWA_PROJECT.FLIGHT;
```

was rejected with `ORA-00942: table or view does not exist`.

This demonstrates that the test user could not access the protected project table.

## 5. SQL Injection Protection

The `FN_SAFE_FLIGHT_LOOKUP` function uses a parameterized lookup to prevent user input from being interpreted as executable SQL.

Testing confirmed:

- A normal flight lookup for `WB100` returned a valid result.
- An SQL injection test input returned no matching result.

## 6. Performance Analysis

SQL Trace and TKPROF were used to analyze two database transactions.

The generated TKPROF reports were:

- `transaction1_tkprof.prf`
- `transaction2_tkprof.prf`

The analysis examined execution statistics, elapsed time, CPU time, consistent reads, physical reads, and returned rows.

The two transactions had different execution statistics, providing information about database query processing and resource usage.

## 7. Project Evidence

Screenshots are stored in the `screenshots/` folder and include:

- `phase6_database_objects_valid.png`
- `phase6_flight_delete_denied.png`
- `phase6_flight_performance_delete_denied.png`
- `phase6_weekday_insert_denied.png`
- `phase6_weekday_delete_denied.png`
- `phase6_denied_operations_audit.png`
- `phase6_unauthorized_access_denied.png`
- `phase6_normal_flight_lookup.png`
- `phase6_sql_injection_test.png`
- `phase6_trace_transaction1.png`
- `phase6_transaction2_trace.png`

These screenshots provide evidence of database objects, security tests, audit logging, and performance analysis.

## 8. Conclusion

Phase 6 demonstrates the implementation of database security, weekday and public holiday restrictions, audit logging, unauthorized access prevention, SQL injection protection, and performance analysis using Oracle PL/SQL.

The phase strengthens the reliability, accountability, and security of the RwandAir Flight Schedule and Delay Monitoring System.
