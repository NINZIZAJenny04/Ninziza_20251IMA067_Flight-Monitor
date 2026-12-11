# Phase V – PL/SQL Testing Results Report

## Project Information

- **Student Name:** Ninziza Jenny Deborah
- **Student ID:** 20251IMA067
- **Group:** B
- **Course:** INSY 8311 – Database Development with PL/SQL
- **Project:** RwandAir Flight Schedule and Delay Monitoring System
- **Academic Year:** 2026–2027

## 1. Introduction

This report documents the testing performed on the PL/SQL procedures, functions and package developed for the RwandAir Flight Schedule and Delay Monitoring System.

The tests cover normal inputs, invalid inputs, delay calculations, flight-status validation, reporting and bulk processing.

## 2. Function Testing

| Test | Description | Expected result | Recorded status |
|---|---|---|---|
| 1 | Calculate a 30-minute delay | 30 minutes | Executed in test script |
| 2 | Count delayed flights using a 30-minute threshold | Correct delayed-flight count | Executed in test script |
| 3 | Count delayed flights using a zero-minute threshold | Correct delayed-flight count | Executed in test script |
| 4 | Retrieve flight status for schedule 213 | Existing flight status | Executed in test script |
| 5 | Validate 'Delayed' status | Valid status | Executed in test script |
| 6 | Validate an invalid status | Appropriate error message | Executed in test script |
| 7 | Retrieve status using an invalid schedule ID | Appropriate error message | Executed in test script |

## 3. Procedure Testing

| Test | Description | Expected result | Recorded status |
|---|---|---|---|
| 8 | Generate delay report with a 30-minute threshold | Total, average and maximum delay values | Executed in test script |
| 9 | Record performance using an invalid schedule ID | Error message | Executed in test script |
| 10 | Record performance using an invalid status | Error message | Executed in test script |
| 11 | Update performance using an invalid schedule ID | Error message | Executed in test script |
| 12 | Update performance using an invalid status | Error message | Executed in test script |
| 13 | Process delayed flight records | Successful processing of delayed records | Execution pending successful permitted-day test |

## 4. Package Testing

The package `PKG_FLIGHT_MANAGEMENT` was tested for:

- Flight-status validation.
- Flight-status retrieval.
- Delayed-flight counting.
- Delay calculation.
- Delay report generation.
- Invalid flight status handling.
- Invalid schedule ID handling.
- Invalid performance-recording and updating inputs.

Both valid and invalid function inputs are included in the package test script. Successful recording and updating tests still require additional verification.

## 5. Bulk Processing Verification

The improved `PR_PROCESS_DELAYED_FLIGHTS` procedure was compiled successfully.

Additional read-only verification confirmed:

- Nine overnight flight records were checked.
- All nine delay calculations were correct.
- All 132 delayed flight records were checked.
- Zero incorrect delay calculations were found.

The successful execution test remains pending because the project's security trigger restricts weekday and public-holiday modifications.

See `additional_verification_report.md` for the detailed verification evidence.

## 6. Transaction Control Testing

The transaction-control script demonstrates:

- Creating a SAVEPOINT.
- Performing a temporary update.
- Using ROLLBACK TO to restore the original value.

The full ROLLBACK and COMMIT behaviours require additional execution evidence.

## 7. Conclusion

The Phase V testing scripts cover the main functions, procedures, package operations, invalid inputs and analytical processing.

The improved bulk-processing procedure compiled successfully, and its delay calculations were independently verified against all 132 delayed flight records.

Remaining work includes successful valid-input tests for performance recording and updating, successful permitted-day execution of the bulk-processing procedure, and additional transaction-control evidence.

This report distinguishes completed verification from tests that are still pending.
