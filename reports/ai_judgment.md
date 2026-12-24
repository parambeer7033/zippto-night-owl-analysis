
# AI Judgment – Zippto Night Owl Project

## 1. Where AI Helped

AI was used to support the following project activities:

- Understanding the business problem and breaking it into analytical steps.
- Assisting with Python code for data cleaning and analysis.
- Identifying duplicate records and standardizing city names.
- Supporting timestamp conversion and day/night classification.
- Calculating business metrics such as AOV, on-time delivery, contribution margin and repeat rate.
- Supporting experiment analysis, including conversion lift and statistical significance.
- Building the Streamlit dashboard and visualizations.
- Drafting the CFO decision memo.

## 2. How AI Outputs Were Verified

AI-generated code and analytical outputs were not accepted without checking.

The following validation methods were used:

- Compared row counts before and after data cleaning.
- Checked duplicate Order IDs after deduplication.
- Verified city standardization and timestamp conversion.
- Reconciled dashboard KPI values with notebook calculations.
- Checked that dashboard filters updated the displayed data.
- Exported Order Details and checked the selected city and hour-band filters.
- Reviewed experiment calculations and statistical test results.

## 3. One Mistake Identified During the Project

During dashboard development, the initial Plotly chart did not render as expected.

The chart implementation was reviewed and replaced with Streamlit's native chart functionality. The dashboard was then checked again in the browser.

## 4. Human Judgment and Limitations

AI supported the technical workflow, but business conclusions were reviewed against the calculated results.

One important limitation is that refund-related costs are not fully incorporated into the current contribution-margin calculation. This should be considered when interpreting profitability.

The final business recommendation was based on the project's calculated metrics, experiment results and identified limitations.

## 5. Final Reflection

AI helped accelerate coding, analysis and documentation. Human verification remained necessary to check calculations, identify limitations and make the final business decision.
