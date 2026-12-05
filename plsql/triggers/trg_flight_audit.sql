/*
Student Name: Ninziza Jenny Deborah
Student ID: 20251IMA067
Group: B
Project: RwandAir Flight Schedule and Delay Monitoring System
Phase VI: Advanced Programming and Auditing
File: trg_flight_audit.sql

Description:
Prevents INSERT, UPDATE and DELETE operations on FLIGHT
during weekdays and public holidays, and records audit results.
*/

CREATE OR REPLACE TRIGGER TRG_FLIGHT_AUDIT
BEFORE INSERT OR UPDATE OR DELETE ON FLIGHT
DECLARE
    V_RESULT VARCHAR2(10);
    V_OPERATION VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        V_OPERATION := 'INSERT';
    ELSIF UPDATING THEN
        V_OPERATION := 'UPDATE';
    ELSIF DELETING THEN
        V_OPERATION := 'DELETE';
    END IF;

    V_RESULT := FN_CHECK_RESTRICTED_DAY(SYSDATE);

    IF V_RESULT = 'DENIED' THEN
        PR_LOG_FLIGHT_AUDIT(
            'FLIGHT',
            V_OPERATION,
            'DENIED',
            'Operation blocked because today is a weekday or public holiday.'
        );

        RAISE_APPLICATION_ERROR(
            -20002,
            'Operation denied on weekdays or public holidays.'
        );
    ELSE
        PR_LOG_FLIGHT_AUDIT(
            'FLIGHT',
            V_OPERATION,
            'ALLOWED',
            'Operation permitted.'
        );
    END IF;
END;
/
