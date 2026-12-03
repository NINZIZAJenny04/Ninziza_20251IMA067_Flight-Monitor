# Phase V: PL/SQL Development

**Student Name:** Ninziza Jenny Deborah  
**Student ID:** 20251IMA067  
**Project:** RwandAir Flight Schedule and Delay Monitoring System

## 1. Introduction

Phase V focuses on developing PL/SQL programs to automate flight-management operations, calculate flight delays, validate flight information and generate analytical reports.

The implementation will use the normalized database tables developed in Phase IV:

- AIRLINE
- AIRPORT
- FLIGHT
- FLIGHT_SCHEDULE
- FLIGHT_PERFORMANCE

## 2. Design Questions

### 2.1 Which business problem does each procedure and function solve, and why should that logic live in the database rather than in the application?

**Planned procedures**

1. `PR_RECORD_FLIGHT_PERFORMANCE` – Records actual departure time, flight status and delay minutes for an existing schedule. It will use IN parameters for the input information and an OUT parameter to return a result message.
2. `PR_UPDATE_FLIGHT_PERFORMANCE` – Updates an existing flight performance record. It will use IN parameters for the performance ID and new information, and an IN OUT parameter to return the resulting delay value.
3. `PR_GENERATE_DELAY_REPORT` – Generates a report for a selected flight date. It will accept the date as an IN parameter and return the number of delayed flights and average delay using OUT parameters.

**Planned functions**

1. `FN_CALCULATE_DELAY` – Calculates the difference between scheduled and actual departure times.
2. `FN_GET_FLIGHT_STATUS` – Retrieves the status of a flight performance record.
3. `FN_COUNT_DELAYED_FLIGHTS` – Counts delayed flights for a selected date.
4. `FN_VALIDATE_FLIGHT_STATUS` – Checks whether a supplied flight status is valid.

These programs will be implemented in the database because they operate directly on the project's tables, enforce consistent business rules and reduce repeated logic.

### 2.2 How will your code keep working if the data type or size of a column changes later?

The programs will use `%TYPE` and `%ROWTYPE` declarations.

- `%TYPE` will make variables and parameters use the data type of an existing table column.
- `%ROWTYPE` will allow a record to use the structure of an entire table row.

This will reduce the need to manually change variable declarations when the database structure changes.

### 2.3 Which values in your code might change in the future, and how will you avoid writing them directly into the code?

Values that might change include:

- Flight-status categories.
- Maximum acceptable delay.
- Report dates.
- Minimum delay considered significant.
- Number of records displayed in reports.

These values will be supplied through parameters, declared as constants or stored in configuration tables where appropriate. This will avoid repeatedly writing changeable values directly into the program.

### 2.4 Which Oracle errors can each subprogram raise, and how will you turn them into messages a user can understand?

Possible errors include:

- `NO_DATA_FOUND` – The requested flight or schedule does not exist.
- `TOO_MANY_ROWS` – A query returned more records than expected.
- `DUP_VAL_ON_INDEX` – A duplicate value violates a unique constraint.
- `VALUE_ERROR` – An invalid value or conversion was encountered.
- `INVALID_NUMBER` – A value could not be converted into a number.
- `OTHERS` – An unexpected database error occurred.

Expected errors will be handled explicitly. User-defined exceptions will also be created for project-specific validation rules. Clear error messages will explain what went wrong.

### 2.5 Where should each COMMIT happen: inside the procedure or in the program that calls it? Why?

Transaction control will normally be handled by the calling program rather than automatically inside every procedure.

This allows several operations to succeed or fail as one complete transaction. The calling program can use `COMMIT` after successful operations and `ROLLBACK` if an operation fails.

`SAVEPOINT` will be used where a transaction needs a specific point to which it can return.

### 2.6 What does each window-function result tell you about your business, and what decision could someone make from it?

The project will use these analytical functions:

1. `ROW_NUMBER()` – Numbers flights according to their delay duration. Managers can identify the highest-priority delayed flights.
2. `RANK()` – Ranks flights by delay duration while giving equal ranks to equal delays. Managers can identify the most seriously delayed flights.
3. `LAG()` – Compares a flight's delay with the previous flight in a selected ordering. Managers can identify changes in delay patterns.
4. `SUM() OVER()` – Calculates running delay totals. Managers can monitor accumulated delay minutes over a selected period.

### 2.7 How will you prove that every object you created compiled without errors?

I will use Oracle's `USER_OBJECTS` view to check the status of procedures, functions and packages.

I will also use `USER_ERRORS` to identify compilation errors.

Every completed object should have a `VALID` status and no compilation errors.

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

Every procedure and function will be tested with normal, boundary and invalid inputs.

### 3.1 Which normal inputs should succeed, and do they?

Normal tests will use valid schedule IDs, performance IDs, dates, departure times and flight statuses. The expected result is successful execution with the correct database changes or returned values.

### 3.2 Which edge cases sit on the boundaries of your business rules, and how does your code behave there?

Boundary tests will include:

- A flight with zero delay minutes.
- A flight delayed by one minute.
- A flight with a large delay.
- A flight with a NULL actual departure time where permitted.
- A flight with `Scheduled` status and no actual departure time.

The programs should handle these cases according to the defined business rules.

### 3.3 Which invalid inputs must be rejected, and what error does each one raise?

Invalid tests will include:

- A schedule ID that does not exist.
- A performance ID that does not exist.
- A negative delay value.
- An unsupported flight status.
- A duplicate record where uniqueness is required.
- An invalid date or time value.

The programs should reject invalid inputs and provide understandable error messages. Database constraints will provide additional protection.

### 3.4 How will you record each test so that a reader can compare the expected result with the actual result?

A testing report will contain:

- Test number and description.
- Input values.
- Expected result.
- Actual result.
- Pass or fail status.
- Error message, where applicable.

SQL test scripts and recorded results will be saved in the project's `tests` folder.

### 3.5 How can you prove that a transaction which fails part-way leaves your data unchanged?

I will record the relevant table contents before the test, execute a transaction that makes an initial change and then deliberately fails.

I will use `ROLLBACK` to undo the transaction and compare the data with its original state. Matching results will demonstrate that the failed transaction did not leave partial changes.

## 4. Implementation Plan

The Phase V implementation will contain:

- Three to five procedures.
- Three to five functions.
- One package specification and package body.
- An explicit cursor and bulk processing using `BULK COLLECT` or `FORALL`.
- Three to five window-function analyses.
- Exception handling in every subprogram.
- Transaction management using `COMMIT`, `ROLLBACK` and `SAVEPOINT`.
- Test scripts and recorded test results.
- Screenshots showing the Oracle PDB name.

## 5. Conclusion

Phase V will use PL/SQL to automate flight-management operations, improve data consistency, calculate delays and provide analytical information to support RwandAir flight operations.
