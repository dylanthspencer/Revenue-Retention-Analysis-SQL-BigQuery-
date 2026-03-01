SELECT
  COUNT(DISTINCT InvoiceNo) AS total_orders,
  COUNT(DISTINCT CustomerID) AS total_customers,
  SUM(TotalPrice) AS total_revenue,
  ROUND(SUM(TotalPrice) / COUNT(DISTINCT InvoiceNo), 2) AS avg_order_value
FROM `retail-segmentation-analysis.retail_analysis.online_retail_clean`;












/*
SELECT
  FORMAT_TIMESTAMP('%Y-%m', InvoiceTS) AS month,
  SUM(TotalPrice) AS monthly_revenue,
  COUNT(DISTINCT InvoiceNo) AS monthly_orders
FROM `retail-segmentation-analysis.retail_analysis.online_retail_clean`
GROUP BY month
ORDER BY month;




*/




/*
SELECT
  Country,
  SUM(TotalPrice) AS revenue,
  COUNT(DISTINCT CustomerID) AS customers
FROM `retail-segmentation-analysis.retail_analysis.online_retail_clean`
GROUP BY Country
ORDER BY revenue DESC;




*/




/*
SELECT
  Description,
  SUM(TotalPrice) AS revenue,
  SUM(Quantity) AS units_sold
FROM `retail-segmentation-analysis.retail_analysis.online_retail_clean`
GROUP BY Description
ORDER BY revenue DESC
LIMIT 10;




*/