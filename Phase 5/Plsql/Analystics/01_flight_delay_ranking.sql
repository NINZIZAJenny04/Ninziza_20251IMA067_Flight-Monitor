
-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase V: Window Function 1 - Flight Delay Ranking

-- Business Question:
-- Which flights have the longest departure delays?

SELECT
    FP.PERFORMANCE_ID,
    FS.SCHEDULE_ID,
    F.FLIGHT_NUMBER,
    FP.FLIGHT_STATUS,
    FP.DELAY_MINUTES,

    RANK() OVER (
        ORDER BY FP.DELAY_MINUTES DESC
    ) AS DELAY_RANK

FROM FLIGHT_PERFORMANCE FP
JOIN FLIGHT_SCHEDULE FS
    ON FP.SCHEDULE_ID = FS.SCHEDULE_ID
JOIN FLIGHT F
    ON FS.FLIGHT_ID = F.FLIGHT_ID

WHERE FP.FLIGHT_STATUS = 'Delayed'
ORDER BY DELAY_RANK;