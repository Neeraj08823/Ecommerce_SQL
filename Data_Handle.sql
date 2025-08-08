CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

-- 1. Transaction dimension
CREATE TABLE IF NOT EXISTS trans_dim (
    payment_key VARCHAR(10) PRIMARY KEY,
    trans_type VARCHAR(50),
    bank_name VARCHAR(100)
);

-- 2. Customer dimension
CREATE TABLE IF NOT EXISTS customer_dim (
    coustomer_key VARCHAR(10) PRIMARY KEY,
    name VARCHAR(100),
    contact_no VARCHAR(20),
    nid VARCHAR(50)
);

-- 3. Item dimension
CREATE TABLE IF NOT EXISTS item_dim (
    item_key VARCHAR(10) PRIMARY KEY,
    item_name VARCHAR(100),
    `desc` TEXT,
    unit_price DECIMAL(10,2),
    man_country VARCHAR(100),
    supplier VARCHAR(100),
    unit VARCHAR(20)
);

-- 4. Store dimension
CREATE TABLE IF NOT EXISTS store_dim (
    store_key VARCHAR(10) PRIMARY KEY,
    division VARCHAR(100),
    district VARCHAR(100),
    sub_district VARCHAR(100)
);

-- 5. Time dimension
CREATE TABLE IF NOT EXISTS time_dim (
    time_key VARCHAR(10) PRIMARY KEY,
    `date` DATE,
    hour VARCHAR(5),
    day VARCHAR(5),
    week VARCHAR(30),
    month VARCHAR(5),
    quarter VARCHAR(5),
    year INT
);

-- 6. Fact table
CREATE TABLE IF NOT EXISTS fact_table (
    payment_key VARCHAR(10),
    coustomer_key VARCHAR(10),
    time_key VARCHAR(10),
    item_key VARCHAR(10),
    store_key VARCHAR(10),
    quantity INT,
    unit VARCHAR(20),
    unit_price DECIMAL(10,2),
    total_price DECIMAL(12,2),
    FOREIGN KEY (payment_key) REFERENCES trans_dim(payment_key),
    FOREIGN KEY (coustomer_key) REFERENCES customer_dim(coustomer_key),
    FOREIGN KEY (time_key) REFERENCES time_dim(time_key),
    FOREIGN KEY (item_key) REFERENCES item_dim(item_key),
    FOREIGN KEY (store_key) REFERENCES store_dim(store_key)
);

-- load data for trans_dim
LOAD DATA LOCAL INFILE 'C:/Users/Kr_Neeraj_Singh/Downloads/ELEVATE TASK/Ecommerce_SQL/Data/Trans_dim.csv'
INTO TABLE trans_dim
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(payment_key, trans_type, bank_name);

-- load data for customer_dim
LOAD DATA LOCAL INFILE 'C:/Users/Kr_Neeraj_Singh/Downloads/ELEVATE TASK/Ecommerce_SQL/Data/customer_dim.csv'
INTO TABLE customer_dim
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(coustomer_key, name, contact_no, nid);

-- load data for item_dim
LOAD DATA LOCAL INFILE 'C:/Users/Kr_Neeraj_Singh/Downloads/ELEVATE TASK/Ecommerce_SQL/Data/item_dim.csv'
INTO TABLE item_dim
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(item_key, item_name, `desc`, unit_price, man_country, supplier, unit);

-- load data for store_dim
LOAD DATA LOCAL INFILE 'C:/Users/Kr_Neeraj_Singh/Downloads/ELEVATE TASK/Ecommerce_SQL/Data/store_dim.csv'
INTO TABLE store_dim
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(store_key, division, district, sub_district);

-- load data for time_dim
LOAD DATA LOCAL INFILE 'C:/Users/Kr_Neeraj_Singh/Downloads/ELEVATE TASK/Ecommerce_SQL/Data/time_dim.csv'
INTO TABLE time_dim
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(time_key, @date_var, hour, day, week, month, quarter, year)
SET `date` = STR_TO_DATE(@date_var, '%d-%m-%Y');

-- load data for fact_table
LOAD DATA LOCAL INFILE 'C:/Users/Kr_Neeraj_Singh/Downloads/ELEVATE TASK/Ecommerce_SQL/Data/fact_table.csv'
INTO TABLE fact_table
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(payment_key, coustomer_key, time_key, item_key, store_key, quantity, unit, unit_price, total_price);


