SELECT
  s.orders_id,
  MAX(s.date_date)                                          AS date_date,
  SUM(s.qty)                                                AS qty,
  ROUND(SUM(s.turnover), 2)                                 AS turnover,
  ROUND(SUM(s.qty * p.purchase_price), 2)                   AS purchase_cost,
  ROUND(SUM(s.turnover) - SUM(s.qty * p.purchase_price), 2) AS margin
FROM {{ ref('stg_raw__sales') }}   AS s
LEFT JOIN {{ ref('stg_raw__product') }} AS p
  ON s.products_id = p.products_id
GROUP BY s.orders_id