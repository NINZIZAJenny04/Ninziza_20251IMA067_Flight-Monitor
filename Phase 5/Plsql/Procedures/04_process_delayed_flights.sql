-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase V: Explicit Cursor and Bulk Processing

CREATE OR REPLACE PROCEDURE PR_PROCESS_DELAYED_FLIGHTS
IS
    -- Retrieve delayed flights using an explicit cursor
    CURSOR CUR_DELAYED_FLIGHTS IS
        SELECT
            FP.PERFORMANCE_ID,
            FP.ACTUAL_DEPARTURE_TIME,
            FS.SCHEDULED_DEPARTURE_TIME
        FROM FLIGHT_PERFORMANCE FP
        JOIN FLIGHT_SCHEDULE FS
            ON FP.SCHEDULE_ID = FS.SCHEDULE_ID
        WHERE FP.FLIGHT_STATUS = 'Delayed'
          AND FP.ACTUAL_DEPARTURE_TIME IS NOT NULL;

    -- Collection for bulk processing
    TYPE T_DELAYED_FLIGHTS IS TABLE OF
        CUR_DELAYED_FLIGHTS%ROWTYPE;

    V_DELAYED_FLIGHTS T_DELAYED_FLIGHTS;
    V_PROCESSED_COUNT NUMBER := 0;

BEGIN
    -- Open cursor and collect delayed flight records
    OPEN CUR_DELAYED_FLIGHTS;

    FETCH CUR_DELAYED_FLIGHTS
    BULK COLLECT INTO V_DELAYED_FLIGHTS;

    CLOSE CUR_DELAYED_FLIGHTS;

    -- Recalculate and update delay minutes
    IF V_DELAYED_FLIGHTS.COUNT > 0 THEN

        FORALL I IN 1 .. V_DELAYED_FLIGHTS.COUNT

            UPDATE FLIGHT_PERFORMANCE
            SET DELAY_MINUTES =
                GREATEST(
                    0,
                    ROUND(
                        (
                            CASE
                                WHEN CAST(
                                    V_DELAYED_FLIGHTS(I).ACTUAL_DEPARTURE_TIME
                                    AS DATE
                                ) < CAST(
                                    V_DELAYED_FLIGHTS(I).SCHEDULED_DEPARTURE_TIME
                                    AS DATE
                                )
                                THEN CAST(
                                    V_DELAYED_FLIGHTS(I).ACTUAL_DEPARTURE_TIME
                                    AS DATE
                                ) + 1

                                ELSE CAST(
                                    V_DELAYED_FLIGHTS(I).ACTUAL_DEPARTURE_TIME
                                    AS DATE
                                )
                            END
                            -
                            CAST(
                                V_DELAYED_FLIGHTS(I).SCHEDULED_DEPARTURE_TIME
                                AS DATE
                            )
                        ) * 1440
                    )
                )
            WHERE PERFORMANCE_ID =
                V_DELAYED_FLIGHTS(I).PERFORMANCE_ID;

        V_PROCESSED_COUNT := SQL%ROWCOUNT;

    END IF;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE(
        'Delayed flight records processed: ' || V_PROCESSED_COUNT
    );

    DBMS_OUTPUT.PUT_LINE(
        'Delay recalculation completed successfully.'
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