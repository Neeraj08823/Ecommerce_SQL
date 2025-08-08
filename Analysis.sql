-- Quick check before running analysis
SELECT COUNT(*) AS cnt FROM fact_table;
SELECT COUNT(*) AS cnt FROM time_dim;
SELECT COUNT(*) AS cnt FROM item_dim;
SELECT COUNT(*) AS cnt FROM customer_dim;
SELECT COUNT(*) AS cnt FROM store_dim;
SELECT COUNT(*) AS cnt FROM trans_dim;

-- Total Revenue
SELECT SUM(total_price) AS total_revenue
FROM fact_table;

-- Revenue by Year & Month
SELECT t.year, t.month,
       SUM(f.total_price) AS revenue
FROM fact_table f
JOIN time_dim t
  ON f.time_key = t.time_key
GROUP BY t.year, t.month
ORDER BY t.year, t.month;

-- Top 5 Selling Items by Revenue
SELECT i.item_name,
       SUM(f.total_price) AS revenue
FROM fact_table f
JOIN item_dim i
  ON f.item_key = i.item_key
GROUP BY i.item_name
ORDER BY revenue DESC
LIMIT 5;
