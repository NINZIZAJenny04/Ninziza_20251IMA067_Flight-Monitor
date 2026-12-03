-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase IV: Delete Rule Tests

-- Test 1: Check foreign key delete rules
SELECT
    CONSTRAINT_NAME,
    TABLE_NAME,
    DELETE_RULE
FROM USER_CONSTRAINTS
WHERE CONSTRAINT_TYPE = 'R'
ORDER BY TABLE_NAME;

-- Test 2: Check that performance records reference schedules
SELECT COUNT(*) AS INVALID_REFERENCES
FROM FLIGHT_PERFORMANCE p
LEFT JOIN FLIGHT_SCHEDULE s
    ON p.SCHEDULE_ID = s.SCHEDULE_ID
WHERE s.SCHEDULE_ID IS NULL;