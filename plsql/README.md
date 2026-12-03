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
- `%ROWTYPE` allows a
