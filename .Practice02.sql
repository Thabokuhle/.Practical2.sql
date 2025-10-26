--q1 List all orders with customer name and product name.Expected output: orderid, orderdate, customername, productname,quantity.
--------------------------------------------
SELECT O.ORDERID,
O.ORDERDATE,
C.CUSTOMERNAME,
P.PRODUCTNAME,
OD.QUANTITY
FROM PRACTICE2.DATASET2.ORDERS
AS O INNER JOIN CUSTOMERS AS C ON O.CUSTOMERID =C.CUSTOMERID INNER JOIN ORDERS AS OD ON O.ORDERID =OD.ORDERID INNER JOIN PRODUCTS AS P ON OD.PRODUCTID = P.PRODUCTID;
--------------------------------------------
--Q2 Wich customer have at least placed one order.
--Expected column: customerid, customername, country, orderid, orderdate.
--------------------------------------------
SELECT C.CUSTOMERID,
C.CUSTOMERNAME,
C.COUNTRY,
O.ORDERID,
O.ORDERDATE
FROM PRACTICE2.DATASET2.CUSTOMERS AS C INNER JOIN PRACTICE2.DATASET2.ORDERS AS O ON C.CUSTOMERID = O.CUSTOMERID;
--------------------------------------------
--Q3 List all customers and orders that they may have placed, including customers who have not made any orders.
--Expected column: customerdi, customernamee, country, orderid, oerderdate, productid, quantity.
-------------------------------------------
SELECT
C.CUSTOMERID,
C.CUSTOMERNAME,
C.COUNTRY,
O.ORDERID,
O.ORDERDATE,
O.PRODUCTID,
O.QUANTITY
FROM PRACTICE2.DATASET2.CUSTOMERS AS C
LEFT JOIN PRACTICE2.DATASET2.ORDERS AS O ON C.CUSTOMERID = C.CUSTOMERID;
--------------------------------------------
--Q4 List all product and how many times each was ordered(if any).
--Expected output; productid, prductname, totalorders.
--------------------------------------------
SELECT
P.PRODUCTID,
P.PRODUCTNAME
COUNT (O.ORDERID) AS TOTALORDERS,
COALESCE(SUM(O.QUANTITY), 0)AS TOTALQUANTITYSOLD
FROM PRACTICE2.DATASET2.PRODUCTS
LEFT JOIN PRACTICE2.DATASET2.ORDERS
ON P.PRODUCTID = O.PRODUCTID
GROUP BY 
P.PRODUCTID,
P.PRODUCTNAME
ORDER BY 
P.PRODUCTID;
--------------------------------------------
--Q5 Find all orders along with product details, including any products that might not have been ordered.
--Extected output column. orderid, orderdate, productid, productname, price, quantity.
--------------------------------------------
SELECT
O.ORDERID,
O.ORDERDATE,
P.PRODUCTID,
P.PRODUCTNAME,
P.PRICE,
O.QUANTITY
FROM PRACTICE2.DATASET2.ORDERS AS O
RIGHT JOIN PRACTICE2.DATASET2.PRODUCTS AS P
ON O.PRODUCTID = P.PRODUCTID
ORDER BY P.PRODUCTID;
--------------------------------------------
--Q6 Which customers have made orders, and including customes even if they have never placed an order.
--Expected column: Customerid, customername, country, orderid, orderdate,productid, quantity.
--------------------------------------------
SELECT
C.CUSTOMERID,
C.CUSTOMERNAME,
C.COUNTRY,
O.ORDERID,
O.ORDERDATE,
O.PRODUCTID,
O.QUANTITY
FROM PRACTICE2.DATASET2.ORDERS AS O
RIGHT JOIN PRACTICE2.DATASET2.CUSTOMERS AS C
ON O.CUSTOMERID = C.CUSTOMERID
ORDER BY C.CUSTOMERID;
--------------------------------------------
--Q8 list all customers and orders, showing NULLS where customers have not ordered or where orders have no customer infor.
--------------------------------------------
SELECT
C.CUSTOMERID,
C.CUSTOMERNAME,
C.COUNTRY,
O.ORDERID,
O.ORDERDATE,
O.PRODUCTID,
O.QUANTITY
FROM PRACTICE2.DATASET2.CUSTOMERS AS C
FULL OUTER JOIN PRACTICE2.DATASET2.ORDERS AS O ON C.CUSTOMERID = O.CUSTOMERID
ORDER BY C.CUSTOMERID;
