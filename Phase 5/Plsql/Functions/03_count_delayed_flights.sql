
-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase 5: Function 3 - Count Delayed Flights

CREATE OR REPLACE FUNCTION FN_COUNT_DELAYED_FLIGHTS (
    P_MIN_DELAY IN NUMBER
)
RETURN NUMBER
AS
    V_TOTAL_DELAYED NUMBER;

    EX_INVALID_DELAY EXCEPTION;

BEGIN
    -- Validate minimum delay
    IF P_MIN_DELAY IS NULL OR P_MIN_DELAY < 0 THEN
        RAISE EX_INVALID_DELAY;
    END IF;

    -- Count delayed flights
    SELECT COUNT(*)
    INTO V_TOTAL_DELAYED
    FROM FLIGHT_PERFORMANCE
    WHERE FLIGHT_STATUS = 'Delayed'
      AND DELAY_MINUTES >= P_MIN_DELAY;

    RETURN V_TOTAL_DELAYED;

EXCEPTION
    WHEN EX_INVALID_DELAY THEN
        RAISE_APPLICATION_ERROR(
            -20051,
            'Error: Minimum delay must be zero or greater.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20052,
            'Unexpected error while counting delayed flights: ' || SQLERRM
        );

END FN_COUNT_DELAYED_FLIGHTS;
/
