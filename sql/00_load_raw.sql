CREATE OR REPLACE TABLE raw_customers AS
SELECT * FROM read_csv_auto('data/raw/raw_customers.csv');

CREATE OR REPLACE TABLE raw_orders AS
SELECT * FROM read_csv_auto('data/raw/raw_orders.csv');

CREATE OR REPLACE TABLE raw_payments AS
SELECT * FROM read_csv_auto('data/raw/raw_payments.csv');