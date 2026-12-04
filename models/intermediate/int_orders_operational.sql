SELECT
  m.orders_id,
  m.date_date,
  m.qty,
  m.turnover,
  m.purchase_cost,
  m.margin,
  sh.shipping_fee,
  sh.log_cost,
  sh.ship_cost,
  ROUND(m.margin + sh.shipping_fee - sh.log_cost - sh.ship_cost, 2) AS operational_margin
FROM {{ ref('int_orders_margin') }} AS m
LEFT JOIN {{ ref('stg_raw__ship') }} AS sh
  ON m.orders_id = sh.orders_id