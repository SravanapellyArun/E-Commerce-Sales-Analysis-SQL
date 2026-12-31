
------------************** 2.E-COMMERCE SALES ANALYSIS ***************------------

--TABLE:
SELECT * FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset]

--TOTAL REVENUE
SELECT sum(Total_sales) as Total_Revenue FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset]

--ORDER COUNT & QUANTITY SOLD
SELECT Count(customer_id) as Count_of_order, sum(quantity) as Total_quantity FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset]

---AGGREGATION FUNSTIONS

--SUM
SELECT SUM(Total_sales) as TOTAL_SALES FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset]

--COUNT
SELECT COUNT(customer_id) as TOTAL_ORDERS FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset]

--MIN
SELECT MIN(unit_price) as MIN_UNIT_PRICE FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset]

--MAX
SELECT MAX(unit_price) as MAX_UNIT_PRICE FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset]

--AVG
SELECT AVG(Total_sales) as AVG_Total_Sales FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset]


--Group results by product, category, customer and month.

--BY PRODUCT
SELECT product_name,sum(Total_sales)  as total_sales_by_product_name FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset] group by product_name

--BY CATEGORY
SELECT category,sum(Total_sales)  as total_sales_by_category FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset] group by category

--BY CUSTOMER
SELECT customer_name,sum(Total_sales)  as total_sales_by_customer_name FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset] group by customer_name

--BY MONTH
SELECT datename(month,order_date) as month_wise,sum(Total_sales)  as total_sales_by_month FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset] group by datename(month,order_date)

--Group results by product, category, customer and month.
SELECT product_name,category,customer_id,datename(month,order_date) as _monthname,Sum(Total_sales) as total_sales FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset] GROUP BY product_name,category,customer_id,order_date


--GROUP BY & HAVING BY
--Use GROUP BY and HAVING to identify top-performing categories.
SELECT category,sum(Total_sales)  as total_sales_by_Category FROM [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset] group by category,Total_sales having sum(Total_sales) > (select avg(Total_sales) from [Final_projetcs(5)].[dbo].[02_Ecommerce_Single_Dataset]) order by total_sales_by_Category desc





