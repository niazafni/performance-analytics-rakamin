WITH transaksi AS (
  SELECT *,
    CASE
      WHEN price <= 50000 THEN 0.10
      WHEN price > 50000 AND price <= 100000 THEN 0.15
      WHEN price > 100000 AND price <= 300000 THEN 0.20
      WHEN price > 300000 AND price <= 500000 THEN 0.25
      ELSE 0.30
    END AS laba_decimal 
  FROM `rakaminkf-21147.kimia_farma.kf_final_transaction`
)

SELECT
  t.transaction_id,
  t.date,
  t.branch_id,
  k.branch_name,
  k.kota,
  k.provinsi,
  k.rating AS rating_cabang,
  t.customer_name,
  t.product_id,
  p.product_name,
  t.price AS actual_price,
  t.discount_percentage,
  ROUND(t.laba_decimal * 100) AS persentase_gross_laba,  
  t.price * (1 - t.discount_percentage) AS nett_sales,
  (t.price * (1 - t.discount_percentage)) * t.laba_decimal AS nett_profit,
  t.rating AS rating_transaksi
FROM transaksi AS t  
LEFT JOIN `rakaminkf-21147.kimia_farma.kf_product` AS p
  ON t.product_id = p.product_id
LEFT JOIN `rakaminkf-21147.kimia_farma.kf_kantor_cabang` AS k
  ON t.branch_id = k.branch_id
ORDER BY 
  transaction_id;
