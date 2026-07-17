use FSA_CLASS


select * from [BlinkIT Grocery Data (1)]


--DATA  CLEANING --

UPDATE [BlinkIT Grocery Data (1)]SET
Item_Fat_Content=
case WHEN Item_Fat_Content in('LF','lOW FAT') THEN 'LOW FAT'
WHEN Item_Fat_Content in('reg') THEN 'Regular'
else
Item_Fat_Content
end

--- FINDING KPI'S

SELECT cast(SUM(Total_sales)/1000000 AS DECIMAL(10,2))AS TOTAL_SALES FROM [BlinkIT Grocery Data (1)]



SELECT * FROM [BlinkIT Grocery Data (1)] WHERE Item_Weight IS NULL

--AVG 

SELECT  cast(AVG(Total_sales) as int ) as avg_sales from [BlinkIT Grocery Data (1)]

select count( distinct (item_identifier)) as count_item from [BlinkIT Grocery Data (1)]

select item_type,  cast (avg(rating) as int) as item_rating
from [BlinkIT Grocery Data (1)]
group by Item_Type order by item_rating desc

--- AVG RATING
select  cast(avg(rating)as int) as avg_rating from [BlinkIT Grocery Data (1)]


--GRANULAR REQUI 

SELECT * FROM [BlinkIT Grocery Data (1)]

SELECT ITEM_FAT_CONTENT,CAST (SUM(TOTAL_SALES)AS INT)AS TOTAL_SALES
FROM [BlinkIT Grocery Data (1)]
GROUP BY Item_Fat_Content ORDER BY TOTAL_SALES DESC



SELECT ITEM_TYPE, CAST(SUM(TOTAL_SALES)AS INT)AS TOTAL_SALES
FROM [BlinkIT Grocery Data (1)]
GROUP BY Item_Type ORDER BY TOTAL_SALES DESC


SELECT  DISTINCT(OUTLET_LOCATION_TYPE),
CAST (SUM(TOTAL_SALES) OVER(PARTITION BY OUTLET_LOCATION_TYPE)AS INT)AS TOTALSALES
FROM [BlinkIT Grocery Data (1)] ORDER BY TOTALSALES DESC

SELECT OUTLET_TYPE,CAST (SUM(TOTAL_SALES)AS INT)AS TOTAL_SALES,
cast(avg(rating)as int) as avg_rating ,
count( distinct (item_identifier)) as count_item
FROM [BlinkIT Grocery Data (1)]
GROUP BY OUTLET_TYPE ORDER BY TOTAL_SALES DESC