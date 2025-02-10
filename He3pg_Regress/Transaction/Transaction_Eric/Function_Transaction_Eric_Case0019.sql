-- @testpoint: Regress, Function, Transaction_Eric
-- @owner: zhongshikang 
-- 测试递归查询，预期成功
CREATE TABLE recursive_table_ic (a INT);
INSERT INTO recursive_table_ic SELECT * FROM generate_series(20, 30000);
WITH RECURSIVE
    r(i) AS (
        SELECT 1
    ),
    y(i) AS (
        SELECT 1
        UNION ALL
        SELECT i + 1 FROM y, recursive_table_ic WHERE NOT EXISTS (SELECT * FROM r LIMIT 10)
    )
SELECT * FROM y LIMIT 10;
DROP TABLE recursive_table_ic;