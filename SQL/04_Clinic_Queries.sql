-- Q1: Revenue by sales channel
SELECT sales_channel,
       SUM(amount) AS total_revenue
FROM clinic_sales
WHERE EXTRACT(YEAR FROM datetime) = 2021
GROUP BY sales_channel;

-- Q2: Top 10 valuable customers
SELECT uid,
       SUM(amount) AS total_spent
FROM clinic_sales
WHERE EXTRACT(YEAR FROM datetime) = 2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

-- Q3: Month-wise revenue, expense, profit, status
WITH revenue AS (
    SELECT EXTRACT(MONTH FROM datetime) AS month,
           SUM(amount) AS revenue
    FROM clinic_sales
    WHERE EXTRACT(YEAR FROM datetime) = 2021
    GROUP BY month
),
expenses_cte AS (
    SELECT EXTRACT(MONTH FROM datetime) AS month,
           SUM(amount) AS expenses
    FROM expenses
    WHERE EXTRACT(YEAR FROM datetime) = 2021
    GROUP BY month
)
SELECT r.month,
       r.revenue,
       e.expenses,
       (r.revenue - e.expenses) AS profit,
       CASE
           WHEN (r.revenue - e.expenses) > 0 THEN 'Profitable'
           ELSE 'Not Profitable'
       END AS status
FROM revenue r
JOIN expenses_cte e ON r.month = e.month;

-- Q4: Most profitable clinic per city
WITH clinic_profit AS (
    SELECT c.city,
           cs.cid,
           SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit
    FROM clinics c
    JOIN clinic_sales cs ON c.cid = cs.cid
    LEFT JOIN expenses e ON c.cid = e.cid
    WHERE EXTRACT(MONTH FROM cs.datetime) = 9 -- example month
    GROUP BY c.city, cs.cid
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM clinic_profit
)
SELECT *
FROM ranked
WHERE rnk = 1;

-- Q5: Second least profitable clinic per state
WITH clinic_profit AS (
    SELECT c.state,
           cs.cid,
           SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit
    FROM clinics c
    JOIN clinic_sales cs ON c.cid = cs.cid
    LEFT JOIN expenses e ON c.cid = e.cid
    WHERE EXTRACT(MONTH FROM cs.datetime) = 9
    GROUP BY c.state, cs.cid
),
ranked AS (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
    FROM clinic_profit
)
SELECT *
FROM ranked
WHERE rnk = 2;