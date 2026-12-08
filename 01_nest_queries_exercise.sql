-- 1. The most expensive product is Cte de Blaye
SELECT productname, unitprice 
FROM products
WHERE unitprice = (SELECT MAX(unitprice) FROM products);
-- 2.
SELECT orderid, shipname, shipaddress
FROM orders
WHERE shipvia = (SELECT shipperid FROM shippers WHERE companyname like "%federal shipping%" );
-- 3.
SELECT orderid 
FROM `order details`
WHERE productid = (SELECT productid FROM products WHERE productname like "%sasquatch ale%");
-- 4. Janet Leverling sold order 10266
SELECT lastname, firstname 
FROM employees
WHERE employeeid = (SELECT employeeid from orders WHERE orderid = 10266);
-- 5. Wartian Herkku bought order 10266.
SELECT companyname
FROM customers
WHERE customerid = (SELECT customerid from orders WHERE orderid = 10266);