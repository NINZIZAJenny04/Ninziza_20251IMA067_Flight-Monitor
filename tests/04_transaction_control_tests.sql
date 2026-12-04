
-- ============================================================
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Course: INSY 8311 - Database Development with PL/SQL
-- Student: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- File: 04_transaction_control_tests.sql
-- Purpose: Test SAVEPOINT, ROLLBACK TO, and COMMIT
-- ============================================================

-- TEST 1: SAVEPOINT AND ROLLBACK TO

-- Check the original departure time
SELECT SCHEDULE_ID, SCHEDULED_DEPARTURE_TIME
FROM FLIGHT_SCHEDULE
WHERE SCHEDULE_ID = 1;

-- Create a savepoint
SAVEPOINT TEST_SAVEPOINT;

-- Temporarily change the departure time by one minute
UPDATE FLIGHT_SCHEDULE
SET SCHEDULED_DEPARTURE_TIME =
    SCHEDULED_DEPARTURE_TIME + INTERVAL '1' MINUTE
WHERE SCHEDULE_ID = 1;

-- Roll back the temporary change
ROLLBACK TO TEST_SAVEPOINT;

-- Verify that the original time was restored
SELECT SCHEDULE_ID, SCHEDULED_DEPARTURE_TIME
FROM FLIGHT_SCHEDULE
WHERE SCHEDULE_ID = 1;

-- Expected result: Original departure time is restored
-- 12-NOV-26 07:10 PM

-- TEST 2: COMMIT AND ROLLBACK IN PROJECT PROCEDURE

-- COMMIT and ROLLBACK are implemented in:
-- PR_PROCESS_DELAYED_FLIGHTS
--
-- COMMIT saves successfully processed delayed-flight records.
-- ROLLBACK handles errors during processing.

-- ============================================================
-- END OF TRANSACTION CONTROL TESTS
-- ============================================================

