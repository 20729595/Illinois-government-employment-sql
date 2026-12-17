CREATE TABLE Government_Employment (
    employment_id INT PRIMARY KEY,
    state_name VARCHAR(50),
    government_type VARCHAR(50),
    year INT,
    employment INT,
    establishments INT,
    total_annual_wages BIGINT,
    avg_annual_pay INT
);

INSERT INTO Government_Employment
(employment_id, state_name, government_type,
 year, employment, establishments,
 total_annual_wages, avg_annual_pay)
VALUES
(1, 'Illinois', 'Federal', 2025,
 79743, 2152, 7960678108, 99829),

(2, 'Illinois', 'State', 2025,
 128945, 205, 11449534391, 88794),

(3, 'Illinois', 'Local', 2025,
 613868, 6319, 40704489945, 66308);

SELECT * FROM Government_Employment;

-- Question 1: Total government employment

SELECT SUM(employment) AS total_employment
FROM Government_Employment;
-- Question 1: Total government employment

-- Question 2: Rank government employment

SELECT government_type, employment
FROM Government_Employment
ORDER BY employment DESC;
-- Question 3: Rank average annual pay

SELECT government_type, avg_annual_pay
FROM Government_Employment
ORDER BY avg_annual_pay DESC;-- Question 4: Total annual government wages

SELECT SUM(total_annual_wages) AS total_wages
FROM Government_Employment;
-- Question 5: Employment percentage

SELECT government_type,
       employment,
       ROUND(employment * 100.0 /
       (SELECT SUM(employment)
        FROM Government_Employment), 2)
       AS employment_percentage
FROM Government_Employment
ORDER BY employment_percentage DESC;
-- Question 6: Total government establishments

SELECT SUM(establishments) AS total_establishments
FROM Government_Employment;
-- Question 7: Overall average annual pay

SELECT CAST(
    SUM(total_annual_wages) * 1.0 /
    SUM(employment) AS DECIMAL(12,2)
) AS overall_average_pay
FROM Government_Employment;
-- Question 8: Employment classification

SELECT government_type,
       employment,
       CASE
           WHEN employment >= 500000 THEN 'High'
           WHEN employment >= 100000 THEN 'Medium'
           ELSE 'Low'
       END AS employment_level
FROM Government_Employment
ORDER BY employment DESC;
-- Insert 2024 government employment data

INSERT INTO Government_Employment
(employment_id, state_name, government_type,
 year, employment, establishments,
 total_annual_wages, avg_annual_pay)
VALUES
(4, 'Illinois', 'Federal', 2024,
 82325, 2178, 7942457138, 96477),

(5, 'Illinois', 'State', 2024,
 125117, 201, 10746762124, 85894),

(6, 'Illinois', 'Local', 2024,
 599688, 6380, 38457902504, 64130);

SELECT * FROM Government_Employment
ORDER BY year DESC, employment DESC;

-- Insert 2023 government employment data

INSERT INTO Government_Employment
(employment_id, state_name, government_type,
year, employment, establishments,
total_annual_wages, avg_annual_pay)
VALUES
(7, 'Illinois', 'Federal', 2023,
80458, 2148, 7529673122, 93585),

(8, 'Illinois', 'State', 2023,
116639, 200, 9438851685, 80924),

(9, 'Illinois', 'Local', 2023,
581319, 6370, 35922994014, 61796);

-- Display all government employment records

SELECT * FROM Government_Employment
ORDER BY year DESC, employment DESC;

-- Question 9: Total government employment by year

SELECT year,
       SUM(employment) AS total_employment
FROM Government_Employment
GROUP BY year
ORDER BY year;

-- Question 10: Total annual wages by year

SELECT year,
       SUM(total_annual_wages) AS total_wages
FROM Government_Employment
GROUP BY year
ORDER BY year;

-- Question 11: Overall average annual pay by year

SELECT year,
       CAST(
           SUM(total_annual_wages) * 1.0 /
           SUM(employment) AS DECIMAL(12,2)
       ) AS average_annual_pay
FROM Government_Employment
GROUP BY year
ORDER BY year;


-- Question 12: Year-over-year employment growth

SELECT year,
       SUM(employment) AS total_employment,
       LAG(SUM(employment)) OVER (ORDER BY year)
       AS previous_year_employment,

       SUM(employment) -
       LAG(SUM(employment)) OVER (ORDER BY year)
       AS employment_growth

FROM Government_Employment
GROUP BY year
ORDER BY year;

-- Question 13: Year-over-year growth percentage

SELECT year,
       SUM(employment) AS total_employment,

       CAST(
           (SUM(employment) -
           LAG(SUM(employment)) OVER (ORDER BY year))
           * 100.0 /
           LAG(SUM(employment)) OVER (ORDER BY year)
           AS DECIMAL(10,2)
       ) AS growth_percentage

FROM Government_Employment
GROUP BY year
ORDER BY year;

-- Create government type details table

CREATE TABLE Government_Details (
    government_type VARCHAR(50) PRIMARY KEY,
    description VARCHAR(150)
);

INSERT INTO Government_Details
(government_type, description)
VALUES
('Federal', 'United States federal government'),
('State', 'Illinois state government'),
('Local', 'County, municipal and other local governments');

SELECT * FROM Government_Details;
-- Question 14: Join government employment and details

SELECT
    e.year,
    e.government_type,
    d.description,
    e.employment,
    e.avg_annual_pay
FROM Government_Employment AS e
INNER JOIN Government_Details AS d
ON e.government_type = d.government_type
ORDER BY e.year DESC, e.employment DESC;

-- Question 15: Rank government employment by year

SELECT year,
       government_type,
       employment,
       RANK() OVER (
           PARTITION BY year
           ORDER BY employment DESC
       ) AS employment_rank
FROM Government_Employment
ORDER BY year DESC, employment_rank;

-- Question 16: Employment growth by government type

SELECT government_type,
       year,
       employment,
       employment - LAG(employment) OVER (
           PARTITION BY government_type
           ORDER BY year
       ) AS employment_change
FROM Government_Employment
ORDER BY government_type, year;

-- Question 17: Highest-paying government type

WITH Pay_Ranking AS (
    SELECT year,
           government_type,
           avg_annual_pay,
           RANK() OVER (
               PARTITION BY year
               ORDER BY avg_annual_pay DESC
           ) AS pay_rank
    FROM Government_Employment
)

SELECT year,
       government_type,
       avg_annual_pay
FROM Pay_Ranking
WHERE pay_rank = 1
ORDER BY year;

/*
PROJECT TITLE:
Illinois Government Employment Analysis (2023-2025)

PROJECT OBJECTIVE:
Analyze Illinois federal, state, and local government
employment, wages, and annual pay using SQL.

DATA SOURCE:
U.S. Bureau of Labor Statistics (BLS)
Quarterly Census of Employment and Wages (QCEW)

TOOLS USED:
Microsoft Excel
Microsoft SQL Server
OneCompiler

KEY FINDINGS:

1. Total government employment increased from
   778,416 in 2023 to 822,556 in 2025.

2. Government employment increased by 5.67%
   between 2023 and 2025.

3. Local government had the highest employment
   in all three years.

4. Federal government had the highest average
   annual pay in all three years.

5. Total annual government wages reached
   approximately $60.11 billion in 2025.

6. Overall average annual pay increased from
   $67,947.63 in 2023 to $73,082.81 in 2025.

7. Annual employment growth slowed from
   3.69% in 2024 to 1.91% in 2025.

8. Federal employment decreased by 2,582
   between 2024 and 2025.

CONCLUSION:
This project demonstrates how SQL can be used
to analyze government employment, compare wages,
identify economic trends, and support data-driven
decision-making.

SCOPE:
Illinois statewide annual employment totals
for three government ownership categories
from 2023 to 2025.
*/
