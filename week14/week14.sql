-- INSERT

-- Q1. Insert a new category called 'Electronics'.
INSERT INTO Categories (CategoryName,Description)
VALUES('Electronics', 'Electronic DEvices');

Select * from Categories ;

-- Q2. Insert a new supplier named 'Tech Supplies' from Germany.

INSERT INTO Suppliers(SupplierID,SupplierName,
ContactName,Address,City,PostalCode,Country,Phone)
VALUES(31, 'Tech Supplies', "null", "null","null","null", "Germany", "null")
 
 
 Select * from Suppliers Where SupplierID = 31;



-- Q3. Insert a new order for customer Alfreds Futterkiste handled by employee 1.

INSERT INTO Orders(OrderID,CustomerID,EmployeeID,OrderDate,ShipperID)
VALUES(10445,
	Select CustomerID from Customers WHERE CustomerName='Alfreds Futterkiste',1,CURDATE(),3)
    
Select * from Orders WHERE OrderID =10445    


-- UPDATE

-- Q4. Update the country of customer 'Around the Horn' to 'Sweden'.
UPDATE Customers
SET Country = 'Sweden',City= 'Stockholm'
where CustomerName = 'Around the Horn' AND CustomerID = 4;

SELECT CustomerID,CustomerName,City,Country
from Customers where CustomerID= 4;



-- Q5. Increase the price of all products in the Dairy Products category by 100%.

Update Products
Set Price=Price *2 
where CategoryID=
		(Select CategoryID from Categories 
        where CategoryName= 'Dairy Products');
        
Select ProductID,ProductName, Price from Products where CategoryID=4;

-- DELETE

-- Q6. Delete the category 'Electronics'.
Set SQL_SAFE_UPDATES=0;
Delete from Categories
where CategoryName = 'Electronics';




-- Q7. Delete orders for CustomerID = 69.

Select CustomerID,CustomerName,City,Country
from Customers where CustomerID = 69;

select o.OrderID,o.OrderDate,COUNT(od.OrderDetailID)  AS DetailRows
from  Orders o 
join OrderDetails od ON od.OrderID = o.OrderID
where o.CustomerID =69
Group by o.OrderID,o.OrderDate;

delete od from OrderDetails od
join Orders o on od.OrderID = o.OrderID
where o.CustomerID = 69;

delete from Orders where CustomerID=69;




