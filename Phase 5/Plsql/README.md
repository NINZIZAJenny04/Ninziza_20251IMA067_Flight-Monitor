
# Phase 5 – PL/SQL Development

## Project Information

- **Student Name:** Ninziza Jenny Deborah
- **Student ID:** 20251IMA067
- **Group:** B
- **Course:** INSY 8311 – Database Development with PL/SQL
- **Project Name:** RwandAir Flight Schedule and Delay Monitoring System
- **Academic Year:** 2026–2027

## 1. Introduction

Phase V focuses on developing the business logic of the RwandAir Flight Schedule and Delay Monitoring System using Oracle PL/SQL.

The purpose of this phase is to manage flight performance, calculate flight delays, validate flight statuses, process delayed flights and generate useful reports.

The implementation uses procedures, functions, a package, explicit cursors, bulk processing, window functions, exception handling and transaction control.

## 2. Design Questions and Answers

### Question 1: Which business problem does each procedure and function solve, and why should that logic live in the database rather than in the application?

**Procedures**

- `PR_RECORD_FLIGHT_PERFORMANCE`: Records flight performance information in the database.
- `PR_UPDATE_FLIGHT_PERFORMANCE`: Updates existing flight performance records.
- `PR_GENERATE_DELAY_REPORT`: Generates reports showing delayed flights and their delay statistics.
- `PR_PROCESS_DELAYED_FLIGHTS`: Processes delayed flights and handles multiple records.

**Functions**

- `FN_CALCULATE_DELAY`: Calculates the delay duration of a flight.
- `FN_GET_FLIGHT_STATUS`: Retrieves or determines the status of a flight.
- `FN_COUNT_DELAYED_FLIGHTS`: Counts the delayed flights.
- `FN_VALIDATE_FLIGHT_STATUS`: Checks whether a flight status is valid.

These operations are implemented in the database to maintain consistent business rules, reduce repeated logic and allow different applications or users to access the same database operations.

### Question 2: How will your code keep working if the data type or size of a column changes later?

The implementation uses Oracle data type attributes such as `%TYPE` and `%ROWTYPE` where appropriate.

`%TYPE` allows a variable to use the data type of an existing table column, while `%ROWTYPE` allows a record to represent an entire table row.

This reduces the need to manually change variable declarations whenever the related table structure changes.

### Question 3: Which values in your code might change in the future, and how will you avoid writing them directly into the code?

Values such as delay thresholds, flight dates, flight identifiers and flight statuses may change as business requirements evolve.

Where possible, these values are supplied through procedure parameters or retrieved from database tables rather than being permanently written into the program.

For example, the delay report procedure accepts a delay threshold, allowing reports to be generated using different threshold values.

### Question 4: Which Oracle errors can each subprogram raise, and how will you turn them into messages a user can understand?

Possible errors include:

- `NO_DATA_FOUND` when a requested record does not exist.
- `TOO_MANY_ROWS` when a query expected to return one record returns multiple records.
- `DUP_VAL_ON_INDEX` when a duplicate value violates a unique constraint.
- `VALUE_ERROR` when an invalid value or conversion occurs.
- User-defined exceptions when a business rule is violated.

Exception handling is included in the subprograms to handle errors and provide understandable messages instead of exposing confusing technical errors to users.

### Question 5: Where should each COMMIT happen: inside the procedure or in the program that calls it? Why?

Transaction control should generally be managed by the calling program when several database operations form one business transaction.

`COMMIT` permanently saves successful changes, while `ROLLBACK` cancels uncommitted changes. `SAVEPOINT` allows a transaction to return to a previously established point.

This approach helps prevent incomplete flight performance records and maintains data consistency when an operation fails.

### Question 6: What does each window-function result tell you about your business, and what decision could someone make from it?

The project uses three analytical queries:

1. **Flight Delay Ranking:** Ranks flights according to their delay durations. Management can identify flights with the highest delays and investigate recurring problems.
2. **Delay Comparison:** Compares delay information between flight records to identify changes and differences in performance.
3. **Running Delay Total:** Calculates cumulative delay minutes to show how delays accumulate over time and support operational planning.

These analyses help airline management understand flight performance and make informed operational decisions.

### Question 7: How will you prove that every object you created compiled without errors?

Compilation is verified using Oracle SQL Developer and Oracle data dictionary views.

The status of procedures, functions and packages can be checked using `USER_OBJECTS` or `ALL_OBJECTS`.

Compilation errors can be investigated using `USER_ERRORS` or `SHOW ERRORS`.

Test scripts are also executed to confirm that the objects perform their intended operations. Screenshots of test results are provided as supporting evidence.
### Question 8: What naming convention will you use for procedures, functions, packages, cursors, exceptions, parameters and variables, and why does a convention matter?

The project uses descriptive and consistent naming conventions to make the PL/SQL code easier to understand, maintain and troubleshoot.

| Object | Naming convention | Example |
|---|---|---|
| Procedures | `PR_` | `PR_GENERATE_DELAY_REPORT` |
| Functions | `FN_` | `FN_CALCULATE_DELAY` |
| Packages | `PKG_` | `PKG_FLIGHT_MANAGEMENT` |
| Cursors | `CUR_` | `CUR_DELAYED_FLIGHTS` |
| Exceptions | `EX_` | `EX_INVALID_FLIGHT_STATUS` |
| Parameters | `P_` | `P_DELAY_THRESHOLD` |
| Variables | `V_` | `V_DELAY_MINUTES` |
| Constants | `C_` | `C_MAX_DELAY_MINUTES` |

Consistent naming makes it easier to identify the purpose of each database object, distinguish parameters from local variables, and maintain the system as it grows.
### conclusion
# PL/SQL Source Code

This folder contains the PL/SQL programs developed for the RwandAir Flight Schedule and Delay Monitoring System.

Implemented components:
- Procedures for managing flight information.
- Functions for calculating flight delays.
- Cursors for retrieving flight records.
- Packages for organizing related PL/SQL programs.
- Triggers for enforcing database rules and auditing operations.
- Exception handling for managing database errors.

These components support flight schedule management, delay monitoring, database security and reliable data processing.
