
# Employee Productivity & Payroll Analytics (SQL)

## Project Overview
This project involves the design and implementation of a relational database system to streamline HR and Payroll operations. 
By analyzing employee performance, departmental structures, and salary history, this project provides data-driven insights to optimize workforce management and financial planning.

## Database Architecture
The system is built on a relational model consisting of five core tables:
* **Employees**: Stores demographic profiles, gender data, and historical joining dates.
* **Departments**: Defines organizational units across multiple locations (Karachi, Lahore, Islamabad).
* **Salaries**: Tracks comprehensive compensation records and effective date ranges.
* **Projects**: Monitors individual employee contribution percentages and project timelines.
* **Attendance**: Logs monthly presence and absence records to track reliability.

## Analytical Insights & Technical Implementation
I have developed advanced SQL queries to solve complex business problems, demonstrating proficiency in:

* **Strategic Payroll Analysis**: Identified the top 2 highest-earning employees within each department using `ROW_NUMBER()` and `PARTITION BY` logic.
* **Workforce Segmentation**: Implemented `CASE` statements to categorize staff into 'Senior' vs. 'Junior' status and segment salary brackets into 'High/Medium/Low' tiers.
* **Resource Management**: Utilized `LEFT JOIN` operations to pinpoint "bench strength"—identifying employees currently without active project assignments.
* **Performance Benchmarking**: Analyzed project contributions to highlight "Excellent" performers (over 80% contribution) versus those requiring support.
* **Financial Reporting**: Calculated departmental salary averages and filtered high-cost departments using `HAVING` and `GROUP BY` clauses.

## Technical Stack & Skills
* **Language**: SQL (PostgreSQL/MySQL Compatible)
* **Concepts**: Window Functions (Rank, Dense_Rank), Subqueries, Common Table Expressions (CTEs), Multi-table Joins, and Data Aggregation.
