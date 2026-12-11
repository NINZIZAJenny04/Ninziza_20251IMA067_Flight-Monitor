
-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase V: Window Function 3 - Running Total of Delays

-- Business Question:
-- How does the total accumulated flight delay increase over time?

SELECT
    FS.FLIGHT_DATE,
    F.FLIGHT_NUMBER,
    FP.DELAY_MINUTES,
    SUM(FP.DELAY_MINUTES) OVER (
        ORDER BY FS.FLIGHT_DATE, FS.SCHEDULED_DEPARTURE_TIME
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RUNNING_TOTAL_DELAY
FROM FLIGHT_PERFORMANCE FP
JOIN FLIGHT_SCHEDULE FS
    ON FP.SCHEDULE_ID = FS.SCHEDULE_ID
JOIN FLIGHT F
    ON FS.FLIGHT_ID = F.FLIGHT_ID
ORDER BY FS.FLIGHT_DATE, FS.SCHEDULED_DEPARTURE_TIME;
