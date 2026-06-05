-- SQL Queries for Stock Market Data Analytics Project

-- 1. Top 5 stocks by average closing price
SELECT Stock, AVG(Close) AS Avg_Close
FROM stocks
GROUP BY Stock
ORDER BY Avg_Close DESC
LIMIT 5;

-- 2. Stock with highest closing price
SELECT Stock, MAX(Close) AS Highest_Close
FROM stocks
GROUP BY Stock
ORDER BY Highest_Close DESC;

-- 3. Stock with lowest closing price
SELECT Stock, MIN(Close) AS Lowest_Close
FROM stocks
GROUP BY Stock
ORDER BY Lowest_Close ASC;

-- 4. Total trading volume per stock
SELECT Stock, SUM(Volume) AS Total_Volume
FROM stocks
GROUP BY Stock
ORDER BY Total_Volume DESC;

-- 5. Average daily return by stock
SELECT Stock, AVG(Daily_Return) AS Avg_Daily_Return
FROM stocks
GROUP BY Stock
ORDER BY Avg_Daily_Return DESC;

-- 6. Most volatile stocks
SELECT Stock, AVG(Volatility) AS Avg_Volatility
FROM stocks
GROUP BY Stock
ORDER BY Avg_Volatility DESC;

-- 7. Monthly average closing price
SELECT Stock, MONTH(Date) AS Month, AVG(Close) AS Avg_Close
FROM stocks
GROUP BY Stock, Month
ORDER BY Stock, Month;

-- 8. Yearly total trading volume
SELECT Stock, YEAR(Date) AS Year, SUM(Volume) AS Total_Volume
FROM stocks
GROUP BY Stock, Year
ORDER BY Stock, Year;

-- 9. Stock price difference between High and Low per day
SELECT Date, Stock, High - Low AS Daily_Price_Range
FROM stocks
ORDER BY Date, Stock;

-- 10. Days with closing price higher than opening price
SELECT Date, Stock, Close, Open
FROM stocks
WHERE Close > Open
ORDER BY Date;

-- 11. Days with highest daily return
SELECT Date, Stock, Daily_Return
FROM stocks
ORDER BY Daily_Return DESC
LIMIT 10;

-- 12. 7-day moving average (window function example)
SELECT Stock, Date, AVG(Close) OVER (PARTITION BY Stock ORDER BY Date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS MA_7
FROM stocks;

-- 13. Top 5 stocks by volatility
SELECT Stock, AVG(Volatility) AS Avg_Volatility
FROM stocks
GROUP BY Stock
ORDER BY Avg_Volatility DESC
LIMIT 5;

-- 14. Average monthly volatility
SELECT Stock, YEAR(Date) AS Year, MONTH(Date) AS Month, AVG(Volatility) AS Avg_Monthly_Volatility
FROM stocks
GROUP BY Stock, Year, Month
ORDER BY Stock, Year, Month;

-- 15. Count of days stock price increased
SELECT Stock, COUNT(*) AS Days_Price_Up
FROM stocks
WHERE Close > Open
GROUP BY Stock;

-- 16. Count of days stock price decreased
SELECT Stock, COUNT(*) AS Days_Price_Down
FROM stocks
WHERE Close < Open
GROUP BY Stock;

-- 17. Average closing price on high-volume days (>400,000 shares)
SELECT Stock, AVG(Close) AS Avg_Close_HighVolume
FROM stocks
WHERE Volume > 400000
GROUP BY Stock;

-- 18. Top 5 highest trading volume days
SELECT Date, Stock, Volume
FROM stocks
ORDER BY Volume DESC
LIMIT 5;

-- 19. Average closing price per year
SELECT Stock, YEAR(Date) AS Year, AVG(Close) AS Avg_Yearly_Close
FROM stocks
GROUP BY Stock, Year
ORDER BY Stock, Year;

-- 20. Correlation approximation: Weighted return by stock
SELECT Stock, AVG(Daily_Return * Volume) / AVG(Volume) AS Weighted_Return
FROM stocks
GROUP BY Stock
ORDER BY Weighted_Return DESC;