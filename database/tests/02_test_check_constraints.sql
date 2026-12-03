-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase IV: Check Constraint Tests

-- Test 1: Check for invalid flight statuses
SELECT COUNT(*) AS INVALID_STATUSES
FROM FLIGHT_PERFORMANCE
WHERE FLIGHT_STATUS NOT IN (
    'Scheduled', 'Delayed', 'En-Route', 'Landed', 'Cancelled'
);

-- Test 2: Check for negative delay minutes
SELECT COUNT(*) AS NEGATIVE_DELAYS
FROM FLIGHT_PERFORMANCE
WHERE DELAY_MINUTES < 0;

-- Test 3: Check for NULL flight statuses
SELECT COUNT(*) AS NULL_STATUSES
FROM FLIGHT_PERFORMANCE
WHERE FLIGHT_STATUS IS NULL;