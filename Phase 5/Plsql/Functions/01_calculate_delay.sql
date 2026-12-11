
-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase V: Function 1 - Calculate Flight Delay

CREATE OR REPLACE FUNCTION FN_CALCULATE_DELAY (
    P_SCHEDULED_TIME IN FLIGHT_SCHEDULE.SCHEDULED_DEPARTURE_TIME%TYPE,
    P_ACTUAL_TIME IN FLIGHT_PERFORMANCE.ACTUAL_DEPARTURE_TIME%TYPE
)
RETURN NUMBER
AS
    V_DELAY_MINUTES NUMBER;

    EX_MISSING_SCHEDULED_TIME EXCEPTION;

BEGIN
    -- Validate scheduled departure time
    IF P_SCHEDULED_TIME IS NULL THEN
        RAISE EX_MISSING_SCHEDULED_TIME;
    END IF;

    -- If actual departure is not available, return zero
    IF P_ACTUAL_TIME IS NULL THEN
        RETURN 0;
    END IF;

    -- Calculate delay in minutes
    V_DELAY_MINUTES := GREATEST(
        0,
        ROUND(
            (CAST(P_ACTUAL_TIME AS DATE) -
             CAST(P_SCHEDULED_TIME AS DATE)) * 1440
        )
    );

    RETURN V_DELAY_MINUTES;

EXCEPTION
    WHEN EX_MISSING_SCHEDULED_TIME THEN
        RAISE_APPLICATION_ERROR(
            -20031,
            'Error: Scheduled departure time cannot be NULL.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20032,
            'Unexpected error while calculating flight delay: ' || SQLERRM
        );

END FN_CALCULATE_DELAY;
/
