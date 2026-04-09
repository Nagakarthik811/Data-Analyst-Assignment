--1. For every user, get user_id and last booked room_no

SELECT b.user_id, b.room_no
FROM bookings b
JOIN (
    SELECT user_id, MAX(booking_date) AS last_booking
    FROM bookings
    GROUP BY user_id
) lb
ON b.user_id = lb.user_id 
AND b.booking_date = lb.last_booking;

-- 2. Get booking_id and total billing amount for bookings in November 2021

SELECT bc.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-11-01'
  AND bc.bill_date < '2021-12-01'
GROUP BY bc.booking_id;

--3. Get bill_id and bill amount for October 2021 where amount > 1000

SELECT bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01'
  AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;

-- 4. Most ordered and least ordered item of each month in 2021

WITH item_orders AS (
    SELECT 
        DATE_TRUNC('month', bc.bill_date) AS month,
        bc.item_id,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    WHERE bc.bill_date >= '2021-01-01'
      AND bc.bill_date < '2022-01-01'
    GROUP BY month, bc.item_id
),
ranked_items AS (
    SELECT *,
           RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) AS max_rank,
           RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) AS min_rank
    FROM item_orders
)
SELECT month, item_id, total_qty,
       CASE 
           WHEN max_rank = 1 THEN 'MOST_ORDERED'
           WHEN min_rank = 1 THEN 'LEAST_ORDERED'
       END AS type
FROM ranked_items
WHERE max_rank = 1 OR min_rank = 1;

-- 5. Customers with second highest bill value each month (2021)

WITH monthly_bills AS (
    SELECT 
        DATE_TRUNC('month', bc.bill_date) AS month,
        b.user_id,
        bc.bill_id,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    JOIN bookings b ON bc.booking_id = b.booking_id
    WHERE bc.bill_date >= '2021-01-01'
      AND bc.bill_date < '2022-01-01'
    GROUP BY month, b.user_id, bc.bill_id
),
ranked_bills AS (
    SELECT *,
           DENSE_RANK() OVER (PARTITION BY month ORDER BY bill_amount DESC) AS rnk
    FROM monthly_bills
)
SELECT month, user_id, bill_id, bill_amount
FROM ranked_bills
WHERE rnk = 2;