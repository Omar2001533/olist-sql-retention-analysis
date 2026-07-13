WITH step1 AS (
    SELECT
        o.order_id,
        o.order_delivered_customer_date AS d,
        o.order_estimated_delivery_date AS e,
        r.review_score AS review_score
    FROM orders o
    JOIN reviews r ON o.order_id = r.order_id
    WHERE o.order_delivered_customer_date IS NOT NULL
),
step2 AS (
    SELECT
        order_id,
        review_score,
        substr(d,1,instr(d,'/')-1) AS d_day,
        substr(substr(d, instr(d,'/')+1),1,instr(substr(d, instr(d,'/')+1),'/')-1) AS d_month,
        substr(substr(d, instr(d,'/')+1), instr(substr(d, instr(d,'/')+1),'/')+1, 4) AS d_year,
        substr(e,1,instr(e,'/')-1) AS e_day,
        substr(substr(e, instr(e,'/')+1),1,instr(substr(e, instr(e,'/')+1),'/')-1) AS e_month,
        substr(substr(e, instr(e,'/')+1), instr(substr(e, instr(e,'/')+1),'/')+1, 4) AS e_year
    FROM step1
),
step3 AS (
    SELECT
        order_id,
        review_score,
        d_year || '-' || printf('%02d', CAST(d_month AS INTEGER)) || '-' || printf('%02d', CAST(d_day AS INTEGER)) AS delivered_iso,
        e_year || '-' || printf('%02d', CAST(e_month AS INTEGER)) || '-' || printf('%02d', CAST(e_day AS INTEGER)) AS estimated_iso
    FROM step2
)
SELECT
    CASE WHEN julianday(delivered_iso) > julianday(estimated_iso) THEN 'Delivered Late' ELSE 'Delivered On Time' END AS delivery_status,
    ROUND(AVG(review_score), 2) AS avg_review_score,
    COUNT(*) AS num_orders
FROM step3
GROUP BY delivery_status;
