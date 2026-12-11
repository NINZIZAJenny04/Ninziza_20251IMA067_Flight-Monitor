import streamlit as st
import oracledb
import pandas as pd

st.set_page_config(
    page_title="RwandAir Flight Dashboard",
    page_icon="✈️",
    layout="wide"
)

st.title("✈️ RwandAir Flight Schedule and Delay Monitoring")
st.write("Live dashboard connected to the Oracle database.")

# Oracle database connection

st.sidebar.header("Oracle Database Connection")

username = st.sidebar.text_input(
    "Username",
    value="RWA_PROJECT"
)

password = st.sidebar.text_input(
    "Database Password",
    type="password"
)

if st.sidebar.button("Connect to Oracle"):
    try:
        connection = oracledb.connect(
            user=username,
            password=password,
            dsn="localhost:1521/B_20251IMA067_NINZIZA_RWA_DB"
        )

        st.session_state["oracle_connection"] = connection
        st.sidebar.success("Connected to Oracle successfully!")

    except Exception as error:
        st.sidebar.error(f"Connection failed: {error}")

if "oracle_connection" in st.session_state:
    connection = st.session_state["oracle_connection"]

    st.subheader("Flight Status Summary")

    query = """
        SELECT
            FLIGHT_STATUS,
            COUNT(*) AS TOTAL_FLIGHTS,
            ROUND(AVG(DELAY_MINUTES), 2) AS AVG_DELAY_MINUTES,
            MAX(DELAY_MINUTES) AS MAX_DELAY_MINUTES
        FROM FLIGHT_PERFORMANCE
        GROUP BY FLIGHT_STATUS
        ORDER BY FLIGHT_STATUS
    """

    df = pd.read_sql(query, connection)

    st.dataframe(df, use_container_width=True)

    col1, col2, col3 = st.columns(3)

    total_flights = int(df["TOTAL_FLIGHTS"].sum())

    delayed_flights = int(
        df.loc[df["FLIGHT_STATUS"] == "Delayed", "TOTAL_FLIGHTS"].sum()
    )

    average_delay = df.loc[
        df["FLIGHT_STATUS"] == "Delayed", "AVG_DELAY_MINUTES"
    ].iloc[0]

    col1.metric("Total Flights", total_flights)
    col2.metric("Delayed Flights", delayed_flights)
    col3.metric("Average Delay", f"{average_delay} minutes")

    st.subheader("Flight Status Chart")

    chart_data = df.set_index("FLIGHT_STATUS")["TOTAL_FLIGHTS"]

    st.bar_chart(chart_data)