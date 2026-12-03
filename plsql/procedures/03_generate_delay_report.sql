
-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase V: Procedure 3 - Generate Delay Report

CREATE OR REPLACE PROCEDURE PR_GENERATE_DELAY_REPORT (
    P_MIN_DELAY IN NUMBER,
    P_TOTAL_DELAYED OUT NUMBER,
    P_AVERAGE_DELAY OUT NUMBER,
    P_MAXIMUM_DELAY OUT NUMBER,
    P_MESSAGE OUT VARCHAR2
)
AS
    EX_INVALID_DELAY EXCEPTION;

BEGIN
    P_TOTAL_DELAYED := 0;
    P_AVERAGE_DELAY := 0;
    P_MAXIMUM_DELAY := 0;
    P_MESSAGE := NULL;

    -- Validate minimum delay input
    IF P_MIN_DELAY IS NULL OR P_MIN_DELAY < 0 THEN
        RAISE EX_INVALID_DELAY;
    END IF;

    -- Generate delayed flight statistics
    SELECT
        COUNT(*),
        NVL(AVG(DELAY_MINUTES), 0),
        NVL(MAX(DELAY_MINUTES), 0)
    INTO
        P_TOTAL_DELAYED,
        P_AVERAGE_DELAY,
        P_MAXIMUM_DELAY
    FROM FLIGHT_PERFORMANCE
    WHERE FLIGHT_STATUS = 'Delayed'
      AND DELAY_MINUTES >= P_MIN_DELAY;

    P_MESSAGE := 'Delay report generated successfully.';

EXCEPTION
    WHEN EX_INVALID_DELAY THEN
        P_MESSAGE := 'Error: Minimum delay must be zero or greater.';
        RAISE_APPLICATION_ERROR(-20021, P_MESSAGE);

    WHEN OTHERS THEN
        P_MESSAGE := 'Unexpected error while generating delay report: ' || SQLERRM;
        RAISE_APPLICATION_ERROR(-20022, P_MESSAGE);

END PR_GENERATE_DELAY_REPORT;
/
