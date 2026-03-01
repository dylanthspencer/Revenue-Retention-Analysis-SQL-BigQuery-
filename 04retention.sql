WITH customer_metrics AS (
  SELECT
    CustomerID,
    SUM(TotalPrice) AS revenue,
    DATE_DIFF(
      (SELECT MAX(DATE(InvoiceTS))
       FROM `retail-segmentation-analysis.retail_analysis.online_retail_clean`),
      DATE(MAX(InvoiceTS)),
      DAY
    ) AS recency_days
  FROM `retail-segmentation-analysis.retail_analysis.online_retail_clean`
  GROUP BY CustomerID
),
ranked AS (
  SELECT *,
    NTILE(5) OVER (ORDER BY revenue DESC) AS revenue_quintile
  FROM customer_metrics
)


SELECT
  revenue_quintile,
  COUNT(*) AS customers,
  COUNTIF(recency_days <= 30) AS active_30_days,
  COUNTIF(recency_days BETWEEN 31 AND 90) AS warm_31_90,
  COUNTIF(recency_days > 90) AS inactive_90_plus
FROM ranked
GROUP BY revenue_quintile
ORDER BY revenue_quintile;