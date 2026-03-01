WITH customer_revenue AS (
  SELECT
    CustomerID,
    SUM(TotalPrice) AS revenue
  FROM `retail-segmentation-analysis.retail_analysis.online_retail_clean`
  GROUP BY CustomerID
),
ranked AS (
  SELECT *,
    NTILE(5) OVER (ORDER BY revenue DESC) AS revenue_quintile
  FROM customer_revenue
)


SELECT
  revenue_quintile,
  COUNT(*) AS customers,
  ROUND(SUM(revenue),2) AS revenue,
  ROUND(SUM(revenue) / SUM(SUM(revenue)) OVER() * 100,2) AS revenue_pct
FROM ranked
GROUP BY revenue_quintile
ORDER BY revenue_quintile;