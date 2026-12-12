
# Data Dictionary

## 1. Introduction

This data dictionary describes the five main entities in the Airline Flight Schedule and Delay Monitoring System. It explains the purpose of each column, its data type, primary or foreign key role, constraints, and whether the information is required or unique.

The logical design is based on the RwandAir flight departure sample dataset. The database is normalized to Third Normal Form (3NF).

## 2. AIRLINE Table

Stores information about airlines.

| Column | Data Type | Meaning | Key | Required | Unique |
|---|---|---|---|---|---|
| AIRLINE_ID | NUMBER | Identifies each airline | PK | Yes | Yes |
| AIRLINE_NAME | VARCHAR2(100) | Name of the airline | — | Yes | No |

## 3. AIRPORT Table

Stores information about airports.

| Column | Data Type | Meaning | Key | Required | Unique |
|---|---|---|---|---|---|
| AIRPORT_ID | NUMBER | Identifies each airport | PK | Yes | Yes |
| AIRPORT_NAME | VARCHAR2(100) | Full name of the airport | — | Yes | No |
| AIRPORT_CODE | VARCHAR2(3) | Three-letter airport code | UQ | Yes | Yes |

## 4. FLIGHT Table

Stores information about each airline flight number.

| Column | Data Type | Meaning | Key | Required | Unique |
|---|---|---|---|---|---|
| FLIGHT_ID | NUMBER | Identifies each flight | PK | Yes | Yes |
| FLIGHT_NUMBER | VARCHAR2(10) | Airline flight number | UQ | Yes | Yes |
| AIRLINE_ID | NUMBER | Identifies the airline operating the flight | FK | Yes | No |

## 5. FLIGHT_SCHEDULE Table

Stores the details of each scheduled flight journey, including its origin, destination, date, and scheduled departure time.

| Column | Data Type | Meaning | Key | Required | Unique |
|---|---|---|---|---|---|
| SCHEDULE_ID | NUMBER | Identifies each flight schedule | PK | Yes | yes |
| FLIGHT_ID | NUMBER | Identifies the flight being scheduled | FK | Yes | No |
| ORIGIN_AIRPORT_ID | NUMBER | Identifies the departure airport | FK | Yes | No |
| DESTINATION_AIRPORT_ID | NUMBER | Identifies the arrival airport | FK | Yes | No |
| FLIGHT_DATE | DATE | Date of the scheduled flight | — | Yes | No |
| SCHEDULED_DEPARTURE_TIME | TIMESTAMP(6) | Planned departure time | — | Yes | No |

## 6. FLIGHT_PERFORMANCE Table

Stores information about the actual departure and flight status.

| Column | Data Type | Meaning | Key | Required | Unique |
|---|---|---|---|---|---|
| PERFORMANCE_ID | NUMBER | Identifies each performance record | PK | Yes | Yes |
| SCHEDULE_ID | NUMBER | Identifies the related flight schedule | FK | Yes | no |
| ACTUAL_DEPARTURE_TIME | TIMESTAMP(6) | Actual departure time of the flight | — | No | No |
| FLIGHT_STATUS | VARCHAR2(20) | Current status of the flight | CK | Yes | No |
| DELAY_MINUTES | NUMBER | Number of minutes the flight was delayed | CK, DEFAULT 0 | Yes | No |

## 7. Referential Actions (Foreign Key Delete Rules)

| Foreign Key Relationship | Delete Rule | Reason |
|---|---|---|
| FLIGHT.AIRLINE_ID → AIRLINE.AIRLINE_ID | NO ACTION (default) | Prevents deleting an airline that has flights. |
| FLIGHT_SCHEDULE.FLIGHT_ID → FLIGHT.FLIGHT_ID | NO ACTION (default) | Prevents deleting a flight that has schedules. |
| FLIGHT_SCHEDULE.ORIGIN_AIRPORT_ID → AIRPORT.AIRPORT_ID | NO ACTION (default) | Prevents deleting an airport used as a flight origin. |
| FLIGHT_SCHEDULE.DESTINATION_AIRPORT_ID → AIRPORT.AIRPORT_ID | NO ACTION (default) | Prevents deleting an airport used as a destination. |
| FLIGHT_PERFORMANCE.SCHEDULE_ID → FLIGHT_SCHEDULE.SCHEDULE_ID | ON DELETE CASCADE | Deletes performance records when their schedule is deleted. |

### Explanation of Referential Actions

- **NO ACTION:** Parent records cannot be deleted while child records reference them.
- **ON DELETE CASCADE:** Deleting a flight schedule automatically deletes its related performance records.
- **ON DELETE SET NULL:** Not used because the foreign key columns in this design are mandatory (NOT NULL).

## 8. Key Updates

Oracle does not support ON UPDATE CASCADE. If a primary key needs to change, the related foreign keys must be updated carefully in a controlled transaction.

## 9. Additional Constraints

The database uses the following constraints to maintain data accuracy:

- **Primary Key (PK):** Uniquely identifies each record in a table.
- **Foreign Key (FK):** Maintains relationships between tables.
- **Unique (UQ):** Prevents duplicate airport codes and flight numbers.
- **Check (CK):** Ensures flight status values are valid and delay minutes are not negative.
- **NOT NULL:** Ensures required columns contain values.
- **DEFAULT:** Sets DELAY_MINUTES to 0 when no value is supplied.

- Total constraints: 32
Status: All ENABLED

AIRLINE
PK_AIRLINE

AIRPORT
PK_AIRPORT
UQ_AIRPORT_CODE

FLIGHT
PK_FLIGHT
FK_FLIGHT_AIRLINE - NO ACTION
UQ_FLIGHT_NUMBER

FLIGHT_PERFORMANCE
PK_FLIGHT_PERFORMANCE
CK_DELAY_MINUTES
CK_FLIGHT_STATUS
FK_PERFORMANCE_SCHEDULE - CASCADE

FLIGHT_SCHEDULE
PK_FLIGHT_SCHEDULE
FK_SCHEDULE_DEST_AIRPORT - NO ACTION
FK_SCHEDULE_FLIGHT - NO ACTION
FK_SCHEDULE_ORIGIN_AIRPORT - NO ACTION

TABLE_NAME:  FLIGHT_PERFORMANCE
COLUMN_NAME: DELAY_MINUTES
DATA_DEFAULT: 0
