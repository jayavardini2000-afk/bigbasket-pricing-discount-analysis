CREATE DATABASE BigBasketAnalytics;
GO
USE BigBasketAnalytics;
GO

SELECT * 
FROM dbo.BigBasket; 

--Total Products-----
SELECT COUNT(*) AS total_products
FROM dbo.BigBasket;

--Average Price vs Discount Price
SELECT
    ROUND(AVG(Price),2) AS Avg_price,
    ROUND(AVG(DiscountPrice),2) AS Avg_discount_price
FROM dbo.BigBasket;

--Average Discount Percentage
SELECT
ROUND(
AVG((Price - DiscountPrice) / Price) * 100,2) AS avg_discount_percent
FROM dbo.BigBasket
WHERE Price > 0;

--Products by Category
SELECT
    Category,
    COUNT(*) AS product_count
FROM dbo.BigBasket
GROUP BY Category
ORDER BY product_count DESC;

--Avg Discount Price by Category
SELECT
Category,
ROUND(AVG(DiscountPrice),2) AS avg_discount_price
FROM dbo.BigBasket
GROUP BY Category
ORDER BY avg_discount_price DESC;

--Top Brands by Product Count

SELECT
Brand,
COUNT(*) AS product_count
FROM dbo.BigBasket
WHERE Brand IS NOT NULL
GROUP BY Brand
ORDER BY product_count DESC;

--Discount Buckets
SELECT
CASE
WHEN (Price - DiscountPrice) / Price * 100 >= 30 THEN 'High Discount'
WHEN (Price - DiscountPrice) / Price * 100 BETWEEN 10 AND 29 THEN 'Medium Discount'
ELSE 'Low Discount'
END AS Discount_category,
COUNT(*) AS product_count
FROM dbo.BigBasket
WHERE Price > 0
GROUP BY
CASE
WHEN (Price - DiscountPrice) / Price * 100 >= 30 THEN 'High Discount'
WHEN (Price - DiscountPrice) / Price * 100 BETWEEN 10 AND 29 THEN 'Medium Discount'
ELSE 'Low Discount'
END;