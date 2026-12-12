# Phase 7 – Innovation and Project Presentation

## 1. Innovation Overview
The project includes an interactive Streamlit dashboard for monitoring RwandAir flight schedules, flight statuses, and delays using data stored in an Oracle Database.

## 2. Technologies Used
- Python
- Streamlit
- Oracle Database 21c
- python-oracledb

## 3. Main Features
- Display flight information.
- Show flight status summaries.
- Display total flight statistics.
- Monitor average and maximum flight delays.
- Present flight information through interactive charts and visualizations.

## 4. Database Connection
The Streamlit application connects to the `B_20251IMA067_NINZIZA_RWA_DB` Pluggable Database using the `RWA_PROJECT` schema.

The application retrieves flight information from Oracle Database.

Database business rules and security controls remain implemented in Oracle PL/SQL.

## 5. Project Organization

### Innovation
Located in `Phase 7/innovation/`.

Contains:
- `app.py` – Streamlit application.
- `requirements.txt` – Python dependencies.
- `dashboard_home.png` – Dashboard overview screenshot.
- `flight_charts.png` – Dashboard charts screenshot.
- `oracle_connection.png` – Oracle connection screenshot.

### Documentation
Located in `Phase 7/documentation/`.

Contains:
- `README.md` – Phase 7 documentation.
- `data_pipeline.drawio.png` – Project data pipeline diagram.

### Screenshots
Located in `Phase 7/screenshots/`.

Contains additional project demonstration screenshots, where applicable.

### Presentation
Located in `Phase 7/presentation/`.

Contains the final project PowerPoint presentation.

## 6. How to Run the Application

Open a terminal inside the `Phase 7/innovation/` folder.

Install the required dependencies:

```bash
pip install -r requirements.txt
```

Run the dashboard:

```bash
streamlit run app.py
```

The application opens in a web browser.

## 7. Security
The application connects to the Oracle database using the `RWA_PROJECT` schema.

Database business rules, triggers, procedures, auditing, and security controls remain implemented in Oracle PL/SQL. The dashboard does not replace or bypass these database controls.

Database credentials should not be published in the GitHub repository.

## 8. Conclusion
Phase 7 provides an interactive dashboard that makes RwandAir flight information and delay statistics easier to monitor. It brings together the Oracle database, PL/SQL business logic, and Python-based visualization to demonstrate the practical application of the completed project.
