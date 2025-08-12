use HotelDatabase

select * from CUSTOMERS;
select * from ORDERS;

-- Find the customer who spent the maximum total amount


SELECT CustomerId, FirstName, LastName, Email FROM CUSTOMERS 
WHERE  CustomerId = (
	SELECT tOP 1 CustomerId FROM ORDERS GROUP BY CustomerId ORDER BY SUM(TotalAmount) DESC

)

---Show each customer with their total orders using a correlated subquery.

SELECT C.CustomerId, C.FirstName, C.LastName,
       (SELECT COUNT(*) 
        FROM Orders O 
        WHERE O.CustomerId = C.CustomerId) AS TotalOrders
FROM Customers C;

--- Find customers who have placed at least one order.

SELECT *
FROM Customers
WHERE CustomerId IN (
    SELECT DISTINCT CustomerId
    FROM Orders
);

--- Find customers who have orders worth more than 2000.

SELECT *
FROM Customers C
WHERE EXISTS (
    SELECT 1
    FROM Orders O
    WHERE O.CustomerId = C.CustomerId
      AND O.TotalAmount > 2000
);


--- Find the customer with the highest single order value.

SELECT FirstName, LastName
FROM Customers
WHERE CustomerId = (
    SELECT CustomerId
    FROM Orders
    WHERE TotalAmount = (
        SELECT MAX(TotalAmount)
        FROM Orders
    )
);


