import streamlit as st
import oracledb
import pandas as pd

st.set_page_config(page_title="Solar Micro-Grid System", page_icon="☀️", layout="wide")

# ==========================================
# CUSTOM CSS
# ==========================================
st.markdown("""
<style>
    /* Main background */
    .stApp {
        background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
        color: white;
    }
    /* Sidebar */
    section[data-testid="stSidebar"] {
        background: #112240;
        color: white;
    }
    /* Buttons */
    .stButton>button {
        background-color: #00b894;
        color: white;
        border-radius: 8px;
        font-weight: bold;
        padding: 0.4em 1.2em;
        border: none;
        transition: 0.2s;
    }
    .stButton>button:hover {
        background-color: #019875;
        color: white;
    }
    /* Text inputs (Username, Password, etc) */
    .stTextInput>div>div>input, .stNumberInput>div>div>input, .stSelectbox>div>div {
        background-color: #0b3d3a !important;
        color: #e0f7fa !important;
        border-radius: 8px;
        border: 1.5px solid #00b894 !important;
        padding: 0.35em !important;
        font-size: 14px !important;
    }
    /* Input labels */
    label {
        color: #a7ffeb !important;
        font-weight: bold !important;
        font-size: 14px !important;
    }
    /* Metrics */
    div[data-testid="stMetric"] {
        background: rgba(255,255,255,0.1);
        border-radius: 12px;
        padding: 1em;
        border: 1px solid #00b894;
    }
    /* Dataframes */
    div[data-testid="stDataFrame"] {
        background: rgba(255,255,255,0.05);
        border-radius: 10px;
        padding: 0.5em;
    }
    /* Titles */
    h1, h2, h3, h4 {
        color: #a7ffeb;
    }
    /* Tabs */
    .stTabs [data-baseweb="tab"] {
        color: #a7ffeb;
        font-weight: bold;
    }
    /* Center login box */
    .block-container {
        padding-top: 2rem;
    }
</style>
""", unsafe_allow_html=True)

def get_db_connection():
    return oracledb.connect(
        user="tertullien_admin",
        password="tertullien",
        dsn="localhost:1521/group_i_29776_tertullien_solar_db"
    )

if "logged_in" not in st.session_state:
    st.session_state.logged_in = False
if "role" not in st.session_state:
    st.session_state.role = None
if "username" not in st.session_state:
    st.session_state.username = None

# --- Login / Signup ---
if not st.session_state.logged_in:
    st.title("🔐 Login / Signup - Solar Micro-Grid")
    tab1, tab2 = st.tabs(["Login", "Signup"])

    with tab1:
        st.subheader("Login")
        username = st.text_input("Username", key="login_user")
        password = st.text_input("Password", type="password", key="login_pass")
        if st.button("Login"):
            try:
                conn = get_db_connection()
                cur = conn.cursor()
                cur.execute(
                    "SELECT role FROM app_users WHERE username = :u AND password = :p",
                    {"u": username, "p": password}
                )
                row = cur.fetchone()
                if row:
                    cur.execute("""
                        INSERT INTO user_login_audit (username, session_id, login_time, action_type, ip_address, hostname)
                        VALUES (:u, 0, SYSTIMESTAMP, 'LOGIN', '127.0.0.1', 'Streamlit')
                    """, {"u": username})
                    conn.commit()
                    st.session_state.logged_in = True
                    st.session_state.role = row[0]
                    st.session_state.username = username
                    st.success(f"Welcome {username} ({row[0]})!")
                    st.rerun()
                else:
                    st.error("Invalid username or password")
            except Exception as e:
                st.error(f"DB Error: {e}")
            finally:
                if 'conn' in locals(): conn.close()

    with tab2:
        st.subheader("Signup (Create User)")
        new_user = st.text_input("New Username", key="signup_user")
        new_pass = st.text_input("New Password", type="password", key="signup_pass")
        new_role = st.selectbox("Role", ["USER", "ADMIN"])
        if st.button("Signup"):
            try:
                conn = get_db_connection()
                cur = conn.cursor()
                cur.execute(
                    "INSERT INTO app_users (username, password, role) VALUES (:u, :p, :r)",
                    {"u": new_user, "p": new_pass, "r": new_role}
                )
                conn.commit()
                st.success("Account created! You can now login.")
            except Exception as e:
                st.error(f"Error: {e}")
            finally:
                if 'conn' in locals(): conn.close()
    st.stop()

st.sidebar.success(f"Logged in as {st.session_state.username} ({st.session_state.role})")
if st.sidebar.button("Logout"):
    try:
        conn = get_db_connection()
        cur = conn.cursor()
        cur.execute("""
            UPDATE user_login_audit
            SET logout_time = SYSTIMESTAMP, action_type = 'LOGOUT'
            WHERE username = :u AND logout_time IS NULL
        """, {"u": st.session_state.username})
        conn.commit()
    except Exception:
        pass
    st.session_state.logged_in = False
    st.session_state.role = None
    st.session_state.username = None
    st.rerun()

# --- Admin Dashboard ---
if st.session_state.role == "ADMIN":
    st.title("☀️ Admin Dashboard - Solar Micro-Grid")
    st.write("Connected to Oracle PDB: group_i_29776_tertullien_solar_db")
    st.caption("Current Time: " + pd.Timestamp.now().strftime("%Y-%m-%d %H:%M:%S"))

    conn = get_db_connection()
    try:
        df_kpi = pd.read_sql(
            "SELECT SUM(energy_kwh) AS total_energy, SUM(topup_amount_usd) AS total_revenue FROM meter_reading", conn)
        col1, col2 = st.columns(2)
        col1.metric("Total Energy (kWh)", f"{df_kpi['TOTAL_ENERGY'][0]:,.2f}")
        col2.metric("Total Revenue (USD)", f"${df_kpi['TOTAL_REVENUE'][0]:,.2f}")

        st.markdown("### 🔋 Battery Health Alerts (SOH < 80%)")
        df_alerts = pd.read_sql("""
            SELECT m.meter_code, mr.soh_percent, mr.reading_time
            FROM meter_reading mr
            JOIN meter m ON mr.meter_id = m.meter_id
            WHERE mr.soh_percent < 80
            FETCH FIRST 10 ROWS ONLY
        """, conn)
        st.dataframe(df_alerts, use_container_width=True)

        st.markdown("## 🛡️ Login Auditing & Security Controls")
        c1, c2, c3 = st.columns(3)
        if c1.button("👤 View Login/Logout Audit"):
            st.dataframe(pd.read_sql(
                "SELECT * FROM user_login_audit ORDER BY login_time DESC FETCH FIRST 20 ROWS ONLY", conn),
                use_container_width=True)
        if c2.button("⚙️ Check Trigger Status"):
            st.dataframe(pd.read_sql("""
                SELECT trigger_name, status, triggering_event FROM user_triggers
                WHERE trigger_name LIKE 'TRG_%'
            """, conn), use_container_width=True)
        if c3.button("🚫 View Denied Attempts"):
            st.dataframe(pd.read_sql(
                "SELECT * FROM audit_log_phase6 WHERE result='DENIED' ORDER BY action_date DESC", conn),
                use_container_width=True)
    finally:
        conn.close()

# --- User Dashboard ---
else:
    st.title("👤 User Dashboard - Solar Micro-Grid")
    st.write(f"Welcome, {st.session_state.username}. Here are the available meters.")

    conn = get_db_connection()
    try:
        df_meters = pd.read_sql("""
            SELECT meter_id, meter_code
            FROM meter
            ORDER BY meter_code
        """, conn)

        meter_list = df_meters["METER_CODE"].tolist()
        selected_code = st.selectbox("Select a Meter (Meter Code)", meter_list)
        meter_id = df_meters.loc[df_meters["METER_CODE"] == selected_code, "METER_ID"].values[0]

        df_data = pd.read_sql("""
            SELECT m.meter_code, mr.energy_kwh, mr.balance_after_usd,
                   mr.soc_percent, mr.soh_percent, mr.battery_temp_c, mr.reading_time
            FROM meter_reading mr
            JOIN meter m ON mr.meter_id = m.meter_id
            WHERE mr.meter_id = :mid
            ORDER BY mr.reading_time DESC
            FETCH FIRST 10 ROWS ONLY
        """, conn, params={"mid": int(meter_id)})

        if not df_data.empty:
            st.dataframe(df_data, use_container_width=True)
        else:
            st.warning("No readings found for this meter.")

        st.markdown("### 💰 Request Top-up")
        amount = st.number_input("Top-up Amount (USD)", min_value=1.0, step=1.0)
        if st.button("Submit Top-up Request"):
            try:
                cur = conn.cursor()
                cur.execute("""
                    UPDATE meter_reading
                    SET balance_after_usd = balance_after_usd + :amt,
                        topup_amount_usd = :amt
                    WHERE reading_id = (
                        SELECT MAX(reading_id) FROM meter_reading WHERE meter_id = :mid
                    )
                """, {"amt": amount, "mid": int(meter_id)})
                conn.commit()
                st.success(f"✅ Top-up of ${amount} added to Meter {selected_code}!")
            except Exception as e:
                if "ORA-20002" in str(e):
                    st.warning("🚫 You cannot submit a Top-up today. The system is locked on weekends and public holidays. Please try again on a working day (Monday–Friday).")
                else:
                    st.error(f"❌ An error occurred: {e}")
    finally:
        conn.close()