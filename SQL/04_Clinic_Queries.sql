--1. Revenue from each sales channel in a given year

SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE datetime >= '2021-01-01'
  AND datetime < '2022-01-01'
GROUP BY sales_channel;

--2. Top 10 most valuable customers in a given year

SELECT 
    cs.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c ON cs.uid = c.uid
WHERE cs.datetime >= '2021-01-01'
  AND cs.datetime < '2022-01-01'
GROUP BY cs.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;

-- Month-wise revenue, expense, profit, status (2021)

WITH revenue AS (
    SELECT 
        DATE_TRUNC('month', datetime) AS month,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE datetime >= '2021-01-01'
      AND datetime < '2022-01-01'
    GROUP BY month
),
expense AS (
    SELECT 
        DATE_TRUNC('month', datetime) AS month,
        SUM(amount) AS expense
    FROM expenses
    WHERE datetime >= '2021-01-01'
      AND datetime < '2022-01-01'
    GROUP BY month
)
SELECT 
    r.month,
    r.revenue,
    COALESCE(e.expense, 0) AS expense,
    (r.revenue - COALESCE(e.expense, 0)) AS profit,
    CASE 
        WHEN (r.revenue - COALESCE(e.expense, 0)) > 0 THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM revenue r
LEFT JOIN expense e ON r.month = e.month
ORDER BY r.month;

-- 4. Most profitable clinic per city

WITH clinic_profit AS (
    SELECT 
        c.city,
        cs.cid,
        SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit
    FROM clinics c
    LEFT JOIN clinic_sales cs ON c.cid = cs.cid
    LEFT JOIN expenses e ON c.cid = e.cid
    WHERE cs.datetime >= '2021-03-01'
      AND cs.datetime < '2021-04-01'
    GROUP BY c.city, cs.cid
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM clinic_profit
)
SELECT city, cid, profit
FROM ranked
WHERE rnk = 1;

-- 5. Second least profitable clinic per state

WITH revenue AS (
    SELECT cid, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE datetime >= '2021-03-01'
      AND datetime < '2021-04-01'
    GROUP BY cid
),
expense AS (
    SELECT cid, SUM(amount) AS expense
    FROM expenses
    WHERE datetime >= '2021-03-01'
      AND datetime < '2021-04-01'
    GROUP BY cid
),
profit_table AS (
    SELECT 
        c.state,
        c.cid,
        COALESCE(r.revenue,0) - COALESCE(e.expense,0) AS profit
    FROM clinics c
    LEFT JOIN revenue r ON c.cid = r.cid
    LEFT JOIN expense e ON c.cid = e.cid
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
    FROM profit_table
)
SELECT state, cid, profit
FROM ranked
WHERE rnk = 2;