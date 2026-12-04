# Phase V: PL/SQL Test Results

**Student Name:** Ninziza Jenny Deborah  
**Student ID:** 20251IMA067  
**Group:** B  
**Project:** RwandAir Flight Schedule and Delay Monitoring System

## 1. Procedure Testing

| Procedure | Test performed | Actual result | Status |
|---|---|---|---|
| PR_RECORD_FLIGHT_PERFORMANCE | Recorded a flight performance record | Record created successfully; performance ID returned | PASS |
| PR_UPDATE_FLIGHT_PERFORMANCE | Updated an existing flight performance record | Update completed successfully | PASS |
| PR_GENERATE_DELAY_REPORT | Generated a report using a minimum delay of 30 minutes | 121 delayed flights, average delay 95.59 minutes, maximum delay 231 minutes | PASS |
| PR_PROCESS_DELAYED_FLIGHTS | Processed delayed flight records using BULK COLLECT and FORALL | 132 delayed records processed successfully | PASS |

## 2. Function Testing

| Function | Test input | Actual result | Status |
|---|---|---|---|
| FN_CALCULATE_DELAY | Scheduled 08:00, actual 08:30 | 30 minutes | PASS |
| FN_GET_FLIGHT_STATUS | Schedule ID 213 | En-Route | PASS |
| FN_COUNT_DELAYED_FLIGHTS | Minimum delay: 30 minutes | 121 delayed flights | PASS |
| FN_VALIDATE_FLIGHT_STATUS | Delayed | VALID | PASS |

## 3. Package Testing

**Package:** `PKG_FLIGHT_MANAGEMENT`

The package specification and body compiled successfully. Its public procedures and functions were tested.

| Package operation | Actual result | Status |
|---|---|---|
| CALCULATE_DELAY | 30 minutes | PASS |
| GET_FLIGHT_STATUS | En-Route | PASS |
| COUNT_DELAYED_FLIGHTS | 121 | PASS |
| VALIDATE_FLIGHT_STATUS | VALID | PASS |
| GENERATE_DELAY_REPORT | 121 delayed flights; maximum delay 231 minutes | PASS |
| RECORD_PERFORMANCE | Performance record created successfully | PASS |
| UPDATE_PERFORMANCE | Flight performance updated successfully | PASS |

## 4. Window Function Testing

| Window function | Business purpose | Actual result | Status |
|---|---|---|---|
| RANK() | Rank flights by delay duration | 132 delayed flight records returned | PASS |
| LAG() | Compare each flight delay with the previous flight | 500 flight records returned | PASS |
| SUM() OVER() | Calculate accumulated delay minutes | 500 flight records returned | PASS |

## 5. Compilation Verification

The following Oracle objects were checked using `USER_OBJECTS`:

- 4 procedures – VALID
- 4 functions – VALID
- 1 package specification – VALID
- 1 package body – VALID

**Total: 10 objects successfully verified.**

The `USER_ERRORS` query returned no rows, confirming that Oracle reported no compilation errors for the checked objects.

## 6. Transaction Testing

The recording and updating procedures were tested using `ROLLBACK`.

- A test performance record was created and then rolled back.
- An existing flight performance record was updated and then rolled back.
- The original information was checked after rollback and was restored.

## 7. Conclusion

The Phase V tests confirmed that the implemented procedures, functions, package, explicit cursor processing and analytical queries executed successfully.

All ten PL/SQL objects were verified as VALID, and Oracle reported no compilation errors.

## 8. SAVEPOINT Testing

A SAVEPOINT test was performed to verify partial transaction rollback.

- Created a savepoint named `BEFORE_TEST`.
- Temporarily increased the delay minutes for schedule ID 213.
- Executed `ROLLBACK TO BEFORE_TEST`.
- Verified that the original record was restored.

**Actual result:**
- Schedule ID: 213
- Flight status: En-Route
- Delay minutes: 0

**Status: PASS**
## 9. Additional Edge-Case and Invalid-Input Testing

### 9.1 Function Tests

| Function | Test input | Actual result | Status |
|---|---|---|---|
| FN_VALIDATE_FLIGHT_STATUS | Delayed | VALID | PASS |
| FN_VALIDATE_FLIGHT_STATUS | InvalidStatus | ORA-20061: Invalid flight status | PASS |
| FN_CALCULATE_DELAY | Same scheduled and actual time | 0 minutes | PASS |
| FN_CALCULATE_DELAY | 30-minute difference | 30 minutes | PASS |
| FN_COUNT_DELAYED_FLIGHTS | Threshold 30 | 121 flights | PASS |
| FN_COUNT_DELAYED_FLIGHTS | Threshold 0 | 132 flights | PASS |
| FN_GET_FLIGHT_STATUS | Schedule ID 213 | En-Route | PASS |
| FN_GET_FLIGHT_STATUS | Schedule ID -1 | ORA-20041: Invalid schedule ID | PASS |

### 9.2 Procedure Tests

| Procedure | Test input | Actual result | Status |
|---|---|---|---|
| PR_GENERATE_DELAY_REPORT | Minimum delay 30 | 121 flights, average 95.59 minutes, maximum 231 minutes | PASS |
| PR_GENERATE_DELAY_REPORT | Minimum delay 0 | 132 flights, average 89.69 minutes, maximum 231 minutes | PASS |
| PR_RECORD_FLIGHT_PERFORMANCE | Schedule ID -1 | ORA-20001: Schedule does not exist | PASS |
| PR_RECORD_FLIGHT_PERFORMANCE | InvalidStatus | ORA-20002: Invalid flight status | PASS |
| PR_UPDATE_FLIGHT_PERFORMANCE | Schedule ID -1 | ORA-20011: Schedule does not exist | PASS |
| PR_UPDATE_FLIGHT_PERFORMANCE | InvalidStatus | ORA-20012: Invalid flight status | PASS |
| PR_PROCESS_DELAYED_FLIGHTS | No parameters | 132 delayed records processed successfully | PASS |

### 9.3 Testing Conclusion

The tested functions and procedures handled the recorded valid, invalid, and boundary inputs as expected.

## 10. Package Testing

| Package Method | Test Input | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| VALIDATE_FLIGHT_STATUS | Delayed | VALID | VALID | PASS |
| VALIDATE_FLIGHT_STATUS | InvalidStatus | ORA-20054 | ORA-20054 | PASS |
| GET_FLIGHT_STATUS | Schedule ID 213 | En-Route | En-Route | PASS |
| GET_FLIGHT_STATUS | Schedule ID -1 | ORA-20041 | ORA-20052 (wrapped error) | PASS |
| COUNT_DELAYED_FLIGHTS | Threshold 30 | 121 | 121 | PASS |
| COUNT_DELAYED_FLIGHTS | Threshold 0 | 132 | 132 | PASS |
| CALCULATE_DELAY | 10:00 to 10:30 | 30 minutes | 30 minutes | PASS |
| GENERATE_DELAY_REPORT | Threshold 30 | 121 delayed flights | 121 delayed flights; average 95.59; maximum 231 | PASS |
| RECORD_PERFORMANCE | Schedule ID -1 | ORA-20001 | ORA-20001 | PASS |
| RECORD_PERFORMANCE | InvalidStatus | ORA-20002 | ORA-20002 | PASS |
| UPDATE_PERFORMANCE | Schedule ID -1 | ORA-20011 | ORA-20011 | PASS |
| UPDATE_PERFORMANCE | InvalidStatus | ORA-20012 | ORA-20012 | PASS |

**Conclusion:** All tested public package methods returned the expected results or raised the expected errors for the tested inputs.

### Window Function Test Results

| Window Function | Test Result | Business Purpose |
|---|---|---|
| RANK() | 132 delayed flights ranked successfully. Highest delay: 231 minutes. | Identifies flights with the longest delays. |
| LAG() | 500 records displayed with the previous flight's delay. | Compares delays between consecutive flights. |
| SUM() OVER() | 500 records displayed with a running total of 12,741 minutes. | Tracks cumulative flight delays. |

All three window function queries executed successfully.
