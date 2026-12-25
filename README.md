## LendingClub Credit Risk Analysis & Economic Stress Testing

Project Overview

This project analyses LendingClub loan data to evaluate credit risk across different loan grades and understand how an economic downturn could affect a lending portfolio.

Using SQL and Power BI, the project examines Probability of Default (PD), Loss Given Default (LGD), Exposure at Default (EAD), and Expected Credit Loss (ECL).

An economic stress scenario was also applied to compare historical credit risk against a stressed environment.

## Why Are We Doing This?

The objective is to understand the credit risk profile of a loan portfolio, identify higher-risk loan grades, and estimate how potential economic deterioration could increase expected credit losses.

The analysis aims to understand which loan grades have the highest probability of default, how credit risk varies across grades, how an economic downturn could affect expected credit losses, and which grades contribute most to additional expected losses.

## Dataset: Where Is the Information From and Why Was It Chosen?
**Dataset source:** [LendingClub Accepted Loans Dataset – Kaggle](https://www.kaggle.com/datasets/wordsforthewise/lending-club)

**Source:** LendingClub Accepted Loan Dataset (2007–2018 Q4).

The dataset contains historical loan information, including loan grades, loan amounts, borrower credit information, loan status and repayment-related variables.

LendingClub was chosen because it provides a large historical lending dataset with sufficient information to examine borrower behaviour, loan performance and credit risk.

The original dataset was processed and prepared before being imported into PostgreSQL for analysis. The final analysis covers 1,345,350 loans.

## Tools and Technologies Used

**PostgreSQL:** Used for database management, querying, aggregation and credit risk calculations.

**SQL:** Used for data analysis, filtering, grouping, subqueries and calculated financial metrics.

**Power BI:** Used to create the dashboard and visualise historical and stressed credit risk.

**CSV:** Used to transfer the final SQL analysis results into Power BI.

## SQL Analysis: Everything We Did

The SQL stage involved examining the loan dataset, understanding its structure and identifying the variables required for credit risk analysis.

We first analysed loan statuses to distinguish successful repayments from unsuccessful loan outcomes. Defaulted and charged-off loans were used to examine loan failure patterns.

We then calculated loan failure rates and analysed default behaviour across different FICO score ranges. The analysis was extended to LendingClub loan grades A through G to understand how borrower risk varied across the portfolio.

### Historical Credit Risk Calculations

**Probability of Default (PD)**

PD = Defaulted Loans / Total Loans × 100

PD was calculated to estimate the proportion of loans that defaulted within each loan grade.

**Loss Given Default (LGD)**

LGD = 1 − Recovery Rate

LGD was used to estimate the proportion of exposure that was not recovered after default.

**Exposure at Default (EAD)**

EAD represents the outstanding exposure associated with loans at the point of default. It was estimated using the loan exposure information available in the dataset.

**Expected Credit Loss (ECL)**

ECL = PD × LGD × EAD

The PD and LGD percentages were converted into decimal values before calculating ECL.

### Advanced SQL Work

The analysis used filtering, conditional aggregation, GROUP BY and ORDER BY to organise and compare loan performance.

CASE statements were used to classify and calculate conditional values. Subqueries and intermediate calculations helped structure more complex calculations.

We eventually consolidated the historical and stressed risk calculations into a Master Risk Summary query, producing a single result for each loan grade from A to G.

### Economic Stress Testing

An illustrative economic stress scenario was applied to understand how credit losses could change under adverse economic conditions.

The scenario involved a 20% relative increase in PD, a 5 percentage-point increase in LGD and a 5% increase in EAD.

The stressed values were compared against historical estimates to calculate additional expected credit losses.

These are analytical assumptions created for this project and are not calibrated forecasts of an actual economic downturn.

## Power BI: Everything We Did
![LendingClub Credit Risk Dashboard](dassh%20ss.jfif)

The final Master Risk Summary generated through SQL was exported as a CSV file and imported into Power BI.

The dashboard was designed to present the portfolio's overall credit risk and compare historical performance against the illustrative stressed scenario.

Four KPI cards were created to display the total number of loans analysed, historical ECL, stressed ECL and additional ECL.

Four charts were created to visualise historical Probability of Default by loan grade, historical versus stressed Probability of Default, historical versus stressed Expected Credit Loss by loan grade, and the contribution of each loan grade to additional Expected Credit Loss.

The dashboard was formatted to make the financial results easier to interpret and compare.

## Key Findings and Results

The historical Expected Credit Loss was approximately **$3.73 billion**, while the stressed Expected Credit Loss increased to approximately **$4.96 billion**.

This represents an increase of approximately **32.8%**, equivalent to approximately **$1.23 billion in additional expected credit losses**.

Loan Grade C contributed the largest share of additional ECL at 30.11%, followed by Grade D at 23.00%. Grade G recorded the highest historical Probability of Default at 49.93%.

Stressed Probability of Default was higher than historical Probability of Default across every loan grade.

These findings demonstrate how portfolio risk varies across loan grades and how economic stress assumptions can affect expected credit losses.

## Skills and Understanding Gained

### SQL Skills

This project strengthened my understanding of SQL filtering, aggregation, conditional calculations, GROUP BY, ORDER BY, CASE statements and subqueries. It also helped me understand how to structure complex calculations and consolidate multiple analytical results into a single query.

### Power BI Skills

I gained practical experience importing structured datasets, working with financial metrics, creating KPI cards, building comparative charts and designing a dashboard that communicates analytical findings.

### Financial Understanding

The project helped me understand the relationship between PD, LGD, EAD and ECL. I also gained a better understanding of credit risk assessment, loan grade comparisons, recovery rates and the effect of economic stress on lending portfolios.

### Analytical Thinking

One of the most important outcomes was learning how to interpret results rather than simply calculate them. I learned that a single metric, such as recovery rate, does not independently determine the overall risk of a loan portfolio.

## Problems Faced During the Project

One of the initial challenges was working with a large historical dataset. Processing and preparing the data required additional effort before it could be imported into PostgreSQL.

Another challenge was understanding the relationship between the different credit risk metrics. Calculating PD, LGD, EAD and ECL required understanding what each metric represented and how they worked together.

Developing the consolidated Master Risk Summary query was another difficult stage because multiple calculations had to be combined and organised by loan grade.

During the Power BI stage, challenges included importing the final dataset, formatting large financial values, configuring visualisations and arranging the dashboard to communicate the results clearly.

These challenges helped develop a better understanding of database workflows, financial calculations, data visualisation and problem-solving.

## Project Limitations

The economic stress scenario uses simplified assumptions and does not represent a fully calibrated regulatory IFRS 9 expected credit loss model.

The analysis does not incorporate a complete lifetime probability-of-default model, discounting or multiple probability-weighted macroeconomic scenarios.

Additionally, historical LendingClub data may not represent the current lending environment. The results should therefore be interpreted as an educational analytical exercise rather than a forecast of actual future credit losses.

## Project Files

| Folder | Contents |
|---|---|
| SQL | Master Risk Summary SQL query |
| PowerBI | Power BI dashboard file |
| Report | Detailed project report |
| Dashboard-Screenshots | Dashboard screenshots |

## Conclusion

This project demonstrates the application of SQL and Power BI to a financial risk analysis problem.

By combining historical loan performance analysis with an illustrative economic stress scenario, the project provides insights into portfolio risk, expected credit losses and the distribution of additional losses across loan grades.

**Developed as a Finance and Data Analytics portfolio project.**
