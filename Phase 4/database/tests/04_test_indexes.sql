-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase IV: Index Tests

-- Test 1: List all indexes and their status
SELECT
    INDEX_NAME,
    TABLE_NAME,
    UNIQUENESS,
    STATUS
FROM USER_INDEXES
ORDER BY TABLE_NAME, INDEX_NAME;

-- Test 2: Check index usage for flight number search
EXPLAIN PLAN FOR
SELECT *
FROM FLIGHT
WHERE FLIGHT_NUMBER = 'WB140';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);

-- Test 3: Check index usage for flight date search
EXPLAIN PLAN FOR
SELECT *
FROM FLIGHT_SCHEDULE
WHERE FLIGHT_DATE = DATE '2026-11-12';

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);