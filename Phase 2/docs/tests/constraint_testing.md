
# Constraint Testing

## 1. Introduction

This document records the tests performed to verify that the database constraints in the RwandAir Flight Schedule and Delay Monitoring System are working correctly.

## 2. Constraint Test Results

| Test | Expected Error | Result |
|---|---|---|
| Duplicate primary key | ORA-00001 | Passed |
| Invalid foreign key | ORA-02291 | Passed |
| Invalid flight status | ORA-02290 | Passed |
| NULL flight status | ORA-01400 | Passed |

## 3. Conclusion

All four constraint tests passed. Oracle correctly rejected invalid records, confirming that the primary key, foreign key, CHECK, and NOT NULL constraints are functioning as expected.

## 4. Foreign Key Delete Rules

The database uses the following delete rules to maintain referential integrity.

| Foreign Key Constraint | Table | Delete Rule |
|---|---|---|
| FK_FLIGHT_AIRLINE | FLIGHT | NO ACTION |
| FK_PERFORMANCE_SCHEDULE | FLIGHT_PERFORMANCE | CASCADE |
| FK_SCHEDULE_ORIGIN_AIRPORT | FLIGHT_SCHEDULE | NO ACTION |
| FK_SCHEDULE_FLIGHT | FLIGHT_SCHEDULE | NO ACTION |
| FK_SCHEDULE_DEST_AIRPORT | FLIGHT_SCHEDULE | NO ACTION |

**Explanation:**

- NO ACTION prevents deleting a parent record when related child records exist.
- CASCADE automatically deletes related performance records when their schedule record is deleted.

The delete rules were verified using Oracle's USER_CONSTRAINTS data dictionary view.
## 5. NO ACTION Delete Rule Test

**Test:** Attempted to delete the airline record with AIRLINE_ID = 1 while flight records still referenced it.

**SQL command:**
```sql
DELETE FROM AIRLINE
WHERE AIRLINE_ID = 1;
```

**Result:** ORA-02292: integrity constraint (RWA_PROJECT.FK_FLIGHT_AIRLINE) violated - child record found.

**Conclusion:** The test passed. Oracle prevented the deletion because related flight records exist, confirming that the NO ACTION delete rule works correctly.
## 6. CASCADE Delete Rule Test

**Test:** Created temporary schedule and performance records using ID 9999, then deleted the temporary schedule.

**SQL command:**
```sql
DELETE FROM FLIGHT_SCHEDULE
WHERE SCHEDULE_ID = 9999;
```

**Verification command:**
```sql
SELECT COUNT(*) AS REMAINING_PERFORMANCE
FROM FLIGHT_PERFORMANCE
WHERE PERFORMANCE_ID = 9999;
```

**Result:** The query returned 0, confirming that the related performance record was automatically deleted.

**Conclusion:** The test passed. The ON DELETE CASCADE rule works correctly.
## 7. Index Testing and Execution Plan

**Test:** Checked whether Oracle uses an index when searching for a flight by its flight number.

**SQL query:**
```sql
EXPLAIN PLAN FOR
SELECT *
FROM FLIGHT
WHERE FLIGHT_NUMBER = 'WB140';
```

**Execution plan result:**

- INDEX UNIQUE SCAN
- TABLE ACCESS BY INDEX ROWID
- Index used: UQ_FLIGHT_NUMBER

**Conclusion:** The test passed. Oracle used the UQ_FLIGHT_NUMBER index to find the requested flight instead of performing a full table scan.

The temporary test records were deleted, and the changes were committed.
## 8. Second Index Test: Flight Schedule Date

**Test:** Checked whether Oracle uses the date-and-time index when searching for schedules on a specific date.

**SQL query:**
```sql
EXPLAIN PLAN FOR
SELECT *
FROM FLIGHT_SCHEDULE
WHERE FLIGHT_DATE = DATE '2026-11-12';
```

**Execution plan result:**
- INDEX RANGE SCAN
- TABLE ACCESS BY INDEX ROWID BATCHED
- Index used: IDX_SCHEDULE_DATE_TIME
- Estimated rows: 63

**Conclusion:** The test passed. Oracle used the IDX_SCHEDULE_DATE_TIME index to retrieve flight schedules for the selected date.
## 9. Flight Reporting View Test

**View tested:** VW_FLIGHT_REPORTING

**SQL query:**
```sql
SELECT *
FROM VW_FLIGHT_REPORTING
WHERE ROWNUM <= 5;
```

**Result:** The query successfully returned five flight records containing flight details, airline information, origin, destination, scheduled and actual departure times, flight status, and delay minutes.
**Conclusion:** The test passed. The flight reporting view successfully combines information from the related database tables and displays it for reporting purposes.

## 10. Flight Summary View Test

**View tested:** VW_FLIGHT_SUMMARY

**SQL query:**
```sql
SELECT *
FROM VW_FLIGHT_SUMMARY;
```

**Result:** The query returned flight statistics grouped by flight status, including total flights and average delay.

| Flight Status | Total Flights | Average Delay |
|---|---:|---:|
| En-Route | 182 | 2.27 minutes |
| Delayed | 132 | 89.69 minutes |
| Landed | 179 | 2.73 minutes |
| Scheduled | 7 | 0 minutes |

**Conclusion:** The test passed. The flight summary view successfully provides flight counts and average delay information for each status.

## 11. Read-Only View Test

**View tested:** VW_AIRLINE_PROTECTED

**Read query:**
```sql
SELECT *
FROM VW_AIRLINE_PROTECTED;
```

**Update test:**
```sql
UPDATE VW_AIRLINE_PROTECTED
SET AIRLINE_NAME = 'Test Airline'
WHERE AIRLINE_ID = 1;
```

**Result:** Oracle returned ORA-42399: cannot perform a DML operation on a read-only view.

**Conclusion:** The test passed. The view allows users to retrieve airline information but prevents modifications through the view because it was created using WITH READ ONLY.
