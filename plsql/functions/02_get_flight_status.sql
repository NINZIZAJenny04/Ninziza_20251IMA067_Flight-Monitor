
-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase V: Function 2 - Get Flight Status

CREATE OR REPLACE FUNCTION FN_GET_FLIGHT_STATUS (
    P_SCHEDULE_ID IN FLIGHT_SCHEDULE.SCHEDULE_ID%TYPE
)
RETURN VARCHAR2
AS
    V_FLIGHT_STATUS FLIGHT_PERFORMANCE.FLIGHT_STATUS%TYPE;

    EX_INVALID_SCHEDULE EXCEPTION;
    EX_NO_PERFORMANCE EXCEPTION;

BEGIN
    -- Validate schedule ID
    IF P_SCHEDULE_ID IS NULL OR P_SCHEDULE_ID <= 0 THEN
        RAISE EX_INVALID_SCHEDULE;
    END IF;

    -- Retrieve flight status
    BEGIN
        SELECT FLIGHT_STATUS
        INTO V_FLIGHT_STATUS
        FROM FLIGHT_PERFORMANCE
        WHERE SCHEDULE_ID = P_SCHEDULE_ID;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE EX_NO_PERFORMANCE;
        WHEN TOO_MANY_ROWS THEN
            RAISE_APPLICATION_ERROR(
                -20043,
                'Error: Multiple performance records exist for this schedule.'
            );
    END;

    RETURN V_FLIGHT_STATUS;

EXCEPTION
    WHEN EX_INVALID_SCHEDULE THEN
        RAISE_APPLICATION_ERROR(
            -20041,
            'Error: A valid positive schedule ID is required.'
        );

    WHEN EX_NO_PERFORMANCE THEN
        RAISE_APPLICATION_ERROR(
            -20042,
            'Error: No performance record exists for this schedule.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20044,
            'Unexpected error while retrieving flight status: ' || SQLERRM
        );

END FN_GET_FLIGHT_STATUS;
/
