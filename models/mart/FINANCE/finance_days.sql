{{ config(materialized='table') }}

SELECT
  date_date,
  COUNT(orders_id)                                     AS nb_transactions,
  ROUND(SUM(turnover), 2)                              AS revenue,
  ROUND(SAFE_DIVIDE(SUM(turnover), COUNT(orders_id)), 2) AS average_basket,
  ROUND(SUM(margin), 2)                                AS margin,
  ROUND(SUM(operational_margin), 2)                    AS operational_margin,
  ROUND(SUM(purchase_cost), 2)                         AS purchase_cost,
  ROUND(SUM(shipping_fee), 2)                          AS shipping_fees,
  ROUND(SUM(log_cost), 2)                              AS log_costs,
  ROUND(SUM(ship_cost), 2)                             AS ship_costs,
  SUM(qty)                                             AS quantity
FROM {{ ref('int_orders_operational') }}
GROUP BY date_date
ORDER BY date_date DESC