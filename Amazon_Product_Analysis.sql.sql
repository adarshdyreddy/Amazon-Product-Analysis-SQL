USE Amazon_Product_Analysis;
GO

CREATE TABLE AmazonProducts
(
    product_id VARCHAR(100),
    product_name NVARCHAR(MAX),
    category NVARCHAR(MAX),
    discounted_price NVARCHAR(50),
    actual_price NVARCHAR(50),
    discount_percentage NVARCHAR(50),
    rating NVARCHAR(20),
    rating_count NVARCHAR(50),
    about_product NVARCHAR(MAX),
    user_id NVARCHAR(MAX),
    user_name NVARCHAR(MAX),
    review_id NVARCHAR(MAX),
    review_title NVARCHAR(MAX),
    review_content NVARCHAR(MAX),
    img_link NVARCHAR(MAX),
    product_link NVARCHAR(MAX)
);
GO

/*=========================================================
                AMAZON PRODUCT DATA ANALYSIS
===========================================================

Project Name : Amazon Product Data Analysis
Database     : Amazon_Product_Analysis
Table Name   : AmazonProducts

=========================================================*/

USE Amazon_Product_Analysis;
GO

/*==================== DATA EXPLORATION ====================*/

-- View Complete Dataset
SELECT *
FROM AmazonProducts;

-- Total Number of Products
SELECT COUNT(*) AS Total_Products
FROM AmazonProducts;

-- Total Number of Categories
SELECT COUNT(DISTINCT category) AS Total_Categories
FROM AmazonProducts;

-- Total Reviews
SELECT COUNT(review_id) AS Total_Reviews
FROM AmazonProducts;

-- Check Missing Ratings
SELECT *
FROM AmazonProducts
WHERE rating IS NULL
   OR rating = '';

-- Check Duplicate Product IDs
SELECT
    product_id,
    COUNT(*) AS Total
FROM AmazonProducts
GROUP BY product_id
HAVING COUNT(*) > 1;


/*==================== BUSINESS PROBLEMS ====================*/

-- Q1. Top 10 Highest Rated Products
SELECT TOP 10
    product_name,
    rating
FROM AmazonProducts
ORDER BY TRY_CAST(rating AS FLOAT) DESC;

-- Q2. Top 10 Most Reviewed Products
SELECT TOP 10
    product_name,
    rating_count
FROM AmazonProducts
ORDER BY TRY_CAST(REPLACE(rating_count, ',', '') AS INT) DESC;

-- Q3. Top 10 Highest Discounted Products
SELECT TOP 10
    product_name,
    discount_percentage
FROM AmazonProducts
ORDER BY TRY_CAST(REPLACE(discount_percentage, '%', '') AS FLOAT) DESC;

-- Q4. Top 10 Most Expensive Products
SELECT TOP 10
    product_name,
    actual_price
FROM AmazonProducts
ORDER BY TRY_CAST(REPLACE(REPLACE(actual_price, '₹', ''), ',', '') AS FLOAT) DESC;

-- Q5. Top 10 Cheapest Products
SELECT TOP 10
    product_name,
    discounted_price
FROM AmazonProducts
ORDER BY TRY_CAST(REPLACE(REPLACE(discounted_price, '₹', ''), ',', '') AS FLOAT);

-- Q6. Products Having Rating Greater Than 4.5
SELECT
    product_name,
    rating
FROM AmazonProducts
WHERE TRY_CAST(rating AS FLOAT) >= 4.5
ORDER BY TRY_CAST(rating AS FLOAT) DESC;

-- Q7. Products Having More Than 50% Discount
SELECT
    product_name,
    discount_percentage
FROM AmazonProducts
WHERE TRY_CAST(REPLACE(discount_percentage, '%', '') AS FLOAT) > 50
ORDER BY TRY_CAST(REPLACE(discount_percentage, '%', '') AS FLOAT) DESC;

-- Q8. Number of Products in Each Category
SELECT
    category,
    COUNT(*) AS Total_Products
FROM AmazonProducts
GROUP BY category
ORDER BY Total_Products DESC;

-- Q9. Average Rating by Category
SELECT
    category,
    ROUND(AVG(TRY_CAST(rating AS FLOAT)), 2) AS Average_Rating
FROM AmazonProducts
GROUP BY category
ORDER BY Average_Rating DESC;

-- Q10. Average Discount Percentage by Category
SELECT
    category,
    ROUND(
        AVG(TRY_CAST(REPLACE(discount_percentage, '%', '') AS FLOAT)),
        2
    ) AS Average_Discount
FROM AmazonProducts
GROUP BY category
ORDER BY Average_Discount DESC;

/*==================== BUSINESS PROBLEMS ====================*/

-- Q11. Average Actual Price by Category
SELECT
    category,
    ROUND(
        AVG(
            TRY_CAST(REPLACE(REPLACE(actual_price,'₹',''),',','') AS FLOAT)
        ),2
    ) AS Average_Actual_Price
FROM AmazonProducts
GROUP BY category
ORDER BY Average_Actual_Price DESC;

-- Q12. Average Discounted Price by Category
SELECT
    category,
    ROUND(
        AVG(
            TRY_CAST(REPLACE(REPLACE(discounted_price,'₹',''),',','') AS FLOAT)
        ),2
    ) AS Average_Discounted_Price
FROM AmazonProducts
GROUP BY category
ORDER BY Average_Discounted_Price DESC;

-- Q13. Categories Having More Than 50 Products
SELECT
    category,
    COUNT(*) AS Total_Products
FROM AmazonProducts
GROUP BY category
HAVING COUNT(*) > 50
ORDER BY Total_Products DESC;

-- Q14. Products with Rating Between 4.0 and 4.5
SELECT
    product_name,
    rating
FROM AmazonProducts
WHERE TRY_CAST(rating AS FLOAT) BETWEEN 4.0 AND 4.5
ORDER BY TRY_CAST(rating AS FLOAT) DESC;

-- Q15. Top 10 Products with Highest Actual Price and Rating Above 4
SELECT TOP 10
    product_name,
    actual_price,
    rating
FROM AmazonProducts
WHERE TRY_CAST(rating AS FLOAT) >= 4
ORDER BY TRY_CAST(REPLACE(REPLACE(actual_price,'₹',''),',','') AS FLOAT) DESC;

-- Q16. Products Having Rating Count Greater Than 10000
SELECT
    product_name,
    rating_count
FROM AmazonProducts
WHERE TRY_CAST(REPLACE(rating_count,',','') AS INT) > 10000
ORDER BY TRY_CAST(REPLACE(rating_count,',','') AS INT) DESC;

-- Q17. Top 10 Products with Highest Price Difference
SELECT TOP 10
    product_name,
    actual_price,
    discounted_price,
    (
        TRY_CAST(REPLACE(REPLACE(actual_price,'₹',''),',','') AS FLOAT)
        -
        TRY_CAST(REPLACE(REPLACE(discounted_price,'₹',''),',','') AS FLOAT)
    ) AS Price_Difference
FROM AmazonProducts
ORDER BY Price_Difference DESC;

-- Q18. Products with Discount Less Than 20%
SELECT
    product_name,
    discount_percentage
FROM AmazonProducts
WHERE TRY_CAST(REPLACE(discount_percentage,'%','') AS FLOAT) < 20
ORDER BY TRY_CAST(REPLACE(discount_percentage,'%','') AS FLOAT);

-- Q19. Products Having Rating Greater Than Average Rating
SELECT
    product_name,
    rating
FROM AmazonProducts
WHERE TRY_CAST(rating AS FLOAT) >
(
    SELECT AVG(TRY_CAST(rating AS FLOAT))
    FROM AmazonProducts
);

-- Q20. Category Wise Highest Rated Product
SELECT
    category,
    MAX(TRY_CAST(rating AS FLOAT)) AS Highest_Rating
FROM AmazonProducts
GROUP BY category
ORDER BY Highest_Rating DESC;

/*==================== ADVANCED SQL ====================*/

-- Q21. Create View for Highly Rated Products

GO
CREATE OR ALTER VIEW vw_HighRatedProducts
AS
SELECT
    product_id,
    product_name,
    category,
    rating,
    rating_count
FROM AmazonProducts
WHERE TRY_CAST(rating AS FLOAT) >= 4.5;
GO

SELECT *
FROM vw_HighRatedProducts;

-- Q22. Create View for Highly Discounted Products

GO
CREATE OR ALTER VIEW vw_HighDiscountProducts
AS
SELECT
    product_name,
    category,
    actual_price,
    discounted_price,
    discount_percentage
FROM AmazonProducts
WHERE TRY_CAST(REPLACE(discount_percentage,'%','') AS FLOAT) >= 50;
GO

SELECT *
FROM vw_HighDiscountProducts;

-- Q23. Rank Products Based on Rating

SELECT
    product_name,
    category,
    rating,
    RANK() OVER(
        ORDER BY TRY_CAST(rating AS FLOAT) DESC
    ) AS Product_Rank
FROM AmazonProducts;

-- Q24. Dense Rank Products Based on Rating

SELECT
    product_name,
    category,
    rating,
    DENSE_RANK() OVER(
        ORDER BY TRY_CAST(rating AS FLOAT) DESC
    ) AS Dense_Product_Rank
FROM AmazonProducts;

-- Q25. Row Number for Products in Each Category

SELECT
    category,
    product_name,
    rating,
    ROW_NUMBER() OVER(
        PARTITION BY category
        ORDER BY TRY_CAST(rating AS FLOAT) DESC
    ) AS Row_Num
FROM AmazonProducts;

-- Q26. Top Rated Product in Each Category

WITH RankedProducts AS
(
    SELECT
        category,
        product_name,
        rating,
        ROW_NUMBER() OVER(
            PARTITION BY category
            ORDER BY TRY_CAST(rating AS FLOAT) DESC
        ) AS rn
    FROM AmazonProducts
)
SELECT
    category,
    product_name,
    rating
FROM RankedProducts
WHERE rn = 1;

-- Q27. Top 3 Highest Rated Products in Each Category

WITH RankedProducts AS
(
    SELECT
        category,
        product_name,
        rating,
        DENSE_RANK() OVER(
            PARTITION BY category
            ORDER BY TRY_CAST(rating AS FLOAT) DESC
        ) AS Ranking
    FROM AmazonProducts
)
SELECT
    category,
    product_name,
    rating
FROM RankedProducts
WHERE Ranking <= 3
ORDER BY category, Ranking;

-- Q28. Product with Maximum Discount in Each Category

WITH DiscountRanking AS
(
    SELECT
        category,
        product_name,
        discount_percentage,
        ROW_NUMBER() OVER(
            PARTITION BY category
            ORDER BY TRY_CAST(REPLACE(discount_percentage,'%','') AS FLOAT) DESC
        ) AS rn
    FROM AmazonProducts
)
SELECT
    category,
    product_name,
    discount_percentage
FROM DiscountRanking
WHERE rn = 1;

-- Q29. Most Reviewed Product in Each Category

WITH ReviewRanking AS
(
    SELECT
        category,
        product_name,
        rating_count,
        ROW_NUMBER() OVER(
            PARTITION BY category
            ORDER BY TRY_CAST(REPLACE(rating_count,',','') AS BIGINT) DESC
        ) AS rn
    FROM AmazonProducts
)
SELECT
    category,
    product_name,
    rating_count
FROM ReviewRanking
WHERE rn = 1;

-- Q30. Top 5 Most Expensive Products

SELECT TOP 5
    product_name,
    actual_price
FROM AmazonProducts
ORDER BY TRY_CAST(REPLACE(REPLACE(actual_price,'₹',''),',','') AS FLOAT) DESC;

/*==================== FINAL BUSINESS ANALYSIS ====================*/

-- Q31. Classify Products Based on Rating

SELECT
    product_name,
    rating,
    CASE
        WHEN TRY_CAST(rating AS FLOAT) >= 4.5 THEN 'Excellent'
        WHEN TRY_CAST(rating AS FLOAT) >= 4.0 THEN 'Good'
        WHEN TRY_CAST(rating AS FLOAT) >= 3.5 THEN 'Average'
        ELSE 'Poor'
    END AS Rating_Category
FROM AmazonProducts;

-- Q32. Classify Products Based on Discount Percentage

SELECT
    product_name,
    discount_percentage,
    CASE
        WHEN TRY_CAST(REPLACE(discount_percentage,'%','') AS FLOAT) >= 70 THEN 'Very High Discount'
        WHEN TRY_CAST(REPLACE(discount_percentage,'%','') AS FLOAT) >= 50 THEN 'High Discount'
        WHEN TRY_CAST(REPLACE(discount_percentage,'%','') AS FLOAT) >= 30 THEN 'Medium Discount'
        ELSE 'Low Discount'
    END AS Discount_Category
FROM AmazonProducts;

-- Q33. Category-wise Average Rating

SELECT
    category,
    ROUND(AVG(TRY_CAST(rating AS FLOAT)),2) AS Average_Rating
FROM AmazonProducts
GROUP BY category
ORDER BY Average_Rating DESC;

-- Q34. Category-wise Total Reviews

SELECT
    category,
    SUM(TRY_CAST(REPLACE(rating_count,',','') AS BIGINT)) AS Total_Reviews
FROM AmazonProducts
GROUP BY category
ORDER BY Total_Reviews DESC;

-- Q35. Category-wise Average Discount

SELECT
    category,
    ROUND(AVG(TRY_CAST(REPLACE(discount_percentage,'%','') AS FLOAT)),2) AS Average_Discount
FROM AmazonProducts
GROUP BY category
ORDER BY Average_Discount DESC;

-- Q36. Products with Above Average Rating

SELECT
    product_name,
    category,
    rating
FROM AmazonProducts
WHERE TRY_CAST(rating AS FLOAT) >
(
    SELECT AVG(TRY_CAST(rating AS FLOAT))
    FROM AmazonProducts
);

-- Q37. Products with Above Average Discount

SELECT
    product_name,
    category,
    discount_percentage
FROM AmazonProducts
WHERE TRY_CAST(REPLACE(discount_percentage,'%','') AS FLOAT) >
(
    SELECT AVG(TRY_CAST(REPLACE(discount_percentage,'%','') AS FLOAT))
    FROM AmazonProducts
);

-- Q38. Top 10 Most Popular Products

SELECT TOP 10
    product_name,
    rating,
    rating_count
FROM AmazonProducts
ORDER BY TRY_CAST(REPLACE(rating_count,',','') AS BIGINT) DESC;

-- Q39. Top 10 Best Value for Money Products

SELECT TOP 10
    product_name,
    actual_price,
    discounted_price,
    discount_percentage,
    rating
FROM AmazonProducts
ORDER BY
TRY_CAST(REPLACE(discount_percentage,'%','') AS FLOAT) DESC,
TRY_CAST(rating AS FLOAT) DESC;

-- Q40. Final Business Summary

SELECT
    COUNT(*) AS Total_Products,
    COUNT(DISTINCT category) AS Total_Categories,
    ROUND(AVG(TRY_CAST(rating AS FLOAT)),2) AS Average_Rating,
    ROUND(AVG(TRY_CAST(REPLACE(discount_percentage,'%','') AS FLOAT)),2) AS Average_Discount,
    MAX(TRY_CAST(REPLACE(REPLACE(actual_price,'₹',''),',','') AS FLOAT)) AS Highest_Price,
    MIN(TRY_CAST(REPLACE(REPLACE(actual_price,'₹',''),',','') AS FLOAT)) AS Lowest_Price
FROM AmazonProducts;