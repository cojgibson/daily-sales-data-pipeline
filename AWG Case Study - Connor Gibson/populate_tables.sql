-- dim_product is a dimension table. It gets its sku, product name, category, and department from the sales_and_products table
INSERT INTO dim_product (sku, product_name, category, department)
SELECT distinct sku, product_name, category, department
FROM sales_and_products;

-- dim_store is a dimension table. dim_store gets its store_id value from the sales_and_products table
INSERT INTO dim_store (store_id)
SELECT distinct store_id
FROM sales_and_products;

-- fact_daily_sales is the fact table. It receives the store key from dim_store and product key from dim_product, and other information from calculations performed on sales_and_products data
INSERT INTO fact_daily_sales (sales_date, store_key, product_key, total_quantity_sold, total_revenue, total_estimated_margin)
  SELECT DATE(sales_and_products.transaction_timestamp), dim_store.store_key, dim_product.product_key, SUM(sales_and_products.quantity), SUM(sales_and_products.transaction_sales_amount), SUM(sales_and_products.estimated_margin)
FROM sales_and_products
JOIN dim_store
  ON sales_and_products.store_id = dim_store.store_id
JOIN dim_product
  ON sales_and_products.sku = dim_product.sku
GROUP BY DATE(sales_and_products.transaction_timestamp), sales_and_products.store_id, sales_and_products.sku;