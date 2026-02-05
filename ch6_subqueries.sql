-- Find which county had the most months with unemployment rates above the state average:

-- Write a query to calculate the state average unemployment rate.
-- Use this query in the WHERE clause of an outer query to filter for months above the average.
-- Use Select to count the number of months each county was above the average. Which country had the most?

SELECT county, 
	period, 
	period_name, 
	year, 
	value
FROM unemployment
	(SELECT county,  
	AVG(value) AS avg_unemployment_rate 
	FROM unemployment);

SELECT * 
FROM ecd;