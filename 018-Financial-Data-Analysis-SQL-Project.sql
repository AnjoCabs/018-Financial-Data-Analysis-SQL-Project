-- Disclaimer: This analysis is based on a hypothetical dataset and is conducted solely for SQL learning and
-- educational purposes. The results do not represent or reflect any real financial, business, or personal data.


USE finance_dataset;

CREATE TABLE personal_finance 
(
	`id` INT NOT NULL,
    `date` DATE NOT NULL,
    `salary` INT NOT NULL,
    `freelancing` INT NOT NULL,
    `mutual_funds` INT NOT NULL,
    `emergency_fund` INT NOT NULL,
    `fixed_deposit` INT NOT NULL,
    `liquid_cash` INT NOT NULL, 
    `house_rent` INT NOT NULL,
    `groceries_food` INT NOT NULL,
    `health` INT NOT NULL,
    `EMIs` INT NOT NULL, 
    `leisure` INT NOT NULL,
    `shopping` INT NOT NULL,
    `travel` INT NOT NULL,
    `other` INT NOT NULL,
    `savings` DECIMAL (8,2) NOT NULL,
    PRIMARY KEY (`id`)
);

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/billy/Desktop/DataSets/FinancialDataSet/Finance Dataset.csv'
INTO TABLE  personal_finance	
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES;


-- INCOME AND EXPENSES ANALYSIS
-- 1. What is the total monthly income (salary + freelancing + mutual_funds)?
    SELECT 
    MONTH(date) AS num_month,
    MONTHNAME(date) AS month_name,
    SUM(salary + freelancing + mutual_funds) AS total_income
FROM personal_finance
GROUP BY 
    MONTH(date),
    MONTHNAME(date)
ORDER BY
    num_month;

-- 2. What is the average salary over the entire dataset?
SELECT
	ROUND(AVG(salary),2) AS avg_salary
FROM personal_finance;

-- 3. Which source contributes the most to income: salary, freelancing, or mutual funds?
SELECT 
	SUM(salary) AS total_salary,
    SUM(freelancing) AS total_freelancing,
    SUM(mutual_funds) AS total_mf
FROM personal_finance;

-- 4. How much of the income goes into savings on average?
SELECT 
    MONTH(date) AS num_month,
    MONTHNAME(date) AS month_name,
    AVG((salary + freelancing + mutual_funds) * savings) AS avg_savings
FROM personal_finance
GROUP BY 
    MONTH(date),
    MONTHNAME(date)
ORDER BY 
    num_month;

-- 5. What is the highest freelancing income recorded in a single month?
SELECT 
	MAX(freelancing) AS highest_freelancingIncome
FROM personal_finance;

-- 🏠 Expense Breakdown
-- 6. What is the total spend on groceries and food across all records?
SELECT 
	SUM(groceries_food) AS total_groceriesFood
FROM personal_finance;

-- 7. Which expense category (rent, groceries, health, EMIs, leisure, shopping, travel, other) has the largest share of total expenses?
SELECT 
    'house_rent' AS expense_category, SUM(house_rent) AS total_expense FROM personal_finance
UNION ALL
SELECT 'groceries_food', SUM(groceries_food) FROM personal_finance
UNION ALL
SELECT 'health', SUM(health) FROM personal_finance
UNION ALL
SELECT 'EMIs', SUM(EMIs) FROM personal_finance
UNION ALL
SELECT 'leisure', SUM(leisure) FROM personal_finance
UNION ALL
SELECT 'shopping', SUM(shopping) FROM personal_finance
UNION ALL
SELECT 'travel', SUM(travel) FROM personal_finance
UNION ALL
SELECT 'other', SUM(other) FROM personal_finance
ORDER BY total_expense DESC
LIMIT 1;

-- 8. Which month had the highest rent expense?
SELECT
	MONTH(date) AS month_num,
    MONTHNAME(date) AS month_name,
    MAX(house_rent) AS max_houseRent
FROM personal_finance
GROUP BY
	MONTH(date),
    MONTHNAME(date);

-- 9. How much is spent on health vs leisure over the whole dataset?
SELECT
	SUM(health) AS total_health,
    SUM(leisure) AS total_leisure
FROM personal_finance;

-- 10. What percentage of income is spent on EMIs?
SELECT 
    (SUM(EMIs) / SUM(salary + freelancing + mutual_funds)) * 100 AS emi_percentageOfIncome
FROM personal_finance;

-- 📈 Savings & Investments
-- 11. What is the average savings per month?
SELECT 
    MONTH(date) AS month_num,
    MONTHNAME(date) AS month_name,
    AVG(savings) AS avg_savingsPerMonth
FROM personal_finance
GROUP BY 
    MONTH(date),
    MONTHNAME(date)
ORDER BY 
    month_num;

-- 12. In which month was the highest savings recorded?
SELECT 
    MONTH(date) AS month_num,
    MONTHNAME(date) AS month_name,
    savings
FROM personal_finance
GROUP BY 
	MONTH(date),
    MONTHNAME(date),
    savings
ORDER BY savings DESC;

-- 13. How does savings trend look over time (increasing or decreasing)?
SELECT 
    YEAR(date) AS year_num,
    MONTH(date) AS month_num,
    MONTHNAME(date) AS month_name,
    SUM(savings) AS total_savings
FROM personal_finance
GROUP BY 
    YEAR(date),
    MONTH(date),
    MONTHNAME(date)
ORDER BY 
    year_num,
    month_num;

-- 14. What percentage of income is allocated to investments (mutual funds + fixed deposit + emergency fund)?
SELECT 
    ROUND((SUM(mutual_funds) + SUM(fixed_deposit) + SUM(emergency_fund)) 
        / (SUM(salary) + SUM(freelancing) + SUM(mutual_funds)) * 100, 2
    ) AS investment_percentage
FROM personal_finance;

-- 15. Compare liquid_cash levels month by month.
SELECT 
    YEAR(date) AS year_num,
    MONTH(date) AS month_num,
    MONTHNAME(date) AS month_name,
    SUM(liquid_cash) AS total_liquidCash,
    ROUND(AVG(liquid_cash), 2) AS avg_liquidCash
FROM personal_finance
GROUP BY 
    YEAR(date),
    MONTH(date),
    MONTHNAME(date)
ORDER BY 
    year_num,
    month_num;

-- 📅 Trends & Patterns
-- 16. How do expenses vary by month?
SELECT 
    YEAR(date) AS year_num,
    MONTH(date) AS month_num,
    MONTHNAME(date) AS month_name,
    SUM(house_rent + groceries_food + health + EMIs + leisure + shopping + travel + other) AS total_expenses,
    ROUND(AVG(house_rent + groceries_food + health + EMIs + leisure + shopping + travel + other), 2) AS avg_expenses
FROM personal_finance
GROUP BY 
    YEAR(date),
    MONTH(date),
    MONTHNAME(date)
ORDER BY 
    year_num,
    month_num;

-- 17. Is there a seasonal spike in travel or shopping?
SELECT 
    YEAR(date) AS year_num,
    MONTH(date) AS month_num,
    MONTHNAME(date) AS month_name,
    SUM(travel) AS total_travel,
    SUM(shopping) AS total_shopping
FROM personal_finance
GROUP BY 
    YEAR(date),
    MONTH(date),
    MONTHNAME(date)
ORDER BY 
    year_num,
    month_num;

-- 18. How does total income vs total expenses vary over time?
SELECT 
    YEAR(date) AS year_num,
    MONTH(date) AS month_num,
    MONTHNAME(date) AS month_name,
    SUM(salary + freelancing + mutual_funds) AS total_income,
    SUM(house_rent + groceries_food + health + EMIs + leisure + shopping + travel + other) AS total_expenses
FROM personal_finance
GROUP BY 
    YEAR(date),
    MONTH(date),
    MONTHNAME(date)
ORDER BY 
    year_num,
    month_num;

-- 19. Which months had negative savings (expenses > income)?
SELECT 
    YEAR(date) AS year_num,
    MONTH(date) AS month_num,
    MONTHNAME(date) AS month_name,
    SUM(salary + freelancing + mutual_funds) AS total_income,
    SUM(house_rent + groceries_food + health + EMIs + leisure + shopping + travel + other) AS total_expenses,
    (SUM(salary + freelancing + mutual_funds) - 
     SUM(house_rent + groceries_food + health + EMIs + leisure + shopping + travel + other)) AS net_savings
FROM personal_finance
GROUP BY 
    YEAR(date),
    MONTH(date),
    MONTHNAME(date)
HAVING net_savings < 0
ORDER BY 
    year_num,
    month_num;

-- 20. Calculate the yearly total income, expenses, and savings.
SELECT 
    YEAR(date) AS year_num,
    SUM(salary + freelancing + mutual_funds) AS total_income,
    SUM(house_rent + groceries_food + health + EMIs + leisure + shopping + travel + other) AS total_expenses,
    (SUM(salary + freelancing + mutual_funds) - 
     SUM(house_rent + groceries_food + health + EMIs + leisure + shopping + travel + other)) AS total_savings
FROM personal_finance
GROUP BY YEAR(date)
ORDER BY year_num;

-- ⚡ Advanced / Combined Queries
-- 21. What is the correlation between income and savings?
SELECT 
    (
        (COUNT(*) * SUM(income * savings)) - (SUM(income) * SUM(savings))
    ) / 
    SQRT(
        (COUNT(*) * SUM(POW(income, 2)) - POW(SUM(income), 2)) *
        (COUNT(*) * SUM(POW(savings, 2)) - POW(SUM(savings), 2))
    ) AS corr_incomeSavings
FROM (
    SELECT 
        (salary + freelancing + mutual_funds) AS income,
        savings
    FROM personal_finance
) AS t;

-- 22. Identify the top 3 expense categories for each month.
WITH monthly_expenses AS (
    SELECT 
        MONTH(date) AS num_month,
        MONTHNAME(date) AS month_name,
        'house_rent' AS category, SUM(house_rent) AS total_expense
    FROM personal_finance
    GROUP BY MONTH(date), MONTHNAME(date)
    UNION ALL
    SELECT MONTH(date), MONTHNAME(date), 'groceries_food', SUM(groceries_food)
    FROM personal_finance
    GROUP BY MONTH(date), MONTHNAME(date)
    UNION ALL
    SELECT MONTH(date), MONTHNAME(date), 'health', SUM(health)
    FROM personal_finance
    GROUP BY MONTH(date), MONTHNAME(date)
    UNION ALL
    SELECT MONTH(date), MONTHNAME(date), 'EMIs', SUM(EMIs)
    FROM personal_finance
    GROUP BY MONTH(date), MONTHNAME(date)
    UNION ALL
    SELECT MONTH(date), MONTHNAME(date), 'leisure', SUM(leisure)
    FROM personal_finance
    GROUP BY MONTH(date), MONTHNAME(date)
    UNION ALL
    SELECT MONTH(date), MONTHNAME(date), 'shopping', SUM(shopping)
    FROM personal_finance
    GROUP BY MONTH(date), MONTHNAME(date)
    UNION ALL
    SELECT MONTH(date), MONTHNAME(date), 'travel', SUM(travel)
    FROM personal_finance
    GROUP BY MONTH(date), MONTHNAME(date)
    UNION ALL
    SELECT MONTH(date), MONTHNAME(date), 'other', SUM(other)
    FROM personal_finance
    GROUP BY MONTH(date), MONTHNAME(date)
)
SELECT 
    num_month,
    month_name,
    category,
    total_expense
FROM (SELECT 
        num_month,
        month_name,
        category,
        total_expense,
        ROW_NUMBER() OVER (PARTITION BY num_month ORDER BY total_expense DESC) AS rownum
    FROM monthly_expenses
) ranked
WHERE rownum <= 3
ORDER BY num_month, rownum;

-- 23. Calculate the net worth growth (sum of savings + investments + liquid cash) over time.
SELECT 
    YEAR(date) AS year,
    MONTH(date) AS month,
    MONTHNAME(date) AS month_name,
    SUM(savings + mutual_funds + fixed_deposit + emergency_fund + IFNULL(liquid_cash,0)) AS net_worth
FROM personal_finance
GROUP BY 
	YEAR(date),
	MONTH(date),
    MONTHNAME(date)
ORDER BY 
	year,
    month;

-- 24. What would the savings be if rent was reduced by 10% each month?
SELECT 
    YEAR(date) AS year,
    MONTH(date) AS month,
    MONTHNAME(date) AS month_name,
    SUM(salary + freelancing + mutual_funds) AS total_income,
    SUM(house_rent + groceries_food + health + EMIs + leisure + shopping + travel + other) AS total_expenses,
    SUM(house_rent * 0.10) AS rent_reduction,
    SUM(salary + freelancing + mutual_funds) 
        - (SUM(house_rent + groceries_food + health + EMIs + leisure + shopping + travel + other) - SUM(house_rent * 0.10)) 
        AS savings_if_rent_reduced
FROM personal_finance
GROUP BY year, month, month_name
ORDER BY year, month;


-- Disclaimer: This analysis is based on a hypothetical dataset and is conducted solely for SQL learning and
-- educational purposes. The results do not represent or reflect any real financial, business, or personal data.