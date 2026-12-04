SELECT
  CONCAT(CAST(orders_id AS STRING), '_', CAST(pdt_id AS STRING)) AS orders_pdt_id,
  date_date,
  orders_id,
  pdt_id   AS products_id,
  revenue  AS turnover,
  quantity AS qty
FROM {{ source('raw', 'sales') }}