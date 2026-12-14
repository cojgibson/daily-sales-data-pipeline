README:

I used ChatGPT with the documentation sections as I was unfamiliar with what a README document is, but all of the explanations are my own words and understanding.

# 1. Project Overview:
This project took raw data from 2 separate CSV files, cleaned the data with Python Pandas to keep only the valid records, and loaded the data into a SQLite database scheme focused on a star-schema approach.

# 2. Tools Used:
- Python Pandas
- Google Colab editor
- SQLite
- ChatGPT
- Notepad

# 3. Data Sources:
There were 2 original data sources: the raw_product_catalog.csv file containing 5 records with columns sku, product_name, category, department, and standard_unit_cost, and the raw_store_sales.csv file containing 8 records with columns transaction_id, store_id, sku, quantity, unit_price, and transaction_timestamp (although some values were missing or invalid).

# 4. ETL Process:
Extract: I uploaded the CSV files from my computer to the Google Colab editor and then used Pandas to save the CSV files as dataframes using pd.read('csv_file.csv').

Transform: I filtered the data by removing rows where the transaction quantity was less than 1 (since you cannot sell 0 units or negative units of a product (not counting returns)), removing rows where the sku value was null (since a transaction should not be considered valid if its not tied to a product), and changing the transaction_timestamp data type to datetime (useful when extracting the month for sorting purposes - such as viewing revenue per month). 

I then joined the separate transaction and product dataframes together on the sales_and_products dataframe using the 'sku' column. I did a left join (with the order sales, products) so that only the product info where the SKUs have a match from a row in the sales table was shown. 

After this, I created 2 new columns using calculations from existing columns: transaction_sales_amount equaling the unit price times the quantity sold for each transaction, and estimated_margin equaling the transaction sales amount minus the cost of goods sold (quantity times the standard unit cost).

Finally, I saved the cleaned data as a CSV file (sales_and_products.csv).

Load: The combined sales_and_products DataFrame CSV file was loaded into SQLite. After creating the database schema in SQLite, the cleaned data was inserted into the appropriate columns of the appropriate tables.

# 5. Database Design:
The database design followed a star-schema approach where a fact table contained the transactions connected to related details associated with those transactions (the product and store dimension tables). The ultimate business need was to be able to see total quantity/revenue/margin on a per-store, per-day, and per-product basis. This is why the fact table uses a composite primary key of store_key, product_key, and sales_date (to prevent duplicate records where all 3 of these values match).The store and product information are put in separate dimension tables to reduce redundant data in the fact table (instead they are just referenced via their store_key and product_key foreign keys, respectively).

#6 Project Structure:

AWG Case Study
--------------
Raw Data (Bronze):
   - raw_product_catalog.csv
   - raw_store_sales.csv

Cleaned Data (Silver):
   - sales_and_products.csv

Business-Ready Data (Gold):
   - revenue_margin_per_store.csv
   - revenue_qty_margin_per_category.csv

- business_data_queries.sql
- create_tables.sql
- populate_tables.sql
- data_cleaning_script.py
- README.md

# 7 How to Run:
	1. Install Python Pandas is installed
	2. Place the raw sales and product CSV files in the text editor
	3. Open and run the data_cleaning_script.py to load and clean the CSV files and save the cleaned data file
	4. Run the create_tables.sql script to create the SQLite database tables
	5. Run the populate_tables.sql script to insert values into the fact and dimension tables using the cleaned data
	6. Create SQL queries to obtain business data
	7. Export SQL query results to CSV files and open with Excel (or other end destination)
---------------------------------------------------------------------------------------------------------------
I used ChatGPT more on the below sections to learn about the pipeline processes and develop a conceptual understanding of them.

# 8 Architecture Workflow:
In an Azure environment, the raw CSV data (Bronze) may be stored in Azure Data Lake Storage. Azure Data Factory is a pipeline orchestration tool which schedules and manages data pipelines. ADF pass the raw data to Azure Databricks for cleaning and complex processing, and then pass the cleaned data into the Azure SQL Database, where fact and dimension tables can be created and stored. ADF can then orchestrate queries/analysis from SQL to Power BI business reporting or other analysis uses.

# 9 Orchestration:
I know that Azure Data Factory can have configured triggers to start a pipeline (whether by a specific timepoint or interval, or a specific event), can check for raw data files in Azure Data Lake, pass those files to a Databricks job for cleaning and processing, save the cleaned data to the Silver layer of the data lake, execute SQL queries on the cleaned data, and passing the business-ready data off to the appropriate analysis applications. It can also have specific dependencies that ensure the process works correctly (or produces notifications when failed).

# 10 Monitoring & Support:
I read that Azure Monitor can track pipeline execution and errors, and Log Analytics stores monitoring logs. A couple potential failure scenarios include:
	1. Late-arriving data: ADF and Azure Monitor should log the missing files/data, send a notification, and retry the pipeline event when available.
	2. Pipeline failure: ADF should log the error, send an alert, and retry once dependencies/errors are resolved.
