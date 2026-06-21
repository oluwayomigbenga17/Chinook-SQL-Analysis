SELECT 
    Customer.FirstName || ' ' || Customer.LastName AS Customer_Name,
    Customer.Country,
    SUM(Invoice.Total) AS Total_Spent
FROM Customer
JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId
GROUP BY Customer.CustomerId
ORDER BY Total_Spent DESC
LIMIT 10;