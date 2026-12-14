-- Source data table from the output of the Python cleaned data.
CREATE TABLE "sales_and_products" ("transaction_id" TEXT,"store_id" TEXT,"sku" TEXT,"quantity" INTEGER,"unit_price" REAL,"transaction_timestamp" TEXT,"product_name" TEXT,"category" TEXT,"department" TEXT,"standard_unit_cost" REAL,"transaction_sales_amount" REAL,"estimated_margin" REAL);

-- sku is unique because you wouldn't have multiple records of the same SKU in a product catalog
CREATE TABLE dim_product (
    product_key INTEGER PRIMARY KEY,
    sku TEXT UNIQUE,
    product_name TEXT,
    category TEXT,
    department TEXT
);

-- store id is unique because you wouldn't have multiple records of the same store in a table about company stores
CREATE TABLE dim_store (
  store_key INTEGER PRIMARY KEY,
  store_id TEXT UNIQUE
);

-- The composite primary key of sales date, store key, and product key prevents duplicate records for the same product bought at the same store on the same day.
CREATE TABLE fact_daily_sales (
  sales_date TEXT,
  store_key INTEGER REFERENCES dim_store(store_key),
  product_key INTEGER REFERENCES dim_product(product_key),
  total_quantity_sold INTEGER,
  total_revenue REAL,
  total_estimated_margin REAL,
  PRIMARY KEY (sales_date, store_key, product_key)
  );