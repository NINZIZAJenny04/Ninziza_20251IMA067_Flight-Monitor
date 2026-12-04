
/*
Student Name: Ninziza Jenny Deborah
Student ID: 20251IMA067
Group: B
Project: RwandAir Flight Schedule and Delay Monitoring System
Phase VI: Advanced Programming and Auditing
File: fn_check_restricted_day.sql

Description:
Checks whether a given date is a weekday or public holiday.
Weekdays and public holidays are restricted.
Weekend dates that are not public holidays are allowed.
*/

CREATE OR REPLACE FUNCTION FN_CHECK_RESTRICTED_DAY (
    P_CHECK_DATE IN DATE DEFAULT TRUNC(SYSDATE)
)
RETURN VARCHAR2
IS
    V_DAY VARCHAR2(10);
    V_HOLIDAY_COUNT NUMBER;
BEGIN
    -- Identify the day of the week
    V_DAY := TO_CHAR(
        P_CHECK_DATE,
        'DY',
        'NLS_DATE_LANGUAGE=ENGLISH'
    );

    -- Check whether the date is a public holiday
    SELECT COUNT(*)
    INTO V_HOLIDAY_COUNT
    FROM HOLIDAYS
    WHERE TRUNC(HOLIDAY_DATE) = TRUNC(P_CHECK_DATE);

    -- Deny weekdays and public holidays
    IF V_DAY IN ('MON', 'TUE', 'WED', 'THU', 'FRI')
       OR V_HOLIDAY_COUNT > 0 THEN
        RETURN 'DENIED';
    ELSE
        RETURN 'ALLOWED';
    END IF;

END;
/
