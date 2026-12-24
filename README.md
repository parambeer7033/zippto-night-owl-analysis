
# Zippto Night Owl – Late-Night Delivery Profitability Analysis

## Project Overview

Zippto is a 10-minute grocery delivery platform that launched midnight-to-4 AM delivery across four cities.

This project analyzes whether late-night orders generate sustainable profits or losses and evaluates the impact of a free-delivery experiment.

## Business Problem

The CFO believes late-night operations are burning cash, while the Growth team believes they help build customer habits.

The objective is to use data to evaluate demand, customer behavior, operating costs, profitability and experiment performance.

## Analysis Period

September 28, 2026 – November 23, 2026

## Tools & Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SciPy
- Streamlit
- Plotly
- Jupyter Notebook

## Project Structure

```text
data analytics/
│
├── dashboard/
│   └── app.py
│
├── data/
│   ├── orders.csv
│   ├── customers.csv
│   ├── stores.csv
│   ├── riders.csv
│   ├── experiment_assignment.csv
│   ├── cost_sheet.json
│   ├── cost_rider_by_hour.csv
│   └── dashboard_data.csv
│
├── documentation/
│   ├── README.md
│   └── questions.md
│
├── notebooks/
│   └── 01_data_cleaning.ipynb
│
├── reports/
│   ├── cfo_decision_memo.md
│   └── ai_judgment.md
│
└── README.md
```

## Key Business Findings

- Cleaned delivered orders across the full dataset: 316,981.
- Delivered orders since launch: 173,726.
- Night share of delivered orders: 16.89%.
- Day AOV: ₹575.30.
- Night AOV: ₹475.08.
- Day contribution margin per order: ₹97.17.
- Night contribution margin per order: -₹22.78 after fixed night store costs.
- Night repeat customer rate: 85.72%.
- Free-delivery experiment observed night order frequency lift: 14.85%, not statistically significant.

## Dashboard

An interactive Streamlit dashboard provides:

- City filter
- Hour Band filter
- Week filter
- Experiment Group filter
- Key Performance Indicators
- City-wise GMV analysis
- Night vs Day comparison
- Weekly order trends
- Order-level details

## How to Run the Dashboard

Install the required libraries:

```bash
pip install pandas numpy matplotlib seaborn scipy streamlit plotly
```

Run the dashboard from the project root folder:

```bash
streamlit run dashboard/app.py
```

## Final Business Recommendation

The current late-night delivery model is not profitable after allocating fixed night store costs.

Zippto should optimize night operations, avoid blanket free delivery and run targeted experiments before scaling the model.

## Project Deliverables

- Data cleaning and analysis notebook
- Interactive Streamlit dashboard
- CFO decision memo
- AI judgment documentation
- Business findings and experiment analysis
