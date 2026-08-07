-- models/marts/order_summary.sql
-- A clean, analysis-ready mart joining the star schema into one flat table

select
    f.row_id,
    f.order_id,
    od.full_date as order_date,
    sd.full_date as ship_date,
    f.ship_mode,
    c.customer_id,
    c.customer_name,
    c.segment,
    l.country,
    l.city,
    l.state,
    l.region,
    p.product_id,
    p.category,
    p.sub_category,
    p.product_name,
    f.sales,
    f.quantity,
    f.discount,
    f.profit
from {{ source('raw', 'fact_order_line') }} f
left join {{ source('raw', 'dim_date') }} od on f.order_date_id = od.date_id
left join {{ source('raw', 'dim_date') }} sd on f.ship_date_id = sd.date_id
left join {{ source('raw', 'dim_customer') }} c on f.customer_id = c.customer_id
left join {{ source('raw', 'dim_location') }} l on f.location_id = l.location_id
left join {{ source('raw', 'dim_product') }} p on f.product_id = p.product_id