
/*
Student Name: Ninziza Jenny Deborah
Student ID: 20251IMA067
Group: B
Project: RwandAir Flight Schedule and Delay Monitoring System
Phase VI: Advanced Programming and Auditing
File: trg_flight_performance_audit.sql
Description: Blocks and audits restricted operations on FLIGHT_PERFORMANCE.
*/

CREATE OR REPLACE TRIGGER TRG_FLIGHT_PERFORMANCE_AUDIT
BEFORE INSERT OR UPDATE OR DELETE ON FLIGHT_PERFORMANCE
DECLARE
    V_OPERATION VARCHAR2(10);
    V_RESULT VARCHAR2(10);
BEGIN
    IF INSERTING THEN
        V_OPERATION := 'INSERT';
    ELSIF UPDATING THEN
        V_OPERATION := 'UPDATE';
    ELSE
        V_OPERATION := 'DELETE';
    END IF;

    V_RESULT := FN_CHECK_RESTRICTED_DAY(SYSDATE);

    IF V_RESULT = 'DENIED' THEN
        PR_LOG_FLIGHT_AUDIT(
            'FLIGHT_PERFORMANCE',
            V_OPERATION,
            'DENIED',
            'Operation blocked because today is a weekday or public holiday.'
        );

        RAISE_APPLICATION_ERROR(
            -20003,
            'Operation denied on weekdays or public holidays.'
        );
    ELSE
        PR_LOG_FLIGHT_AUDIT(
            'FLIGHT_PERFORMANCE',
            V_OPERATION,
            'ALLOWED',
            'Operation permitted.'
        );
    END IF;
END;
/
