
--Q1 - revenue from each channel 
SELECT
     sales_channel,
     SUM(amount) AS total_revenue 
     FROM clinic_sales
     WHERE strftime('%Y', datetime) = "2024" 
     GROUP BY sales_channel; 

--Q2 - top 10 most valuable customers 
SELECT
     customer.uid,
     SUM(clinic_sales.amount) AS total_spent
     FROM clinic_sales
     JOIN Customer on clinic_sales.uid = customer.uid
     WHERE strftime('%Y', clinic_sales.datetime) = "2024"
     GROUP BY customer.uid
     ORDER BY total_spent DESC
     LIMIT 10;

--Q3 - month-wise revenue, expense and profit 
SELECT  
 month, revenue, expense, (revenue - expense) AS Profit,
 CASE WHEN (revenue - expense) > 0 THEN 'Profitable' ELSE 'NOT-Profitable'
 END AS status
 FROM (
    SELECT 
        strftime('%m', s.datetime) AS month,
        SUM(s.amount) AS revenue,
        SUM(e.amount) AS expense
        FROM clinic_sales s
        JOIN expenses e 
        ON strftime('%Y', s.datetime) = "2024" 
        AND strftime('%Y', e.datetime) = "2024"
        WHERE strftime("%Y", s.datetime) = "2024"
        GROUP BY month
 );

--Q4 - Most Profitable Clinic per city 
SELECT city, cid, total_profit
FROM (
    SELECT
  clinics.city, 
  clinic_sales.cid, 
  SUM(clinic_sales.amount) AS total_profit,
  RANK() OVER (PARTITION BY city ORDER BY SUM(clinic_sales.amount) DESC) AS rnk
  FROM clinic_sales
  JOIN clinics ON clinic_sales.cid = clinics.cid
  WHERE strftime('%Y', clinic_sales.datetime) = "2024"
    GROUP BY clinics.city, clinic_sales.cid
)
WHERE rnk = 1;

--Q5 - Second least profitable clinic per month 
SELECT state, cid, total_profit
FROM (
    SELECT
        clinics.state, 
        clinic_sales.cid, 
        SUM(clinic_sales.amount) AS total_profit,
        DENSE_RANK() OVER (PARTITION BY clinics.state ORDER BY SUM(clinic_sales.amount) ASC) as rnk
    FROM clinic_sales
    JOIN clinics ON clinic_sales.cid = clinics.cid
    WHERE strftime('%Y-%m', clinic_sales.datetime) = '2024-01'
    GROUP BY clinics.state, clinic_sales.cid
)
WHERE rnk = 2;