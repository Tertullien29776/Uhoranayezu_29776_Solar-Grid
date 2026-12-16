import streamlit as st
import oracledb
import pandas as pd

st.set_page_config(page_title="Solar Micro-Grid System", page_icon="☀️", layout="wide")

# --- CUSTOM CSS (DEEP TEAL) ---
st.markdown("""
<style>
    .stApp {
        background: linear-gradient(135deg, #042f2e 0%, #115e59 50%, #0f766e 100%);
    }
    h1 {
        color: #ccfbf1;
        font-family: 'Segoe UI', sans-serif;
        font-weight: 800;
        letter-spacing: 0.5px;
        text-shadow: 0 2px 4px rgba(0,0,0,0.3);
    }
    h3 {
        color: #5eead4;
        border-bottom: 3px solid #14b8a6;
        padding-bottom: 0.4rem;
        font-weight: 700;
    }
    p, .stMarkdown, .stCaption { color: #ccfbf1 !important; }
    [data-testid="stMetricValue"] {
        color: #5eead4;
        font-size: 2.8rem;
        font-weight: 900;
        text-shadow: 0 2px 6px rgba(0,0,0,0.4);
    }
    [data-testid="stMetricLabel"] {
        color: #99f6e4;
        font-size: 1.05rem;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }
    .stButton > button {
        background: linear-gradient(90deg, #0f766e, #14b8a6);
        color: #042f2e;
        border-radius: 10px;
        border: 2px solid #5eead4;
        padding: 0.6rem 1.2rem;
        font-weight: 800;
        font-size: 0.95rem;
        transition: 0.3s;
        box-shadow: 0 3px 10px rgba(20, 184, 166, 0.35);
    }
    .stButton > button:hover {
        background: linear-gradient(90deg, #14b8a6, #5eead4);
        transform: translateY(-2px);
        box-shadow: 0 6px 16px rgba(94, 234, 212, 0.5);
        color: #042f2e;
    }
    [data-testid="stDataFrame"] {
        border-radius: 12px;
        border: 2px solid #14b8a6;
        box-shadow: 0 4px 14px rgba(0,0,0,0.35);
        overflow: hidden;
        background: #134e4a;
    }
    [data-testid="stDataFrame"] * { color: #ccfbf1 !important; }
    [data-testid="stSidebar"] {
        background: linear-gradient(180deg, #042f2e 0%, #115e59 100%);
        border-right: 2px solid #14b8a6;
    }
    [data-testid="stSidebar"] * { color: #ccfbf1 !important; }
    [data-testid="stSidebar"] .stButton > button {
        background: linear-gradient(90deg, #14b8a6, #5eead4);
        color: #042f2e !important;
        width: 100%;
        font-weight: 800;
    }
    .stTabs [data-baseweb="tab-list"] { gap: 8px; }
    .stTabs [data-baseweb="tab"] {
        background: #134e4a;
        border-radius: 8px;
        padding: 0.4rem 1rem;
        font-weight: 700;
        color: #99f6e4;
        border: 1px solid #14b8a6;
    }
    .stTabs [aria-selected="true"] {
        background: #14b8a6 !important;
        color: #042f2e !important;
        border: 1px solid #5eead4 !important;
    }
    input, textarea {
        border-radius: 8px !important;
        border: 1px solid #5eead4 !important;
        background: #134e4a !important;
        color: #ccfbf1 !important;
    }
    [data-testid="stSelectbox"] * { color: #ccfbf1 !important; }
</style>
""", unsafe_allow_html=True)

# --- ALERT FUNCTION (custom, visible colors) ---
def alert(msg, kind="success"):
    colors = {
        "success": ("#0f766e", "#5eead4", "✅"),
        "error":   ("#991b1b", "#f87171", "❌"),
        "warning": ("#fbbf24", "#f59e0b", "⚠️"),
        "info":    ("#134e4a", "#14b8a6", "ℹ️")
    }
    bg, border, icon = colors.get(kind, ("#0f766e", "#5eead4", "ℹ️"))
    text_color = "#000000" if kind == "warning" else "#ffffff"
    st.markdown(f"""
    <div style="background:{bg}; color:{text_color}; padding:12px; border-radius:8px;
                border-left:6px solid {border}; font-weight:600; margin:8px 0;
                box-shadow: 0 3px 10px rgba(0,0,0,0.3);">
    {icon} {msg}
    </div>
    """, unsafe_allow_html=True)

# --- Database connection ---
def get_db_connection():
    return oracledb.connect(
        user="tertullien_admin",
        password="tertullien",
        dsn="localhost:1521/group_i_29776_tertullien_solar_db"
    )

# --- Session state ---
if "logged_in" not in st.session_state:
    st.session_state.logged_in = False
if "role" not in st.session_state:
    st.session_state.role = None
if "username" not in st.session_state:
    st.session_state.username = None

# --- Login / Signup Page ---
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
                    alert(f"Welcome {username} ({row[0]})!", "success")
                    st.rerun()
                else:
                    alert("Invalid username or password", "error")
            except Exception as e:
                alert(f"DB Error: {e}", "error")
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
                alert("Account created! You can now login.", "success")
            except Exception as e:
                alert(f"Error: {e}", "error")
            finally:
                if 'conn' in locals(): conn.close()
    st.stop()

# --- Sidebar after login ---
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
        c1, c2, c3, c4 = st.columns(4)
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
        if c4.button("💰 View Top-up Requests"):
            df_requests = pd.read_sql(
                "SELECT request_id, username, meter_code, amount_usd, request_time, status FROM topup_requests ORDER BY request_time DESC FETCH FIRST 20 ROWS ONLY", conn)
            st.dataframe(df_requests, use_container_width=True)

            if not df_requests.empty:
                pending = df_requests[df_requests["STATUS"] == "PENDING"]
                if not pending.empty:
                    st.markdown("### ✅ Approve / Reject Top-up Requests")
                    for _, row in pending.iterrows():
                        col_a, col_b, col_c = st.columns([3, 1, 1])
                        col_a.write(f"**Request #{row['REQUEST_ID']}** — {row['USERNAME']} | {row['METER_CODE']} | ${row['AMOUNT_USD']}")
                        if col_b.button(f"✅ Approve #{row['REQUEST_ID']}", key=f"approve_{row['REQUEST_ID']}"):
                            cur = conn.cursor()
                            cur.execute("""
                                UPDATE meter_reading
                                SET balance_after_usd = balance_after_usd + :amt,
                                    topup_amount_usd = :amt
                                WHERE reading_id = (
                                    SELECT MAX(mr.reading_id)
                                    FROM meter_reading mr
                                    JOIN meter m ON mr.meter_id = m.meter_id
                                    WHERE m.meter_code = :mc
                                )
                            """, {"amt": row['AMOUNT_USD'], "mc": row['METER_CODE']})
                            cur.execute("UPDATE topup_requests SET status='APPROVED' WHERE request_id=:rid", {"rid": row['REQUEST_ID']})
                            conn.commit()
                            alert(f"Request #{row['REQUEST_ID']} approved! Balance updated.", "success")
                            st.rerun()
                        if col_c.button(f"❌ Reject #{row['REQUEST_ID']}", key=f"reject_{row['REQUEST_ID']}"):
                            cur = conn.cursor()
                            cur.execute("UPDATE topup_requests SET status='REJECTED' WHERE request_id=:rid", {"rid": row['REQUEST_ID']})
                            conn.commit()
                            alert(f"Request #{row['REQUEST_ID']} rejected.", "warning")
                            st.rerun()
                else:
                    alert("No pending requests.", "info")
    finally:
        conn.close()

# --- Normal User Dashboard ---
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
            alert("No readings found for this meter.", "warning")

        st.markdown("### 💰 Request Top-up (Gusaba umurasire)")
        amount = st.number_input("Top-up Amount (USD)", min_value=1.0, step=1.0)
        if st.button("Submit Top-up Request"):
            cur = conn.cursor()
            cur.execute("""
                INSERT INTO topup_requests (username, meter_code, amount_usd, status)
                VALUES (:u, :mc, :amt, 'PENDING')
            """, {"u": st.session_state.username, "mc": selected_code, "amt": amount})
            cur.execute("""
                INSERT INTO user_login_audit (username, session_id, login_time, action_type, ip_address, hostname)
                VALUES (:u, 0, SYSTIMESTAMP, 'TOPUP_REQUEST', '127.0.0.1', 'Streamlit')
            """, {"u": st.session_state.username})
            conn.commit()
            alert(f"Top-up of ${amount} requested for Meter {selected_code}. Waiting for Admin approval.", "success")
    finally:
        conn.close()