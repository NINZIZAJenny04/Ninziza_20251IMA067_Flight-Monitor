

-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase V: Explicit Cursor and Bulk Processing

CREATE OR REPLACE PROCEDURE PR_PROCESS_DELAYED_FLIGHTS
IS
    -- Collection to hold delayed flight records.
    TYPE T_DELAYED_FLIGHTS IS TABLE OF FLIGHT_PERFORMANCE%ROWTYPE;

    V_DELAYED_FLIGHTS T_DELAYED_FLIGHTS;

    -- Explicit cursor for delayed flights.
    CURSOR CUR_DELAYED_FLIGHTS IS
        SELECT *
        FROM FLIGHT_PERFORMANCE
        WHERE FLIGHT_STATUS = 'Delayed'
          AND DELAY_MINUTES > 0;

    V_PROCESSED_COUNT NUMBER := 0;

BEGIN
    -- Fetch all delayed flights into the collection.
    OPEN CUR_DELAYED_FLIGHTS;

    FETCH CUR_DELAYED_FLIGHTS
    BULK COLLECT INTO V_DELAYED_FLIGHTS;

    CLOSE CUR_DELAYED_FLIGHTS;

    -- Process all collected records using FORALL.
    IF V_DELAYED_FLIGHTS.COUNT > 0 THEN

        FORALL I IN 1 .. V_DELAYED_FLIGHTS.COUNT
            UPDATE FLIGHT_PERFORMANCE
            SET DELAY_MINUTES = V_DELAYED_FLIGHTS(I).DELAY_MINUTES
            WHERE PERFORMANCE_ID = V_DELAYED_FLIGHTS(I).PERFORMANCE_ID;

        V_PROCESSED_COUNT := SQL%ROWCOUNT;
    END IF;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE(
        'Delayed flight records processed: ' || V_PROCESSED_COUNT
    );

    DBMS_OUTPUT.PUT_LINE(
        'Delayed flight processing completed successfully.'
    );

EXCEPTION
    WHEN OTHERS THEN
        IF CUR_DELAYED_FLIGHTS%ISOPEN THEN
            CLOSE CUR_DELAYED_FLIGHTS;
        END IF;

        ROLLBACK;

        DBMS_OUTPUT.PUT_LINE(
            'Error processing delayed flights: ' || SQLERRM
        );

        RAISE;
END PR_PROCESS_DELAYED_FLIGHTS;
/
