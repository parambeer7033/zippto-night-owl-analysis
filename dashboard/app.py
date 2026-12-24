from pathlib import Path

import pandas as pd
import streamlit as st

# --------------------------------
# 1. PAGE CONFIGURATION
# --------------------------------

st.set_page_config(
    page_title="Zippto Night Owl Dashboard",
    page_icon="🌙",
    layout="wide"
)

# --------------------------------
# 2. LOAD DATA
# --------------------------------

DATA_PATH = (
    Path(__file__).resolve().parents[1]
    / "data"
    / "dashboard_data.csv"
)

@st.cache_data
def load_data():
    data = pd.read_csv(DATA_PATH)

    data["order_date"] = pd.to_datetime(data["order_date"])
    data["created_at_ist"] = pd.to_datetime(data["created_at_ist"])

    data["experiment_group"] = (
        data["experiment_group"].fillna("Not Assigned")
    )

    return data


df = load_data()

# --------------------------------
# 3. DASHBOARD HEADER
# --------------------------------

st.title("🌙 Zippto Night Owl Dashboard")

st.caption(
    "Late-night delivery performance and business analysis"
)

st.divider()

# --------------------------------
# 4. DASHBOARD FILTERS
# --------------------------------

st.subheader("Dashboard Filters")

col1, col2, col3, col4 = st.columns(4)

with col1:
    city_options = ["All"] + sorted(df["city"].dropna().unique().tolist())
    selected_city = st.selectbox("Select City", city_options)

with col2:
    hour_options = ["All"] + sorted(df["hour_band"].dropna().unique().tolist())
    selected_hour = st.selectbox("Select Hour Band", hour_options)

with col3:
    week_options = ["All"] + sorted(df["order_week"].dropna().unique().tolist())
    selected_week = st.selectbox("Select Week", week_options)

with col4:
    group_options = ["All"] + sorted(
        df["experiment_group"].dropna().unique().tolist()
    )
    selected_group = st.selectbox("Experiment Group", group_options)

filtered_df = df.copy()

if selected_city != "All":
    filtered_df = filtered_df[filtered_df["city"] == selected_city]

if selected_hour != "All":
    filtered_df = filtered_df[filtered_df["hour_band"] == selected_hour]

if selected_week != "All":
    filtered_df = filtered_df[filtered_df["order_week"] == selected_week]

if selected_group != "All":
    filtered_df = filtered_df[
        filtered_df["experiment_group"] == selected_group
    ]

st.divider()

# --------------------------------
# 5. KEY PERFORMANCE INDICATORS
# --------------------------------

st.subheader("Key Performance Indicators")

total_orders = len(filtered_df)

total_gmv = filtered_df["gmv"].sum()

aov = filtered_df["gmv"].mean() if total_orders else 0

on_time_rate = (
    filtered_df["is_on_time"].mean() * 100
    if total_orders else 0
)

contribution_per_order = (
    filtered_df["contribution_before_store_cost"].mean()
    if total_orders else 0
)

customer_orders = filtered_df.groupby("customer_id").size()

repeat_rate = (
    (customer_orders > 1).sum() / len(customer_orders) * 100
    if len(customer_orders) else 0
)

k1, k2, k3 = st.columns(3)
k4, k5, k6 = st.columns(3)

k1.metric("Delivered Orders", f"{total_orders:,}")
k2.metric("GMV", f"₹{total_gmv:,.0f}")
k3.metric("Average Order Value", f"₹{aov:,.2f}")

k4.metric("On-Time Delivery", f"{on_time_rate:.2f}%")
k5.metric("Contribution / Order", f"₹{contribution_per_order:,.2f}")
k6.metric("Repeat Customer Rate", f"{repeat_rate:.2f}%")

st.caption(
    "Note: Contribution per order shown here is before fixed night store costs."
)

st.divider()

# --------------------------------
# 6. CITY-WISE GMV ANALYSIS
# --------------------------------

st.subheader("City-wise GMV Analysis")

city_gmv = (
    filtered_df.groupby("city", as_index=False)["gmv"]
    .sum()
    .sort_values("gmv", ascending=False)
)

if not city_gmv.empty:

    st.bar_chart(
        city_gmv.set_index("city")["gmv"],
        x_label="City",
        y_label="GMV (₹)"
    )

    st.dataframe(
        city_gmv,
        use_container_width=True,
        hide_index=True
    )

else:
    st.info("No city data available for the selected filters.")

st.divider()

# --------------------------------
# 7. NIGHT VS DAY ANALYSIS
# --------------------------------

st.subheader("Night vs Day Performance")

hour_summary = (
    filtered_df.groupby("hour_band")
    .agg(
        Orders=("order_id", "count"),
        GMV=("gmv", "sum"),
        Average_Order_Value=("gmv", "mean"),
        Contribution_Per_Order=("contribution_before_store_cost", "mean")
    )
    .reset_index()
)

st.dataframe(
    hour_summary,
    use_container_width=True,
    hide_index=True
)

st.bar_chart(
    hour_summary.set_index("hour_band")["Orders"],
    x_label="Hour Band",
    y_label="Delivered Orders"
)

st.divider()

# --------------------------------
# 8. WEEKLY ORDER TREND
# --------------------------------

st.subheader("Weekly Order Trend")

weekly_orders = (
    filtered_df.groupby("order_week")
    .size()
    .reset_index(name="Orders")
    .sort_values("order_week")
)

st.line_chart(
    weekly_orders.set_index("order_week")["Orders"],
    x_label="Week",
    y_label="Delivered Orders"
)

st.divider()

# --------------------------------
# 9. ORDER DETAILS
# --------------------------------

st.subheader("Order Details")

st.dataframe(
    filtered_df[
        [
            "order_id",
            "customer_id",
            "city",
            "order_date",
            "hour_band",
            "gmv",
            "experiment_group",
            "is_on_time"
        ]
    ],
    use_container_width=True,
    hide_index=True
)


