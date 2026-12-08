-- 1. The most expensive product is Cte de Blaye
SELECT productname, unitprice 
FROM products
WHERE unitprice = (SELECT MAX(unitprice) FROM products);