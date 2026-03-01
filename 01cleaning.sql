CREATE OR REPLACE TABLE `retail-segmentation-analysis.retail_analysis.online_retail_clean` AS


WITH base AS (
 SELECT
   InvoiceNo,
   StockCode,
   Description,
   Quantity,
   InvoiceDate AS InvoiceTS,
   UnitPrice,
   CAST(CustomerID AS STRING) AS CustomerID,
   Country,
   Quantity * UnitPrice AS TotalPrice
 FROM `retail-segmentation-analysis.retail_analysis.online_retail_raw`
)


SELECT DISTINCT *
FROM base
WHERE
 InvoiceNo NOT LIKE 'C%' 
 AND Quantity > 0    
 AND UnitPrice > 0       
 AND CustomerID IS NOT NULL;