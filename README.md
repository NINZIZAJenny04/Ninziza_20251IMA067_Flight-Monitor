# RwandAir Flight Schedule and Delay Monitoring System

**Oracle Database 21c and PL/SQL Individual Project**

---

## 1. Student Information

| Item | Information |
|---|---|
| Full Name | Ninziza Jenny Deborah |
| Student ID | 20251IMA067 |
| Course Code | INSY 8311 |
| Course Name | Database Development with PL/SQL |
| Group | B |
| Project Type | Individual Project |
| Academic Year | 2026–2027 |
| Database Management System | Oracle Database 21c |
| Project PDB | `B_20251IMA067_NINZIZA_RWA_DB` |
| Project Schema | `RWA_PROJECT` |

## 2. Project Overview

### 2.1 Project Description

The RwandAir Flight Schedule and Delay Monitoring System is an academic database project developed using Oracle Database 21c, SQL, and PL/SQL.

The project is based on a simulated RwandAir case study. It provides a structured way to manage airline information, airport information, flight schedules, flight performance, flight statuses, and departure delays.

The system uses relational database design, SQL queries, PL/SQL functions, procedures, packages, triggers, constraints, and audit mechanisms. An interactive Streamlit dashboard provides a user interface for viewing flight information and monitoring flight performance.

The project is divided into development phases covering project preparation, business process modeling, database design, database implementation, PL/SQL development, security and auditing, and final documentation and innovation.

**Important:** The dataset is simulated academic data. It is not RwandAir's actual private operational database.

### 2.2 Problem Statement

Airline operations involve managing flight schedules, airport information, scheduled departure times, actual departure times, and flight performance.

Without a properly organized database system, maintaining accurate flight records, identifying delayed flights, calculating delay durations, and preparing operational reports can become difficult.

This project addresses these challenges by developing an Oracle relational database system that stores flight information, monitors flight performance, calculates delays, applies database rules, records audit activities, and provides reports to support flight operations monitoring.

### 2.3 Proposed Solution

The proposed solution is an Oracle-based Flight Schedule and Delay Monitoring System supported by a Python Streamlit dashboard.

The database stores and organizes airline, airport, flight, schedule, and performance information. PL/SQL programs perform calculations and business operations. Database triggers enforce restricted-day rules and record audit information. The dashboard provides an interactive way to view flight records and delay statistics.

## 3. Project Objectives and Scope

### 3.1 Main Objectives

The project aims to:

1. Manage airline and airport information.
2. Store and organize flight schedules.
3. Monitor flight statuses, including Delayed, En-Route, Landed, and Scheduled.
4. Record scheduled and actual departure information.
5. Calculate and record flight delay durations.
6. Generate reports about flight operations and delays.
7. Develop PL/SQL functions, procedures, and packages to support database operations.
8. Apply database constraints and validation rules.
9. Implement database security, restricted-day controls, and auditing.
10. Demonstrate protection against SQL injection through parameterized database operations.
11. Develop an interactive dashboard connected to the Oracle project database.
12. Document the data pipeline, database implementation, test results, and final project outcomes.

### 3.2 Project Scope

The project focuses on flight departure schedules and performance monitoring.

It includes:

- Airline and airport information management.
- Flight and flight schedule management.
- Flight departure performance records.
- Flight status and delay calculations.
- PL/SQL processing and reporting.
- Database security and auditing.
- Performance monitoring using SQL Trace and TKPROF.
- Interactive flight monitoring through Streamlit.

The passenger rebooking, refund, and voucher activities shown in the conceptual business process are not claimed as implemented database functions.

## 4. Business Process Modeling

### 4.1 Business Process Description

The business process illustrates how flight delay information may be handled by passengers, airline staff, managers, and the aviation system.

The four main actors are:

1. **Passenger:** Receives flight information and reviews available options when a flight is delayed.
2. **Airline Staff:** Verifies passenger requests and communicates relevant flight information.
3. **Manager:** Reviews exceptional passenger requests and makes approval or rejection decisions.
4. **Aviation System:** Stores and monitors flight schedules, flight statuses, and departure performance information.

The BPMN diagram represents the proposed business process and the interactions between these actors.

### 4.2 Business Process Deliverables

- Business process diagram (PDF): `Phase 1/docs/business_process/business_process_diagram.svg (1).pdf`
- Business process diagram (SVG): `Phase 1/docs/business_process/diagram.svg`
- Business process explanation: `Phase 1/docs/business_process/Business_process_explanation.docx.pdf`

### 4.3 CRUD Activities

| Operation | Activities |
|---|---|
| Create | Add airline information, airport details, flight records, flight schedules, and flight performance records. |
| Retrieve | View airline information, airport details, flight schedules, flight statuses, and delay records. |
| Update | Modify permitted airline, airport, flight schedule, and performance information. |
| Delete | Remove permitted records when database rules allow the operation. |

Database constraints, triggers, and security rules control which operations are permitted.

## 5. Data Source and Dataset

### 5.1 Dataset Description

The project uses a simulated academic dataset prepared for the RwandAir Flight Schedule and Delay Monitoring System.

The dataset represents flight departure information and is used for database design, data loading, PL/SQL processing, delay analysis, and dashboard reporting.

### 5.2 Dataset Files

| File | Description |
|---|---|
| `RwandAir_Flight_Departure_Dataset_2026.xlsx` | Original Excel dataset. |
| `RwandAir_Flight_Departure_2026_Oracle.csv` | CSV version prepared for Oracle data loading. |

**Dataset documentation:** [View Dataset Card](data/dataset_card.md)

**Dataset location:** `Phase 2/data/raw/`

### 5.3 Dataset Characteristics

| Characteristic | Value |
|---|---|
| Total records | 500 |
| Number of fields | 9 |
| Excel file size | 35.4 KB |
| Date range | 12–19 November 2026 |
| Airline | RwandAir |
| Origin | Kigali International Airport (KGL) |
| Distinct destination airports | 25 |
| Unique flight numbers | 394 |

The nine dataset fields are:

1. `FLIGHT_DATE`
2. `FLIGHT`
3. `ORIGIN`
4. `DESTINATION`
5. `AIRLINE`
6. `SCHEDULED`
7. `ACTUAL_DEPARTURE`
8. `FLIGHT_STATUS`
9. `DELAYED_MINUTES`

### 5.4 Flight Status Distribution

The original dataset contains the following flight status distribution:

| Flight Status | Number of Records |
|---|---:|
| Delayed | 132 |
| En-Route | 182 |
| Landed | 179 |
| Scheduled | 7 |
| **Total** | **500** |

### 5.5 Delay Statistics

| Statistic | Value |
|---|---:|
| Average delay among delayed flights | 89.69 minutes |
| Maximum recorded delay | 231 minutes |
| Flight with maximum recorded delay | WB111 |

The average delay among delayed flights is approximately 89.69 minutes. The maximum recorded delay is 231 minutes.

### 5.6 Data Source and Licence

The dataset is a simulated academic dataset prepared for educational purposes. It is not a direct extract from RwandAir's private operational database.

The following public websites were consulted as reference sources for airline and flight information:

1. RwandAir Daily Flight Status: https://www.rwandair.com/rw-en/daily-flight-status
2. Airportia – RwandAir Departures: https://www.airportia.com/airlines/rwandair/departures/
3. U.S. Bureau of Transportation Statistics – On-Time Performance: https://www.transtats.bts.gov/ONTIME/

These websites are reference sources and should not be interpreted as the direct source of the 500 simulated records.

**Licence:** Original simulated academic dataset. No third-party dataset licence is claimed.

### 5.7 Data Quality and Limitations

The dataset was prepared for database development and academic demonstration.

Its limitations include:

- It represents a limited date range of eight days.
- It contains simulated rather than actual airline operational records.
- It represents one airline.
- It uses Kigali International Airport as the origin for the provided records.
- It is not intended to represent all RwandAir flights or actual operational performance.

Additional information about data preparation, validation, and limitations is provided in `data/dataset_card.md` and the Phase 4 documentation.

## 6. Database Design

### 6.1 Database Platform

The project uses:

- Oracle Database 21c.
- Oracle SQL Developer.
- Pluggable Database: `B_20251IMA067_NINZIZA_RWA_DB`.
- Project schema: `RWA_PROJECT`.

### 6.2 Main Database Tables

The relational database contains five main tables.

| Table | Description |
|---|---|
| `AIRLINE` | Stores airline information. |
| `AIRPORT` | Stores airport names and airport codes. |
| `FLIGHT` | Stores flight numbers and their airline relationships. |
| `FLIGHT_SCHEDULE` | Stores flight dates, scheduled departure times, origin airports, and destination airports. |
| `FLIGHT_PERFORMANCE` | Stores actual departure times, flight statuses, and delay durations. |

### 6.3 Database Relationships

The database uses primary keys and foreign keys to connect related records.

- Airline information is related to flight information.
- Flight records are related to their schedules.
- Airport records are referenced by flight schedules as origin and destination airports.
- Flight performance records are associated with the corresponding flight schedule information.

The relationships are represented in the Entity Relationship Diagram.

### 6.4 Database Design Features

The database includes:

- Primary key constraints.
- Foreign key constraints.
- Check constraints.
- Referential integrity rules.
- Database indexes.
- Reporting and summary views.
- Normalized relational tables.

### 6.5 Database Design Documentation

- ERD image: `Phase 2/docs/design/RwandAir_Flight_ERD.drawio (1).png`
- Editable ERD: `Phase 2/docs/design/RwandAir_Flight_ERD.drawio`
- Data dictionary: `Phase 2/docs/design/data_dictionary.md`
- Normalization documentation: `Phase 2/docs/design/normalization.md`

### 6.6 Database Implementation Folders

| Folder | Purpose |
|---|---|
| `Phase 3/database/setup/` | PDB, user, tablespace, archive log check, and verification scripts. |
| `Phase 4/database/ddl/` | Table, index, and view creation scripts. |
| `Phase 4/database/dml/` | Data loading scripts. |
| `Phase 4/database/tests/` | Database constraint, relationship, index, and view tests. |

## 7. PL/SQL Implementation

### 7.1 Overview

Oracle PL/SQL is used to implement the system's database business logic, data processing, calculations, reporting, and transaction operations.

The implementation includes standalone functions, stored procedures, a package, analytical SQL scripts, cursors, bulk processing, and exception handling.

### 7.2 Standalone Functions

The project includes the following functions:

| Function | Purpose |
|---|---|
| `FN_CALCULATE_DELAY` | Calculates flight delay duration. |
| `FN_GET_FLIGHT_STATUS` | Retrieves or determines flight status. |
| `FN_COUNT_DELAYED_FLIGHTS` | Counts delayed flights. |
| `FN_VALIDATE_FLIGHT_STATUS` | Validates flight status information. |

### 7.3 Stored Procedures

| Procedure | Purpose |
|---|---|
| `PR_RECORD_FLIGHT_PERFORMANCE` | Records flight performance information. |
| `PR_UPDATE_FLIGHT_PERFORMANCE` | Updates flight performance information. |
| `PR_GENERATE_DELAY_REPORT` | Generates a report about flight delays. |
| `PR_PROCESS_DELAYED_FLIGHTS` | Processes delayed flight records. |

### 7.4 Package

The project contains the package:

`PKG_FLIGHT_MANAGEMENT`

The package specification and body organize related flight management operations.

Files:

- `01_pkg_flight_management_spec.sql`
- `02_pkg_flight_management_body.sql`

### 7.5 Sequence

The project uses the sequence:

`SEQ_FLIGHT_PERFORMANCE`

It generates identifiers for flight performance records.

### 7.6 PL/SQL Programming Features

The implementation demonstrates:

- Stored procedures.
- User-defined functions.
- Packages and package bodies.
- Explicit and implicit cursors.
- BULK COLLECT.
- FORALL.
- Exception handling.
- SQL statements inside PL/SQL.
- Transaction control.
- Analytical SQL functions.

### 7.7 Analytical SQL

The analytical scripts support flight delay analysis.

| Script | Purpose |
|---|---|
| `01_flight_delay_ranking.sql` | Ranks flights based on delay information. |
| `02_delay_comparison.sql` | Compares flight delays using analytical functions. |
| `03_running_delay_total.sql` | Calculates cumulative delay totals. |

The analytical implementation includes ranking, previous-value comparison using `LAG`, and running totals using analytical aggregation.

### 7.8 PL/SQL Project Results

The previously recorded Phase 5 results include:

- 132 delayed flights processed by `PR_PROCESS_DELAYED_FLIGHTS`.
- A delay report using a threshold of 30 minutes identified 121 delayed flights.
- The reported average delay for that report was approximately 95.59 minutes.
- The maximum delay was 231 minutes.
- With a threshold of zero, the report identified 132 delayed flights.

These results relate to the corresponding Phase 5 processing and report tests.

### 7.9 PL/SQL Files and Tests

Main folder: `Phase 5/plsql/`

Subfolders:

- `Functions/`
- `Packages/`
- `Procedures/`
- `Analystics/`

Test folder: `Phase 5/tests/`

Test scripts:

1. `01_package_tests.sql`
2. `02_standalone_tests.sql`
3. `03_analytics_tests.sql`
4. `04_transaction_control_tests.sql`

Test documentation:

- `phase 5_test_results.md`
- `additional_verification_report.md`

## 8. Security, Triggers, and Auditing

### 8.1 Security Overview

Phase 6 introduces database security controls, restricted-day validation, audit logging, and SQL injection protection.

The objective is to ensure that database operations follow the defined business rules and that relevant database activities are recorded.

### 8.2 Restricted-Day Validation

The project implements a restricted-day rule.

- INSERT, UPDATE, and DELETE operations are denied on weekdays.
- Configured public holidays are also restricted.
- Weekend operations are permitted unless the date is a configured public holiday.
- The database returns a clear message when a restricted operation is attempted.

The validation function is:

`FN_CHECK_RESTRICTED_DAY`

### 8.3 Audit Logging

The project records database operations in an audit log.

The audit implementation records information about operations performed on the monitored tables.

The audit procedure is:

`PR_LOG_FLIGHT_AUDIT`

The audit triggers monitor:

- `FLIGHT`
- `FLIGHT_SCHEDULE`
- `FLIGHT_PERFORMANCE`

The audit implementation uses an autonomous transaction in the logging procedure so that audit information can be committed independently of the transaction being audited.

### 8.4 Audit and Security Objects

| Object | Purpose |
|---|---|
| `FN_CHECK_RESTRICTED_DAY` | Checks whether a date permits database operations. |
| `FN_SAFE_FLIGHT_LOOKUP` | Performs a parameterized flight lookup. |
| `PR_LOG_FLIGHT_AUDIT` | Records audit activities. |
| `TRG_FLIGHT_AUDIT` | Monitors operations on the FLIGHT table. |
| `TRG_FLIGHT_SCHEDULE_AUDIT` | Monitors operations on FLIGHT_SCHEDULE. |
| `TRG_FLIGHT_PERFORMANCE_AUDIT` | Monitors operations on FLIGHT_PERFORMANCE. |

### 8.5 Unauthorized Access Protection

A separate database test user, `RWA_TEST_USER`, was used to demonstrate that database access without the required privileges is denied.

The test demonstrated that access to project tables requires the appropriate database privileges.

### 8.6 SQL Injection Protection

The function `FN_SAFE_FLIGHT_LOOKUP` uses parameterized input to perform a flight lookup.

Recorded tests included:

- A valid flight lookup for `WB100`, which returned one matching record.
- An SQL injection test input, which returned zero matching records rather than being interpreted as executable SQL.

### 8.7 Phase 6 Security Evidence

The Phase 6 implementation and supporting evidence are stored in:

- Table creation: `Phase 6/database/ddl/phase6_tables.sql`
- Security functions, audit procedure, and triggers: `Phase 6/Triggers/`
- Audit queries: `Phase 6/queries/phase6_audit_queries.sql`
- Documentation: `Phase 6/docs/`
- Screenshots: `Phase 6/screenshots/`

## 9. Performance Monitoring and SQL Trace

### 9.1 Overview

The project includes SQL performance monitoring using Oracle SQL Trace and TKPROF.

The purpose is to examine SQL execution statistics and review database performance information.

### 9.2 Performance Reports

The Phase 6 Trace folder contains:

- `transaction1_tkprof.prf`
- `transaction2_tkprof.prf`

The reports contain execution statistics such as:

- Parse operations.
- Execute operations.
- Fetch operations.
- CPU time.
- Elapsed time.
- Physical reads.
- Consistent reads.
- Rows processed.

### 9.3 Performance Documentation

The supporting performance documentation is stored in `Phase 6/docs/`.

The reports should be interpreted according to the SQL statements and executions represented in each trace. They are not presented as a controlled benchmark of identical workloads.

## 10. Innovation: Interactive Flight Monitoring Dashboard

### 10.1 Innovation Tool

**Tool:** Python Streamlit Dashboard

The project includes an interactive flight monitoring dashboard developed using Python and Streamlit.

The dashboard is designed to connect to the Oracle Database 21c project PDB and retrieve flight information for display and analysis.

### 10.2 Technologies Used

- Python 3.13.
- Streamlit.
- Python Oracle Database Driver (`oracledb`).
- Pandas.
- Oracle Database 21c.

The exact installed package versions should be confirmed from the project's `requirements.txt` file.

### 10.3 Dashboard Features

The dashboard provides:

1. Oracle database connection using user-provided connection credentials.
2. Total flight count.
3. Delayed flight count.
4. Average delay information.
5. Flight status summary.
6. Flight status visualization.
7. Detailed flight information.
8. Flight date and airport information.

The detailed flight information includes:

- Flight date.
- Flight number.
- Airline.
- Origin.
- Destination.
- Scheduled departure.
- Actual departure.
- Flight status.
- Delay duration.

### 10.4 Database Connection Configuration

The project database connection uses the following configuration:

| Setting | Value |
|---|---|
| Host | `localhost` |
| Port | `1521` |
| Service Name | `B_20251IMA067_NINZIZA_RWA_DB` |
| Database Schema | `RWA_PROJECT` |

The dashboard requires valid database credentials. Passwords must not be hardcoded into the source code or uploaded to GitHub.

### 10.5 Dashboard Results

The dashboard is designed to display the flight information from the project database.

The initial dataset contains the following status distribution:

| Flight Status | Number of Flights | Average Delay (Minutes) |
|---|---:|---:|
| Delayed | 132 | 89.69 |
| En-Route | 182 | 2.27 |
| Landed | 179 | 2.73 |
| Scheduled | 7 | 0.00 |
| **Total** | **500** | |

The maximum recorded delay in the dataset is 231 minutes.

### 10.6 Innovation Files

| File or Folder | Purpose |
|---|---|
| `innovation/app.py` | Streamlit application source code. |
| `innovation/README.md` | Application setup and usage instructions. |
| `innovation/live_dashboard.png` | Dashboard screenshot. |
| `requirements.txt` | Python dependencies. |

### 10.7 Running the Application

From the project repository directory:

1. Install Python.
2. Open a terminal in the project repository.
3. Install the dependencies:

   `pip install -r requirements.txt`

4. Start the Streamlit application:

   `streamlit run innovation/app.py`

5. Open the local URL displayed in the terminal.
6. Enter the required Oracle connection credentials through the application.

Refer to `innovation/README.md` for additional application instructions.

### 10.8 Database Business Rules and the Innovation Tool

The Streamlit application is an interface for viewing and monitoring flight information.

Database business rules remain implemented in Oracle PL/SQL. The application is not intended to bypass database triggers, validation functions, or access controls.

## 11. Project Results

### 11.1 Database Results

The project demonstrates:

- Creation and configuration of an Oracle project PDB.
- Creation of the project database schema.
- Relational database implementation.
- Creation of five main database tables.
- Loading of 500 simulated flight records.
- Use of primary keys, foreign keys, and check constraints.
- Creation of database indexes and views.

### 11.2 PL/SQL Results

The project demonstrates:

- Creation of standalone functions.
- Creation of stored procedures.
- Creation of a PL/SQL package.
- Use of sequences.
- Flight delay calculations.
- Flight status validation.
- Delayed flight processing.
- Delay reporting.
- Analytical flight delay queries.
- Transaction control testing.

### 11.3 Security Results

The project demonstrates:

- Restricted-day validation.
- Public holiday restrictions.
- Audit logging.
- Database triggers.
- Unauthorized access testing.
- Parameterized flight lookup.
- SQL injection test input rejection.

### 11.4 Innovation Results

The project includes an interactive Streamlit dashboard designed to connect to the Oracle PDB and display flight monitoring information.

### 11.5 Overall Results

The project brings together relational database design, Oracle PL/SQL development, security controls, audit logging, performance monitoring, and an interactive dashboard in one academic flight monitoring system.

## 12. Challenges and Future Improvements

### 12.1 Challenges Encountered

The main challenges during project development included:

1. Configuring Oracle Database and creating the project Pluggable Database.
2. Connecting to the correct PDB and project schema.
3. Managing database users, privileges, and connection settings.
4. Designing relational tables and maintaining referential integrity.
5. Loading and validating the flight dataset.
6. Developing and debugging PL/SQL procedures, functions, packages, and triggers.
7. Implementing restricted-day rules and audit logging.
8. Testing database security and SQL injection protection.
9. Configuring SQL Trace and TKPROF for performance monitoring.
10. Installing Python dependencies and connecting the Streamlit application to Oracle.
11. Organizing project scripts, documentation, screenshots, and test evidence.

### 12.2 Future Improvements

Possible future improvements include:

- Adding more historical flight records.
- Adding date filters to the dashboard.
- Adding origin and destination airport filters.
- Introducing route-based performance analysis.
- Adding automated delay notifications.
- Improving dashboard reporting and visualization.
- Adding additional flight performance indicators.
- Supporting more detailed operational reporting.
- Extending the system to cover additional airline activities.

## 13. Project References

The following references were consulted during project development and documentation.

1. Oracle Corporation. (n.d.). *Oracle Database 21c documentation*. https://docs.oracle.com/en/database/oracle/oracle-database/21/

2. RwandAir. (n.d.). *Daily flight status*. https://www.rwandair.com/rw-en/daily-flight-status

3. Airportia. (n.d.). *RwandAir departures*. https://www.airportia.com/airlines/rwandair/departures/

4. U.S. Bureau of Transportation Statistics. (n.d.). *On-time performance data*. https://www.transtats.bts.gov/ONTIME/

5. Streamlit. (n.d.). *Streamlit documentation*. https://docs.streamlit.io/

6. Oracle. (n.d.). *python-oracledb documentation*. https://python-oracledb.readthedocs.io/

## 14. Project Folder Structure

The repository is organized into phase folders and supporting project directories.

| Folder or File | Description |
|---|---|
| `Phase 0/` | Initial project preparation and planning deliverables. |
| `Phase 1/` | Business process modeling and documentation. |
| `Phase 2/` | Dataset preparation, database design, ERD, data dictionary, and normalization. |
| `Phase 3/` | Oracle PDB, user, tablespace, and database setup. |
| `Phase 4/` | Database tables, data loading, indexes, views, and database tests. |
| `Phase 5/` | PL/SQL functions, packages, procedures, analytical scripts, and tests. |
| `Phase 6/` | Security, auditing, triggers, performance monitoring, and supporting documentation. |
| `innovation/` | Streamlit application and innovation documentation. |
| `data/` | Dataset documentation and supporting data files. |
| `docs/` | Project documentation, pipeline diagram, and presentation deliverables. |
| `README.md` | Main project documentation. |
| `requirements.txt` | Python application dependencies. |

## 15. Final Project Documentation and Presentation

### 15.1 Data Pipeline Diagram

The data pipeline diagram presents the complete movement of data and processing activities throughout the project.

The pipeline includes the following stages:

1. Data source and dataset preparation.
2. Data quality checks and database design.
3. Oracle database and PDB creation.
4. Data cleaning and loading.
5. PL/SQL business logic and processing.
6. Security rules, triggers, and auditing.
7. Innovation dashboard.
8. Final reports and project results.

The required diagram location is:

`docs/pipeline/data_pipeline.png`

### 15.2 Final Presentation

The final presentation summarizes the project implementation, technical features, security controls, innovation, and results.

The presentation is organized into ten slides:

1. Project title and student information.
2. Problem statement.
3. Proposed solution and objectives.
4. Dataset, database design, and ERD.
5. Business process model.
6. PL/SQL implementation.
7. Security and auditing.
8. Live innovation dashboard demonstration.
9. Data pipeline and project results.
10. Conclusion and future improvements.

The required presentation location is:

`docs/presentation/`

### 15.3 Live Demonstration Plan

The final demonstration covers:

1. Open the GitHub repository and explain the README.
2. Show the Oracle project PDB.
3. Demonstrate one PL/SQL procedure and one function with their results.
4. Demonstrate a restricted database operation and show the corresponding audit record.
5. Run the Streamlit innovation dashboard.
6. Present the data pipeline and answer questions.

### 15.4 Final Deliverables

The main project deliverables include:

- Complete project GitHub repository.
- Main `README.md`.
- Dataset and dataset card.
- Entity Relationship Diagram.
- Data dictionary and normalization documentation.
- Oracle database setup scripts.
- DDL and DML scripts.
- PL/SQL functions, procedures, and package.
- Database tests and test results.
- Security functions, procedures, and triggers.
- Audit queries and audit evidence.
- SQL Trace and TKPROF reports.
- Streamlit innovation application.
- Dashboard screenshot.
- Data pipeline diagram.
- Final presentation.

## 16. GitHub Repository

**Repository Name:** `Ninziza_20251IMA067_Flight-Monitor`

**Repository Owner:** `NINZIZAJenny04`

**GitHub Link:**

https://github.com/NINZIZAJenny04/Ninziza_20251IMA067_Flight-Monitor

---

**Project:** RwandAir Flight Schedule and Delay Monitoring System

**Course:** INSY 8311 – Database Development with PL/SQL

**Academic Year:** 2026–2027
