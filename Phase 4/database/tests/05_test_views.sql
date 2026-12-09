-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase IV: View Tests

-- Test 1: Test the flight reporting view
SELECT *
FROM VW_FLIGHT_REPORTING
WHERE ROWNUM <= 5;

-- Test 2: Test the flight summary view
SELECT *
FROM VW_FLIGHT_SUMMARY;

-- Test 3: Test the protected airline view
SELECT *
FROM VW_AIRLINE_PROTECTED;

-- Test 4: Check that all views are valid
SELECT OBJECT_NAME, STATUS
FROM USER_OBJECTS
WHERE OBJECT_TYPE = 'VIEW'
ORDER BY OBJECT_NAME;