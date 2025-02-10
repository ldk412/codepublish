-- @testpoint: Regress, Function, DML_Random
-- @owner: huangwei
-- 随机选择三行，它们不应该匹配
WITH random_rows AS (
    (SELECT unique1 AS random FROM onek ORDER BY random() LIMIT 1)
    UNION
    (SELECT unique1 AS random FROM onek ORDER BY random() LIMIT 1)
    UNION
    (SELECT unique1 AS random FROM onek ORDER BY random() LIMIT 1)
)
SELECT random FROM random_rows
GROUP BY random
HAVING count(random) > 1;

-- 预期结果：
--  random 
-- --------
-- (0 rows)