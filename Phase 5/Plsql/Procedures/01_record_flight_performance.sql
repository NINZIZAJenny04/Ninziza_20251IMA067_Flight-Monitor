
-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase 5: Procedure 1 - Record Flight Performance

CREATE OR REPLACE PROCEDURE PR_RECORD_FLIGHT_PERFORMANCE (
    P_SCHEDULE_ID IN FLIGHT_SCHEDULE.SCHEDULE_ID%TYPE,
    P_ACTUAL_DEPARTURE IN FLIGHT_PERFORMANCE.ACTUAL_DEPARTURE_TIME%TYPE,
    P_FLIGHT_STATUS IN FLIGHT_PERFORMANCE.FLIGHT_STATUS%TYPE,
    P_PERFORMANCE_ID OUT FLIGHT_PERFORMANCE.PERFORMANCE_ID%TYPE,
    P_MESSAGE OUT VARCHAR2
)
AS
    V_SCHEDULED_TIME FLIGHT_SCHEDULE.SCHEDULED_DEPARTURE_TIME%TYPE;
    V_DELAY_MINUTES FLIGHT_PERFORMANCE.DELAY_MINUTES%TYPE;
    V_EXISTING_COUNT NUMBER;

    EX_INVALID_STATUS EXCEPTION;
    EX_DUPLICATE_PERFORMANCE EXCEPTION;
    EX_MISSING_ACTUAL_TIME EXCEPTION;

BEGIN
    P_PERFORMANCE_ID := NULL;
    P_MESSAGE := NULL;

    -- Validate flight status
    IF P_FLIGHT_STATUS IS NULL OR
       P_FLIGHT_STATUS NOT IN
       ('Scheduled', 'Delayed', 'En-Route', 'Landed', 'Cancelled') THEN
        RAISE EX_INVALID_STATUS;
    END IF;

    -- Check that the schedule exists
    SELECT SCHEDULED_DEPARTURE_TIME
    INTO V_SCHEDULED_TIME
    FROM FLIGHT_SCHEDULE
    WHERE SCHEDULE_ID = P_SCHEDULE_ID;

    -- Prevent duplicate performance records
    SELECT COUNT(*)
    INTO V_EXISTING_COUNT
    FROM FLIGHT_PERFORMANCE
    WHERE SCHEDULE_ID = P_SCHEDULE_ID;

    IF V_EXISTING_COUNT > 0 THEN
        RAISE EX_DUPLICATE_PERFORMANCE;
    END IF;

    -- Check actual departure time
    IF P_FLIGHT_STATUS <> 'Scheduled'
       AND P_ACTUAL_DEPARTURE IS NULL THEN
        RAISE EX_MISSING_ACTUAL_TIME;
    END IF;

    -- Calculate delay
    IF P_ACTUAL_DEPARTURE IS NULL THEN
        V_DELAY_MINUTES := 0;
    ELSE
        V_DELAY_MINUTES := GREATEST(
            0,
            ROUND(
                (CAST(P_ACTUAL_DEPARTURE AS DATE) -
                 CAST(V_SCHEDULED_TIME AS DATE)) * 1440
            )
        );
    END IF;

    -- Insert flight performance
    INSERT INTO FLIGHT_PERFORMANCE (
        PERFORMANCE_ID,
        SCHEDULE_ID,
        ACTUAL_DEPARTURE_TIME,
        FLIGHT_STATUS,
        DELAY_MINUTES
    )
    VALUES (
        SEQ_FLIGHT_PERFORMANCE.NEXTVAL,
        P_SCHEDULE_ID,
        P_ACTUAL_DEPARTURE,
        P_FLIGHT_STATUS,
        V_DELAY_MINUTES
    )
    RETURNING PERFORMANCE_ID INTO P_PERFORMANCE_ID;

    P_MESSAGE := 'Flight performance recorded successfully.';

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        P_MESSAGE := 'Error: The requested flight schedule does not exist.';
        RAISE_APPLICATION_ERROR(-20001, P_MESSAGE);

    WHEN EX_INVALID_STATUS THEN
        P_MESSAGE := 'Error: Invalid flight status.';
        RAISE_APPLICATION_ERROR(-20002, P_MESSAGE);

    WHEN EX_DUPLICATE_PERFORMANCE THEN
        P_MESSAGE := 'Error: Performance already exists for this schedule.';
        RAISE_APPLICATION_ERROR(-20003, P_MESSAGE);

    WHEN EX_MISSING_ACTUAL_TIME THEN
        P_MESSAGE := 'Error: Actual departure time is required for this status.';
        RAISE_APPLICATION_ERROR(-20004, P_MESSAGE);

    WHEN DUP_VAL_ON_INDEX THEN
        P_MESSAGE := 'Error: Duplicate performance identifier.';
        RAISE_APPLICATION_ERROR(-20005, P_MESSAGE);

    WHEN OTHERS THEN
        P_MESSAGE := 'Unexpected database error: ' || SQLERRM;
        RAISE;
END PR_RECORD_FLIGHT_PERFORMANCE;
/
