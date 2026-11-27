# Financial Customer Complaints & Response Analytics

1. Project Overview
This project analyzes financial customer complaints to understand complaint volumes, financial products, common issues, company-wise and state-wise patterns, and company response performance.
The project uses Excel for data preparation, MySQL for data analysis, and Power BI for interactive reporting. The dashboard is also exported as a PDF so it can be viewed without opening Power BI Desktop.

2. Project Objectives
- Understand how many customer complaints were received.
- Identify financial products with the highest complaint volumes.
- Find the most frequently reported complaint issues.
- Compare complaint volumes across financial companies and states.
- Monitor open and closed complaints.
- Measure timely response percentage and average response time.

3. Tools and Technologies
- Microsoft Excel — data cleaning and preparation
- MySQL — SQL queries and business analysis
- Power BI Desktop — dashboard development and visual analysis
- CSV — raw and cleaned datasets
- GitHub — project storage and documentation

4. Dataset Information
The project contains a raw dataset and a cleaned dataset.
Dataset	Records	Columns	Description
Raw dataset	5,000	14	Original complaint records
Cleaned dataset	4,975	14	Dataset after removing 25 duplicate complaint IDs


Date range: October 1, 2025 to October 15, 2026.
Main columns
- complaint_id
- date_received
- financial_product
- issue_category
- issue_detail
- company_name
- state
- submission_channel
- response_due_date
- date_company_responded
- response_status
- company_response
- timely_response
- short_complaint_summary
The date_company_responded field is blank for open complaints that have not yet received a recorded company response. These blanks should not automatically be treated as data errors.

5. Data Cleaning and Preparation
The data preparation work included:
- Checking complaint IDs for duplicate records.
- Removing 25 duplicate complaint IDs from the raw dataset.
- Retaining 4,975 unique complaint records in the cleaned dataset.
- Checking the dataset fields and missing values.
- Preparing the cleaned CSV for SQL analysis and Power BI reporting.

6. SQL Analysis
The SQL script is written for MySQL and uses a table named complaints.

The script covers these 13 analysis questions:
1. Check duplicate complaint IDs.
2. Check missing company names.
3. Calculate the total number of complaints.
4. Analyze monthly complaint trends.
5. Count complaints by financial product.
6. Identify the most frequently reported issues.
7. Find companies with the highest complaint volumes.
8. Analyze complaints by state.
9. Calculate the timely response percentage.
10. Calculate average response time in days.
11. Compare open and closed complaints.
12. Analyze complaints by submission channel.
13. Calculate average response time by company.

7. Power BI Dashboard
The Power BI report contains three pages of analysis.

Page 1 — Overview
- KPI cards for total complaints, open complaints, closed complaints, timely response rate, and average response time.
- Complaints by financial product.
- Open versus closed complaint distribution.
- Filters for state, company name, financial product, and response status.

Page 2 — Product and Issue Analysis
- Complaints by financial product.
- Complaints by timely response status.
- Complaints by issue category.

Page 3 — Company and State Analysis
- Company-wise complaint volumes.
- State-wise complaint distribution on a map.

8. Key Dashboard Metrics
The dashboard displays the following summary figures from the cleaned dataset:
KPI	Result

Total complaints	4,975
Open complaints	310
Closed complaints	4,665
Timely response rate	Approximately 90%
Average response time	Approximately 9 days
The cleaned dataset contains 4,202 Yes, 463 No, and 310 Pending timely-response records. Excluding Pending, the timely response rate is approximately 90.01%.
The average response time is approximately 8.76 days for complaints with a recorded company response; the dashboard displays this rounded to 9 days.


9. Repository Folder Structure

financial-customer-complaints-analytics/
│
├── README.md
│
├── data/
│   ├── complaints_raw.csv
│   └── complaints_cleaned.csv
│
├── sql/
│   └── financial_customer_complaints_analysis.sql
│
├── reports/
│   └── financial_customer_complaints_dashboard.pdf
│
├── powerbi/
│   └── financial_customer_complaints_dashboard.pbix
│
└── dashboard/
    ├── dashboard_overview.png
    ├── product_response_analysis.png
    └── company_state_analysis.png



10. How to View the Project
- Open the PDF in reports/ to view the three-page dashboard without Power BI.
- Open the PBIX file in Power BI Desktop to explore the report, visuals, filters, and data model. The PBIX file must be uploaded separately.
- Review the SQL script in sql/ to see the MySQL analysis queries.
- Review the CSV files in data/ to compare the raw and cleaned datasets.
  
11. Conclusion
This project demonstrates a practical data analytics workflow: data cleaning in Excel, querying and analysis in MySQL, dashboard development in Power BI, and project documentation using GitHub. It provides an overview of complaint volumes, commonly reported issues, financial products, company and state patterns, and response performance.

 12. Skills Demonstrated
Excel | SQL | MySQL | Power BI | Data Cleaning | Data Analysis | Data Visualization | Dashboard Development | GitHub
