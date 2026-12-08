

-- SELECT *
-- FROM SKU_TABLE
-- LIMIT 5;

-- SELECT *
-- FROM transaction_data_2023
-- lIMIT 5;

-- SELECT *
-- FROM leadtime_table
-- LIMIT 5;


-- SELECT *
-- FROM (SELECT * FROM transaction_data_2023
-- UNION  ALL
-- SELECT * FROM transaction_data_2022
-- UNION  ALL
-- seLECT * FROM transaction_data_2024) AS combined_data
-- LIMIT 5;


-- SELECT *
-- FROM sku_table
-- ORDER BY sku_number;

-- SELECT COUNT(*) FROM sku_table;

-- SELECT COUNT (DISTINCT sku_number) 
-- FROM sku_table;

-- SELECT COUNT(*) FROM transaction_data_2022;
-- SELECT COUNT(*) FROM transaction_data_2023;
-- SELECT COUNT(*) FROM transaction_data_2024;

-- SELECT COUNT(*)
-- FROM (SELECT * FROM transaction_data_2022
-- UNION ALL
-- SELECT * FROM transaction_data_2023
-- UNION ALL
-- SELECT * FROM transaction_data_2024) AS combined_data;

-- SELECT sku_number, COUNT(*) AS n_rows
-- FROM sku_table
-- GROUP BY sku_number
-- HAVING n_rows > 1
-- ORDER BY n_rows DESC;

SELECT combined_data.*,
    sku.inventory_type,
    sku.stocking_type,
    sku.unit_price
FROM (SELECT * FROM transaction_data_2022
      UNION ALL
      SELECT * FROM transaction_data_2023
      UNION ALL
      SELECT * FROM transaction_data_2024) AS combined_data
LEFT JOIN sku_table AS sku
ON combined_data.sku_number = sku.sku_number;