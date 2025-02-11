-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 11：Infinite loop with UNION ALL - outside query reads only as much as needed（预期成功）

-- Infinite loop with UNION ALL - outside query reads only as much as needed，预期成功
WITH RECURSIVE t(n) AS (
    VALUES (1)
UNION ALL
    SELECT n+1 FROM t
)
SELECT * FROM t LIMIT 10;