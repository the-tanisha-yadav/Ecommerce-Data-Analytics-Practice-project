--check Row counts after import

select count(*)as rows2009_2010 from dbo.[Years 2009 - 2010];
select count(*)as rows2010_2011 from dbo.[Year 2010 - 2011];


--combine both years and convert types safely
select 
	Invoice, stockcode, description, Quantity,

CoalESCE(
	TRY_Convert(datetime2, InvoiceDate, 120),
	TRY_CONVERT(datetime2, InvoiceDate, 105)
) as InvoiceDate,

	TRY_CONVERT(decimal(10,2), Price) as price,
	Customer_ID, Country, '2009-2010' as Sourcesheet
INTO dbo.Retailcombined
from dbo.[Years 2009 - 2010]

union all 

select 
	Invoice, Stockcode, Description, Quantity,
	COALESCE(
		TRY_CONVERT(datetime2, InvoiceDate, 120),
		TRY_CONVERT(datetime2, InvoiceDate, 105)
	)as InvioceDate,
	TRY_CONVERT(decimal(10,2), price) as price,
	Customer_id, Country, '2010-2011' as SourceSheet
from dbo.[Year 2010 - 2011];


--comfirm the conversion worked cleanly
select count(*)as Total_rows from dbo.RetailCombined;
select count(*) as failed_dates from dbo.RetailCombined where InvoiceDate is null;
select count(*) as failed_price from dbo.RetailCombined where Price is null;



--check 1 - missing customer id 
select count(*) as Missing_Customerid
from dbo.RetailCombined where Customer_ID is null;



--check 2 - negative or zero quntity
select count(*) as Negative_Qty
from dbo.RetailCombined where Quantity <= 0;



--check 3 - Missing decription
select count(*) as Missing_Description
from dbo.RetailCombined 
where description is null;



--check 4 - exact duplicate rows
select Invoice, Stockcode, Description , Quantity, InvoiceDate, Price, Customer_ID, Country,
		count(*) as Exactdupecount
from dbo.RetailCombined
group by Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
having count(*) >1;



--duplicate and produce the final cleaned table
with deduped as (
	select *, ROW_NUMBER()over (
		PARTITION BY Invoice, StockCode, InvoiceDate, Description, Quantity, Customer_ID, Country
		ORDER BY (select null)
	) as RowNum
	from dbo.RetailCombined
)
select Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country, SourceSheet
INTO dbo.RetailCleaned
from deduped
where RowNum = 1;


select * from dbo.RetailCleaned;
