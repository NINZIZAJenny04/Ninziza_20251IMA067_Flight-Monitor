# RwandAir Flight Monitoring Dashboard

## 1. Overview
This innovation is an interactive Streamlit dashboard developed to monitor RwandAir flight schedules, flight statuses, and delays using data stored in Oracle Database 21c.

## 2. Technologies Used
- Python 3.13
- Streamlit
- Oracle Database 21c
- python-oracledb
- Pandas

## 3. Dashboard Features
- Display flight information.
- Show flight status summaries.
- Display total flight statistics.
- Monitor average and maximum delay minutes.
- Present flight information using charts and visualizations.

## 4. Database Connection
The application connects to the `B_20251IMA067_NINZIZA_RWA_DB` Pluggable Database using the `RWA_PROJECT` schema.

Flight information is retrieved from the Oracle database.

Business rules and security controls remain implemented in Oracle PL/SQL.

## 5. Project Files
- `app.py` – Streamlit application source code.
- `requirements.txt` – Python dependencies.
- `dashboard_home.png` – Dashboard overview.
- `flight_charts.png` – Dashboard charts.
- `oracle_connection.png` – Oracle database connection evidence.

## 6. How to Run
Open a terminal inside the `Phase 7/innovation/` folder.

Install dependencies:

```bash
pip install -r requirements.txt
```

Start the application:

```bash
streamlit run app.py
```

The dashboard opens in a web browser.

## 7. Security
The application connects to Oracle using the `RWA_PROJECT` schema. Database business rules, triggers, procedures, and auditing remain implemented in Oracle PL/SQL.

Database credentials must not be published in the GitHub repository.

## 8. Conclusion
The Streamlit dashboard provides an interactive way to monitor RwandAir flight information, flight statuses, and delay statistics using the Oracle database.
