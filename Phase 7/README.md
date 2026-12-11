# Phase 7 – Innovation

## 1. Innovation Overview
The project includes an interactive Streamlit dashboard for monitoring RwandAir flight schedules, statuses, and delays.

## 2. Technologies Used
- Python
- Streamlit
- Oracle Database 21c
- python-oracledb

## 3. Main Features
- View flight information.
- Filter flights by date and origin.
- Monitor flight statuses and delays.
- Display flight information through an interactive dashboard.

## 4. Database Connection
The application connects to the `B_20251IMA067_NINZIZA_RWA_DB` pluggable database using the `RWA_PROJECT` schema.

Database business rules and security controls remain implemented in Oracle PL/SQL.

## 5. Project Files
- `app.py` – Streamlit application.
- `requirements.txt` – Python dependencies.
- `live_dashboard1.png` and `live_dashboard2.png` – Dashboard screenshots.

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

## 7. Security
The application is designed to work with Oracle database controls. It does not replace or bypass PL/SQL procedures, triggers, or database security rules.
