-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase V: Package Testing Script

SET SERVEROUTPUT ON;

-- TEST 1: Validate a valid flight status
SELECT PKG_FLIGHT_MANAGEMENT.VALIDATE_FLIGHT_STATUS('Delayed')
FROM DUAL;

-- TEST 2: Retrieve flight status
SELECT PKG_FLIGHT_MANAGEMENT.GET_FLIGHT_STATUS(213)
FROM DUAL;

-- TEST 3: Count delayed flights (30-minute threshold)
SELECT PKG_FLIGHT_MANAGEMENT.COUNT_DELAYED_FLIGHTS(30)
FROM DUAL;

-- TEST 4: Count all delayed flights (zero-minute threshold)
SELECT PKG_FLIGHT_MANAGEMENT.COUNT_DELAYED_FLIGHTS(0)
FROM DUAL;

-- TEST 5: Calculate a 30-minute delay
SELECT PKG_FLIGHT_MANAGEMENT.CALCULATE_DELAY(
    TO_TIMESTAMP('04-DEC-2026 10:00', 'DD-MON-YYYY HH24:MI'),
    TO_TIMESTAMP('04-DEC-2026 10:30', 'DD-MON-YYYY HH24:MI')
)
FROM DUAL;

-- TEST 6: Generate delay report
DECLARE
    V_TOTAL NUMBER;
    V_AVERAGE NUMBER;
    V_MAXIMUM NUMBER;
    V_MESSAGE VARCHAR2(200);
BEGIN
    PKG_FLIGHT_MANAGEMENT.GENERATE_DELAY_REPORT(
        P_MIN_DELAY     => 30,
        P_TOTAL_DELAYED => V_TOTAL,
        P_AVERAGE_DELAY => V_AVERAGE,
        P_MAXIMUM_DELAY => V_MAXIMUM,
        P_MESSAGE       => V_MESSAGE
    );

    DBMS_OUTPUT.PUT_LINE('Total delayed flights: ' || V_TOTAL);
    DBMS_OUTPUT.PUT_LINE('Average delay: ' || V_AVERAGE);
    DBMS_OUTPUT.PUT_LINE('Maximum delay: ' || V_MAXIMUM);
    DBMS_OUTPUT.PUT_LINE('Message: ' || V_MESSAGE);
END;
/

-- TEST 7: Invalid flight status
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        PKG_FLIGHT_MANAGEMENT.VALIDATE_FLIGHT_STATUS('InvalidStatus')
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Expected error: ' || SQLERRM);
END;
/

-- TEST 8: Invalid schedule ID
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        PKG_FLIGHT_MANAGEMENT.GET_FLIGHT_STATUS(-1)
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Expected error: ' || SQLERRM);
END;
/

-- TEST 9: Record performance with invalid schedule ID
DECLARE
    V_ID NUMBER;
    V_MESSAGE VARCHAR2(200);
BEGIN
    PKG_FLIGHT_MANAGEMENT.RECORD_PERFORMANCE(
        P_SCHEDULE_ID      => -1,
        P_ACTUAL_DEPARTURE => SYSTIMESTAMP,
        P_FLIGHT_STATUS    => 'Delayed',
        P_PERFORMANCE_ID   => V_ID,
        P_MESSAGE          => V_MESSAGE
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Expected error: ' || SQLERRM);
END;
/

-- TEST 10: Record performance with invalid flight status
DECLARE
    V_ID NUMBER;
    V_MESSAGE VARCHAR2(200);
BEGIN
    PKG_FLIGHT_MANAGEMENT.RECORD_PERFORMANCE(
        P_SCHEDULE_ID      => 213,
        P_ACTUAL_DEPARTURE => SYSTIMESTAMP,
        P_FLIGHT_STATUS    => 'InvalidStatus',
        P_PERFORMANCE_ID   => V_ID,
        P_MESSAGE          => V_MESSAGE
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Expected error: ' || SQLERRM);
END;
/

-- TEST 11: Update performance with invalid schedule ID
DECLARE
    V_MESSAGE VARCHAR2(200);
BEGIN
    PKG_FLIGHT_MANAGEMENT.UPDATE_PERFORMANCE(
        P_SCHEDULE_ID      => -1,
        P_ACTUAL_DEPARTURE => SYSTIMESTAMP,
        P_FLIGHT_STATUS    => 'Delayed',
        P_MESSAGE          => V_MESSAGE
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Expected error: ' || SQLERRM);
END;
/

-- TEST 12: Update performance with invalid flight status
DECLARE
    V_MESSAGE VARCHAR2(200);
BEGIN
    PKG_FLIGHT_MANAGEMENT.UPDATE_PERFORMANCE(
        P_SCHEDULE_ID      => 213,
        P_ACTUAL_DEPARTURE => SYSTIMESTAMP,
        P_FLIGHT_STATUS    => 'InvalidStatus',
        P_MESSAGE          => V_MESSAGE
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Expected error: ' || SQLERRM);
END;
/

-- End of package testing script
