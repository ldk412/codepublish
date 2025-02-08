-- @testpoint: Regress, Function, DQL_window
-- @owner: jikang 
-- 测试用例29：分组聚合，成功

-- SQL语句
SELECT four, ten, sum(hundred) AS gsum, sum(sum(hundred)) OVER win AS wsum
FROM tenk1 GROUP BY four, ten WINDOW win AS (PARTITION BY two ORDER BY ten);

-- 预期结果：执行成功