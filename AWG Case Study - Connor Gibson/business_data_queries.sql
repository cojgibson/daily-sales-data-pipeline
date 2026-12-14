-- ChatGPT gave me the gold business data ideas, I wrote the queries (but didn't include the SUMs, which ChatGPT corrected).

-- This takes the total revenue, total quantity sold, and total estimated margin per product category (for example all dairy transactions would be aggregated, all produce, all meat etc.)
SELECT dim_product.category, SUM(fact_daily_sales.total_revenue) AS total_revenue, SUM(fact_daily_sales.total_quantity_sold) AS total_qty_sold, SUM(fact_daily_sales.total_estimated_margin) AS total_est_margin
FROM fact_daily_sales
JOIN dim_product
ON fact_daily_sales.product_key = dim_product.product_key
GROUP BY dim_product.category;

-- This takes the total revenue and estimated margin per store (which compares the stores financially).
SELECT dim_store.store_id, SUM(fact_daily_sales.total_revenue) AS total_revenue, SUM(fact_daily_sales.total_estimated_margin) AS total_est_margin
FROM fact_daily_sales
JOIN dim_store
ON fact_daily_sales.store_key = dim_store.store_key
GROUP BY dim_store.store_id;