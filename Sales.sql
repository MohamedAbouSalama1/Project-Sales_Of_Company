Select * From Customers;

Select * From Products;

Select * From Fact_Table;

-------------------

Select Region , Salesperson , CustomerID From Customers;

-------------------

Select Count(*) As Number_Of_Customer  From Customers;

-------------------

Select  Region , Count(*) As Number_Of_Customer  From Customers 
Group By Region;

-------------------

Select  ProductName , Max(UnitPrice) As Max_Price  From Products
Group By ProductName;

-------------------

Select  ProductName , Min(UnitPrice) As Min_Price  From Products
Group By ProductName;

-------------------

Select ProductName , Quantity From Products;

-------------------

Select ProductName ,Count(*) As Quanty_Of_Product From Products
Group By ProductName 
Order By Count(*) Desc;

-------------------

Select  ProductName , UnitPrice From Products;

-------------------

Select  ProductName , UnitPrice From Products
Group By ProductName,UnitPrice;

--------------------

Select  ProductName , UnitPrice,Count(*) Over (Partition By ProductName ) As Quantity
From Products;

--------------------

Select  ProductName , Discount*UnitPrice As Fact_Price From Products;

--------------------

Select  ProductName  ,Discount*UnitPrice As Fact_Price  From Products;

--------------------

Create View  Fact_Price  As

Select Discount*UnitPrice As Fact_Price  From Products;

--------------------

Select CustomerID , Quantity , UnitPrice , SaleDate From Fact_Table;

--------------------

Select C.CustomerID , B.ProductName, B.Quantity , F.UnitPrice 

From Customers C

Join Fact_Table F

On F.CustomerID = C.CustomerID 

join Products B 

on F.ProductID = B.ProductID ;

--------------------

Select C.Salesperson ,  B.ProductName , F.UnitPrice * F. Quantity As Fact_Price
From Customers C Left Join Fact_Table F On F.CustomerID = C.CustomerID ;

--------------------

Select C.Salesperson ,  B.ProductName , F.UnitPrice * F. Quantity As Fact_Price
From Customers C Left Join Fact_Table F On F.CustomerID = C.CustomerID ;

--------------------

Select C.Salesperson , B.ProductName , F.UnitPrice
From Customers C Join Fact_Table F On F.CustomerID = C.CustomerID
Left Join  Products B on  F.ProductID = B.ProductID ;



