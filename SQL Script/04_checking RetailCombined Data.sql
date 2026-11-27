-- confirm the conversion worked cleanly

SELECT Count(*) as Totalrows FROM [dbo].[RetailCombined];

select count(*) as failed_Dates from dbo.RetailCombined where Invoice is null;

select count(*) as failed_prices from dbo.RetailCombined where Price is null;


-- check 1: missing customerID
select count(*) as missing_customerID from dbo.RetailCombined where Customer_ID is null;

-- check 2: negative or zero Quantity 
select count(*) as negative_Qy
from dbo.RetailCombined where Quantity <=0;

--check 3: missing Description
Select count(*) as MissingDescription 
from dbo.RetailCombined
where Description is null;

-- check 4; Exact duplicate rows 
select Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country, 
	count(*) as ExactDuplicateCount
from dbo.RetailCombined 
Group by Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
Having Count(*) >1;