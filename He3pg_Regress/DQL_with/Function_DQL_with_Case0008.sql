-- @testpoint: Regress, Function, DQL_with
-- @owner: jikang 
-- 测试用例 10：Infinite loop with UNION ALL（预期成功）

-- Infinite loop with UNION ALL，预期成功
WITH RECURSIVE t(n) AS (
    SELECT 1
UNION
    SELECT 10-n FROM t
)
SELECT * FROM t;