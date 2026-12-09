# RwandAir Flight Monitoring Dashboard

## 1. Innovation Overview

The project uses a Python Streamlit dashboard connected directly to an Oracle Database 21c project PDB.

The dashboard provides an interactive view of flight schedules, flight performance and delays using data stored in the project's Oracle database.

## 2. Tools and Technologies

- **Database:** Oracle Database 21c
- **Database connection:** Python `oracledb` driver
- **Dashboard framework:** Streamlit 1.68.0
- **Programming language:** Python 3.13
- **Database schema:** RWA_PROJECT
- **PDB:** B_20251IMA067_NINZIZA_RWA_DB

## 3. Dashboard Features

The dashboard currently provides:

- Oracle database connection through a password input.
- Total flight count.
- Number of delayed flights.
- Average delay duration.
- Flight-status summary table.
- Interactive bar chart showing flight counts by status.
- Flight details table showing individual flight information, including flight date, origin, destination, scheduled departure, actual departure and delay duration.

## 4. Database Connection

The dashboard connects to the Oracle database using:

- Host: localhost
- Port: 1521
- Service name: B_20251IMA067_NINZIZA_RWA_DB
- Database username: RWA_PROJECT

The database password is entered by the user when connecting. It is not stored in the Python source code.

## 5. How to Run the Dashboard

1. Start the Oracle Database listener.
2. Ensure the project PDB is open.
3. Open the `RwandAir_Flight_Dashboard` folder.
4. Open Command Prompt inside the folder.
5. Run:

```cmd
"C:\Users\Familly\AppData\Local\Programs\Python\Python313\python.exe" -m streamlit run app.py
```

6. Open the dashboard in the browser.
7. Enter the RWA_PROJECT database password.
8. Click **Connect to Oracle**.

## 6. Dashboard Results

The dashboard retrieves flight information directly from the Oracle database.

The verified results include:

| Flight Status | Total Flights |
|---|---:|
| Delayed | 132 |
| En-Route | 182 |
| Landed | 179 |
| Scheduled | 7 |
| **Total** | **500** |

Average delay for delayed flights: 89.69 minutes.

Maximum recorded delay: 231 minutes.

## 7. Security

The dashboard does not contain a hardcoded database password. It connects using the RWA_PROJECT database account and reads information from the database.

Business rules, database restrictions, triggers and auditing remain implemented in Oracle PL/SQL.

## 8. Evidence

The screenshot of the running dashboard is saved in:

`innovation/live_dashboard.png`

## 9. Future Improvements

- Add flight-date filters.
- Add route-based analysis.
- Add airline performance comparisons.
- Add more detailed delay reports.
- Add automated flight-delay notifications.
