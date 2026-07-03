--Query for products
SELECT	Product_ID,
		Product_Name,
		Category_ID
FROM dbo.products;

--Query for countries
SELECT	Country_ID,
		Country_Name,
		Region_ID
FROM dbo.countries;

--Query for product_categories
SELECT	Category_ID,
		Category_Name
FROM product_categories;

--Query for regions
SELECT	Region_ID,
		Region_Name
FROM dbo.regions;

--Query for time
SELECT	CONVERT(Date, Order_date) as timeID,
		DATEPART(Year, Order_date) as [year],
		DATEPART(Month, Order_date) as [month],
		DATEPART(Quarter, Order_date) as [quarter],
		DATEPART(Week, Order_date) as [week],
		DATENAME(Weekday, Order_date) as [week_day],
		CASE
			WHEN DATEPART(Month, Order_date) <= 6 THEN 1 
			ELSE 2
		END AS semester
FROM dbo.orders;

--Query for fact_profit
SELECT	oi.Product_ID,
		loc.Country_ID,
		CONVERT(Date, o.Order_date) AS Date_ID,
		p.Standard_cost AS Unit_cost,
		oi.Unit_price,
		oi.Quantity,
		( oi.Unit_price - p.Standard_cost ) * oi.Quantity AS Profit
FROM dbo.order_items oi
INNER JOIN dbo.orders o
	ON oi.Order_ID = o.Order_ID
INNER JOIN dbo.products p
	ON oi.Product_ID = p.Product_ID
INNER JOIN dbo.inventories inv
	ON inv.Product_ID = oi.Product_ID
INNER JOIN dbo.warehouses w
	ON w.Warehouse_ID = inv.Warehouse_ID
INNER JOIN dbo.locations loc
	ON loc.Location_ID = w.Location_ID;