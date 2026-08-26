SHOW TABLES;

USE Chinook;
SELECT* FROM Customer;

SELECT CustomerId, FirstName,LastName,Country From Customer WHERE Country = 'USA';

SELECT
    TrackId,
    Name,
    UnitPrice
FROM Track
ORDER BY UnitPrice DESC;

SELECT
    Country,
    COUNT(*) AS CustomerCount
FROM Customer
GROUP BY Country
ORDER BY CustomerCount DESC;

SELECT
    g.Name AS Genre,
    COUNT(t.TrackId) AS NumberOfTracks,
    ROUND(AVG(t.UnitPrice), 2) AS AveragePrice
FROM Genre g
INNER JOIN Track t
    ON g.GenreId = t.GenreId
GROUP BY g.GenreId, g.Name
ORDER BY AveragePrice DESC;

SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    ROUND(SUM(i.Total), 2) AS TotalSpent
FROM Customer c
INNER JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId, c.FirstName, c.LastName
ORDER BY TotalSpent DESC;

SELECT
    t.TrackId,
    t.Name AS TrackName,
    SUM(il.Quantity) AS TotalQuantity
FROM Track t
INNER JOIN InvoiceLine il
    ON t.TrackId = il.TrackId
GROUP BY t.TrackId, t.Name
ORDER BY TotalQuantity DESC
LIMIT 10;

SELECT
    c.Country,
    ROUND(SUM(i.Total), 2) AS TotalRevenue
FROM Customer c
INNER JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY c.Country
ORDER BY TotalRevenue DESC;

SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    i.InvoiceId
FROM Customer c
INNER JOIN Invoice i
    ON c.CustomerId = i.CustomerId;
    
SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    i.InvoiceId
FROM Customer c
LEFT JOIN Invoice i
    ON c.CustomerId = i.CustomerId;

SELECT COUNT(*) AS InnerJoinRows
FROM Customer c
INNER JOIN Invoice i
    ON c.CustomerId = i.CustomerId;
SELECT COUNT(*) AS LeftJoinRows
FROM Customer c
LEFT JOIN Invoice i
    ON c.CustomerId = i.CustomerId;
    
SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    ROUND(SUM(i.Total), 2) AS TotalSpent,
    CASE
        WHEN SUM(i.Total) >= 100 THEN 'High Value'
        WHEN SUM(i.Total) >= 50 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS CustomerSegment
FROM Customer c
INNER JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId, c.FirstName, c.LastName
ORDER BY TotalSpent DESC;

SELECT
    TrackId,
    Name,
    UnitPrice
FROM Track
WHERE UnitPrice >
(
    SELECT AVG(UnitPrice)
    FROM Track
)
ORDER BY UnitPrice DESC;

SELECT
    c.CustomerId,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    ROUND(SUM(i.Total), 2) AS TotalSpent
FROM Customer c
INNER JOIN Invoice i
    ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId, c.FirstName, c.LastName
HAVING SUM(i.Total) >
(
    SELECT AVG(CustomerTotal)
    FROM
    (
        SELECT
            CustomerId,
            SUM(Total) AS CustomerTotal
        FROM Invoice
        GROUP BY CustomerId
    ) AS CustomerSpending
)
ORDER BY TotalSpent DESC;

WITH MonthlySales AS
(
    SELECT
        DATE_FORMAT(InvoiceDate, '%Y-%m') AS SalesMonth,
        SUM(Total) AS Revenue
    FROM Invoice
    GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
)
SELECT
    SalesMonth,
    ROUND(Revenue, 2) AS Revenue
FROM MonthlySales
ORDER BY SalesMonth;

SELECT
    ar.ArtistId,
    ar.Name AS ArtistName,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS Revenue
FROM Artist ar
INNER JOIN Album al
    ON ar.ArtistId = al.ArtistId
INNER JOIN Track t
    ON al.AlbumId = t.AlbumId
INNER JOIN InvoiceLine il
    ON t.TrackId = il.TrackId
GROUP BY ar.ArtistId, ar.Name
ORDER BY Revenue DESC
LIMIT 10;