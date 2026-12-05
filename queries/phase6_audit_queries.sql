/*
Student Name: Ninziza Jenny Deborah
Student ID: 20251IMA067
Group: B
Project: RwandAir Flight Schedule and Delay Monitoring System
Phase VI: Audit Queries

Description:
Queries for examining allowed and denied database operations.
*/

-- 1. Display all audit records
SELECT *
FROM FLIGHT_AUDIT_LOG
ORDER BY AUDIT_ID DESC;

-- 2. Count operations by table, operation and result
SELECT TABLE_NAME,
       OPERATION,
       RESULT,
       COUNT(*) AS TOTAL_ATTEMPTS
FROM FLIGHT_AUDIT_LOG
GROUP BY TABLE_NAME, OPERATION, RESULT
ORDER BY TABLE_NAME, OPERATION, RESULT;

-- 3. Display denied operations
SELECT *
FROM FLIGHT_AUDIT_LOG
WHERE RESULT = 'DENIED'
ORDER BY ACTION_DATE DESC;

-- 4. Display allowed operations
SELECT *
FROM FLIGHT_AUDIT_LOG
WHERE RESULT = 'ALLOWED'
ORDER BY ACTION_DATE DESC;

-- 5. Count allowed and denied operations
SELECT RESULT,
       COUNT(*) AS TOTAL_ATTEMPTS
FROM FLIGHT_AUDIT_LOG
GROUP BY RESULT;
