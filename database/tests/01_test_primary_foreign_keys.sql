-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase IV: Primary Key and Foreign Key Tests

-- Test 1: Check primary key uniqueness
SELECT COUNT(*) AS TOTAL_SCHEDULES,
       COUNT(DISTINCT SCHEDULE_ID) AS UNIQUE_SCHEDULE_IDS
FROM FLIGHT_SCHEDULE;

-- Test 2: Check foreign key relationships
SELECT COUNT(*) AS INVALID_FLIGHT_REFERENCES
FROM FLIGHT_SCHEDULE s
LEFT JOIN FLIGHT f ON s.FLIGHT_ID = f.FLIGHT_ID
WHERE f.FLIGHT_ID IS NULL;

-- Test 3: Check performance-to-schedule references
SELECT COUNT(*) AS INVALID_SCHEDULE_REFERENCES
FROM FLIGHT_PERFORMANCE p
LEFT JOIN FLIGHT_SCHEDULE s ON p.SCHEDULE_ID = s.SCHEDULE_ID
WHERE s.SCHEDULE_ID IS NULL;