
# Database Normalization Documentation

## RwandAir Flight Schedule and Delay Monitoring System

**Student Name:** Ninziza Jenny Deborah  
**Student ID:** 20251IMA067  
**Course Code:** INSY 8311  
**Course Name:** Database Development with PL/SQL  
**Academic Year:** 2026–2027  
**Phase:** IV – Database Implementation

---

## 1. Introduction

Database normalization is the process of organizing data into related tables to reduce unnecessary duplication, improve data consistency, and maintain data integrity.

This project uses a RwandAir flight departure dataset containing 500 simulated sample records and nine original fields.

The normalization process follows four stages:

- Unnormalized Form (UNF)
- First Normal Form (1NF)
- Second Normal Form (2NF)
- Third Normal Form (3NF)

The final database design contains five related tables: AIRLINE, AIRPORT, FLIGHT, FLIGHT_SCHEDULE, and FLIGHT_PERFORMANCE.

The database was implemented using Oracle Database.

## 2. Unnormalized Form (UNF)

The original dataset stores all flight information in one table. It contains airline details, flight numbers, departure and destination airports, scheduled times, actual departure times, flight statuses, and delay durations.

The nine original fields are:

1. FLIGHT_DATE
2. FLIGHT
3. ORIGIN
4. DESTINATION
5. AIRLINE
6. SCHEDULED
7. ACTUAL_DEPARTURE
8. FLIGHT_STATUS
9. DELAYED_MINUTES

### Sample records from the original dataset

The following examples illustrate the structure of the original dataset.

| FLIGHT_DATE | FLIGHT | ORIGIN | DESTINATION | AIRLINE | SCHEDULED | ACTUAL_DEPARTURE | FLIGHT_STATUS | DELAYED_MINUTES |
|---|---|---|---|---|---|---|---|---:|
| 2026-11-12 | WB822 | Kigali KGL | Brussels BRU | RwandAir | 8:30 PM | 8:40 PM | Landed | 10 |
| 2026-11-13 | WB360 | Kigali KGL | Dar-es-Salaam DAR | RwandAir | 12:50 AM | 4:14 AM | Delayed | 204 |
| 2026-11-14 | WB982 | Kigali KGL | Dubai DXB | RwandAir | 3:25 PM | 3:25 PM | Landed | 0 |
| 2026-11-15 | WB841 | Kigali KGL | Zanzibar ZNZ | RwandAir | 7:45 AM | 7:45 AM | En-Route | 0 |
| 2026-11-16 | WB438 | Kigali KGL | Zanzibar ZNZ | RwandAir | 9:35 PM | 11:01 PM | Delayed | 86 |

The original dataset is already arranged in rows and columns. However, storing all airline, airport, schedule, and performance information together can cause unnecessary repetition.

## 3. First Normal Form (1NF)

A table is in First Normal Form when:

- Each column contains a single value.
- Each record represents one observation.
- There are no repeating groups or multiple values stored in one cell.
- Each record can be uniquely identified.

The original flight dataset satisfies the basic 1NF requirements because each row represents one flight departure record and each field contains an individual value.

For the original dataset, the combination of FLIGHT_DATE, FLIGHT, and SCHEDULED was used to identify a flight departure record. The dataset was checked for duplicate combinations.

However, the original table still contains repeated airline and airport information. These repetitions are addressed during the following normalization stages.

## 4. Second Normal Form (2NF)

Second Normal Form requires a table to be in 1NF and every non-key attribute to depend on the whole candidate key rather than only part of it.

In the original dataset, airline information depends on the flight number rather than the complete flight departure record.

For example, the airline name does not need to be repeated for every scheduled departure of the same flight number.

To reduce this repetition, flight information is separated from individual flight schedules.

### 4.1 FLIGHT Table

The FLIGHT table stores information about each unique airline flight number.

| FLIGHT_ID | FLIGHT_NUMBER | AIRLINE_ID |
|---:|---|---:|
| 1 | WB822 | 1 |
| 2 | WB360 | 1 |
| 3 | WB982 | 1 |
| 4 | WB841 | 1 |
| 5 | WB438 | 1 |

Each flight has a unique FLIGHT_ID. AIRLINE_ID identifies the airline operating the flight.

### 4.2 FLIGHT_SCHEDULE Table

The FLIGHT_SCHEDULE table stores the details of each scheduled flight journey.

| SCHEDULE_ID | FLIGHT_ID | FLIGHT_DATE | SCHEDULED_DEPARTURE_TIME | ORIGIN_AIRPORT_ID | DESTINATION_AIRPORT_ID |
|---:|---:|---|---|---:|---:|
| 1 | 1 | 2026-11-12 | 8:30 PM | 1 | 2 |
| 2 | 2 | 2026-11-13 | 12:50 AM | 1 | 3 |
| 3 | 3 | 2026-11-14 | 3:25 PM | 1 | 4 |
| 4 | 4 | 2026-11-15 | 7:45 AM | 1 | 5 |
| 5 | 5 | 2026-11-16 | 9:35 PM | 1 | 5 |

The identifiers in these examples illustrate the table relationships. They are not intended to represent the actual generated IDs for every record in the database.

### 4.3 FLIGHT_PERFORMANCE Table

The FLIGHT_PERFORMANCE table stores actual departure times, flight statuses, and delay durations.

| PERFORMANCE_ID | SCHEDULE_ID | ACTUAL_DEPARTURE_TIME | FLIGHT_STATUS | DELAY_MINUTES |
|---:|---:|---|---|---:|
| 1 | 1 | 8:40 PM | Landed | 10 |
| 2 | 2 | 4:14 AM | Delayed | 204 |
| 3 | 3 | 3:25 PM | Landed | 0 |
| 4 | 4 | 7:45 AM | En-Route | 0 |
| 5 | 5 | 11:01 PM | Delayed | 86 |

Separating schedule information from performance information makes it easier to manage scheduled departures and their actual operational results.

**Dependency addressed:** Flight information is separated from individual departure schedules. This reduces the repetition of flight details when the same flight number operates on different dates.

## 5. Third Normal Form (3NF)

Third Normal Form requires a table to be in 2NF and non-key attributes to depend only on the primary key, not on other non-key attributes.

The final design separates airline and airport descriptions into their own tables. This avoids storing the same airline name and airport information repeatedly in flight schedule records.

The final database contains five tables.

### 5.1 AIRLINE Table

Stores information about airlines.

| AIRLINE_ID | AIRLINE_NAME |
|---:|---|
| 1 | RwandAir |

### 5.2 AIRPORT Table

Stores airport names and their three-letter codes.

| AIRPORT_ID | AIRPORT_NAME | AIRPORT_CODE |
|---:|---|---|
| 1 | Kigali International Airport | KGL |
| 2 | Brussels Airport | BRU |
| 3 | Dar-es-Salaam Airport | DAR |
| 4 | Dubai International Airport | DXB |
| 5 | Zanzibar Airport | ZNZ |

### 5.3 FLIGHT Table

Stores flight numbers and their airline references.

- FLIGHT_ID – Primary key.
- FLIGHT_NUMBER – Unique flight number.
- AIRLINE_ID – Foreign key referencing AIRLINE.

### 5.4 FLIGHT_SCHEDULE Table

Stores scheduled flight journey information.

- SCHEDULE_ID – Primary key.
- FLIGHT_ID – Foreign key referencing FLIGHT.
- ORIGIN_AIRPORT_ID – Foreign key referencing AIRPORT.
- DESTINATION_AIRPORT_ID – Foreign key referencing AIRPORT.
- FLIGHT_DATE – Scheduled flight date.
- SCHEDULED_DEPARTURE_TIME – Scheduled departure timestamp.

### 5.5 FLIGHT_PERFORMANCE Table

Stores actual flight departure and performance information.

- PERFORMANCE_ID – Primary key.
- SCHEDULE_ID – Foreign key referencing FLIGHT_SCHEDULE.
- ACTUAL_DEPARTURE_TIME – Actual departure timestamp.
- FLIGHT_STATUS – Flight status.
- DELAY_MINUTES – Flight delay duration in minutes.

**Dependency addressed:** Airline names depend on AIRLINE_ID and airport names and codes depend on AIRPORT_ID. These descriptive details are stored separately instead of being repeated in flight records.

This separation reduces transitive dependencies and improves consistency.

## 6. Logical Relationships Between Tables

The final database uses primary keys and foreign keys to maintain relationships between the five tables.

| Relationship | Description |
|---|---|
| AIRLINE to FLIGHT | One airline can operate many flights. |
| FLIGHT to FLIGHT_SCHEDULE | One flight can have many scheduled departures. |
| AIRPORT to FLIGHT_SCHEDULE (Origin) | One airport can be the origin of many schedules. |
| AIRPORT to FLIGHT_SCHEDULE (Destination) | One airport can be the destination of many schedules. |
| FLIGHT_SCHEDULE to FLIGHT_PERFORMANCE | A schedule can have related performance records. |

The foreign key relationships ensure that records refer to existing parent records.

The current database does not define a UNIQUE constraint on FLIGHT_PERFORMANCE.SCHEDULE_ID. Therefore, the database permits more than one performance record for a schedule, even though the current loaded dataset contains one performance record per schedule.

## 7. Mapping of Original Fields to Normalized Tables

The following table shows how the nine original dataset fields are distributed across the normalized database.

| Original Field | Target Table | Target Column |
|---|---|---|
| FLIGHT_DATE | FLIGHT_SCHEDULE | FLIGHT_DATE |
| FLIGHT | FLIGHT | FLIGHT_NUMBER |
| ORIGIN | AIRPORT and FLIGHT_SCHEDULE | AIRPORT_NAME, AIRPORT_CODE, ORIGIN_AIRPORT_ID |
| DESTINATION | AIRPORT and FLIGHT_SCHEDULE | AIRPORT_NAME, AIRPORT_CODE, DESTINATION_AIRPORT_ID |
| AIRLINE | AIRLINE and FLIGHT | AIRLINE_NAME, AIRLINE_ID |
| SCHEDULED | FLIGHT_SCHEDULE | SCHEDULED_DEPARTURE_TIME |
| ACTUAL_DEPARTURE | FLIGHT_PERFORMANCE | ACTUAL_DEPARTURE_TIME |
| FLIGHT_STATUS | FLIGHT_PERFORMANCE | FLIGHT_STATUS |
| DELAYED_MINUTES | FLIGHT_PERFORMANCE | DELAY_MINUTES |

## 8. Data Type Conversions

During the loading of data into Oracle Database, some source values required conversion into appropriate Oracle data types.

| Original Field | Oracle Target Data Type | Conversion |
|---|---|---|
| FLIGHT_DATE | DATE | TO_DATE |
| SCHEDULED | TIMESTAMP | TO_TIMESTAMP |
| ACTUAL_DEPARTURE | TIMESTAMP | TO_TIMESTAMP |
| DELAYED_MINUTES | NUMBER | TO_NUMBER |
| FLIGHT_STATUS | VARCHAR2(20) | TRIM and insertion |
| FLIGHT | VARCHAR2(10) | TRIM and insertion |

These conversions ensure that dates, times, and numerical delay values are stored in suitable formats for database operations and reporting.

## 9. Benefits of Normalization

The normalization process provides several benefits:

1. **Reduced data duplication:** Airline and airport details are stored separately.
2. **Improved data consistency:** Changes to airline or airport information can be made in one place.
3. **Better data integrity:** Primary keys and foreign keys maintain valid relationships.
4. **Easier database maintenance:** Information is organized into smaller related tables.
5. **Reduced data anomalies:** The design helps prevent insertion, update, and deletion anomalies.
6. **Improved reporting:** Related tables can be joined to generate flight schedules and performance reports.

## 10. Conclusion

The normalization process transformed the original RwandAir flight departure dataset from one wide table into five related relational tables.

The final design consists of AIRLINE, AIRPORT, FLIGHT, FLIGHT_SCHEDULE, and FLIGHT_PERFORMANCE.

The database was implemented in Oracle Database and populated using the 500 staging records.

The implementation contains:

- 1 AIRLINE record.
- 25 AIRPORT records.
- 394 FLIGHT records.
- 500 FLIGHT_SCHEDULE records.
- 500 FLIGHT_PERFORMANCE records.

The normalized structure provides an organized foundation for managing airline information, scheduling flights, recording flight performance, and monitoring delays.
