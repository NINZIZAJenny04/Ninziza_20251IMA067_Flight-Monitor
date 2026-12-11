# Phase 6: SQL Trace and TKPROF Performance Comparison

## 1. Introduction

SQL Trace and TKPROF were used to examine the performance of two database transactions in the RwandAir Flight Schedule and Delay Monitoring System.

## 2. Transaction 1

**Query:** Count flights grouped by flight status.

```sql
SELECT FLIGHT_STATUS,
       COUNT(*) AS TOTAL_FLIGHTS
FROM FLIGHT_PERFORMANCE
GROUP BY FLIGHT_STATUS
ORDER BY FLIGHT_STATUS;
```

## 3. Transaction 2

**Query:** Count flight schedules grouped by origin airport.

```sql
SELECT ORIGIN_AIRPORT_ID,
       COUNT(*) AS TOTAL_SCHEDULES
FROM FLIGHT_SCHEDULE
GROUP BY ORIGIN_AIRPORT_ID
ORDER BY TOTAL_SCHEDULES DESC;
```

## 4. TKPROF Performance Results

| Metric | Transaction 1 | Transaction 2 |
|---|---:|---:|
| Parse calls | 4 | 12 |
| Execute calls | 4 | 12 |
| Fetch calls | 4 | 12 |
| CPU time | 0.00 seconds | 0.01 seconds |
| Elapsed time | 0.02 seconds | 0.01 seconds |
| Physical disk reads | 0 | 0 |
| Consistent reads | 24 | 12 |
| Rows processed | 16 | 12 |

## 5. Performance Analysis

Both transactions completed without physical disk reads.

Transaction 1 recorded 24 consistent reads and an elapsed time of 0.02 seconds. Transaction 2 recorded 12 consistent reads and an elapsed time of 0.01 seconds. Its execution plan also showed the use of the `IDX_SCHEDULE_ORIGIN` index.

Based on the recorded statistics, Transaction 2 had fewer consistent reads and a lower elapsed time in its trace session.

However, the statistics were collected over different numbers of executions. Transaction 1 was recorded four times, while Transaction 2 was recorded twelve times. Therefore, the results are observations from the two trace sessions and should not be treated as a controlled comparison of single executions.

**Explanation of Performance Changes**

The TKPROF results showed differences in the execution statistics of the two transactions. Transaction 2 recorded fewer consistent reads and a lower elapsed time than Transaction 1. Its execution plan also showed that Oracle used the IDX_SCHEDULE_ORIGIN index when retrieving schedules grouped by origin airport.

This demonstrates how indexes can help Oracle access data efficiently. However, the two transactions performed different queries and were executed different numbers of times. Therefore, the results do not prove that Transaction 2 is universally faster. They provide an observation of the performance of each transaction during its respective trace session.

## 6. Conclusion

SQL Trace and TKPROF provided useful information about SQL execution, CPU time, elapsed time, disk reads, and consistent reads. The results also demonstrated the use of an index in Transaction 2. These tools help identify database performance characteristics and support performance monitoring and optimization.
