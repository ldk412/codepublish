-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 6：WITH RECURSIVE - sum of 1..100（预期成功）

-- WITH RECURSIVE - sum of 1..100，预期成功
WITH RECURSIVE t(n) AS (
    VALUES (1)
UNION ALL
    SELECT n+1 FROM t WHERE n < 100
)
SELECT sum(n) FROM t;