# PHASE 0 – Research, Data Source and Project Proposal

This folder contains the research, data source information, project proposal, and initial presentation for the RwandAir Flight Schedule and Delay Monitoring System.

## Contents

1. **Research**
   - `docs/research/research_log.md` – Research sources, key findings, and identified research gaps.

2. **Project Proposal**
   - `docs/proposal/Project_proposal.docx` – Initial project proposal.

3. **Presentation**
   - `presentation/flight_monitor_presentation.pptx` – Project presentation.

4. **Dataset**
   - Flight records collected from RwandAir and Airportia.
   - Dataset documentation and information about the data sources.

5. **Project Planning**
   - Initial system objectives.
   - Proposed database design.
   - Planned PL/SQL features and innovation.

## Project Overview

The project demonstrates how Oracle Database 21c and PL/SQL can be used to manage airline flight information, monitor departure delays, calculate delay durations, generate flight performance reports, and support interactive flight monitoring.

A Python Streamlit dashboard is connected to the Oracle database to provide an interactive interface for viewing flight information and analyzing departure performance.

## Dataset Information

The project uses 500 flight records collected using flight information from RwandAir and Airportia.

The dataset covers:
- Flight dates.
- Flight numbers.
- Origin and destination airports.
- Scheduled and actual departure times.
- Flight statuses.
- Departure delay durations.

The collected data is used for database development, PL/SQL implementation, flight delay analysis, and dashboard reporting.

### Flight Dataset
- **File:** `data/RwandAir_Flight_Departure_Dataset_2026.xlsx`
- **Records:** 500 flight records.
- **Sources:** RwandAir Daily Flight Status and Airportia.
- **Coverage:** 12–19 November 2026.
- **Description:** Contains flight dates, flight numbers, origins, destinations, scheduled and actual departure times, flight statuses, and delay durations.
