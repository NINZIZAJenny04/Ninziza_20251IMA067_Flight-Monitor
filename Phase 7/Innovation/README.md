# Phase 7 – Innovation

## 1. Innovation Overview
The project includes an interactive Streamlit dashboard connected to the Oracle database. It helps users monitor RwandAir flight schedules, statuses, and delays.

## 2. Technology Used
- Python
- Streamlit
- Oracle Database 21c
- Python Oracle Database Driver (`oracledb`)

## 3. Main Features
- View flight information.
- Filter flights by date and origin.
- Monitor flight statuses and delays.
- Display flight information through an interactive dashboard.

## 4. Database Connection
The dashboard is designed to connect to the `B_20251IMA067_NINZIZA_RWA_DB` pluggable database using the `RWA_PROJECT` schema.

Database business rules and security controls remain implemented in Oracle PL/SQL.

## 5. How to Run
1. Install the dependencies listed in the project's `requirements.txt`.
2. Configure the Oracle database connection.
3. Open a terminal in the project directory.
4. Run the Streamlit application using:

```bash
streamlit run innovation/app.py
```

## 6. Screenshots
The dashboard screenshot is stored in the project's innovation folder as `live_dashboard.png`.

## 7. Security
The application is designed to work with Oracle database controls. It does not replace or bypass PL/SQL procedures, triggers, or database security rules.
