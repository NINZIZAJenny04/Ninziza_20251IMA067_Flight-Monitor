
-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase 5: Package Body - Flight Management

CREATE OR REPLACE PACKAGE BODY PKG_FLIGHT_MANAGEMENT
AS

    -- PRIVATE FUNCTION: Validate flight status
    -- This function is hidden from users of the package.

    FUNCTION PRIVATE_IS_VALID_STATUS (
        P_FLIGHT_STATUS IN FLIGHT_PERFORMANCE.FLIGHT_STATUS%TYPE
    )
    RETURN BOOLEAN
    AS
    BEGIN
        RETURN P_FLIGHT_STATUS IN (
            'Scheduled',
            'Delayed',
            'En-Route',
            'Landed',
            'Cancelled'
        );

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20101,
                'Error in private flight status validation: ' || SQLERRM
            );
    END PRIVATE_IS_VALID_STATUS;


    -- 1. Record flight performance

    PROCEDURE RECORD_PERFORMANCE (
        P_SCHEDULE_ID IN FLIGHT_SCHEDULE.SCHEDULE_ID%TYPE,
        P_ACTUAL_DEPARTURE IN FLIGHT_PERFORMANCE.ACTUAL_DEPARTURE_TIME%TYPE,
        P_FLIGHT_STATUS IN FLIGHT_PERFORMANCE.FLIGHT_STATUS%TYPE,
        P_PERFORMANCE_ID OUT FLIGHT_PERFORMANCE.PERFORMANCE_ID%TYPE,
        P_MESSAGE OUT VARCHAR2
    )
    AS
    BEGIN
        PR_RECORD_FLIGHT_PERFORMANCE(
            P_SCHEDULE_ID,
            P_ACTUAL_DEPARTURE,
            P_FLIGHT_STATUS,
            P_PERFORMANCE_ID,
            P_MESSAGE
        );

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20102,
                'Package error while recording performance: ' || SQLERRM
            );
    END RECORD_PERFORMANCE;


    -- 2. Update flight performance

    PROCEDURE UPDATE_PERFORMANCE (
        P_SCHEDULE_ID IN FLIGHT_SCHEDULE.SCHEDULE_ID%TYPE,
        P_ACTUAL_DEPARTURE IN FLIGHT_PERFORMANCE.ACTUAL_DEPARTURE_TIME%TYPE,
        P_FLIGHT_STATUS IN FLIGHT_PERFORMANCE.FLIGHT_STATUS%TYPE,
        P_MESSAGE OUT VARCHAR2
    )
    AS
    BEGIN
        PR_UPDATE_FLIGHT_PERFORMANCE(
            P_SCHEDULE_ID,
            P_ACTUAL_DEPARTURE,
            P_FLIGHT_STATUS,
            P_MESSAGE
        );

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20103,
                'Package error while updating performance: ' || SQLERRM
            );
    END UPDATE_PERFORMANCE;


    -- 3. Generate delay report

    PROCEDURE GENERATE_DELAY_REPORT (
        P_MIN_DELAY IN NUMBER,
        P_TOTAL_DELAYED OUT NUMBER,
        P_AVERAGE_DELAY OUT NUMBER,
        P_MAXIMUM_DELAY OUT NUMBER,
        P_MESSAGE OUT VARCHAR2
    )
    AS
    BEGIN
        PR_GENERATE_DELAY_REPORT(
            P_MIN_DELAY,
            P_TOTAL_DELAYED,
            P_AVERAGE_DELAY,
            P_MAXIMUM_DELAY,
            P_MESSAGE
        );

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20104,
                'Package error while generating delay report: ' || SQLERRM
            );
    END GENERATE_DELAY_REPORT;


    -- 4. Calculate flight delay

    FUNCTION CALCULATE_DELAY (
        P_SCHEDULED_TIME IN FLIGHT_SCHEDULE.SCHEDULED_DEPARTURE_TIME%TYPE,
        P_ACTUAL_TIME IN FLIGHT_PERFORMANCE.ACTUAL_DEPARTURE_TIME%TYPE
    )
    RETURN NUMBER
    AS
    BEGIN
        RETURN FN_CALCULATE_DELAY(
            P_SCHEDULED_TIME,
            P_ACTUAL_TIME
        );

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20105,
                'Package error while calculating delay: ' || SQLERRM
            );
    END CALCULATE_DELAY;


    -- 5. Get flight status

    FUNCTION GET_FLIGHT_STATUS (
        P_SCHEDULE_ID IN FLIGHT_SCHEDULE.SCHEDULE_ID%TYPE
    )
    RETURN VARCHAR2
    AS
    BEGIN
        RETURN FN_GET_FLIGHT_STATUS(P_SCHEDULE_ID);

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20106,
                'Package error while retrieving flight status: ' || SQLERRM
            );
    END GET_FLIGHT_STATUS;


    -- 6. Count delayed flights

    FUNCTION COUNT_DELAYED_FLIGHTS (
        P_MIN_DELAY IN NUMBER
    )
    RETURN NUMBER
    AS
    BEGIN
        RETURN FN_COUNT_DELAYED_FLIGHTS(P_MIN_DELAY);

    EXCEPTION
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(
                -20107,
                'Package error while counting delayed flights: ' || SQLERRM
            );
    END COUNT_DELAYED_FLIGHTS;


    -- 7. Validate flight status

    FUNCTION VALIDATE_FLIGHT_STATUS (
        P_FLIGHT_STATUS IN FLIGHT_PERFORMANCE.FLIGHT_STATUS%TYPE
    )
    RETURN VARCHAR2
    AS
    BEGIN
        IF PRIVATE_IS_VALID_STATUS(P_FLIGHT_STATUS) THEN
            RETURN 'VALID';
        ELSE
            RAISE_APPLICATION_ERROR(
                -20108,
                'Error: Invalid flight status.'
            );
        END IF;

    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END VALIDATE_FLIGHT_STATUS;

END PKG_FLIGHT_MANAGEMENT;
/
