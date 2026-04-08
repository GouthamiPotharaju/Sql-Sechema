-- ============================================
-- Clinic Management System: Query Solutions
-- ============================================

-- Q1: Find the revenue we got from each sales channel in a given year
-- -------------------------------------------------------------------
-- Replace 2021 with the desired year.
SELECT
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel
ORDER BY total_revenue DESC;


-- Q2: Find top 10 the most valuable customers for a given year
-- -------------------------------------------------------------
SELECT
    c.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c ON cs.uid = c.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;


-- Q3: Find month-wise revenue, expense, profit, status (profitable / not-profitable) for a given year
-- ----------------------------------------------------------------------------------------------------
WITH monthly_revenue AS (
    SELECT
        MONTH(datetime) AS month_num,
        SUM(amount)     AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
),
monthly_expenses AS (
    SELECT
        MONTH(datetime) AS month_num,
        SUM(amount)     AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
)
SELECT
    COALESCE(r.month_num, e.month_num)            AS month_num,
    COALESCE(r.revenue,  0)                        AS revenue,
    COALESCE(e.expense,  0)                        AS expense,
    COALESCE(r.revenue, 0) - COALESCE(e.expense,0) AS profit,
    CASE
        WHEN COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) >= 0
        THEN 'Profitable'
        ELSE 'Not-Profitable'
    END AS status
FROM monthly_revenue  r
FULL OUTER JOIN monthly_expenses e ON r.month_num = e.month_num
-- MySQL alternative (replace FULL OUTER JOIN with the union below):
-- LEFT JOIN  monthly_expenses e ON r.month_num = e.month_num
-- UNION
-- SELECT e.month_num, COALESCE(r.revenue,0), e.expense,
--        COALESCE(r.revenue,0)-e.expense,
--        CASE WHEN COALESCE(r.revenue,0)-e.expense>=0 THEN 'Profitable' ELSE 'Not-Profitable' END
-- FROM monthly_expenses e LEFT JOIN monthly_revenue r ON e.month_num = r.month_num
ORDER BY month_num;


-- Q4: For each city find the most profitable clinic for a given month
-- -------------------------------------------------------------------
WITH clinic_profit AS (
    SELECT
        cl.city,
        cl.cid,
        cl.clinic_name,
        MONTH(cs.datetime) AS month_num,
        SUM(cs.amount)     AS revenue
    FROM clinic_sales cs
    JOIN clinics cl ON cs.cid = cl.cid
    WHERE YEAR(cs.datetime) = 2021
    GROUP BY cl.city, cl.cid, cl.clinic_name, MONTH(cs.datetime)
),
exp_by_clinic AS (
    SELECT
        cid,
        MONTH(datetime) AS month_num,
        SUM(amount)     AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY cid, MONTH(datetime)
),
profit_calc AS (
    SELECT
        cp.city,
        cp.cid,
        cp.clinic_name,
        cp.month_num,
        cp.revenue - COALESCE(e.expense, 0) AS profit
    FROM clinic_profit cp
    LEFT JOIN exp_by_clinic e ON cp.cid = e.cid AND cp.month_num = e.month_num
),
ranked AS (
    SELECT *,
        RANK() OVER (PARTITION BY city, month_num ORDER BY profit DESC) AS rnk
    FROM profit_calc
)
SELECT city, month_num, clinic_name, profit
FROM ranked
WHERE rnk = 1
ORDER BY city, month_num;


-- Q5: For each state find the second least profitable clinic for a given month
-- -----------------------------------------------------------------------------
WITH clinic_profit AS (
    SELECT
        cl.state,
        cl.cid,
        cl.clinic_name,
        MONTH(cs.datetime) AS month_num,
        SUM(cs.amount)     AS revenue
    FROM clinic_sales cs
    JOIN clinics cl ON cs.cid = cl.cid
    WHERE YEAR(cs.datetime) = 2021
    GROUP BY cl.state, cl.cid, cl.clinic_name, MONTH(cs.datetime)
),
exp_by_clinic AS (
    SELECT
        cid,
        MONTH(datetime) AS month_num,
        SUM(amount)     AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY cid, MONTH(datetime)
),
profit_calc AS (
    SELECT
        cp.state,
        cp.cid,
        cp.clinic_name,
        cp.month_num,
        cp.revenue - COALESCE(e.expense, 0) AS profit
    FROM clinic_profit cp
    LEFT JOIN exp_by_clinic e ON cp.cid = e.cid AND cp.month_num = e.month_num
),
ranked AS (
    SELECT *,
        DENSE_RANK() OVER (PARTITION BY state, month_num ORDER BY profit ASC) AS rnk
    FROM profit_calc
)
SELECT state, month_num, clinic_name, profit
FROM ranked
WHERE rnk = 2
ORDER BY state, month_num;
