create database car_price;
use car_price;
select * from car;
describe car;
SELECT `car id`, COUNT(*) 
FROM car 
GROUP BY `car id`
HAVING COUNT(*) > 1;
UPDATE car
SET brand = TRIM(brand),
    model = TRIM(model),
    `fuel type` = TRIM(`fuel type`),
    transmission = TRIM(transmission),
    `condition` = TRIM(`condition`);
    SELECT * FROM car LIMIT 10;

-- kpi
select  count(distinct brand) as Total_brands from car;
select sum(price) as total_revenue from car;
select round(avg(price),2) as avg_price from car;
select count(distinct model) as total_model from car;
SELECT COUNT(`Car ID`) AS Total_Cars_Sold FROM car;
SELECT AVG(Mileage) AS Avg_Mileage FROM car;

SELECT Brand, 
       sum(Price) AS Total_revenue
FROM car
GROUP BY Brand
ORDER BY Total_revenue DESC;

SELECT `Condition`, 
        
    COUNT(*) AS total_cars
FROM car
GROUP BY `Condition`;



SELECT YEAR,
       SUM(PRICE) AS total_revenue
from car group by year order by sum(price) desc;

select model, round(sum(price),2) as total_revenue
from car group by model order by sum(price) desc limit 10;

select `Fuel Type`, count(`car id`) as Total_car_sold from car
group by `Fuel Type`;


SELECT 
    CASE 
        WHEN Mileage < 50000  THEN ' Under 50k'
        WHEN Mileage < 100000 THEN ' 50k - 100k'
        WHEN Mileage < 150000 THEN ' 100k - 150k'
        WHEN Mileage < 200000 THEN ' 150k - 200k'
        ELSE ' Over 200k'
    END AS mileage_band,
    ROUND(AVG(Price), 2) AS avg_price
    
FROM car
GROUP BY mileage_band
ORDER BY mileage_band;


SELECT 
    Transmission,
    ROUND(AVG(Price), 2) AS avg_price
FROM car
GROUP BY Transmission
ORDER BY avg_price DESC;
