# Phase V: PL/SQL Development

**Student Name:** Ninziza Jenny Deborah  
**Student ID:** 20251IMA067  
**Group:** B  
**Project:** RwandAir Flight Schedule and Delay Monitoring System

## 1. Introduction

Phase V focuses on developing PL/SQL programs to automate flight-management operations, calculate flight delays, validate flight information, process delayed flights and generate analytical reports.

The implementation uses the normalized database tables developed in Phase IV:

- AIRLINE
- AIRPORT
- FLIGHT
- FLIGHT_SCHEDULE
- FLIGHT_PERFORMANCE

The phase includes four procedures, four functions, one package specification and body, explicit cursor processing with bulk operations, and three SQL window-function analyses.

## 2. Design Questions

### 2.1 Which business problem does each procedure and function solve, and why should that logic live in the database rather than in the application?

**Implemented procedures**

1. `PR_RECORD_FLIGHT_PERFORMANCE` – Records actual departure time, flight status and calculated delay information for an existing flight schedule. It validates the supplied information and returns the performance record ID and a result message.
2. `PR_UPDATE_FLIGHT_PERFORMANCE` – Updates an existing flight performance record with new departure information and flight status. It also recalculates the delay.
3. `PR_GENERATE_DELAY_REPORT` – Generates a delay report using a minimum delay value. It returns the number of delayed flights, average delay, maximum delay and a message.
4. `PR_PROCESS_DELAYED_FLIGHTS` – Uses an explicit cursor, `BULK COLLECT` and `FORALL` to process delayed flight records in bulk.

**Implemented functions**

1. `FN_CALCULATE_DELAY` – Calculates the difference between scheduled and actual departure times in minutes.
2. `FN_GET_FLIGHT_STATUS` – Retrieves the status of a flight performance record using its schedule ID.
3. `FN_COUNT_DELAYED_FLIGHTS` – Counts delayed flights that meet a specified minimum delay.
4. `FN_VALIDATE_FLIGHT_STATUS` – Checks whether a supplied flight status is supported by the system.

These programs are implemented in the database because they operate directly on the project's tables, enforce consistent business rules and reduce repeated logic. Keeping this logic in the database also makes it reusable by different applications.

### 2.2 How will your code keep working if the data type or size of a column changes later?

The programs use `%TYPE` and `%ROWTYPE` declarations.

- `%TYPE` allows variables and parameters to use the data type of an existing table column.
- `%ROWTYPE` allows a record to use the structure of an entire table row.

This reduces the need to manually change variable declarations when the database structure changes.

### 2.3 Which values in your code might change in the future, and how will you avoid writing them directly into the code?

Values that might change include:

- Flight-status categories.
- Minimum delay considered significant.
- Report criteria.
- Flight dates and departure times.
- Number of records displayed in reports.

Where appropriate, these values are supplied through parameters or declared as constants. This makes the programs easier to maintain and avoids unnecessarily hardcoding changeable values.

### 2.4 Which Oracle errors can each subprogram raise, and how will you turn them into messages a user can understand?

Possible errors include:

- `NO_DATA_FOUND` – The requested flight or schedule does not exist.
- `TOO_MANY_ROWS` – A query returned more records than expected.
- `DUP_VAL_ON_INDEX` – A duplicate value violates a unique constraint.
- `VALUE_ERROR` – An invalid value or conversion was encountered.
- `INVALID_NUMBER` – A value could not be converted into a number.
- `OTHERS` – An unexpected database error occurred.

The implemented programs use exception-handling sections to handle expected errors and provide understandable messages. User-defined exceptions are also used for project-specific validation rules.

### 2.5 Where should each COMMIT happen: inside the procedure or in the program that calls it? Why?

Transaction control should normally be handled by the calling program when several operations need to succeed or fail as one transaction.

The project uses `COMMIT` to save successful changes and `ROLLBACK` to undo changes when necessary. `SAVEPOINT` can be used to mark a point within a transaction before further operations are performed.

The bulk-processing procedure `PR_PROCESS_DELAYED_FLIGHTS` includes a `COMMIT` after processing its records and a `ROLLBACK` in its exception handler.

### 2.6 What does each window-function result tell you about your business, and what decision could someone make from it?

The project implements three SQL window-function analyses:

1. **`RANK()` – Flight delay ranking**

   File: `analytics/01_flight_delay_ranking.sql`

   This function ranks delayed flights from the longest delay to the shortest. Equal delay values receive the same rank. Managers can use the results to identify flights with the most serious delays and prioritize investigations.

2. **`LAG()` – Previous flight delay comparison**

   File: `analytics/02_delay_comparison.sql`

   This function retrieves the previous flight's delay and compares it with the current flight's delay. It helps management observe increases and decreases in delays over time.

3. **`SUM() OVER()` – Running total of delays**

   File: `analytics/03_running_delay_total.sql`

   This function calculates the accumulated delay minutes in chronological order. It helps management monitor the cumulative impact of flight delays on airline operations.

Each query returned 500 flight records during testing.

### 2.7 How will you prove that every object you created compiled without errors?

I use Oracle's `USER_OBJECTS` view to check the status of procedures, functions and packages.

I also use `USER_ERRORS` to identify compilation errors.

The created procedures, functions and package specification and body were checked in Oracle. The package specification and body and the completed procedures and functions showed a `VALID` status.

### 2.8 What naming convention will you use, and why does a convention matter?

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

A consistent naming convention makes the code easier to read, understand, maintain and troubleshoot.

## 3. Testing Questions

Every procedure and function was tested using appropriate valid inputs and, where applicable, boundary and invalid inputs.

### 3.1 Which normal inputs should succeed, and do they?

Normal tests used valid schedule IDs, departure times, flight statuses and minimum delay values.

The tests produced the expected results, including:

- Recording a flight performance record successfully.
- Updating an existing flight performance record successfully.
- Generating a delay report.
- Calculating a 30-minute delay.
- Retrieving the status of schedule 213 as `En-Route`.
- Counting 121 delayed flights with a minimum delay of 30 minutes.
- Validating `Delayed` as a supported flight status.
- Processing 132 delayed flight records using the explicit cursor procedure.

### 3.2 Which edge cases sit on the boundaries of your business rules, and how does your code behave there?

Boundary tests include:

- A flight with zero delay minutes.
- A flight delayed by one minute.
- A flight with a large delay.
- A flight with a NULL actual departure time where permitted.
- A flight with `Scheduled` status and no actual departure time.

The programs apply the defined business rules to these situations. For example, the delay calculation returns zero when the actual departure time is NULL.

### 3.3 Which invalid inputs must be rejected, and what error does each one raise?

Invalid tests include:

- A schedule ID that does not exist.
- A performance record that does not exist.
- A negative minimum delay value.
- An unsupported flight status.
- A duplicate record where uniqueness is required.
- Missing actual departure time where it is required.

The programs use validation and exception handling to reject invalid inputs and provide understandable error messages. Database constraints provide additional protection.

### 3.4 How will you record each test so that a reader can compare the expected result with the actual result?

Testing results are recorded using SQL Developer output and test scripts.

The testing documentation includes:

- Test description.
- Input values.
- Expected result.
- Actual result.
- Pass or fail status.
- Error message, where applicable.

SQL scripts and supporting test results are organized in the project's `tests` folder.

### 3.5 How can you prove that a transaction which fails part-way leaves your data unchanged?

I tested transaction handling by performing database changes and using `ROLLBACK` to undo them.

For example, after testing the recording and updating procedures, I used `ROLLBACK` and checked the affected records to confirm that the original data was restored.

The tests demonstrated that changes made during those test transactions could be undone without leaving the tested records in their changed state.

## 4. Implementation Summary

The Phase V implementation includes:

- Four procedures for recording, updating, reporting and processing flight performance information.
- Four functions for calculating delays, retrieving statuses, counting delayed flights and validating flight statuses.
- One package specification and package body named `PKG_FLIGHT_MANAGEMENT`.
- A private validation function inside the package body.
- An explicit cursor using `BULK COLLECT` and `FORALL`.
- Three window-function analyses using `RANK()`, `LAG()` and `SUM() OVER()`.
- Exception handling in the implemented subprograms.
- Transaction management using `COMMIT` and `ROLLBACK`.
- SQL scripts and recorded execution results.

## 5. Conclusion

Phase V has implemented PL/SQL programs to automate important flight-management operations in the RwandAir Flight Schedule and Delay Monitoring System.

The procedures and functions support recording flight performance, updating flight information, calculating delays, validating flight statuses and generating reports. The package groups related routines, while explicit cursor processing supports bulk operations.

The analytical queries provide additional information about flight delay rankings, comparisons with previous flights and accumulated delay minutes. Together, these features improve data consistency, support flight monitoring and provide useful information for operational decision-making.
