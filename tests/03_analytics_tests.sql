-- Student Name: Ninziza Jenny Deborah
-- Student ID: 20251IMA067
-- Group: B
-- Project: RwandAir Flight Schedule and Delay Monitoring System
-- Phase V: Analytics Testing Script

-- TEST 1: Rank flights according to delay duration
-- Business Question: Which flights experienced the longest delays?

SELECT
    SCHEDULE_ID,
    FLIGHT_STATUS,
    DELAY_MINUTES,
    RANK() OVER (ORDER BY DELAY_MINUTES DESC) AS DELAY_RANK
FROM FLIGHT_PERFORMANCE
WHERE FLIGHT_STATUS = 'Delayed';

-- TEST 2: Compare each flight's delay with the previous record
-- Business Question: How does the current delay compare with the previous delay?

SELECT
    SCHEDULE_ID,
    DELAY_MINUTES,
    LAG(DELAY_MINUTES) OVER (ORDER BY SCHEDULE_ID) AS PREVIOUS_DELAY
FROM FLIGHT_PERFORMANCE;

-- TEST 3: Calculate the running total of delay minutes
-- Business Question: How do delay minutes accumulate across flight records?

SELECT
    SCHEDULE_ID,
    DELAY_MINUTES,
    SUM(DELAY_MINUTES) OVER (
        ORDER BY SCHEDULE_ID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RUNNING_TOTAL_DELAY
FROM FLIGHT_PERFORMANCE;

-- End of analytics testing script
