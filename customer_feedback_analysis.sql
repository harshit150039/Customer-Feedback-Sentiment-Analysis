USE customer_feedback_analysis;

CREATE TABLE customer_feedback (
    Clothing_ID INT,
    Age INT,
    Title TEXT,
    Review_Text TEXT,
    Rating INT,
    Recommended_IND INT,
    Positive_Feedback_Count INT,
    Division_Name VARCHAR(100),
    Department_Name VARCHAR(100),
    Class_Name VARCHAR(100),
    Sentiment VARCHAR(20)
);

DESCRIBE customer_feedback;

USE customer_feedback_analysis;

SELECT COUNT(*) AS Total_Records
FROM customer_feedback;

SELECT *
FROM customer_feedback
LIMIT 10;

SELECT COUNT(*) AS Total_Reviews
FROM customer_feedback;

SELECT ROUND(AVG(Rating), 2) AS Average_Rating
FROM customer_feedback;

SELECT
    Sentiment,
    COUNT(*) AS Total_Reviews
FROM customer_feedback
GROUP BY Sentiment
ORDER BY Total_Reviews DESC;

SELECT
    Sentiment,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_feedback),
        2
    ) AS Percentage
FROM customer_feedback
GROUP BY Sentiment
ORDER BY Percentage DESC;

SELECT
    Rating,
    COUNT(*) AS Total_Reviews
FROM customer_feedback
GROUP BY Rating
ORDER BY Rating;

SELECT
    Department_Name,
    COUNT(*) AS Total_Reviews
FROM customer_feedback
GROUP BY Department_Name
ORDER BY Total_Reviews DESC;

SELECT
    Department_Name,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM customer_feedback
GROUP BY Department_Name
ORDER BY Average_Rating DESC;

SELECT
    Department_Name,
    Sentiment,
    COUNT(*) AS Total_Reviews
FROM customer_feedback
GROUP BY Department_Name, Sentiment
ORDER BY Department_Name, Total_Reviews DESC;

SELECT
    Class_Name,
    COUNT(*) AS Total_Reviews
FROM customer_feedback
GROUP BY Class_Name
ORDER BY Total_Reviews DESC;

SELECT
    Class_Name,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM customer_feedback
GROUP BY Class_Name
ORDER BY Average_Rating DESC;

SELECT
    Class_Name,
    Sentiment,
    COUNT(*) AS Total_Reviews
FROM customer_feedback
GROUP BY Class_Name, Sentiment
ORDER BY Class_Name, Total_Reviews DESC;

SELECT
    Recommended_IND,
    COUNT(*) AS Total_Customers
FROM customer_feedback
GROUP BY Recommended_IND;

SELECT
    Recommended_IND,
    COUNT(*) AS Total_Customers,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_feedback),
        2
    ) AS Percentage
FROM customer_feedback
GROUP BY Recommended_IND;

SELECT
    Recommended_IND,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM customer_feedback
GROUP BY Recommended_IND;

SELECT
    Rating,
    Sentiment,
    COUNT(*) AS Total_Reviews
FROM customer_feedback
GROUP BY Rating, Sentiment
ORDER BY Rating, Sentiment;

SELECT
    Sentiment,
    COUNT(*) AS Total_Reviews,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM customer_feedback
GROUP BY Sentiment
ORDER BY Average_Rating DESC;

SELECT
    Sentiment,
    Recommended_IND,
    COUNT(*) AS Total_Customers
FROM customer_feedback
GROUP BY Sentiment, Recommended_IND
ORDER BY Sentiment, Recommended_IND;

SELECT
    Clothing_ID,
    COUNT(*) AS Total_Reviews,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM customer_feedback
GROUP BY Clothing_ID
ORDER BY Total_Reviews DESC
LIMIT 10;