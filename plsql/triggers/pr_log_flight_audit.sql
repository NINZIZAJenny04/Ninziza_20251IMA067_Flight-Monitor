/*
Student Name: Ninziza Jenny Deborah
Student ID: 20251IMA067
Group: B
Project: RwandAir Flight Schedule and Delay Monitoring System
Phase VI: Advanced Programming and Auditing
File: pr_log_flight_audit.sql
Description: Records allowed and denied database operations.
*/

CREATE OR REPLACE PROCEDURE PR_LOG_FLIGHT_AUDIT (
    P_TABLE_NAME IN VARCHAR2,
    P_OPERATION  IN VARCHAR2,
    P_RESULT     IN VARCHAR2,
    P_DETAILS    IN VARCHAR2 DEFAULT NULL
)
IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO FLIGHT_AUDIT_LOG (
        USER_NAME,
        ACTION_DATE,
        TABLE_NAME,
        OPERATION,
        RESULT,
        DETAILS
    )
    VALUES (
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        SYSTIMESTAMP,
        UPPER(P_TABLE_NAME),
        UPPER(P_OPERATION),
        UPPER(P_RESULT),
        P_DETAILS
    );

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/
SELECT OBJECT_NAME, STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME = 'PR_LOG_FLIGHT_AUDIT';
