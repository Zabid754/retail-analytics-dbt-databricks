WITH returns AS (
    SELECT
        sales_id,
        product_sk,
        store_sk,
        returned_qty,
        return_reason,
        refund_amount
    FROM
        {{ ref('bronze_returns') }}
),

products AS (
    SELECT
        product_sk,
        category
    FROM
        {{ ref('bronze_product') }}
),

stores AS (
    SELECT
        store_sk,
        store_name,
        city,
        region
    FROM
        {{ ref('bronze_store') }}
),

joined_query AS (
    SELECT
        r.sales_id,
        r.return_reason,
        r.refund_amount,
        r.returned_qty,
        p.category,
        s.store_name,
        s.city,
        s.region
    FROM
        returns r
    LEFT JOIN 
        products p ON r.product_sk = p.product_sk
    LEFT JOIN 
        stores s ON r.store_sk = s.store_sk
)

SELECT
    category,
    store_name,
    city,
    return_reason,
    sum(refund_amount) as total_refund_amount,
    sum(returned_qty) as total_quantity_returned
FROM
    joined_query
GROUP BY
    1, 2, 3, 4
ORDER BY
    total_refund_amount DESC