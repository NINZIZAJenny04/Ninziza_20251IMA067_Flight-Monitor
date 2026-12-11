# Phase V – Additional Verification Report

**Student Name:** Ninziza Jenny Deborah  
**Student ID:** 20251IMA067  
**Group:** B  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Project:** RwandAir Flight Schedule and Delay Monitoring System  

## 1. Purpose of Verification

This additional verification was conducted to confirm that the improved `PR_PROCESS_DELAYED_FLIGHTS` procedure correctly calculates delay minutes, including flights whose actual departure occurred after midnight.

## 2. Overnight Flight Verification

Nine overnight flight records were checked.

| Performance ID | Existing Delay | Recalculated Delay | Result |
|---:|---:|---:|---|
| 66 | 35 | 35 | PASS |
| 117 | 30 | 30 | PASS |
| 159 | 221 | 221 | PASS |
| 167 | 123 | 123 | PASS |
| 208 | 25 | 25 | PASS |
| 275 | 85 | 85 | PASS |
| 356 | 105 | 105 | PASS |
| 366 | 208 | 208 | PASS |
| 394 | 158 | 158 | PASS |

**Result:** All nine overnight flight records produced the correct delay calculations.

## 3. Full Delayed Flight Verification

A read-only SQL query was executed to compare the existing delay minutes with the recalculated delay minutes for all delayed flights.

- Total delayed flight records checked: 132
- Incorrect delay records found: 0
- Expected incorrect records: 0
- Actual incorrect records: 0
- Overall result: PASS

## 4. Procedure Compilation

The improved `PR_PROCESS_DELAYED_FLIGHTS` procedure was compiled successfully in Oracle SQL Developer.

**Compilation result:** Procedure compiled successfully.

## 5. Execution Test

An execution attempt was made, but the Phase VI security trigger `TRG_FLIGHT_PERFORMANCE_AUDIT` rejected the update because the operation was attempted on a weekday.

Error received:

`ORA-20003: Operation denied on weekdays or public holidays.`

The procedure's exception handler performed a rollback.

**Execution result:** Pending successful execution on a permitted day.

## 6. Conclusion

The improved procedure compiled successfully, and its delay calculation logic was verified against all 132 delayed flight records, including nine overnight flights.

The final successful execution test remains pending because of the project's weekday security restriction.
