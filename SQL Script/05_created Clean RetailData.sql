-- deduplicate and produce the final cleaned table 
with debuped as (
	select *, 
		ROW_NUMBER() OVER(
			partition by Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
			Order by (Select Null)
		) as RowNum
	from dbo.RetailCombined
)
select Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country, SourceSheet
into dbo.RetailCleaned 
from debuped
where RowNum = 1;

Select * from dbo.RetailCleaned;