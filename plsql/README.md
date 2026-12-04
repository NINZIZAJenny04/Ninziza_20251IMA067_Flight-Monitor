# Phase V: PL/SQL Development

**Student Name:** Ninziza Jenny Deborah  
**Student ID:** 20251IMA067  
**Group:** B  
**Project:** RwandAir Flight Schedule and Delay Monitoring System  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Academic Year:** 2026–2027

---

## 1. Introduction

Phase V focuses on developing PL/SQL programs to implement the business logic of the RwandAir Flight Schedule and Delay Monitoring System.

The purpose is to automate important flight-management operations, calculate flight delays, validate flight information, process delayed flights and generate analytical reports.

The implementation uses the normalized database tables developed in Phase IV:

- AIRLINE
- AIRPORT
- FLIGHT
- FLIGHT_SCHEDULE
- FLIGHT_PERFORMANCE

The implementation includes four procedures, four functions, one package specification and package body, explicit cursor processing using BULK COLLECT and FORALL, and three SQL window-function analyses.

## 2. Design Questions

### 2.1 Which business problem does each procedure and function solve, and why should that logic live in the database rather than in the application?

**Implemented procedures**

1. `PR_RECORD_FLIGHT_PERFORMANCE` – Records actual departure time, flight status and delay information for an existing flight schedule. It validates the supplied information and returns a performance record ID and a result message.

2. `PR_UPDATE_FLIGHT_PERFORMANCE` – Updates an existing flight performance record with new departure information and flight status. It also recalculates the delay.

3. `PR_GENERATE_DELAY_REPORT` – Generates a delay report using a minimum delay value. It returns the number of delayed flights, average delay, maximum delay and a result message.

4. `PR_PROCESS_DELAYED_FLIGHTS` – Processes delayed flight records using an explicit cursor, BULK COLLECT and FORALL to support bulk processing.

**Implemented functions**

1. `FN_CALCULATE_DELAY` – Calculates the difference between scheduled and actual departure times in minutes.

2. `FN_GET_FLIGHT_STATUS` – Retrieves the flight status associated with a schedule ID.

3. `FN_COUNT_DELAYED_FLIGHTS` – Counts delayed flights that meet a specified minimum delay.

4. `FN_VALIDATE_FLIGHT_STATUS` – Checks whether a supplied flight status is supported by the system.

These programs are implemented in the database because they operate directly on the project's tables and enforce consistent business rules. Keeping the logic in the database reduces repeated code and allows different applications or users to reuse the same operations.

### 2.2 How will your code keep working if the data type or size of a column changes later?

The implementation uses `%TYPE` and `%ROWTYPE` declarations where appropriate.

- `%TYPE` allows a variable or parameter to use the data type of an existing table column.
- `%ROWTYPE` allows a record variable to use the structure of an entire table row.

These declarations reduce the need to manually repeat column data types in PL/SQL variables. If a referenced column's data type or size changes, the corresponding declarations can adapt when the program is recompiled.

This makes the code easier to maintain and reduces data-type inconsistencies.

### 2.3 Which values in your code might change in the future, and how will you avoid writing them directly into the code?

Several business values in the flight-monitoring system may change in the future, including:

- Supported flight-status categories.
- The minimum delay considered significant.
- Delay-reporting criteria.
- Flight dates and departure times.
- The number of records displayed in reports.

The implementation uses parameters to supply values that may change between operations. For example, `P_MIN_DELAY` allows the delay-reporting procedure to use different minimum delay thresholds without changing its source code.

Constants can be used for fixed business values that should be defined in one place rather than repeated throughout the code.

This approach improves flexibility, reduces hardcoding and makes future maintenance easier.

### 2.4 Which Oracle errors can each subprogram raise, and how will you turn them into messages a user can understand?

Errors may occur when a flight schedule does not exist, an invalid status is supplied, a duplicate record is created or an unexpected database problem occurs.

Examples of Oracle errors and exceptions include:

- `NO_DATA_FOUND` – Raised when a query does not find the requested record.
- `TOO_MANY_ROWS` – Raised when a query expected to return one row returns multiple rows.
- `DUP_VAL_ON_INDEX` – Raised when an inserted or updated value violates a unique constraint.
- `VALUE_ERROR` – Raised when an invalid value or conversion is encountered.
- `INVALID_NUMBER` – Raised when a character value cannot be converted into a number.
- `OTHERS` – Used to handle unexpected errors that are not handled by more specific exception handlers.

The implementation also uses user-defined application errors for project-specific validation. For example:

- `ORA-20001` – Requested flight schedule does not exist during performance recording.
- `ORA-20002` – Invalid flight status during performance recording.
- `ORA-20011` – Requested flight schedule does not exist during performance updating.
- `ORA-20012` – Invalid flight status during performance updating.
- `ORA-20041` – Invalid schedule ID supplied to the flight-status lookup function.
- `ORA-20061` – Invalid flight status supplied to the validation function.

Exception handling helps prevent users from receiving unclear database errors and provides messages that explain what went wrong.

### 2.5 Where should each COMMIT happen: inside the procedure or in the program that calls it? Why?

Transaction control should normally be handled by the calling program when several database operations must succeed or fail as one unit.

Using transaction control outside a procedure allows the calling program to decide when to save or undo changes.

The project demonstrates:

- `COMMIT` to save successful changes.
- `ROLLBACK` to undo changes made during a transaction.
- `SAVEPOINT` to mark a point within a transaction so that a partial rollback can be performed.

The bulk-processing procedure `PR_PROCESS_DELAYED_FLIGHTS` includes a `COMMIT` after processing its records and a `ROLLBACK` in its exception handler.

This approach ensures that the bulk-processing operation can save its successful work or undo its transaction if an error occurs.

### 2.6 What does each window-function result tell you about your business, and what decision could someone make from it?

The project implements three SQL window-function analyses.

**1. RANK() – Flight delay ranking**

File: `analytics/01_flight_delay_ranking.sql`

`RANK()` ranks delayed flights from the longest delay to the shortest. Flights with equal delay values receive the same rank.

Management can use this analysis to identify flights with the most serious delays and prioritize investigations.

**2. LAG() – Previous flight delay comparison**

File: `analytics/02_delay_comparison.sql`

`LAG()` retrieves the previous flight's delay value for comparison with the current flight's delay.

This helps management observe changes in flight delays and identify possible increases or decreases over time.

**3. SUM() OVER() – Running total of delays**

File: `analytics/03_running_delay_total.sql`

`SUM() OVER()` calculates accumulated delay minutes in chronological order.

This helps management monitor the cumulative impact of flight delays on airline operations.

Each of the three analytical queries returned 500 flight records during testing.

### 2.7 How will you prove that every object you created compiled without errors?

Oracle's `USER_OBJECTS` view is used to check the compilation status of procedures, functions and packages.

The following query checks the relevant objects:

```sql
SELECT OBJECT_NAME, OBJECT_TYPE, STATUS
FROM USER_OBJECTS
WHERE OBJECT_TYPE IN (
    'PROCEDURE',
    'FUNCTION',
    'PACKAGE',
    'PACKAGE BODY'
)
ORDER BY OBJECT_TYPE, OBJECT_NAME;
```

The `USER_ERRORS` view is used to identify compilation errors:

```sql
SELECT NAME, TYPE, LINE, POSITION, TEXT
FROM USER_ERRORS;
```

The project's verification returned ten PL/SQL objects with a `VALID` status:

- Four procedures.
- Four functions.
- One package specification.
- One package body.

The `USER_ERRORS` query returned no rows, confirming that Oracle reported no compilation errors for the checked objects.

### 2.8 What naming convention will you use, and why does a convention matter?

The project uses consistent prefixes to identify different PL/SQL objects.

| Object | Naming convention | Example |
|---|---|---|
| Procedures | `PR_` | `PR_RECORD_FLIGHT_PERFORMANCE` |
| Functions | `FN_` | `FN_CALCULATE_DELAY` |
| Packages | `PKG_` | `PKG_FLIGHT_MANAGEMENT` |
| Cursors | `CUR_` | `CUR_DELAYED_FLIGHTS` |
| Exceptions | `EX_` | `EX_INVALID_FLIGHT_STATUS` |
| Parameters | `P_` | `P_SCHEDULE_ID` |
| Variables | `V_` | `V_DELAY_MINUTES` |
| Constants | `C_` | `C_MAX_DELAY_MINUTES` |

A consistent naming convention makes the code easier to read, understand, maintain and troubleshoot. It also helps distinguish database objects, parameters, variables and constants.

## 3. Testing Questions

Testing was performed using SQL Developer. The tests included normal operations, boundary cases and invalid inputs for the tested procedures and functions.

The detailed test results are recorded in `tests/phase_v_test_results.md`.

### 3.1 Which normal inputs should succeed, and do they?

Normal tests used valid schedule IDs, departure times, flight statuses and minimum delay values.

The following operations were successfully tested:

- Recording a flight performance record.
- Updating an existing flight performance record.
- Generating a delay report using a 30-minute threshold.
- Calculating a 30-minute delay.
- Retrieving schedule ID 213 with status `En-Route`.
- Counting 121 delayed flights using a 30-minute threshold.
- Validating `Delayed` as a supported flight status.
- Processing 132 delayed flight records using the explicit cursor procedure.

The package's public functions and procedures were also tested, with successful results recorded in the test documentation.

### 3.2 Which edge cases sit on the boundaries of your business rules, and how does your code behave there?

Boundary tests were performed to check how the programs behave with values at important limits.

The demonstrated boundary tests include:

- Equal scheduled and actual departure times, which returned zero minutes of delay.
- A 30-minute departure difference, which returned 30 minutes.
- A minimum delay threshold of zero, which returned 132 delayed flights.
- A minimum delay threshold of 30 minutes, which returned 121 delayed flights.
- A delay report using a zero-minute threshold, which returned 132 delayed flights.

These tests demonstrate that the tested functions and reporting procedure handle the recorded boundary values correctly.

### 3.3 Which invalid inputs must be rejected, and what error does each one raise?

Invalid-input tests were performed to verify that the programs reject incorrect information.

The demonstrated tests include:

| Subprogram | Invalid input | Actual error |
|---|---|---|
| `FN_VALIDATE_FLIGHT_STATUS` | `InvalidStatus` | `ORA-20061` |
| `FN_GET_FLIGHT_STATUS` | Schedule ID `-1` | `ORA-20041` |
| `PR_RECORD_FLIGHT_PERFORMANCE` | Schedule ID `-1` | `ORA-20001` |
| `PR_RECORD_FLIGHT_PERFORMANCE` | `InvalidStatus` | `ORA-20002` |
| `PR_UPDATE_FLIGHT_PERFORMANCE` | Schedule ID `-1` | `ORA-20011` |
| `PR_UPDATE_FLIGHT_PERFORMANCE` | `InvalidStatus` | `ORA-20012` |

The returned errors confirmed that these invalid inputs were rejected.

### 3.4 How will you record each test so that a reader can compare the expected result with the actual result?

Testing results are recorded using SQL Developer execution output and the project's test documentation.

The test documentation includes:

- Test description.
- Input values.
- Expected result where specified.
- Actual result.
- Pass or fail status.
- Error message where applicable.

The test results are stored in:

`tests/phase_v_test_results.md`

Supporting screenshots are stored in:

`screenshots/`

This allows a reader to compare the recorded test inputs and outputs and review the supporting evidence.

### 3.5 How can you prove that a transaction which fails part-way leaves your data unchanged?

Transaction handling was tested using `COMMIT`, `ROLLBACK` and `SAVEPOINT`.

The recording and updating procedures were tested with `ROLLBACK`:

- A test performance record was created and then rolled back.
- An existing flight performance record was updated and then rolled back.
- The affected records were checked to confirm that their original information was restored.

A separate `SAVEPOINT` test was also performed:

- A savepoint named `BEFORE_TEST` was created.
- The delay minutes for schedule ID 213 were temporarily increased.
- `ROLLBACK TO BEFORE_TEST` was executed.
- The original record was checked again.

The final result showed schedule ID 213 with status `En-Route` and delay minutes equal to zero.

These tests demonstrate that the tested transaction changes could be undone and the original information restored.

## 4. Implementation Summary

The Phase V implementation includes:

- Four procedures for recording, updating, reporting and processing flight performance information.
- Four functions for calculating delays, retrieving flight statuses, counting delayed flights and validating flight statuses.
- One package specification and package body named `PKG_FLIGHT_MANAGEMENT`.
- A private validation function inside the package body.
- An explicit cursor using `BULK COLLECT` and `FORALL`.
- Three window-function analyses using `RANK()`, `LAG()` and `SUM() OVER()`.
- Exception handling and project-specific validation errors.
- Transaction management using `COMMIT`, `ROLLBACK` and `SAVEPOINT`.
- SQL scripts, test documentation and supporting screenshots.

## 5. Conclusion

Phase V implemented the PL/SQL business logic for the RwandAir Flight Schedule and Delay Monitoring System.

The procedures and functions support flight performance recording, flight information updates, delay calculations, flight-status validation and delay reporting.

The package groups related operations, while explicit cursor processing with bulk operations supports the processing of multiple delayed flight records.

The analytical queries provide information about flight delay rankings, comparisons with previous flights and accumulated delay minutes.

Testing and compilation verification were performed to check the implementation. All ten checked PL/SQL objects showed a `VALID` status, and the compilation-error query returned no rows.

The completed implementation provides database-level automation, supports consistent flight information management and gives management useful information for monitoring flight delays and making operational decisions.
