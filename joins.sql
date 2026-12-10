USE northwind;

-- 1. Products with category names
SELECT Products.ProductID,
       Products.ProductName,
       Products.UnitPrice,
       Categories.CategoryName
FROM Products
         INNER JOIN Categories
                    ON Products.CategoryID = Categories.CategoryID
ORDER BY Categories.CategoryName, Products.ProductName;

-- 2. Products over $75 with supplier names
SELECT Products.ProductID,
       Products.ProductName,
       Products.UnitPrice,
       Suppliers.CompanyName
FROM Products
         JOIN Suppliers
              ON Products.SupplierID = Suppliers.SupplierID
WHERE Products.UnitPrice > 75
ORDER BY Products.ProductName;

-- 3. Products with categories and suppliers
SELECT Products.ProductID,
       Products.ProductName,
       Products.UnitPrice,
       Categories.CategoryName,
       Suppliers.CompanyName
FROM Products
         JOIN Categories
              ON Products.CategoryID = Categories.CategoryID
         JOIN Suppliers
              ON Products.SupplierID = Suppliers.SupplierID
ORDER BY Products.ProductName;

-- 4. Most expensive products and their categories
SELECT Products.ProductName,
       Categories.CategoryName
FROM Products
         JOIN Categories
              ON Products.CategoryID = Categories.CategoryID
WHERE Products.UnitPrice = (
    SELECT MAX(UnitPrice)
    FROM Products
);

-- 5. Orders shipped to Germany
SELECT Orders.OrderID,
       Orders.ShipName,
       Orders.ShipAddress,
       Shippers.CompanyName
FROM Orders
         JOIN Shippers
              ON Orders.ShipVia = Shippers.ShipperID
WHERE Orders.ShipCountry = 'Germany';

-- 6. Orders containing Sasquatch Ale
SELECT Orders.OrderID,
       Orders.OrderDate,
       Orders.ShipName,
       Orders.ShipAddress
FROM Orders
         JOIN `order details`
              ON Orders.OrderID = `order details`.OrderID
         JOIN Products
              ON `order details`.ProductID = Products.ProductID
WHERE Products.ProductName = 'Sasquatch Ale';