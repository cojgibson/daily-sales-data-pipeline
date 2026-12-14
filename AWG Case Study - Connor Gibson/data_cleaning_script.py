#Import pandas
import pandas as pd

#Extend width so the dataframes don't wrap to next line (ChatGPT assisted)
pd.set_option('display.width', 1000)
pd.set_option('display.max_columns', None)

#Load CSV files into pandas
products= pd.read_csv('raw_product_catalog.csv')
sales= pd.read_csv('raw_store_sales.csv')

#Show both raw dataframes
print('PRODUCTS')
print(products)
print('----------------------------------------------------------------------------------------')
print('SALES')
print(sales)

#Verify column data types - important for later calculations
print(sales.dtypes)
print()
print(products.dtypes)

#These checks verify whether there are missing values or duplicate transaction IDs from the sales table or duplicate SKUs in the products table - some ChatGPT assistance for syntax
print(sales.isna().sum())
print(sales['transaction_id'].duplicated().sum())
print(products['sku'].duplicated().sum())

#Filter transactions where quantity is more than 0 - per case study directions - consider business context in real life (transaction could be a return?)
sales = sales[sales['quantity'] > 0]
print(sales)

#Filter out transactions not tied to a SKU - I knew .isna filtered by null values, ChatGPT assisted with the method for filtering not null values
sales = sales[sales['sku'].notna()]
print(sales)

#Change data type of transaction_timestamp column from object to datetime - I knew capability but needed syntax help
sales['transaction_timestamp'] = pd.to_datetime(sales['transaction_timestamp'])
sales['transaction_timestamp'].dtype

#Join the sales and products DataFrames on the sku column - only shows the product info where the SKUs have a match from a row in the sales table
sales_and_products = pd.merge(sales, products, on='sku', how='left')
print(sales_and_products)

#Create 2 new columns: total_sales_amount (product quantity * the unit price of the product), estimated_margin (total_sales amount - the total cost)
sales_and_products['transaction_sales_amount'] = sales_and_products['quantity'] * sales_and_products['unit_price']
sales_and_products['estimated_margin'] = sales_and_products['transaction_sales_amount'] - (sales_and_products['quantity'] * sales_and_products['standard_unit_cost'])
print(sales_and_products)

#Save the cleaned data as a CSV file - ChatGPT assisted
sales_and_products.to_csv('sales_and_products.csv', index=False)