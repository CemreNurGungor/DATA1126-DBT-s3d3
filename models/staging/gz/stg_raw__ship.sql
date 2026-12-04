SELECT
  orders_id,
  shipping_fee,
  logCost                         AS log_cost,
  SAFE_CAST(ship_cost AS FLOAT64) AS ship_cost
FROM {{ source('raw', 'ship') }}