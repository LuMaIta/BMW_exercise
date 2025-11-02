-- CREATE DATABASE projBMW;
-- USE projBMW;
-- ROP TABLE bmw_data;
-- SHOW VARIABLES LIKE 'secure_file_priv';

CREATE TABLE IF NOT EXISTS bmw_data (
	model VARCHAR(255),
    year_ INT,
    region VARCHAR(255),
    color VARCHAR(255),
    fuel_type VARCHAR(255),
    transmission VARCHAR(50),
    engine_size DECIMAL(3,1),
    mileage_km INT,
    price_usd INT,
    sales_volume INT,
    extra VARCHAR(50)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/bmw_data.csv'
INTO TABLE bmw_data
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

-- SELECT * FROM bmw_data
/*
SELECT color, COUNT(*) AS totale
FROM bmw_data
GROUP BY color
ORDER BY totale DESC;
*/

/*
SELECT region, AVG(engine_size) AS avg_engine_size
FROM bmw_data
GROUP BY region
ORDER BY avg_engine_size desc;
*/

/*
SELECT 
    region,
    SUM(CASE WHEN transmission = 'Manual' THEN 1 ELSE 0 END) AS manual_count,
    SUM(CASE WHEN transmission = 'Automatic' THEN 1 ELSE 0 END) AS automatic_count
FROM bmw_data
GROUP BY region
ORDER BY region;
*/



/*
SELECT region, ROUND(AVG(price_usd),2) AS avg_cost
FROM bmw_data
GROUP BY region
ORDER BY avg_cost desc;
*/ 

/*
SELECT year_, model, COUNT(*) AS total_cars, AVG(price_usd) AS avg_price
FROM bmw_data
GROUP BY year_, model
ORDER BY year_ DESC;
*/

/*
SELECT year_, COUNT(*) AS total_cars, ROUND(SUM(price_usd)/1000000, 2) AS total_sells_million
FROM bmw_data
GROUP BY year_
ORDER BY year_ DESC;
*/

SELECT year_, SUM(sales_volume) AS total_sales
FROM bmw_data
GROUP BY year_
ORDER BY total_sales DESC
LIMIT 5;


