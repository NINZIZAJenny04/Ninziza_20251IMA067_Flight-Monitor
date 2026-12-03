
-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase V: Procedure 2 - Update Flight Performance

CREATE OR REPLACE PROCEDURE PR_UPDATE_FLIGHT_PERFORMANCE (
    P_SCHEDULE_ID IN FLIGHT_SCHEDULE.SCHEDULE_ID%TYPE,
    P_ACTUAL_DEPARTURE IN FLIGHT_PERFORMANCE.ACTUAL_DEPARTURE_TIME%TYPE,
    P_FLIGHT_STATUS IN FLIGHT_PERFORMANCE.FLIGHT_STATUS%TYPE,
    P_MESSAGE OUT VARCHAR2
)
AS
    V_SCHEDULED_TIME FLIGHT_SCHEDULE.SCHEDULED_DEPARTURE_TIME%TYPE;
    V_DELAY_MINUTES FLIGHT_PERFORMANCE.DELAY_MINUTES%TYPE;
    V_EXISTING_COUNT NUMBER;

    EX_INVALID_STATUS EXCEPTION;
    EX_MISSING_ACTUAL_TIME EXCEPTION;
    EX_NO_PERFORMANCE EXCEPTION;

BEGIN
    P_MESSAGE := NULL;

    -- Validate flight status
    IF P_FLIGHT_STATUS IS NULL OR
       P_FLIGHT_STATUS NOT IN
       ('Scheduled', 'Delayed', 'En-Route', 'Landed', 'Cancelled') THEN
        RAISE EX_INVALID_STATUS;
    END IF;

    -- Check that the flight schedule exists
    SELECT SCHEDULED_DEPARTURE_TIME
    INTO V_SCHEDULED_TIME
    FROM FLIGHT_SCHEDULE
    WHERE SCHEDULE_ID = P_SCHEDULE_ID;

    -- Check that performance record exists
    SELECT COUNT(*)
    INTO V_EXISTING_COUNT
    FROM FLIGHT_PERFORMANCE
    WHERE SCHEDULE_ID = P_SCHEDULE_ID;

    IF V_EXISTING_COUNT = 0 THEN
        RAISE EX_NO_PERFORMANCE;
    END IF;

    -- Actual departure is required for completed or active statuses
    IF P_FLIGHT_STATUS <> 'Scheduled'
       AND P_ACTUAL_DEPARTURE IS NULL THEN
        RAISE EX_MISSING_ACTUAL_TIME;
    END IF;

    -- Calculate delay in minutes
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

    -- Update flight performance
    UPDATE FLIGHT_PERFORMANCE
    SET ACTUAL_DEPARTURE_TIME = P_ACTUAL_DEPARTURE,
        FLIGHT_STATUS = P_FLIGHT_STATUS,
        DELAY_MINUTES = V_DELAY_MINUTES
    WHERE SCHEDULE_ID = P_SCHEDULE_ID;

    P_MESSAGE := 'Flight performance updated successfully.';

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        P_MESSAGE := 'Error: The requested flight schedule does not exist.';
        RAISE_APPLICATION_ERROR(-20011, P_MESSAGE);

    WHEN EX_INVALID_STATUS THEN
        P_MESSAGE := 'Error: Invalid flight status.';
        RAISE_APPLICATION_ERROR(-20012, P_MESSAGE);

    WHEN EX_MISSING_ACTUAL_TIME THEN
        P_MESSAGE := 'Error: Actual departure time is required for this status.';
        RAISE_APPLICATION_ERROR(-20013, P_MESSAGE);

    WHEN EX_NO_PERFORMANCE THEN
        P_MESSAGE := 'Error: No performance record exists for this schedule.';
        RAISE_APPLICATION_ERROR(-20014, P_MESSAGE);

    WHEN OTHERS THEN
        P_MESSAGE := 'Unexpected error while updating flight performance: ' || SQLERRM;
        RAISE_APPLICATION_ERROR(-20015, P_MESSAGE);

END PR_UPDATE_FLIGHT_PERFORMANCE;
/
