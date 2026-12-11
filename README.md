# RwandAir Flight Schedule and Delay Monitoring System

## 1. Student Information

- **Full Name:** Ninziza Jenny Deborah
- **Student ID:** 20251IMA067
- **Course Code:** INSY 8311
- **Course Name:** Database Development with PL/SQL
- **Group:** B
- **Project Type:** Individual Project
- **Academic Year:** 2026–2027
- **Database:** Oracle Database 21c
- **PDB Name:** `B_20251IMA067_NINZIZA_RWA_DB`

## 2. Project Description

This project develops an Airline Flight Schedule and Delay Monitoring System using Oracle Database 21c and PL/SQL, based on a RwandAir case study.

The system manages airline and airport information, flight schedules, departure performance, flight statuses, and delay information. It uses relational database design, SQL queries, PL/SQL procedures, functions, packages, triggers, and auditing mechanisms to support flight monitoring and reporting.

The project uses a simulated academic dataset containing 500 flight records. The dataset is intended for educational purposes and does not represent RwandAir's actual internal operational database.

## 3. Problem Statement

Airline operations involve managing flight schedules, airport information, departure times, and flight performance. Without an organized database system, maintaining accurate flight records, monitoring delays, and generating operational reports can become difficult.

This project addresses these challenges by developing a structured Oracle database system that stores flight information, monitors departure performance, calculates delays, and provides reports to support flight operations monitoring.

## 4. Project Objectives

The main objectives are:

1. To manage airline and airport information.
2. To store and organize flight schedules.
3. To monitor flight statuses, including Delayed, En-Route, Landed, and Scheduled.
4. To record actual departure times and delay durations.
5. To generate reports about flight operations and delays.
6. To develop PL/SQL programs that automate database operations.
7. To implement database security, auditing, and validation mechanisms.
8. To develop an interactive dashboard connected to the Oracle database.

## 5. Business Process

The conceptual business process involves four main actors:

1. Passenger
2. Airline Staff
3. Manager
4. Aviation System

The process describes how passengers may receive flight delay information and review available options. Airline staff verify passenger requests and may forward exceptional requests to a manager for approval or rejection. The aviation system represents the monitoring and information-management activities associated with flight schedules and flight statuses.

The BPMN diagram illustrates the proposed business process. Passenger rebooking, refund, and voucher activities are conceptual process activities and are not claimed as implemented database functions.

## Phase I – Business Process Modeling

**Business Process Diagram:**

[View Business Process Diagram (PDF)](https://github.com/NINZIZAJenny04/Ninziza_20251IMA067_Flight-Monitor/blob/main/Phase%201/docs/business_process/business_process_diagram.svg%20(1).pdf)

**Business Process Explanation:**

[View Business Process Explanation (PDF)](https://github.com/NINZIZAJenny04/Ninziza_20251IMA067_Flight-Monitor/blob/main/Phase%201/docs/business_process/Business_process_explanation.docx.pdf)

[View Business Process Diagram (SVG)](https://github.com/NINZIZAJenny04/Ninziza_20251IMA067_Flight-Monitor/blob/main/Phase%201/docs/business_process/diagram.svg)
### CRUD Activities

| Operation | Activities |
|---|---|
| Create | Add airline information, airport details, flight records, flight schedules, and flight performance records. |
| Retrieve | View airline information, airport details, flight schedules, flight statuses, and delay records. |
| Update | Modify permitted airline, airport, flight schedule, and performance information. |
| Delete | Remove permitted records when database rules allow the operation. |

Database triggers enforce restrictions on specified INSERT, UPDATE, and DELETE operations.

### Actors and Responsibilities

| Actor | Responsibilities |
|---|---|
| Passenger | Receives flight information and reviews available options when delays occur. |
| Airline Staff | Verifies passenger requests and communicates relevant flight information. |
| Manager | Reviews exceptional passenger requests and makes approval decisions. |
| Aviation System | Stores and monitors flight schedules, records flight performance, and supports delay reporting. |

## 6. Data Source and Dataset

The project uses a simulated academic dataset prepared for the RwandAir Flight Schedule and Delay Monitoring System.

**Dataset files:**
- Excel: `RwandAir_Flight_Departure_Dataset_2026.xlsx`
- CSV: `RwandAir_Flight_Departure_2026_Oracle.csv`

**Dataset documentation:** [View Dataset Card](data/dataset_card.md)

**Dataset characteristics:**
- Total records: 500
- Number of fields: 9
- File size (Excel): 35.4 KB
- Date range: 12–19 November 2026
- Airline: RwandAir
- Origin: Kigali International Airport (KGL)
- Distinct destination airports: 25
- Unique flight numbers: 394

**Data source and licence:**

The dataset is simulated academic data prepared for educational use. RwandAir Daily Flight Status and Airportia were consulted as reference sources, but the 500 records are not claimed to be direct extracts from those websites or RwandAir's private operational database. No third-party dataset licence is claimed.

**Raw dataset location:** `Phase 2/data/raw/`

The CSV version is used for database data preparation and loading. Data cleaning and transformation are documented in Phase IV.

## 7. Database Design and Implementation

The project uses a normalized relational database implemented in Oracle Database 21c. It consists of five main tables:

| Table | Description |
|---|---|
| AIRLINE | Stores airline information. |
| AIRPORT | Stores airport names and airport codes. |
| FLIGHT | Stores flight numbers and their airline relationships. |
| FLIGHT_SCHEDULE | Stores flight dates, scheduled departure times, origin airports and destination airports. |
| FLIGHT_PERFORMANCE | Stores actual departure times, flight statuses and delay durations. |

### Entity Relationship Diagram (ERD)

The ERD illustrates the database entities, attributes, primary keys, foreign keys and relationships.

- [View ERD Image (PNG)](Phase%202/docs/design/RwandAir_Flight_ERD.drawio%20%281%29.png)
- [View Editable ERD (draw.io)](Phase%202/docs/design/RwandAir_Flight_ERD.drawio)

### Data Dictionary

The data dictionary describes the database tables, columns, data types, keys and constraints.

- [View Phase II Data Dictionary](Phase%202/docs/design/data_dictionary.md)
- [View Normalization Documentation](Phase%202/docs/design/normalization.md)

### Database Design Features

- Primary key and foreign key constraints.
- Check constraints and referential integrity rules.
- Database indexes for query performance.
- Reporting and summary views.
- Normalized relational database design.

### Database Implementation Files

- DDL scripts: `database/ddl/`
- DML scripts: `database/dml/`
- Database tests: `database/tests/`
- Database design documentation: `Phase 2/docs/design/`
## 8. PL/SQL Implementation

The project uses Oracle PL/SQL to implement database operations and business logic.

### Main PL/SQL Features

- **Procedures:** Process delayed flights, generate delay reports, and record or update flight performance.
- **Functions:** Calculate delays, count delayed flights, retrieve flight statuses, and validate flight information.
- **Package:** `PKG_FLIGHT_MANAGEMENT` organizes related flight management operations.
- **Cursors:** Retrieve and process flight records.
- **Bulk Processing:** BULK COLLECT and FORALL support efficient processing of delayed flight records.
- **Exception Handling:** Handles database errors and invalid operations.
- **Analytical SQL:** Supports flight performance analysis and delay ranking.

### Main PL/SQL Objects

Examples of implemented objects include:

- `FN_CALCULATE_DELAY`
- `FN_COUNT_DELAYED_FLIGHTS`
- `FN_GET_FLIGHT_STATUS`
- `FN_VALIDATE_FLIGHT_STATUS`
- `PKG_FLIGHT_MANAGEMENT`
- `PR_GENERATE_DELAY_REPORT`
- `PR_PROCESS_DELAYED_FLIGHTS`
- `PR_RECORD_FLIGHT_PERFORMANCE`
- `PR_UPDATE_FLIGHT_PERFORMANCE`

## 9. Security, Triggers, and Auditing

Phase VI introduced database security controls, restricted-day rules, and auditing.

### Implemented Security Features

1. **Restricted-Day Validation:** Database operations are restricted on weekdays and configured public holidays. Weekend operations are permitted unless the date is a configured holiday.
2. **Audit Logging:** Database operations are recorded in the flight audit log.
3. **Triggers:** Triggers monitor INSERT, UPDATE, and DELETE operations on the FLIGHT, FLIGHT_SCHEDULE, and FLIGHT_PERFORMANCE tables.
4. **Unauthorized Access Protection:** A separate test user was used to demonstrate that access without the required privileges is denied.
5. **SQL Injection Protection:** The `FN_SAFE_FLIGHT_LOOKUP` function uses a parameterized lookup to prevent user input from being interpreted as executable SQL.

### Implemented Security Objects

- `FN_CHECK_RESTRICTED_DAY`
- `FN_SAFE_FLIGHT_LOOKUP`
- `PR_LOG_FLIGHT_AUDIT`
- `TRG_FLIGHT_AUDIT`
- `TRG_FLIGHT_SCHEDULE_AUDIT`
- `TRG_FLIGHT_PERFORMANCE_AUDIT`

The security rules are enforced inside Oracle. The innovation dashboard connects to the database to read and display information; it does not replace or bypass the database's PL/SQL rules.

## 10. Innovation: Interactive Flight Monitoring Dashboard

**Innovation Tool:** Python Streamlit Dashboard

The project includes an interactive dashboard developed using Python and Streamlit. It connects directly to the Oracle Database 21c project PDB and retrieves flight information from the database.

### Technologies Used

- Python 3.13
- Streamlit 1.68.0
- Python Oracle Database Driver (`oracledb`) 26.2.0
- Pandas
- Oracle Database 21c

### Dashboard Features

1. Connects to the Oracle PDB using database credentials entered by the user.
2. Displays the total number of flights.
3. Displays the number of delayed flights.
4. Calculates and displays the average delay for delayed flights.
5. Displays a flight status summary table.
6. Displays a flight status bar chart.
7. Displays detailed flight information, including dates, flight numbers, airline, origin, destination, scheduled departure, actual departure, flight status, and delay minutes.

### Database Connection

- Host: `localhost`
- Port: `1521`
- Service Name: `B_20251IMA067_NINZIZA_RWA_DB`
- Database Schema: `RWA_PROJECT`

The database password is entered through the dashboard and is not stored in the source code.

### Dashboard Results

| Flight Status | Number of Flights | Average Delay (Minutes) |
|---|---:|---:|
| Delayed | 132 | 89.69 |
| En-Route | 182 | 2.27 |
| Landed | 179 | 2.73 |
| Scheduled | 7 | 0.00 |
| **Total** | **500** | |

The maximum recorded delay in the dataset is 231 minutes.

### Innovation Files

- Application source code: `innovation/app.py`
- Innovation instructions: `innovation/README.md`
- Dashboard screenshot: `innovation/live_dashboard.png`
- Dependencies: `requirements.txt`

## 11. Project Results

The project successfully demonstrates:

- Creation of an Oracle Pluggable Database for the project.
- Relational database implementation with five main tables.
- Loading and processing of 500 simulated flight records.
- Creation of PL/SQL procedures, functions, and a package.
- Flight delay analysis and reporting.
- Database triggers and audit logging.
- Restricted-day validation and SQL injection protection.
- An interactive Streamlit dashboard connected to the Oracle PDB.

The initial dataset contains 500 flight schedules and 500 flight performance records, with 25 airports and 394 unique flight numbers.

## 12. Challenges and Future Improvements

### Challenges

- Configuring and connecting to the correct Oracle Pluggable Database.
- Managing database users, privileges, and connection settings.
- Designing relational tables and maintaining referential integrity.
- Implementing and testing PL/SQL procedures, functions, and triggers.
- Configuring the Python environment and connecting Streamlit to Oracle.
- Testing database security and auditing mechanisms.

### Future Improvements

- Add date and airport filters to the dashboard.
- Add route-based flight performance analysis.
- Introduce automated delay notifications.
- Add more historical flight records for trend analysis.
- Improve dashboard reporting and visualization.
- Extend the system with additional operational features.

## 13. Project References

- Oracle Corporation. [Oracle Database 21c Documentation](https://docs.oracle.com/en/database/oracle/oracle-database/21/).
- RwandAir. [Daily Flight Status](https://www.rwandair.com/rw-en/daily-flight-status).
- Airportia. [RwandAir Departures](https://www.airportia.com/airlines/rwandair/departures/).
- U.S. Bureau of Transportation Statistics. [On-Time Performance Data](https://www.transtats.bts.gov/ONTIME/).
- Streamlit. [Streamlit Documentation](https://docs.streamlit.io/).
- Oracle. [python-oracledb Documentation](https://python-oracledb.readthedocs.io/).

## 14. Phase VII: Documentation, Innovation, and Final Presentation

Phase VII focuses on completing project documentation, demonstrating the innovation dashboard, preparing the data pipeline diagram, and presenting the final system.

### Phase VII Deliverables

- Main project documentation: `README.md`
- Innovation application and documentation: `innovation/`
- Innovation screenshot: `innovation/live_dashboard.png`
- Python dependencies: `requirements.txt`
- Data pipeline diagram: `docs/pipeline/data_pipeline.png`
- Final presentation: `docs/presentation/`

The data pipeline diagram and final presentation will document the complete process from the simulated dataset through database implementation, PL/SQL business logic, security, innovation, and final results.

---

**GitHub Repository:**  
https://github.com/NINZIZAJenny04/Ninziza_20251IMA067_Flight-Monitor
