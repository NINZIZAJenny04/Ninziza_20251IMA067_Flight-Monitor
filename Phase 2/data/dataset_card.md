# Dataset Card – RwandAir Flight Departure Dataset 2026

## 1. Dataset Information

- **Dataset name:** RwandAir Flight Departure Dataset 2026
- **Project:** RwandAir Flight Schedule and Delay Monitoring System
- **Dataset type:** Simulated academic dataset
- **Reference sources:**
  - [RwandAir Daily Flight Status](https://www.rwandair.com/rw-en/daily-flight-status)
  - [Airportia – RwandAir Departures](https://www.airportia.com/airlines/rwandair/departures/)
- **Source clarification:** The websites above were consulted as reference sources. The 500 records are simulated academic data and are not claimed to be downloaded directly from these websites.
- **Licence:** Original simulated academic dataset prepared for educational use. No third-party licence is claimed.
- **Format:** Excel (.xlsx)
- **File name:** `RwandAir_Flight_Departure_Dataset_2026.xlsx`
- **File size:** 35.4 KB
- **Number of records:** 500
- **Number of fields:** 9
- **Date range:** 12–19 November 2026
- **Date collected:** Not applicable; the dataset was prepared for academic demonstration.
- **Raw dataset location:** `Phase 2/data/raw/`

## 2. Dataset Description

The dataset contains 500 simulated flight departure records prepared for the RwandAir Flight Schedule and Delay Monitoring System.

Each record represents a flight departure and contains information about the flight date, flight number, origin airport, destination airport, airline, scheduled departure time, actual departure time, flight status and delay duration.

The dataset supports database design, data cleaning, data loading, flight monitoring, delay calculations, reporting, and analytical queries.

**Important:** This dataset is intended for educational and academic demonstration. It does not represent RwandAir's actual private operational database.

## 3. Data Fields

| Field | Description |
|---|---|
| FLIGHT_DATE | Date of the flight departure |
| FLIGHT | Flight number identifying the flight |
| ORIGIN | Departure airport |
| DESTINATION | Arrival airport |
| AIRLINE | Airline operating the flight |
| SCHEDULED | Scheduled departure time |
| ACTUAL_DEPARTURE | Actual departure time |
| FLIGHT_STATUS | Current or recorded flight status |
| DELAYED_MINUTES | Recorded delay duration in minutes |

## 4. Dataset Characteristics

The dataset contains the following characteristics:

- Total flight records: 500
- Airline: RwandAir
- Origin airport: Kigali International Airport (KGL)
- Distinct destination airports: 25
- Unique flight numbers: 394
- Date range: 12–19 November 2026

### Flight Status Distribution

| Flight Status | Number of Records |
|---|---:|
| Delayed | 132 |
| En-Route | 182 |
| Landed | 179 |
| Scheduled | 7 |
| **Total** | **500** |

### Delay Statistics

- Delayed flights: 132
- Average delay among delayed flights: 89.69 minutes
- Maximum recorded delay: 231 minutes
- Flight with maximum recorded delay: WB111

These statistics describe the simulated dataset used in the project.

## 5. Data Quality Assessment

The dataset was used for database development and testing. The following characteristics were established:

- Total records: 500.
- The dataset covers eight dates, from 12 to 19 November 2026.
- All records identify RwandAir as the airline.
- All records identify Kigali International Airport (KGL) as the origin.
- The dataset contains 25 distinct destination airports.
- There are 394 unique flight numbers.

Missing-value checks, duplicate checks, spelling consistency checks and invalid-value checks are documented through the project's Phase IV data-cleaning and validation activities. No claim is made here that every possible data-quality issue was absent.

## 6. Data Cleaning and Transformation

The Excel file is retained as the raw dataset.

During Phase IV, the data was prepared for Oracle database loading. The project uses a CSV version for data import:

`RwandAir_Flight_Departure_2026_Oracle.csv`

The preparation and loading process supports the conversion of raw spreadsheet records into structured relational database records.

The project stores flight information across related tables, including:

- AIRLINE
- AIRPORT
- FLIGHT
- FLIGHT_SCHEDULE
- FLIGHT_PERFORMANCE

The raw dataset and the processed database records are distinguished to preserve the original source file and document the data-loading process.

## 7. Dataset Limitations

- The dataset is simulated and does not represent actual RwandAir operational records.
- The dataset covers only eight days.
- It contains one airline and one departure origin.
- The records are intended for academic database development, testing and demonstration.
- Results from the dataset should not be interpreted as actual airline performance statistics.

## 8. Dataset Usage

The dataset is used in the project for:

1. Designing the relational database.
2. Identifying entities, attributes and relationships.
3. Supporting normalization and database design.
4. Testing primary keys, foreign keys and constraints.
5. Loading flight records into Oracle Database 21c.
6. Calculating flight delays using PL/SQL.
7. Monitoring flight statuses.
8. Generating flight delay reports.
9. Testing database triggers, security and auditing.
10. Displaying flight information through the Streamlit dashboard.

## 9. Dataset Location and Related Files

- **Raw dataset folder:** `Phase 2/data/raw/`
- **Excel dataset:** `RwandAir_Flight_Departure_Dataset_2026.xlsx`
- **CSV dataset:** `RwandAir_Flight_Departure_2026_Oracle.csv`
- **Dataset documentation:** `data/dataset_card.md`

## 10. References

- RwandAir. (n.d.). *Daily flight status*. https://www.rwandair.com/rw-en/daily-flight-status
- Airportia. (n.d.). *RwandAir departures*. https://www.airportia.com/airlines/rwandair/departures/

These references were consulted for background information. They are not identified as the direct source of the simulated 500-record dataset.
