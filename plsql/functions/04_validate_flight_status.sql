
-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase V: Function 4 - Validate Flight Status

CREATE OR REPLACE FUNCTION FN_VALIDATE_FLIGHT_STATUS (
    P_FLIGHT_STATUS IN FLIGHT_PERFORMANCE.FLIGHT_STATUS%TYPE
)
RETURN VARCHAR2
AS
    EX_INVALID_STATUS EXCEPTION;

BEGIN
    -- Validate the supplied flight status
    IF P_FLIGHT_STATUS IS NULL OR
       P_FLIGHT_STATUS NOT IN
       ('Scheduled', 'Delayed', 'En-Route', 'Landed', 'Cancelled') THEN
        RAISE EX_INVALID_STATUS;
    END IF;

    RETURN 'VALID';

EXCEPTION
    WHEN EX_INVALID_STATUS THEN
        RAISE_APPLICATION_ERROR(
            -20061,
            'Error: Invalid flight status. Use Scheduled, Delayed, En-Route, Landed, or Cancelled.'
        );

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20062,
            'Unexpected error while validating flight status: ' || SQLERRM
        );

END FN_VALIDATE_FLIGHT_STATUS;
/
