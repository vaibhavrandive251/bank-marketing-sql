-- 1. Create Database
CREATE DATABASE IF NOT EXISTS bank_marketing;
USE bank_marketing;

-- 2. Create Table
CREATE TABLE IF NOT EXISTS bank_data (
    age INT,
    job VARCHAR(50),
    marital VARCHAR(20),
    education VARCHAR(50),
    default_status VARCHAR(10),
    balance INT,
    housing VARCHAR(10),
    loan VARCHAR(10),
    contact VARCHAR(20),
    day INT,
    month VARCHAR(10),
    duration INT,
    campaign INT,
    pdays INT,
    previous INT,
    poutcome VARCHAR(20),
    deposit VARCHAR(5)   -- 'y' column renamed for clarity
);

-- 3. Optional: CSV Import using LOAD DATA INFILE
-- LOAD DATA INFILE 'C:/secure_folder/bank.csv'
-- INTO TABLE bank_data
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;