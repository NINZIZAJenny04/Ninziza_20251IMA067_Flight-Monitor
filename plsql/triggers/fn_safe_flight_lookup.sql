/*
Student Name: Ninziza Jenny Deborah
Student ID: 20251IMA067
Group: B
Project: RwandAir Flight Schedule and Delay Monitoring System
Phase VI: SQL Injection Protection
*/

CREATE OR REPLACE FUNCTION FN_SAFE_FLIGHT_LOOKUP (
    P_FLIGHT_NUMBER IN VARCHAR2
)
RETURN NUMBER
IS
    V_COUNT NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO V_COUNT
    FROM FLIGHT
    WHERE FLIGHT_NUMBER = P_FLIGHT_NUMBER;

    RETURN V_COUNT;
END;
